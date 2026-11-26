// SPDX-License-Identifier: MIT
package com.motorola.camera.custom;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CaptureResult;
import android.hardware.camera2.TotalCaptureResult;
import android.hardware.camera2.params.Face;
import com.motorola.camera.fsm.camera.record.ImageCaptureRecord;
import com.motorola.camera.mcf.McfAuxFrameData;
import com.motorola.camera.mcf.McfAuxiliaryData;
import com.motorola.camera.mcf.McfImagingModelAuxData;
import com.motorola.camera.photometadata.PhotoMetadata;
import java.io.ByteArrayInputStream;
import java.nio.ByteBuffer;
import java.util.Arrays;

final class PortraitBokeh {
    private static final int MAX_SIDE = 960;
    private static final int SUBJECT_DEPTH = 210;
    private static final int BG_DEPTH = 40;

    private PortraitBokeh() {}

    static ByteBuffer original(ImageCaptureRecord record) {
        if (record == null || record.mAuxImages == null || record.mMcfAuxData == null) return null;
        if (!(record.mMcfAuxData.get(McfAuxiliaryData.DEPTHMAP) instanceof McfAuxFrameData)
                || !(record.mMcfAuxData.get(McfAuxiliaryData.IMAGING_MODEL) instanceof McfImagingModelAuxData)) return null;
        return record.mAuxImages.get(ImageCaptureRecord.AuxiliaryImage.DEPTH_RENDER_ORIGINAL);
    }

    static boolean render(Bitmap source, ImageCaptureRecord record, int style) {
        if (source == null || record == null || record.mMcfAuxData == null) return false;
        Object rawDepth = record.mMcfAuxData.get(McfAuxiliaryData.DEPTHMAP);
        Object rawModel = record.mMcfAuxData.get(McfAuxiliaryData.IMAGING_MODEL);
        if (!(rawDepth instanceof McfAuxFrameData) || !(rawModel instanceof McfImagingModelAuxData)) return false;
        McfAuxFrameData frame = (McfAuxFrameData) rawDepth;
        McfImagingModelAuxData model = (McfImagingModelAuxData) rawModel;
        int width = source.getWidth(), height = source.getHeight();
        if (model.getWidth() <= 0 || model.getHeight() <= 0 || width < 2 || height < 2) return false;
        double scale = Math.min(1, MAX_SIDE / (double) Math.max(width, height));
        int sw = Math.max(2, (int) (width * scale)), sh = Math.max(2, (int) (height * scale));
        byte[] depth = readDepth(frame, sw, sh);
        if (depth == null) return false;
        int[] smallPixels = extractScaledPixels(source, sw, sh);
        if (smallPixels == null) return false;
        int radius = Math.max(3, Math.min(8, Math.min(sw, sh) / 96));
        depth = refineDepthWithFastGuidedFilter(smallPixels, depth, sw, sh, radius, 0.004f);
        return renderWithDepth(source, smallPixels, depth, sw, sh, focus(depth, sw, sh), style, 1.0f);
    }

    static String renderSingleCam(Bitmap source, ImageCaptureRecord record,
                                  TotalCaptureResult result, CameraCharacteristics chars,
                                  boolean isFrontCamera, int style) {
        return renderSingleCam(null, source, record, result, chars, isFrontCamera, style);
    }

    /**
     * Renders optical bokeh styles for single-camera Portrait mode (FRONT_MAIN and SINGLE_REAR_BOKEH).
     * Depth priority: hardware/ArcSoft DEPTHMAP -> optional TFLite GPU subject segmentation ->
     * Guided-Filter-refined STATISTICS_FACES head+torso mask -> Guided-Filter radial focus map.
     * Integrates rear ToF laser subject distance into physical blur radius scaling.
     */
    static String renderSingleCam(Context context, Bitmap source, ImageCaptureRecord record,
                                  TotalCaptureResult result, CameraCharacteristics chars,
                                  boolean isFrontCamera, int style) {
        if (source == null || style <= 0) return null;
        int width = source.getWidth(), height = source.getHeight();
        if (width < 2 || height < 2) return null;
        double scale = Math.min(1, MAX_SIDE / (double) Math.max(width, height));
        int sw = Math.max(2, (int) (width * scale)), sh = Math.max(2, (int) (height * scale));
        int[] smallPixels = extractScaledPixels(source, sw, sh);
        if (smallPixels == null) return null;

        int gfRadius = Math.max(4, Math.min(12, Math.min(sw, sh) / 64));
        byte[] depth = null;
        String depthSource = null;
        if (record != null && record.mMcfAuxData != null) {
            Object rawDepth = record.mMcfAuxData.get(McfAuxiliaryData.DEPTHMAP);
            if (rawDepth instanceof McfAuxFrameData) {
                depth = readDepth((McfAuxFrameData) rawDepth, sw, sh);
                if (depth != null) {
                    depth = refineDepthWithFastGuidedFilter(smallPixels, depth, sw, sh, Math.max(3, gfRadius / 2), 0.004f);
                    depthSource = "hw";
                }
            }
        }
        if (depth == null && context != null) {
            byte[] matte = SubjectMaskSegmenter.segmentSubjectMatte(context, smallPixels, sw, sh);
            if (matte != null) {
                byte[] refinedMatte = refineDepthWithFastGuidedFilter(smallPixels, matte, sw, sh, gfRadius, 0.003f);
                depth = matteToDepth(refinedMatte);
                depthSource = SubjectMaskSegmenter.usedGpuDelegate() ? "tfliteGpu" : "tflite";
            }
        }
        if (depth == null) {
            byte[] rawFace = buildFaceDepthMap(result, chars, sw, sh, isFrontCamera);
            if (rawFace != null) {
                depth = refineDepthWithFastGuidedFilter(smallPixels, rawFace, sw, sh, gfRadius, 0.0035f);
                depthSource = "face+gf";
            }
        }
        if (depth == null) {
            byte[] rawRadial = buildRadialDepthMap(sw, sh);
            depth = refineDepthWithFastGuidedFilter(smallPixels, rawRadial, sw, sh, gfRadius, 0.004f);
            depthSource = "radial+gf";
        }
        int focus = "hw".equals(depthSource) ? focus(depth, sw, sh) : SUBJECT_DEPTH;
        float radiusScale = computeRadiusScale(result, isFrontCamera);
        return renderWithDepth(source, smallPixels, depth, sw, sh, focus, style, radiusScale) ? depthSource : null;
    }

    private static byte[] matteToDepth(byte[] matte) {
        byte[] depth = new byte[matte.length];
        for (int i = 0; i < matte.length; i++) {
            int m = matte[i] & 255;
            int d = BG_DEPTH + ((m * (SUBJECT_DEPTH - BG_DEPTH) + 127) / 255);
            depth[i] = (byte) Math.max(0, Math.min(255, d));
        }
        return depth;
    }

    /**
     * O(N) edge-preserving Fast Guided Filter (He, Sun & Tang) snapping coarse depth/mask edges
     * onto real hair, jaw, and shoulder luminance boundaries so bokeh borders stay halo-free.
     */
    static byte[] refineDepthWithFastGuidedFilter(int[] guideArgb, byte[] rawDepth, int w, int h,
                                                  int radius, float eps) {
        int n = w * h;
        if (guideArgb == null || rawDepth == null || w < 4 || h < 4
                || guideArgb.length < n || rawDepth.length < n) {
            return rawDepth;
        }
        int r = Math.max(1, Math.min(radius, Math.min(w, h) / 4));
        float safeEps = Math.max(1e-5f, eps);

        float[] guide = new float[n];
        float[] p = new float[n];
        float[] ip = new float[n];
        float[] ii = new float[n];
        for (int i = 0; i < n; i++) {
            int px = guideArgb[i];
            float y = (0.2126f * ((px >>> 16) & 255)
                    + 0.7152f * ((px >>> 8) & 255)
                    + 0.0722f * (px & 255)) * (1f / 255f);
            float pv = (rawDepth[i] & 255) * (1f / 255f);
            guide[i] = y;
            p[i] = pv;
            ip[i] = y * pv;
            ii[i] = y * y;
        }

        float[] scratch = new float[n];
        float[] meanI = new float[n];
        float[] meanP = new float[n];
        float[] meanIP = new float[n];
        float[] meanII = new float[n];
        boxFilter(guide, meanI, scratch, w, h, r);
        boxFilter(p, meanP, scratch, w, h, r);
        boxFilter(ip, meanIP, scratch, w, h, r);
        boxFilter(ii, meanII, scratch, w, h, r);

        float[] a = ip;  // reuse buffers to limit heap pressure
        float[] b = ii;
        for (int i = 0; i < n; i++) {
            float cov = meanIP[i] - meanI[i] * meanP[i];
            float var = Math.max(0f, meanII[i] - meanI[i] * meanI[i]);
            float ai = cov / (var + safeEps);
            a[i] = ai;
            b[i] = meanP[i] - ai * meanI[i];
        }

        float[] meanA = meanIP;
        float[] meanB = meanII;
        boxFilter(a, meanA, scratch, w, h, r);
        boxFilter(b, meanB, scratch, w, h, r);

        byte[] out = new byte[n];
        for (int i = 0; i < n; i++) {
            float q = meanA[i] * guide[i] + meanB[i];
            int v = Math.round(Math.max(0f, Math.min(1f, q)) * 255f);
            out[i] = (byte) v;
        }
        return out;
    }

    private static void boxFilter(float[] src, float[] dst, float[] tmp, int w, int h, int r) {
        // Horizontal pass
        for (int y = 0; y < h; y++) {
            int row = y * w;
            float sum = 0f;
            int win = 0;
            int initEnd = Math.min(w - 1, r);
            for (int x = 0; x <= initEnd; x++) {
                sum += src[row + x];
                win++;
            }
            for (int x = 0; x < w; x++) {
                tmp[row + x] = sum / win;
                int addX = x + r + 1;
                if (addX < w) {
                    sum += src[row + addX];
                    win++;
                }
                int remX = x - r;
                if (remX >= 0) {
                    sum -= src[row + remX];
                    win--;
                }
            }
        }
        // Vertical pass
        for (int x = 0; x < w; x++) {
            float sum = 0f;
            int win = 0;
            int initEnd = Math.min(h - 1, r);
            for (int y = 0; y <= initEnd; y++) {
                sum += tmp[y * w + x];
                win++;
            }
            for (int y = 0; y < h; y++) {
                dst[y * w + x] = sum / win;
                int addY = y + r + 1;
                if (addY < h) {
                    sum += tmp[addY * w + x];
                    win++;
                }
                int remY = y - r;
                if (remY >= 0) {
                    sum -= tmp[remY * w + x];
                    win--;
                }
            }
        }
    }

    static float computeTofRadiusFactor(Float tofDistanceMm) {
        if (tofDistanceMm == null || !Float.isFinite(tofDistanceMm.floatValue())) return 1.0f;
        float mm = tofDistanceMm.floatValue();
        if (mm < 120f || mm > 4500f) return 1.0f;
        return Math.max(0.78f, Math.min(1.32f, 1200f / mm));
    }

    private static float computeRadiusScale(TotalCaptureResult result, boolean isFrontCamera) {
        float scale = 1.0f;
        if (result != null) {
            try {
                Float fl = result.get(CaptureResult.LENS_FOCAL_LENGTH);
                if (fl != null && Float.isFinite(fl) && fl > 0.5f) {
                    float flFactor = Math.max(0.75f, Math.min(1.35f, fl / 6.9f));
                    scale *= flFactor;
                }
                Float ap = result.get(CaptureResult.LENS_APERTURE);
                if (ap != null && Float.isFinite(ap) && ap > 0.5f) {
                    float apFactor = Math.max(0.75f, Math.min(1.20f, 1.6f / ap));
                    scale *= apFactor;
                }
            } catch (Throwable ignored) {}
        }
        if (!isFrontCamera) {
            scale *= computeTofRadiusFactor(TelemetryCollector.latestRearTofDistanceMm());
        }
        return Math.max(0.70f, Math.min(1.45f, scale));
    }

    private static int[] extractScaledPixels(Bitmap source, int sw, int sh) {
        Bitmap small = Bitmap.createScaledBitmap(source, sw, sh, true);
        if (small == null) return null;
        int[] pixels = new int[sw * sh];
        try {
            small.getPixels(pixels, 0, sw, 0, 0, sw, sh);
            return pixels;
        } finally {
            if (small != source) small.recycle();
        }
    }

    private static boolean renderWithDepth(Bitmap source, int[] smallPixels, byte[] depth,
                                           int sw, int sh, int focus, int style, float radiusScale) {
        int width = source.getWidth(), height = source.getHeight();
        int[] blurred = OffscreenBokeh.render(smallPixels, depth, sw, sh, focus, style, radiusScale);
        if (blurred == null) blurred = BokehKernel.gather(smallPixels, depth, sw, sh, focus, style, radiusScale);
        Bitmap blur = Bitmap.createBitmap(blurred, sw, sh, Bitmap.Config.ARGB_8888);
        Bitmap expanded = blur;
        try {
            expanded = Bitmap.createScaledBitmap(blur, width, height, true);
            int[] originalRow = new int[width], blurRow = new int[width];
            int[] depthX = new int[width];
            for (int x = 0; x < width; x++) depthX[x] = x * sw / width;
            float[] blendAlpha = new float[256];
            for (int d = 0; d < blendAlpha.length; d++) {
                float fgM = BokehKernel.subjectMask(d, focus);
                blendAlpha[d] = 1f - fgM;
            }
            for (int y = 0; y < height; y++) {
                source.getPixels(originalRow, 0, width, 0, y, width, 1);
                expanded.getPixels(blurRow, 0, width, 0, y, width, 1);
                int dy = y * sh / height * sw;
                for (int x = 0; x < width; x++) {
                    float bgWeight = blendAlpha[depth[dy + depthX[x]] & 255];
                    if (bgWeight >= 0.995f) {
                        originalRow[x] = blurRow[x];
                    } else if (bgWeight > 0.005f) {
                        originalRow[x] = mixLinear(originalRow[x], blurRow[x], bgWeight);
                    }
                }
                source.setPixels(originalRow, 0, width, 0, y, width, 1);
            }
        } finally {
            if (expanded != blur) expanded.recycle();
            blur.recycle();
        }
        return true;
    }

    private static byte[] buildFaceDepthMap(TotalCaptureResult result, CameraCharacteristics chars,
                                            int sw, int sh, boolean isFrontCamera) {
        if (result == null) return null;
        Face[] faces = null;
        try {
            faces = result.get(CaptureResult.STATISTICS_FACES);
        } catch (Throwable ignored) {}
        if (faces == null || faces.length == 0) return null;

        Rect crop = null;
        try {
            crop = result.get(CaptureResult.SCALER_CROP_REGION);
        } catch (Throwable ignored) {}
        if ((crop == null || crop.width() <= 0 || crop.height() <= 0) && chars != null) {
            try {
                crop = chars.get(CameraCharacteristics.SENSOR_INFO_ACTIVE_ARRAY_SIZE);
            } catch (Throwable ignored) {}
        }
        if (crop == null || crop.width() <= 0 || crop.height() <= 0) return null;

        int sensorOrientation = isFrontCamera ? 270 : 90;
        if (chars != null) {
            try {
                Integer so = chars.get(CameraCharacteristics.SENSOR_ORIENTATION);
                if (so != null) sensorOrientation = ((so.intValue() % 360) + 360) % 360;
            } catch (Throwable ignored) {}
        }

        boolean bitmapPortrait = sh > sw;
        boolean cropLandscape = crop.width() > crop.height();
        int count = Math.min(faces.length, 4);
        double[] cxs = new double[count], cys = new double[count], rxs = new double[count], rys = new double[count];
        int valid = 0;
        for (int i = 0; i < faces.length && valid < count; i++) {
            Face f = faces[i];
            if (f == null || f.getBounds() == null) continue;
            Rect b = f.getBounds();
            double nCx = (b.centerX() - crop.left) / (double) crop.width();
            double nCy = (b.centerY() - crop.top) / (double) crop.height();
            double nW = Math.max(0.06, Math.abs(b.width()) / (double) crop.width());
            double nH = Math.max(0.06, Math.abs(b.height()) / (double) crop.height());

            double ux, uy, uw, uh;
            if (bitmapPortrait == cropLandscape) {
                if (sensorOrientation == 270) {
                    ux = nCy;
                    uy = 1.0 - nCx;
                    if (isFrontCamera) ux = 1.0 - ux;
                } else {
                    ux = 1.0 - nCy;
                    uy = nCx;
                    if (isFrontCamera) ux = 1.0 - ux;
                }
                uw = nH;
                uh = nW;
            } else {
                ux = isFrontCamera ? (1.0 - nCx) : nCx;
                uy = nCy;
                uw = nW;
                uh = nH;
            }
            cxs[valid] = Math.max(0.05, Math.min(0.95, ux)) * sw;
            cys[valid] = Math.max(0.05, Math.min(0.95, uy)) * sh;
            rxs[valid] = Math.max(sw * 0.14, uw * sw * 0.95);
            rys[valid] = Math.max(sh * 0.14, uh * sh * 1.15);
            valid++;
        }
        if (valid == 0) return null;

        byte[] depth = new byte[sw * sh];
        for (int y = 0; y < sh; y++) {
            int rowOff = y * sw;
            for (int x = 0; x < sw; x++) {
                double best = 99.0;
                for (int i = 0; i < valid; i++) {
                    double dx = (x - cxs[i]) / rxs[i];
                    double dy = (y - cys[i]) / rys[i];
                    double headDist = Math.sqrt(dx * dx + dy * dy);
                    double torsoDx = (x - cxs[i]) / (rxs[i] * 1.65);
                    double torsoDy = (y - (cys[i] + rys[i] * 1.45)) / (rys[i] * 1.85);
                    double torsoDist = Math.sqrt(torsoDx * torsoDx + torsoDy * torsoDy);
                    double dist = Math.min(headDist, torsoDist);
                    if (dist < best) best = dist;
                }
                depth[rowOff + x] = smoothFocusByte(best);
            }
        }
        return depth;
    }

    private static byte[] buildRadialDepthMap(int sw, int sh) {
        byte[] depth = new byte[sw * sh];
        double cx = sw * 0.5;
        double cy = sh * 0.45;
        double rx = Math.max(2.0, sw * 0.27);
        double ry = Math.max(2.0, sh * 0.34);
        for (int y = 0; y < sh; y++) {
            double dy = (y - cy) / ry;
            int rowOff = y * sw;
            for (int x = 0; x < sw; x++) {
                double dx = (x - cx) / rx;
                depth[rowOff + x] = smoothFocusByte(Math.sqrt(dx * dx + dy * dy));
            }
        }
        return depth;
    }

    private static byte smoothFocusByte(double normDist) {
        if (normDist <= 1.0) return (byte) SUBJECT_DEPTH;
        double t = Math.min(1.0, (normDist - 1.0) / 1.35);
        double s = t * t * (3.0 - 2.0 * t);
        return (byte) Math.round(SUBJECT_DEPTH - s * (SUBJECT_DEPTH - BG_DEPTH));
    }

    private static int focus(byte[] depth, int width, int height) {
        int[] samples = new int[49];
        int i = 0;
        for (int y = -3; y <= 3; y++) {
            for (int x = -3; x <= 3; x++) {
                samples[i++] = depth[(height / 2 + y * height / 32) * width
                        + width / 2 + x * width / 32] & 255;
            }
        }
        Arrays.sort(samples);
        return samples[samples.length / 2];
    }

    private static int readExifRotation(byte[] jpegBytes) {
        try {
            PhotoMetadata meta = new PhotoMetadata(new ByteArrayInputStream(jpegBytes));
            String orientation = meta.getAttribute("Orientation");
            if ("6".equals(orientation)) return 90;
            if ("3".equals(orientation)) return 180;
            if ("8".equals(orientation)) return 270;
        } catch (Throwable ignored) {}
        return 0;
    }

    private static byte[] readDepth(McfAuxFrameData frame, int width, int height) {
        byte[] frameData = frame.getData();
        int dw = frame.getWidth(), dh = frame.getHeight();
        if (frameData == null || dw < 2 || dh < 2 || (long) dw * dh > 20_000_000) return null;
        double targetAspect = width / (double) height;
        double sameAspect = Math.abs((dw / (double) dh) / targetAspect - 1.0);
        double rotAspect = Math.abs((dh / (double) dw) / targetAspect - 1.0);
        boolean autoRotate90 = (dw > dh) != (width > height) && sameAspect > 0.12 && rotAspect <= 0.12;
        if (!autoRotate90 && sameAspect > 0.12) return null;
        byte[] result = new byte[width * height];
        if ("NV21".equals(frame.getFormat())) {
            int stride = frame.getStride();
            if (stride < dw || (long) stride * (dh - 1) + dw > frameData.length) return null;
            for (int y = 0; y < height; y++) {
                if (autoRotate90) {
                    int sx = Math.min(dw - 1, y * dw / height);
                    for (int x = 0; x < width; x++) {
                        int sy = Math.min(dh - 1, (width - 1 - x) * dh / width);
                        result[y * width + x] = frameData[sy * stride + sx];
                    }
                } else {
                    int row = y * dh / height * stride;
                    for (int x = 0; x < width; x++) result[y * width + x] = frameData[row + x * dw / width];
                }
            }
            return result;
        }
        if (!"JPEG".equals(frame.getFormat())) return null;
        Bitmap jpeg = BitmapFactory.decodeByteArray(frameData, 0, frameData.length);
        if (jpeg == null) return null;
        Bitmap oriented = jpeg;
        Bitmap resized = null;
        try {
            int jw = jpeg.getWidth(), jh = jpeg.getHeight();
            boolean validSize = (jw == dw && jh == dh) || (jw == dh && jh == dw);
            if (!validSize || jw < 2 || jh < 2) return null;
            int exifDeg = readExifRotation(frameData);
            int deg = exifDeg != 0 ? exifDeg : ((jw > jh) != (width > height) ? 90 : 0);
            if (deg != 0) {
                Matrix matrix = new Matrix();
                matrix.postRotate(deg);
                oriented = Bitmap.createBitmap(jpeg, 0, 0, jw, jh, matrix, true);
                if (oriented == null) return null;
            }
            double orientedAspect = Math.abs((oriented.getWidth() / (double) oriented.getHeight()) / targetAspect - 1.0);
            if (orientedAspect > 0.12) return null;
            resized = Bitmap.createScaledBitmap(oriented, width, height, true);
            if (resized == null) return null;
            int[] gray = new int[width * height];
            resized.getPixels(gray, 0, width, 0, 0, width, height);
            for (int i = 0; i < gray.length; i++) result[i] = (byte) (gray[i] >>> 16);
            return result;
        } finally {
            if (resized != null && resized != oriented && resized != jpeg) resized.recycle();
            if (oriented != null && oriented != jpeg) oriented.recycle();
            jpeg.recycle();
        }
    }

    private static int mixLinear(int fgArgb, int bgArgb, float bgWeight) {
        float fgW = 1f - bgWeight;
        float r = BokehKernel.toLinear(fgArgb >>> 16) * fgW + BokehKernel.toLinear(bgArgb >>> 16) * bgWeight;
        float g = BokehKernel.toLinear(fgArgb >>> 8) * fgW + BokehKernel.toLinear(bgArgb >>> 8) * bgWeight;
        float b = BokehKernel.toLinear(fgArgb) * fgW + BokehKernel.toLinear(bgArgb) * bgWeight;
        return 0xff000000 | (BokehKernel.encodeLinear(r) << 16)
                | (BokehKernel.encodeLinear(g) << 8) | BokehKernel.encodeLinear(b);
    }
}
