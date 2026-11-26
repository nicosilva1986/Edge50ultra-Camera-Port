.class public final Lcom/motorola/camera/custom/FrontAfHelper;
.super Ljava/lang/Object;
.source "FrontAfHelper.java"


# static fields
.field public static final AF_MODE_CONTINUOUS_PICTURE:I = 0x4

.field public static final AF_STATE_FOCUSED_LOCKED:I = 0x4

.field public static final AF_STATE_PASSIVE_FOCUSED:I = 0x2

.field public static final MAX_FRONT_WAIT_FRAMES:I = 0xc

.field private static captureFrames:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applies(ZI)Z
    .locals 0

    .line 27
    if-eqz p0, :cond_0

    const/4 p0, 0x4

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static beginCapture()V
    .locals 1

    .line 45
    const/4 v0, 0x0

    sput v0, Lcom/motorola/camera/custom/FrontAfHelper;->captureFrames:I

    .line 46
    return-void
.end method

.method public static endCapture()V
    .locals 1

    .line 49
    const/4 v0, 0x0

    sput v0, Lcom/motorola/camera/custom/FrontAfHelper;->captureFrames:I

    .line 50
    return-void
.end method

.method public static frameCount()I
    .locals 1

    .line 62
    sget v0, Lcom/motorola/camera/custom/FrontAfHelper;->captureFrames:I

    return v0
.end method

.method public static noteResult(ZI)I
    .locals 0

    .line 56
    invoke-static {p0, p1}, Lcom/motorola/camera/custom/FrontAfHelper;->applies(ZI)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 57
    :cond_0
    sget p0, Lcom/motorola/camera/custom/FrontAfHelper;->captureFrames:I

    const p1, 0x7fffffff

    if-ge p0, p1, :cond_1

    sget p0, Lcom/motorola/camera/custom/FrontAfHelper;->captureFrames:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/motorola/camera/custom/FrontAfHelper;->captureFrames:I

    .line 58
    :cond_1
    sget p0, Lcom/motorola/camera/custom/FrontAfHelper;->captureFrames:I

    return p0
.end method

.method public static resolveFrontPhotoAeFpsRange([[IIIF)[I
    .locals 12

    .line 76
    const/4 v0, 0x0

    if-eqz p0, :cond_f

    array-length v1, p0

    if-nez v1, :cond_0

    goto/16 :goto_8

    .line 77
    :cond_0
    invoke-static {p3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    const/high16 v1, 0x43700000    # 240.0f

    cmpl-float p3, p3, v1

    if-ltz p3, :cond_1

    move p3, v2

    goto :goto_0

    :cond_1
    move p3, v3

    .line 78
    :goto_0
    const/16 v1, 0x1e

    if-le p2, v1, :cond_2

    move v4, v2

    goto :goto_1

    :cond_2
    move v4, v3

    .line 79
    :goto_1
    const/16 v5, 0xf

    if-eqz p3, :cond_3

    if-le p1, v5, :cond_3

    move p3, v2

    goto :goto_2

    :cond_3
    move p3, v3

    .line 80
    :goto_2
    if-nez v4, :cond_4

    if-nez p3, :cond_4

    .line 81
    return-object v0

    .line 83
    :cond_4
    nop

    .line 84
    nop

    .line 85
    nop

    .line 86
    const/4 p3, -0x1

    const/high16 v4, -0x80000000

    move v7, v3

    move v6, v4

    move v4, p3

    :goto_3
    array-length v8, p0

    if-ge v7, v8, :cond_b

    .line 87
    aget-object v8, p0, v7

    .line 88
    if-eqz v8, :cond_a

    array-length v9, v8

    const/4 v10, 0x2

    if-ge v9, v10, :cond_5

    goto :goto_6

    .line 89
    :cond_5
    aget v9, v8, v3

    .line 90
    aget v8, v8, v2

    .line 91
    if-lez v9, :cond_a

    if-lt v8, v9, :cond_a

    if-gt v8, v1, :cond_a

    const/16 v10, 0x18

    if-ge v8, v10, :cond_6

    goto :goto_6

    .line 94
    :cond_6
    nop

    .line 95
    if-ne v8, v1, :cond_7

    const/16 v10, 0x64

    goto :goto_4

    .line 96
    :cond_7
    const/16 v10, 0x32

    .line 97
    :goto_4
    const/4 v11, 0x7

    if-lt v9, v11, :cond_8

    if-gt v9, v5, :cond_8

    add-int/lit8 v11, v9, -0xa

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    rsub-int/lit8 v11, v11, 0x50

    add-int/2addr v10, v11

    goto :goto_5

    .line 98
    :cond_8
    if-ge v9, v11, :cond_9

    add-int/lit8 v11, v9, 0x1e

    add-int/2addr v10, v11

    goto :goto_5

    .line 99
    :cond_9
    add-int/lit8 v11, v9, -0xf

    rsub-int/lit8 v11, v11, 0x14

    add-int/2addr v10, v11

    .line 100
    :goto_5
    if-le v10, v6, :cond_a

    .line 101
    nop

    .line 102
    nop

    .line 103
    move v4, v8

    move p3, v9

    move v6, v10

    .line 86
    :cond_a
    :goto_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 106
    :cond_b
    if-lez p3, :cond_e

    if-gtz v4, :cond_c

    goto :goto_7

    .line 107
    :cond_c
    if-ne p3, p1, :cond_d

    if-ne v4, p2, :cond_d

    return-object v0

    .line 108
    :cond_d
    filled-new-array {p3, v4}, [I

    move-result-object p0

    return-object p0

    .line 106
    :cond_e
    :goto_7
    return-object v0

    .line 76
    :cond_f
    :goto_8
    return-object v0
.end method

.method public static shouldComplete(ZIII)Z
    .locals 1

    .line 35
    invoke-static {p0, p1}, Lcom/motorola/camera/custom/FrontAfHelper;->applies(ZI)Z

    move-result p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    .line 36
    :cond_0
    const/4 p0, 0x2

    const/4 v0, 0x1

    if-eq p2, p0, :cond_3

    const/4 p0, 0x4

    if-ne p2, p0, :cond_1

    goto :goto_0

    .line 37
    :cond_1
    const/16 p0, 0xc

    if-lt p3, p0, :cond_2

    move p1, v0

    :cond_2
    return p1

    .line 36
    :cond_3
    :goto_0
    return v0
.end method

.method public static shouldCompleteCurrent(ZII)Z
    .locals 1

    .line 41
    sget v0, Lcom/motorola/camera/custom/FrontAfHelper;->captureFrames:I

    invoke-static {p0, p1, p2, v0}, Lcom/motorola/camera/custom/FrontAfHelper;->shouldComplete(ZIII)Z

    move-result p0

    return p0
.end method
