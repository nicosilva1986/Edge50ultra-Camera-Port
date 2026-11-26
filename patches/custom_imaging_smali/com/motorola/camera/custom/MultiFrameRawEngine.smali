.class public final Lcom/motorola/camera/custom/MultiFrameRawEngine;
.super Ljava/lang/Object;
.source "MultiFrameRawEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;,
        Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;,
        Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;,
        Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;,
        Lcom/motorola/camera/custom/MultiFrameRawEngine$GuideCompute;
    }
.end annotation


# static fields
.field private static final BLUR_LIMIT:D = 0.75

.field private static final GAUSSIAN:[D

.field private static final MIB:J = 0x100000L

.field public static final MODE_FOCUS_STACK:I = 0x4

.field public static final MODE_HDR_PLUS:I = 0x1

.field public static final MODE_RAW_AEB:I = 0x2

.field public static final MODE_SUPER_RES:I = 0x3

.field public static final MODE_SYNTHETIC_ND:I = 0x5

.field private static final SEARCH:I = 0x3

.field private static final TILE:I = 0x10


# instance fields
.field private final mode:I

.field private oldest:I

.field private final ring:[Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 668
    const/16 v0, 0x201

    new-array v0, v0, [D

    sput-object v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->GAUSSIAN:[D

    .line 670
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/motorola/camera/custom/MultiFrameRawEngine;->GAUSSIAN:[D

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 671
    int-to-double v1, v0

    const-wide/high16 v3, 0x4070000000000000L    # 256.0

    div-double/2addr v1, v3

    .line 672
    sget-object v3, Lcom/motorola/camera/custom/MultiFrameRawEngine;->GAUSSIAN:[D

    neg-double v4, v1

    mul-double/2addr v4, v1

    const-wide v1, 0x3fdebb98c7e28240L    # 0.48019999999999996

    div-double/2addr v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    aput-wide v1, v3, v0

    .line 670
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 674
    :cond_0
    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    invoke-static {p1, p2}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->checkConfig(II)V

    .line 141
    iput p1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    .line 142
    new-array p1, p2, [Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iput-object p1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->ring:[Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    .line 143
    return-void
.end method

.method private anchor()Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;
    .locals 10

    .line 214
    iget v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    if-eqz v0, :cond_8

    .line 215
    iget v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    new-array v0, v0, [Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    .line 216
    nop

    .line 217
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->at(I)Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    move-result-object v2

    .line 218
    move v3, v1

    move v4, v3

    :goto_0
    iget v5, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    if-ge v3, v5, :cond_2

    .line 219
    invoke-direct {p0, v3}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->at(I)Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    move-result-object v5

    .line 220
    iget-wide v6, v5, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->blur:D

    const-wide/high16 v8, 0x3fe8000000000000L    # 0.75

    cmpl-double v6, v6, v8

    if-gtz v6, :cond_0

    add-int/lit8 v6, v4, 0x1

    aput-object v5, v0, v4

    move v4, v6

    .line 221
    :cond_0
    iget-wide v6, v5, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->blur:D

    iget-wide v8, v2, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->blur:D

    cmpg-double v6, v6, v8

    if-gez v6, :cond_1

    move-object v2, v5

    .line 218
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 223
    :cond_2
    if-nez v4, :cond_3

    return-object v2

    .line 224
    :cond_3
    iget v2, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_4

    .line 225
    new-instance v2, Lcom/motorola/camera/custom/MultiFrameRawEngine$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/motorola/camera/custom/MultiFrameRawEngine$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1, v4, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    .line 226
    div-int/2addr v4, v3

    aget-object v0, v0, v4

    return-object v0

    .line 229
    :cond_4
    aget-object v1, v0, v1

    .line 230
    const/4 v2, 0x1

    :goto_1
    if-ge v2, v4, :cond_7

    .line 231
    aget-object v3, v0, v2

    iget-wide v5, v3, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->blur:D

    .line 232
    invoke-static {v5, v6}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-eqz v3, :cond_6

    iget-wide v7, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->blur:D

    invoke-static {v7, v8}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-eqz v3, :cond_5

    iget-wide v7, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->blur:D

    cmpg-double v3, v5, v7

    if-gez v3, :cond_6

    :cond_5
    aget-object v1, v0, v2

    .line 230
    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 234
    :cond_7
    return-object v1

    .line 214
    :cond_8
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Empty burst"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private at(I)Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;
    .locals 2

    .line 204
    iget-object v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->ring:[Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget v1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->oldest:I

    add-int/2addr v1, p1

    iget-object p1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->ring:[Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    array-length p1, p1

    rem-int/2addr v1, p1

    aget-object p1, v0, v1

    return-object p1
.end method

.method private static blurLine([FIII)V
    .locals 5

    .line 574
    aget v0, p0, p1

    .line 575
    const/4 v1, 0x0

    move v2, v1

    move v1, v0

    :goto_0
    if-ge v2, p3, :cond_1

    .line 576
    add-int/lit8 v2, v2, 0x1

    if-ge v2, p3, :cond_0

    add-int v3, p1, p2

    aget v3, p0, v3

    goto :goto_1

    :cond_0
    move v3, v0

    .line 577
    :goto_1
    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v0

    add-float/2addr v1, v4

    add-float/2addr v1, v3

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v1, v4

    aput v1, p0, p1

    .line 578
    nop

    .line 579
    nop

    .line 575
    add-int/2addr p1, p2

    move v1, v0

    move v0, v3

    goto :goto_0

    .line 581
    :cond_1
    return-void
.end method

.method private static checkConfig(II)V
    .locals 2

    .line 146
    const/4 v0, 0x1

    if-lt p0, v0, :cond_0

    const/4 v1, 0x5

    if-gt p0, v1, :cond_0

    if-lt p1, v0, :cond_0

    const/16 p0, 0x8

    if-gt p1, p0, :cond_0

    .line 148
    return-void

    .line 147
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid mode or frame count"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static cost([F[FIIIIIIIIID)D
    .locals 19

    .line 371
    move/from16 v0, p2

    move-wide/from16 v1, p11

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    .line 372
    nop

    .line 373
    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    move v8, v7

    move-wide v6, v5

    move/from16 v5, p5

    :goto_0
    move/from16 v9, p7

    if-ge v5, v9, :cond_3

    move/from16 v10, p4

    :goto_1
    move/from16 v11, p6

    if-ge v10, v11, :cond_2

    .line 374
    add-int v12, v10, p8

    add-int v13, v5, p9

    .line 375
    if-ltz v12, :cond_1

    if-ltz v13, :cond_1

    if-ge v12, v0, :cond_1

    move/from16 v14, p3

    if-lt v13, v14, :cond_0

    goto :goto_2

    .line 376
    :cond_0
    mul-int v15, v5, v0

    add-int/2addr v15, v10

    aget v15, p0, v15

    float-to-double v0, v15

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    mul-int v13, v13, p2

    add-int/2addr v13, v12

    aget v2, p1, v13

    float-to-double v12, v2

    mul-double v12, v12, p11

    invoke-static {v3, v4, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v12

    .line 377
    const-wide v15, 0x3fb999999999999aL    # 0.1

    move-wide/from16 v17, v0

    mul-double v0, v3, v15

    sub-double v12, v17, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    invoke-static {v0, v1, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    add-double/2addr v6, v0

    .line 378
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 375
    :cond_1
    move/from16 v14, p3

    .line 373
    :goto_2
    add-int v10, v10, p10

    move/from16 v0, p2

    move-wide/from16 v1, p11

    goto :goto_1

    :cond_2
    move/from16 v14, p3

    add-int v5, v5, p10

    move/from16 v0, p2

    move-wide/from16 v1, p11

    goto :goto_0

    .line 380
    :cond_3
    if-nez v8, :cond_4

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    goto :goto_3

    :cond_4
    int-to-double v0, v8

    div-double v0, v6, v0

    :goto_3
    return-wide v0
.end method

.method private static dimensions(II)V
    .locals 2

    .line 151
    const/4 v0, 0x4

    if-lt p0, v0, :cond_0

    const/4 v0, 0x2

    if-lt p1, v0, :cond_0

    and-int/lit8 v0, p1, 0x1

    if-nez v0, :cond_0

    int-to-long v0, p0

    int-to-long p0, p1

    mul-long/2addr v0, p0

    const-wide/32 p0, 0x7ffffff7

    cmp-long p0, v0, p0

    if-gtz p0, :cond_0

    .line 153
    return-void

    .line 152
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Invalid Bayer dimensions"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static displacement(D)F
    .locals 4

    .line 508
    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double/2addr p0, v0

    const-wide/high16 v0, 0x4048000000000000L    # 48.0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p0

    const-wide/high16 v0, -0x3fb8000000000000L    # -48.0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    .line 509
    invoke-static {p0, p1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    sub-double v0, p0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3fb1eb851eb851ecL    # 0.07

    cmpg-double v0, v0, v2

    if-gez v0, :cond_0

    invoke-static {p0, p1}, Ljava/lang/Math;->rint(D)D

    move-result-wide p0

    :cond_0
    double-to-float p0, p0

    return p0
.end method

.method private static diverse([Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;II)Z
    .locals 10

    .line 659
    const/4 v0, 0x1

    move v1, v0

    :goto_0
    if-ge v1, p1, :cond_1

    .line 660
    aget-object v2, p0, v1

    iget-object v2, v2, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    aget v2, v2, p2

    float-to-double v2, v2

    aget-object v4, p0, v1

    iget-object v4, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dy:[F

    aget v4, v4, p2

    float-to-double v4, v4

    .line 661
    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double v8, v2, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->rint(D)D

    move-result-wide v8

    mul-double/2addr v8, v6

    sub-double/2addr v2, v8

    div-double v8, v4, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->rint(D)D

    move-result-wide v8

    mul-double/2addr v8, v6

    sub-double/2addr v4, v8

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    const-wide v4, 0x3fc999999999999aL    # 0.2

    cmpl-double v2, v2, v4

    if-lez v2, :cond_0

    return v0

    .line 659
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 663
    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static downsample4x([FII)[F
    .locals 13

    .line 384
    div-int/lit8 v0, p1, 0x4

    const/4 v1, 0x4

    div-int/2addr p2, v1

    .line 385
    mul-int v2, v0, p2

    new-array v2, v2, [F

    .line 386
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, p2, :cond_2

    .line 387
    mul-int/lit8 v5, v4, 0x4

    .line 388
    move v6, v3

    :goto_1
    if-ge v6, v0, :cond_1

    .line 389
    mul-int/lit8 v7, v6, 0x4

    .line 390
    nop

    .line 391
    const/4 v8, 0x0

    move v9, v3

    :goto_2
    if-ge v9, v1, :cond_0

    .line 392
    add-int v10, v5, v9

    mul-int/2addr v10, p1

    add-int/2addr v10, v7

    .line 393
    aget v11, p0, v10

    add-int/lit8 v12, v10, 0x1

    aget v12, p0, v12

    add-float/2addr v11, v12

    add-int/lit8 v12, v10, 0x2

    aget v12, p0, v12

    add-float/2addr v11, v12

    add-int/lit8 v10, v10, 0x3

    aget v10, p0, v10

    add-float/2addr v11, v10

    add-float/2addr v8, v11

    .line 391
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 395
    :cond_0
    mul-int v7, v4, v0

    add-int/2addr v7, v6

    const/high16 v9, 0x3d800000    # 0.0625f

    mul-float/2addr v8, v9

    aput v8, v2, v7

    .line 388
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 386
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 398
    :cond_2
    return-object v2
.end method

.method private static edge(III)I
    .locals 2

    .line 354
    int-to-long v0, p0

    int-to-long p0, p1

    mul-long/2addr v0, p0

    div-int/lit8 p0, p2, 0x2

    int-to-long p0, p0

    add-long/2addr v0, p0

    int-to-long p0, p2

    div-long/2addr v0, p0

    long-to-int p0, v0

    return p0
.end method

.method private static effectiveVariance(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;ID)D
    .locals 6

    .line 614
    invoke-virtual {p0, p2, p3, p4}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->shotReadVariance(ID)D

    move-result-wide v0

    .line 615
    iget-object p0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    const-wide v2, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    iget-wide v4, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    div-double/2addr p3, v2

    invoke-virtual {p0, p2, p3, p4}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->shotReadVariance(ID)D

    move-result-wide p2

    iget-wide v2, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    mul-double/2addr p2, v2

    iget-wide v2, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    mul-double/2addr p2, v2

    .line 616
    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    add-double/2addr v0, p2

    mul-double/2addr v0, v2

    .line 617
    const-wide/16 p2, 0x0

    cmpl-double p0, v0, p2

    if-lez p0, :cond_0

    iget-wide p0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->noiseVariance:D

    const-wide/high16 p2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr p0, p2

    mul-double/2addr v0, p2

    add-double/2addr p0, v0

    goto :goto_0

    :cond_0
    iget-wide p0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->noiseVariance:D

    :goto_0
    return-wide p0
.end method

.method private static estimateNoise(Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;[F[FI)V
    .locals 20

    .line 545
    move-object/from16 v0, p0

    const/16 v1, 0x100

    new-array v1, v1, [I

    .line 546
    iget-object v2, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget v2, v2, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    div-int/lit8 v2, v2, 0x2

    iget-object v3, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget v3, v3, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    div-int/lit8 v3, v3, 0x2

    .line 547
    int-to-double v4, v2

    int-to-double v6, v3

    mul-double/2addr v4, v6

    const-wide/high16 v6, 0x40b0000000000000L    # 4096.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-int v4, v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 548
    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    const/16 v11, 0xff

    const/high16 v12, 0x40000000    # 2.0f

    if-ge v9, v3, :cond_3

    const/4 v13, 0x0

    :goto_1
    if-ge v13, v2, :cond_2

    .line 549
    mul-int/lit8 v14, v9, 0x2

    div-int/lit8 v14, v14, 0x10

    mul-int v14, v14, p3

    mul-int/lit8 v15, v13, 0x2

    div-int/lit8 v15, v15, 0x10

    add-int/2addr v14, v15

    .line 550
    iget-object v15, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    aget v15, v15, v14

    div-float/2addr v15, v12

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    add-int/2addr v15, v13

    move/from16 v16, v5

    iget-object v5, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dy:[F

    aget v5, v5, v14

    div-float/2addr v5, v12

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v5, v9

    .line 551
    if-ltz v15, :cond_1

    if-ltz v5, :cond_1

    if-ge v15, v2, :cond_1

    if-lt v5, v3, :cond_0

    move-wide/from16 v17, v6

    move/from16 v19, v9

    goto :goto_2

    .line 552
    :cond_0
    mul-int v14, v9, v2

    add-int/2addr v14, v13

    aget v14, p1, v14

    move-wide/from16 v17, v6

    float-to-double v6, v14

    mul-int/2addr v5, v2

    add-int/2addr v5, v15

    aget v5, p2, v5

    float-to-double v14, v5

    move/from16 v19, v9

    iget-wide v8, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    mul-double/2addr v14, v8

    sub-double/2addr v6, v14

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    .line 553
    mul-double v6, v6, v17

    double-to-int v6, v6

    invoke-static {v11, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    aget v7, v1, v6

    add-int/lit8 v7, v7, 0x1

    aput v7, v1, v6

    .line 554
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 551
    :cond_1
    move-wide/from16 v17, v6

    move/from16 v19, v9

    .line 548
    :goto_2
    add-int/2addr v13, v4

    move/from16 v5, v16

    move-wide/from16 v6, v17

    move/from16 v9, v19

    goto :goto_1

    :cond_2
    move/from16 v16, v5

    move-wide/from16 v17, v6

    move/from16 v19, v9

    add-int v9, v19, v4

    goto :goto_0

    .line 556
    :cond_3
    move-wide/from16 v17, v6

    const/4 v5, 0x0

    const/4 v8, 0x0

    .line 557
    :goto_3
    if-ge v8, v11, :cond_5

    aget v2, v1, v8

    add-int/2addr v5, v2

    mul-int/lit8 v2, v5, 0x2

    if-lt v2, v10, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 558
    :cond_5
    :goto_4
    int-to-double v1, v8

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    add-double/2addr v1, v3

    const-wide v3, 0x4007b8bac710cb29L    # 2.9652

    mul-double/2addr v1, v3

    div-double v1, v1, v17

    const-wide v3, 0x3fa47ae147ae147bL    # 0.04

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    .line 559
    iget-object v3, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget v3, v3, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->white:F

    div-float/2addr v12, v3

    float-to-double v3, v12

    const-wide v5, 0x3f50624dd2f1a9fcL    # 0.001

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    .line 560
    const-wide/high16 v5, 0x4018000000000000L    # 6.0

    mul-double/2addr v5, v1

    mul-double/2addr v5, v1

    mul-double/2addr v3, v3

    add-double/2addr v5, v3

    iput-wide v5, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->noiseVariance:D

    .line 561
    return-void
.end method

.method public static estimatedPeakBytes(IIII)J
    .locals 10

    .line 163
    invoke-static {p0, p3}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->checkConfig(II)V

    .line 164
    invoke-static {p1, p2}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->dimensions(II)V

    .line 165
    int-to-long v0, p1

    int-to-long v2, p2

    mul-long v4, v0, v2

    .line 166
    const/4 v6, 0x3

    if-ne p0, v6, :cond_0

    const/4 p0, 0x4

    invoke-static {p1, p0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->outputDimension(II)I

    move-result p0

    int-to-long p0, p0

    const/4 v6, 0x2

    invoke-static {p2, v6}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->outputDimension(II)I

    move-result p2

    int-to-long v6, p2

    mul-long/2addr p0, v6

    goto :goto_0

    :cond_0
    move-wide p0, v4

    .line 167
    :goto_0
    const-wide/32 v6, 0x7ffffff7

    cmp-long p2, p0, v6

    if-gtz p2, :cond_1

    .line 168
    const-wide/16 v6, 0xf

    add-long/2addr v0, v6

    const-wide/16 v8, 0x10

    div-long/2addr v0, v8

    add-long/2addr v2, v6

    div-long/2addr v2, v8

    mul-long/2addr v0, v2

    .line 169
    const-wide/16 v2, 0x2

    mul-long/2addr v2, v4

    int-to-long p2, p3

    mul-long v6, v2, p2

    .line 170
    const-wide/16 v8, 0x6

    mul-long/2addr v4, v8

    add-long/2addr v4, v6

    .line 171
    const-wide/16 v8, 0x4

    mul-long/2addr p0, v8

    add-long/2addr v6, p0

    add-long/2addr v6, v2

    const-wide/16 p0, 0xc

    mul-long/2addr p2, p0

    const-wide/16 p0, 0x8

    add-long/2addr p2, p0

    mul-long/2addr v0, p2

    add-long/2addr v6, v0

    .line 172
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/32 p2, 0x100000

    add-long/2addr p0, p2

    return-wide p0

    .line 167
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Output too large"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private fuse([Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;IIIIII)D
    .locals 33

    .line 621
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v9, p6

    move/from16 v10, p7

    const/4 v4, 0x0

    aget-object v5, p1, v4

    iget-object v11, v5, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    .line 622
    invoke-virtual {v11, v2, v3, v9}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v12

    .line 623
    const/4 v14, 0x1

    if-eq v1, v14, :cond_f

    iget v5, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    const/4 v15, 0x4

    if-ne v5, v15, :cond_0

    if-nez v10, :cond_0

    goto/16 :goto_8

    .line 624
    :cond_0
    nop

    .line 625
    move-wide v7, v12

    const-wide/16 v16, 0x0

    const-wide/16 v18, 0x0

    :goto_0
    move/from16 v20, v14

    if-ge v4, v1, :cond_c

    .line 626
    aget-object v14, p1, v4

    .line 627
    const-wide/16 v21, 0x0

    int-to-float v5, v2

    iget-object v6, v14, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    aget v6, v6, p3

    add-float/2addr v5, v6

    float-to-double v5, v5

    int-to-float v15, v3

    iget-object v1, v14, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dy:[F

    aget v1, v1, p3

    add-float/2addr v15, v1

    float-to-double v1, v15

    .line 628
    cmpg-double v15, v5, v21

    if-ltz v15, :cond_b

    cmpg-double v15, v1, v21

    if-ltz v15, :cond_b

    iget v15, v11, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    add-int/lit8 v15, v15, -0x1

    move-wide/from16 v24, v1

    int-to-double v1, v15

    cmpl-double v1, v5, v1

    if-gtz v1, :cond_b

    iget v1, v11, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    add-int/lit8 v1, v1, -0x1

    int-to-double v1, v1

    cmpl-double v1, v24, v1

    if-lez v1, :cond_1

    move v15, v4

    move-wide/from16 v25, v7

    goto/16 :goto_5

    .line 629
    :cond_1
    if-nez v4, :cond_2

    move v15, v4

    move-wide v1, v7

    move-wide v4, v12

    goto :goto_1

    :cond_2
    move v1, v4

    iget-object v4, v14, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    move v15, v1

    move-wide v1, v7

    move-wide/from16 v7, v24

    invoke-static/range {v4 .. v9}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->sample(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;DDI)D

    move-result-wide v4

    .line 630
    :goto_1
    iget-wide v6, v14, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    mul-double/2addr v6, v4

    .line 631
    iget v8, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    const/4 v3, 0x4

    if-ne v8, v3, :cond_4

    .line 632
    if-ne v15, v10, :cond_3

    return-wide v6

    :cond_3
    move-wide/from16 v25, v1

    goto/16 :goto_5

    .line 635
    :cond_4
    iget v8, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    const-wide/high16 v23, 0x4039000000000000L    # 25.0

    move-wide/from16 v25, v4

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    const/4 v5, 0x2

    if-ne v8, v5, :cond_8

    .line 636
    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    .line 637
    sub-double v27, v3, v25

    const-wide v29, 0x3fb47ae147ae147bL    # 0.08

    move-wide/from16 v31, v1

    div-double v1, v27, v29

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    move-wide/from16 v27, v3

    const-wide/16 v3, 0x0

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    .line 638
    iget-object v3, v14, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget-object v3, v3, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->inv:[F

    aget v3, v3, v9

    float-to-double v3, v3

    const-wide/high16 v29, 0x3fe0000000000000L    # 0.5

    mul-double v3, v3, v29

    sub-double v3, v27, v3

    cmpl-double v3, v25, v3

    if-ltz v3, :cond_5

    const-wide/16 v1, 0x0

    .line 639
    :cond_5
    mul-double/2addr v1, v1

    iget-wide v3, v14, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    move-wide/from16 v25, v1

    iget-wide v1, v14, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    mul-double/2addr v3, v1

    div-double v1, v25, v3

    .line 640
    if-eqz v15, :cond_7

    const-wide v3, 0x3feb333333333333L    # 0.85

    cmpg-double v3, v12, v3

    if-gez v3, :cond_7

    .line 641
    sub-double v3, v6, v12

    .line 642
    move-wide/from16 v25, v1

    invoke-static {v11, v14, v9, v12, v13}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->effectiveVariance(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;ID)D

    move-result-wide v1

    move-wide/from16 v29, v3

    const-wide v3, 0x3ef0c6f7a0b5ed8dL    # 1.6E-5

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    .line 643
    mul-double v3, v29, v29

    div-double/2addr v3, v1

    .line 644
    cmpl-double v1, v3, v23

    if-lez v1, :cond_6

    const-wide/16 v25, 0x0

    goto :goto_2

    .line 645
    :cond_6
    const-wide/high16 v1, 0x3fd0000000000000L    # 0.25

    mul-double/2addr v3, v1

    add-double v3, v3, v27

    div-double v1, v25, v3

    move-wide/from16 v25, v1

    goto :goto_2

    .line 640
    :cond_7
    move-wide/from16 v25, v1

    .line 647
    :goto_2
    move-wide/from16 v3, v25

    move-wide/from16 v25, v31

    goto :goto_4

    :cond_8
    move-wide/from16 v27, v3

    iget v3, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    move/from16 v4, v20

    if-ne v3, v4, :cond_a

    if-eqz v15, :cond_a

    .line 648
    const-wide v4, 0x3e45798ee2308c3aL    # 1.0E-8

    move-wide/from16 v25, v1

    invoke-static {v11, v14, v9, v12, v13}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->effectiveVariance(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;ID)D

    move-result-wide v1

    invoke-static {v4, v5, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    .line 649
    sub-double v3, v6, v12

    mul-double/2addr v3, v3

    div-double/2addr v3, v1

    .line 650
    cmpl-double v1, v3, v23

    if-lez v1, :cond_9

    const-wide/16 v1, 0x0

    goto :goto_3

    :cond_9
    add-double v3, v3, v27

    div-double v1, v27, v3

    :goto_3
    move-wide v3, v1

    goto :goto_4

    .line 647
    :cond_a
    move-wide/from16 v25, v1

    .line 652
    move-wide/from16 v3, v27

    :goto_4
    mul-double/2addr v6, v3

    add-double v18, v18, v6

    .line 653
    add-double v16, v16, v3

    move-wide/from16 v7, v25

    goto :goto_6

    .line 628
    :cond_b
    move v15, v4

    move-wide/from16 v25, v7

    .line 625
    :goto_5
    move-wide/from16 v7, v25

    :goto_6
    add-int/lit8 v4, v15, 0x1

    move/from16 v1, p2

    move/from16 v2, p4

    move/from16 v3, p5

    const/4 v14, 0x1

    const/4 v15, 0x4

    goto/16 :goto_0

    .line 655
    :cond_c
    move-wide/from16 v25, v7

    const-wide/16 v21, 0x0

    cmpl-double v1, v16, v21

    if-lez v1, :cond_d

    div-double v12, v18, v16

    goto :goto_7

    :cond_d
    iget v0, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    const/4 v5, 0x2

    if-ne v0, v5, :cond_e

    move-wide/from16 v12, v25

    :cond_e
    :goto_7
    return-wide v12

    .line 623
    :cond_f
    :goto_8
    return-wide v12
.end method

.method private static guide(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;[FLcom/motorola/camera/custom/MultiFrameRawEngine$GuideCompute;Z)Z
    .locals 10

    .line 356
    const/4 v0, 0x1

    if-eqz p3, :cond_0

    iget-object v1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->data:[S

    iget v2, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    iget v3, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    iget-object v4, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->black:[F

    iget-object v5, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->inv:[F

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lcom/motorola/camera/custom/GpuRawPipeline;->buildGuideFullFrame([SII[F[F[F)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 357
    return v0

    .line 356
    :cond_0
    move-object v6, p1

    .line 359
    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2, p0, v6}, Lcom/motorola/camera/custom/MultiFrameRawEngine$GuideCompute;->fill(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;[F)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    .line 360
    :cond_2
    nop

    .line 361
    const/4 p1, 0x0

    move p2, p1

    move p3, p2

    :goto_0
    iget v1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    if-ge p2, v1, :cond_4

    move v1, p1

    :goto_1
    add-int/lit8 v2, v1, 0x1

    iget v3, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    if-ge v2, v3, :cond_3

    .line 362
    add-int/lit8 v3, p3, 0x1

    invoke-virtual {p0, v1, p2, p1}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v4

    invoke-virtual {p0, v2, p2, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v7

    add-double/2addr v4, v7

    add-int/lit8 v7, p2, 0x1

    .line 363
    const/4 v8, 0x2

    invoke-virtual {p0, v1, v7, v8}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v8

    add-double/2addr v4, v8

    const/4 v8, 0x3

    invoke-virtual {p0, v2, v7, v8}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v7

    add-double/2addr v4, v7

    const-wide/high16 v7, 0x3fd0000000000000L    # 0.25

    mul-double/2addr v4, v7

    double-to-float v2, v4

    aput v2, v6, p3

    .line 361
    add-int/lit8 v1, v1, 0x2

    move p3, v3

    goto :goto_1

    :cond_3
    add-int/lit8 p2, p2, 0x2

    goto :goto_0

    .line 364
    :cond_4
    return p1
.end method

.method private static kernel(D)D
    .locals 3

    .line 675
    sget-object v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->GAUSSIAN:[D

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    const-wide/high16 v1, 0x4070000000000000L    # 256.0

    mul-double/2addr p0, v1

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    add-double/2addr p0, v1

    double-to-int p0, p0

    const/16 p1, 0x200

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    aget-wide p0, v0, p0

    return-wide p0
.end method

.method static synthetic lambda$anchor$0(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;)I
    .locals 2

    .line 225
    iget-wide v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->exposureGain:D

    iget-wide p0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->exposureGain:D

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Double;->compare(DD)I

    move-result p0

    return p0
.end method

.method private mergeInternal(Z)Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;
    .locals 41

    .line 258
    move-object/from16 v0, p0

    invoke-direct {v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->anchor()Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    move-result-object v4

    .line 259
    iget v1, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    add-int/lit8 v1, v1, 0x10

    const/4 v8, 0x1

    sub-int/2addr v1, v8

    div-int/lit8 v13, v1, 0x10

    iget v1, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    add-int/lit8 v1, v1, 0x10

    sub-int/2addr v1, v8

    div-int/lit8 v1, v1, 0x10

    mul-int v7, v13, v1

    .line 260
    iget v1, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    const/16 v26, 0x0

    const/4 v2, 0x4

    if-ne v1, v2, :cond_0

    move v1, v8

    goto :goto_0

    :cond_0
    move/from16 v1, v26

    :goto_0
    iget v3, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    const/4 v5, 0x3

    if-ne v3, v5, :cond_1

    move/from16 v27, v8

    goto :goto_1

    :cond_1
    move/from16 v27, v26

    .line 261
    :goto_1
    iget v3, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    new-array v3, v3, [Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;

    .line 262
    new-instance v5, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;

    invoke-direct {v5, v4, v4, v7, v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;-><init>(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;IZ)V

    aput-object v5, v3, v26

    .line 263
    nop

    .line 264
    move v6, v8

    move/from16 v5, v26

    :goto_2
    iget v9, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    if-ge v5, v9, :cond_3

    .line 265
    invoke-direct {v0, v5}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->at(I)Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    move-result-object v9

    .line 266
    if-eq v9, v4, :cond_2

    iget-wide v10, v9, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->blur:D

    const-wide/high16 v14, 0x3fe8000000000000L    # 0.75

    cmpl-double v10, v10, v14

    if-gtz v10, :cond_2

    add-int/lit8 v10, v6, 0x1

    new-instance v11, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;

    invoke-direct {v11, v9, v4, v7, v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;-><init>(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;IZ)V

    aput-object v11, v3, v6

    move v6, v10

    .line 264
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 268
    :cond_3
    iget v5, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    if-eqz v27, :cond_4

    invoke-static {v5, v2}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->outputDimension(II)I

    move-result v5

    :cond_4
    const/4 v9, 0x2

    iget v10, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    if-eqz v27, :cond_5

    invoke-static {v10, v9}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->outputDimension(II)I

    move-result v10

    :cond_5
    move/from16 v28, v10

    .line 269
    nop

    .line 270
    if-le v6, v8, :cond_13

    .line 271
    iget v10, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    div-int/2addr v10, v9

    iget v11, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    div-int/2addr v11, v9

    mul-int/2addr v10, v11

    new-array v11, v10, [F

    new-array v10, v10, [F

    .line 272
    if-eqz p1, :cond_6

    invoke-static {}, Lcom/motorola/camera/custom/GpuRawPipeline;->isCurrentContextComputeCapable()Z

    move-result v12

    if-eqz v12, :cond_6

    move v12, v8

    goto :goto_3

    :cond_6
    move/from16 v12, v26

    .line 273
    :goto_3
    if-eqz p1, :cond_7

    if-nez v12, :cond_7

    invoke-static {}, Lcom/motorola/camera/custom/MultiFrameRawEngine$GuideCompute;->open()Lcom/motorola/camera/custom/MultiFrameRawEngine$GuideCompute;

    move-result-object v14

    goto :goto_4

    :cond_7
    const/4 v14, 0x0

    .line 274
    :goto_4
    :try_start_0
    invoke-static {v4, v11, v14, v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->guide(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;[FLcom/motorola/camera/custom/MultiFrameRawEngine$GuideCompute;Z)Z

    move-result v15

    .line 275
    if-nez v27, :cond_8

    if-eqz v1, :cond_9

    :cond_8
    iget v2, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    div-int/2addr v2, v9

    invoke-static {v11, v2}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->registrationBand([FI)V

    .line 276
    :cond_9
    if-eqz v1, :cond_a

    aget-object v2, v3, v26

    invoke-static {v2, v13}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->sharpness(Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;I)V

    .line 277
    :cond_a
    move v2, v8

    :goto_5
    if-ge v2, v6, :cond_e

    .line 278
    aget-object v8, v3, v2

    .line 279
    move/from16 v16, v9

    iget-object v9, v8, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    invoke-static {v9, v10, v14, v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->guide(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;[FLcom/motorola/camera/custom/MultiFrameRawEngine$GuideCompute;Z)Z

    move-result v9

    or-int/2addr v15, v9

    .line 280
    if-nez v27, :cond_b

    if-eqz v1, :cond_c

    :cond_b
    iget v9, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    div-int/lit8 v9, v9, 0x2

    invoke-static {v10, v9}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->registrationBand([FI)V

    .line 281
    :cond_c
    iget v9, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    invoke-static {v11, v10, v8, v13, v9}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->register([F[FLcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;II)V

    .line 282
    if-eqz v1, :cond_d

    invoke-static {v8, v13}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->sharpness(Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 277
    :cond_d
    add-int/lit8 v2, v2, 0x1

    move/from16 v9, v16

    const/4 v8, 0x1

    goto :goto_5

    .line 284
    :cond_e
    move/from16 v16, v9

    if-eqz v14, :cond_f

    invoke-virtual {v14}, Lcom/motorola/camera/custom/MultiFrameRawEngine$GuideCompute;->close()V

    .line 285
    :cond_f
    nop

    .line 286
    const/4 v2, 0x1

    const/4 v8, 0x1

    :goto_6
    if-ge v2, v6, :cond_11

    .line 287
    aget-object v9, v3, v2

    iget-boolean v9, v9, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->frameRejected:Z

    if-nez v9, :cond_10

    add-int/lit8 v9, v8, 0x1

    aget-object v10, v3, v2

    aput-object v10, v3, v8

    move v8, v9

    .line 286
    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 289
    :cond_11
    move/from16 v39, v15

    move v15, v8

    move/from16 v8, v39

    goto :goto_8

    .line 273
    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz v14, :cond_12

    :try_start_1
    invoke-virtual {v14}, Lcom/motorola/camera/custom/MultiFrameRawEngine$GuideCompute;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_12
    :goto_7
    throw v1

    .line 270
    :cond_13
    move/from16 v16, v9

    move v15, v6

    move/from16 v8, v26

    .line 291
    :goto_8
    nop

    .line 292
    iget v2, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    move/from16 v6, v16

    if-ne v2, v6, :cond_15

    const/4 v2, 0x1

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    :goto_9
    if-ge v2, v15, :cond_14

    aget-object v6, v3, v2

    iget-wide v9, v6, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v11

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_14
    move-wide/from16 v23, v11

    goto :goto_a

    :cond_15
    const-wide/high16 v23, 0x3ff0000000000000L    # 1.0

    .line 293
    :goto_a
    iget v2, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->white:F

    float-to-double v9, v2

    mul-double v9, v9, v23

    const-wide v11, 0x416fffffe0000000L    # 1.6777215E7

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    double-to-float v2, v9

    .line 294
    if-eqz p1, :cond_1b

    const/4 v6, 0x1

    if-le v15, v6, :cond_1b

    iget v9, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    if-eq v9, v6, :cond_17

    iget v6, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    const/4 v9, 0x2

    if-ne v6, v9, :cond_16

    goto :goto_b

    :cond_16
    move/from16 v31, v1

    move v11, v8

    move/from16 v32, v9

    move/from16 v10, v28

    move v8, v2

    move v9, v5

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    goto/16 :goto_d

    :cond_17
    const/4 v9, 0x2

    .line 295
    :goto_b
    invoke-static {}, Lcom/motorola/camera/custom/GpuRawPipeline;->isCurrentContextComputeCapable()Z

    move-result v6

    if-eqz v6, :cond_1a

    .line 296
    move/from16 v16, v9

    new-array v9, v15, [[S

    .line 297
    new-array v6, v15, [[F

    .line 298
    new-array v10, v15, [[F

    .line 299
    new-array v11, v15, [[F

    .line 300
    new-array v12, v15, [[F

    .line 301
    new-array v14, v15, [F

    .line 302
    move/from16 v31, v1

    new-array v1, v15, [F

    .line 303
    move-object/from16 v20, v1

    new-array v1, v15, [[F

    .line 304
    move-object/from16 v21, v1

    new-array v1, v15, [[F

    .line 305
    move-object/from16 v22, v1

    move/from16 v1, v26

    :goto_c
    if-ge v1, v15, :cond_18

    .line 306
    move/from16 v19, v1

    aget-object v1, v3, v19

    .line 307
    move/from16 v25, v2

    iget-object v2, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget-object v2, v2, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->data:[S

    aput-object v2, v9, v19

    .line 308
    iget-object v2, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget-object v2, v2, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->black:[F

    aput-object v2, v6, v19

    .line 309
    iget-object v2, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget-object v2, v2, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->inv:[F

    aput-object v2, v10, v19

    .line 310
    iget-object v2, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget-object v2, v2, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->noiseScale:[F

    aput-object v2, v11, v19

    .line 311
    iget-object v2, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget-object v2, v2, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->noiseOffset:[F

    aput-object v2, v12, v19

    .line 312
    move v2, v5

    move-object/from16 p1, v6

    iget-wide v5, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    double-to-float v5, v5

    aput v5, v14, v19

    .line 313
    iget-wide v5, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->noiseVariance:D

    double-to-float v5, v5

    aput v5, v20, v19

    .line 314
    iget-object v5, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    aput-object v5, v21, v19

    .line 315
    iget-object v1, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dy:[F

    aput-object v1, v22, v19

    .line 305
    add-int/lit8 v1, v19, 0x1

    move-object/from16 v6, p1

    move v5, v2

    move/from16 v2, v25

    goto :goto_c

    .line 317
    :cond_18
    move/from16 v25, v2

    move v2, v5

    move-object/from16 p1, v6

    move-object/from16 v17, v11

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    iget v11, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    move-object/from16 v18, v12

    iget v12, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    move-object/from16 v19, v14

    iget v14, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    move/from16 v32, v16

    move-object/from16 v16, v10

    move v10, v15

    move-object/from16 v15, p1

    invoke-static/range {v9 .. v25}, Lcom/motorola/camera/custom/GpuRawPipeline;->fuseFramesGpu([[SIIIII[[F[[F[[F[[F[F[F[[F[[FDF)[I

    move-result-object v1

    .line 320
    move v15, v10

    if-eqz v1, :cond_19

    .line 321
    new-instance v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v9, 0x0

    move v5, v15

    move-wide/from16 v6, v23

    move/from16 v8, v25

    move/from16 v3, v28

    invoke-direct/range {v0 .. v11}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;-><init>([IIILcom/motorola/camera/custom/MultiFrameRawEngine$Frame;IDFZZLcom/motorola/camera/custom/MultiFrameRawEngine-IA;)V

    return-object v0

    .line 320
    :cond_19
    move v9, v2

    move v11, v8

    move/from16 v8, v25

    move/from16 v10, v28

    goto :goto_d

    .line 295
    :cond_1a
    move/from16 v31, v1

    move v11, v8

    move/from16 v32, v9

    move/from16 v10, v28

    move v8, v2

    move v9, v5

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    goto :goto_d

    .line 294
    :cond_1b
    move/from16 v31, v1

    move v9, v5

    move v11, v8

    move/from16 v10, v28

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    const/16 v32, 0x2

    move v8, v2

    .line 324
    :goto_d
    mul-int v1, v9, v10

    new-array v12, v1, [I

    const/4 v1, 0x4

    new-array v2, v1, [I

    .line 325
    move/from16 v14, v26

    :goto_e
    if-ge v14, v1, :cond_1c

    iget-object v1, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->black:[F

    aget v1, v1, v14

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v1, v5

    aput v1, v2, v14

    add-int/lit8 v14, v14, 0x1

    const/4 v1, 0x4

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    goto :goto_e

    .line 326
    :cond_1c
    float-to-double v5, v8

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v1, v5

    .line 327
    nop

    .line 328
    move/from16 v5, v26

    move v6, v5

    :goto_f
    if-ge v5, v7, :cond_25

    .line 329
    if-eqz v27, :cond_1d

    invoke-static {v3, v15, v5}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->diverse([Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;II)Z

    move-result v14

    if-eqz v14, :cond_1d

    const/16 v22, 0x1

    goto :goto_10

    :cond_1d
    move/from16 v22, v26

    .line 330
    :goto_10
    or-int v25, v6, v22

    .line 331
    nop

    .line 332
    if-eqz v31, :cond_20

    const/4 v6, 0x1

    if-le v15, v6, :cond_20

    move v14, v6

    move/from16 v16, v26

    :goto_11
    if-ge v14, v15, :cond_1f

    .line 333
    aget-object v6, v3, v14

    iget-object v6, v6, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->sharpness:[F

    aget v6, v6, v5

    aget-object v0, v3, v16

    iget-object v0, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->sharpness:[F

    aget v0, v0, v5

    cmpl-float v0, v6, v0

    if-lez v0, :cond_1e

    move/from16 v16, v14

    .line 332
    :cond_1e
    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x1

    move-object/from16 v0, p0

    goto :goto_11

    :cond_1f
    move v0, v7

    move/from16 v7, v16

    goto :goto_12

    .line 334
    :cond_20
    move v0, v7

    move/from16 v7, v26

    :goto_12
    rem-int v6, v5, v13

    mul-int/lit8 v6, v6, 0x10

    div-int v14, v5, v13

    mul-int/lit8 v14, v14, 0x10

    .line 335
    move/from16 p1, v0

    iget v0, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    invoke-static {v6, v9, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->edge(III)I

    move-result v28

    iget v0, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    invoke-static {v14, v10, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->edge(III)I

    move-result v0

    .line 336
    add-int/lit8 v6, v6, 0x10

    move/from16 v16, v0

    iget v0, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v6, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    invoke-static {v0, v9, v6}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->edge(III)I

    move-result v0

    add-int/lit8 v14, v14, 0x10

    iget v6, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    invoke-static {v14, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    iget v14, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    invoke-static {v6, v10, v14}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->edge(III)I

    move-result v6

    .line 337
    move/from16 v14, v16

    :goto_13
    if-ge v14, v6, :cond_24

    move/from16 v29, v7

    move/from16 v7, v28

    :goto_14
    if-ge v7, v0, :cond_23

    .line 338
    and-int/lit8 v16, v14, 0x1

    mul-int/lit8 v16, v16, 0x2

    and-int/lit8 v17, v7, 0x1

    add-int v21, v16, v17

    .line 340
    if-eqz v27, :cond_22

    .line 341
    move/from16 v36, v0

    move/from16 v35, v1

    int-to-double v0, v7

    const-wide/high16 v16, 0x3fe0000000000000L    # 0.5

    add-double v0, v0, v16

    move-wide/from16 v18, v0

    iget v0, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    int-to-double v0, v0

    mul-double v0, v0, v18

    move-wide/from16 v18, v0

    int-to-double v0, v9

    div-double v0, v18, v0

    sub-double v0, v0, v16

    move-wide/from16 v18, v0

    int-to-double v0, v14

    add-double v0, v0, v16

    move-wide/from16 v37, v0

    iget v0, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    int-to-double v0, v0

    mul-double v0, v0, v37

    move-wide/from16 v37, v0

    int-to-double v0, v10

    div-double v0, v37, v0

    sub-double v0, v0, v16

    .line 342
    if-eqz v22, :cond_21

    move/from16 v16, v5

    move-wide/from16 v17, v18

    move-wide/from16 v19, v0

    move v0, v14

    move-object v14, v3

    invoke-static/range {v14 .. v21}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->reconstruct([Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;IIDDI)D

    move-result-wide v17

    move-wide/from16 v19, v17

    move-object/from16 v17, v2

    move-wide/from16 v2, v19

    move/from16 v19, v6

    move/from16 v18, v8

    move/from16 v20, v9

    move/from16 v6, v21

    move/from16 v8, v35

    const/16 v30, 0x1

    move/from16 v21, v10

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    goto :goto_15

    :cond_21
    move/from16 v16, v5

    move-wide/from16 v17, v18

    move-wide/from16 v19, v0

    move v0, v14

    move-object v14, v3

    move-wide/from16 v39, v17

    move-object/from16 v17, v2

    move-wide/from16 v2, v39

    move-object v1, v4

    move/from16 v18, v8

    move-wide/from16 v4, v19

    move/from16 v8, v35

    const/16 v30, 0x1

    move/from16 v19, v6

    move/from16 v20, v9

    move/from16 v6, v21

    move/from16 v21, v10

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v1 .. v6}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->sample(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;DDI)D

    move-result-wide v2

    move-object v4, v1

    .line 343
    :goto_15
    move-object v1, v14

    move v5, v15

    move/from16 v15, p1

    move-object v14, v4

    move v4, v7

    move/from16 v7, v29

    goto :goto_16

    .line 344
    :cond_22
    move/from16 v36, v0

    move-object/from16 v17, v2

    move/from16 v16, v5

    move/from16 v19, v6

    move/from16 v18, v8

    move/from16 v20, v9

    move v0, v14

    move/from16 v6, v21

    const/16 v30, 0x1

    move v8, v1

    move-object v14, v3

    move/from16 v21, v10

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    move v5, v0

    move-object v1, v14

    move v2, v15

    move/from16 v3, v16

    move-object/from16 v0, p0

    move/from16 v15, p1

    move-object v14, v4

    move v4, v7

    move/from16 v7, v29

    invoke-direct/range {v0 .. v7}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->fuse([Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;IIIIII)D

    move-result-wide v33

    move v0, v5

    move v5, v2

    move-wide/from16 v2, v33

    .line 346
    :goto_16
    div-double v2, v2, v23

    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    const-wide/16 v9, 0x0

    invoke-static {v9, v10, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    .line 347
    iget-object v9, v14, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->black:[F

    aget v9, v9, v6

    float-to-double v9, v9

    move/from16 p1, v0

    iget-object v0, v14, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->black:[F

    aget v0, v0, v6

    sub-float v0, v18, v0

    move-object/from16 v29, v1

    float-to-double v0, v0

    mul-double/2addr v2, v0

    add-double/2addr v9, v2

    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    .line 348
    mul-int v1, p1, v20

    add-int/2addr v1, v4

    aget v2, v17, v6

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, v12, v1

    .line 337
    add-int/lit8 v0, v4, 0x1

    move v1, v8

    move-object v4, v14

    move-object/from16 v2, v17

    move/from16 v8, v18

    move/from16 v6, v19

    move/from16 v9, v20

    move/from16 v10, v21

    move-object/from16 v3, v29

    move/from16 v14, p1

    move/from16 v29, v7

    move/from16 p1, v15

    move v7, v0

    move v15, v5

    move/from16 v5, v16

    move/from16 v0, v36

    goto/16 :goto_14

    :cond_23
    move/from16 v36, v0

    move-object/from16 v17, v2

    move/from16 v16, v5

    move/from16 v19, v6

    move/from16 v18, v8

    move/from16 v20, v9

    move/from16 v21, v10

    move v5, v15

    move/from16 v7, v29

    const/16 v30, 0x1

    move/from16 v15, p1

    move v8, v1

    move-object/from16 v29, v3

    move/from16 p1, v14

    move-object v14, v4

    add-int/lit8 v0, p1, 0x1

    move/from16 p1, v15

    move/from16 v8, v18

    move v14, v0

    move v15, v5

    move/from16 v5, v16

    move/from16 v0, v36

    goto/16 :goto_13

    .line 328
    :cond_24
    move-object/from16 v17, v2

    move-object/from16 v29, v3

    move-object v14, v4

    move/from16 v16, v5

    move/from16 v18, v8

    move/from16 v20, v9

    move/from16 v21, v10

    move v5, v15

    const/16 v30, 0x1

    move/from16 v15, p1

    move v8, v1

    add-int/lit8 v0, v16, 0x1

    move v7, v15

    move/from16 v8, v18

    move/from16 v6, v25

    move v15, v5

    move v5, v0

    move-object/from16 v0, p0

    goto/16 :goto_f

    .line 351
    :cond_25
    move-object v14, v4

    move/from16 v18, v8

    move/from16 v20, v9

    move/from16 v21, v10

    move v5, v15

    new-instance v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;

    move v10, v11

    const/4 v11, 0x0

    move v9, v6

    move-object v1, v12

    move/from16 v2, v20

    move/from16 v3, v21

    move-wide/from16 v6, v23

    invoke-direct/range {v0 .. v11}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;-><init>([IIILcom/motorola/camera/custom/MultiFrameRawEngine$Frame;IDFZZLcom/motorola/camera/custom/MultiFrameRawEngine-IA;)V

    return-object v0
.end method

.method private static outputDimension(II)I
    .locals 4

    .line 156
    int-to-long v0, p1

    const-wide/16 v2, 0x3

    int-to-long p0, p0

    mul-long/2addr p0, v2

    const-wide/16 v2, 0x2

    div-long/2addr p0, v2

    div-long/2addr p0, v0

    mul-long/2addr p0, v0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->toIntExact(J)I

    move-result p0

    return p0
.end method

.method private static quadLuma(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;II)D
    .locals 6

    .line 678
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v0

    add-int/lit8 v2, p1, 0x1

    const/4 v3, 0x1

    invoke-virtual {p0, v2, p2, v3}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v4

    add-double/2addr v0, v4

    add-int/2addr p2, v3

    .line 679
    const/4 v3, 0x2

    invoke-virtual {p0, p1, p2, v3}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v3

    add-double/2addr v0, v3

    const/4 p1, 0x3

    invoke-virtual {p0, v2, p2, p1}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide p0

    add-double/2addr v0, p0

    const-wide/high16 p0, 0x3fd0000000000000L    # 0.25

    mul-double/2addr v0, p0

    .line 678
    return-wide v0
.end method

.method private static reconstruct([Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;IIDDI)D
    .locals 49

    .line 683
    and-int/lit8 v6, p7, 0x1

    shr-int/lit8 v7, p7, 0x1

    .line 684
    const/4 v8, 0x0

    aget-object v0, p0, v8

    iget-object v0, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    .line 685
    move-wide/from16 v1, p3

    move-wide/from16 v3, p5

    move/from16 v5, p7

    invoke-static/range {v0 .. v5}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->sample(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;DDI)D

    move-result-wide v9

    .line 686
    nop

    .line 687
    nop

    .line 688
    iget v1, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    const/4 v2, 0x2

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    const/16 v13, 0x8

    if-lt v1, v13, :cond_1

    iget v1, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    if-lt v1, v13, :cond_1

    .line 689
    iget v1, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    add-int/lit8 v1, v1, -0x4

    invoke-static/range {p3 .. p4}, Ljava/lang/Math;->round(D)J

    move-result-wide v13

    long-to-int v13, v13

    and-int/lit8 v13, v13, -0x2

    invoke-static {v1, v13}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 690
    iget v13, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    add-int/lit8 v13, v13, -0x4

    invoke-static/range {p5 .. p6}, Ljava/lang/Math;->round(D)J

    move-result-wide v14

    long-to-int v14, v14

    and-int/lit8 v14, v14, -0x2

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {v2, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 691
    add-int/lit8 v14, v1, 0x2

    invoke-static {v0, v14, v13}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->quadLuma(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;II)D

    move-result-wide v14

    move/from16 v16, v2

    add-int/lit8 v2, v1, -0x2

    invoke-static {v0, v2, v13}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->quadLuma(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;II)D

    move-result-wide v17

    sub-double v14, v14, v17

    const-wide/high16 v17, 0x3fe0000000000000L    # 0.5

    mul-double v14, v14, v17

    .line 692
    add-int/lit8 v2, v13, 0x2

    invoke-static {v0, v1, v2}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->quadLuma(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;II)D

    move-result-wide v19

    add-int/lit8 v13, v13, -0x2

    invoke-static {v0, v1, v13}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->quadLuma(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;II)D

    move-result-wide v1

    sub-double v19, v19, v1

    mul-double v1, v19, v17

    .line 693
    invoke-static {v14, v15, v1, v2}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v19

    .line 694
    const-wide v21, 0x3f80624dd2f1a9fcL    # 0.008

    cmpl-double v13, v19, v21

    if-lez v13, :cond_0

    .line 695
    nop

    .line 696
    div-double v14, v14, v19

    .line 697
    div-double v1, v1, v19

    .line 698
    sub-double v19, v19, v21

    const-wide v21, 0x3fac28f5c28f5c29L    # 0.055

    const-wide/16 v23, 0x0

    div-double v11, v19, v21

    invoke-static {v3, v4, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v11

    .line 699
    const-wide v19, 0x3fbc28f5c28f5c29L    # 0.11

    mul-double v19, v19, v11

    const-wide v21, 0x3fdf5c28f5c28f5cL    # 0.49

    sub-double v19, v21, v19

    .line 700
    const-wide v25, 0x3fc47ae147ae147bL    # 0.16

    mul-double v11, v11, v25

    add-double v11, v11, v21

    .line 701
    mul-double v19, v19, v19

    div-double v19, v17, v19

    .line 702
    mul-double/2addr v11, v11

    div-double v17, v17, v11

    const/4 v11, 0x1

    goto :goto_1

    .line 694
    :cond_0
    const-wide/16 v23, 0x0

    goto :goto_0

    .line 688
    :cond_1
    move/from16 v16, v2

    const-wide/16 v23, 0x0

    .line 705
    :goto_0
    move-wide v14, v3

    move v11, v8

    move-wide/from16 v1, v23

    move-wide/from16 v17, v1

    move-wide/from16 v19, v17

    :goto_1
    nop

    .line 706
    move-wide/from16 v12, v23

    move-wide/from16 v21, v12

    :goto_2
    move/from16 v3, p1

    if-ge v8, v3, :cond_d

    .line 707
    aget-object v4, p0, v8

    .line 708
    if-lez v8, :cond_2

    move-wide/from16 v27, v1

    iget-object v1, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->tileRejected:[Z

    aget-boolean v1, v1, p2

    if-eqz v1, :cond_3

    move/from16 v34, v6

    move/from16 v36, v7

    move-object v7, v0

    goto/16 :goto_9

    :cond_2
    move-wide/from16 v27, v1

    .line 709
    :cond_3
    iget-object v1, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    aget v1, v1, p2

    float-to-double v1, v1

    add-double v1, p3, v1

    move-wide/from16 v29, v1

    iget-object v1, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dy:[F

    aget v1, v1, p2

    float-to-double v1, v1

    add-double v1, p5, v1

    .line 710
    move-wide/from16 v31, v1

    int-to-double v1, v6

    sub-double v1, v29, v1

    const-wide/high16 v33, 0x4000000000000000L    # 2.0

    div-double v1, v1, v33

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v6

    move/from16 v35, v1

    int-to-double v1, v7

    sub-double v1, v31, v1

    div-double v1, v1, v33

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, v7

    .line 711
    move/from16 v33, v1

    invoke-static {v0, v4, v5, v9, v10}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->effectiveVariance(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;ID)D

    move-result-wide v1

    move/from16 v34, v6

    move/from16 v36, v7

    const-wide v6, 0x3f50c6f7a0b5ed8dL    # 0.001024

    invoke-static {v1, v2, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    .line 712
    move/from16 v6, v33

    :goto_3
    add-int/lit8 v7, v33, 0x2

    if-gt v6, v7, :cond_c

    .line 713
    if-ltz v6, :cond_a

    iget-object v7, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget v7, v7, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    if-lt v6, v7, :cond_4

    move-object v7, v0

    move-wide/from16 v37, v1

    goto/16 :goto_8

    .line 714
    :cond_4
    move-object v7, v0

    move-wide/from16 v37, v1

    int-to-double v0, v6

    sub-double v0, v0, v31

    .line 715
    if-eqz v11, :cond_5

    const-wide/high16 v39, 0x3ff0000000000000L    # 1.0

    goto :goto_4

    :cond_5
    invoke-static {v0, v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->kernel(D)D

    move-result-wide v39

    .line 716
    :goto_4
    move/from16 v2, v35

    :goto_5
    move-wide/from16 v41, v0

    add-int/lit8 v0, v35, 0x2

    if-gt v2, v0, :cond_b

    .line 717
    if-ltz v2, :cond_9

    iget-object v0, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget v0, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    if-lt v2, v0, :cond_6

    goto :goto_7

    .line 718
    :cond_6
    iget-object v0, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    invoke-virtual {v0, v2, v6, v5}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v0

    move-wide/from16 v43, v0

    iget-wide v0, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    mul-double v0, v0, v43

    .line 719
    if-lez v8, :cond_7

    .line 720
    sub-double v43, v0, v9

    .line 721
    mul-double v43, v43, v43

    div-double v43, v43, v37

    const-wide/high16 v45, 0x4039000000000000L    # 25.0

    cmpl-double v43, v43, v45

    if-lez v43, :cond_7

    goto :goto_7

    .line 723
    :cond_7
    move-wide/from16 v43, v0

    int-to-double v0, v2

    sub-double v0, v0, v29

    .line 725
    if-eqz v11, :cond_8

    .line 726
    mul-double v45, v0, v14

    mul-double v47, v41, v27

    add-double v45, v45, v47

    .line 727
    neg-double v0, v0

    mul-double v0, v0, v27

    mul-double v47, v41, v14

    add-double v0, v0, v47

    .line 728
    mul-double v45, v45, v45

    mul-double v45, v45, v19

    mul-double/2addr v0, v0

    mul-double v0, v0, v17

    add-double v0, v45, v0

    neg-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    .line 729
    goto :goto_6

    .line 730
    :cond_8
    invoke-static {v0, v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->kernel(D)D

    move-result-wide v0

    mul-double v0, v0, v39

    .line 732
    :goto_6
    mul-double v43, v43, v0

    add-double v21, v21, v43

    .line 733
    add-double/2addr v12, v0

    .line 716
    :cond_9
    :goto_7
    add-int/lit8 v2, v2, 0x2

    move-wide/from16 v0, v41

    goto :goto_5

    .line 713
    :cond_a
    move-object v7, v0

    move-wide/from16 v37, v1

    .line 712
    :cond_b
    :goto_8
    add-int/lit8 v6, v6, 0x2

    move-object v0, v7

    move-wide/from16 v1, v37

    goto/16 :goto_3

    :cond_c
    move-object v7, v0

    .line 706
    :goto_9
    add-int/lit8 v8, v8, 0x1

    move-object v0, v7

    move-wide/from16 v1, v27

    move/from16 v6, v34

    move/from16 v7, v36

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    goto/16 :goto_2

    .line 737
    :cond_d
    cmpl-double v0, v12, v23

    if-lez v0, :cond_e

    div-double v9, v21, v12

    :cond_e
    return-wide v9
.end method

.method private static refine([F[FIIIIIIID[D)V
    .locals 46

    .line 515
    move/from16 v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_8

    .line 516
    nop

    .line 517
    aget-wide v3, p11, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    const/4 v4, 0x1

    aget-wide v5, p11, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v5, v5

    .line 518
    aget-wide v6, p11, v1

    int-to-double v8, v3

    sub-double/2addr v6, v8

    aget-wide v8, p11, v4

    int-to-double v10, v5

    sub-double/2addr v8, v10

    .line 519
    const-wide v10, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    const-wide/16 v12, 0x0

    move/from16 v20, v1

    move-wide v14, v12

    move-wide/from16 v16, v14

    move-wide/from16 v18, v16

    move/from16 v1, p5

    move-wide v12, v10

    :goto_1
    move/from16 v21, v4

    move/from16 v4, p7

    if-ge v1, v4, :cond_5

    move/from16 v22, v1

    move/from16 v1, p4

    :goto_2
    move/from16 v23, v2

    move/from16 v2, p6

    if-ge v1, v2, :cond_4

    .line 520
    add-int v24, v1, v3

    add-int v25, v22, v5

    .line 521
    if-ltz v24, :cond_2

    if-ltz v25, :cond_2

    move/from16 v26, v1

    add-int/lit8 v1, v24, 0x1

    if-ge v1, v0, :cond_3

    add-int/lit8 v1, v25, 0x1

    move/from16 v0, p3

    if-lt v1, v0, :cond_0

    goto/16 :goto_3

    .line 522
    :cond_0
    mul-int v25, v25, p2

    add-int v25, v25, v24

    .line 523
    aget v1, p1, v25

    float-to-double v0, v1

    add-int/lit8 v24, v25, 0x1

    move-wide/from16 v27, v0

    aget v0, p1, v24

    float-to-double v0, v0

    add-int v25, v25, p2

    move-wide/from16 v29, v0

    aget v0, p1, v25

    float-to-double v0, v0

    add-int/lit8 v25, v25, 0x1

    move-wide/from16 v31, v0

    aget v0, p1, v25

    float-to-double v0, v0

    .line 524
    sub-double v24, v29, v27

    mul-double v33, v24, v6

    add-double v33, v27, v33

    const-wide/high16 v35, 0x3ff0000000000000L    # 1.0

    sub-double v37, v35, v8

    mul-double v33, v33, v37

    sub-double v39, v0, v31

    mul-double v41, v39, v6

    add-double v41, v31, v41

    mul-double v41, v41, v8

    add-double v33, v33, v41

    .line 525
    mul-int v41, v22, p2

    add-int v41, v41, v26

    move-wide/from16 v42, v0

    aget v0, p0, v41

    float-to-double v0, v0

    .line 526
    const-wide v44, 0x3fee666666666666L    # 0.95

    cmpl-double v41, v0, v44

    if-gez v41, :cond_3

    cmpl-double v41, v33, v44

    if-ltz v41, :cond_1

    goto :goto_3

    .line 527
    :cond_1
    mul-double v33, v33, p9

    sub-double v0, v0, v33

    .line 528
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v33

    const-wide v44, 0x3f9999999999999aL    # 0.025

    div-double v33, v33, v44

    add-double v33, v33, v35

    div-double v33, v35, v33

    .line 529
    mul-double v24, v24, v37

    mul-double v39, v39, v8

    add-double v24, v24, v39

    mul-double v24, v24, p9

    .line 530
    sub-double v27, v31, v27

    sub-double v35, v35, v6

    mul-double v27, v27, v35

    sub-double v29, v42, v29

    mul-double v29, v29, v6

    add-double v27, v27, v29

    mul-double v27, v27, p9

    .line 531
    mul-double v29, v33, v24

    mul-double v24, v24, v29

    add-double v10, v10, v24

    mul-double v33, v33, v27

    mul-double v24, v33, v27

    add-double v12, v12, v24

    mul-double v27, v27, v29

    add-double v14, v14, v27

    .line 532
    mul-double v29, v29, v0

    add-double v16, v16, v29

    mul-double v33, v33, v0

    add-double v18, v18, v33

    goto :goto_3

    .line 521
    :cond_2
    move/from16 v26, v1

    .line 519
    :cond_3
    :goto_3
    add-int v1, v26, p8

    move/from16 v0, p2

    move/from16 v2, v23

    goto/16 :goto_2

    :cond_4
    add-int v1, v22, p8

    move/from16 v0, p2

    move/from16 v4, v21

    move/from16 v2, v23

    goto/16 :goto_1

    .line 534
    :cond_5
    move/from16 v23, v2

    move/from16 v2, p6

    mul-double v0, v10, v12

    mul-double v5, v14, v14

    sub-double/2addr v0, v5

    .line 535
    const-wide v5, 0x3ddb7cdfd9d7bdbbL    # 1.0E-10

    cmpg-double v3, v0, v5

    if-gez v3, :cond_6

    goto :goto_4

    .line 536
    :cond_6
    mul-double v12, v12, v16

    mul-double v5, v14, v18

    sub-double/2addr v12, v5

    div-double/2addr v12, v0

    const-wide v5, 0x3fdccccccccccccdL    # 0.45

    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v7

    const-wide v12, -0x4023333333333333L    # -0.45

    invoke-static {v12, v13, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    .line 537
    mul-double v10, v10, v18

    mul-double v14, v14, v16

    sub-double/2addr v10, v14

    div-double/2addr v10, v0

    invoke-static {v5, v6, v10, v11}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    invoke-static {v12, v13, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    .line 538
    aget-wide v5, p11, v20

    add-double/2addr v5, v7

    aput-wide v5, p11, v20

    aget-wide v5, p11, v21

    add-double/2addr v5, v0

    aput-wide v5, p11, v21

    .line 539
    mul-double/2addr v7, v7

    mul-double/2addr v0, v0

    add-double/2addr v7, v0

    const-wide v0, 0x3f1a36e2eb1c432dL    # 1.0E-4

    cmpg-double v0, v7, v0

    if-gez v0, :cond_7

    goto :goto_4

    .line 515
    :cond_7
    add-int/lit8 v0, v23, 0x1

    move v2, v0

    move/from16 v1, v20

    move/from16 v0, p2

    goto/16 :goto_0

    .line 541
    :cond_8
    :goto_4
    return-void
.end method

.method private static register([F[FLcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;II)V
    .locals 49

    .line 402
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v13, p2

    iget-object v2, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget v2, v2, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    const/4 v3, 0x2

    div-int/2addr v2, v3

    iget-object v4, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget v4, v4, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    div-int/2addr v4, v3

    .line 403
    add-int/lit8 v5, v2, -0x2

    const/4 v6, 0x3

    div-int/2addr v5, v6

    add-int/lit8 v7, v4, -0x2

    div-int/2addr v7, v6

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/16 v7, 0x18

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 404
    neg-int v8, v5

    iget v9, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->gyroSuperX:F

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 405
    iget v9, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->gyroSuperY:F

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v17

    .line 406
    nop

    .line 407
    div-int/lit8 v9, v2, 0x4

    div-int/lit8 v10, v4, 0x4

    .line 408
    const/16 v12, 0x10

    if-lt v9, v12, :cond_0

    const/16 v3, 0xc

    if-lt v10, v3, :cond_0

    div-int/lit8 v3, v9, 0x4

    div-int/lit8 v7, v10, 0x4

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v7, 0x6

    invoke-static {v7, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 409
    :goto_0
    const-wide/high16 v33, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    if-lez v3, :cond_4

    .line 410
    invoke-static {v0, v2, v4}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->downsample4x([FII)[F

    move-result-object v18

    .line 411
    invoke-static {v1, v2, v4}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->downsample4x([FII)[F

    move-result-object v19

    .line 412
    const/16 v37, 0x4

    int-to-double v11, v9

    move/from16 v38, v6

    int-to-double v6, v10

    mul-double/2addr v11, v6

    const-wide/high16 v6, 0x4090000000000000L    # 1024.0

    div-double/2addr v11, v6

    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    double-to-int v6, v6

    const/4 v7, 0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v28

    .line 413
    div-int/lit8 v6, v9, 0x3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v22

    div-int/lit8 v6, v10, 0x3

    invoke-static {v6, v3}, Ljava/lang/Math;->min(II)I

    move-result v23

    .line 414
    nop

    .line 415
    div-int/lit8 v6, v16, 0x4

    div-int/lit8 v7, v17, 0x4

    .line 416
    neg-int v11, v3

    move v12, v11

    move-wide/from16 v20, v33

    :goto_1
    if-gt v12, v3, :cond_3

    .line 417
    move v0, v11

    move-wide/from16 v40, v20

    :goto_2
    if-gt v0, v3, :cond_2

    .line 418
    move/from16 v42, v6

    move/from16 v43, v7

    int-to-double v6, v0

    const-wide/high16 v20, 0x4010000000000000L    # 4.0

    mul-double v6, v6, v20

    move/from16 v26, v0

    iget v0, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->gyroSuperX:F

    float-to-double v0, v0

    sub-double/2addr v6, v0

    int-to-double v0, v12

    mul-double v0, v0, v20

    move-wide/from16 v20, v0

    iget v0, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->gyroSuperY:F

    float-to-double v0, v0

    sub-double v0, v20, v0

    .line 419
    sub-int v24, v9, v22

    sub-int v25, v10, v23

    move-wide/from16 v44, v0

    iget-wide v0, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    move-wide/from16 v29, v0

    move/from16 v20, v9

    move/from16 v21, v10

    move/from16 v27, v12

    invoke-static/range {v18 .. v30}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->cost([F[FIIIIIIIIID)D

    move-result-wide v0

    mul-double/2addr v6, v6

    mul-double v9, v44, v44

    add-double/2addr v6, v9

    const-wide v9, 0x3ef4f8b588e368f1L    # 2.0E-5

    mul-double/2addr v6, v9

    add-double/2addr v0, v6

    .line 421
    cmpg-double v6, v0, v40

    if-gez v6, :cond_1

    move-wide/from16 v40, v0

    move/from16 v6, v26

    move/from16 v7, v27

    goto :goto_3

    :cond_1
    move/from16 v6, v42

    move/from16 v7, v43

    .line 417
    :goto_3
    add-int/lit8 v0, v26, 0x1

    move-object/from16 v1, p1

    move/from16 v9, v20

    move/from16 v10, v21

    move/from16 v12, v27

    goto :goto_2

    .line 416
    :cond_2
    move/from16 v42, v6

    move/from16 v43, v7

    move/from16 v20, v9

    move/from16 v21, v10

    move/from16 v27, v12

    add-int/lit8 v12, v27, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v20, v40

    goto :goto_1

    .line 424
    :cond_3
    mul-int/lit8 v6, v6, 0x4

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 425
    mul-int/lit8 v7, v7, 0x4

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move/from16 v18, v0

    move/from16 v19, v1

    goto :goto_4

    .line 409
    :cond_4
    move/from16 v38, v6

    const/16 v37, 0x4

    move/from16 v18, v16

    move/from16 v19, v17

    .line 427
    :goto_4
    int-to-double v0, v2

    int-to-double v5, v4

    mul-double/2addr v0, v5

    const-wide/high16 v5, 0x40a2000000000000L    # 2304.0

    div-double/2addr v0, v5

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-int v0, v0

    const/4 v7, 0x1

    invoke-static {v7, v0}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 428
    add-int/lit8 v0, v2, -0x1

    div-int/lit8 v0, v0, 0x3

    add-int/lit8 v1, v4, -0x1

    div-int/lit8 v1, v1, 0x3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    move/from16 v5, v38

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 429
    const/4 v6, 0x0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(I)I

    move-result v9

    add-int/2addr v9, v5

    invoke-static {v3, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 430
    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(I)I

    move-result v11

    add-int/2addr v11, v5

    invoke-static {v3, v11}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v9, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 431
    nop

    .line 432
    nop

    .line 434
    add-int/lit8 v9, v17, -0x3

    move/from16 v11, v16

    move/from16 v12, v17

    :goto_5
    add-int/lit8 v5, v17, 0x3

    const-wide v20, 0x3ee4f8b588e368f1L    # 1.0E-5

    if-gt v9, v5, :cond_7

    .line 435
    add-int/lit8 v5, v16, -0x3

    move/from16 v22, v11

    move/from16 v23, v12

    :goto_6
    add-int/lit8 v11, v16, 0x3

    if-gt v5, v11, :cond_6

    .line 436
    int-to-float v11, v5

    iget v12, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->gyroSuperX:F

    sub-float/2addr v11, v12

    float-to-double v11, v11

    int-to-float v6, v9

    iget v7, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->gyroSuperY:F

    sub-float/2addr v6, v7

    float-to-double v6, v6

    .line 437
    move-wide/from16 v24, v6

    sub-int v6, v2, v8

    sub-int v7, v4, v3

    move-wide/from16 v26, v11

    iget-wide v11, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    move v14, v5

    move v5, v3

    move v3, v4

    move v4, v8

    move v8, v14

    const/4 v14, 0x2

    const/16 v36, 0x10

    move v15, v0

    move/from16 v46, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->cost([F[FIIIIIIIIID)D

    move-result-wide v6

    mul-double v11, v26, v26

    mul-double v0, v24, v24

    add-double/2addr v11, v0

    mul-double v11, v11, v20

    add-double/2addr v6, v11

    .line 439
    cmpg-double v0, v6, v33

    if-gez v0, :cond_5

    move-wide/from16 v33, v6

    move/from16 v22, v8

    move/from16 v23, v9

    .line 435
    :cond_5
    add-int/lit8 v0, v8, 0x1

    move v8, v4

    move/from16 v1, v46

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/16 v37, 0x4

    move v4, v3

    move v3, v5

    move v5, v0

    move v0, v15

    goto :goto_6

    .line 434
    :cond_6
    move v15, v0

    move/from16 v46, v1

    move v5, v3

    move v3, v4

    move v4, v8

    const/4 v14, 0x2

    const/16 v36, 0x10

    add-int/lit8 v9, v9, 0x1

    move/from16 v11, v22

    move/from16 v12, v23

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/16 v37, 0x4

    move v4, v3

    move v3, v5

    const/4 v5, 0x3

    goto :goto_5

    .line 442
    :cond_7
    move v15, v0

    move/from16 v46, v1

    move v5, v3

    move v3, v4

    move v4, v8

    const/4 v14, 0x2

    const/16 v36, 0x10

    .line 443
    sub-int v0, v18, v16

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    if-gt v0, v14, :cond_9

    sub-int v0, v19, v17

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le v0, v14, :cond_8

    goto :goto_7

    :cond_8
    const/4 v15, 0x3

    move v0, v12

    move v12, v11

    goto/16 :goto_a

    .line 444
    :cond_9
    :goto_7
    const/4 v0, 0x0

    invoke-static {v0, v15}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->abs(I)I

    move-result v8

    const/4 v15, 0x3

    add-int/2addr v8, v15

    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 445
    move/from16 v8, v46

    invoke-static {v0, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->abs(I)I

    move-result v0

    add-int/2addr v0, v15

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 446
    iget-wide v8, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    const-wide v16, 0x3f60624dd2f1a9fcL    # 0.002

    mul-double v16, v16, v8

    .line 447
    add-int/lit8 v8, v19, -0x3

    move v9, v8

    move v8, v4

    :goto_8
    add-int/lit8 v4, v19, 0x3

    if-gt v9, v4, :cond_c

    .line 448
    add-int/lit8 v4, v18, -0x3

    move/from16 v22, v5

    move/from16 v23, v8

    move/from16 v24, v11

    move/from16 v25, v12

    move v8, v4

    :goto_9
    add-int/lit8 v4, v18, 0x3

    if-gt v8, v4, :cond_b

    .line 449
    int-to-float v4, v8

    iget v5, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->gyroSuperX:F

    sub-float/2addr v4, v5

    float-to-double v4, v4

    int-to-float v11, v9

    iget v12, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->gyroSuperY:F

    sub-float/2addr v11, v12

    float-to-double v11, v11

    .line 450
    move-wide/from16 v26, v6

    sub-int v6, v2, v1

    sub-int v7, v3, v0

    move-wide/from16 v28, v11

    iget-wide v11, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    move-wide/from16 v26, v4

    move v5, v0

    move v4, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->cost([F[FIIIIIIIIID)D

    move-result-wide v6

    move v0, v5

    mul-double v11, v26, v26

    mul-double v26, v28, v28

    add-double v11, v11, v26

    mul-double v11, v11, v20

    add-double/2addr v6, v11

    .line 452
    add-double v11, v6, v16

    cmpg-double v1, v11, v33

    if-gez v1, :cond_a

    .line 453
    nop

    .line 454
    move/from16 v22, v0

    move/from16 v23, v4

    move-wide/from16 v33, v6

    move/from16 v24, v8

    move/from16 v25, v9

    .line 448
    :cond_a
    add-int/lit8 v8, v8, 0x1

    move v1, v4

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    goto :goto_9

    .line 447
    :cond_b
    move v4, v1

    add-int/lit8 v9, v9, 0x1

    move/from16 v5, v22

    move/from16 v8, v23

    move/from16 v11, v24

    move/from16 v12, v25

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    goto :goto_8

    :cond_c
    move v4, v8

    move v0, v12

    move v12, v11

    .line 459
    :goto_a
    int-to-double v6, v12

    int-to-double v8, v0

    new-array v11, v14, [D

    const/16 v35, 0x0

    aput-wide v6, v11, v35

    const/16 v39, 0x1

    aput-wide v8, v11, v39

    .line 460
    sub-int v6, v2, v4

    sub-int v7, v3, v5

    move v8, v10

    iget-wide v9, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    move-object/from16 v1, p1

    move/from16 v16, v0

    move/from16 v14, v39

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v11}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->refine([F[FIIIIIIID[D)V

    .line 461
    move-object/from16 v17, v11

    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static/range {v16 .. v16}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr v0, v14

    const/16 v1, 0x18

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v15, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 462
    const/4 v1, 0x2

    new-array v4, v1, [D

    .line 463
    nop

    .line 464
    iget-wide v5, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    const-wide v9, 0x3fa70a3d70a3d70aL    # 0.045

    mul-double v18, v5, v9

    .line 465
    const/4 v1, 0x0

    const/16 v20, 0x0

    :goto_b
    iget-object v5, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    array-length v5, v5

    const/4 v6, 0x5

    if-ge v1, v5, :cond_14

    .line 466
    rem-int v5, v1, p3

    mul-int/lit8 v5, v5, 0x10

    const/16 v31, 0x2

    div-int/lit8 v5, v5, 0x2

    div-int v9, v1, p3

    mul-int/lit8 v9, v9, 0x10

    div-int/lit8 v9, v9, 0x2

    .line 467
    add-int/lit8 v10, v5, -0x3

    const/4 v11, 0x0

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    add-int/lit8 v7, v9, -0x3

    invoke-static {v11, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 468
    add-int/lit8 v5, v5, 0x8

    add-int/2addr v5, v15

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/lit8 v9, v9, 0x8

    add-int/2addr v9, v15

    invoke-static {v3, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 469
    aget-wide v21, v17, v11

    aput-wide v21, v4, v11

    aget-wide v21, v17, v14

    aput-wide v21, v4, v14

    .line 470
    nop

    .line 472
    move/from16 v9, p4

    if-eq v9, v6, :cond_12

    .line 473
    move-object v11, v4

    move v4, v10

    const/4 v10, 0x1

    move/from16 v21, v5

    move v5, v7

    move v7, v8

    move-object v6, v11

    move v8, v12

    iget-wide v11, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    move/from16 v39, v14

    move/from16 v38, v15

    move/from16 v9, v16

    move v14, v0

    move-object/from16 v16, v6

    move/from16 v6, v21

    move-object/from16 v0, p0

    move/from16 v21, v1

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->cost([F[FIIIIIIIIID)D

    move-result-wide v22

    .line 474
    nop

    .line 475
    nop

    .line 476
    neg-int v0, v14

    add-int/lit8 v1, v9, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v12, v8

    move v10, v9

    move-wide/from16 v24, v22

    move v9, v1

    move v1, v10

    :goto_c
    add-int/lit8 v11, v10, 0x1

    invoke-static {v14, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    if-gt v9, v11, :cond_f

    .line 477
    add-int/lit8 v11, v8, -0x1

    invoke-static {v0, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    move-wide/from16 v26, v24

    move/from16 v24, v1

    move/from16 v25, v12

    :goto_d
    add-int/lit8 v12, v8, 0x1

    invoke-static {v14, v12}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-gt v11, v1, :cond_e

    .line 478
    move v12, v10

    const/4 v10, 0x1

    move/from16 v28, v8

    move v8, v11

    move v1, v12

    iget-wide v11, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    move v15, v1

    move/from16 v29, v14

    move/from16 v14, v28

    move-object/from16 v1, p1

    move/from16 v28, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->cost([F[FIIIIIIIIID)D

    move-result-wide v10

    iget-wide v0, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    .line 479
    move/from16 v30, v8

    move v12, v9

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide v32, 0x3f70624dd2f1a9fcL    # 0.004

    mul-double v0, v0, v32

    sub-int v32, v30, v14

    invoke-static/range {v32 .. v32}, Ljava/lang/Math;->abs(I)I

    move-result v32

    sub-int v33, v12, v15

    invoke-static/range {v33 .. v33}, Ljava/lang/Math;->abs(I)I

    move-result v33

    add-int v8, v32, v33

    int-to-double v8, v8

    mul-double/2addr v0, v8

    add-double/2addr v10, v0

    .line 480
    cmpg-double v0, v10, v26

    if-gez v0, :cond_d

    move-wide/from16 v26, v10

    move/from16 v24, v12

    move/from16 v25, v30

    .line 477
    :cond_d
    add-int/lit8 v11, v30, 0x1

    move v9, v12

    move v8, v14

    move v10, v15

    move/from16 v0, v28

    move/from16 v14, v29

    goto :goto_d

    .line 476
    :cond_e
    move/from16 v28, v0

    move v12, v9

    move v15, v10

    move/from16 v29, v14

    move v14, v8

    add-int/lit8 v9, v12, 0x1

    move/from16 v1, v24

    move/from16 v12, v25

    move-wide/from16 v24, v26

    move/from16 v14, v29

    goto :goto_c

    .line 482
    :cond_f
    move v15, v10

    move/from16 v29, v14

    move v14, v8

    if-ne v12, v14, :cond_11

    if-eq v1, v15, :cond_10

    goto :goto_e

    .line 488
    :cond_10
    const-wide/high16 v47, 0x3ff0000000000000L    # 1.0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto :goto_f

    .line 483
    :cond_11
    :goto_e
    int-to-double v8, v12

    const/16 v35, 0x0

    aput-wide v8, v16, v35

    int-to-double v0, v1

    aput-wide v0, v16, v39

    .line 484
    const/4 v8, 0x1

    iget-wide v9, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    const-wide/high16 v47, 0x3ff0000000000000L    # 1.0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v11, v16

    invoke-static/range {v0 .. v11}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->refine([F[FIIIIIIID[D)V

    .line 485
    aget-wide v0, v16, v35

    .line 486
    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    double-to-int v8, v0

    aget-wide v0, v16, v39

    invoke-static {v0, v1}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    double-to-int v9, v0

    iget-wide v11, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    .line 485
    const/4 v10, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->cost([F[FIIIIIIIIID)D

    move-result-wide v22

    .line 490
    :goto_f
    cmpl-double v4, v22, v18

    if-lez v4, :cond_13

    .line 491
    iget-object v4, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->tileRejected:[Z

    aput-boolean v39, v4, v21

    .line 492
    add-int/lit8 v20, v20, 0x1

    goto :goto_10

    .line 472
    :cond_12
    move/from16 v29, v0

    move/from16 v21, v1

    move/from16 v39, v14

    move/from16 v38, v15

    move/from16 v15, v16

    const-wide/high16 v47, 0x3ff0000000000000L    # 1.0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v16, v4

    move v14, v12

    .line 495
    :cond_13
    :goto_10
    iget-object v4, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    const/16 v35, 0x0

    aget-wide v5, v16, v35

    invoke-static {v5, v6}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->displacement(D)F

    move-result v5

    aput v5, v4, v21

    .line 496
    iget-object v4, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dy:[F

    aget-wide v5, v16, v39

    invoke-static {v5, v6}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->displacement(D)F

    move-result v5

    aput v5, v4, v21

    .line 465
    add-int/lit8 v4, v21, 0x1

    move v1, v4

    move v12, v14

    move-object/from16 v4, v16

    move/from16 v0, v29

    move/from16 v14, v39

    move-wide/from16 v7, v47

    move/from16 v16, v15

    move/from16 v15, v38

    goto/16 :goto_b

    .line 498
    :cond_14
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v39, v14

    move/from16 v38, v15

    move/from16 v15, p4

    if-eq v15, v6, :cond_15

    const/4 v2, 0x4

    if-eq v15, v2, :cond_15

    iget-object v2, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    array-length v2, v2

    if-lez v2, :cond_15

    mul-int/lit8 v2, v20, 0xa

    iget-object v3, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    array-length v3, v3

    mul-int/lit8 v3, v3, 0x3

    if-le v2, v3, :cond_15

    .line 500
    move/from16 v7, v39

    iput-boolean v7, v13, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->frameRejected:Z

    goto :goto_11

    .line 498
    :cond_15
    move/from16 v7, v39

    .line 502
    :goto_11
    if-eq v15, v7, :cond_16

    const/4 v14, 0x2

    if-eq v15, v14, :cond_16

    move/from16 v5, v38

    if-ne v15, v5, :cond_17

    .line 503
    :cond_16
    move/from16 v14, p3

    invoke-static {v13, v0, v1, v14}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->estimateNoise(Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;[F[FI)V

    .line 505
    :cond_17
    return-void
.end method

.method private static registrationBand([FI)V
    .locals 6

    .line 566
    array-length v0, p0

    div-int/2addr v0, p1

    .line 567
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_2

    .line 568
    move v3, v1

    :goto_1
    if-ge v3, v0, :cond_0

    mul-int v4, v3, p1

    const/4 v5, 0x1

    invoke-static {p0, v4, v5, p1}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->blurLine([FIII)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 569
    :cond_0
    move v3, v1

    :goto_2
    if-ge v3, p1, :cond_1

    invoke-static {p0, v3, p1, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->blurLine([FIII)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 567
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 571
    :cond_2
    return-void
.end method

.method private static sample(Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;DDI)D
    .locals 18

    .line 602
    move-object/from16 v0, p0

    move/from16 v1, p5

    and-int/lit8 v2, v1, 0x1

    shr-int/lit8 v3, v1, 0x1

    .line 603
    iget v4, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    add-int/lit8 v4, v4, -0x1

    iget v5, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    add-int/lit8 v5, v5, -0x1

    sub-int/2addr v5, v2

    and-int/lit8 v5, v5, 0x1

    sub-int/2addr v4, v5

    .line 604
    sub-int v5, v4, v2

    div-int/lit8 v5, v5, 0x2

    int-to-double v5, v5

    int-to-double v7, v2

    sub-double v7, p1, v7

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    div-double/2addr v7, v9

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    const-wide/16 v7, 0x0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    iget v11, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    div-int/lit8 v11, v11, 0x2

    add-int/lit8 v11, v11, -0x1

    int-to-double v11, v11

    int-to-double v13, v3

    sub-double v13, p3, v13

    div-double/2addr v13, v9

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    .line 605
    double-to-int v9, v5

    double-to-int v10, v7

    mul-int/lit8 v11, v9, 0x2

    add-int/2addr v11, v2

    mul-int/lit8 v2, v10, 0x2

    add-int/2addr v2, v3

    .line 606
    add-int/lit8 v12, v11, 0x2

    invoke-static {v12, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/lit8 v12, v2, 0x2

    iget v13, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    add-int/lit8 v13, v13, -0x2

    add-int/2addr v13, v3

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 607
    int-to-double v12, v9

    sub-double/2addr v5, v12

    int-to-double v9, v10

    sub-double/2addr v7, v9

    .line 608
    invoke-virtual {v0, v11, v2, v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v9

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    sub-double v14, v12, v5

    mul-double/2addr v9, v14

    invoke-virtual {v0, v4, v2, v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v16

    mul-double v16, v16, v5

    add-double v9, v9, v16

    .line 609
    invoke-virtual {v0, v11, v3, v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v16

    mul-double v16, v16, v14

    invoke-virtual {v0, v4, v3, v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v0

    mul-double/2addr v0, v5

    add-double v16, v16, v0

    .line 610
    sub-double/2addr v12, v7

    mul-double/2addr v9, v12

    mul-double v16, v16, v7

    add-double v9, v9, v16

    return-wide v9
.end method

.method private static sharpness(Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;I)V
    .locals 17

    .line 584
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->f:Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    .line 585
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    iget-object v4, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    array-length v4, v4

    if-ge v3, v4, :cond_3

    .line 586
    rem-int v4, v3, p1

    mul-int/lit8 v4, v4, 0x10

    iget-object v5, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dx:[F

    aget v5, v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v4, v5

    div-int v5, v3, p1

    mul-int/lit8 v5, v5, 0x10

    iget-object v6, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->dy:[F

    aget v6, v6, v3

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/2addr v5, v6

    .line 587
    nop

    .line 588
    nop

    .line 589
    const/4 v6, 0x2

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v7

    const-wide/16 v8, 0x0

    move v10, v2

    :goto_1
    iget v11, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    sub-int/2addr v11, v6

    add-int/lit8 v12, v5, 0x10

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    if-ge v7, v11, :cond_1

    .line 590
    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v11

    :goto_2
    iget v12, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    sub-int/2addr v12, v6

    add-int/lit8 v13, v4, 0x10

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-ge v11, v12, :cond_0

    .line 591
    and-int/lit8 v12, v7, 0x1

    mul-int/2addr v12, v6

    and-int/lit8 v13, v11, 0x1

    add-int/2addr v12, v13

    .line 592
    const-wide/high16 v13, 0x4010000000000000L    # 4.0

    invoke-virtual {v1, v11, v7, v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v15

    mul-double/2addr v15, v13

    add-int/lit8 v13, v11, -0x2

    invoke-virtual {v1, v13, v7, v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v13

    sub-double/2addr v15, v13

    add-int/lit8 v13, v11, 0x2

    invoke-virtual {v1, v13, v7, v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v13

    sub-double/2addr v15, v13

    add-int/lit8 v13, v7, -0x2

    .line 593
    invoke-virtual {v1, v11, v13, v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v13

    sub-double/2addr v15, v13

    add-int/lit8 v13, v7, 0x2

    invoke-virtual {v1, v11, v13, v12}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->linear(III)D

    move-result-wide v12

    sub-double/2addr v15, v12

    .line 592
    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    add-double/2addr v8, v12

    .line 594
    add-int/lit8 v10, v10, 0x1

    .line 590
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 589
    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 596
    :cond_1
    iget-object v4, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->sharpness:[F

    if-nez v10, :cond_2

    const/4 v5, 0x0

    goto :goto_3

    :cond_2
    iget-wide v5, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Aligned;->scale:D

    mul-double/2addr v5, v8

    int-to-double v7, v10

    div-double/2addr v5, v7

    double-to-float v5, v5

    :goto_3
    aput v5, v4, v3

    .line 585
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 598
    :cond_3
    return-void
.end method


# virtual methods
.method public declared-synchronized addFrame(Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;)V
    .locals 14

    monitor-enter p0

    .line 176
    if-eqz p1, :cond_8

    :try_start_0
    iget-object v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->raw:[I

    if-eqz v0, :cond_8

    .line 177
    iget v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->ring:[Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 178
    iget v1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    iget v2, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->width:I

    iget v3, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->height:I

    invoke-static {v1, v2, v3, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->estimatedPeakBytes(IIII)J

    move-result-wide v0

    .line 179
    iget v2, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->width:I

    int-to-long v2, v2

    iget v4, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->height:I

    int-to-long v4, v4

    mul-long/2addr v2, v4

    .line 180
    iget v4, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mode:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_0

    const-wide/16 v6, 0x1a4

    goto :goto_0

    :cond_0
    const-wide/16 v6, 0x140

    :goto_0
    const-wide/32 v8, 0x100000

    mul-long/2addr v6, v8

    .line 181
    cmp-long v0, v0, v6

    if-gtz v0, :cond_7

    iget v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    int-to-long v0, v0

    const-wide/16 v10, 0x2

    mul-long/2addr v0, v10

    add-long/2addr v0, v10

    mul-long/2addr v0, v2

    iget-object v4, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->raw:[I

    array-length v4, v4

    int-to-long v10, v4

    const-wide/16 v12, 0x4

    mul-long/2addr v10, v12

    add-long/2addr v0, v10

    add-long/2addr v0, v8

    cmp-long v0, v0, v6

    if-gtz v0, :cond_7

    .line 183
    iget-object v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->raw:[I

    array-length v0, v0

    int-to-long v0, v0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_6

    iget-object v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->blackLevel4:[F

    if-eqz v0, :cond_6

    iget-object v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->blackLevel4:[F

    array-length v0, v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_6

    iget v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->cfaPattern:I

    if-ltz v0, :cond_6

    iget v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->cfaPattern:I

    if-gt v0, v5, :cond_6

    iget v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->whiteLevel:F

    .line 185
    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_6

    iget v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->whiteLevel:F

    const v1, 0x477fff00    # 65535.0f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_6

    iget-wide v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->timestampNs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_6

    iget-wide v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->exposureNs:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_6

    iget v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->iso:I

    if-lez v0, :cond_6

    iget v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->focalLengthPx:F

    .line 186
    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_6

    iget v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->gyroExcursionRad:F

    .line 187
    invoke-static {v0}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v0

    if-nez v0, :cond_6

    iget v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->gyroExcursionRad:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_6

    .line 189
    iget-object v0, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->blackLevel4:[F

    array-length v2, v0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_2

    aget v4, v0, v3

    .line 190
    invoke-static {v4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_1

    cmpg-float v5, v4, v1

    if-ltz v5, :cond_1

    iget v5, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->whiteLevel:F

    sub-float/2addr v5, v4

    const/high16 v4, 0x3f800000    # 1.0f

    cmpg-float v4, v5, v4

    if-ltz v4, :cond_1

    .line 189
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 191
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid black/white levels"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 193
    :cond_2
    iget v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    if-lez v0, :cond_4

    .line 194
    iget v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    add-int/lit8 v0, v0, -0x1

    invoke-direct {p0, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->at(I)Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    move-result-object v0

    .line 195
    iget v1, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->w:I

    iget v2, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->width:I

    if-ne v1, v2, :cond_3

    iget v1, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->h:I

    iget v2, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->height:I

    if-ne v1, v2, :cond_3

    iget v1, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->cfa:I

    iget v2, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->cfaPattern:I

    if-ne v1, v2, :cond_3

    iget-wide v0, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;->time:J

    iget-wide v2, p1, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;->timestampNs:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_3

    goto :goto_2

    .line 196
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Incompatible geometry, CFA or capture order"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 198
    :cond_4
    :goto_2
    new-instance v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    invoke-direct {v0, p1}, Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;-><init>(Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;)V

    .line 199
    iget-object p1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->ring:[Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    iget v1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->oldest:I

    iget v2, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->ring:[Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    array-length v2, v2

    rem-int/2addr v1, v2

    aput-object v0, p1, v1

    .line 200
    iget p1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    iget-object v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->ring:[Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    array-length v0, v0

    if-ne p1, v0, :cond_5

    iget p1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->oldest:I

    add-int/lit8 p1, p1, 0x1

    iget-object v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->ring:[Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    array-length v0, v0

    rem-int/2addr p1, v0

    iput p1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->oldest:I

    goto :goto_3

    .line 201
    :cond_5
    iget p1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    :goto_3
    monitor-exit p0

    return-void

    .line 188
    :cond_6
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid RAW descriptor"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 182
    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Burst exceeds working memory cap"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 176
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Missing input"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 175
    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized clear()V
    .locals 2

    monitor-enter p0

    .line 206
    :try_start_0
    iget-object v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->ring:[Lcom/motorola/camera/custom/MultiFrameRawEngine$Frame;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I

    iput v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->oldest:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 206
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized merge()Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;
    .locals 1

    monitor-enter p0

    .line 208
    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mergeInternal(Z)Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 208
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized mergeOnCurrentGlContext()Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;
    .locals 1

    monitor-enter p0

    .line 211
    const/4 v0, 0x1

    :try_start_0
    invoke-direct {p0, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mergeInternal(Z)Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    .line 211
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized size()I
    .locals 1

    monitor-enter p0

    .line 205
    :try_start_0
    iget v0, p0, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 205
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
