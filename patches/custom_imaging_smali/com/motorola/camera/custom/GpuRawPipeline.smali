.class public final Lcom/motorola/camera/custom/GpuRawPipeline;
.super Ljava/lang/Object;
.source "GpuRawPipeline.java"


# static fields
.field private static final COMPILE_STATUS:I = 0x8b81

.field private static final GL_VERSION_ENUM:I = 0x1f02

.field static final GUIDE_PYRAMID_CS:Ljava/lang/String; = "#version 310 es\nprecision highp float;\nprecision highp int;\nlayout(local_size_x=8, local_size_y=8) in;\nlayout(std430, binding=0) readonly buffer RawPacked { uint rawWords[]; };\nlayout(std430, binding=1) writeonly buffer GuideOut { float guide[]; };\nuniform int width, height;\nuniform vec4 black4, invRange4;\nfloat readDn(int x, int y) {\n  int idx = y * width + x;\n  uint word = rawWords[idx >> 1];\n  uint dn = ((idx & 1) == 0) ? (word & 65535u) : (word >> 16);\n  return float(dn);\n}\nvoid main() {\n  int gx = int(gl_GlobalInvocationID.x);\n  int gy = int(gl_GlobalInvocationID.y);\n  int gw = width >> 1;\n  int gh = height >> 1;\n  if (gx >= gw || gy >= gh) return;\n  int x = gx << 1;\n  int y = gy << 1;\n  vec4 dn = vec4(readDn(x, y), readDn(x + 1, y), readDn(x, y + 1), readDn(x + 1, y + 1));\n  guide[gy * gw + gx] = dot((dn - black4) * invRange4, vec4(0.25));\n}\n"

.field private static final LINK_STATUS:I = 0x8b82

.field private static final MAP_READ_BIT:I = 0x1

.field static final RAW_ANISO_SR_CS:Ljava/lang/String; = "#version 310 es\nprecision highp float;\nprecision highp int;\nlayout(local_size_x=8, local_size_y=8) in;\nlayout(std430, binding=0) readonly buffer AnchorRaw { uint anchorWords[]; };\nlayout(std430, binding=1) readonly buffer FrameRaw { uint frameWords[]; };\nlayout(std430, binding=2) readonly buffer TileShifts { vec4 tileInfo[]; };\nlayout(std430, binding=3) buffer AccumBuf { vec2 accum[]; };\nuniform int inW, inH, outW, outH, tileCols, frameIdx;\nuniform float expScale, noiseVar;\nuniform vec4 anchorBlack, anchorInv, frameBlack, frameInv;\nfloat readWord(uint word, int odd) { return float(odd == 0 ? (word & 65535u) : (word >> 16)); }\nfloat readAnchorLin(int x, int y, int phase) {\n  int idx = y * inW + x;\n  return (readWord(anchorWords[idx >> 1], idx & 1) - anchorBlack[phase]) * anchorInv[phase];\n}\nfloat readFrameLin(int x, int y, int phase) {\n  int idx = y * inW + x;\n  return (readWord(frameWords[idx >> 1], idx & 1) - frameBlack[phase]) * frameInv[phase];\n}\nfloat quadLuma(int qx, int qy) {\n  return 0.25 * (readAnchorLin(qx, qy, 0) + readAnchorLin(qx + 1, qy, 1)\n       + readAnchorLin(qx, qy + 1, 2) + readAnchorLin(qx + 1, qy + 1, 3));\n}\nvoid main() {\n  int ox = int(gl_GlobalInvocationID.x);\n  int oy = int(gl_GlobalInvocationID.y);\n  if (ox >= outW || oy >= outH) return;\n  int outIdx = oy * outW + ox;\n  int phase = ((oy & 1) << 1) | (ox & 1);\n  int px = phase & 1;\n  int py = phase >> 1;\n  float sxBase = (float(ox) + 0.5) * float(inW) / float(outW) - 0.5;\n  float syBase = (float(oy) + 0.5) * float(inH) / float(outH) - 0.5;\n  int tileX = clamp(int(floor(sxBase)) >> 4, 0, tileCols - 1);\n  int tileY = max(0, int(floor(syBase)) >> 4);\n  vec4 info = tileInfo[tileY * tileCols + tileX];\n  if (frameIdx > 0 && info.z > 0.5) return;\n  float sx = sxBase + info.x;\n  float sy = syBase + info.y;\n  int qx = clamp(int(round(sxBase)) & ~1, 2, max(2, inW - 4));\n  int qy = clamp(int(round(syBase)) & ~1, 2, max(2, inH - 4));\n  float gx = 0.5 * (quadLuma(qx + 2, qy) - quadLuma(qx - 2, qy));\n  float gy = 0.5 * (quadLuma(qx, qy + 2) - quadLuma(qx, qy - 2));\n  float mag = length(vec2(gx, gy));\n  vec2 n = mag > 0.008 ? vec2(gx, gy) / mag : vec2(1.0, 0.0);\n  float a = clamp((mag - 0.008) / 0.055, 0.0, 1.0);\n  float sigN = 0.49 - 0.11 * a;\n  float sigT = 0.49 + 0.16 * a;\n  float invN2 = 0.5 / (sigN * sigN);\n  float invT2 = 0.5 / (sigT * sigT);\n  int x0 = (int(floor((sx - float(px)) * 0.5)) << 1) + px;\n  int y0 = (int(floor((sy - float(py)) * 0.5)) << 1) + py;\n  float refVal = readAnchorLin(clamp(x0, px, inW - 2 + px), clamp(y0, py, inH - 2 + py), phase);\n  float effVar = max(noiseVar, 0.001024);\n  float addVal = 0.0;\n  float addW = 0.0;\n  for (int yy = y0; yy <= y0 + 2; yy += 2) {\n    if (yy < 0 || yy >= inH) continue;\n    float dy = float(yy) - sy;\n    for (int xx = x0; xx <= x0 + 2; xx += 2) {\n      if (xx < 0 || xx >= inW) continue;\n      float rad = readFrameLin(xx, yy, phase) * expScale;\n      if (frameIdx > 0) {\n        float diff = rad - refVal;\n        if ((diff * diff) / effVar > 25.0) continue;\n      }\n      float dx = float(xx) - sx;\n      float dn = dx * n.x + dy * n.y;\n      float dt = -dx * n.y + dy * n.x;\n      float w = exp(-(dn * dn * invN2 + dt * dt * invT2));\n      addVal += rad * w;\n      addW += w;\n    }\n  }\n  vec2 prev = frameIdx == 0 ? vec2(0.0) : accum[outIdx];\n  accum[outIdx] = vec2(prev.x + addVal, prev.y + addW);\n}\n"

.field static final RAW_DEMOSAIC_PROPHOTO_CS:Ljava/lang/String; = "#version 310 es\nprecision highp float;\nprecision highp int;\nlayout(local_size_x=8, local_size_y=8) in;\nlayout(std430, binding=0) readonly buffer RawIn { int rawDn[]; };\nlayout(std430, binding=1) readonly buffer ParamsBuf { float params[]; };\nlayout(std430, binding=2) readonly buffer LscBuf { float lscGrid[]; };\nlayout(std430, binding=3) writeonly buffer ArgbOut { uint argbOut[]; };\nlayout(std430, binding=4) writeonly buffer PeakOut { float peakOut[]; };\nuniform int width, height, cfaPattern, lscCols, lscRows;\nint siteColor(int site) {\n  if (cfaPattern == 0) return site == 0 ? 0 : (site == 3 ? 2 : 1);\n  if (cfaPattern == 1) return site == 1 ? 0 : (site == 2 ? 2 : 1);\n  if (cfaPattern == 2) return site == 2 ? 0 : (site == 1 ? 2 : 1);\n  return site == 3 ? 0 : (site == 0 ? 2 : 1);\n}\nfloat sampleMosaic(int x, int y) {\n  int cx = clamp(x, 0, width - 1);\n  int cy = clamp(y, 0, height - 1);\n  int site = ((cy & 1) << 1) | (cx & 1);\n  int color = siteColor(site);\n  float black = params[site];\n  float invRange = params[4 + site];\n  float wb = params[8 + color];\n  float val = clamp((float(rawDn[cy * width + cx]) - black) * invRange, 0.0, 1.0) * wb;\n  if (lscCols >= 2 && lscRows >= 2) {\n    bool grRow = (((cy & 1) == 0) != (cfaPattern >= 2));\n    int ch = color == 0 ? 0 : (color == 2 ? 3 : (grRow ? 1 : 2));\n    float lx = float(cx) * float(lscCols - 1) / float(max(1, width - 1));\n    float ly = float(cy) * float(lscRows - 1) / float(max(1, height - 1));\n    int x0 = min(lscCols - 2, int(lx));\n    int y0 = min(lscRows - 2, int(ly));\n    float fx = lx - float(x0);\n    float fy = ly - float(y0);\n    int i00 = ((y0 * lscCols + x0) << 2) + ch;\n    int i10 = i00 + 4;\n    int i01 = i00 + (lscCols << 2);\n    int i11 = i01 + 4;\n    float g = mix(mix(lscGrid[i00], lscGrid[i10], fx), mix(lscGrid[i01], lscGrid[i11], fx), fy);\n    val *= clamp(g, 0.8, 8.0);\n  }\n  return val;\n}\nvec3 encodeSrgb(vec3 l) {\n  l = clamp(l, 0.0, 1.0);\n  bvec3 lo = lessThanEqual(l, vec3(0.0031308));\n  return mix(1.055 * pow(l, vec3(1.0 / 2.4)) - 0.055, 12.92 * l, lo);\n}\nvoid main() {\n  int x = int(gl_GlobalInvocationID.x);\n  int y = int(gl_GlobalInvocationID.y);\n  if (x >= width || y >= height) return;\n  int site = ((y & 1) << 1) | (x & 1);\n  int color = siteColor(site);\n  float c = sampleMosaic(x, y);\n  float h1 = sampleMosaic(x - 1, y) + sampleMosaic(x + 1, y);\n  float v1 = sampleMosaic(x, y - 1) + sampleMosaic(x, y + 1);\n  float diag = sampleMosaic(x - 1, y - 1) + sampleMosaic(x + 1, y - 1)\n             + sampleMosaic(x - 1, y + 1) + sampleMosaic(x + 1, y + 1);\n  bool interior = (x >= 2 && x < width - 2 && y >= 2 && y < height - 2);\n  float h2 = interior ? (sampleMosaic(x - 2, y) + sampleMosaic(x + 2, y)) : 0.0;\n  float v2 = interior ? (sampleMosaic(x, y - 2) + sampleMosaic(x, y + 2)) : 0.0;\n  float r, g, b;\n  if (color == 1) {\n    g = c;\n    float hv = interior ? (5.0 * c + 4.0 * h1 - diag - h2 + 0.5 * v2) * 0.125 : h1 * 0.5;\n    float vv = interior ? (5.0 * c + 4.0 * v1 - diag - v2 + 0.5 * h2) * 0.125 : v1 * 0.5;\n    bool redH = (siteColor(site ^ 1) == 0);\n    r = redH ? hv : vv;\n    b = redH ? vv : hv;\n  } else {\n    g = interior ? (4.0 * c + 2.0 * (h1 + v1) - h2 - v2) * 0.125 : (h1 + v1) * 0.25;\n    float opp = interior ? (6.0 * c + 2.0 * diag - 1.5 * (h2 + v2)) * 0.125 : diag * 0.25;\n    r = (color == 0) ? c : opp;\n    b = (color == 2) ? c : opp;\n  }\n  // Stage 1: Sensor RGB -> ProPhoto-RGB linear working space (params[11..19]).\n  vec3 cam = vec3(r, g, b);\n  vec3 pro = vec3(\n    params[11] * cam.r + params[12] * cam.g + params[13] * cam.b,\n    params[14] * cam.r + params[15] * cam.g + params[16] * cam.b,\n    params[17] * cam.r + params[18] * cam.g + params[19] * cam.b);\n  pro = max(pro, vec3(0.0));\n  float proPeak = max(pro.r, max(pro.g, pro.b));\n  int idx = y * width + x;\n  peakOut[idx] = proPeak;\n  // Stage 2: Chroma-preserving ProPhoto highlight shoulder.\n  float scale = 1.0;\n  if (proPeak > 0.84) {\n    float ex = proPeak - 0.84;\n    scale = (0.84 + 0.16 * (ex / (0.16 + ex))) / proPeak;\n  }\n  pro *= scale;\n  // Stage 3: ProPhoto linear -> Output gamut (Display P3 or sRGB, params[20..28]).\n  vec3 outLin = vec3(\n    params[20] * pro.r + params[21] * pro.g + params[22] * pro.b,\n    params[23] * pro.r + params[24] * pro.g + params[25] * pro.b,\n    params[26] * pro.r + params[27] * pro.g + params[28] * pro.b);\n  // Soft gamut compression toward luminance prevents neon/red/cyan channel clipping.\n  float outLuma = max(0.0, dot(outLin, vec3(0.22897, 0.69174, 0.07929)));\n  float minCh = min(outLin.r, min(outLin.g, outLin.b));\n  if (minCh < 0.0 && outLuma > 1e-5) {\n    float pull = outLuma / (outLuma - minCh);\n    outLin = mix(vec3(outLuma), outLin, clamp(pull, 0.0, 1.0));\n  }\n  float maxCh = max(outLin.r, max(outLin.g, outLin.b));\n  if (maxCh > 1.0) outLin /= maxCh;\n  vec3 enc = encodeSrgb(outLin);\n  uint R = uint(clamp(int(round(enc.r * 255.0)), 0, 255));\n  uint G = uint(clamp(int(round(enc.g * 255.0)), 0, 255));\n  uint B = uint(clamp(int(round(enc.b * 255.0)), 0, 255));\n  argbOut[idx] = 0xFF000000u | (R << 16) | (G << 8) | B;\n}\n"

.field static final RAW_FUSE_CS:Ljava/lang/String; = "#version 310 es\nprecision highp float;\nprecision highp int;\nlayout(local_size_x=8, local_size_y=8) in;\nlayout(std430, binding=0) readonly buffer AnchorRaw { uint anchorWords[]; };\nlayout(std430, binding=1) readonly buffer FrameRaw { uint frameWords[]; };\nlayout(std430, binding=2) readonly buffer TileShifts { vec2 tileShift[]; };\nlayout(std430, binding=3) buffer AccumBuf { vec2 accum[]; };\nuniform int width, height, tileCols, mode, frameIdx;\nuniform float expScale, noiseVar, whiteLevel;\nuniform vec4 anchorBlack, anchorInv, frameBlack, frameInv;\nuniform vec4 anchorNoiseA, anchorNoiseB, frameNoiseA, frameNoiseB;\nfloat readWord(uint word, int odd) { return float(odd == 0 ? (word & 65535u) : (word >> 16)); }\nfloat readAnchorLin(int x, int y, int phase) {\n  int idx = y * width + x;\n  float dn = readWord(anchorWords[idx >> 1], idx & 1);\n  return (dn - anchorBlack[phase]) * anchorInv[phase];\n}\nfloat readFrameLin(int x, int y, int phase) {\n  int idx = y * width + x;\n  float dn = readWord(frameWords[idx >> 1], idx & 1);\n  return (dn - frameBlack[phase]) * frameInv[phase];\n}\nfloat sampleFramePhase(float x, float y, int phase) {\n  int px = phase & 1;\n  int py = phase >> 1;\n  int lastX = width - 1 - ((width - 1 - px) & 1);\n  int lastY = height - 2 + py;\n  float u = clamp((x - float(px)) * 0.5, 0.0, float((lastX - px) >> 1));\n  float v = clamp((y - float(py)) * 0.5, 0.0, float((height >> 1) - 1));\n  int col = int(floor(u));\n  int row = int(floor(v));\n  int x0 = (col << 1) + px;\n  int y0 = (row << 1) + py;\n  int x1 = min(x0 + 2, lastX);\n  int y1 = min(y0 + 2, lastY);\n  float fx = u - float(col);\n  float fy = v - float(row);\n  float t = mix(readFrameLin(x0, y0, phase), readFrameLin(x1, y0, phase), fx);\n  float b = mix(readFrameLin(x0, y1, phase), readFrameLin(x1, y1, phase), fx);\n  return mix(t, b, fy);\n}\nvoid main() {\n  int x = int(gl_GlobalInvocationID.x);\n  int y = int(gl_GlobalInvocationID.y);\n  if (x >= width || y >= height) return;\n  int idx = y * width + x;\n  int phase = ((y & 1) << 1) | (x & 1);\n  float refVal = readAnchorLin(x, y, phase);\n  if (frameIdx == 0) {\n    float w0 = 1.0;\n    if (mode == 2) {\n      float safe = clamp((1.0 - refVal) / 0.08, 0.0, 1.0);\n      if (refVal >= 1.0 - 0.5 * anchorInv[phase]) safe = 0.0;\n      w0 = safe * safe;\n    }\n    accum[idx] = vec2(refVal * w0, w0);\n    return;\n  }\n  int tile = (y >> 4) * tileCols + (x >> 4);\n  vec2 sh = tileShift[tile];\n  float sx = float(x) + sh.x;\n  float sy = float(y) + sh.y;\n  if (sx < 0.0 || sy < 0.0 || sx > float(width - 1) || sy > float(height - 1)) return;\n  float v = sampleFramePhase(sx, sy, phase);\n  float rad = v * expScale;\n  float refClamp = clamp(refVal, 0.0, 1.0);\n  float fClamp = clamp(refVal / max(1e-6, expScale), 0.0, 1.0);\n  float aVar = anchorNoiseA[phase] * refClamp + anchorNoiseB[phase];\n  float fVar = (frameNoiseA[phase] * fClamp + frameNoiseB[phase]) * expScale * expScale;\n  float physVar = 3.0 * (aVar + fVar);\n  float effVar = physVar > 0.0 ? (0.5 * noiseVar + 0.5 * physVar) : noiseVar;\n  float w = 1.0;\n  if (mode == 2) {\n    float safe = clamp((1.0 - v) / 0.08, 0.0, 1.0);\n    if (v >= 1.0 - 0.5 * frameInv[phase]) safe = 0.0;\n    w = (safe * safe) / max(1e-6, expScale * expScale);\n    if (refVal < 0.85) {\n      float diff = rad - refVal;\n      float ratio = (diff * diff) / max(effVar, 0.000016);\n      w = ratio > 25.0 ? 0.0 : w / (1.0 + 0.25 * ratio);\n    }\n  } else if (mode == 1) {\n    float diff = rad - refVal;\n    float ratio = (diff * diff) / max(1e-8, effVar);\n    w = ratio > 25.0 ? 0.0 : 1.0 / (1.0 + ratio);\n  }\n  vec2 prev = accum[idx];\n  accum[idx] = vec2(prev.x + rad * w, prev.y + w);\n}\n"

.field private static final SSBO:I = 0x90d2

.field private static final STREAM_DRAW:I = 0x88e0

.field private static final STREAM_READ:I = 0x88e1

.field static final WG_2D:I = 0x8


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static buildGuideFullFrame([SII[F[F[F)Z
    .locals 20

    .line 406
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p5

    invoke-static {}, Lcom/motorola/camera/custom/GpuRawPipeline;->isCurrentContextComputeCapable()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_b

    if-eqz v0, :cond_b

    if-eqz v3, :cond_b

    and-int/lit8 v4, v1, 0x1

    if-nez v4, :cond_b

    and-int/lit8 v4, v2, 0x1

    if-eqz v4, :cond_0

    move/from16 v19, v5

    goto/16 :goto_7

    .line 410
    :cond_0
    shr-int/lit8 v4, v1, 0x1

    .line 411
    shr-int/lit8 v6, v2, 0x1

    .line 412
    array-length v7, v3

    mul-int v8, v4, v6

    if-lt v7, v8, :cond_a

    array-length v7, v0

    mul-int v9, v1, v2

    if-ge v7, v9, :cond_1

    move/from16 v19, v5

    goto/16 :goto_6

    .line 414
    :cond_1
    nop

    .line 415
    const/4 v7, 0x2

    new-array v10, v7, [I

    .line 417
    :try_start_0
    const-string v11, "#version 310 es\nprecision highp float;\nprecision highp int;\nlayout(local_size_x=8, local_size_y=8) in;\nlayout(std430, binding=0) readonly buffer RawPacked { uint rawWords[]; };\nlayout(std430, binding=1) writeonly buffer GuideOut { float guide[]; };\nuniform int width, height;\nuniform vec4 black4, invRange4;\nfloat readDn(int x, int y) {\n  int idx = y * width + x;\n  uint word = rawWords[idx >> 1];\n  uint dn = ((idx & 1) == 0) ? (word & 65535u) : (word >> 16);\n  return float(dn);\n}\nvoid main() {\n  int gx = int(gl_GlobalInvocationID.x);\n  int gy = int(gl_GlobalInvocationID.y);\n  int gw = width >> 1;\n  int gh = height >> 1;\n  if (gx >= gw || gy >= gh) return;\n  int x = gx << 1;\n  int y = gy << 1;\n  vec4 dn = vec4(readDn(x, y), readDn(x + 1, y), readDn(x, y + 1), readDn(x + 1, y + 1));\n  guide[gy * gw + gx] = dot((dn - black4) * invRange4, vec4(0.25));\n}\n"

    invoke-static {v11}, Lcom/motorola/camera/custom/GpuRawPipeline;->compileComputeProgram(Ljava/lang/String;)I

    move-result v11
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 418
    if-nez v11, :cond_2

    .line 464
    invoke-static {v11, v10}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 418
    return v5

    .line 419
    :cond_2
    :try_start_1
    invoke-static {v7, v10, v5}, Landroid/opengl/GLES31;->glGenBuffers(I[II)V

    .line 420
    aget v7, v10, v5

    if-eqz v7, :cond_9

    const/4 v7, 0x1

    aget v12, v10, v7

    if-nez v12, :cond_3

    goto/16 :goto_3

    .line 422
    :cond_3
    add-int/lit8 v12, v9, 0x1

    shr-int/2addr v12, v7

    .line 423
    mul-int/lit8 v12, v12, 0x4

    invoke-static {v12}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v13

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v13

    .line 424
    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v14
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 425
    move v15, v5

    :goto_0
    if-ge v15, v9, :cond_5

    .line 426
    :try_start_2
    aget-short v16, v0, v15
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const v17, 0xffff

    and-int v16, v16, v17

    .line 427
    move/from16 v18, v7

    add-int/lit8 v7, v15, 0x1

    move/from16 v19, v5

    :try_start_3
    array-length v5, v0

    if-ge v7, v5, :cond_4

    aget-short v5, v0, v7

    and-int v5, v5, v17

    goto :goto_1

    :cond_4
    move/from16 v5, v19

    .line 428
    :goto_1
    shl-int/lit8 v5, v5, 0x10

    or-int v5, v16, v5

    invoke-virtual {v14, v5}, Ljava/nio/IntBuffer;->put(I)Ljava/nio/IntBuffer;

    .line 425
    add-int/lit8 v15, v15, 0x2

    move/from16 v7, v18

    move/from16 v5, v19

    goto :goto_0

    .line 461
    :catch_0
    move-exception v0

    move/from16 v19, v5

    goto/16 :goto_5

    .line 430
    :cond_5
    move/from16 v19, v5

    move/from16 v18, v7

    invoke-virtual {v13}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/ByteBuffer;

    .line 432
    aget v0, v10, v19

    const v5, 0x90d2

    invoke-static {v5, v0}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 433
    const v0, 0x88e0

    invoke-static {v5, v12, v13, v0}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 434
    aget v0, v10, v19

    move/from16 v7, v19

    invoke-static {v5, v7, v0}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 436
    mul-int/lit8 v0, v8, 0x4

    .line 437
    aget v7, v10, v18

    invoke-static {v5, v7}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 438
    const/4 v7, 0x0

    const v9, 0x88e1

    invoke-static {v5, v0, v7, v9}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 439
    aget v7, v10, v18

    move/from16 v9, v18

    invoke-static {v5, v9, v7}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 441
    invoke-static {v11}, Landroid/opengl/GLES31;->glUseProgram(I)V

    .line 442
    const-string v7, "width"

    invoke-static {v11, v7}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v7

    invoke-static {v7, v1}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 443
    const-string v1, "height"

    invoke-static {v11, v1}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    invoke-static {v1, v2}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 444
    const-string v1, "black4"

    invoke-static {v11, v1}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    move-object/from16 v2, p3

    const/4 v7, 0x0

    const/4 v9, 0x1

    invoke-static {v1, v9, v2, v7}, Landroid/opengl/GLES31;->glUniform4fv(II[FI)V

    .line 445
    const-string v1, "invRange4"

    invoke-static {v11, v1}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v1

    move-object/from16 v2, p4

    invoke-static {v1, v9, v2, v7}, Landroid/opengl/GLES31;->glUniform4fv(II[FI)V

    .line 447
    add-int/lit8 v4, v4, 0x8

    sub-int/2addr v4, v9

    div-int/lit8 v4, v4, 0x8

    add-int/lit8 v6, v6, 0x8

    sub-int/2addr v6, v9

    div-int/lit8 v6, v6, 0x8

    invoke-static {v4, v6, v9}, Landroid/opengl/GLES31;->glDispatchCompute(III)V

    .line 448
    const/16 v1, 0x2200

    invoke-static {v1}, Landroid/opengl/GLES31;->glMemoryBarrier(I)V

    .line 449
    invoke-static {}, Landroid/opengl/GLES31;->glGetError()I

    move-result v1
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v1, :cond_6

    .line 464
    invoke-static {v11, v10}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 449
    const/4 v7, 0x0

    return v7

    .line 451
    :cond_6
    const/4 v7, 0x0

    const/4 v9, 0x1

    :try_start_4
    aget v1, v10, v9

    invoke-static {v5, v1}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 452
    invoke-static {v5, v7, v0, v9}, Landroid/opengl/GLES31;->glMapBufferRange(IIII)Ljava/nio/Buffer;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 453
    if-nez v0, :cond_7

    .line 464
    invoke-static {v11, v10}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 453
    return v7

    .line 456
    :cond_7
    :try_start_5
    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    const/4 v7, 0x0

    invoke-virtual {v0, v3, v7, v8}, Ljava/nio/FloatBuffer;->get([FII)Ljava/nio/FloatBuffer;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 458
    :try_start_6
    invoke-static {v5}, Landroid/opengl/GLES31;->glUnmapBuffer(I)Z

    move-result v0

    .line 459
    nop

    .line 460
    if-eqz v0, :cond_8

    invoke-static {}, Landroid/opengl/GLES31;->glGetError()I

    move-result v0
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    if-nez v0, :cond_8

    move v5, v9

    goto :goto_2

    :cond_8
    const/4 v5, 0x0

    .line 464
    :goto_2
    invoke-static {v11, v10}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 460
    return v5

    .line 458
    :catchall_0
    move-exception v0

    :try_start_7
    invoke-static {v5}, Landroid/opengl/GLES31;->glUnmapBuffer(I)Z

    .line 459
    throw v0
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 464
    :cond_9
    :goto_3
    invoke-static {v11, v10}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 420
    const/16 v19, 0x0

    return v19

    .line 464
    :catchall_1
    move-exception v0

    move v5, v11

    goto :goto_4

    .line 461
    :catch_1
    move-exception v0

    goto :goto_5

    .line 464
    :catchall_2
    move-exception v0

    const/4 v5, 0x0

    :goto_4
    invoke-static {v5, v10}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 465
    throw v0

    .line 461
    :catch_2
    move-exception v0

    const/4 v11, 0x0

    .line 462
    :goto_5
    nop

    .line 464
    invoke-static {v11, v10}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 462
    const/16 v19, 0x0

    return v19

    .line 412
    :cond_a
    move/from16 v19, v5

    :goto_6
    return v19

    .line 406
    :cond_b
    move/from16 v19, v5

    .line 408
    :goto_7
    return v19
.end method

.method private static cleanup(I[I)V
    .locals 2

    .line 720
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Landroid/opengl/GLES31;->glUseProgram(I)V

    .line 721
    const v1, 0x90d2

    invoke-static {v1, v0}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 722
    if-eqz p1, :cond_0

    array-length v1, p1

    if-lez v1, :cond_0

    array-length v1, p1

    invoke-static {v1, p1, v0}, Landroid/opengl/GLES31;->glDeleteBuffers(I[II)V

    .line 723
    :cond_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Landroid/opengl/GLES31;->glDeleteProgram(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 724
    :catch_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 725
    return-void
.end method

.method static compileComputeProgram(Ljava/lang/String;)I
    .locals 4

    .line 364
    const/16 v0, 0x8

    const/4 v1, 0x1

    invoke-static {p0, v0, v0, v1}, Lcom/motorola/camera/custom/GpuComputeContext;->isDriverSafeComputeSource(Ljava/lang/String;III)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    .line 365
    :cond_0
    nop

    .line 366
    nop

    .line 368
    const v0, 0x91b9

    :try_start_0
    invoke-static {v0}, Landroid/opengl/GLES31;->glCreateShader(I)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_3

    .line 369
    if-nez v0, :cond_1

    return v2

    .line 370
    :cond_1
    :try_start_1
    invoke-static {v0, p0}, Landroid/opengl/GLES31;->glShaderSource(ILjava/lang/String;)V

    .line 371
    invoke-static {v0}, Landroid/opengl/GLES31;->glCompileShader(I)V

    .line 372
    new-array p0, v1, [I

    .line 373
    const v1, 0x8b81

    invoke-static {v0, v1, p0, v2}, Landroid/opengl/GLES31;->glGetShaderiv(II[II)V

    .line 374
    aget v1, p0, v2

    if-nez v1, :cond_2

    .line 375
    invoke-static {v0}, Landroid/opengl/GLES31;->glDeleteShader(I)V

    .line 376
    return v2

    .line 378
    :cond_2
    invoke-static {}, Landroid/opengl/GLES31;->glCreateProgram()I

    move-result v1
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_2

    .line 379
    if-nez v1, :cond_3

    .line 380
    :try_start_2
    invoke-static {v0}, Landroid/opengl/GLES31;->glDeleteShader(I)V

    .line 381
    return v2

    .line 383
    :cond_3
    invoke-static {v1, v0}, Landroid/opengl/GLES31;->glAttachShader(II)V

    .line 384
    invoke-static {v1}, Landroid/opengl/GLES31;->glLinkProgram(I)V

    .line 385
    const v3, 0x8b82

    invoke-static {v1, v3, p0, v2}, Landroid/opengl/GLES31;->glGetProgramiv(II[II)V

    .line 386
    invoke-static {v0}, Landroid/opengl/GLES31;->glDeleteShader(I)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_1

    .line 387
    nop

    .line 388
    :try_start_3
    aget p0, p0, v2

    if-nez p0, :cond_4

    .line 389
    invoke-static {v1}, Landroid/opengl/GLES31;->glDeleteProgram(I)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_0

    .line 390
    return v2

    .line 392
    :cond_4
    return v1

    .line 393
    :catch_0
    move-exception p0

    move v0, v2

    goto :goto_0

    :catch_1
    move-exception p0

    goto :goto_0

    :catch_2
    move-exception p0

    move v1, v2

    goto :goto_0

    :catch_3
    move-exception p0

    move v0, v2

    move v1, v0

    .line 394
    :goto_0
    if-eqz v1, :cond_5

    :try_start_4
    invoke-static {v1}, Landroid/opengl/GLES31;->glDeleteProgram(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 395
    :cond_5
    :goto_1
    if-eqz v0, :cond_6

    :try_start_5
    invoke-static {v0}, Landroid/opengl/GLES31;->glDeleteShader(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 396
    :cond_6
    :goto_2
    return v2
.end method

.method static demosaicWideGamutGpu([IIII[FF[F[F[F[FII[F)[I
    .locals 22

    .line 605
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    move-object/from16 v5, p9

    move/from16 v6, p10

    move/from16 v7, p11

    invoke-static {}, Lcom/motorola/camera/custom/GpuRawPipeline;->isCurrentContextComputeCapable()Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_f

    if-eqz v0, :cond_f

    const/4 v9, 0x4

    if-lt v1, v9, :cond_f

    if-lt v2, v9, :cond_f

    if-eqz v3, :cond_f

    if-eqz v4, :cond_f

    array-length v11, v0

    mul-int v12, v1, v2

    if-ge v11, v12, :cond_0

    goto/16 :goto_b

    .line 610
    :cond_0
    nop

    .line 611
    nop

    .line 612
    const/4 v11, 0x5

    new-array v13, v11, [I

    .line 614
    const/4 v14, 0x0

    :try_start_0
    const-string v15, "#version 310 es\nprecision highp float;\nprecision highp int;\nlayout(local_size_x=8, local_size_y=8) in;\nlayout(std430, binding=0) readonly buffer RawIn { int rawDn[]; };\nlayout(std430, binding=1) readonly buffer ParamsBuf { float params[]; };\nlayout(std430, binding=2) readonly buffer LscBuf { float lscGrid[]; };\nlayout(std430, binding=3) writeonly buffer ArgbOut { uint argbOut[]; };\nlayout(std430, binding=4) writeonly buffer PeakOut { float peakOut[]; };\nuniform int width, height, cfaPattern, lscCols, lscRows;\nint siteColor(int site) {\n  if (cfaPattern == 0) return site == 0 ? 0 : (site == 3 ? 2 : 1);\n  if (cfaPattern == 1) return site == 1 ? 0 : (site == 2 ? 2 : 1);\n  if (cfaPattern == 2) return site == 2 ? 0 : (site == 1 ? 2 : 1);\n  return site == 3 ? 0 : (site == 0 ? 2 : 1);\n}\nfloat sampleMosaic(int x, int y) {\n  int cx = clamp(x, 0, width - 1);\n  int cy = clamp(y, 0, height - 1);\n  int site = ((cy & 1) << 1) | (cx & 1);\n  int color = siteColor(site);\n  float black = params[site];\n  float invRange = params[4 + site];\n  float wb = params[8 + color];\n  float val = clamp((float(rawDn[cy * width + cx]) - black) * invRange, 0.0, 1.0) * wb;\n  if (lscCols >= 2 && lscRows >= 2) {\n    bool grRow = (((cy & 1) == 0) != (cfaPattern >= 2));\n    int ch = color == 0 ? 0 : (color == 2 ? 3 : (grRow ? 1 : 2));\n    float lx = float(cx) * float(lscCols - 1) / float(max(1, width - 1));\n    float ly = float(cy) * float(lscRows - 1) / float(max(1, height - 1));\n    int x0 = min(lscCols - 2, int(lx));\n    int y0 = min(lscRows - 2, int(ly));\n    float fx = lx - float(x0);\n    float fy = ly - float(y0);\n    int i00 = ((y0 * lscCols + x0) << 2) + ch;\n    int i10 = i00 + 4;\n    int i01 = i00 + (lscCols << 2);\n    int i11 = i01 + 4;\n    float g = mix(mix(lscGrid[i00], lscGrid[i10], fx), mix(lscGrid[i01], lscGrid[i11], fx), fy);\n    val *= clamp(g, 0.8, 8.0);\n  }\n  return val;\n}\nvec3 encodeSrgb(vec3 l) {\n  l = clamp(l, 0.0, 1.0);\n  bvec3 lo = lessThanEqual(l, vec3(0.0031308));\n  return mix(1.055 * pow(l, vec3(1.0 / 2.4)) - 0.055, 12.92 * l, lo);\n}\nvoid main() {\n  int x = int(gl_GlobalInvocationID.x);\n  int y = int(gl_GlobalInvocationID.y);\n  if (x >= width || y >= height) return;\n  int site = ((y & 1) << 1) | (x & 1);\n  int color = siteColor(site);\n  float c = sampleMosaic(x, y);\n  float h1 = sampleMosaic(x - 1, y) + sampleMosaic(x + 1, y);\n  float v1 = sampleMosaic(x, y - 1) + sampleMosaic(x, y + 1);\n  float diag = sampleMosaic(x - 1, y - 1) + sampleMosaic(x + 1, y - 1)\n             + sampleMosaic(x - 1, y + 1) + sampleMosaic(x + 1, y + 1);\n  bool interior = (x >= 2 && x < width - 2 && y >= 2 && y < height - 2);\n  float h2 = interior ? (sampleMosaic(x - 2, y) + sampleMosaic(x + 2, y)) : 0.0;\n  float v2 = interior ? (sampleMosaic(x, y - 2) + sampleMosaic(x, y + 2)) : 0.0;\n  float r, g, b;\n  if (color == 1) {\n    g = c;\n    float hv = interior ? (5.0 * c + 4.0 * h1 - diag - h2 + 0.5 * v2) * 0.125 : h1 * 0.5;\n    float vv = interior ? (5.0 * c + 4.0 * v1 - diag - v2 + 0.5 * h2) * 0.125 : v1 * 0.5;\n    bool redH = (siteColor(site ^ 1) == 0);\n    r = redH ? hv : vv;\n    b = redH ? vv : hv;\n  } else {\n    g = interior ? (4.0 * c + 2.0 * (h1 + v1) - h2 - v2) * 0.125 : (h1 + v1) * 0.25;\n    float opp = interior ? (6.0 * c + 2.0 * diag - 1.5 * (h2 + v2)) * 0.125 : diag * 0.25;\n    r = (color == 0) ? c : opp;\n    b = (color == 2) ? c : opp;\n  }\n  // Stage 1: Sensor RGB -> ProPhoto-RGB linear working space (params[11..19]).\n  vec3 cam = vec3(r, g, b);\n  vec3 pro = vec3(\n    params[11] * cam.r + params[12] * cam.g + params[13] * cam.b,\n    params[14] * cam.r + params[15] * cam.g + params[16] * cam.b,\n    params[17] * cam.r + params[18] * cam.g + params[19] * cam.b);\n  pro = max(pro, vec3(0.0));\n  float proPeak = max(pro.r, max(pro.g, pro.b));\n  int idx = y * width + x;\n  peakOut[idx] = proPeak;\n  // Stage 2: Chroma-preserving ProPhoto highlight shoulder.\n  float scale = 1.0;\n  if (proPeak > 0.84) {\n    float ex = proPeak - 0.84;\n    scale = (0.84 + 0.16 * (ex / (0.16 + ex))) / proPeak;\n  }\n  pro *= scale;\n  // Stage 3: ProPhoto linear -> Output gamut (Display P3 or sRGB, params[20..28]).\n  vec3 outLin = vec3(\n    params[20] * pro.r + params[21] * pro.g + params[22] * pro.b,\n    params[23] * pro.r + params[24] * pro.g + params[25] * pro.b,\n    params[26] * pro.r + params[27] * pro.g + params[28] * pro.b);\n  // Soft gamut compression toward luminance prevents neon/red/cyan channel clipping.\n  float outLuma = max(0.0, dot(outLin, vec3(0.22897, 0.69174, 0.07929)));\n  float minCh = min(outLin.r, min(outLin.g, outLin.b));\n  if (minCh < 0.0 && outLuma > 1e-5) {\n    float pull = outLuma / (outLuma - minCh);\n    outLin = mix(vec3(outLuma), outLin, clamp(pull, 0.0, 1.0));\n  }\n  float maxCh = max(outLin.r, max(outLin.g, outLin.b));\n  if (maxCh > 1.0) outLin /= maxCh;\n  vec3 enc = encodeSrgb(outLin);\n  uint R = uint(clamp(int(round(enc.r * 255.0)), 0, 255));\n  uint G = uint(clamp(int(round(enc.g * 255.0)), 0, 255));\n  uint B = uint(clamp(int(round(enc.b * 255.0)), 0, 255));\n  argbOut[idx] = 0xFF000000u | (R << 16) | (G << 8) | B;\n}\n"

    invoke-static {v15}, Lcom/motorola/camera/custom/GpuRawPipeline;->compileComputeProgram(Ljava/lang/String;)I

    move-result v15
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 615
    if-nez v15, :cond_1

    .line 703
    invoke-static {v15, v13}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 615
    return-object v10

    .line 616
    :cond_1
    :try_start_1
    invoke-static {v11, v13, v14}, Landroid/opengl/GLES31;->glGenBuffers(I[II)V

    .line 617
    move-object/from16 v16, v10

    move v10, v14

    :goto_0
    if-ge v10, v11, :cond_3

    aget v17, v13, v10
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v17, :cond_2

    .line 703
    invoke-static {v15, v13}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 617
    return-object v16

    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 619
    :cond_3
    mul-int/lit8 v10, v12, 0x4

    :try_start_2
    invoke-static {v10}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v9

    invoke-virtual {v11, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 620
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v11

    invoke-virtual {v11, v0, v14, v12}, Ljava/nio/IntBuffer;->put([III)Ljava/nio/IntBuffer;

    .line 621
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/ByteBuffer;

    .line 622
    aget v0, v13, v14

    const v11, 0x90d2

    invoke-static {v11, v0}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 623
    const v0, 0x88e0

    invoke-static {v11, v10, v9, v0}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 624
    aget v9, v13, v14

    invoke-static {v11, v14, v9}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 626
    const/16 v9, 0x1d

    new-array v9, v9, [F

    .line 627
    move v0, v14

    :goto_1
    const/4 v11, 0x4

    if-ge v0, v11, :cond_4

    .line 628
    aget v11, p4, v0

    aput v11, v9, v0

    .line 629
    add-int/lit8 v11, v0, 0x4

    aget v19, p4, v0

    move/from16 v20, v14

    sub-float v14, p5, v19

    move/from16 v19, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v14}, Ljava/lang/Math;->max(FF)F

    move-result v14

    div-float/2addr v0, v14

    aput v0, v9, v11

    .line 627
    add-int/lit8 v0, v19, 0x1

    move/from16 v14, v20

    const v11, 0x90d2

    goto :goto_1

    .line 631
    :cond_4
    move/from16 v20, v14

    aget v0, p6, v20

    const/16 v11, 0x8

    aput v0, v9, v11

    .line 632
    const/4 v0, 0x1

    aget v14, p6, v0

    move/from16 p4, v11

    const/16 v11, 0x9

    aput v14, v9, v11

    .line 633
    const/4 v14, 0x2

    aget v19, p6, v14

    const/16 v21, 0xa

    aput v19, v9, v21

    .line 634
    const/16 v14, 0xb

    move/from16 v8, v20

    invoke-static {v3, v8, v9, v14, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 635
    const/16 v3, 0x14

    invoke-static {v4, v8, v9, v3, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 636
    const/16 v3, 0x74

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 637
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 638
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/ByteBuffer;

    .line 639
    aget v8, v13, v0

    const v9, 0x90d2

    invoke-static {v9, v8}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 640
    const v8, 0x88e0

    invoke-static {v9, v3, v4, v8}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 641
    aget v3, v13, v0

    invoke-static {v9, v0, v3}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 643
    if-eqz v5, :cond_5

    const/4 v3, 0x2

    if-lt v6, v3, :cond_5

    if-lt v7, v3, :cond_5

    array-length v3, v5

    mul-int v4, v6, v7

    const/16 v17, 0x4

    mul-int/lit8 v4, v4, 0x4

    if-lt v3, v4, :cond_5

    move v3, v0

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    .line 645
    :goto_2
    if-eqz v3, :cond_6

    mul-int v4, v6, v7

    const/16 v17, 0x4

    mul-int/lit8 v4, v4, 0x4

    goto :goto_3

    :cond_6
    const/4 v4, 0x4

    .line 646
    :goto_3
    mul-int/lit8 v8, v4, 0x4

    invoke-static {v8}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 647
    if-eqz v3, :cond_7

    .line 648
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v11

    const/4 v14, 0x0

    invoke-virtual {v11, v5, v14, v4}, Ljava/nio/FloatBuffer;->put([FII)Ljava/nio/FloatBuffer;

    goto :goto_4

    .line 650
    :cond_7
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v4

    const/4 v11, 0x4

    new-array v5, v11, [F

    fill-array-data v5, :array_0

    invoke-virtual {v4, v5}, Ljava/nio/FloatBuffer;->put([F)Ljava/nio/FloatBuffer;

    .line 652
    :goto_4
    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/ByteBuffer;

    .line 653
    const/4 v4, 0x2

    aget v5, v13, v4

    const v11, 0x90d2

    invoke-static {v11, v5}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 654
    const v5, 0x88e0

    invoke-static {v11, v8, v9, v5}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 655
    aget v5, v13, v4

    invoke-static {v11, v4, v5}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 657
    const/4 v4, 0x3

    aget v5, v13, v4

    invoke-static {v11, v5}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 658
    const v5, 0x88e1

    move-object/from16 v8, v16

    invoke-static {v11, v10, v8, v5}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 659
    aget v8, v13, v4

    invoke-static {v11, v4, v8}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 661
    const/4 v8, 0x4

    aget v9, v13, v8

    invoke-static {v11, v9}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 662
    const/4 v9, 0x0

    invoke-static {v11, v10, v9, v5}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 663
    aget v5, v13, v8

    invoke-static {v11, v8, v5}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 665
    invoke-static {v15}, Landroid/opengl/GLES31;->glUseProgram(I)V

    .line 666
    const-string v5, "width"

    invoke-static {v15, v5}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v5

    invoke-static {v5, v1}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 667
    const-string v5, "height"

    invoke-static {v15, v5}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v5

    invoke-static {v5, v2}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 668
    const-string v5, "cfaPattern"

    invoke-static {v15, v5}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v5

    move/from16 v8, p3

    invoke-static {v5, v8}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 669
    const-string v5, "lscCols"

    invoke-static {v15, v5}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v5

    if-eqz v3, :cond_8

    goto :goto_5

    :cond_8
    const/4 v6, 0x0

    :goto_5
    invoke-static {v5, v6}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 670
    const-string v5, "lscRows"

    invoke-static {v15, v5}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v5

    if-eqz v3, :cond_9

    goto :goto_6

    :cond_9
    const/4 v7, 0x0

    :goto_6
    invoke-static {v5, v7}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 672
    add-int/lit8 v1, v1, 0x8

    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x8

    add-int/lit8 v2, v2, 0x8

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x8

    invoke-static {v1, v2, v0}, Landroid/opengl/GLES31;->glDispatchCompute(III)V

    .line 673
    const/16 v1, 0x2200

    invoke-static {v1}, Landroid/opengl/GLES31;->glMemoryBarrier(I)V

    .line 674
    invoke-static {}, Landroid/opengl/GLES31;->glGetError()I

    move-result v1
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v1, :cond_a

    .line 703
    invoke-static {v15, v13}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 674
    const/16 v16, 0x0

    return-object v16

    .line 676
    :cond_a
    :try_start_3
    new-array v1, v12, [I

    .line 677
    aget v2, v13, v4

    const v9, 0x90d2

    invoke-static {v9, v2}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 678
    const/4 v8, 0x0

    invoke-static {v9, v8, v10, v0}, Landroid/opengl/GLES31;->glMapBufferRange(IIII)Ljava/nio/Buffer;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 679
    if-nez v2, :cond_b

    .line 703
    invoke-static {v15, v13}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 679
    const/16 v16, 0x0

    return-object v16

    .line 682
    :cond_b
    :try_start_4
    check-cast v2, Ljava/nio/ByteBuffer;

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/nio/IntBuffer;->get([I)Ljava/nio/IntBuffer;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 684
    const v18, 0x90d2

    :try_start_5
    invoke-static/range {v18 .. v18}, Landroid/opengl/GLES31;->glUnmapBuffer(I)Z

    move-result v2

    .line 685
    nop

    .line 686
    if-eqz v2, :cond_e

    invoke-static {}, Landroid/opengl/GLES31;->glGetError()I

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_8

    .line 688
    :cond_c
    if-eqz p12, :cond_d

    move-object/from16 v8, p12

    array-length v2, v8

    if-lt v2, v12, :cond_d

    .line 689
    const/16 v17, 0x4

    aget v2, v13, v17

    const v9, 0x90d2

    invoke-static {v9, v2}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 690
    const/4 v14, 0x0

    invoke-static {v9, v14, v10, v0}, Landroid/opengl/GLES31;->glMapBufferRange(IIII)Ljava/nio/Buffer;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 691
    if-eqz v0, :cond_d

    .line 693
    :try_start_6
    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    const/4 v14, 0x0

    invoke-virtual {v0, v8, v14, v12}, Ljava/nio/FloatBuffer;->get([FII)Ljava/nio/FloatBuffer;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 695
    const v18, 0x90d2

    :try_start_7
    invoke-static/range {v18 .. v18}, Landroid/opengl/GLES31;->glUnmapBuffer(I)Z

    .line 696
    goto :goto_7

    .line 695
    :catchall_0
    move-exception v0

    const v18, 0x90d2

    invoke-static/range {v18 .. v18}, Landroid/opengl/GLES31;->glUnmapBuffer(I)Z

    .line 696
    throw v0
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 699
    :cond_d
    :goto_7
    nop

    .line 703
    invoke-static {v15, v13}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 699
    return-object v1

    .line 703
    :cond_e
    :goto_8
    invoke-static {v15, v13}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 686
    const/16 v16, 0x0

    return-object v16

    .line 684
    :catchall_1
    move-exception v0

    const v18, 0x90d2

    :try_start_8
    invoke-static/range {v18 .. v18}, Landroid/opengl/GLES31;->glUnmapBuffer(I)Z

    .line 685
    throw v0
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 703
    :catchall_2
    move-exception v0

    move v14, v15

    goto :goto_9

    .line 700
    :catch_0
    move-exception v0

    move v14, v15

    goto :goto_a

    .line 703
    :catchall_3
    move-exception v0

    :goto_9
    invoke-static {v14, v13}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 704
    throw v0

    .line 700
    :catch_1
    move-exception v0

    .line 701
    :goto_a
    nop

    .line 703
    invoke-static {v14, v13}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 701
    const/16 v16, 0x0

    return-object v16

    .line 608
    :cond_f
    :goto_b
    const/16 v16, 0x0

    return-object v16

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static fuseFramesGpu([[SIIIII[[F[[F[[F[[F[F[F[[F[[FDF)[I
    .locals 25

    .line 479
    move/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p5

    move/from16 v4, p16

    invoke-static {}, Lcom/motorola/camera/custom/GpuRawPipeline;->isCurrentContextComputeCapable()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_12

    const/4 v5, 0x2

    if-lt v0, v5, :cond_12

    const/4 v7, 0x1

    if-eq v3, v7, :cond_0

    if-eq v3, v5, :cond_0

    move-object/from16 v20, v6

    goto/16 :goto_f

    .line 482
    :cond_0
    mul-int v8, v1, v2

    .line 483
    add-int/lit8 v9, v8, 0x1

    shr-int/2addr v9, v7

    .line 484
    nop

    .line 485
    const/4 v10, 0x4

    new-array v11, v10, [I

    .line 487
    const/4 v12, 0x0

    :try_start_0
    const-string v13, "#version 310 es\nprecision highp float;\nprecision highp int;\nlayout(local_size_x=8, local_size_y=8) in;\nlayout(std430, binding=0) readonly buffer AnchorRaw { uint anchorWords[]; };\nlayout(std430, binding=1) readonly buffer FrameRaw { uint frameWords[]; };\nlayout(std430, binding=2) readonly buffer TileShifts { vec2 tileShift[]; };\nlayout(std430, binding=3) buffer AccumBuf { vec2 accum[]; };\nuniform int width, height, tileCols, mode, frameIdx;\nuniform float expScale, noiseVar, whiteLevel;\nuniform vec4 anchorBlack, anchorInv, frameBlack, frameInv;\nuniform vec4 anchorNoiseA, anchorNoiseB, frameNoiseA, frameNoiseB;\nfloat readWord(uint word, int odd) { return float(odd == 0 ? (word & 65535u) : (word >> 16)); }\nfloat readAnchorLin(int x, int y, int phase) {\n  int idx = y * width + x;\n  float dn = readWord(anchorWords[idx >> 1], idx & 1);\n  return (dn - anchorBlack[phase]) * anchorInv[phase];\n}\nfloat readFrameLin(int x, int y, int phase) {\n  int idx = y * width + x;\n  float dn = readWord(frameWords[idx >> 1], idx & 1);\n  return (dn - frameBlack[phase]) * frameInv[phase];\n}\nfloat sampleFramePhase(float x, float y, int phase) {\n  int px = phase & 1;\n  int py = phase >> 1;\n  int lastX = width - 1 - ((width - 1 - px) & 1);\n  int lastY = height - 2 + py;\n  float u = clamp((x - float(px)) * 0.5, 0.0, float((lastX - px) >> 1));\n  float v = clamp((y - float(py)) * 0.5, 0.0, float((height >> 1) - 1));\n  int col = int(floor(u));\n  int row = int(floor(v));\n  int x0 = (col << 1) + px;\n  int y0 = (row << 1) + py;\n  int x1 = min(x0 + 2, lastX);\n  int y1 = min(y0 + 2, lastY);\n  float fx = u - float(col);\n  float fy = v - float(row);\n  float t = mix(readFrameLin(x0, y0, phase), readFrameLin(x1, y0, phase), fx);\n  float b = mix(readFrameLin(x0, y1, phase), readFrameLin(x1, y1, phase), fx);\n  return mix(t, b, fy);\n}\nvoid main() {\n  int x = int(gl_GlobalInvocationID.x);\n  int y = int(gl_GlobalInvocationID.y);\n  if (x >= width || y >= height) return;\n  int idx = y * width + x;\n  int phase = ((y & 1) << 1) | (x & 1);\n  float refVal = readAnchorLin(x, y, phase);\n  if (frameIdx == 0) {\n    float w0 = 1.0;\n    if (mode == 2) {\n      float safe = clamp((1.0 - refVal) / 0.08, 0.0, 1.0);\n      if (refVal >= 1.0 - 0.5 * anchorInv[phase]) safe = 0.0;\n      w0 = safe * safe;\n    }\n    accum[idx] = vec2(refVal * w0, w0);\n    return;\n  }\n  int tile = (y >> 4) * tileCols + (x >> 4);\n  vec2 sh = tileShift[tile];\n  float sx = float(x) + sh.x;\n  float sy = float(y) + sh.y;\n  if (sx < 0.0 || sy < 0.0 || sx > float(width - 1) || sy > float(height - 1)) return;\n  float v = sampleFramePhase(sx, sy, phase);\n  float rad = v * expScale;\n  float refClamp = clamp(refVal, 0.0, 1.0);\n  float fClamp = clamp(refVal / max(1e-6, expScale), 0.0, 1.0);\n  float aVar = anchorNoiseA[phase] * refClamp + anchorNoiseB[phase];\n  float fVar = (frameNoiseA[phase] * fClamp + frameNoiseB[phase]) * expScale * expScale;\n  float physVar = 3.0 * (aVar + fVar);\n  float effVar = physVar > 0.0 ? (0.5 * noiseVar + 0.5 * physVar) : noiseVar;\n  float w = 1.0;\n  if (mode == 2) {\n    float safe = clamp((1.0 - v) / 0.08, 0.0, 1.0);\n    if (v >= 1.0 - 0.5 * frameInv[phase]) safe = 0.0;\n    w = (safe * safe) / max(1e-6, expScale * expScale);\n    if (refVal < 0.85) {\n      float diff = rad - refVal;\n      float ratio = (diff * diff) / max(effVar, 0.000016);\n      w = ratio > 25.0 ? 0.0 : w / (1.0 + 0.25 * ratio);\n    }\n  } else if (mode == 1) {\n    float diff = rad - refVal;\n    float ratio = (diff * diff) / max(1e-8, effVar);\n    w = ratio > 25.0 ? 0.0 : 1.0 / (1.0 + ratio);\n  }\n  vec2 prev = accum[idx];\n  accum[idx] = vec2(prev.x + rad * w, prev.y + w);\n}\n"

    invoke-static {v13}, Lcom/motorola/camera/custom/GpuRawPipeline;->compileComputeProgram(Ljava/lang/String;)I

    move-result v13
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 488
    if-nez v13, :cond_1

    .line 592
    invoke-static {v13, v11}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 488
    return-object v6

    .line 489
    :cond_1
    :try_start_1
    invoke-static {v10, v11, v12}, Landroid/opengl/GLES31;->glGenBuffers(I[II)V

    .line 490
    aget v14, v11, v12

    if-eqz v14, :cond_11

    aget v14, v11, v7

    if-eqz v14, :cond_11

    aget v14, v11, v5

    if-eqz v14, :cond_11

    const/4 v14, 0x3

    aget v15, v11, v14

    if-nez v15, :cond_2

    move-object/from16 v20, v6

    goto/16 :goto_b

    .line 492
    :cond_2
    mul-int/2addr v9, v10

    invoke-static {v9}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v15

    move/from16 v16, v5

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v15, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 493
    aget-object v15, p0, v12

    invoke-static {v15, v8, v5}, Lcom/motorola/camera/custom/GpuRawPipeline;->packShortPairs([SILjava/nio/ByteBuffer;)V

    .line 494
    aget v15, v11, v12

    const v7, 0x90d2

    invoke-static {v7, v15}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 495
    const v15, 0x88e0

    invoke-static {v7, v9, v5, v15}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 496
    aget v15, v11, v12

    invoke-static {v7, v12, v15}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 498
    aget v15, v11, v14

    invoke-static {v7, v15}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 499
    mul-int/lit8 v15, v8, 0x8

    move/from16 v19, v12

    const v12, 0x88e1

    invoke-static {v7, v15, v6, v12}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 500
    aget v12, v11, v14

    invoke-static {v7, v14, v12}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 502
    new-array v12, v10, [F

    fill-array-data v12, :array_0

    .line 503
    invoke-static {v13}, Landroid/opengl/GLES31;->glUseProgram(I)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 504
    move-object/from16 v20, v6

    :try_start_2
    const-string v6, "width"

    invoke-static {v13, v6}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v6

    invoke-static {v6, v1}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 505
    const-string v6, "height"

    invoke-static {v13, v6}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v6

    invoke-static {v6, v2}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 506
    const-string v6, "tileCols"

    invoke-static {v13, v6}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v6

    move/from16 v21, v14

    move/from16 v14, p4

    invoke-static {v6, v14}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 507
    const-string v6, "mode"

    invoke-static {v13, v6}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v6

    invoke-static {v6, v3}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 508
    const-string v3, "whiteLevel"

    invoke-static {v13, v3}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v3

    invoke-static {v3, v4}, Landroid/opengl/GLES31;->glUniform1f(IF)V

    .line 509
    const-string v3, "anchorBlack"

    invoke-static {v13, v3}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v3

    aget-object v6, p6, v19

    move/from16 v10, v19

    const/4 v14, 0x1

    invoke-static {v3, v14, v6, v10}, Landroid/opengl/GLES31;->glUniform4fv(II[FI)V

    .line 510
    const-string v3, "anchorInv"

    invoke-static {v13, v3}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v3

    aget-object v6, p7, v10

    const/4 v14, 0x1

    invoke-static {v3, v14, v6, v10}, Landroid/opengl/GLES31;->glUniform4fv(II[FI)V

    .line 511
    const-string v3, "anchorNoiseA"

    invoke-static {v13, v3}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v3

    .line 512
    aget-object v6, p8, v10

    if-eqz v6, :cond_3

    aget-object v6, p8, v10

    goto :goto_0

    :cond_3
    move-object v6, v12

    .line 511
    :goto_0
    const/4 v10, 0x0

    const/4 v14, 0x1

    invoke-static {v3, v14, v6, v10}, Landroid/opengl/GLES31;->glUniform4fv(II[FI)V

    .line 513
    const-string v3, "anchorNoiseB"

    invoke-static {v13, v3}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v3

    .line 514
    aget-object v6, p9, v10

    if-eqz v6, :cond_4

    aget-object v6, p9, v10

    goto :goto_1

    :cond_4
    move-object v6, v12

    .line 513
    :goto_1
    const/4 v10, 0x0

    const/4 v14, 0x1

    invoke-static {v3, v14, v6, v10}, Landroid/opengl/GLES31;->glUniform4fv(II[FI)V

    .line 516
    add-int/lit8 v3, v1, 0x8

    sub-int/2addr v3, v14

    div-int/lit8 v3, v3, 0x8

    .line 517
    add-int/lit8 v6, v2, 0x8

    sub-int/2addr v6, v14

    div-int/lit8 v6, v6, 0x8

    .line 518
    const/16 v19, 0x0

    aget-object v10, p12, v19

    array-length v10, v10

    .line 519
    invoke-static {v14, v10}, Ljava/lang/Math;->max(II)I

    move-result v22

    mul-int/lit8 v22, v22, 0x8

    invoke-static/range {v22 .. v22}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v14

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v7

    invoke-virtual {v14, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 521
    const/4 v14, 0x0

    :goto_2
    if-ge v14, v0, :cond_9

    .line 522
    aget-object v0, p0, v14

    invoke-static {v0, v8, v5}, Lcom/motorola/camera/custom/GpuRawPipeline;->packShortPairs([SILjava/nio/ByteBuffer;)V

    .line 523
    const/16 v17, 0x1

    aget v0, v11, v17

    move-object/from16 v23, v12

    const v12, 0x90d2

    invoke-static {v12, v0}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 524
    const v0, 0x88e0

    invoke-static {v12, v9, v5, v0}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 525
    aget v0, v11, v17

    move-object/from16 v24, v5

    move/from16 v5, v17

    invoke-static {v12, v5, v0}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 527
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/ByteBuffer;

    .line 528
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    .line 529
    const/4 v5, 0x0

    :goto_3
    if-ge v5, v10, :cond_5

    .line 530
    aget-object v12, p12, v14

    aget v12, v12, v5

    invoke-virtual {v0, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    .line 531
    aget-object v12, p13, v14

    aget v12, v12, v5

    invoke-virtual {v0, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    .line 529
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 533
    :cond_5
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/ByteBuffer;

    .line 534
    aget v0, v11, v16

    const v12, 0x90d2

    invoke-static {v12, v0}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 535
    mul-int/lit8 v0, v10, 0x8

    const v5, 0x88e0

    invoke-static {v12, v0, v7, v5}, Landroid/opengl/GLES31;->glBufferData(IILjava/nio/Buffer;I)V

    .line 536
    aget v0, v11, v16

    move/from16 v5, v16

    invoke-static {v12, v5, v0}, Landroid/opengl/GLES31;->glBindBufferBase(III)V

    .line 538
    const-string v0, "frameIdx"

    invoke-static {v13, v0}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    invoke-static {v0, v14}, Landroid/opengl/GLES31;->glUniform1i(II)V

    .line 539
    const-string v0, "expScale"

    invoke-static {v13, v0}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    aget v12, p10, v14

    invoke-static {v0, v12}, Landroid/opengl/GLES31;->glUniform1f(IF)V

    .line 540
    const-string v0, "noiseVar"

    invoke-static {v13, v0}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    aget v12, p11, v14

    invoke-static {v0, v12}, Landroid/opengl/GLES31;->glUniform1f(IF)V

    .line 541
    const-string v0, "frameBlack"

    invoke-static {v13, v0}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    aget-object v12, p6, v14

    move-object/from16 p4, v7

    const/4 v5, 0x1

    const/4 v7, 0x0

    invoke-static {v0, v5, v12, v7}, Landroid/opengl/GLES31;->glUniform4fv(II[FI)V

    .line 542
    const-string v0, "frameInv"

    invoke-static {v13, v0}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    aget-object v5, p7, v14

    const/4 v7, 0x1

    const/4 v12, 0x0

    invoke-static {v0, v7, v5, v12}, Landroid/opengl/GLES31;->glUniform4fv(II[FI)V

    .line 543
    const-string v0, "frameNoiseA"

    invoke-static {v13, v0}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    .line 544
    aget-object v5, p8, v14

    if-eqz v5, :cond_6

    aget-object v5, p8, v14

    goto :goto_4

    :cond_6
    move-object/from16 v5, v23

    .line 543
    :goto_4
    const/4 v7, 0x1

    const/4 v12, 0x0

    invoke-static {v0, v7, v5, v12}, Landroid/opengl/GLES31;->glUniform4fv(II[FI)V

    .line 545
    const-string v0, "frameNoiseB"

    invoke-static {v13, v0}, Landroid/opengl/GLES31;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    .line 546
    aget-object v5, p9, v14

    if-eqz v5, :cond_7

    aget-object v5, p9, v14

    goto :goto_5

    :cond_7
    move-object/from16 v5, v23

    .line 545
    :goto_5
    const/4 v7, 0x1

    const/4 v12, 0x0

    invoke-static {v0, v7, v5, v12}, Landroid/opengl/GLES31;->glUniform4fv(II[FI)V

    .line 548
    invoke-static {v3, v6, v7}, Landroid/opengl/GLES31;->glDispatchCompute(III)V

    .line 549
    const/16 v0, 0x2200

    invoke-static {v0}, Landroid/opengl/GLES31;->glMemoryBarrier(I)V

    .line 550
    invoke-static {}, Landroid/opengl/GLES31;->glGetError()I

    move-result v0
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_8

    .line 592
    invoke-static {v13, v11}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 550
    return-object v20

    .line 521
    :cond_8
    add-int/lit8 v14, v14, 0x1

    move/from16 v0, p1

    move-object/from16 v7, p4

    move-object/from16 v12, v23

    move-object/from16 v5, v24

    const/16 v16, 0x2

    goto/16 :goto_2

    .line 553
    :cond_9
    :try_start_3
    aget v0, v11, v21

    const v12, 0x90d2

    invoke-static {v12, v0}, Landroid/opengl/GLES31;->glBindBuffer(II)V

    .line 554
    const/4 v10, 0x0

    const/4 v14, 0x1

    invoke-static {v12, v10, v15, v14}, Landroid/opengl/GLES31;->glMapBufferRange(IIII)Ljava/nio/Buffer;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 555
    if-nez v0, :cond_a

    .line 592
    invoke-static {v13, v11}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 555
    return-object v20

    .line 556
    :cond_a
    mul-int/lit8 v3, v8, 0x2

    :try_start_4
    new-array v3, v3, [F
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 559
    :try_start_5
    check-cast v0, Ljava/nio/ByteBuffer;

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->get([F)Ljava/nio/FloatBuffer;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 561
    const v22, 0x90d2

    :try_start_6
    invoke-static/range {v22 .. v22}, Landroid/opengl/GLES31;->glUnmapBuffer(I)Z

    move-result v0

    .line 562
    nop

    .line 563
    if-eqz v0, :cond_10

    invoke-static {}, Landroid/opengl/GLES31;->glGetError()I

    move-result v0

    if-eqz v0, :cond_b

    goto/16 :goto_a

    .line 565
    :cond_b
    new-array v0, v8, [I

    .line 566
    const/4 v5, 0x4

    new-array v6, v5, [I

    .line 567
    const/4 v7, 0x0

    :goto_6
    if-ge v7, v5, :cond_c

    const/16 v19, 0x0

    aget-object v8, p6, v19

    aget v8, v8, v7

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v8, v8

    aput v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_6

    .line 568
    :cond_c
    float-to-double v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    double-to-int v5, v7

    .line 569
    const/4 v10, 0x0

    :goto_7
    if-ge v10, v2, :cond_f

    .line 570
    mul-int v7, v10, v1

    .line 571
    and-int/lit8 v8, v10, 0x1

    const/16 v17, 0x1

    shl-int/lit8 v8, v8, 0x1

    .line 572
    const/4 v9, 0x0

    :goto_8
    if-ge v9, v1, :cond_e

    .line 573
    add-int v12, v7, v9

    .line 574
    and-int/lit8 v14, v9, 0x1

    or-int/2addr v14, v8

    .line 575
    mul-int/lit8 v15, v12, 0x2

    aget v16, v3, v15

    .line 576
    add-int/lit8 v15, v15, 0x1

    aget v15, v3, v15

    .line 578
    const v18, 0x358637bd    # 1.0E-6f

    cmpl-float v18, v15, v18

    if-lez v18, :cond_d

    .line 579
    div-float v15, v16, v15

    move-object/from16 v16, v0

    float-to-double v0, v15

    goto :goto_9

    .line 581
    :cond_d
    move-object/from16 v16, v0

    const/16 v19, 0x0

    aget-object v0, p0, v19

    aget-short v0, v0, v12

    const v1, 0xffff

    and-int/2addr v0, v1

    int-to-float v0, v0

    aget-object v1, p6, v19

    aget v1, v1, v14

    sub-float/2addr v0, v1

    aget-object v1, p7, v19

    aget v1, v1, v14

    mul-float/2addr v0, v1

    float-to-double v0, v0

    .line 583
    :goto_9
    move-wide/from16 p4, v0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    move-object v15, v3

    div-double v2, p4, p14

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    .line 584
    const/16 v19, 0x0

    aget-object v2, p6, v19

    aget v2, v2, v14

    float-to-double v2, v2

    aget-object v18, p6, v19

    aget v18, v18, v14

    move-wide/from16 p4, v0

    sub-float v0, v4, v18

    float-to-double v0, v0

    mul-double v0, v0, p4

    add-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    .line 585
    aget v1, v6, v14

    invoke-static {v5, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, v16, v12
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 572
    add-int/lit8 v9, v9, 0x1

    move/from16 v1, p2

    move/from16 v2, p3

    move-object v3, v15

    move-object/from16 v0, v16

    goto :goto_8

    .line 569
    :cond_e
    move-object/from16 v16, v0

    move-object v15, v3

    const/16 v19, 0x0

    add-int/lit8 v10, v10, 0x1

    move/from16 v1, p2

    move/from16 v2, p3

    goto/16 :goto_7

    .line 588
    :cond_f
    move-object/from16 v16, v0

    .line 592
    invoke-static {v13, v11}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 588
    return-object v16

    .line 592
    :cond_10
    :goto_a
    invoke-static {v13, v11}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 563
    return-object v20

    .line 561
    :catchall_0
    move-exception v0

    const v22, 0x90d2

    :try_start_7
    invoke-static/range {v22 .. v22}, Landroid/opengl/GLES31;->glUnmapBuffer(I)Z

    .line 562
    throw v0
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 589
    :catch_0
    move-exception v0

    goto :goto_c

    .line 490
    :cond_11
    move-object/from16 v20, v6

    .line 592
    :goto_b
    invoke-static {v13, v11}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 490
    return-object v20

    .line 592
    :catchall_1
    move-exception v0

    move v12, v13

    goto :goto_d

    .line 589
    :catch_1
    move-exception v0

    move-object/from16 v20, v6

    :goto_c
    move v12, v13

    goto :goto_e

    .line 592
    :catchall_2
    move-exception v0

    move/from16 v19, v12

    :goto_d
    invoke-static {v12, v11}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 593
    throw v0

    .line 589
    :catch_2
    move-exception v0

    move-object/from16 v20, v6

    move/from16 v19, v12

    .line 590
    :goto_e
    nop

    .line 592
    invoke-static {v12, v11}, Lcom/motorola/camera/custom/GpuRawPipeline;->cleanup(I[I)V

    .line 590
    return-object v20

    .line 479
    :cond_12
    move-object/from16 v20, v6

    .line 480
    :goto_f
    return-object v20

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method static isCurrentContextComputeCapable()Z
    .locals 3

    .line 352
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v1

    if-eqz v1, :cond_3

    sget-object v1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    .line 353
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 356
    :cond_0
    const/16 v1, 0x1f02

    invoke-static {v1}, Landroid/opengl/GLES31;->glGetString(I)Ljava/lang/String;

    move-result-object v1

    .line 357
    if-eqz v1, :cond_2

    const-string v2, "OpenGL ES 3.1"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "OpenGL ES 3.2"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0

    .line 354
    :cond_3
    :goto_0
    return v0

    .line 358
    :catch_0
    move-exception v1

    .line 359
    return v0
.end method

.method private static packShortPairs([SILjava/nio/ByteBuffer;)V
    .locals 6

    .line 708
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/ByteBuffer;

    .line 709
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->asIntBuffer()Ljava/nio/IntBuffer;

    move-result-object v0

    .line 710
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_1

    .line 711
    aget-short v3, p0, v2

    const v4, 0xffff

    and-int/2addr v3, v4

    .line 712
    add-int/lit8 v5, v2, 0x1

    if-ge v5, p1, :cond_0

    aget-short v5, p0, v5

    and-int/2addr v4, v5

    goto :goto_1

    :cond_0
    move v4, v1

    .line 713
    :goto_1
    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v3, v4

    invoke-virtual {v0, v3}, Ljava/nio/IntBuffer;->put(I)Ljava/nio/IntBuffer;

    .line 710
    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 715
    :cond_1
    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/ByteBuffer;

    .line 716
    return-void
.end method
