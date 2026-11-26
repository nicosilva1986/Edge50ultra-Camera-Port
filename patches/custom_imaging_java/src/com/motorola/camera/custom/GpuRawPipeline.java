// SPDX-License-Identifier: MIT
package com.motorola.camera.custom;

import android.opengl.EGL14;
import android.opengl.GLES31;
import java.nio.Buffer;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.nio.IntBuffer;

/**
 * Full Adreno 735 ({@code SM8635}) OpenGL ES 3.1/3.2 Compute Shader RAW pipeline.
 *
 * <p>Implements four driver-safe GLSL ES 3.10 compute stages with explicit
 * {@code precision highp int;} (required for full-res coordinates {@code > 2048} such as
 * {@code 4088x3068} and {@code 4624x3468}), portable {@code 8x8} ({@code 64 <= 128}) workgroups,
 * exact {@code glMemoryBarrier} synchronization, and strict VRAM cleanup:
 * <ol>
 *   <li>{@link #GUIDE_PYRAMID_CS}: single-dispatch 2x2 Bayer guide extraction (replaces 8192-cell chunks).</li>
 *   <li>{@link #RAW_FUSE_CS}: Poisson-Gaussian ({@code SENSOR_NOISE_PROFILE}) multi-frame HDR+/AEB fusion.</li>
 *   <li>{@link #RAW_ANISO_SR_CS}: Wronski structure-tensor anisotropic 1.5x Bayer super-resolution.</li>
 *   <li>{@link #RAW_DEMOSAIC_PROPHOTO_CS}: 5x5 Malvar-He-Cutler demosaic + LSC + ProPhoto-RGB linear
 *       intermediate tone-mapping into Display P3/sRGB + linear HDR peak buffer for Gainmap synthesis.</li>
 * </ol>
 */
public final class GpuRawPipeline {
    private static final int SSBO = GLES31.GL_SHADER_STORAGE_BUFFER;
    private static final int STREAM_DRAW = 0x88E0;
    private static final int STREAM_READ = 0x88E1;
    private static final int MAP_READ_BIT = 0x0001;
    private static final int COMPILE_STATUS = 0x8B81;
    private static final int LINK_STATUS = 0x8B82;
    private static final int GL_VERSION_ENUM = 0x1F02;

    static final int WG_2D = 8;

    static final String GUIDE_PYRAMID_CS = "#version 310 es\n"
            + "precision highp float;\n"
            + "precision highp int;\n"
            + "layout(local_size_x=8, local_size_y=8) in;\n"
            + "layout(std430, binding=0) readonly buffer RawPacked { uint rawWords[]; };\n"
            + "layout(std430, binding=1) writeonly buffer GuideOut { float guide[]; };\n"
            + "uniform int width, height;\n"
            + "uniform vec4 black4, invRange4;\n"
            + "float readDn(int x, int y) {\n"
            + "  int idx = y * width + x;\n"
            + "  uint word = rawWords[idx >> 1];\n"
            + "  uint dn = ((idx & 1) == 0) ? (word & 65535u) : (word >> 16);\n"
            + "  return float(dn);\n"
            + "}\n"
            + "void main() {\n"
            + "  int gx = int(gl_GlobalInvocationID.x);\n"
            + "  int gy = int(gl_GlobalInvocationID.y);\n"
            + "  int gw = width >> 1;\n"
            + "  int gh = height >> 1;\n"
            + "  if (gx >= gw || gy >= gh) return;\n"
            + "  int x = gx << 1;\n"
            + "  int y = gy << 1;\n"
            + "  vec4 dn = vec4(readDn(x, y), readDn(x + 1, y), readDn(x, y + 1), readDn(x + 1, y + 1));\n"
            + "  guide[gy * gw + gx] = dot((dn - black4) * invRange4, vec4(0.25));\n"
            + "}\n";

    static final String RAW_FUSE_CS = "#version 310 es\n"
            + "precision highp float;\n"
            + "precision highp int;\n"
            + "layout(local_size_x=8, local_size_y=8) in;\n"
            + "layout(std430, binding=0) readonly buffer AnchorRaw { uint anchorWords[]; };\n"
            + "layout(std430, binding=1) readonly buffer FrameRaw { uint frameWords[]; };\n"
            + "layout(std430, binding=2) readonly buffer TileShifts { vec2 tileShift[]; };\n"
            + "layout(std430, binding=3) buffer AccumBuf { vec2 accum[]; };\n"
            + "uniform int width, height, tileCols, mode, frameIdx;\n"
            + "uniform float expScale, noiseVar, whiteLevel;\n"
            + "uniform vec4 anchorBlack, anchorInv, frameBlack, frameInv;\n"
            + "uniform vec4 anchorNoiseA, anchorNoiseB, frameNoiseA, frameNoiseB;\n"
            + "float readWord(uint word, int odd) { return float(odd == 0 ? (word & 65535u) : (word >> 16)); }\n"
            + "float readAnchorLin(int x, int y, int phase) {\n"
            + "  int idx = y * width + x;\n"
            + "  float dn = readWord(anchorWords[idx >> 1], idx & 1);\n"
            + "  return (dn - anchorBlack[phase]) * anchorInv[phase];\n"
            + "}\n"
            + "float readFrameLin(int x, int y, int phase) {\n"
            + "  int idx = y * width + x;\n"
            + "  float dn = readWord(frameWords[idx >> 1], idx & 1);\n"
            + "  return (dn - frameBlack[phase]) * frameInv[phase];\n"
            + "}\n"
            + "float sampleFramePhase(float x, float y, int phase) {\n"
            + "  int px = phase & 1;\n"
            + "  int py = phase >> 1;\n"
            + "  int lastX = width - 1 - ((width - 1 - px) & 1);\n"
            + "  int lastY = height - 2 + py;\n"
            + "  float u = clamp((x - float(px)) * 0.5, 0.0, float((lastX - px) >> 1));\n"
            + "  float v = clamp((y - float(py)) * 0.5, 0.0, float((height >> 1) - 1));\n"
            + "  int col = int(floor(u));\n"
            + "  int row = int(floor(v));\n"
            + "  int x0 = (col << 1) + px;\n"
            + "  int y0 = (row << 1) + py;\n"
            + "  int x1 = min(x0 + 2, lastX);\n"
            + "  int y1 = min(y0 + 2, lastY);\n"
            + "  float fx = u - float(col);\n"
            + "  float fy = v - float(row);\n"
            + "  float t = mix(readFrameLin(x0, y0, phase), readFrameLin(x1, y0, phase), fx);\n"
            + "  float b = mix(readFrameLin(x0, y1, phase), readFrameLin(x1, y1, phase), fx);\n"
            + "  return mix(t, b, fy);\n"
            + "}\n"
            + "void main() {\n"
            + "  int x = int(gl_GlobalInvocationID.x);\n"
            + "  int y = int(gl_GlobalInvocationID.y);\n"
            + "  if (x >= width || y >= height) return;\n"
            + "  int idx = y * width + x;\n"
            + "  int phase = ((y & 1) << 1) | (x & 1);\n"
            + "  float refVal = readAnchorLin(x, y, phase);\n"
            + "  if (frameIdx == 0) {\n"
            + "    float w0 = 1.0;\n"
            + "    if (mode == 2) {\n"
            + "      float safe = clamp((1.0 - refVal) / 0.08, 0.0, 1.0);\n"
            + "      if (refVal >= 1.0 - 0.5 * anchorInv[phase]) safe = 0.0;\n"
            + "      w0 = safe * safe;\n"
            + "    }\n"
            + "    accum[idx] = vec2(refVal * w0, w0);\n"
            + "    return;\n"
            + "  }\n"
            + "  int tile = (y >> 4) * tileCols + (x >> 4);\n"
            + "  vec2 sh = tileShift[tile];\n"
            + "  float sx = float(x) + sh.x;\n"
            + "  float sy = float(y) + sh.y;\n"
            + "  if (sx < 0.0 || sy < 0.0 || sx > float(width - 1) || sy > float(height - 1)) return;\n"
            + "  float v = sampleFramePhase(sx, sy, phase);\n"
            + "  float rad = v * expScale;\n"
            + "  float refClamp = clamp(refVal, 0.0, 1.0);\n"
            + "  float fClamp = clamp(refVal / max(1e-6, expScale), 0.0, 1.0);\n"
            + "  float aVar = anchorNoiseA[phase] * refClamp + anchorNoiseB[phase];\n"
            + "  float fVar = (frameNoiseA[phase] * fClamp + frameNoiseB[phase]) * expScale * expScale;\n"
            + "  float physVar = 3.0 * (aVar + fVar);\n"
            + "  float effVar = physVar > 0.0 ? (0.5 * noiseVar + 0.5 * physVar) : noiseVar;\n"
            + "  float w = 1.0;\n"
            + "  if (mode == 2) {\n"
            + "    float safe = clamp((1.0 - v) / 0.08, 0.0, 1.0);\n"
            + "    if (v >= 1.0 - 0.5 * frameInv[phase]) safe = 0.0;\n"
            + "    w = (safe * safe) / max(1e-6, expScale * expScale);\n"
            + "    if (refVal < 0.85) {\n"
            + "      float diff = rad - refVal;\n"
            + "      float ratio = (diff * diff) / max(effVar, 0.000016);\n"
            + "      w = ratio > 25.0 ? 0.0 : w / (1.0 + 0.25 * ratio);\n"
            + "    }\n"
            + "  } else if (mode == 1) {\n"
            + "    float diff = rad - refVal;\n"
            + "    float ratio = (diff * diff) / max(1e-8, effVar);\n"
            + "    w = ratio > 25.0 ? 0.0 : 1.0 / (1.0 + ratio);\n"
            + "  }\n"
            + "  vec2 prev = accum[idx];\n"
            + "  accum[idx] = vec2(prev.x + rad * w, prev.y + w);\n"
            + "}\n";

    static final String RAW_ANISO_SR_CS = "#version 310 es\n"
            + "precision highp float;\n"
            + "precision highp int;\n"
            + "layout(local_size_x=8, local_size_y=8) in;\n"
            + "layout(std430, binding=0) readonly buffer AnchorRaw { uint anchorWords[]; };\n"
            + "layout(std430, binding=1) readonly buffer FrameRaw { uint frameWords[]; };\n"
            + "layout(std430, binding=2) readonly buffer TileShifts { vec4 tileInfo[]; };\n"
            + "layout(std430, binding=3) buffer AccumBuf { vec2 accum[]; };\n"
            + "uniform int inW, inH, outW, outH, tileCols, frameIdx;\n"
            + "uniform float expScale, noiseVar;\n"
            + "uniform vec4 anchorBlack, anchorInv, frameBlack, frameInv;\n"
            + "float readWord(uint word, int odd) { return float(odd == 0 ? (word & 65535u) : (word >> 16)); }\n"
            + "float readAnchorLin(int x, int y, int phase) {\n"
            + "  int idx = y * inW + x;\n"
            + "  return (readWord(anchorWords[idx >> 1], idx & 1) - anchorBlack[phase]) * anchorInv[phase];\n"
            + "}\n"
            + "float readFrameLin(int x, int y, int phase) {\n"
            + "  int idx = y * inW + x;\n"
            + "  return (readWord(frameWords[idx >> 1], idx & 1) - frameBlack[phase]) * frameInv[phase];\n"
            + "}\n"
            + "float quadLuma(int qx, int qy) {\n"
            + "  return 0.25 * (readAnchorLin(qx, qy, 0) + readAnchorLin(qx + 1, qy, 1)\n"
            + "       + readAnchorLin(qx, qy + 1, 2) + readAnchorLin(qx + 1, qy + 1, 3));\n"
            + "}\n"
            + "void main() {\n"
            + "  int ox = int(gl_GlobalInvocationID.x);\n"
            + "  int oy = int(gl_GlobalInvocationID.y);\n"
            + "  if (ox >= outW || oy >= outH) return;\n"
            + "  int outIdx = oy * outW + ox;\n"
            + "  int phase = ((oy & 1) << 1) | (ox & 1);\n"
            + "  int px = phase & 1;\n"
            + "  int py = phase >> 1;\n"
            + "  float sxBase = (float(ox) + 0.5) * float(inW) / float(outW) - 0.5;\n"
            + "  float syBase = (float(oy) + 0.5) * float(inH) / float(outH) - 0.5;\n"
            + "  int tileX = clamp(int(floor(sxBase)) >> 4, 0, tileCols - 1);\n"
            + "  int tileY = max(0, int(floor(syBase)) >> 4);\n"
            + "  vec4 info = tileInfo[tileY * tileCols + tileX];\n"
            + "  if (frameIdx > 0 && info.z > 0.5) return;\n"
            + "  float sx = sxBase + info.x;\n"
            + "  float sy = syBase + info.y;\n"
            + "  int qx = clamp(int(round(sxBase)) & ~1, 2, max(2, inW - 4));\n"
            + "  int qy = clamp(int(round(syBase)) & ~1, 2, max(2, inH - 4));\n"
            + "  float gx = 0.5 * (quadLuma(qx + 2, qy) - quadLuma(qx - 2, qy));\n"
            + "  float gy = 0.5 * (quadLuma(qx, qy + 2) - quadLuma(qx, qy - 2));\n"
            + "  float mag = length(vec2(gx, gy));\n"
            + "  vec2 n = mag > 0.008 ? vec2(gx, gy) / mag : vec2(1.0, 0.0);\n"
            + "  float a = clamp((mag - 0.008) / 0.055, 0.0, 1.0);\n"
            + "  float sigN = 0.49 - 0.11 * a;\n"
            + "  float sigT = 0.49 + 0.16 * a;\n"
            + "  float invN2 = 0.5 / (sigN * sigN);\n"
            + "  float invT2 = 0.5 / (sigT * sigT);\n"
            + "  int x0 = (int(floor((sx - float(px)) * 0.5)) << 1) + px;\n"
            + "  int y0 = (int(floor((sy - float(py)) * 0.5)) << 1) + py;\n"
            + "  float refVal = readAnchorLin(clamp(x0, px, inW - 2 + px), clamp(y0, py, inH - 2 + py), phase);\n"
            + "  float effVar = max(noiseVar, 0.001024);\n"
            + "  float addVal = 0.0;\n"
            + "  float addW = 0.0;\n"
            + "  for (int yy = y0; yy <= y0 + 2; yy += 2) {\n"
            + "    if (yy < 0 || yy >= inH) continue;\n"
            + "    float dy = float(yy) - sy;\n"
            + "    for (int xx = x0; xx <= x0 + 2; xx += 2) {\n"
            + "      if (xx < 0 || xx >= inW) continue;\n"
            + "      float rad = readFrameLin(xx, yy, phase) * expScale;\n"
            + "      if (frameIdx > 0) {\n"
            + "        float diff = rad - refVal;\n"
            + "        if ((diff * diff) / effVar > 25.0) continue;\n"
            + "      }\n"
            + "      float dx = float(xx) - sx;\n"
            + "      float dn = dx * n.x + dy * n.y;\n"
            + "      float dt = -dx * n.y + dy * n.x;\n"
            + "      float w = exp(-(dn * dn * invN2 + dt * dt * invT2));\n"
            + "      addVal += rad * w;\n"
            + "      addW += w;\n"
            + "    }\n"
            + "  }\n"
            + "  vec2 prev = frameIdx == 0 ? vec2(0.0) : accum[outIdx];\n"
            + "  accum[outIdx] = vec2(prev.x + addVal, prev.y + addW);\n"
            + "}\n";

    static final String RAW_DEMOSAIC_PROPHOTO_CS = "#version 310 es\n"
            + "precision highp float;\n"
            + "precision highp int;\n"
            + "layout(local_size_x=8, local_size_y=8) in;\n"
            + "layout(std430, binding=0) readonly buffer RawIn { int rawDn[]; };\n"
            + "layout(std430, binding=1) readonly buffer ParamsBuf { float params[]; };\n"
            + "layout(std430, binding=2) readonly buffer LscBuf { float lscGrid[]; };\n"
            + "layout(std430, binding=3) writeonly buffer ArgbOut { uint argbOut[]; };\n"
            + "layout(std430, binding=4) writeonly buffer PeakOut { float peakOut[]; };\n"
            + "uniform int width, height, cfaPattern, lscCols, lscRows;\n"
            + "int siteColor(int site) {\n"
            + "  if (cfaPattern == 0) return site == 0 ? 0 : (site == 3 ? 2 : 1);\n"
            + "  if (cfaPattern == 1) return site == 1 ? 0 : (site == 2 ? 2 : 1);\n"
            + "  if (cfaPattern == 2) return site == 2 ? 0 : (site == 1 ? 2 : 1);\n"
            + "  return site == 3 ? 0 : (site == 0 ? 2 : 1);\n"
            + "}\n"
            + "float sampleMosaic(int x, int y) {\n"
            + "  int cx = clamp(x, 0, width - 1);\n"
            + "  int cy = clamp(y, 0, height - 1);\n"
            + "  int site = ((cy & 1) << 1) | (cx & 1);\n"
            + "  int color = siteColor(site);\n"
            + "  float black = params[site];\n"
            + "  float invRange = params[4 + site];\n"
            + "  float wb = params[8 + color];\n"
            + "  float val = clamp((float(rawDn[cy * width + cx]) - black) * invRange, 0.0, 1.0) * wb;\n"
            + "  if (lscCols >= 2 && lscRows >= 2) {\n"
            + "    bool grRow = (((cy & 1) == 0) != (cfaPattern >= 2));\n"
            + "    int ch = color == 0 ? 0 : (color == 2 ? 3 : (grRow ? 1 : 2));\n"
            + "    float lx = float(cx) * float(lscCols - 1) / float(max(1, width - 1));\n"
            + "    float ly = float(cy) * float(lscRows - 1) / float(max(1, height - 1));\n"
            + "    int x0 = min(lscCols - 2, int(lx));\n"
            + "    int y0 = min(lscRows - 2, int(ly));\n"
            + "    float fx = lx - float(x0);\n"
            + "    float fy = ly - float(y0);\n"
            + "    int i00 = ((y0 * lscCols + x0) << 2) + ch;\n"
            + "    int i10 = i00 + 4;\n"
            + "    int i01 = i00 + (lscCols << 2);\n"
            + "    int i11 = i01 + 4;\n"
            + "    float g = mix(mix(lscGrid[i00], lscGrid[i10], fx), mix(lscGrid[i01], lscGrid[i11], fx), fy);\n"
            + "    val *= clamp(g, 0.8, 8.0);\n"
            + "  }\n"
            + "  return val;\n"
            + "}\n"
            + "vec3 encodeSrgb(vec3 l) {\n"
            + "  l = clamp(l, 0.0, 1.0);\n"
            + "  bvec3 lo = lessThanEqual(l, vec3(0.0031308));\n"
            + "  return mix(1.055 * pow(l, vec3(1.0 / 2.4)) - 0.055, 12.92 * l, lo);\n"
            + "}\n"
            + "void main() {\n"
            + "  int x = int(gl_GlobalInvocationID.x);\n"
            + "  int y = int(gl_GlobalInvocationID.y);\n"
            + "  if (x >= width || y >= height) return;\n"
            + "  int site = ((y & 1) << 1) | (x & 1);\n"
            + "  int color = siteColor(site);\n"
            + "  float c = sampleMosaic(x, y);\n"
            + "  float h1 = sampleMosaic(x - 1, y) + sampleMosaic(x + 1, y);\n"
            + "  float v1 = sampleMosaic(x, y - 1) + sampleMosaic(x, y + 1);\n"
            + "  float diag = sampleMosaic(x - 1, y - 1) + sampleMosaic(x + 1, y - 1)\n"
            + "             + sampleMosaic(x - 1, y + 1) + sampleMosaic(x + 1, y + 1);\n"
            + "  bool interior = (x >= 2 && x < width - 2 && y >= 2 && y < height - 2);\n"
            + "  float h2 = interior ? (sampleMosaic(x - 2, y) + sampleMosaic(x + 2, y)) : 0.0;\n"
            + "  float v2 = interior ? (sampleMosaic(x, y - 2) + sampleMosaic(x, y + 2)) : 0.0;\n"
            + "  float r, g, b;\n"
            + "  if (color == 1) {\n"
            + "    g = c;\n"
            + "    float hv = interior ? (5.0 * c + 4.0 * h1 - diag - h2 + 0.5 * v2) * 0.125 : h1 * 0.5;\n"
            + "    float vv = interior ? (5.0 * c + 4.0 * v1 - diag - v2 + 0.5 * h2) * 0.125 : v1 * 0.5;\n"
            + "    bool redH = (siteColor(site ^ 1) == 0);\n"
            + "    r = redH ? hv : vv;\n"
            + "    b = redH ? vv : hv;\n"
            + "  } else {\n"
            + "    g = interior ? (4.0 * c + 2.0 * (h1 + v1) - h2 - v2) * 0.125 : (h1 + v1) * 0.25;\n"
            + "    float opp = interior ? (6.0 * c + 2.0 * diag - 1.5 * (h2 + v2)) * 0.125 : diag * 0.25;\n"
            + "    r = (color == 0) ? c : opp;\n"
            + "    b = (color == 2) ? c : opp;\n"
            + "  }\n"
            + "  // Stage 1: Sensor RGB -> ProPhoto-RGB linear working space (params[11..19]).\n"
            + "  vec3 cam = vec3(r, g, b);\n"
            + "  vec3 pro = vec3(\n"
            + "    params[11] * cam.r + params[12] * cam.g + params[13] * cam.b,\n"
            + "    params[14] * cam.r + params[15] * cam.g + params[16] * cam.b,\n"
            + "    params[17] * cam.r + params[18] * cam.g + params[19] * cam.b);\n"
            + "  pro = max(pro, vec3(0.0));\n"
            + "  float proPeak = max(pro.r, max(pro.g, pro.b));\n"
            + "  int idx = y * width + x;\n"
            + "  peakOut[idx] = proPeak;\n"
            + "  // Stage 2: Chroma-preserving ProPhoto highlight shoulder.\n"
            + "  float scale = 1.0;\n"
            + "  if (proPeak > 0.84) {\n"
            + "    float ex = proPeak - 0.84;\n"
            + "    scale = (0.84 + 0.16 * (ex / (0.16 + ex))) / proPeak;\n"
            + "  }\n"
            + "  pro *= scale;\n"
            + "  // Stage 3: ProPhoto linear -> Output gamut (Display P3 or sRGB, params[20..28]).\n"
            + "  vec3 outLin = vec3(\n"
            + "    params[20] * pro.r + params[21] * pro.g + params[22] * pro.b,\n"
            + "    params[23] * pro.r + params[24] * pro.g + params[25] * pro.b,\n"
            + "    params[26] * pro.r + params[27] * pro.g + params[28] * pro.b);\n"
            + "  // Soft gamut compression toward luminance prevents neon/red/cyan channel clipping.\n"
            + "  float outLuma = max(0.0, dot(outLin, vec3(0.22897, 0.69174, 0.07929)));\n"
            + "  float minCh = min(outLin.r, min(outLin.g, outLin.b));\n"
            + "  if (minCh < 0.0 && outLuma > 1e-5) {\n"
            + "    float pull = outLuma / (outLuma - minCh);\n"
            + "    outLin = mix(vec3(outLuma), outLin, clamp(pull, 0.0, 1.0));\n"
            + "  }\n"
            + "  float maxCh = max(outLin.r, max(outLin.g, outLin.b));\n"
            + "  if (maxCh > 1.0) outLin /= maxCh;\n"
            + "  vec3 enc = encodeSrgb(outLin);\n"
            + "  uint R = uint(clamp(int(round(enc.r * 255.0)), 0, 255));\n"
            + "  uint G = uint(clamp(int(round(enc.g * 255.0)), 0, 255));\n"
            + "  uint B = uint(clamp(int(round(enc.b * 255.0)), 0, 255));\n"
            + "  argbOut[idx] = 0xFF000000u | (R << 16) | (G << 8) | B;\n"
            + "}\n";

    private GpuRawPipeline() {}

    static boolean isCurrentContextComputeCapable() {
        try {
            if (EGL14.eglGetCurrentContext() == null
                    || EGL14.EGL_NO_CONTEXT.equals(EGL14.eglGetCurrentContext())) {
                return false;
            }
            String ver = GLES31.glGetString(GL_VERSION_ENUM);
            return ver != null && (ver.contains("OpenGL ES 3.1") || ver.contains("OpenGL ES 3.2"));
        } catch (RuntimeException | LinkageError ignored) {
            return false;
        }
    }

    static int compileComputeProgram(String source) {
        if (!GpuComputeContext.isDriverSafeComputeSource(source, WG_2D, WG_2D, 1)) return 0;
        int shader = 0;
        int program = 0;
        try {
            shader = GLES31.glCreateShader(GLES31.GL_COMPUTE_SHADER);
            if (shader == 0) return 0;
            GLES31.glShaderSource(shader, source);
            GLES31.glCompileShader(shader);
            int[] ok = new int[1];
            GLES31.glGetShaderiv(shader, COMPILE_STATUS, ok, 0);
            if (ok[0] == 0) {
                GLES31.glDeleteShader(shader);
                return 0;
            }
            program = GLES31.glCreateProgram();
            if (program == 0) {
                GLES31.glDeleteShader(shader);
                return 0;
            }
            GLES31.glAttachShader(program, shader);
            GLES31.glLinkProgram(program);
            GLES31.glGetProgramiv(program, LINK_STATUS, ok, 0);
            GLES31.glDeleteShader(shader);
            shader = 0;
            if (ok[0] == 0) {
                GLES31.glDeleteProgram(program);
                return 0;
            }
            return program;
        } catch (RuntimeException | LinkageError ignored) {
            if (program != 0) try { GLES31.glDeleteProgram(program); } catch (Throwable t) {}
            if (shader != 0) try { GLES31.glDeleteShader(shader); } catch (Throwable t) {}
            return 0;
        }
    }

    /**
     * Full-frame 2x2 Bayer guide extraction in one Adreno compute dispatch (replaces chunked
     * 8192-cell uploads). Writes {@code (w/2) * (h/2)} normalized luma floats into {@code dst}.
     */
    static boolean buildGuideFullFrame(short[] rawData, int width, int height,
                                       float[] black4, float[] invRange4, float[] dst) {
        if (!isCurrentContextComputeCapable() || rawData == null || dst == null
                || (width & 1) != 0 || (height & 1) != 0) {
            return false;
        }
        int gw = width >> 1;
        int gh = height >> 1;
        if (dst.length < gw * gh || rawData.length < width * height) return false;

        int program = 0;
        int[] ssbo = new int[2];
        try {
            program = compileComputeProgram(GUIDE_PYRAMID_CS);
            if (program == 0) return false;
            GLES31.glGenBuffers(2, ssbo, 0);
            if (ssbo[0] == 0 || ssbo[1] == 0) return false;

            int wordCount = (width * height + 1) >> 1;
            ByteBuffer inBuf = ByteBuffer.allocateDirect(wordCount * 4).order(ByteOrder.nativeOrder());
            IntBuffer intView = inBuf.asIntBuffer();
            for (int i = 0; i < width * height; i += 2) {
                int lo = rawData[i] & 0xFFFF;
                int hi = (i + 1 < rawData.length) ? (rawData[i + 1] & 0xFFFF) : 0;
                intView.put(lo | (hi << 16));
            }
            inBuf.rewind();

            GLES31.glBindBuffer(SSBO, ssbo[0]);
            GLES31.glBufferData(SSBO, wordCount * 4, inBuf, STREAM_DRAW);
            GLES31.glBindBufferBase(SSBO, 0, ssbo[0]);

            int outBytes = gw * gh * 4;
            GLES31.glBindBuffer(SSBO, ssbo[1]);
            GLES31.glBufferData(SSBO, outBytes, null, STREAM_READ);
            GLES31.glBindBufferBase(SSBO, 1, ssbo[1]);

            GLES31.glUseProgram(program);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "width"), width);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "height"), height);
            GLES31.glUniform4fv(GLES31.glGetUniformLocation(program, "black4"), 1, black4, 0);
            GLES31.glUniform4fv(GLES31.glGetUniformLocation(program, "invRange4"), 1, invRange4, 0);

            GLES31.glDispatchCompute((gw + WG_2D - 1) / WG_2D, (gh + WG_2D - 1) / WG_2D, 1);
            GLES31.glMemoryBarrier(GLES31.GL_BUFFER_UPDATE_BARRIER_BIT | GLES31.GL_SHADER_STORAGE_BARRIER_BIT);
            if (GLES31.glGetError() != 0) return false;

            GLES31.glBindBuffer(SSBO, ssbo[1]);
            Buffer mapped = GLES31.glMapBufferRange(SSBO, 0, outBytes, MAP_READ_BIT);
            if (mapped == null) return false;
            boolean intact;
            try {
                ((ByteBuffer) mapped).order(ByteOrder.nativeOrder()).asFloatBuffer().get(dst, 0, gw * gh);
            } finally {
                intact = GLES31.glUnmapBuffer(SSBO);
            }
            return intact && GLES31.glGetError() == 0;
        } catch (RuntimeException | LinkageError ignored) {
            return false;
        } finally {
            cleanup(program, ssbo);
        }
    }

    /**
     * Multi-frame Poisson-Gaussian HDR+/AEB fusion on Adreno 735 GPU.
     * Returns fused unsigned DN Bayer buffer, or {@code null} to fall back to CPU fusion.
     */
    static int[] fuseFramesGpu(short[][] frameData, int used, int width, int height,
                               int tileCols, int mode,
                               float[][] blacks, float[][] invRanges,
                               float[][] noiseA, float[][] noiseB,
                               float[] scales, float[] noiseVars,
                               float[][] tileDx, float[][] tileDy,
                               double headroom, float whiteOut) {
        if (!isCurrentContextComputeCapable() || used < 2 || (mode != 1 && mode != 2)) {
            return null;
        }
        int pixels = width * height;
        int wordCount = (pixels + 1) >> 1;
        int program = 0;
        int[] ssbo = new int[4];
        try {
            program = compileComputeProgram(RAW_FUSE_CS);
            if (program == 0) return null;
            GLES31.glGenBuffers(4, ssbo, 0);
            if (ssbo[0] == 0 || ssbo[1] == 0 || ssbo[2] == 0 || ssbo[3] == 0) return null;

            ByteBuffer rawBuf = ByteBuffer.allocateDirect(wordCount * 4).order(ByteOrder.nativeOrder());
            packShortPairs(frameData[0], pixels, rawBuf);
            GLES31.glBindBuffer(SSBO, ssbo[0]);
            GLES31.glBufferData(SSBO, wordCount * 4, rawBuf, STREAM_DRAW);
            GLES31.glBindBufferBase(SSBO, 0, ssbo[0]);

            GLES31.glBindBuffer(SSBO, ssbo[3]);
            GLES31.glBufferData(SSBO, pixels * 8, null, STREAM_READ);
            GLES31.glBindBufferBase(SSBO, 3, ssbo[3]);

            float[] zero4 = {0f, 0f, 0f, 0f};
            GLES31.glUseProgram(program);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "width"), width);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "height"), height);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "tileCols"), tileCols);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "mode"), mode);
            GLES31.glUniform1f(GLES31.glGetUniformLocation(program, "whiteLevel"), whiteOut);
            GLES31.glUniform4fv(GLES31.glGetUniformLocation(program, "anchorBlack"), 1, blacks[0], 0);
            GLES31.glUniform4fv(GLES31.glGetUniformLocation(program, "anchorInv"), 1, invRanges[0], 0);
            GLES31.glUniform4fv(GLES31.glGetUniformLocation(program, "anchorNoiseA"), 1,
                    noiseA[0] != null ? noiseA[0] : zero4, 0);
            GLES31.glUniform4fv(GLES31.glGetUniformLocation(program, "anchorNoiseB"), 1,
                    noiseB[0] != null ? noiseB[0] : zero4, 0);

            int groupsX = (width + WG_2D - 1) / WG_2D;
            int groupsY = (height + WG_2D - 1) / WG_2D;
            int tileCount = tileDx[0].length;
            ByteBuffer shiftBuf = ByteBuffer.allocateDirect(Math.max(1, tileCount) * 8).order(ByteOrder.nativeOrder());

            for (int f = 0; f < used; f++) {
                packShortPairs(frameData[f], pixels, rawBuf);
                GLES31.glBindBuffer(SSBO, ssbo[1]);
                GLES31.glBufferData(SSBO, wordCount * 4, rawBuf, STREAM_DRAW);
                GLES31.glBindBufferBase(SSBO, 1, ssbo[1]);

                shiftBuf.clear();
                FloatBuffer sf = shiftBuf.asFloatBuffer();
                for (int t = 0; t < tileCount; t++) {
                    sf.put(tileDx[f][t]);
                    sf.put(tileDy[f][t]);
                }
                shiftBuf.rewind();
                GLES31.glBindBuffer(SSBO, ssbo[2]);
                GLES31.glBufferData(SSBO, tileCount * 8, shiftBuf, STREAM_DRAW);
                GLES31.glBindBufferBase(SSBO, 2, ssbo[2]);

                GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "frameIdx"), f);
                GLES31.glUniform1f(GLES31.glGetUniformLocation(program, "expScale"), scales[f]);
                GLES31.glUniform1f(GLES31.glGetUniformLocation(program, "noiseVar"), noiseVars[f]);
                GLES31.glUniform4fv(GLES31.glGetUniformLocation(program, "frameBlack"), 1, blacks[f], 0);
                GLES31.glUniform4fv(GLES31.glGetUniformLocation(program, "frameInv"), 1, invRanges[f], 0);
                GLES31.glUniform4fv(GLES31.glGetUniformLocation(program, "frameNoiseA"), 1,
                        noiseA[f] != null ? noiseA[f] : zero4, 0);
                GLES31.glUniform4fv(GLES31.glGetUniformLocation(program, "frameNoiseB"), 1,
                        noiseB[f] != null ? noiseB[f] : zero4, 0);

                GLES31.glDispatchCompute(groupsX, groupsY, 1);
                GLES31.glMemoryBarrier(GLES31.GL_SHADER_STORAGE_BARRIER_BIT | GLES31.GL_BUFFER_UPDATE_BARRIER_BIT);
                if (GLES31.glGetError() != 0) return null;
            }

            GLES31.glBindBuffer(SSBO, ssbo[3]);
            Buffer mapped = GLES31.glMapBufferRange(SSBO, 0, pixels * 8, MAP_READ_BIT);
            if (mapped == null) return null;
            float[] acc = new float[pixels * 2];
            boolean intact;
            try {
                ((ByteBuffer) mapped).order(ByteOrder.nativeOrder()).asFloatBuffer().get(acc);
            } finally {
                intact = GLES31.glUnmapBuffer(SSBO);
            }
            if (!intact || GLES31.glGetError() != 0) return null;

            int[] out = new int[pixels];
            int[] minDn = new int[4];
            for (int p = 0; p < 4; p++) minDn[p] = (int) Math.ceil(blacks[0][p]);
            int maxDn = (int) Math.floor(whiteOut);
            for (int y = 0; y < height; y++) {
                int row = y * width;
                int py = (y & 1) << 1;
                for (int x = 0; x < width; x++) {
                    int idx = row + x;
                    int p = py | (x & 1);
                    float sum = acc[idx * 2];
                    float w = acc[idx * 2 + 1];
                    double sig;
                    if (w > 1e-6f) {
                        sig = sum / w;
                    } else {
                        sig = ((frameData[0][idx] & 0xFFFF) - blacks[0][p]) * invRanges[0][p];
                    }
                    double frac = Math.max(0.0, Math.min(1.0, sig / headroom));
                    int dn = (int) Math.round(blacks[0][p] + frac * (whiteOut - blacks[0][p]));
                    out[idx] = Math.max(minDn[p], Math.min(maxDn, dn));
                }
            }
            return out;
        } catch (RuntimeException | LinkageError ignored) {
            return null;
        } finally {
            cleanup(program, ssbo);
        }
    }

    /**
     * Full GPU Malvar-He-Cutler demosaic + LSC + ProPhoto-RGB linear intermediate gamut mapping
     * + Display P3/sRGB encoding + linear peak buffer extraction for Ultra HDR Gainmap synthesis.
     */
    static int[] demosaicWideGamutGpu(int[] raw, int width, int height, int cfaPattern,
                                      float[] black4, float whiteLevel, float[] wb3,
                                      float[] sensorToProPhoto3x3, float[] proPhotoToOut3x3,
                                      float[] lscGrid4, int lscCols, int lscRows,
                                      float[] outLinearPeak) {
        if (!isCurrentContextComputeCapable() || raw == null || width < 4 || height < 4
                || sensorToProPhoto3x3 == null || proPhotoToOut3x3 == null
                || raw.length < width * height) {
            return null;
        }
        int pixels = width * height;
        int program = 0;
        int[] ssbo = new int[5];
        try {
            program = compileComputeProgram(RAW_DEMOSAIC_PROPHOTO_CS);
            if (program == 0) return null;
            GLES31.glGenBuffers(5, ssbo, 0);
            for (int id : ssbo) if (id == 0) return null;

            ByteBuffer rawBuf = ByteBuffer.allocateDirect(pixels * 4).order(ByteOrder.nativeOrder());
            rawBuf.asIntBuffer().put(raw, 0, pixels);
            rawBuf.rewind();
            GLES31.glBindBuffer(SSBO, ssbo[0]);
            GLES31.glBufferData(SSBO, pixels * 4, rawBuf, STREAM_DRAW);
            GLES31.glBindBufferBase(SSBO, 0, ssbo[0]);

            float[] params = new float[29];
            for (int i = 0; i < 4; i++) {
                params[i] = black4[i];
                params[4 + i] = 1f / Math.max(1f, whiteLevel - black4[i]);
            }
            params[8] = wb3[0];
            params[9] = wb3[1];
            params[10] = wb3[2];
            System.arraycopy(sensorToProPhoto3x3, 0, params, 11, 9);
            System.arraycopy(proPhotoToOut3x3, 0, params, 20, 9);
            ByteBuffer pBuf = ByteBuffer.allocateDirect(params.length * 4).order(ByteOrder.nativeOrder());
            pBuf.asFloatBuffer().put(params);
            pBuf.rewind();
            GLES31.glBindBuffer(SSBO, ssbo[1]);
            GLES31.glBufferData(SSBO, params.length * 4, pBuf, STREAM_DRAW);
            GLES31.glBindBufferBase(SSBO, 1, ssbo[1]);

            boolean hasLsc = lscGrid4 != null && lscCols >= 2 && lscRows >= 2
                    && lscGrid4.length >= lscCols * lscRows * 4;
            int lscLen = hasLsc ? (lscCols * lscRows * 4) : 4;
            ByteBuffer lscBuf = ByteBuffer.allocateDirect(lscLen * 4).order(ByteOrder.nativeOrder());
            if (hasLsc) {
                lscBuf.asFloatBuffer().put(lscGrid4, 0, lscLen);
            } else {
                lscBuf.asFloatBuffer().put(new float[]{1f, 1f, 1f, 1f});
            }
            lscBuf.rewind();
            GLES31.glBindBuffer(SSBO, ssbo[2]);
            GLES31.glBufferData(SSBO, lscLen * 4, lscBuf, STREAM_DRAW);
            GLES31.glBindBufferBase(SSBO, 2, ssbo[2]);

            GLES31.glBindBuffer(SSBO, ssbo[3]);
            GLES31.glBufferData(SSBO, pixels * 4, null, STREAM_READ);
            GLES31.glBindBufferBase(SSBO, 3, ssbo[3]);

            GLES31.glBindBuffer(SSBO, ssbo[4]);
            GLES31.glBufferData(SSBO, pixels * 4, null, STREAM_READ);
            GLES31.glBindBufferBase(SSBO, 4, ssbo[4]);

            GLES31.glUseProgram(program);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "width"), width);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "height"), height);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "cfaPattern"), cfaPattern);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "lscCols"), hasLsc ? lscCols : 0);
            GLES31.glUniform1i(GLES31.glGetUniformLocation(program, "lscRows"), hasLsc ? lscRows : 0);

            GLES31.glDispatchCompute((width + WG_2D - 1) / WG_2D, (height + WG_2D - 1) / WG_2D, 1);
            GLES31.glMemoryBarrier(GLES31.GL_BUFFER_UPDATE_BARRIER_BIT | GLES31.GL_SHADER_STORAGE_BARRIER_BIT);
            if (GLES31.glGetError() != 0) return null;

            int[] argb = new int[pixels];
            GLES31.glBindBuffer(SSBO, ssbo[3]);
            Buffer mappedArgb = GLES31.glMapBufferRange(SSBO, 0, pixels * 4, MAP_READ_BIT);
            if (mappedArgb == null) return null;
            boolean okArgb;
            try {
                ((ByteBuffer) mappedArgb).order(ByteOrder.nativeOrder()).asIntBuffer().get(argb);
            } finally {
                okArgb = GLES31.glUnmapBuffer(SSBO);
            }
            if (!okArgb || GLES31.glGetError() != 0) return null;

            if (outLinearPeak != null && outLinearPeak.length >= pixels) {
                GLES31.glBindBuffer(SSBO, ssbo[4]);
                Buffer mappedPeak = GLES31.glMapBufferRange(SSBO, 0, pixels * 4, MAP_READ_BIT);
                if (mappedPeak != null) {
                    try {
                        ((ByteBuffer) mappedPeak).order(ByteOrder.nativeOrder()).asFloatBuffer().get(outLinearPeak, 0, pixels);
                    } finally {
                        GLES31.glUnmapBuffer(SSBO);
                    }
                }
            }
            return argb;
        } catch (RuntimeException | LinkageError ignored) {
            return null;
        } finally {
            cleanup(program, ssbo);
        }
    }

    private static void packShortPairs(short[] src, int pixels, ByteBuffer dst) {
        dst.clear();
        IntBuffer view = dst.asIntBuffer();
        for (int i = 0; i < pixels; i += 2) {
            int lo = src[i] & 0xFFFF;
            int hi = (i + 1 < pixels) ? (src[i + 1] & 0xFFFF) : 0;
            view.put(lo | (hi << 16));
        }
        dst.rewind();
    }

    private static void cleanup(int program, int[] ssbo) {
        try {
            GLES31.glUseProgram(0);
            GLES31.glBindBuffer(SSBO, 0);
            if (ssbo != null && ssbo.length > 0) GLES31.glDeleteBuffers(ssbo.length, ssbo, 0);
            if (program != 0) GLES31.glDeleteProgram(program);
        } catch (RuntimeException | LinkageError ignored) {}
    }
}
