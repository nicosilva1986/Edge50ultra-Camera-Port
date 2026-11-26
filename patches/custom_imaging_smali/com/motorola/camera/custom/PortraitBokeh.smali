.class final Lcom/motorola/camera/custom/PortraitBokeh;
.super Ljava/lang/Object;
.source "PortraitBokeh.java"


# static fields
.field private static final BG_DEPTH:I = 0x28

.field private static final MAX_SIDE:I = 0x3c0

.field private static final SUBJECT_DEPTH:I = 0xd2


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static boxFilter([F[F[FIII)V
    .locals 8

    .line 193
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x0

    if-ge v1, p4, :cond_4

    .line 194
    mul-int v3, v1, p3

    .line 195
    nop

    .line 196
    nop

    .line 197
    add-int/lit8 v4, p3, -0x1

    invoke-static {v4, p5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 198
    move v5, v0

    move v6, v5

    :goto_1
    if-gt v5, v4, :cond_0

    .line 199
    add-int v7, v3, v5

    aget v7, p0, v7

    add-float/2addr v2, v7

    .line 200
    add-int/lit8 v6, v6, 0x1

    .line 198
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 202
    :cond_0
    move v4, v0

    :goto_2
    if-ge v4, p3, :cond_3

    .line 203
    add-int v5, v3, v4

    int-to-float v7, v6

    div-float v7, v2, v7

    aput v7, p2, v5

    .line 204
    add-int v5, v4, p5

    add-int/lit8 v5, v5, 0x1

    .line 205
    if-ge v5, p3, :cond_1

    .line 206
    add-int/2addr v5, v3

    aget v5, p0, v5

    add-float/2addr v2, v5

    .line 207
    add-int/lit8 v6, v6, 0x1

    .line 209
    :cond_1
    sub-int v5, v4, p5

    .line 210
    if-ltz v5, :cond_2

    .line 211
    add-int/2addr v5, v3

    aget v5, p0, v5

    sub-float/2addr v2, v5

    .line 212
    add-int/lit8 v6, v6, -0x1

    .line 202
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 193
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 217
    :cond_4
    move p0, v0

    :goto_3
    if-ge p0, p3, :cond_9

    .line 218
    nop

    .line 219
    nop

    .line 220
    add-int/lit8 v1, p4, -0x1

    invoke-static {v1, p5}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 221
    move v3, v0

    move v5, v3

    move v4, v2

    :goto_4
    if-gt v3, v1, :cond_5

    .line 222
    mul-int v6, v3, p3

    add-int/2addr v6, p0

    aget v6, p2, v6

    add-float/2addr v4, v6

    .line 223
    add-int/lit8 v5, v5, 0x1

    .line 221
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 225
    :cond_5
    move v1, v0

    :goto_5
    if-ge v1, p4, :cond_8

    .line 226
    mul-int v3, v1, p3

    add-int/2addr v3, p0

    int-to-float v6, v5

    div-float v6, v4, v6

    aput v6, p1, v3

    .line 227
    add-int v3, v1, p5

    add-int/lit8 v3, v3, 0x1

    .line 228
    if-ge v3, p4, :cond_6

    .line 229
    mul-int/2addr v3, p3

    add-int/2addr v3, p0

    aget v3, p2, v3

    add-float/2addr v4, v3

    .line 230
    add-int/lit8 v5, v5, 0x1

    .line 232
    :cond_6
    sub-int v3, v1, p5

    .line 233
    if-ltz v3, :cond_7

    .line 234
    mul-int/2addr v3, p3

    add-int/2addr v3, p0

    aget v3, p2, v3

    sub-float/2addr v4, v3

    .line 235
    add-int/lit8 v5, v5, -0x1

    .line 225
    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 217
    :cond_8
    add-int/lit8 p0, p0, 0x1

    goto :goto_3

    .line 239
    :cond_9
    return-void
.end method

.method private static buildFaceDepthMap(Landroid/hardware/camera2/TotalCaptureResult;Landroid/hardware/camera2/CameraCharacteristics;IIZ)[B
    .locals 29

    .line 322
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    const/4 v5, 0x0

    if-nez v1, :cond_0

    return-object v5

    .line 323
    :cond_0
    nop

    .line 325
    :try_start_0
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->STATISTICS_FACES:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/hardware/camera2/params/Face;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 326
    move-object v6, v0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v6, v5

    .line 327
    :goto_0
    if-eqz v6, :cond_18

    array-length v0, v6

    if-nez v0, :cond_1

    move-object/from16 v16, v5

    goto/16 :goto_11

    .line 329
    :cond_1
    nop

    .line 331
    :try_start_1
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SCALER_CROP_REGION:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 332
    move-object v1, v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v1, v5

    .line 333
    :goto_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-lez v0, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-gtz v0, :cond_3

    :cond_2
    if-eqz v2, :cond_3

    .line 335
    :try_start_2
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 336
    move-object v1, v0

    goto :goto_2

    :catchall_2
    move-exception v0

    .line 338
    :cond_3
    :goto_2
    if-eqz v1, :cond_17

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-lez v0, :cond_17

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v0

    if-gtz v0, :cond_4

    move-object/from16 v16, v5

    goto/16 :goto_10

    .line 340
    :cond_4
    if-eqz p4, :cond_5

    const/16 v8, 0x10e

    goto :goto_3

    :cond_5
    const/16 v0, 0x5a

    move v8, v0

    .line 341
    :goto_3
    if-eqz v2, :cond_7

    .line 343
    :try_start_3
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_ORIENTATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v2, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 344
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    rem-int/lit16 v0, v0, 0x168

    add-int/lit16 v0, v0, 0x168

    rem-int/lit16 v8, v0, 0x168
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 345
    :cond_6
    :goto_4
    goto :goto_5

    :catchall_3
    move-exception v0

    goto :goto_4

    .line 348
    :cond_7
    :goto_5
    const/4 v0, 0x1

    if-le v4, v3, :cond_8

    move v9, v0

    goto :goto_6

    :cond_8
    const/4 v9, 0x0

    .line 349
    :goto_6
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v10

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v11

    if-le v10, v11, :cond_9

    goto :goto_7

    :cond_9
    const/4 v0, 0x0

    .line 350
    :goto_7
    array-length v10, v6

    const/4 v11, 0x4

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 351
    new-array v11, v10, [D

    new-array v12, v10, [D

    new-array v13, v10, [D

    new-array v14, v10, [D

    .line 352
    nop

    .line 353
    const/4 v2, 0x0

    const/4 v15, 0x0

    :goto_8
    move-object/from16 v16, v5

    array-length v5, v6

    if-ge v15, v5, :cond_11

    if-ge v2, v10, :cond_11

    .line 354
    aget-object v5, v6, v15

    .line 355
    if-eqz v5, :cond_10

    invoke-virtual {v5}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v17

    if-nez v17, :cond_a

    move-object/from16 v24, v1

    move/from16 v18, v2

    move-object/from16 v17, v6

    move/from16 v20, v8

    move/from16 p1, v10

    move-object/from16 v23, v11

    goto/16 :goto_b

    .line 356
    :cond_a
    invoke-virtual {v5}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    .line 357
    invoke-virtual {v5}, Landroid/graphics/Rect;->centerX()I

    move-result v17

    iget v7, v1, Landroid/graphics/Rect;->left:I

    sub-int v7, v17, v7

    move-object/from16 p1, v5

    move-object/from16 v17, v6

    int-to-double v5, v7

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v7

    move-wide/from16 v19, v5

    int-to-double v5, v7

    div-double v5, v19, v5

    .line 358
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->centerY()I

    move-result v7

    move-wide/from16 v19, v5

    iget v5, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v7, v5

    int-to-double v5, v7

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v7

    move-wide/from16 v21, v5

    int-to-double v5, v7

    div-double v5, v21, v5

    .line 359
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->width()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    move-wide/from16 v21, v5

    int-to-double v5, v7

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v7

    move-wide/from16 v23, v5

    int-to-double v5, v7

    div-double v5, v23, v5

    move v7, v10

    move-object/from16 v23, v11

    const-wide v10, 0x3faeb851eb851eb8L    # 0.06

    invoke-static {v10, v11, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    .line 360
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Rect;->height()I

    move-result v24

    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->abs(I)I

    move-result v10

    int-to-double v10, v10

    move-object/from16 v24, v1

    invoke-virtual/range {v24 .. v24}, Landroid/graphics/Rect;->height()I

    move-result v1

    move-wide/from16 v27, v5

    int-to-double v5, v1

    div-double/2addr v10, v5

    const-wide v5, 0x3faeb851eb851eb8L    # 0.06

    invoke-static {v5, v6, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    .line 363
    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    if-ne v9, v0, :cond_e

    .line 364
    const/16 v1, 0x10e

    if-ne v8, v1, :cond_b

    .line 365
    nop

    .line 366
    sub-double v18, v10, v19

    .line 367
    if-eqz p4, :cond_d

    sub-double v10, v10, v21

    move-wide/from16 v21, v10

    goto :goto_9

    .line 369
    :cond_b
    sub-double v21, v10, v21

    .line 370
    nop

    .line 371
    if-eqz p4, :cond_c

    sub-double v10, v10, v21

    move-wide/from16 v21, v10

    :cond_c
    move-wide/from16 v18, v19

    .line 373
    :cond_d
    :goto_9
    nop

    .line 374
    move-wide/from16 v10, v27

    move-wide/from16 v27, v5

    move-wide/from16 v5, v18

    move/from16 v18, v2

    move-wide/from16 v1, v21

    goto :goto_a

    .line 376
    :cond_e
    const/16 v1, 0x10e

    if-eqz p4, :cond_f

    sub-double v10, v10, v19

    move-wide/from16 v19, v10

    .line 377
    :cond_f
    nop

    .line 378
    nop

    .line 379
    move/from16 v18, v2

    move-wide v10, v5

    move-wide/from16 v1, v19

    move-wide/from16 v5, v21

    .line 381
    :goto_a
    move/from16 p1, v7

    move/from16 v20, v8

    const-wide v7, 0x3fee666666666666L    # 0.95

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    const-wide v7, 0x3fa999999999999aL    # 0.05

    invoke-static {v7, v8, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    int-to-double v7, v3

    mul-double/2addr v1, v7

    aput-wide v1, v23, v18

    .line 382
    const-wide v1, 0x3fee666666666666L    # 0.95

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    move-wide/from16 v21, v1

    const-wide v1, 0x3fa999999999999aL    # 0.05

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    int-to-double v5, v4

    mul-double/2addr v1, v5

    aput-wide v1, v12, v18

    .line 383
    const-wide v25, 0x3fc1eb851eb851ecL    # 0.14

    mul-double v1, v7, v25

    mul-double v27, v27, v7

    mul-double v7, v27, v21

    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    aput-wide v1, v13, v18

    .line 384
    mul-double v1, v5, v25

    mul-double/2addr v10, v5

    const-wide v5, 0x3ff2666666666666L    # 1.15

    mul-double/2addr v10, v5

    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    aput-wide v1, v14, v18

    .line 385
    add-int/lit8 v2, v18, 0x1

    goto :goto_c

    .line 355
    :cond_10
    move-object/from16 v24, v1

    move/from16 v18, v2

    move-object/from16 v17, v6

    move/from16 v20, v8

    move/from16 p1, v10

    move-object/from16 v23, v11

    .line 353
    :goto_b
    move/from16 v2, v18

    :goto_c
    add-int/lit8 v15, v15, 0x1

    move/from16 v10, p1

    move-object/from16 v5, v16

    move-object/from16 v6, v17

    move/from16 v8, v20

    move-object/from16 v11, v23

    move-object/from16 v1, v24

    goto/16 :goto_8

    :cond_11
    move/from16 v18, v2

    move-object/from16 v23, v11

    .line 387
    if-nez v18, :cond_12

    return-object v16

    .line 389
    :cond_12
    mul-int v0, v3, v4

    new-array v0, v0, [B

    .line 390
    const/4 v1, 0x0

    :goto_d
    if-ge v1, v4, :cond_16

    .line 391
    mul-int v2, v1, v3

    .line 392
    const/4 v5, 0x0

    :goto_e
    if-ge v5, v3, :cond_15

    .line 393
    nop

    .line 394
    const-wide v6, 0x4058c00000000000L    # 99.0

    const/4 v8, 0x0

    :goto_f
    move/from16 v9, v18

    if-ge v8, v9, :cond_14

    .line 395
    int-to-double v10, v5

    aget-wide v15, v23, v8

    sub-double v15, v10, v15

    aget-wide v17, v13, v8

    div-double v15, v15, v17

    .line 396
    move/from16 p1, v2

    int-to-double v2, v1

    aget-wide v17, v12, v8

    sub-double v17, v2, v17

    aget-wide v19, v14, v8

    div-double v17, v17, v19

    .line 397
    mul-double/2addr v15, v15

    mul-double v17, v17, v17

    add-double v15, v15, v17

    move-object/from16 v17, v0

    move/from16 v18, v1

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    .line 398
    aget-wide v15, v23, v8

    sub-double/2addr v10, v15

    aget-wide v15, v13, v8

    const-wide v19, 0x3ffa666666666666L    # 1.65

    mul-double v15, v15, v19

    div-double/2addr v10, v15

    .line 399
    aget-wide v15, v12, v8

    aget-wide v19, v14, v8

    const-wide v21, 0x3ff7333333333333L    # 1.45

    mul-double v19, v19, v21

    add-double v15, v15, v19

    sub-double/2addr v2, v15

    aget-wide v15, v14, v8

    const-wide v19, 0x3ffd99999999999aL    # 1.85

    mul-double v15, v15, v19

    div-double/2addr v2, v15

    .line 400
    mul-double/2addr v10, v10

    mul-double/2addr v2, v2

    add-double/2addr v10, v2

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    .line 401
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    .line 402
    cmpg-double v2, v0, v6

    if-gez v2, :cond_13

    move-wide v6, v0

    .line 394
    :cond_13
    add-int/lit8 v8, v8, 0x1

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v0, v17

    move/from16 v1, v18

    move/from16 v18, v9

    goto :goto_f

    .line 404
    :cond_14
    move-object/from16 v17, v0

    move/from16 v18, v1

    move/from16 p1, v2

    add-int v2, p1, v5

    invoke-static {v6, v7}, Lcom/motorola/camera/custom/PortraitBokeh;->smoothFocusByte(D)B

    move-result v0

    aput-byte v0, v17, v2

    .line 392
    add-int/lit8 v5, v5, 0x1

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v0, v17

    move/from16 v18, v9

    goto/16 :goto_e

    .line 390
    :cond_15
    move-object/from16 v17, v0

    move/from16 v9, v18

    move/from16 v18, v1

    add-int/lit8 v1, v18, 0x1

    move/from16 v3, p2

    move/from16 v18, v9

    goto/16 :goto_d

    .line 407
    :cond_16
    move-object/from16 v17, v0

    return-object v17

    .line 338
    :cond_17
    move-object/from16 v16, v5

    :goto_10
    return-object v16

    .line 327
    :cond_18
    move-object/from16 v16, v5

    :goto_11
    return-object v16
.end method

.method private static buildRadialDepthMap(II)[B
    .locals 19

    .line 411
    move/from16 v0, p0

    move/from16 v1, p1

    mul-int v2, v0, v1

    new-array v2, v2, [B

    .line 412
    int-to-double v3, v0

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v5, v3

    .line 413
    int-to-double v7, v1

    const-wide v9, 0x3fdccccccccccccdL    # 0.45

    mul-double/2addr v9, v7

    .line 414
    const-wide v11, 0x3fd147ae147ae148L    # 0.27

    mul-double/2addr v3, v11

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    invoke-static {v11, v12, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    .line 415
    const-wide v13, 0x3fd5c28f5c28f5c3L    # 0.34

    mul-double/2addr v7, v13

    invoke-static {v11, v12, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    .line 416
    const/4 v12, 0x0

    :goto_0
    if-ge v12, v1, :cond_1

    .line 417
    int-to-double v13, v12

    sub-double/2addr v13, v9

    div-double/2addr v13, v7

    .line 418
    mul-int v15, v12, v0

    .line 419
    const/4 v11, 0x0

    :goto_1
    if-ge v11, v0, :cond_0

    .line 420
    int-to-double v0, v11

    sub-double/2addr v0, v5

    div-double/2addr v0, v3

    .line 421
    add-int v16, v15, v11

    mul-double/2addr v0, v0

    mul-double v17, v13, v13

    add-double v0, v0, v17

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/motorola/camera/custom/PortraitBokeh;->smoothFocusByte(D)B

    move-result v0

    aput-byte v0, v2, v16

    .line 419
    add-int/lit8 v11, v11, 0x1

    move/from16 v0, p0

    move/from16 v1, p1

    goto :goto_1

    .line 416
    :cond_0
    add-int/lit8 v12, v12, 0x1

    move/from16 v0, p0

    move/from16 v1, p1

    goto :goto_0

    .line 424
    :cond_1
    return-object v2
.end method

.method private static computeRadiusScale(Landroid/hardware/camera2/TotalCaptureResult;Z)F
    .locals 5

    .line 249
    nop

    .line 250
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p0, :cond_2

    .line 252
    :try_start_0
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 253
    const/high16 v2, 0x3f400000    # 0.75f

    const/high16 v3, 0x3f000000    # 0.5f

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v4

    cmpl-float v4, v4, v3

    if-lez v4, :cond_0

    .line 254
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const v4, 0x40dccccd    # 6.9f

    div-float/2addr v1, v4

    const v4, 0x3faccccd    # 1.35f

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 255
    mul-float/2addr v0, v1

    .line 257
    :cond_0
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->LENS_APERTURE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    .line 258
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v3

    if-lez v1, :cond_1

    .line 259
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    const v1, 0x3fcccccd    # 1.6f

    div-float/2addr v1, p0

    const p0, 0x3f99999a    # 1.2f

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 260
    mul-float/2addr v0, p0

    goto :goto_0

    .line 262
    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 264
    :cond_2
    if-nez p1, :cond_3

    .line 265
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->latestRearTofDistanceMm()Ljava/lang/Float;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/camera/custom/PortraitBokeh;->computeTofRadiusFactor(Ljava/lang/Float;)F

    move-result p0

    mul-float/2addr v0, p0

    .line 267
    :cond_3
    const p0, 0x3fb9999a    # 1.45f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const p1, 0x3f333333    # 0.7f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static computeTofRadiusFactor(Ljava/lang/Float;)F
    .locals 2

    .line 242
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 243
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    .line 244
    const/high16 v1, 0x42f00000    # 120.0f

    cmpg-float v1, p0, v1

    if-ltz v1, :cond_2

    const v1, 0x458ca000    # 4500.0f

    cmpl-float v1, p0, v1

    if-lez v1, :cond_1

    goto :goto_0

    .line 245
    :cond_1
    const/high16 v0, 0x44960000    # 1200.0f

    div-float/2addr v0, p0

    const p0, 0x3fa8f5c3    # 1.32f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const v0, 0x3f47ae14    # 0.78f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0

    .line 244
    :cond_2
    :goto_0
    return v0

    .line 242
    :cond_3
    :goto_1
    return v0
.end method

.method private static extractScaledPixels(Landroid/graphics/Bitmap;II)[I
    .locals 9

    .line 271
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 272
    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 273
    :cond_0
    mul-int v0, p1, p2

    new-array v2, v0, [I

    .line 275
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move v7, p1

    move v4, p1

    move v8, p2

    :try_start_0
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 276
    nop

    .line 278
    if-eq v1, p0, :cond_1

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 276
    :cond_1
    return-object v2

    .line 278
    :catchall_0
    move-exception v0

    move-object p1, v0

    if-eq v1, p0, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 279
    :cond_2
    throw p1
.end method

.method private static focus([BII)I
    .locals 9

    .line 435
    const/16 v0, 0x31

    new-array v0, v0, [I

    .line 436
    nop

    .line 437
    const/4 v1, 0x0

    const/4 v2, -0x3

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    if-gt v3, v4, :cond_1

    .line 438
    move v5, v2

    :goto_1
    if-gt v5, v4, :cond_0

    .line 439
    add-int/lit8 v6, v1, 0x1

    div-int/lit8 v7, p2, 0x2

    mul-int v8, v3, p2

    div-int/lit8 v8, v8, 0x20

    add-int/2addr v7, v8

    mul-int/2addr v7, p1

    div-int/lit8 v8, p1, 0x2

    add-int/2addr v7, v8

    mul-int v8, v5, p1

    div-int/lit8 v8, v8, 0x20

    add-int/2addr v7, v8

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    aput v7, v0, v1

    .line 438
    add-int/lit8 v5, v5, 0x1

    move v1, v6

    goto :goto_1

    .line 437
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 443
    :cond_1
    invoke-static {v0}, Ljava/util/Arrays;->sort([I)V

    .line 444
    const/16 p0, 0x18

    aget p0, v0, p0

    return p0
.end method

.method private static matteToDepth([B)[B
    .locals 5

    .line 118
    array-length v0, p0

    new-array v0, v0, [B

    .line 119
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_0

    .line 120
    aget-byte v3, p0, v2

    const/16 v4, 0xff

    and-int/2addr v3, v4

    .line 121
    mul-int/lit16 v3, v3, 0xaa

    add-int/lit8 v3, v3, 0x7f

    div-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x28

    .line 122
    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    .line 119
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 124
    :cond_0
    return-object v0
.end method

.method private static mixLinear(IIF)I
    .locals 4

    .line 518
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 519
    ushr-int/lit8 v1, p0, 0x10

    invoke-static {v1}, Lcom/motorola/camera/custom/BokehKernel;->toLinear(I)F

    move-result v1

    mul-float/2addr v1, v0

    ushr-int/lit8 v2, p1, 0x10

    invoke-static {v2}, Lcom/motorola/camera/custom/BokehKernel;->toLinear(I)F

    move-result v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    .line 520
    ushr-int/lit8 v2, p0, 0x8

    invoke-static {v2}, Lcom/motorola/camera/custom/BokehKernel;->toLinear(I)F

    move-result v2

    mul-float/2addr v2, v0

    ushr-int/lit8 v3, p1, 0x8

    invoke-static {v3}, Lcom/motorola/camera/custom/BokehKernel;->toLinear(I)F

    move-result v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    .line 521
    invoke-static {p0}, Lcom/motorola/camera/custom/BokehKernel;->toLinear(I)F

    move-result p0

    mul-float/2addr p0, v0

    invoke-static {p1}, Lcom/motorola/camera/custom/BokehKernel;->toLinear(I)F

    move-result p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    .line 522
    invoke-static {v1}, Lcom/motorola/camera/custom/BokehKernel;->encodeLinear(F)I

    move-result p1

    shl-int/lit8 p1, p1, 0x10

    const/high16 p2, -0x1000000

    or-int/2addr p1, p2

    .line 523
    invoke-static {v2}, Lcom/motorola/camera/custom/BokehKernel;->encodeLinear(F)I

    move-result p2

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    invoke-static {p0}, Lcom/motorola/camera/custom/BokehKernel;->encodeLinear(F)I

    move-result p0

    or-int/2addr p0, p1

    .line 522
    return p0
.end method

.method static original(Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;)Ljava/nio/ByteBuffer;
    .locals 3

    .line 30
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    iget-object v1, p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mAuxImages:Ljava/util/HashMap;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mMcfAuxData:Lcom/motorola/camera/mcf/McfAuxiliaryData;

    if-nez v1, :cond_0

    goto :goto_1

    .line 31
    :cond_0
    iget-object v1, p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mMcfAuxData:Lcom/motorola/camera/mcf/McfAuxiliaryData;

    sget-object v2, Lcom/motorola/camera/mcf/McfAuxiliaryData;->DEPTHMAP:Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;

    invoke-virtual {v1, v2}, Lcom/motorola/camera/mcf/McfAuxiliaryData;->get(Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/motorola/camera/mcf/McfAuxFrameData;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mMcfAuxData:Lcom/motorola/camera/mcf/McfAuxiliaryData;

    sget-object v2, Lcom/motorola/camera/mcf/McfAuxiliaryData;->IMAGING_MODEL:Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;

    .line 32
    invoke-virtual {v1, v2}, Lcom/motorola/camera/mcf/McfAuxiliaryData;->get(Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/motorola/camera/mcf/McfImagingModelAuxData;

    if-nez v1, :cond_1

    goto :goto_0

    .line 33
    :cond_1
    iget-object p0, p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mAuxImages:Ljava/util/HashMap;

    sget-object v0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord$AuxiliaryImage;->DEPTH_RENDER_ORIGINAL:Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord$AuxiliaryImage;

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    return-object p0

    .line 32
    :cond_2
    :goto_0
    return-object v0

    .line 30
    :cond_3
    :goto_1
    return-object v0
.end method

.method private static readDepth(Lcom/motorola/camera/mcf/McfAuxFrameData;II)[B
    .locals 29

    .line 459
    move/from16 v4, p1

    move/from16 v8, p2

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/camera/mcf/McfAuxFrameData;->getData()[B

    move-result-object v0

    .line 460
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/camera/mcf/McfAuxFrameData;->getWidth()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/camera/mcf/McfAuxFrameData;->getHeight()I

    move-result v2

    .line 461
    if-eqz v0, :cond_24

    const/4 v5, 0x2

    if-lt v1, v5, :cond_24

    if-lt v2, v5, :cond_24

    int-to-long v6, v1

    int-to-long v9, v2

    mul-long/2addr v9, v6

    const-wide/32 v11, 0x1312d00

    cmp-long v9, v9, v11

    if-lez v9, :cond_0

    const/16 v19, 0x0

    goto/16 :goto_11

    .line 462
    :cond_0
    int-to-double v9, v4

    int-to-double v11, v8

    div-double/2addr v9, v11

    .line 463
    int-to-double v11, v1

    int-to-double v13, v2

    div-double v15, v11, v13

    div-double/2addr v15, v9

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    sub-double v15, v15, v17

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->abs(D)D

    move-result-wide v15

    .line 464
    div-double/2addr v13, v11

    div-double/2addr v13, v9

    sub-double v13, v13, v17

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    .line 465
    const/4 v13, 0x0

    if-le v1, v2, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v13

    :goto_0
    const/16 v19, 0x0

    if-le v4, v8, :cond_2

    const/4 v14, 0x1

    goto :goto_1

    :cond_2
    move v14, v13

    :goto_1
    const-wide v20, 0x3fbeb851eb851eb8L    # 0.12

    if-eq v3, v14, :cond_3

    cmpl-double v3, v15, v20

    if-lez v3, :cond_3

    cmpg-double v3, v11, v20

    if-gtz v3, :cond_3

    const/4 v3, 0x1

    goto :goto_2

    :cond_3
    move v3, v13

    .line 466
    :goto_2
    if-nez v3, :cond_4

    cmpl-double v11, v15, v20

    if-lez v11, :cond_4

    return-object v19

    .line 467
    :cond_4
    mul-int v11, v4, v8

    new-array v12, v11, [B

    .line 468
    const-string v14, "NV21"

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/camera/mcf/McfAuxFrameData;->getFormat()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_b

    .line 469
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/camera/mcf/McfAuxFrameData;->getStride()I

    move-result v5

    .line 470
    if-lt v5, v1, :cond_a

    int-to-long v9, v5

    add-int/lit8 v11, v2, -0x1

    int-to-long v14, v11

    mul-long/2addr v9, v14

    add-long/2addr v9, v6

    array-length v6, v0

    int-to-long v6, v6

    cmp-long v6, v9, v6

    if-lez v6, :cond_5

    goto :goto_7

    .line 471
    :cond_5
    move v6, v13

    :goto_3
    if-ge v6, v8, :cond_9

    .line 472
    if-eqz v3, :cond_7

    .line 473
    add-int/lit8 v7, v1, -0x1

    mul-int v9, v6, v1

    div-int/2addr v9, v8

    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 474
    move v9, v13

    :goto_4
    if-ge v9, v4, :cond_6

    .line 475
    add-int/lit8 v10, v4, -0x1

    sub-int/2addr v10, v9

    mul-int/2addr v10, v2

    div-int/2addr v10, v4

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 476
    mul-int v14, v6, v4

    add-int/2addr v14, v9

    mul-int/2addr v10, v5

    add-int/2addr v10, v7

    aget-byte v10, v0, v10

    aput-byte v10, v12, v14

    .line 474
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 478
    :cond_6
    goto :goto_6

    .line 479
    :cond_7
    mul-int v7, v6, v2

    div-int/2addr v7, v8

    mul-int/2addr v7, v5

    .line 480
    move v9, v13

    :goto_5
    if-ge v9, v4, :cond_8

    mul-int v10, v6, v4

    add-int/2addr v10, v9

    mul-int v14, v9, v1

    div-int/2addr v14, v4

    add-int/2addr v14, v7

    aget-byte v14, v0, v14

    aput-byte v14, v12, v10

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    .line 471
    :cond_8
    :goto_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 483
    :cond_9
    return-object v12

    .line 470
    :cond_a
    :goto_7
    return-object v19

    .line 485
    :cond_b
    const-string v3, "JPEG"

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/camera/mcf/McfAuxFrameData;->getFormat()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    return-object v19

    .line 486
    :cond_c
    array-length v3, v0

    invoke-static {v0, v13, v3}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v22

    .line 487
    if-nez v22, :cond_d

    return-object v19

    .line 488
    :cond_d
    nop

    .line 489
    nop

    .line 491
    :try_start_0
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    .line 492
    if-ne v3, v1, :cond_e

    if-eq v6, v2, :cond_f

    :cond_e
    if-ne v3, v2, :cond_10

    if-ne v6, v1, :cond_10

    :cond_f
    const/4 v1, 0x1

    goto :goto_8

    :cond_10
    move v1, v13

    .line 493
    :goto_8
    if-eqz v1, :cond_21

    if-lt v3, v5, :cond_21

    if-ge v6, v5, :cond_11

    move-object/from16 v14, v22

    goto/16 :goto_e

    .line 494
    :cond_11
    invoke-static {v0}, Lcom/motorola/camera/custom/PortraitBokeh;->readExifRotation([B)I

    move-result v0

    .line 495
    if-eqz v0, :cond_12

    goto :goto_b

    :cond_12
    if-le v3, v6, :cond_13

    const/4 v0, 0x1

    goto :goto_9

    :cond_13
    move v0, v13

    :goto_9
    if-le v4, v8, :cond_14

    const/4 v1, 0x1

    goto :goto_a

    :cond_14
    move v1, v13

    :goto_a
    if-eq v0, v1, :cond_15

    const/16 v0, 0x5a

    goto :goto_b

    :cond_15
    move v0, v13

    .line 496
    :goto_b
    if-eqz v0, :cond_18

    .line 497
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    .line 498
    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 499
    const/16 v24, 0x0

    const/16 v28, 0x1

    const/16 v23, 0x0

    move-object/from16 v27, v1

    move/from16 v25, v3

    move/from16 v26, v6

    invoke-static/range {v22 .. v28}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object/from16 v14, v22

    .line 500
    if-nez v0, :cond_17

    .line 511
    nop

    .line 512
    if-eqz v0, :cond_16

    if-eq v0, v14, :cond_16

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 513
    :cond_16
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 500
    return-object v19

    :cond_17
    move-object v15, v0

    goto :goto_c

    .line 496
    :cond_18
    move-object/from16 v14, v22

    move-object v15, v14

    .line 502
    :goto_c
    :try_start_1
    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-double v2, v2

    div-double/2addr v0, v2

    div-double/2addr v0, v9

    sub-double v0, v0, v17

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 503
    cmpl-double v0, v0, v20

    if-lez v0, :cond_1a

    .line 511
    nop

    .line 512
    if-eqz v15, :cond_19

    if-eq v15, v14, :cond_19

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->recycle()V

    .line 513
    :cond_19
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 503
    return-object v19

    .line 504
    :cond_1a
    const/4 v0, 0x1

    :try_start_2
    invoke-static {v15, v4, v8, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 505
    if-nez v1, :cond_1d

    .line 511
    if-eqz v1, :cond_1b

    if-eq v1, v15, :cond_1b

    if-eq v1, v14, :cond_1b

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 512
    :cond_1b
    if-eqz v15, :cond_1c

    if-eq v15, v14, :cond_1c

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->recycle()V

    .line 513
    :cond_1c
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 505
    return-object v19

    .line 506
    :cond_1d
    :try_start_3
    new-array v2, v11, [I

    .line 507
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move/from16 v7, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 508
    nop

    :goto_d
    if-ge v13, v11, :cond_1e

    aget v0, v2, v13

    ushr-int/lit8 v0, v0, 0x10

    int-to-byte v0, v0

    aput-byte v0, v12, v13
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    add-int/lit8 v13, v13, 0x1

    goto :goto_d

    .line 509
    :cond_1e
    nop

    .line 511
    if-eqz v1, :cond_1f

    if-eq v1, v15, :cond_1f

    if-eq v1, v14, :cond_1f

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 512
    :cond_1f
    if-eqz v15, :cond_20

    if-eq v15, v14, :cond_20

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->recycle()V

    .line 513
    :cond_20
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 509
    return-object v12

    .line 511
    :catchall_0
    move-exception v0

    move-object v3, v1

    goto :goto_10

    :catchall_1
    move-exception v0

    goto :goto_f

    .line 493
    :cond_21
    move-object/from16 v14, v22

    .line 511
    :goto_e
    nop

    .line 512
    nop

    .line 513
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 493
    return-object v19

    .line 511
    :catchall_2
    move-exception v0

    move-object/from16 v14, v22

    move-object v15, v14

    :goto_f
    move-object/from16 v3, v19

    :goto_10
    if-eqz v3, :cond_22

    if-eq v3, v15, :cond_22

    if-eq v3, v14, :cond_22

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 512
    :cond_22
    if-eqz v15, :cond_23

    if-eq v15, v14, :cond_23

    invoke-virtual {v15}, Landroid/graphics/Bitmap;->recycle()V

    .line 513
    :cond_23
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 514
    throw v0

    .line 461
    :cond_24
    const/16 v19, 0x0

    :goto_11
    return-object v19
.end method

.method private static readExifRotation([B)I
    .locals 2

    .line 449
    :try_start_0
    new-instance v0, Lcom/motorola/camera/photometadata/PhotoMetadata;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Lcom/motorola/camera/photometadata/PhotoMetadata;-><init>(Ljava/io/InputStream;)V

    .line 450
    const-string p0, "Orientation"

    invoke-virtual {v0, p0}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 451
    const-string v0, "6"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p0, 0x5a

    return p0

    .line 452
    :cond_0
    const-string v0, "3"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p0, 0xb4

    return p0

    .line 453
    :cond_1
    const-string v0, "8"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    const/16 p0, 0x10e

    return p0

    .line 454
    :catchall_0
    move-exception p0

    :cond_2
    nop

    .line 455
    const/4 p0, 0x0

    return p0
.end method

.method static refineDepthWithFastGuidedFilter([I[BIIIF)[B
    .locals 18

    .line 133
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v3, p2

    move/from16 v4, p3

    mul-int v6, v3, v4

    .line 134
    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    const/4 v2, 0x4

    if-lt v3, v2, :cond_4

    if-lt v4, v2, :cond_4

    array-length v5, v0

    if-lt v5, v6, :cond_4

    array-length v5, v1

    if-ge v5, v6, :cond_0

    goto/16 :goto_3

    .line 138
    :cond_0
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v5

    div-int/2addr v5, v2

    move/from16 v2, p4

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v5, 0x1

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 139
    const v2, 0x3727c5ac    # 1.0E-5f

    move/from16 v7, p5

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 141
    new-array v0, v6, [F

    .line 142
    new-array v8, v6, [F

    .line 143
    new-array v9, v6, [F

    .line 144
    new-array v10, v6, [F

    .line 145
    const/4 v11, 0x0

    move v2, v11

    :goto_0
    if-ge v2, v6, :cond_1

    .line 146
    aget v12, p0, v2

    .line 147
    ushr-int/lit8 v13, v12, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-float v13, v13

    const v14, 0x3e59b3d0    # 0.2126f

    mul-float/2addr v13, v14

    ushr-int/lit8 v14, v12, 0x8

    and-int/lit16 v14, v14, 0xff

    int-to-float v14, v14

    const v15, 0x3f371759    # 0.7152f

    mul-float/2addr v14, v15

    add-float/2addr v13, v14

    and-int/lit16 v12, v12, 0xff

    int-to-float v12, v12

    const v14, 0x3d93dd98    # 0.0722f

    mul-float/2addr v12, v14

    add-float/2addr v13, v12

    const v12, 0x3b808081

    mul-float/2addr v13, v12

    .line 150
    aget-byte v14, v1, v2

    and-int/lit16 v14, v14, 0xff

    int-to-float v14, v14

    mul-float/2addr v14, v12

    .line 151
    aput v13, v0, v2

    .line 152
    aput v14, v8, v2

    .line 153
    mul-float/2addr v14, v13

    aput v14, v9, v2

    .line 154
    mul-float/2addr v13, v13

    aput v13, v10, v2

    .line 145
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 157
    :cond_1
    new-array v2, v6, [F

    .line 158
    new-array v1, v6, [F

    .line 159
    new-array v12, v6, [F

    .line 160
    new-array v13, v6, [F

    .line 161
    new-array v14, v6, [F

    .line 162
    invoke-static/range {v0 .. v5}, Lcom/motorola/camera/custom/PortraitBokeh;->boxFilter([F[F[FIII)V

    .line 163
    move-object v15, v0

    move-object/from16 v16, v1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object v0, v8

    move-object v1, v12

    invoke-static/range {v0 .. v5}, Lcom/motorola/camera/custom/PortraitBokeh;->boxFilter([F[F[FIII)V

    .line 164
    move-object v8, v1

    move-object v0, v9

    move-object v1, v13

    invoke-static/range {v0 .. v5}, Lcom/motorola/camera/custom/PortraitBokeh;->boxFilter([F[F[FIII)V

    .line 165
    move-object v12, v1

    move-object v0, v10

    move-object v1, v14

    invoke-static/range {v0 .. v5}, Lcom/motorola/camera/custom/PortraitBokeh;->boxFilter([F[F[FIII)V

    .line 167
    move-object v13, v1

    .line 168
    nop

    .line 169
    move v0, v11

    :goto_1
    const/4 v14, 0x0

    if-ge v0, v6, :cond_2

    .line 170
    aget v1, v12, v0

    aget v3, v16, v0

    aget v4, v8, v0

    mul-float/2addr v3, v4

    sub-float/2addr v1, v3

    .line 171
    aget v3, v13, v0

    aget v4, v16, v0

    aget v17, v16, v0

    mul-float v4, v4, v17

    sub-float/2addr v3, v4

    invoke-static {v14, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 172
    add-float/2addr v3, v7

    div-float/2addr v1, v3

    .line 173
    aput v1, v9, v0

    .line 174
    aget v3, v8, v0

    aget v4, v16, v0

    mul-float/2addr v1, v4

    sub-float/2addr v3, v1

    aput v3, v10, v0

    .line 169
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 177
    :cond_2
    nop

    .line 178
    nop

    .line 179
    move/from16 v3, p2

    move/from16 v4, p3

    move-object v0, v9

    move-object v1, v12

    invoke-static/range {v0 .. v5}, Lcom/motorola/camera/custom/PortraitBokeh;->boxFilter([F[F[FIII)V

    .line 180
    move-object v0, v10

    move-object v1, v13

    invoke-static/range {v0 .. v5}, Lcom/motorola/camera/custom/PortraitBokeh;->boxFilter([F[F[FIII)V

    .line 182
    new-array v0, v6, [B

    .line 183
    nop

    :goto_2
    if-ge v11, v6, :cond_3

    .line 184
    aget v2, v12, v11

    aget v3, v15, v11

    mul-float/2addr v2, v3

    aget v3, v1, v11

    add-float/2addr v2, v3

    .line 185
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v14, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 186
    int-to-byte v2, v2

    aput-byte v2, v0, v11

    .line 183
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 188
    :cond_3
    return-object v0

    .line 136
    :cond_4
    :goto_3
    return-object v1
.end method

.method static render(Landroid/graphics/Bitmap;Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;I)Z
    .locals 14

    .line 37
    const/4 v0, 0x0

    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    iget-object v1, p1, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mMcfAuxData:Lcom/motorola/camera/mcf/McfAuxiliaryData;

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 38
    :cond_0
    iget-object v1, p1, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mMcfAuxData:Lcom/motorola/camera/mcf/McfAuxiliaryData;

    sget-object v2, Lcom/motorola/camera/mcf/McfAuxiliaryData;->DEPTHMAP:Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;

    invoke-virtual {v1, v2}, Lcom/motorola/camera/mcf/McfAuxiliaryData;->get(Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;)Ljava/lang/Object;

    move-result-object v1

    .line 39
    iget-object p1, p1, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mMcfAuxData:Lcom/motorola/camera/mcf/McfAuxiliaryData;

    sget-object v2, Lcom/motorola/camera/mcf/McfAuxiliaryData;->IMAGING_MODEL:Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;

    invoke-virtual {p1, v2}, Lcom/motorola/camera/mcf/McfAuxiliaryData;->get(Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;)Ljava/lang/Object;

    move-result-object p1

    .line 40
    instance-of v2, v1, Lcom/motorola/camera/mcf/McfAuxFrameData;

    if-eqz v2, :cond_6

    instance-of v2, p1, Lcom/motorola/camera/mcf/McfImagingModelAuxData;

    if-nez v2, :cond_1

    goto/16 :goto_1

    .line 41
    :cond_1
    check-cast v1, Lcom/motorola/camera/mcf/McfAuxFrameData;

    .line 42
    check-cast p1, Lcom/motorola/camera/mcf/McfImagingModelAuxData;

    .line 43
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 44
    invoke-virtual {p1}, Lcom/motorola/camera/mcf/McfImagingModelAuxData;->getWidth()I

    move-result v4

    if-lez v4, :cond_5

    invoke-virtual {p1}, Lcom/motorola/camera/mcf/McfImagingModelAuxData;->getHeight()I

    move-result p1

    if-lez p1, :cond_5

    const/4 p1, 0x2

    if-lt v2, p1, :cond_5

    if-ge v3, p1, :cond_2

    goto :goto_0

    .line 45
    :cond_2
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-double v4, v4

    const-wide/high16 v6, 0x408e000000000000L    # 960.0

    div-double/2addr v6, v4

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    .line 46
    int-to-double v6, v2

    mul-double/2addr v6, v4

    double-to-int v2, v6

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-double v2, v3

    mul-double/2addr v2, v4

    double-to-int v2, v2

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 47
    invoke-static {v1, v8, v9}, Lcom/motorola/camera/custom/PortraitBokeh;->readDepth(Lcom/motorola/camera/mcf/McfAuxFrameData;II)[B

    move-result-object v7

    .line 48
    if-nez v7, :cond_3

    return v0

    .line 49
    :cond_3
    invoke-static {p0, v8, v9}, Lcom/motorola/camera/custom/PortraitBokeh;->extractScaledPixels(Landroid/graphics/Bitmap;II)[I

    move-result-object v6

    .line 50
    if-nez v6, :cond_4

    return v0

    .line 51
    :cond_4
    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x60

    const/16 v0, 0x8

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x3

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 52
    const v11, 0x3b83126f    # 0.004f

    invoke-static/range {v6 .. v11}, Lcom/motorola/camera/custom/PortraitBokeh;->refineDepthWithFastGuidedFilter([I[BIIIF)[B

    move-result-object p1

    .line 53
    invoke-static {p1, v8, v9}, Lcom/motorola/camera/custom/PortraitBokeh;->focus([BII)I

    move-result v11

    const/high16 v13, 0x3f800000    # 1.0f

    move/from16 v12, p2

    move-object v7, v6

    move v10, v9

    move-object v6, p0

    move v9, v8

    move-object v8, p1

    invoke-static/range {v6 .. v13}, Lcom/motorola/camera/custom/PortraitBokeh;->renderWithDepth(Landroid/graphics/Bitmap;[I[BIIIIF)Z

    move-result p0

    return p0

    .line 44
    :cond_5
    :goto_0
    return v0

    .line 40
    :cond_6
    :goto_1
    return v0

    .line 37
    :cond_7
    :goto_2
    return v0
.end method

.method static renderSingleCam(Landroid/content/Context;Landroid/graphics/Bitmap;Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;Landroid/hardware/camera2/TotalCaptureResult;Landroid/hardware/camera2/CameraCharacteristics;ZI)Ljava/lang/String;
    .locals 17

    .line 71
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p5

    const/4 v8, 0x0

    if-eqz v1, :cond_d

    if-gtz p6, :cond_0

    goto/16 :goto_6

    .line 72
    :cond_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    .line 73
    const/4 v7, 0x2

    if-lt v5, v7, :cond_c

    if-ge v6, v7, :cond_1

    goto/16 :goto_5

    .line 74
    :cond_1
    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v9

    int-to-double v9, v9

    const-wide/high16 v11, 0x408e000000000000L    # 960.0

    div-double/2addr v11, v9

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    .line 75
    int-to-double v11, v5

    mul-double/2addr v11, v9

    double-to-int v5, v11

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v13

    int-to-double v5, v6

    mul-double/2addr v5, v9

    double-to-int v5, v5

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v14

    .line 76
    invoke-static {v1, v13, v14}, Lcom/motorola/camera/custom/PortraitBokeh;->extractScaledPixels(Landroid/graphics/Bitmap;II)[I

    move-result-object v11

    .line 77
    if-nez v11, :cond_2

    return-object v8

    .line 79
    :cond_2
    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v5

    div-int/lit8 v5, v5, 0x40

    const/16 v6, 0xc

    invoke-static {v6, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v6, 0x4

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 80
    nop

    .line 81
    nop

    .line 82
    const-string v6, "hw"

    if-eqz v2, :cond_4

    iget-object v7, v2, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mMcfAuxData:Lcom/motorola/camera/mcf/McfAuxiliaryData;

    if-eqz v7, :cond_4

    .line 83
    iget-object v2, v2, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mMcfAuxData:Lcom/motorola/camera/mcf/McfAuxiliaryData;

    sget-object v7, Lcom/motorola/camera/mcf/McfAuxiliaryData;->DEPTHMAP:Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;

    invoke-virtual {v2, v7}, Lcom/motorola/camera/mcf/McfAuxiliaryData;->get(Lcom/motorola/camera/mcf/McfAuxiliaryData$Key;)Ljava/lang/Object;

    move-result-object v2

    .line 84
    instance-of v7, v2, Lcom/motorola/camera/mcf/McfAuxFrameData;

    if-eqz v7, :cond_4

    .line 85
    check-cast v2, Lcom/motorola/camera/mcf/McfAuxFrameData;

    invoke-static {v2, v13, v14}, Lcom/motorola/camera/custom/PortraitBokeh;->readDepth(Lcom/motorola/camera/mcf/McfAuxFrameData;II)[B

    move-result-object v12

    .line 86
    if-eqz v12, :cond_3

    .line 87
    div-int/lit8 v2, v5, 0x2

    const/4 v7, 0x3

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v15

    const v16, 0x3b83126f    # 0.004f

    invoke-static/range {v11 .. v16}, Lcom/motorola/camera/custom/PortraitBokeh;->refineDepthWithFastGuidedFilter([I[BIIIF)[B

    move-result-object v12

    .line 88
    move-object v2, v6

    goto :goto_0

    .line 86
    :cond_3
    move-object v2, v8

    goto :goto_0

    .line 92
    :cond_4
    move-object v2, v8

    move-object v12, v2

    :goto_0
    if-nez v12, :cond_7

    if-eqz v0, :cond_7

    .line 93
    invoke-static {v0, v11, v13, v14}, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->segmentSubjectMatte(Landroid/content/Context;[III)[B

    move-result-object v0

    .line 94
    if-eqz v0, :cond_6

    .line 95
    const v16, 0x3b449ba6    # 0.003f

    move-object v12, v0

    move v15, v5

    invoke-static/range {v11 .. v16}, Lcom/motorola/camera/custom/PortraitBokeh;->refineDepthWithFastGuidedFilter([I[BIIIF)[B

    move-result-object v0

    .line 96
    invoke-static {v0}, Lcom/motorola/camera/custom/PortraitBokeh;->matteToDepth([B)[B

    move-result-object v12

    .line 97
    invoke-static {}, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->usedGpuDelegate()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "tfliteGpu"

    goto :goto_1

    :cond_5
    const-string v0, "tflite"

    :goto_1
    move-object v2, v0

    goto :goto_2

    .line 94
    :cond_6
    move v15, v5

    goto :goto_2

    .line 92
    :cond_7
    move v15, v5

    .line 100
    :goto_2
    if-nez v12, :cond_8

    .line 101
    move-object/from16 v0, p4

    invoke-static {v3, v0, v13, v14, v4}, Lcom/motorola/camera/custom/PortraitBokeh;->buildFaceDepthMap(Landroid/hardware/camera2/TotalCaptureResult;Landroid/hardware/camera2/CameraCharacteristics;IIZ)[B

    move-result-object v0

    .line 102
    if-eqz v0, :cond_8

    .line 103
    const v16, 0x3b656042    # 0.0035f

    move-object v12, v0

    invoke-static/range {v11 .. v16}, Lcom/motorola/camera/custom/PortraitBokeh;->refineDepthWithFastGuidedFilter([I[BIIIF)[B

    move-result-object v12

    .line 104
    const-string v2, "face+gf"

    .line 107
    :cond_8
    if-nez v12, :cond_9

    .line 108
    invoke-static {v13, v14}, Lcom/motorola/camera/custom/PortraitBokeh;->buildRadialDepthMap(II)[B

    move-result-object v12

    .line 109
    const v16, 0x3b83126f    # 0.004f

    invoke-static/range {v11 .. v16}, Lcom/motorola/camera/custom/PortraitBokeh;->refineDepthWithFastGuidedFilter([I[BIIIF)[B

    move-result-object v12

    .line 110
    const-string v2, "radial+gf"

    move-object v9, v2

    move-object v2, v12

    goto :goto_3

    .line 107
    :cond_9
    move-object v9, v2

    move-object v2, v12

    .line 112
    :goto_3
    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {v2, v13, v14}, Lcom/motorola/camera/custom/PortraitBokeh;->focus([BII)I

    move-result v0

    goto :goto_4

    :cond_a
    const/16 v0, 0xd2

    :goto_4
    move v5, v0

    .line 113
    invoke-static {v3, v4}, Lcom/motorola/camera/custom/PortraitBokeh;->computeRadiusScale(Landroid/hardware/camera2/TotalCaptureResult;Z)F

    move-result v7

    .line 114
    move/from16 v6, p6

    move-object v0, v1

    move-object v1, v11

    move v3, v13

    move v4, v14

    invoke-static/range {v0 .. v7}, Lcom/motorola/camera/custom/PortraitBokeh;->renderWithDepth(Landroid/graphics/Bitmap;[I[BIIIIF)Z

    move-result v0

    if-eqz v0, :cond_b

    move-object v8, v9

    :cond_b
    return-object v8

    .line 73
    :cond_c
    :goto_5
    return-object v8

    .line 71
    :cond_d
    :goto_6
    return-object v8
.end method

.method static renderSingleCam(Landroid/graphics/Bitmap;Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;Landroid/hardware/camera2/TotalCaptureResult;Landroid/hardware/camera2/CameraCharacteristics;ZI)Ljava/lang/String;
    .locals 7

    .line 59
    const/4 v0, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-static/range {v0 .. v6}, Lcom/motorola/camera/custom/PortraitBokeh;->renderSingleCam(Landroid/content/Context;Landroid/graphics/Bitmap;Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;Landroid/hardware/camera2/TotalCaptureResult;Landroid/hardware/camera2/CameraCharacteristics;ZI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static renderWithDepth(Landroid/graphics/Bitmap;[I[BIIIIF)Z
    .locals 19

    .line 284
    move/from16 v0, p3

    move/from16 v1, p4

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    .line 285
    invoke-static/range {p1 .. p7}, Lcom/motorola/camera/custom/OffscreenBokeh;->render([I[BIIIIF)[I

    move-result-object v2

    .line 286
    if-nez v2, :cond_0

    invoke-static/range {p1 .. p7}, Lcom/motorola/camera/custom/BokehKernel;->gather([I[BIIIIF)[I

    move-result-object v2

    .line 287
    :cond_0
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v0, v1, v3}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v11

    .line 288
    nop

    .line 290
    const/4 v12, 0x1

    :try_start_0
    invoke-static {v11, v5, v10, v12}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 291
    :try_start_1
    new-array v3, v5, [I

    new-array v14, v5, [I

    .line 292
    new-array v15, v5, [I

    .line 293
    const/16 v16, 0x0

    move/from16 v2, v16

    :goto_0
    if-ge v2, v5, :cond_1

    mul-int v4, v2, v0

    div-int/2addr v4, v5

    aput v4, v15, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 294
    :cond_1
    const/16 v2, 0x100

    new-array v4, v2, [F

    .line 295
    move/from16 v6, v16

    :goto_1
    if-ge v6, v2, :cond_2

    .line 296
    move/from16 v7, p5

    invoke-static {v6, v7}, Lcom/motorola/camera/custom/BokehKernel;->subjectMask(II)F

    move-result v8

    .line 297
    const/high16 v9, 0x3f800000    # 1.0f

    sub-float/2addr v9, v8

    aput v9, v4, v6

    .line 295
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 299
    :cond_2
    move/from16 v7, v16

    :goto_2
    if-ge v7, v10, :cond_6

    .line 300
    const/4 v6, 0x0

    const/4 v9, 0x1

    move-object v2, v4

    const/4 v4, 0x0

    move v8, v5

    move-object/from16 v17, v2

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object/from16 v18, v3

    .line 301
    const/4 v6, 0x0

    const/4 v9, 0x1

    const/4 v4, 0x0

    move v8, v5

    move-object v2, v13

    move-object v3, v14

    :try_start_2
    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 302
    mul-int v2, v7, v1

    :try_start_3
    div-int/2addr v2, v10

    mul-int/2addr v2, v0

    .line 303
    move/from16 v3, v16

    :goto_3
    if-ge v3, v5, :cond_5

    .line 304
    aget v4, v15, v3

    add-int/2addr v4, v2

    aget-byte v4, p2, v4

    and-int/lit16 v4, v4, 0xff

    aget v4, v17, v4

    .line 305
    const v6, 0x3f7eb852    # 0.995f

    cmpl-float v6, v4, v6

    if-ltz v6, :cond_3

    .line 306
    aget v4, v14, v3

    aput v4, v18, v3

    goto :goto_4

    .line 307
    :cond_3
    const v6, 0x3ba3d70a    # 0.005f

    cmpl-float v6, v4, v6

    if-lez v6, :cond_4

    .line 308
    aget v6, v18, v3

    aget v8, v14, v3

    invoke-static {v6, v8, v4}, Lcom/motorola/camera/custom/PortraitBokeh;->mixLinear(IIF)I

    move-result v4

    aput v4, v18, v3

    .line 303
    :cond_4
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 311
    :cond_5
    const/4 v6, 0x0

    const/4 v9, 0x1

    const/4 v4, 0x0

    move v8, v5

    move-object/from16 v2, p0

    move-object/from16 v3, v18

    invoke-virtual/range {v2 .. v9}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 299
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v4, v17

    goto :goto_2

    .line 314
    :catchall_0
    move-exception v0

    move-object v13, v2

    goto :goto_5

    :cond_6
    if-eq v13, v11, :cond_7

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 315
    :cond_7
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 316
    nop

    .line 317
    return v12

    .line 314
    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object v13, v11

    :goto_5
    if-eq v13, v11, :cond_8

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 315
    :cond_8
    invoke-virtual {v11}, Landroid/graphics/Bitmap;->recycle()V

    .line 316
    throw v0
.end method

.method private static smoothFocusByte(D)B
    .locals 4

    .line 428
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, p0, v0

    if-gtz v2, :cond_0

    const/16 p0, -0x2e

    return p0

    .line 429
    :cond_0
    sub-double/2addr p0, v0

    const-wide v2, 0x3ff599999999999aL    # 1.35

    div-double/2addr p0, v2

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    .line 430
    mul-double v0, p0, p0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    mul-double/2addr p0, v2

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    sub-double/2addr v2, p0

    mul-double/2addr v0, v2

    .line 431
    const-wide p0, 0x4065400000000000L    # 170.0

    mul-double/2addr v0, p0

    const-wide p0, 0x406a400000000000L    # 210.0

    sub-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int p0, p0

    int-to-byte p0, p0

    return p0
.end method
