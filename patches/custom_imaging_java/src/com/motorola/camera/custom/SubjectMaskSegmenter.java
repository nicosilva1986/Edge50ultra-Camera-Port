// SPDX-License-Identifier: MIT
package com.motorola.camera.custom;

import android.content.Context;
import java.io.FileDescriptor;
import java.io.FileInputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.MappedByteBuffer;
import java.nio.channels.FileChannel;

/**
 * Clean-room reflection wrapper for MotCamera5's bundled {@code org.tensorflow.lite.Interpreter}
 * and {@code org.tensorflow.lite.gpu.GpuDelegate} ({@code libtensorflowlite_gpu_delegate.so} on
 * Adreno 735).
 *
 * <p>Loads an optional open-source person/subject segmentation model from
 * {@code assets/models/subject_seg.tflite} if packaged in the APK. When absent or unsupported,
 * returns {@code null} cleanly with zero native allocations so {@link PortraitBokeh} falls back
 * seamlessly to hardware depth or Guided-Filter-refined face segmentation.
 */
final class SubjectMaskSegmenter {
    static final String MODEL_ASSET_PATH = "models/subject_seg.tflite";
    private static final Object LOCK = new Object();
    private static boolean initialized;
    private static boolean available;
    private static Object interpreter;
    private static Object gpuDelegate;
    private static int inputWidth = 256;
    private static int inputHeight = 256;
    private static int outputWidth = 256;
    private static int outputHeight = 256;
    private static int outputChannels = 1;
    private static boolean lastUsedGpuDelegate;

    private SubjectMaskSegmenter() {}

    static boolean isAvailable() {
        synchronized (LOCK) {
            return available && interpreter != null;
        }
    }

    static boolean usedGpuDelegate() {
        synchronized (LOCK) {
            return lastUsedGpuDelegate;
        }
    }

    /**
     * Produces a foreground probability matte ({@code 0..255}, {@code 255}=subject) at {@code sw x sh},
     * or {@code null} if no TFLite model asset is present or inference fails.
     */
    static byte[] segmentSubjectMatte(Context context, int[] argb, int sw, int sh) {
        if (context == null || argb == null || sw < 2 || sh < 2 || argb.length < sw * sh) {
            return null;
        }
        synchronized (LOCK) {
            if (!initialized) {
                initLocked(context);
            }
            if (!available || interpreter == null) {
                return null;
            }
            try {
                int iw = inputWidth;
                int ih = inputHeight;
                int ow = outputWidth;
                int oh = outputHeight;
                int oc = outputChannels;
                ByteBuffer input = ByteBuffer.allocateDirect(iw * ih * 3 * 4).order(ByteOrder.nativeOrder());
                for (int y = 0; y < ih; y++) {
                    int sy = Math.min(sh - 1, (y * sh) / ih);
                    int rowOff = sy * sw;
                    for (int x = 0; x < iw; x++) {
                        int sx = Math.min(sw - 1, (x * sw) / iw);
                        int px = argb[rowOff + sx];
                        input.putFloat(((px >>> 16) & 255) * (1f / 255f));
                        input.putFloat(((px >>> 8) & 255) * (1f / 255f));
                        input.putFloat((px & 255) * (1f / 255f));
                    }
                }
                input.rewind();

                ByteBuffer output = ByteBuffer.allocateDirect(ow * oh * oc * 4).order(ByteOrder.nativeOrder());
                Method runMethod = interpreter.getClass().getMethod("run", Object.class, Object.class);
                runMethod.invoke(interpreter, input, output);
                output.rewind();

                float[] prob = new float[ow * oh];
                boolean anyFg = false;
                boolean anyBg = false;
                for (int i = 0; i < prob.length; i++) {
                    float raw;
                    if (oc >= 2) {
                        float bg = output.getFloat();
                        float fg = output.getFloat();
                        for (int c = 2; c < oc; c++) output.getFloat();
                        float diff = fg - bg;
                        raw = (float) (1.0 / (1.0 + Math.exp(-Math.max(-16f, Math.min(16f, diff)))));
                    } else {
                        float v = output.getFloat();
                        raw = (v >= 0f && v <= 1f)
                                ? v
                                : (float) (1.0 / (1.0 + Math.exp(-Math.max(-16f, Math.min(16f, v)))));
                    }
                    if (!Float.isFinite(raw)) return null;
                    raw = Math.max(0f, Math.min(1f, raw));
                    prob[i] = raw;
                    if (raw > 0.65f) anyFg = true;
                    if (raw < 0.35f) anyBg = true;
                }
                if (!anyFg || !anyBg) {
                    return null;
                }

                byte[] matte = new byte[sw * sh];
                for (int y = 0; y < sh; y++) {
                    float fy = ((y + 0.5f) * oh / (float) sh) - 0.5f;
                    int y0 = Math.max(0, Math.min(oh - 1, (int) Math.floor(fy)));
                    int y1 = Math.min(oh - 1, y0 + 1);
                    float ty = Math.max(0f, Math.min(1f, fy - y0));
                    int rowOut = y * sw;
                    for (int x = 0; x < sw; x++) {
                        float fx = ((x + 0.5f) * ow / (float) sw) - 0.5f;
                        int x0 = Math.max(0, Math.min(ow - 1, (int) Math.floor(fx)));
                        int x1 = Math.min(ow - 1, x0 + 1);
                        float tx = Math.max(0f, Math.min(1f, fx - x0));
                        float top = prob[y0 * ow + x0] * (1f - tx) + prob[y0 * ow + x1] * tx;
                        float bot = prob[y1 * ow + x0] * (1f - tx) + prob[y1 * ow + x1] * tx;
                        float val = top * (1f - ty) + bot * ty;
                        matte[rowOut + x] = (byte) Math.max(0, Math.min(255, Math.round(val * 255f)));
                    }
                }
                return matte;
            } catch (Throwable ignored) {
                return null;
            }
        }
    }

    private static void initLocked(Context context) {
        initialized = true;
        available = false;
        lastUsedGpuDelegate = false;
        MappedByteBuffer modelBuffer = mapAssetModel(context, MODEL_ASSET_PATH);
        if (modelBuffer == null) return;
        try {
            Class<?> interpCls = Class.forName("org.tensorflow.lite.Interpreter");
            Class<?> optionsCls = Class.forName("org.tensorflow.lite.Interpreter$Options");
            Object options = optionsCls.getDeclaredConstructor().newInstance();
            try {
                Method setThreads = optionsCls.getMethod("setNumThreads", int.class);
                setThreads.invoke(options, Integer.valueOf(2));
            } catch (Throwable ignored) {}
            try {
                Class<?> gpuCls = Class.forName("org.tensorflow.lite.gpu.GpuDelegate");
                Object delegate = gpuCls.getDeclaredConstructor().newInstance();
                Class<?> delegateIf = Class.forName("org.tensorflow.lite.Delegate");
                Method addDel = optionsCls.getMethod("addDelegate", delegateIf);
                addDel.invoke(options, delegate);
                gpuDelegate = delegate;
                lastUsedGpuDelegate = true;
            } catch (Throwable ignored) {
                gpuDelegate = null;
                lastUsedGpuDelegate = false;
            }
            Constructor<?> ctor = interpCls.getConstructor(ByteBuffer.class, optionsCls);
            Object inst = ctor.newInstance(modelBuffer, options);
            inspectTensors(interpCls, inst);
            interpreter = inst;
            available = true;
        } catch (Throwable ignored) {
            releaseLocked();
        }
    }

    private static void inspectTensors(Class<?> interpCls, Object inst) {
        try {
            Method getIn = interpCls.getMethod("getInputTensor", int.class);
            Method getOut = interpCls.getMethod("getOutputTensor", int.class);
            Object inTensor = getIn.invoke(inst, Integer.valueOf(0));
            Object outTensor = getOut.invoke(inst, Integer.valueOf(0));
            if (inTensor != null) {
                int[] inShape = (int[]) inTensor.getClass().getMethod("shape").invoke(inTensor);
                if (inShape != null && inShape.length >= 4 && inShape[1] >= 32 && inShape[2] >= 32) {
                    inputHeight = inShape[1];
                    inputWidth = inShape[2];
                }
            }
            if (outTensor != null) {
                int[] outShape = (int[]) outTensor.getClass().getMethod("shape").invoke(outTensor);
                if (outShape != null && outShape.length >= 3 && outShape[1] >= 32 && outShape[2] >= 32) {
                    outputHeight = outShape[1];
                    outputWidth = outShape[2];
                    outputChannels = outShape.length >= 4 && outShape[3] >= 1 ? outShape[3] : 1;
                }
            }
        } catch (Throwable ignored) {}
    }

    private static MappedByteBuffer mapAssetModel(Context context, String assetPath) {
        try {
            Object assets = context.getAssets();
            if (assets == null) return null;
            Method openFd = assets.getClass().getMethod("openFd", String.class);
            Object afd = openFd.invoke(assets, assetPath);
            if (afd == null) return null;
            try {
                Class<?> afdCls = afd.getClass();
                FileDescriptor fd = (FileDescriptor) afdCls.getMethod("getFileDescriptor").invoke(afd);
                long startOffset = ((Number) afdCls.getMethod("getStartOffset").invoke(afd)).longValue();
                long declaredLength = ((Number) afdCls.getMethod("getDeclaredLength").invoke(afd)).longValue();
                if (fd == null || declaredLength <= 0L) return null;
                try (FileInputStream fis = new FileInputStream(fd)) {
                    FileChannel channel = fis.getChannel();
                    return channel.map(FileChannel.MapMode.READ_ONLY, startOffset, declaredLength);
                }
            } finally {
                try { afd.getClass().getMethod("close").invoke(afd); } catch (Throwable ignored) {}
            }
        } catch (Throwable ignored) {
            return null;
        }
    }

    static void release() {
        synchronized (LOCK) {
            releaseLocked();
            initialized = false;
        }
    }

    private static void releaseLocked() {
        available = false;
        lastUsedGpuDelegate = false;
        if (interpreter != null) {
            try { interpreter.getClass().getMethod("close").invoke(interpreter); } catch (Throwable ignored) {}
            interpreter = null;
        }
        if (gpuDelegate != null) {
            try { gpuDelegate.getClass().getMethod("close").invoke(gpuDelegate); } catch (Throwable ignored) {}
            gpuDelegate = null;
        }
    }
}
