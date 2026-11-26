.class final Lcom/motorola/camera/custom/BokehKernel;
.super Ljava/lang/Object;
.source "BokehKernel.java"


# static fields
.field private static final LINEAR:[F

.field private static final SRGB:[I

.field static final TAPS:I = 0x20


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 12
    const/16 v0, 0x100

    new-array v0, v0, [F

    sput-object v0, Lcom/motorola/camera/custom/BokehKernel;->LINEAR:[F

    .line 13
    const/16 v0, 0x1001

    new-array v0, v0, [I

    sput-object v0, Lcom/motorola/camera/custom/BokehKernel;->SRGB:[I

    .line 16
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/motorola/camera/custom/BokehKernel;->LINEAR:[F

    array-length v2, v2

    const-wide v3, 0x4029d70a3d70a3d7L    # 12.92

    const-wide v5, 0x3ff0e147ae147ae1L    # 1.055

    const-wide v7, 0x3fac28f5c28f5c29L    # 0.055

    const-wide v9, 0x406fe00000000000L    # 255.0

    if-ge v1, v2, :cond_1

    .line 17
    int-to-double v11, v1

    div-double/2addr v11, v9

    .line 18
    sget-object v2, Lcom/motorola/camera/custom/BokehKernel;->LINEAR:[F

    const-wide v9, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double v9, v11, v9

    if-gtz v9, :cond_0

    div-double/2addr v11, v3

    goto :goto_1

    :cond_0
    add-double/2addr v11, v7

    div-double/2addr v11, v5

    const-wide v3, 0x4003333333333333L    # 2.4

    invoke-static {v11, v12, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v11

    :goto_1
    double-to-float v3, v11

    aput v3, v2, v1

    .line 16
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 20
    :cond_1
    nop

    :goto_2
    sget-object v1, Lcom/motorola/camera/custom/BokehKernel;->SRGB:[I

    array-length v1, v1

    if-ge v0, v1, :cond_3

    .line 21
    int-to-double v1, v0

    const-wide/high16 v11, 0x40b0000000000000L    # 4096.0

    div-double/2addr v1, v11

    .line 22
    sget-object v11, Lcom/motorola/camera/custom/BokehKernel;->SRGB:[I

    const-wide v12, 0x3f69a5c37387b719L    # 0.0031308

    cmpg-double v12, v1, v12

    if-gtz v12, :cond_2

    mul-double/2addr v1, v3

    goto :goto_3

    :cond_2
    const-wide v12, 0x3fdaaaaaaaaaaaabL    # 0.4166666666666667

    invoke-static {v1, v2, v12, v13}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    mul-double/2addr v1, v5

    sub-double/2addr v1, v7

    :goto_3
    mul-double/2addr v1, v9

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    aput v1, v11, v0

    .line 20
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 24
    :cond_3
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static aperture(I)[F
    .locals 18

    .line 37
    move/from16 v0, p0

    const/16 v1, 0x60

    new-array v1, v1, [F

    .line 38
    const/4 v2, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x3

    if-ne v0, v2, :cond_0

    move v2, v5

    goto :goto_0

    :cond_0
    if-ne v0, v4, :cond_1

    const/4 v2, 0x7

    goto :goto_0

    :cond_1
    move v2, v3

    .line 39
    :goto_0
    nop

    :goto_1
    const/16 v6, 0x20

    if-ge v3, v6, :cond_6

    .line 40
    int-to-double v6, v3

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v8, v6

    const-wide/high16 v10, 0x4014000000000000L    # 5.0

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    const-wide/high16 v12, 0x4008000000000000L    # 3.0

    sub-double/2addr v12, v10

    mul-double/2addr v8, v12

    .line 41
    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    add-double/2addr v6, v10

    const-wide/high16 v12, 0x4040000000000000L    # 32.0

    div-double/2addr v6, v12

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    .line 42
    if-lez v2, :cond_2

    .line 43
    const-wide v12, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v14, v2

    div-double/2addr v12, v14

    .line 44
    const-wide/high16 v14, 0x4000000000000000L    # 2.0

    div-double v14, v12, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    rem-double v12, v8, v12

    sub-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    div-double v16, v16, v12

    mul-double v6, v6, v16

    .line 46
    :cond_2
    mul-int/lit8 v12, v3, 0x3

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    mul-double/2addr v13, v6

    const/4 v15, 0x4

    if-ne v0, v15, :cond_3

    goto :goto_2

    :cond_3
    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    :goto_2
    mul-double/2addr v13, v10

    double-to-float v10, v13

    aput v10, v1, v12

    .line 47
    add-int/lit8 v10, v12, 0x1

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v8, v6

    double-to-float v8, v8

    aput v8, v1, v10

    .line 48
    add-int/2addr v12, v4

    const/4 v8, 0x1

    if-ne v0, v8, :cond_4

    const-wide v8, 0x3fe6666666666666L    # 0.7

    mul-double v10, v6, v8

    mul-double/2addr v10, v6

    add-double/2addr v10, v8

    double-to-float v6, v10

    goto :goto_3

    .line 49
    :cond_4
    if-ne v0, v5, :cond_5

    const-wide/high16 v8, -0x3ff8000000000000L    # -3.0

    mul-double/2addr v8, v6

    mul-double/2addr v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    double-to-float v6, v6

    goto :goto_3

    :cond_5
    const/high16 v6, 0x3f800000    # 1.0f

    :goto_3
    aput v6, v1, v12

    .line 39
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 51
    :cond_6
    return-object v1
.end method

.method private static clamp(II)I
    .locals 1

    .line 205
    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method static coc(II)F
    .locals 2

    .line 55
    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    int-to-float p0, p0

    const/high16 p1, 0x40400000    # 3.0f

    sub-float/2addr p0, p1

    const/high16 v0, 0x42880000    # 68.0f

    div-float/2addr p0, v0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 56
    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    sub-float/2addr p1, p0

    mul-float/2addr v0, p1

    return v0
.end method

.method private static depthWeight(IIIF)F
    .locals 1

    .line 66
    invoke-static {p1, p2}, Lcom/motorola/camera/custom/BokehKernel;->coc(II)F

    move-result p2

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr p3, v0

    cmpg-float p2, p2, p3

    const/4 p3, 0x0

    if-gez p2, :cond_0

    .line 67
    return p3

    .line 69
    :cond_0
    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    int-to-float p0, p0

    .line 70
    const/high16 p1, 0x41900000    # 18.0f

    cmpg-float p2, p0, p1

    const/high16 v0, 0x3f800000    # 1.0f

    if-gtz p2, :cond_1

    return v0

    .line 71
    :cond_1
    const/high16 p2, 0x42380000    # 46.0f

    cmpl-float p2, p0, p2

    if-ltz p2, :cond_2

    return p3

    .line 72
    :cond_2
    sub-float/2addr p0, p1

    const/high16 p1, 0x41e00000    # 28.0f

    div-float/2addr p0, p1

    .line 73
    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    sub-float/2addr v0, p1

    return v0
.end method

.method static encodeLinear(F)I
    .locals 2

    .line 33
    sget-object v0, Lcom/motorola/camera/custom/BokehKernel;->SRGB:[I

    const/high16 v1, 0x45800000    # 4096.0f

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/16 v1, 0x1000

    invoke-static {p0, v1}, Lcom/motorola/camera/custom/BokehKernel;->clamp(II)I

    move-result p0

    aget p0, v0, p0

    return p0
.end method

.method static gather([I[BIIII)[I
    .locals 7

    .line 77
    const/high16 v6, 0x3f800000    # 1.0f

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-static/range {v0 .. v6}, Lcom/motorola/camera/custom/BokehKernel;->gather([I[BIIIIF)[I

    move-result-object p0

    return-object p0
.end method

.method static gather([I[BIIIIF)[I
    .locals 39

    .line 81
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    invoke-static {v4}, Lcom/motorola/camera/custom/BokehKernel;->aperture(I)[F

    move-result-object v5

    .line 82
    mul-int v6, v1, v2

    .line 83
    array-length v7, v0

    new-array v7, v7, [I

    .line 84
    invoke-static/range {p6 .. p6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v8

    if-eqz v8, :cond_0

    move/from16 v8, p6

    goto :goto_0

    :cond_0
    const/high16 v8, 0x3f800000    # 1.0f

    :goto_0
    const v10, 0x3fb9999a    # 1.45f

    invoke-static {v10, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const v10, 0x3f333333    # 0.7f

    invoke-static {v10, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 85
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v10

    int-to-float v10, v10

    const v11, 0x3cdd2f1b    # 0.027f

    mul-float/2addr v10, v11

    mul-float/2addr v10, v8

    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v8, v10}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 89
    new-array v10, v6, [F

    .line 90
    new-array v11, v6, [F

    .line 91
    new-array v12, v6, [F

    .line 92
    new-array v13, v6, [F

    .line 93
    const/4 v15, 0x0

    :goto_1
    if-ge v15, v6, :cond_2

    .line 94
    const/16 v16, 0x0

    aget v14, v0, v15

    .line 95
    const/high16 v17, 0x3f800000    # 1.0f

    aget-byte v9, p1, v15

    and-int/lit16 v9, v9, 0xff

    invoke-static {v9, v3}, Lcom/motorola/camera/custom/BokehKernel;->subjectMask(II)F

    move-result v9

    .line 96
    sub-float v9, v17, v9

    .line 97
    aput v9, v13, v15

    .line 98
    cmpl-float v16, v9, v16

    if-lez v16, :cond_1

    .line 99
    sget-object v16, Lcom/motorola/camera/custom/BokehKernel;->LINEAR:[F

    ushr-int/lit8 v0, v14, 0x10

    and-int/lit16 v0, v0, 0xff

    aget v0, v16, v0

    mul-float/2addr v0, v9

    aput v0, v10, v15

    .line 100
    sget-object v0, Lcom/motorola/camera/custom/BokehKernel;->LINEAR:[F

    move-object/from16 v16, v0

    ushr-int/lit8 v0, v14, 0x8

    and-int/lit16 v0, v0, 0xff

    aget v0, v16, v0

    mul-float/2addr v0, v9

    aput v0, v11, v15

    .line 101
    sget-object v0, Lcom/motorola/camera/custom/BokehKernel;->LINEAR:[F

    and-int/lit16 v14, v14, 0xff

    aget v0, v0, v14

    mul-float/2addr v0, v9

    aput v0, v12, v15

    .line 93
    :cond_1
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    goto :goto_1

    .line 106
    :cond_2
    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    :goto_2
    if-ge v0, v2, :cond_17

    .line 107
    const/4 v6, 0x0

    :goto_3
    if-ge v6, v1, :cond_16

    .line 108
    mul-int v9, v0, v1

    add-int v14, v9, v6

    .line 109
    aget-byte v15, p1, v14

    and-int/lit16 v15, v15, 0xff

    .line 110
    move-object/from16 v18, v7

    invoke-static {v15, v3}, Lcom/motorola/camera/custom/BokehKernel;->coc(II)F

    move-result v7

    .line 111
    aget v19, v13, v14

    sub-float v19, v17, v19

    .line 112
    const v20, 0x3ca3d70a    # 0.02f

    cmpg-float v20, v7, v20

    if-ltz v20, :cond_15

    const v20, 0x3f7eb852    # 0.995f

    cmpl-float v20, v19, v20

    if-ltz v20, :cond_3

    move/from16 v25, v0

    move/from16 v23, v6

    move/from16 v20, v8

    move/from16 v6, v16

    goto/16 :goto_13

    .line 116
    :cond_3
    move/from16 v20, v8

    int-to-float v8, v6

    const/high16 v21, 0x3f000000    # 0.5f

    add-float v22, v8, v21

    move/from16 v23, v6

    int-to-float v6, v1

    div-float v22, v22, v6

    sub-float v22, v22, v21

    .line 117
    int-to-float v6, v0

    add-float v24, v6, v21

    move/from16 v25, v0

    int-to-float v0, v2

    div-float v24, v24, v0

    sub-float v24, v24, v21

    .line 118
    mul-float v0, v22, v22

    mul-float v21, v24, v24

    add-float v0, v0, v21

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 119
    cmpl-float v1, v0, v16

    if-lez v1, :cond_4

    div-float v22, v22, v0

    goto :goto_4

    :cond_4
    move/from16 v22, v16

    .line 120
    :goto_4
    if-lez v1, :cond_5

    div-float v24, v24, v0

    goto :goto_5

    :cond_5
    move/from16 v24, v16

    .line 121
    :goto_5
    const v21, 0x3fd9999a    # 1.7f

    const/4 v1, 0x1

    if-ne v4, v1, :cond_6

    mul-float v26, v0, v21

    mul-float v1, v26, v7

    move/from16 v26, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    goto :goto_6

    :cond_6
    move/from16 v26, v0

    move/from16 v0, v17

    .line 122
    :goto_6
    const/4 v1, 0x1

    if-ne v4, v1, :cond_7

    mul-float v1, v26, v21

    mul-float/2addr v1, v7

    move/from16 v21, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    goto :goto_7

    :cond_7
    move/from16 v21, v0

    move/from16 v0, v16

    .line 123
    :goto_7
    nop

    .line 124
    move/from16 v28, v16

    move/from16 v29, v28

    move/from16 v30, v29

    move/from16 v31, v30

    const/4 v1, 0x0

    :goto_8
    move/from16 v32, v0

    array-length v0, v5

    const v33, 0x38d1b717    # 1.0E-4f

    if-ge v1, v0, :cond_c

    .line 125
    aget v0, v5, v1

    mul-float v0, v0, v21

    add-int/lit8 v34, v1, 0x1

    aget v35, v5, v34

    mul-float v35, v35, v32

    sub-float v0, v0, v35

    .line 126
    aget v35, v5, v1

    mul-float v35, v35, v32

    aget v34, v5, v34

    mul-float v34, v34, v21

    add-float v35, v35, v34

    .line 127
    const/4 v2, 0x1

    if-ne v4, v2, :cond_8

    .line 128
    mul-float v2, v22, v0

    mul-float v34, v24, v35

    add-float v2, v2, v34

    mul-float v2, v2, v26

    const v34, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v34

    .line 129
    mul-float v34, v2, v22

    sub-float v0, v0, v34

    .line 130
    mul-float v2, v2, v24

    sub-float v35, v35, v2

    goto :goto_9

    .line 131
    :cond_8
    const/4 v2, 0x4

    if-eq v4, v2, :cond_9

    .line 132
    mul-float v2, v22, v0

    mul-float v34, v24, v35

    add-float v2, v2, v34

    mul-float v2, v2, v26

    mul-float v2, v2, v26

    const v34, 0x3e6147ae    # 0.22f

    mul-float v2, v2, v34

    .line 133
    mul-float v34, v2, v22

    sub-float v0, v0, v34

    .line 134
    mul-float v2, v2, v24

    sub-float v35, v35, v2

    goto :goto_a

    .line 131
    :cond_9
    :goto_9
    nop

    .line 136
    :goto_a
    mul-float v0, v0, v20

    mul-float/2addr v0, v7

    add-float/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/lit8 v2, p2, -0x1

    invoke-static {v0, v2}, Lcom/motorola/camera/custom/BokehKernel;->clamp(II)I

    move-result v0

    .line 137
    mul-float v35, v35, v20

    mul-float v35, v35, v7

    add-float v35, v6, v35

    invoke-static/range {v35 .. v35}, Ljava/lang/Math;->round(F)I

    move-result v2

    move/from16 v34, v0

    add-int/lit8 v0, p3, -0x1

    invoke-static {v2, v0}, Lcom/motorola/camera/custom/BokehKernel;->clamp(II)I

    move-result v0

    .line 138
    mul-int v0, v0, p2

    add-int v0, v0, v34

    .line 139
    aget v2, v13, v0

    .line 140
    cmpg-float v33, v2, v33

    if-gtz v33, :cond_a

    goto :goto_b

    .line 141
    :cond_a
    move/from16 v34, v0

    aget-byte v0, p1, v34

    and-int/lit16 v0, v0, 0xff

    .line 142
    invoke-static {v15, v0, v3, v7}, Lcom/motorola/camera/custom/BokehKernel;->depthWeight(IIIF)F

    move-result v0

    .line 143
    cmpg-float v33, v0, v16

    if-gtz v33, :cond_b

    .line 124
    :goto_b
    move/from16 v36, v1

    goto :goto_c

    .line 144
    :cond_b
    aget v33, v10, v34

    .line 145
    aget v35, v11, v34

    .line 146
    aget v34, v12, v34

    .line 147
    div-float v36, v17, v2

    .line 148
    const v37, 0x3e59b3d0    # 0.2126f

    mul-float v37, v37, v33

    const v38, 0x3f371759    # 0.7152f

    mul-float v38, v38, v35

    add-float v37, v37, v38

    const v38, 0x3d93dd98    # 0.0722f

    mul-float v38, v38, v34

    add-float v37, v37, v38

    move/from16 v38, v0

    mul-float v0, v37, v36

    .line 149
    move/from16 v36, v1

    const v1, 0x3f3851ec    # 0.72f

    move/from16 v37, v2

    move/from16 v2, v17

    invoke-static {v1, v2, v0}, Lcom/motorola/camera/custom/BokehKernel;->smoothstep(FFF)F

    move-result v0

    const v1, 0x3faccccd    # 1.35f

    mul-float/2addr v0, v1

    mul-float/2addr v0, v7

    add-float/2addr v0, v2

    .line 150
    add-int/lit8 v1, v36, 0x2

    aget v1, v5, v1

    mul-float v1, v1, v38

    .line 151
    mul-float v33, v33, v0

    mul-float v33, v33, v1

    add-float v29, v29, v33

    .line 152
    mul-float v35, v35, v0

    mul-float v35, v35, v1

    add-float v30, v30, v35

    .line 153
    mul-float v34, v34, v0

    mul-float v34, v34, v1

    add-float v31, v31, v34

    .line 154
    mul-float v2, v37, v1

    add-float v28, v28, v2

    .line 124
    :goto_c
    add-int/lit8 v1, v36, 0x3

    move/from16 v2, p3

    move/from16 v0, v32

    const/high16 v17, 0x3f800000    # 1.0f

    goto/16 :goto_8

    .line 156
    :cond_c
    aget v0, p0, v14

    .line 157
    sget-object v1, Lcom/motorola/camera/custom/BokehKernel;->LINEAR:[F

    ushr-int/lit8 v2, v0, 0x10

    and-int/lit16 v2, v2, 0xff

    aget v1, v1, v2

    .line 158
    sget-object v2, Lcom/motorola/camera/custom/BokehKernel;->LINEAR:[F

    ushr-int/lit8 v6, v0, 0x8

    and-int/lit16 v6, v6, 0xff

    aget v2, v2, v6

    .line 159
    sget-object v6, Lcom/motorola/camera/custom/BokehKernel;->LINEAR:[F

    and-int/lit16 v0, v0, 0xff

    aget v0, v6, v0

    .line 160
    cmpl-float v6, v28, v33

    if-lez v6, :cond_d

    div-float v29, v29, v28

    goto :goto_d

    :cond_d
    move/from16 v29, v1

    .line 161
    :goto_d
    if-lez v6, :cond_e

    div-float v30, v30, v28

    goto :goto_e

    :cond_e
    move/from16 v30, v2

    .line 162
    :goto_e
    if-lez v6, :cond_f

    div-float v31, v31, v28

    goto :goto_f

    :cond_f
    move/from16 v31, v0

    .line 163
    :goto_f
    const/4 v6, 0x4

    if-ne v4, v6, :cond_14

    .line 164
    mul-float v8, v20, v7

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/4 v8, 0x1

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 165
    nop

    .line 166
    nop

    .line 167
    const/16 v21, -0x1

    move/from16 v22, v0

    move/from16 v24, v16

    move/from16 v26, v24

    move/from16 v27, v26

    move/from16 v0, v21

    move/from16 v21, v27

    :goto_10
    if-gt v0, v8, :cond_12

    .line 168
    mul-int v28, v0, v6

    add-int v8, v23, v28

    move/from16 v28, v0

    add-int/lit8 v0, p2, -0x1

    invoke-static {v8, v0}, Lcom/motorola/camera/custom/BokehKernel;->clamp(II)I

    move-result v0

    .line 169
    add-int/2addr v0, v9

    .line 170
    aget v8, v13, v0

    .line 171
    cmpg-float v34, v8, v33

    if-gtz v34, :cond_10

    goto :goto_11

    .line 172
    :cond_10
    move/from16 v34, v0

    aget-byte v0, p1, v34

    and-int/lit16 v0, v0, 0xff

    .line 173
    invoke-static {v15, v0, v3, v7}, Lcom/motorola/camera/custom/BokehKernel;->depthWeight(IIIF)F

    move-result v0

    .line 174
    cmpl-float v35, v0, v16

    if-lez v35, :cond_11

    .line 175
    aget v35, v10, v34

    mul-float v35, v35, v0

    add-float v24, v24, v35

    .line 176
    aget v35, v11, v34

    mul-float v35, v35, v0

    add-float v26, v26, v35

    .line 177
    aget v34, v12, v34

    mul-float v34, v34, v0

    add-float v27, v27, v34

    .line 178
    mul-float/2addr v8, v0

    add-float v21, v21, v8

    .line 167
    :cond_11
    :goto_11
    add-int/lit8 v0, v28, 0x2

    const/4 v8, 0x1

    goto :goto_10

    .line 181
    :cond_12
    cmpl-float v0, v21, v33

    if-lez v0, :cond_13

    .line 182
    div-float v0, v24, v21

    div-float v6, v26, v21

    div-float v8, v27, v21

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 183
    const v6, 0x3e3851ec    # 0.18f

    mul-float/2addr v7, v6

    const v6, 0x3f2e147b    # 0.68f

    sub-float/2addr v0, v6

    move/from16 v6, v16

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v7, v0

    .line 184
    const v0, 0x3ee66666    # 0.45f

    mul-float/2addr v0, v7

    add-float v29, v29, v0

    .line 185
    const v0, 0x3f59999a    # 0.85f

    mul-float/2addr v0, v7

    add-float v30, v30, v0

    .line 186
    const/high16 v17, 0x3f800000    # 1.0f

    mul-float v7, v7, v17

    add-float v31, v31, v7

    goto :goto_12

    .line 181
    :cond_13
    move/from16 v6, v16

    const/high16 v17, 0x3f800000    # 1.0f

    goto :goto_12

    .line 163
    :cond_14
    move/from16 v22, v0

    move/from16 v6, v16

    const/high16 v17, 0x3f800000    # 1.0f

    .line 189
    :goto_12
    sub-float v1, v1, v29

    mul-float v1, v1, v19

    add-float v29, v29, v1

    .line 190
    sub-float v2, v2, v30

    mul-float v2, v2, v19

    add-float v30, v30, v2

    .line 191
    sub-float v0, v22, v31

    mul-float v0, v0, v19

    add-float v31, v31, v0

    .line 192
    invoke-static/range {v29 .. v29}, Lcom/motorola/camera/custom/BokehKernel;->encodeLinear(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    const/high16 v1, -0x1000000

    or-int/2addr v0, v1

    .line 193
    invoke-static/range {v30 .. v30}, Lcom/motorola/camera/custom/BokehKernel;->encodeLinear(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    invoke-static/range {v31 .. v31}, Lcom/motorola/camera/custom/BokehKernel;->encodeLinear(F)I

    move-result v1

    or-int/2addr v0, v1

    aput v0, v18, v14

    goto :goto_14

    .line 112
    :cond_15
    move/from16 v25, v0

    move/from16 v23, v6

    move/from16 v20, v8

    move/from16 v6, v16

    .line 113
    :goto_13
    aget v0, p0, v14

    aput v0, v18, v14

    .line 114
    nop

    .line 107
    :goto_14
    add-int/lit8 v0, v23, 0x1

    move/from16 v1, p2

    move/from16 v2, p3

    move/from16 v16, v6

    move-object/from16 v7, v18

    move/from16 v8, v20

    move v6, v0

    move/from16 v0, v25

    goto/16 :goto_3

    .line 106
    :cond_16
    move/from16 v25, v0

    move-object/from16 v18, v7

    move/from16 v20, v8

    move/from16 v6, v16

    add-int/lit8 v0, v25, 0x1

    move/from16 v1, p2

    move/from16 v2, p3

    goto/16 :goto_2

    .line 196
    :cond_17
    move-object/from16 v18, v7

    return-object v18
.end method

.method private static smoothstep(FFF)F
    .locals 0

    .line 200
    sub-float/2addr p2, p0

    sub-float/2addr p1, p0

    div-float/2addr p2, p1

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 201
    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    return p1
.end method

.method static subjectMask(II)F
    .locals 1

    .line 61
    invoke-static {p0, p1}, Lcom/motorola/camera/custom/BokehKernel;->coc(II)F

    move-result p0

    .line 62
    const p1, 0x3ca3d70a    # 0.02f

    const v0, 0x3e8f5c29    # 0.28f

    invoke-static {p1, v0, p0}, Lcom/motorola/camera/custom/BokehKernel;->smoothstep(FFF)F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p0

    return p1
.end method

.method static toLinear(I)F
    .locals 1

    .line 29
    sget-object v0, Lcom/motorola/camera/custom/BokehKernel;->LINEAR:[F

    and-int/lit16 p0, p0, 0xff

    aget p0, v0, p0

    return p0
.end method
