.class public final Lcom/motorola/camera/custom/CustomImagingBridge;
.super Ljava/lang/Object;
.source "CustomImagingBridge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;,
        Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;,
        Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;,
        Lcom/motorola/camera/custom/CustomImagingBridge$StripPixelProcessor;,
        Lcom/motorola/camera/custom/CustomImagingBridge$DaemonThreadFactory;
    }
.end annotation


# static fields
.field private static final BOKEH_DISPLAY_NAMES:[Ljava/lang/String;

.field public static final BOKEH_STYLE:Ljava/lang/String; = "com.motorola.camera.bokeh_style"

.field private static final HTP_RPC_AVAILABLE:Z

.field private static final JPEG_GRADING:Ljava/util/concurrent/Semaphore;

.field private static final JPEG_SAVE_QUALITY:I = 0x62

.field private static final KEY_ENABLE_AUTO_HDR:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.EnableAutoHDR"

.field private static final KEY_ENABLE_ISZ:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.EnableInsensorZoom"

.field private static final KEY_ENABLE_MCTF_WITH_REF:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.enableMCTFwithReferenceFrame"

.field private static final KEY_ENABLE_MFHDR:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.EnableMFHDR"

.field private static final KEY_ENABLE_MFNR_AIDE:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.enableMFNRAIDEMode"

.field private static final KEY_ENABLE_QHDR:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.EnableQHDR"

.field private static final KEY_ENABLE_QLL:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.enableQLL"

.field private static final KEY_ENABLE_SHDR:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.EnableSHDR"

.field private static final KEY_ENABLE_SNAPSHOT_ISZ:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.EnableSnapshotOnlyInsensorZoom"

.field private static final KEY_ENABLE_VSR:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.EnableVSR"

.field private static final KEY_ENABLE_XCFA:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.EnableXCFAOptimization"

.field private static final KEY_HDR_MODE:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.HDRMode"

.field private static final KEY_HDR_MODE_PREF:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.HDRModePreference"

.field private static final KEY_IS_MFNR_NIGHT:Ljava/lang/String; = "com.lenovo.moto.extension.is_mfnr_night"

.field private static final KEY_SAT_FALLBACK_T2W:Ljava/lang/String; = "com.lenovo.moto.SATFallback.T2W"

.field private static final KEY_SNAPSHOT_HDR_MODE:Ljava/lang/String; = "org.codeaurora.qcamera3.sessionParameters.SnapshotHDRMode"

.field private static final KNOWN_SESSION_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOOK_DISPLAY_NAMES:[Ljava/lang/String;

.field public static final LOOK_INTENSITY:Ljava/lang/String; = "com.motorola.camera.look_intensity"

.field public static final LOOK_PRESET:Ljava/lang/String; = "com.motorola.camera.look_preset"

.field private static final LUT_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final MAX_BAYER_PIXELS:I = 0x1312d00

.field private static final MAX_SHOT_CACHE:I = 0x200

.field private static final MOD_VERSION:Ljava/lang/String; = "2.1.1"

.field public static final PREF_KEY:Ljava/lang/String; = "com.motorola.camera.post_processing_profile"

.field private static final PROFILE_LABELS:[Ljava/lang/CharSequence;

.field private static final PROFILE_VALUES:[Ljava/lang/CharSequence;

.field private static final RAW_EXPORT_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final RAW_EXPORT_SERIAL_LOCK:Ljava/lang/Object;

.field private static final RECORD_DECISIONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/motorola/camera/fsm/camera/record/CaptureRecord;",
            "Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;",
            ">;"
        }
    .end annotation
.end field

.field private static final REQ_KEY_CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCharacteristics;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final SES_KEY_CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CameraCharacteristics;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final SHOT_CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;",
            ">;"
        }
    .end annotation
.end field

.field private static final STRIP_HEIGHT:I = 0x200

.field private static final TAG:Ljava/lang/String; = "CustomImagingBridge"

.field private static final TELEMETRY_COMPASS_CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;",
            ">;"
        }
    .end annotation
.end field

.field private static final TELEMETRY_NOTE_CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile application:Landroid/content/Context;

.field private static cachedLook:Lcom/motorola/camera/custom/LookFilterEngine;

.field private static volatile lastDevelopUsedGpu:Z

.field private static volatile lastTelemetryCameraId:Ljava/lang/String;

.field private static volatile lastTelemetryFront:Z

.field private static loadedLook:I


# direct methods
.method static constructor <clinit>()V
    .locals 18

    .line 92
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    .line 140
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->checkAdspRpcReadable()Z

    move-result v0

    sput-boolean v0, Lcom/motorola/camera/custom/CustomImagingBridge;->HTP_RPC_AVAILABLE:Z

    .line 158
    nop

    .line 159
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const/4 v2, 0x2

    div-int/2addr v0, v2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v3, 0x4

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-instance v4, Lcom/motorola/camera/custom/CustomImagingBridge$DaemonThreadFactory;

    const-string v5, "CustomLutWorker"

    invoke-direct {v4, v5}, Lcom/motorola/camera/custom/CustomImagingBridge$DaemonThreadFactory;-><init>(Ljava/lang/String;)V

    .line 158
    invoke-static {v0, v4}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->LUT_POOL:Ljava/util/concurrent/ExecutorService;

    .line 161
    new-instance v4, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v9, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v10, Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-direct {v10, v2}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v11, Lcom/motorola/camera/custom/CustomImagingBridge$DaemonThreadFactory;

    const-string v0, "CleanBayerWorker"

    invoke-direct {v11, v0}, Lcom/motorola/camera/custom/CustomImagingBridge$DaemonThreadFactory;-><init>(Ljava/lang/String;)V

    new-instance v12, Ljava/util/concurrent/ThreadPoolExecutor$CallerRunsPolicy;

    invoke-direct {v12}, Ljava/util/concurrent/ThreadPoolExecutor$CallerRunsPolicy;-><init>()V

    const/4 v5, 0x1

    const/4 v6, 0x1

    const-wide/16 v7, 0x0

    invoke-direct/range {v4 .. v12}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    sput-object v4, Lcom/motorola/camera/custom/CustomImagingBridge;->RAW_EXPORT_POOL:Ljava/util/concurrent/ExecutorService;

    .line 166
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->RAW_EXPORT_SERIAL_LOCK:Ljava/lang/Object;

    .line 211
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->RECORD_DECISIONS:Ljava/util/Map;

    .line 212
    new-instance v0, Lcom/motorola/camera/custom/CustomImagingBridge$1;

    const/16 v4, 0x40

    const/high16 v5, 0x3f400000    # 0.75f

    invoke-direct {v0, v4, v5, v1}, Lcom/motorola/camera/custom/CustomImagingBridge$1;-><init>(IFZ)V

    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->SHOT_CACHE:Ljava/util/Map;

    .line 219
    const/16 v0, 0x8

    new-array v4, v0, [Ljava/lang/CharSequence;

    const-string v6, "Auto (W/O Stock \u00b7 Clean HAL + LTM)"

    const/4 v7, 0x0

    aput-object v6, v4, v7

    const-string v6, "Auto (W/ Stock \u00b7 Native SuperRes/ISP)"

    aput-object v6, v4, v1

    const-string v6, "Natural ZSL (NR ZSL / Edge ZSL)"

    aput-object v6, v4, v2

    const-string v6, "Minimal ISP (NR Minimal / Edge Off)"

    const/4 v8, 0x3

    aput-object v6, v4, v8

    const-string v6, "Detail HDR (RAW HDR / Low Halo)"

    aput-object v6, v4, v3

    const-string v6, "Pure ISP (MFNR Off / NR Off)"

    const/4 v9, 0x5

    aput-object v6, v4, v9

    const-string v6, "Clean RAW Bayer (DNG -> Clean JPG)"

    const/4 v10, 0x6

    aput-object v6, v4, v10

    const-string v6, "Disable Post Processing (MCF Off / Direct HAL)"

    const/4 v11, 0x7

    aput-object v6, v4, v11

    sput-object v4, Lcom/motorola/camera/custom/CustomImagingBridge;->PROFILE_LABELS:[Ljava/lang/CharSequence;

    .line 230
    const/16 v4, 0xe

    new-array v6, v4, [Ljava/lang/String;

    const-string v12, "Original"

    aput-object v12, v6, v7

    const-string v12, "Leica Authentic"

    aput-object v12, v6, v1

    const-string v12, "Leica Vibrant"

    aput-object v12, v6, v2

    const-string v12, "Leica B&W HC"

    aput-object v12, v6, v8

    const-string v12, "Zeiss Natural"

    aput-object v12, v6, v3

    const-string v12, "Zeiss T* Textured"

    aput-object v12, v6, v9

    const-string v12, "Google HDR+"

    aput-object v12, v6, v10

    const-string v12, "Black Pro-Mist 1/4"

    aput-object v12, v6, v11

    const-string v12, "CineStill 800T"

    aput-object v12, v6, v0

    const-string v12, "Fujifilm Classic Chrome"

    const/16 v13, 0x9

    aput-object v12, v6, v13

    const-string v12, "Fujifilm Nostalgic Neg."

    const/16 v14, 0xa

    aput-object v12, v6, v14

    const-string v12, "Kodak Portra 400"

    const/16 v15, 0xb

    aput-object v12, v6, v15

    const-string v12, "Ricoh GR Positive"

    const/16 v16, 0xc

    aput-object v12, v6, v16

    const-string v12, "Y2K CCD"

    const/16 v17, 0xd

    aput-object v12, v6, v17

    sput-object v6, Lcom/motorola/camera/custom/CustomImagingBridge;->LOOK_DISPLAY_NAMES:[Ljava/lang/String;

    .line 237
    new-array v6, v10, [Ljava/lang/String;

    const-string v12, "Stock"

    aput-object v12, v6, v7

    const-string v12, "Biotar Swirl"

    aput-object v12, v6, v1

    const-string v12, "Planar"

    aput-object v12, v6, v2

    const-string v12, "Sonnar Creamy"

    aput-object v12, v6, v8

    const-string v12, "Anamorphic Oval"

    aput-object v12, v6, v3

    const-string v12, "Triangular B-Speed"

    aput-object v12, v6, v9

    sput-object v6, Lcom/motorola/camera/custom/CustomImagingBridge;->BOKEH_DISPLAY_NAMES:[Ljava/lang/String;

    .line 241
    new-array v6, v0, [Ljava/lang/CharSequence;

    const-string v12, "0"

    aput-object v12, v6, v7

    const-string v12, "10"

    aput-object v12, v6, v1

    const-string v12, "1"

    aput-object v12, v6, v2

    const-string v12, "2"

    aput-object v12, v6, v8

    const-string v12, "3"

    aput-object v12, v6, v3

    const-string v12, "4"

    aput-object v12, v6, v9

    const-string v12, "8"

    aput-object v12, v6, v10

    const-string v12, "9"

    aput-object v12, v6, v11

    sput-object v6, Lcom/motorola/camera/custom/CustomImagingBridge;->PROFILE_VALUES:[Ljava/lang/CharSequence;

    .line 536
    new-instance v6, Ljava/util/HashSet;

    new-array v4, v4, [Ljava/lang/String;

    const-string v12, "org.codeaurora.qcamera3.sessionParameters.EnableInsensorZoom"

    aput-object v12, v4, v7

    const-string v7, "org.codeaurora.qcamera3.sessionParameters.EnableSnapshotOnlyInsensorZoom"

    aput-object v7, v4, v1

    const-string v7, "org.codeaurora.qcamera3.sessionParameters.EnableXCFAOptimization"

    aput-object v7, v4, v2

    const-string v2, "org.codeaurora.qcamera3.sessionParameters.enableMFNRAIDEMode"

    aput-object v2, v4, v8

    const-string v2, "org.codeaurora.qcamera3.sessionParameters.enableMCTFwithReferenceFrame"

    aput-object v2, v4, v3

    const-string v2, "org.codeaurora.qcamera3.sessionParameters.EnableVSR"

    aput-object v2, v4, v9

    const-string v2, "org.codeaurora.qcamera3.sessionParameters.EnableAutoHDR"

    aput-object v2, v4, v10

    const-string v2, "org.codeaurora.qcamera3.sessionParameters.EnableMFHDR"

    aput-object v2, v4, v11

    const-string v2, "org.codeaurora.qcamera3.sessionParameters.EnableSHDR"

    aput-object v2, v4, v0

    const-string v0, "org.codeaurora.qcamera3.sessionParameters.EnableQHDR"

    aput-object v0, v4, v13

    const-string v0, "org.codeaurora.qcamera3.sessionParameters.HDRMode"

    aput-object v0, v4, v14

    const-string v0, "org.codeaurora.qcamera3.sessionParameters.HDRModePreference"

    aput-object v0, v4, v15

    const-string v0, "org.codeaurora.qcamera3.sessionParameters.enableQLL"

    aput-object v0, v4, v16

    const-string v0, "com.lenovo.moto.SATFallback.T2W"

    aput-object v0, v4, v17

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v6}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->KNOWN_SESSION_KEYS:Ljava/util/Set;

    .line 553
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 554
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->REQ_KEY_CACHE:Ljava/util/Map;

    .line 555
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 556
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->SES_KEY_CACHE:Ljava/util/Map;

    .line 2571
    new-instance v0, Lcom/motorola/camera/custom/CustomImagingBridge$5;

    const/16 v2, 0x10

    invoke-direct {v0, v2, v5, v1}, Lcom/motorola/camera/custom/CustomImagingBridge$5;-><init>(IFZ)V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->TELEMETRY_NOTE_CACHE:Ljava/util/Map;

    .line 2643
    new-instance v0, Lcom/motorola/camera/custom/CustomImagingBridge$6;

    invoke-direct {v0, v2, v5, v1}, Lcom/motorola/camera/custom/CustomImagingBridge$6;-><init>(IFZ)V

    .line 2644
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->TELEMETRY_COMPASS_CACHE:Ljava/util/Map;

    .line 2643
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static adaptGainmap(Landroid/graphics/Gainmap;II)V
    .locals 13

    .line 1242
    int-to-float p2, p2

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p2, v0

    .line 1243
    if-eqz p0, :cond_7

    const/4 v0, 0x0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    goto/16 :goto_5

    .line 1244
    :cond_0
    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v0, :cond_3

    .line 1245
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getGainmapContents()Landroid/graphics/Bitmap;

    move-result-object v4

    .line 1246
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    .line 1247
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p1

    sget-object v0, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    if-eq p1, v0, :cond_2

    int-to-long v5, v7

    int-to-long v8, v11

    mul-long/2addr v5, v8

    const-wide/32 v8, 0x3d0900

    cmp-long p1, v5, v8

    if-gtz p1, :cond_2

    .line 1248
    mul-int p1, v7, v11

    new-array v5, p1, [I

    .line 1249
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move v10, v7

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1250
    move v0, v2

    :goto_0
    if-ge v0, p1, :cond_1

    .line 1251
    aget v4, v5, v0

    ushr-int/lit8 v6, v4, 0x10

    and-int/lit16 v6, v6, 0xff

    ushr-int/lit8 v8, v4, 0x8

    and-int/lit16 v8, v8, 0xff

    and-int/lit16 v9, v4, 0xff

    .line 1252
    int-to-float v6, v6

    const v10, 0x3e59b3d0    # 0.2126f

    mul-float/2addr v10, v6

    int-to-float v8, v8

    const v12, 0x3f371759    # 0.7152f

    mul-float/2addr v12, v8

    add-float/2addr v10, v12

    int-to-float v9, v9

    const v12, 0x3d93dd98    # 0.0722f

    mul-float/2addr v12, v9

    add-float/2addr v10, v12

    .line 1253
    const/high16 v12, -0x1000000

    and-int/2addr v4, v12

    sub-float v12, v10, v6

    mul-float/2addr v12, p2

    add-float/2addr v6, v12

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    shl-int/lit8 v6, v6, 0x10

    or-int/2addr v4, v6

    sub-float v6, v10, v8

    mul-float/2addr v6, p2

    add-float/2addr v8, v6

    .line 1254
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v6

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v4, v6

    sub-float/2addr v10, v9

    mul-float/2addr v10, p2

    add-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v6

    or-int/2addr v4, v6

    aput v4, v5, v0

    .line 1250
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1256
    :cond_1
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v7, v11, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/graphics/Gainmap;->setGainmapContents(Landroid/graphics/Bitmap;)V

    .line 1258
    :cond_2
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getRatioMin()[F

    move-result-object p1

    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getRatioMax()[F

    move-result-object v0

    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getGamma()[F

    move-result-object v4

    .line 1259
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getEpsilonSdr()[F

    move-result-object v5

    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getEpsilonHdr()[F

    move-result-object v6

    .line 1260
    invoke-static {p1, p2}, Lcom/motorola/camera/custom/CustomImagingBridge;->neutralize([FF)V

    invoke-static {v0, p2}, Lcom/motorola/camera/custom/CustomImagingBridge;->neutralize([FF)V

    invoke-static {v4, p2}, Lcom/motorola/camera/custom/CustomImagingBridge;->neutralize([FF)V

    .line 1261
    invoke-static {v5, p2}, Lcom/motorola/camera/custom/CustomImagingBridge;->neutralize([FF)V

    invoke-static {v6, p2}, Lcom/motorola/camera/custom/CustomImagingBridge;->neutralize([FF)V

    .line 1262
    aget p2, p1, v2

    aget v7, p1, v3

    aget p1, p1, v1

    invoke-virtual {p0, p2, v7, p1}, Landroid/graphics/Gainmap;->setRatioMin(FFF)V

    .line 1263
    aget p1, v0, v2

    aget p2, v0, v3

    aget v0, v0, v1

    invoke-virtual {p0, p1, p2, v0}, Landroid/graphics/Gainmap;->setRatioMax(FFF)V

    .line 1264
    aget p1, v4, v2

    aget p2, v4, v3

    aget v0, v4, v1

    invoke-virtual {p0, p1, p2, v0}, Landroid/graphics/Gainmap;->setGamma(FFF)V

    .line 1265
    aget p1, v5, v2

    aget p2, v5, v3

    aget v0, v5, v1

    invoke-virtual {p0, p1, p2, v0}, Landroid/graphics/Gainmap;->setEpsilonSdr(FFF)V

    .line 1266
    aget p1, v6, v2

    aget p2, v6, v3

    aget v0, v6, v1

    invoke-virtual {p0, p1, p2, v0}, Landroid/graphics/Gainmap;->setEpsilonHdr(FFF)V

    goto :goto_1

    .line 1267
    :cond_3
    const/4 v0, 0x6

    if-eq p1, v3, :cond_5

    if-ne p1, v0, :cond_4

    goto :goto_2

    :cond_4
    :goto_1
    goto :goto_4

    .line 1268
    :cond_5
    :goto_2
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getRatioMax()[F

    move-result-object v4

    .line 1269
    invoke-virtual {p0}, Landroid/graphics/Gainmap;->getRatioMin()[F

    move-result-object v5

    .line 1270
    const/high16 v6, 0x3f800000    # 1.0f

    if-ne p1, v0, :cond_6

    const p1, 0x3da3d70a    # 0.08f

    mul-float/2addr p2, p1

    add-float/2addr p2, v6

    goto :goto_3

    :cond_6
    const p1, 0x3e051eb8    # 0.13f

    mul-float/2addr p2, p1

    sub-float p2, v6, p2

    .line 1271
    :goto_3
    aget p1, v5, v2

    aget v0, v4, v2

    sub-float/2addr v0, v6

    mul-float/2addr v0, p2

    add-float/2addr v0, v6

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    aget v0, v5, v3

    aget v2, v4, v3

    sub-float/2addr v2, v6

    mul-float/2addr v2, p2

    add-float/2addr v2, v6

    .line 1272
    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    aget v2, v5, v1

    aget v1, v4, v1

    sub-float/2addr v1, v6

    mul-float/2addr v1, p2

    add-float/2addr v1, v6

    .line 1273
    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 1271
    invoke-virtual {p0, p1, v0, p2}, Landroid/graphics/Gainmap;->setRatioMax(FFF)V

    .line 1275
    :goto_4
    return-void

    .line 1243
    :cond_7
    :goto_5
    return-void
.end method

.method public static applyCaptureRequestOverrides(Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 1

    .line 644
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->applyCaptureRequestOverrides(Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Builder;Lcom/motorola/camera/fsm/camera/record/CaptureRecord;)V

    .line 645
    return-void
.end method

.method public static applyCaptureRequestOverrides(Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Builder;Lcom/motorola/camera/fsm/camera/record/CaptureRecord;)V
    .locals 20

    .line 649
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "com.lenovo.moto.extension.is_mfnr_night"

    if-eqz v1, :cond_27

    if-nez v0, :cond_0

    goto/16 :goto_12

    .line 651
    :cond_0
    :try_start_0
    sget-object v4, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->isActive()Z

    move-result v4

    if-nez v4, :cond_2

    .line 652
    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFrontCameraId(Ljava/lang/String;)Z

    move-result v4

    .line 653
    sput-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->lastTelemetryCameraId:Ljava/lang/String;

    .line 654
    sput-boolean v4, Lcom/motorola/camera/custom/CustomImagingBridge;->lastTelemetryFront:Z

    .line 655
    sget-object v6, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    .line 656
    if-eqz v4, :cond_1

    move-object v7, v5

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->ctwoRearTcs3408Layout()Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    move-result-object v7

    .line 655
    :goto_0
    invoke-static {v6, v0, v4, v7}, Lcom/motorola/camera/custom/TelemetryCollector;->ensureCameraActive(Landroid/content/Context;Ljava/lang/String;ZLcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)V

    .line 658
    :cond_2
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFlashExpectedSafe()Z

    move-result v4

    .line 659
    sget-object v6, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 660
    const/4 v7, 0x3

    const/4 v8, 0x1

    if-eqz v6, :cond_3

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eqz v6, :cond_3

    .line 661
    move v4, v8

    goto :goto_1

    .line 663
    :cond_3
    sget-object v6, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 664
    if-eqz v6, :cond_4

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v6, v7, :cond_4

    .line 665
    move v4, v8

    .line 668
    :cond_4
    :goto_1
    nop

    .line 669
    instance-of v6, v2, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;

    if-eqz v6, :cond_6

    .line 670
    move-object v5, v2

    check-cast v5, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;

    .line 671
    iget-object v6, v5, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mSceneMode:Lcom/motorola/camera/mcf/Mcf$SceneMode;

    .line 672
    iget-boolean v5, v5, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mIsFlash:Z

    if-eqz v5, :cond_5

    .line 673
    move-object v5, v6

    move v4, v8

    goto :goto_2

    .line 672
    :cond_5
    move-object v5, v6

    .line 677
    :cond_6
    :goto_2
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->isUiSpecialModeSafe()Z

    move-result v6

    invoke-static {v2, v5, v4, v6}, Lcom/motorola/camera/custom/CustomImagingBridge;->getOrComputeDecision(Lcom/motorola/camera/fsm/camera/record/CaptureRecord;Lcom/motorola/camera/mcf/Mcf$SceneMode;ZZ)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object v2

    .line 678
    iget-object v6, v2, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->resolved:[I

    .line 679
    aget v9, v6, v8

    .line 680
    const/4 v10, 0x2

    aget v11, v6, v10

    .line 681
    aget v7, v6, v7

    .line 683
    invoke-static {v0}, Lcom/motorola/camera/settings/SettingsManager;->getCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v12

    .line 684
    const/4 v13, 0x0

    if-eqz v12, :cond_24

    .line 685
    if-ltz v9, :cond_7

    .line 686
    sget-object v14, Landroid/hardware/camera2/CameraCharacteristics;->NOISE_REDUCTION_AVAILABLE_NOISE_REDUCTION_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v12, v14}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [I

    .line 687
    invoke-static {v14, v9}, Lcom/motorola/camera/settings/SettingsHelper;->isContainedInArray([II)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 688
    sget-object v14, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v1, v14, v9}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 691
    :cond_7
    if-ltz v11, :cond_8

    .line 692
    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->EDGE_AVAILABLE_EDGE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v12, v9}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [I

    .line 693
    invoke-static {v9, v11}, Lcom/motorola/camera/settings/SettingsHelper;->isContainedInArray([II)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 694
    sget-object v9, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v1, v9, v11}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 702
    :cond_8
    invoke-static {v12, v13}, Lcom/motorola/camera/custom/CustomImagingBridge;->getKeyNames(Landroid/hardware/camera2/CameraCharacteristics;Z)Ljava/util/Set;

    move-result-object v9

    .line 703
    invoke-static {v12, v8}, Lcom/motorola/camera/custom/CustomImagingBridge;->getKeyNames(Landroid/hardware/camera2/CameraCharacteristics;Z)Ljava/util/Set;

    move-result-object v11

    .line 705
    invoke-interface {v9}, Ljava/util/Set;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_9

    .line 706
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v9

    goto :goto_3

    .line 708
    :cond_9
    new-instance v14, Ljava/util/HashSet;

    invoke-direct {v14, v9}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 709
    invoke-interface {v14, v11}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 711
    invoke-interface {v11}, Ljava/util/Set;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_a

    .line 712
    sget-object v9, Lcom/motorola/camera/custom/CustomImagingBridge;->KNOWN_SESSION_KEYS:Ljava/util/Set;

    invoke-interface {v14, v9}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 715
    :cond_a
    move-object v9, v14

    :goto_3
    invoke-interface {v9}, Ljava/util/Set;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1a

    array-length v11, v6

    const/16 v14, 0xd

    if-lt v11, v14, :cond_1a

    .line 716
    const/4 v11, 0x7

    aget v11, v6, v11

    .line 717
    const/16 v14, 0x8

    aget v14, v6, v14

    .line 718
    const/16 v15, 0x9

    aget v16, v6, v15

    .line 719
    const/16 v17, 0xa

    aget v17, v6, v17

    .line 720
    const/16 v18, 0xb

    aget v10, v6, v18

    .line 721
    const/16 v18, 0xc

    aget v6, v6, v18

    .line 723
    if-ltz v11, :cond_b

    .line 724
    move/from16 v18, v13

    const-string v13, "org.codeaurora.qcamera3.sessionParameters.EnableSnapshotOnlyInsensorZoom"

    const-class v15, Ljava/lang/Integer;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v1, v9, v13, v15, v8}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 725
    const-string v8, "org.codeaurora.qcamera3.sessionParameters.EnableXCFAOptimization"

    const-class v13, Ljava/lang/Byte;

    int-to-byte v15, v11

    invoke-static {v15}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v15

    invoke-static {v1, v9, v8, v13, v15}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 726
    if-nez v11, :cond_c

    .line 727
    const-string v8, "org.codeaurora.qcamera3.sessionParameters.EnableInsensorZoom"

    const-class v11, Ljava/lang/Integer;

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v1, v9, v8, v11, v13}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    goto :goto_4

    .line 723
    :cond_b
    move/from16 v18, v13

    .line 730
    :cond_c
    :goto_4
    if-ltz v14, :cond_d

    .line 731
    const-string v8, "org.codeaurora.qcamera3.sessionParameters.enableMFNRAIDEMode"

    const-class v11, Ljava/lang/Byte;

    int-to-byte v13, v14

    invoke-static {v13}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v13

    invoke-static {v1, v9, v8, v11, v13}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 733
    :cond_d
    if-ltz v16, :cond_e

    .line 734
    const-string v8, "org.codeaurora.qcamera3.sessionParameters.EnableVSR"

    const-class v11, Ljava/lang/Integer;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v1, v9, v8, v11, v13}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 736
    :cond_e
    if-ltz v17, :cond_11

    .line 737
    if-lez v17, :cond_f

    const/4 v8, 0x1

    goto :goto_5

    :cond_f
    move/from16 v8, v18

    .line 738
    :goto_5
    if-lez v17, :cond_10

    const/4 v11, 0x2

    goto :goto_6

    :cond_10
    move/from16 v11, v18

    .line 739
    :goto_6
    const-string v13, "org.codeaurora.qcamera3.sessionParameters.EnableAutoHDR"

    const-class v14, Ljava/lang/Integer;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v1, v9, v13, v14, v15}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 740
    const-string v13, "org.codeaurora.qcamera3.sessionParameters.EnableMFHDR"

    const-class v14, Ljava/lang/Integer;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v1, v9, v13, v14, v8}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 741
    const-string v8, "org.codeaurora.qcamera3.sessionParameters.HDRMode"

    const-class v13, Ljava/lang/Integer;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v1, v9, v8, v13, v14}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 742
    const-string v8, "org.codeaurora.qcamera3.sessionParameters.SnapshotHDRMode"

    const-class v13, Ljava/lang/Integer;

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v1, v9, v8, v13, v14}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 743
    const-string v8, "org.codeaurora.qcamera3.sessionParameters.HDRModePreference"

    const-class v13, Ljava/lang/Integer;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v1, v9, v8, v13, v11}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 744
    const-string v8, "org.codeaurora.qcamera3.sessionParameters.EnableSHDR"

    const-class v11, Ljava/lang/Integer;

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v1, v9, v8, v11, v13}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 745
    const-string v8, "org.codeaurora.qcamera3.sessionParameters.EnableQHDR"

    const-class v11, Ljava/lang/Integer;

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v1, v9, v8, v11, v13}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 747
    :cond_11
    const/4 v8, 0x1

    if-ne v10, v8, :cond_12

    .line 748
    const-string v8, "com.lenovo.moto.SATFallback.T2W"

    const-class v10, Ljava/lang/Byte;

    invoke-static/range {v18 .. v18}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    invoke-static {v1, v9, v8, v10, v11}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 750
    :cond_12
    if-ltz v6, :cond_13

    .line 751
    const-string v8, "org.codeaurora.qcamera3.sessionParameters.enableQLL"

    const-class v10, Ljava/lang/Integer;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v1, v9, v8, v10, v6}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 754
    :cond_13
    invoke-interface {v9, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1b

    .line 755
    if-eqz v5, :cond_14

    invoke-virtual {v5}, Lcom/motorola/camera/mcf/Mcf$SceneMode;->name()Ljava/lang/String;

    move-result-object v5

    goto :goto_7

    :cond_14
    const-string v5, ""

    .line 756
    :goto_7
    const-string v6, "NIGHT"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_16

    const-string v6, "LOW_LIGHT"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_15

    goto :goto_8

    :cond_15
    move/from16 v5, v18

    goto :goto_9

    :cond_16
    :goto_8
    const/4 v5, 0x1

    .line 757
    :goto_9
    iget v6, v2, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->profile:I

    const/4 v8, 0x4

    if-eq v6, v8, :cond_19

    iget v6, v2, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->profile:I

    const/16 v8, 0x9

    if-ne v6, v8, :cond_17

    goto :goto_a

    .line 760
    :cond_17
    if-nez v4, :cond_1b

    iget v6, v2, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    const/high16 v8, 0x438c0000    # 280.0f

    cmpl-float v6, v6, v8

    if-gez v6, :cond_18

    if-eqz v5, :cond_1b

    .line 761
    :cond_18
    const-class v5, Ljava/lang/Byte;

    const/4 v8, 0x1

    invoke-static {v8}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    invoke-static {v1, v9, v3, v5, v6}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 762
    iput-boolean v8, v2, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->wroteMfnrNight:Z

    goto :goto_b

    .line 759
    :cond_19
    :goto_a
    const-class v5, Ljava/lang/Byte;

    invoke-static/range {v18 .. v18}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    invoke-static {v1, v9, v3, v5, v6}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    goto :goto_b

    .line 715
    :cond_1a
    move/from16 v18, v13

    .line 768
    :cond_1b
    :goto_b
    iget v3, v2, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    const/high16 v5, 0x435c0000    # 220.0f

    cmpl-float v3, v3, v5

    if-ltz v3, :cond_1e

    .line 769
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->latestSceneMainsHz()I

    move-result v3

    .line 770
    const/16 v5, 0x32

    if-ne v3, v5, :cond_1c

    const/4 v10, 0x1

    goto :goto_c

    :cond_1c
    const/16 v5, 0x3c

    if-ne v3, v5, :cond_1d

    const/4 v10, 0x2

    goto :goto_c

    :cond_1d
    move/from16 v10, v18

    .line 771
    :goto_c
    if-lez v10, :cond_1e

    .line 772
    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_ANTIBANDING_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v12, v5}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    .line 773
    invoke-static {v5, v10}, Lcom/motorola/camera/settings/SettingsHelper;->isContainedInArray([II)Z

    move-result v5

    if-eqz v5, :cond_1e

    .line 774
    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_ANTIBANDING_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 775
    iput v3, v2, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->appliedAntibandingHz:I

    .line 782
    :cond_1e
    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFrontCameraId(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isVideoMode()Z

    move-result v3

    if-nez v3, :cond_25

    .line 783
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v12, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Landroid/util/Range;

    .line 784
    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/Range;

    .line 785
    if-eqz v3, :cond_25

    array-length v6, v3

    if-lez v6, :cond_25

    if-eqz v5, :cond_25

    .line 786
    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v6

    if-eqz v6, :cond_25

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    if-eqz v6, :cond_25

    .line 787
    array-length v6, v3

    new-array v6, v6, [[I

    .line 788
    move/from16 v8, v18

    :goto_d
    array-length v9, v3

    if-ge v8, v9, :cond_20

    .line 789
    aget-object v9, v3, v8

    .line 790
    if-eqz v9, :cond_1f

    invoke-virtual {v9}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v10

    if-eqz v10, :cond_1f

    invoke-virtual {v9}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v10

    if-eqz v10, :cond_1f

    .line 791
    invoke-virtual {v9}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-virtual {v9}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    filled-new-array {v10, v9}, [I

    move-result-object v9

    aput-object v9, v6, v8

    .line 788
    :cond_1f
    add-int/lit8 v8, v8, 0x1

    goto :goto_d

    .line 794
    :cond_20
    nop

    .line 795
    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget v2, v2, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    .line 794
    invoke-static {v6, v8, v5, v2}, Lcom/motorola/camera/custom/FrontAfHelper;->resolveFrontPhotoAeFpsRange([[IIIF)[I

    move-result-object v2

    .line 796
    if-eqz v2, :cond_25

    .line 797
    array-length v5, v3

    move/from16 v6, v18

    :goto_e
    if-ge v6, v5, :cond_25

    aget-object v8, v3, v6

    .line 798
    if-eqz v8, :cond_22

    invoke-virtual {v8}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v9

    if-eqz v9, :cond_22

    invoke-virtual {v8}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v9

    if-eqz v9, :cond_22

    .line 799
    invoke-virtual {v8}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    aget v10, v2, v18

    if-ne v9, v10, :cond_21

    .line 800
    invoke-virtual {v8}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const/16 v19, 0x1

    aget v10, v2, v19

    if-ne v9, v10, :cond_23

    .line 801
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v2, v8}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 802
    goto :goto_10

    .line 799
    :cond_21
    const/16 v19, 0x1

    goto :goto_f

    .line 798
    :cond_22
    const/16 v19, 0x1

    .line 797
    :cond_23
    :goto_f
    add-int/lit8 v6, v6, 0x1

    goto :goto_e

    .line 684
    :cond_24
    move/from16 v18, v13

    .line 809
    :cond_25
    :goto_10
    if-nez v7, :cond_26

    .line 810
    move/from16 v2, v18

    invoke-static {v0, v1, v2, v4}, Lcom/motorola/camera/fsm/camera/modes/RequestBuilderHelper;->setMfnr(Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Builder;ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 814
    :cond_26
    goto :goto_11

    .line 812
    :catchall_0
    move-exception v0

    .line 813
    const-string v1, "CustomImagingBridge"

    const-string v2, "applyCaptureRequestOverrides failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 815
    :goto_11
    return-void

    .line 649
    :cond_27
    :goto_12
    return-void
.end method

.method public static applyCustomLutIfEnabled(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)V
    .locals 64

    .line 920
    move-object/from16 v1, p0

    const-string v7, "CustomImagingBridge"

    if-eqz v1, :cond_62

    iget-object v0, v1, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    if-eqz v0, :cond_62

    iget-object v0, v1, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    invoke-virtual {v0}, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->isRawData()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_41

    .line 923
    :cond_0
    invoke-static {v1}, Lcom/motorola/camera/custom/CustomImagingBridge;->getOrResolveForContainer(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object v2

    .line 924
    const-string v5, "vendor"

    const/4 v6, 0x0

    move-object v4, v2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lcom/motorola/camera/custom/CustomImagingBridge;->recordShotTelemetry(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 925
    const-string v2, "vendor"

    const/4 v8, 0x0

    invoke-static {v1, v2, v8}, Lcom/motorola/camera/custom/CustomImagingBridge;->latestCompassForContainer(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Ljava/lang/String;Ljava/lang/String;)Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;

    move-result-object v9

    .line 926
    iget v2, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->profile:I

    const/16 v3, 0x9

    if-ne v2, v3, :cond_1

    .line 927
    return-void

    .line 929
    :cond_1
    iget-object v2, v1, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object v2, v2, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    .line 930
    instance-of v3, v2, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;

    if-eqz v3, :cond_2

    iget v3, v2, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mCaptureMode:I

    invoke-static {v3}, Lcom/motorola/camera/settings/SettingsHelper;->isPortraitMode(I)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v12, 0x1

    goto :goto_0

    :cond_2
    const/4 v12, 0x0

    .line 931
    :goto_0
    if-eqz v12, :cond_3

    check-cast v2, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;

    move-object v15, v2

    goto :goto_1

    :cond_3
    move-object v15, v8

    .line 932
    :goto_1
    iget-object v2, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->summary:Ljava/lang/String;

    .line 933
    iget-boolean v3, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->wroteMfnrNight:Z

    const-string v20, ""

    if-eqz v3, :cond_4

    const-string v3, " mfnrNight=1"

    goto :goto_2

    :cond_4
    move-object/from16 v3, v20

    .line 934
    :goto_2
    iget v5, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->appliedAntibandingHz:I

    if-lez v5, :cond_5

    iget v5, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->appliedAntibandingHz:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, " ab="

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    :cond_5
    move-object/from16 v5, v20

    .line 935
    :goto_3
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const-string v13, " "

    if-eqz v6, :cond_6

    move-object/from16 v0, v20

    goto :goto_4

    :cond_6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 936
    iget-object v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->resolved:[I

    const/4 v3, 0x5

    aget v5, v0, v3

    .line 937
    iget v6, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->profile:I

    .line 938
    iget v14, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->zoom:F

    .line 939
    invoke-static {v6}, Lcom/motorola/camera/custom/ScenePostProcSelector;->isProtectedProfile(I)Z

    move-result v16

    .line 940
    invoke-static {}, Lcom/motorola/camera/custom/EffectsUiController;->dismiss()V

    .line 941
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->acquireUninterruptibly()V

    .line 943
    :try_start_0
    iget-object v0, v1, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    invoke-virtual {v0}, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->getByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_11

    .line 944
    if-nez v0, :cond_7

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 944
    return-void

    .line 945
    :cond_7
    :try_start_1
    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->toByteArray(Ljava/nio/ByteBuffer;)[B

    move-result-object v8

    .line 946
    array-length v0, v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_11

    const/16 v11, 0x10

    if-ge v0, v11, :cond_8

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 946
    return-void

    .line 948
    :cond_8
    nop

    .line 950
    :try_start_2
    new-instance v0, Lcom/motorola/camera/photometadata/PhotoMetadata;

    new-instance v11, Ljava/io/ByteArrayInputStream;

    invoke-direct {v11, v8}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v11}, Lcom/motorola/camera/photometadata/PhotoMetadata;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 951
    move-object v11, v0

    goto :goto_5

    :catchall_0
    move-exception v0

    const/4 v11, 0x0

    .line 954
    :goto_5
    const-string v10, "ImageDescription"

    if-eqz v11, :cond_9

    :try_start_3
    invoke-virtual {v11, v10}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_9
    const/4 v0, 0x0

    .line 955
    :goto_6
    if-eqz v0, :cond_a

    const-string v3, "Edge50Port "

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_11

    if-eqz v0, :cond_a

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 956
    return-void

    .line 959
    :cond_a
    if-nez v16, :cond_b

    :try_start_4
    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    if-lez v0, :cond_b

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->intensity:I

    if-lez v0, :cond_b

    .line 960
    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->loadLook(I)Lcom/motorola/camera/custom/LookFilterEngine;

    move-result-object v0

    move-object/from16 v36, v0

    goto :goto_7

    :cond_b
    const/16 v36, 0x0

    .line 961
    :goto_7
    if-eqz v12, :cond_c

    if-nez v16, :cond_c

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->bokeh:I

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_8

    :cond_c
    const/4 v0, 0x0

    .line 962
    :goto_8
    if-eqz v0, :cond_d

    invoke-static {v15}, Lcom/motorola/camera/custom/PortraitBokeh;->original(Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;)Ljava/nio/ByteBuffer;

    move-result-object v3

    goto :goto_9

    :cond_d
    const/4 v3, 0x0

    .line 963
    :goto_9
    nop

    .line 964
    nop

    .line 965
    if-eqz v0, :cond_11

    if-eqz v3, :cond_11

    if-eqz v11, :cond_f

    invoke-virtual {v11}, Lcom/motorola/camera/photometadata/PhotoMetadata;->isUltraHdr()Z

    move-result v16

    if-nez v16, :cond_e

    goto :goto_a

    :cond_e
    move/from16 v16, v0

    move/from16 v22, v5

    move/from16 v23, v6

    goto :goto_b

    .line 966
    :cond_f
    :goto_a
    move/from16 v16, v0

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->bokeh:I

    move/from16 v22, v5

    iget v5, v1, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mWidth:I

    move/from16 v23, v6

    iget v6, v1, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mHeight:I

    invoke-static {v3, v15, v0, v5, v6}, Lcom/motorola/camera/custom/CustomImagingBridge;->renderPortrait(Ljava/nio/ByteBuffer;Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;III)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 968
    if-eqz v0, :cond_10

    const-string v5, "orig"

    move-object/from16 v24, v0

    goto :goto_c

    :cond_10
    move-object/from16 v24, v0

    const/4 v5, 0x0

    goto :goto_c

    .line 965
    :cond_11
    move/from16 v16, v0

    move/from16 v22, v5

    move/from16 v23, v6

    .line 970
    :goto_b
    const/4 v5, 0x0

    const/16 v24, 0x0

    :goto_c
    if-nez v23, :cond_12

    if-gtz v22, :cond_12

    const/16 v37, 0x1

    goto :goto_d

    :cond_12
    const/16 v37, 0x0

    .line 971
    :goto_d
    invoke-static {v11}, Lcom/motorola/camera/custom/CustomImagingBridge;->readIsoSafe(Lcom/motorola/camera/photometadata/PhotoMetadata;)I

    move-result v6

    .line 972
    nop

    .line 973
    nop

    .line 974
    nop

    .line 975
    nop

    .line 976
    nop

    .line 977
    nop

    .line 978
    if-eqz v37, :cond_28

    .line 979
    const/16 v0, 0x320

    if-ge v6, v0, :cond_16

    const v19, 0x3ee66666    # 0.45f

    cmpl-float v19, v14, v19

    const v25, 0x3fd9999a    # 1.7f

    if-ltz v19, :cond_13

    cmpg-float v19, v14, v25

    if-gez v19, :cond_13

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    const/high16 v26, 0x43110000    # 145.0f

    cmpg-float v0, v0, v26

    if-lez v0, :cond_15

    :cond_13
    cmpl-float v0, v14, v25

    const/high16 v25, 0x40b00000    # 5.5f

    if-ltz v0, :cond_14

    cmpg-float v0, v14, v25

    if-gez v0, :cond_14

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    const/high16 v26, 0x435c0000    # 220.0f

    cmpg-float v0, v0, v26

    if-ltz v0, :cond_15

    :cond_14
    cmpl-float v0, v14, v25

    if-ltz v0, :cond_16

    const/high16 v0, 0x41f00000    # 30.0f

    cmpg-float v0, v14, v0

    if-gtz v0, :cond_16

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    const/high16 v25, 0x43700000    # 240.0f

    cmpg-float v0, v0, v25

    if-gez v0, :cond_16

    :cond_15
    const/4 v0, 0x1

    goto :goto_e

    :cond_16
    const/4 v0, 0x0

    .line 983
    :goto_e
    move/from16 v25, v0

    if-eqz v36, :cond_17

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    invoke-static {v0}, Lcom/motorola/camera/custom/ScenePostProcSelector;->isDiffusionLook(I)Z

    move-result v0

    if-eqz v0, :cond_17

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->intensity:I

    move-object/from16 v27, v3

    const/16 v3, 0x28

    if-lt v0, v3, :cond_18

    .line 985
    const/16 v25, 0x0

    goto :goto_f

    .line 983
    :cond_17
    move-object/from16 v27, v3

    .line 987
    :cond_18
    :goto_f
    if-eqz v11, :cond_1a

    invoke-virtual {v11}, Lcom/motorola/camera/photometadata/PhotoMetadata;->isUltraHdr()Z

    move-result v0

    if-nez v0, :cond_19

    goto :goto_10

    :cond_19
    const/high16 v0, 0x3f800000    # 1.0f

    const/16 v19, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    goto/16 :goto_16

    .line 988
    :cond_1a
    :goto_10
    invoke-static {v8}, Lcom/motorola/camera/custom/CustomImagingBridge;->evaluateAutoPostGates([B)I

    move-result v0

    .line 989
    and-int/lit8 v3, v0, 0x1

    if-eqz v3, :cond_1b

    const/4 v3, 0x1

    goto :goto_11

    :cond_1b
    const/4 v3, 0x0

    .line 990
    :goto_11
    and-int/lit8 v28, v0, 0x2

    if-eqz v28, :cond_1c

    const/16 v28, 0x1

    goto :goto_12

    :cond_1c
    const/16 v28, 0x0

    .line 991
    :goto_12
    if-eqz v9, :cond_1d

    move/from16 v29, v0

    iget-boolean v0, v9, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->physicalOutdoorBacklit:Z

    if-eqz v0, :cond_1e

    const/4 v0, 0x1

    goto :goto_13

    :cond_1d
    move/from16 v29, v0

    :cond_1e
    const/4 v0, 0x0

    .line 992
    :goto_13
    if-nez v3, :cond_21

    and-int/lit8 v29, v29, 0x4

    if-eqz v29, :cond_21

    move/from16 v29, v0

    const/16 v0, 0x320

    if-ge v6, v0, :cond_21

    const v0, 0x403ccccd    # 2.95f

    cmpl-float v0, v14, v0

    if-ltz v0, :cond_1f

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    const/high16 v19, 0x43340000    # 180.0f

    cmpg-float v0, v0, v19

    if-ltz v0, :cond_20

    :cond_1f
    if-eqz v29, :cond_21

    :cond_20
    const/4 v0, 0x1

    goto :goto_14

    :cond_21
    const/4 v0, 0x0

    .line 994
    :goto_14
    if-eqz v36, :cond_26

    .line 995
    move/from16 v19, v0

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    invoke-static {v0}, Lcom/motorola/camera/custom/ScenePostProcSelector;->isContrastFilmLook(I)Z

    move-result v0

    if-eqz v0, :cond_22

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->intensity:I

    move/from16 v29, v3

    const/16 v3, 0x28

    if-lt v0, v3, :cond_23

    .line 997
    nop

    .line 998
    const/16 v19, 0x0

    const/16 v29, 0x0

    goto :goto_15

    .line 995
    :cond_22
    move/from16 v29, v3

    .line 1000
    :cond_23
    :goto_15
    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    const/4 v3, 0x6

    if-ne v0, v3, :cond_25

    .line 1001
    nop

    .line 1002
    if-eqz v29, :cond_24

    .line 1003
    const v0, 0x3ecccccd    # 0.4f

    const/16 v28, 0x1

    goto :goto_16

    .line 1002
    :cond_24
    const/high16 v0, 0x3f800000    # 1.0f

    const/16 v28, 0x1

    goto :goto_16

    .line 1000
    :cond_25
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_16

    .line 994
    :cond_26
    move/from16 v19, v0

    move/from16 v29, v3

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1008
    :goto_16
    if-nez v29, :cond_27

    if-nez v28, :cond_27

    if-nez v19, :cond_27

    if-nez v25, :cond_27

    if-nez v36, :cond_27

    if-nez v16, :cond_27

    .line 1009
    invoke-static {v1, v8, v11, v2, v9}, Lcom/motorola/camera/custom/CustomImagingBridge;->stampExifDescription(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;[BLcom/motorola/camera/photometadata/PhotoMetadata;Ljava/lang/String;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_11

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1010
    return-void

    .line 1016
    :cond_27
    move/from16 v38, v0

    move/from16 v32, v19

    move/from16 v30, v25

    move/from16 v39, v29

    move/from16 v29, v28

    goto :goto_17

    .line 1012
    :cond_28
    move-object/from16 v27, v3

    if-gtz v22, :cond_29

    if-nez v36, :cond_29

    if-nez v16, :cond_29

    .line 1013
    :try_start_5
    invoke-static {v1, v8, v11, v2, v9}, Lcom/motorola/camera/custom/CustomImagingBridge;->stampExifDescription(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;[BLcom/motorola/camera/photometadata/PhotoMetadata;Ljava/lang/String;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_11

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1014
    return-void

    .line 1016
    :cond_29
    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v32, 0x0

    const/high16 v38, 0x3f800000    # 1.0f

    const/16 v39, 0x0

    :goto_17
    if-eqz v36, :cond_2a

    :try_start_6
    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    const/4 v3, 0x5

    if-ne v0, v3, :cond_2a

    if-eqz v30, :cond_2a

    .line 1017
    const/high16 v0, 0x3f000000    # 0.5f

    move/from16 v40, v0

    goto :goto_18

    .line 1020
    :cond_2a
    const/high16 v40, 0x3f800000    # 1.0f

    :goto_18
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1021
    const/4 v3, 0x1

    iput-boolean v3, v0, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 1022
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v3, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 1023
    if-eqz v24, :cond_2b

    move-object/from16 v17, v5

    move-object/from16 v3, v24

    goto :goto_19

    .line 1024
    :cond_2b
    array-length v3, v8

    move-object/from16 v17, v5

    const/4 v5, 0x0

    invoke-static {v8, v5, v3, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_11

    move-object v3, v0

    .line 1025
    :goto_19
    if-nez v3, :cond_2c

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1025
    return-void

    .line 1028
    :cond_2c
    :try_start_7
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_f

    if-nez v0, :cond_2d

    .line 1213
    :try_start_8
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_11

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1028
    return-void

    .line 1029
    :cond_2d
    :try_start_9
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/motorola/camera/custom/UltraHdrSynthesizer;->preserveDisplayP3IfWide(Landroid/graphics/Bitmap;Landroid/graphics/ColorSpace;)Z

    move-result v25

    .line 1030
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->hasGainmap()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getGainmap()Landroid/graphics/Gainmap;

    move-result-object v0

    move-object/from16 v49, v0

    goto :goto_1a

    :cond_2e
    const/16 v49, 0x0

    .line 1031
    :goto_1a
    if-nez v49, :cond_2f

    if-eqz v11, :cond_2f

    invoke-virtual {v11}, Lcom/motorola/camera/photometadata/PhotoMetadata;->isUltraHdr()Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1032
    invoke-static {v1, v8, v11, v2, v9}, Lcom/motorola/camera/custom/CustomImagingBridge;->stampExifDescription(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;[BLcom/motorola/camera/photometadata/PhotoMetadata;Ljava/lang/String;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_f

    .line 1213
    :try_start_a
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_11

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1033
    return-void

    .line 1035
    :cond_2f
    :try_start_b
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v44

    .line 1036
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v48
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_f

    .line 1037
    if-lez v44, :cond_61

    if-gtz v48, :cond_30

    move-object v14, v3

    move-object v1, v7

    goto/16 :goto_3c

    .line 1039
    :cond_30
    if-eqz v16, :cond_32

    if-nez v24, :cond_32

    .line 1040
    const/4 v5, 0x0

    :try_start_c
    invoke-static {v1, v5}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCameraId(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 1041
    nop

    .line 1042
    if-eqz v16, :cond_31

    .line 1043
    :try_start_d
    invoke-static/range {v16 .. v16}, Lcom/motorola/camera/settings/SettingsManager;->getCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    move-object/from16 v17, v0

    goto :goto_1b

    :catchall_1
    move-exception v0

    .line 1045
    :cond_31
    move-object/from16 v17, v5

    :goto_1b
    :try_start_e
    invoke-static/range {v16 .. v16}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFrontCameraId(Ljava/lang/String;)Z

    move-result v18

    .line 1046
    move-object/from16 v16, v13

    sget-object v13, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    .line 1047
    move-object/from16 v19, v16

    invoke-static {v1}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCaptureResult(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v16

    iget v0, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->bokeh:I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    .line 1046
    move/from16 v31, v14

    move-object v14, v3

    move-object/from16 v3, v19

    move/from16 v19, v0

    :try_start_f
    invoke-static/range {v13 .. v19}, Lcom/motorola/camera/custom/PortraitBokeh;->renderSingleCam(Landroid/content/Context;Landroid/graphics/Bitmap;Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;Landroid/hardware/camera2/TotalCaptureResult;Landroid/hardware/camera2/CameraCharacteristics;ZI)Ljava/lang/String;

    move-result-object v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    move-object/from16 v41, v14

    goto :goto_1c

    .line 1213
    :catchall_2
    move-exception v0

    move-object/from16 v41, v14

    goto/16 :goto_3d

    :catchall_3
    move-exception v0

    move-object/from16 v41, v3

    goto/16 :goto_3a

    .line 1039
    :cond_32
    move-object/from16 v41, v3

    move-object v3, v13

    move/from16 v31, v14

    const/4 v5, 0x0

    .line 1049
    move-object/from16 v0, v17

    :goto_1c
    if-nez v0, :cond_33

    const/4 v13, 0x0

    goto :goto_1d

    :cond_33
    :try_start_10
    iget v13, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->bokeh:I

    .line 1050
    :goto_1d
    if-lez v13, :cond_34

    sget-object v14, Lcom/motorola/camera/custom/CustomImagingBridge;->BOKEH_DISPLAY_NAMES:[Ljava/lang/String;

    array-length v14, v14

    if-ge v13, v14, :cond_34

    .line 1051
    sget-object v14, Lcom/motorola/camera/custom/CustomImagingBridge;->BOKEH_DISPLAY_NAMES:[Ljava/lang/String;

    aget-object v14, v14, v13

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v3

    const-string v3, " Bokeh: "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1e

    .line 1050
    :cond_34
    move-object/from16 v16, v3

    .line 1051
    move-object/from16 v3, v20

    .line 1052
    :goto_1e
    if-eqz v12, :cond_36

    .line 1053
    if-eqz v0, :cond_35

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "("

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ")"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f

    :cond_35
    move-object/from16 v0, v20

    :goto_1f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, " bokeh="

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    .line 1054
    :cond_36
    move-object/from16 v0, v20

    :goto_20
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 1055
    if-eqz v37, :cond_37

    if-nez v39, :cond_37

    if-nez v29, :cond_37

    if-nez v32, :cond_37

    if-nez v30, :cond_37

    if-nez v36, :cond_37

    if-nez v13, :cond_37

    .line 1057
    invoke-static {v1, v8, v11, v14, v9}, Lcom/motorola/camera/custom/CustomImagingBridge;->stampExifDescription(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;[BLcom/motorola/camera/photometadata/PhotoMetadata;Ljava/lang/String;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_e

    .line 1213
    :try_start_11
    invoke-virtual/range {v41 .. v41}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_11

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1058
    return-void

    .line 1060
    :cond_37
    if-nez v37, :cond_38

    if-gtz v22, :cond_38

    if-nez v36, :cond_38

    if-nez v13, :cond_38

    .line 1061
    :try_start_12
    invoke-static {v1, v8, v11, v14, v9}, Lcom/motorola/camera/custom/CustomImagingBridge;->stampExifDescription(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;[BLcom/motorola/camera/photometadata/PhotoMetadata;Ljava/lang/String;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_e

    .line 1213
    :try_start_13
    invoke-virtual/range {v41 .. v41}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_11

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1062
    return-void

    .line 1067
    :cond_38
    nop

    .line 1068
    nop

    .line 1069
    nop

    .line 1070
    if-eqz v37, :cond_3e

    if-nez v12, :cond_3e

    if-nez v49, :cond_3e

    if-nez v24, :cond_3e

    .line 1071
    if-nez v39, :cond_3a

    if-eqz v29, :cond_39

    goto :goto_21

    :cond_39
    const/4 v3, 0x0

    goto :goto_22

    :cond_3a
    :goto_21
    const/4 v3, 0x1

    :goto_22
    move-object v2, v4

    move/from16 v33, v6

    move-object/from16 v61, v16

    move/from16 v13, v22

    move/from16 v59, v23

    move-object/from16 v60, v27

    move/from16 v5, v32

    move/from16 v4, v48

    const/16 v34, 0x0

    move v6, v3

    move/from16 v3, v44

    :try_start_14
    invoke-static/range {v1 .. v6}, Lcom/motorola/camera/custom/CustomImagingBridge;->tryProfile0ZslRawUpgrade(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;IIZZ)Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;

    move-result-object v0

    move-object v4, v2

    .line 1073
    if-eqz v0, :cond_3d

    iget-object v2, v0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->argb:[I

    if-eqz v2, :cond_3d

    iget-object v2, v0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->argb:[I

    array-length v2, v2

    mul-int v3, v44, v48

    if-ne v2, v3, :cond_3d

    .line 1074
    iget-object v2, v0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->argb:[I

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v43, 0x0

    move/from16 v47, v44

    move-object/from16 v42, v2

    invoke-virtual/range {v41 .. v48}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_5

    move-object/from16 v2, v41

    move/from16 v3, v44

    move/from16 v5, v48

    .line 1075
    :try_start_15
    iget v6, v0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->acceptedFrames:I

    .line 1076
    move/from16 v16, v6

    iget-boolean v6, v0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->usedGpu:Z

    .line 1077
    move/from16 v17, v6

    iget-object v6, v0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->linearPeak:[F

    .line 1078
    iget-boolean v0, v0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->displayP3:Z
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_6

    if-eqz v0, :cond_3c

    .line 1080
    :try_start_16
    sget-object v0, Landroid/graphics/ColorSpace$Named;->DISPLAY_P3:Landroid/graphics/ColorSpace$Named;

    invoke-static {v0}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object v0

    .line 1081
    if-eqz v0, :cond_3b

    .line 1082
    invoke-virtual {v2, v0}, Landroid/graphics/Bitmap;->setColorSpace(Landroid/graphics/ColorSpace;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_4

    .line 1083
    const/16 v25, 0x1

    .line 1085
    :cond_3b
    move/from16 v0, v16

    move/from16 v62, v17

    move/from16 v63, v25

    goto :goto_24

    :catchall_4
    move-exception v0

    .line 1092
    :cond_3c
    move/from16 v0, v16

    move/from16 v62, v17

    move/from16 v63, v25

    goto :goto_24

    .line 1073
    :cond_3d
    move-object/from16 v2, v41

    move/from16 v3, v44

    move/from16 v5, v48

    goto :goto_23

    .line 1213
    :catchall_5
    move-exception v0

    move-object/from16 v2, v41

    goto :goto_26

    .line 1070
    :cond_3e
    move/from16 v33, v6

    move-object/from16 v61, v16

    move/from16 v13, v22

    move/from16 v59, v23

    move-object/from16 v60, v27

    move-object/from16 v2, v41

    move/from16 v3, v44

    move/from16 v5, v48

    const/16 v34, 0x0

    .line 1092
    :goto_23
    move/from16 v63, v25

    move-object/from16 v6, v34

    const/4 v0, 0x0

    const/16 v62, 0x0

    :goto_24
    if-nez v49, :cond_41

    if-nez v12, :cond_41

    if-nez v6, :cond_41

    if-eqz v37, :cond_3f

    if-nez v29, :cond_40

    if-nez v39, :cond_40

    if-nez v32, :cond_40

    if-nez v30, :cond_40

    if-nez v36, :cond_40

    :cond_3f
    if-gtz v13, :cond_40

    if-eqz v36, :cond_41

    :cond_40
    const/4 v12, 0x1

    goto :goto_25

    :cond_41
    const/4 v12, 0x0

    .line 1095
    :goto_25
    if-eqz v12, :cond_42

    :try_start_17
    invoke-static {v2}, Lcom/motorola/camera/custom/UltraHdrSynthesizer;->sampleQuarterPeakStats(Landroid/graphics/Bitmap;)[B

    move-result-object v12

    goto :goto_27

    .line 1213
    :catchall_6
    move-exception v0

    :goto_26
    move-object v14, v2

    goto/16 :goto_3d

    .line 1095
    :cond_42
    move-object/from16 v12, v34

    .line 1097
    :goto_27
    move-object/from16 v16, v12

    invoke-static {v2, v3}, Lcom/motorola/camera/custom/CustomImagingBridge;->bitmapSurface(Landroid/graphics/Bitmap;I)Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;

    move-result-object v12
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_6

    .line 1100
    move-object/from16 v17, v15

    if-eqz v37, :cond_48

    .line 1101
    nop

    .line 1102
    nop

    .line 1103
    nop

    .line 1104
    nop

    .line 1105
    if-eqz v39, :cond_44

    const/16 v15, 0x10

    if-lt v3, v15, :cond_44

    if-lt v5, v15, :cond_44

    .line 1106
    :try_start_18
    invoke-static {}, Lcom/motorola/camera/custom/AppleStyleToneEngine;->autoLtmGridStep()I

    move-result v15
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_7

    .line 1107
    add-int v44, v3, v15

    const/16 v35, 0x1

    add-int/lit8 v44, v44, -0x1

    move-object/from16 v41, v2

    :try_start_19
    div-int v2, v44, v15

    move/from16 v44, v3

    const/4 v3, 0x2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v57

    .line 1108
    add-int v48, v5, v15

    add-int/lit8 v48, v48, -0x1

    div-int v2, v48, v15

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v58

    .line 1109
    mul-int v2, v57, v58

    new-array v3, v2, [F

    .line 1110
    new-array v2, v2, [F

    .line 1111
    move-object/from16 v56, v2

    mul-int v2, v44, v15

    new-array v2, v2, [I

    .line 1112
    move-object/from16 v42, v2

    const/4 v2, 0x0

    :goto_28
    if-ge v2, v5, :cond_43

    .line 1113
    move/from16 v46, v2

    sub-int v2, v5, v46

    invoke-static {v15, v2}, Ljava/lang/Math;->min(II)I

    move-result v48

    .line 1114
    const/16 v43, 0x0

    const/16 v45, 0x0

    move/from16 v47, v44

    invoke-virtual/range {v41 .. v48}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1115
    move-object/from16 v55, v3

    move/from16 v54, v5

    move-object/from16 v50, v42

    move/from16 v51, v44

    move/from16 v53, v46

    move/from16 v52, v48

    invoke-static/range {v50 .. v58}, Lcom/motorola/camera/custom/AppleStyleToneEngine;->accumulateAutoLtmBand([IIIII[F[FII)V

    move/from16 v48, v54

    move/from16 v5, v57

    move/from16 v2, v58

    .line 1112
    add-int v19, v46, v15

    move/from16 v58, v2

    move/from16 v57, v5

    move/from16 v2, v19

    move/from16 v5, v48

    goto :goto_28

    .line 1117
    :cond_43
    move/from16 v48, v5

    move/from16 v5, v57

    move/from16 v2, v58

    invoke-static {v3, v5, v2}, Lcom/motorola/camera/custom/AppleStyleToneEngine;->finalizeAutoLtmBaseGrid([FII)[F

    move-result-object v3

    move/from16 v27, v2

    move/from16 v26, v5

    move-object/from16 v25, v56

    move-object v5, v3

    goto :goto_29

    .line 1213
    :catchall_7
    move-exception v0

    move-object/from16 v41, v2

    goto/16 :goto_3a

    .line 1105
    :cond_44
    move-object/from16 v41, v2

    move/from16 v44, v3

    move/from16 v48, v5

    const/16 v35, 0x1

    .line 1119
    move-object/from16 v5, v34

    move-object/from16 v25, v5

    const/16 v26, 0x0

    const/16 v27, 0x0

    :goto_29
    nop

    .line 1120
    nop

    .line 1121
    nop

    .line 1122
    nop

    .line 1123
    if-eqz v39, :cond_45

    if-eqz v5, :cond_45

    move/from16 v28, v35

    goto :goto_2a

    :cond_45
    const/16 v28, 0x0

    .line 1124
    :goto_2a
    nop

    .line 1125
    nop

    .line 1126
    nop

    .line 1127
    if-nez v28, :cond_46

    if-nez v29, :cond_46

    if-nez v32, :cond_46

    if-nez v30, :cond_46

    if-nez v36, :cond_46

    if-nez v24, :cond_46

    .line 1128
    invoke-static {v1, v8, v11, v14, v9}, Lcom/motorola/camera/custom/CustomImagingBridge;->stampExifDescription(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;[BLcom/motorola/camera/photometadata/PhotoMetadata;Ljava/lang/String;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    .line 1213
    :try_start_1a
    invoke-virtual/range {v41 .. v41}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_11

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1129
    return-void

    .line 1131
    :cond_46
    if-nez v28, :cond_47

    if-nez v29, :cond_47

    if-nez v32, :cond_47

    if-nez v30, :cond_47

    move-object/from16 v21, v7

    move v3, v13

    move-object v7, v14

    move-object/from16 v1, v16

    move-object/from16 v22, v17

    move/from16 v5, v32

    move/from16 v15, v35

    move/from16 v13, v44

    move/from16 v14, v48

    const/4 v2, 0x2

    goto :goto_2b

    .line 1132
    :cond_47
    :try_start_1b
    new-instance v21, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda2;

    move-object/from16 v24, v5

    move/from16 v22, v44

    move/from16 v23, v48

    invoke-direct/range {v21 .. v33}, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda2;-><init>(II[F[FIIZZZFZI)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_8

    move/from16 v5, v32

    const/16 v15, 0x200

    move-object/from16 v2, v16

    const/16 v16, 0x18

    move-object v1, v2

    move v3, v13

    move-object/from16 v22, v17

    move-object/from16 v17, v21

    move/from16 v13, v44

    const/4 v2, 0x2

    move-object/from16 v21, v7

    move-object v7, v14

    move/from16 v14, v48

    :try_start_1c
    invoke-static/range {v12 .. v17}, Lcom/motorola/camera/custom/CustomImagingBridge;->gradeSurfaceInBatches(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IIIILcom/motorola/camera/custom/CustomImagingBridge$StripPixelProcessor;)Z

    move-result v15

    .line 1136
    :goto_2b
    move/from16 v44, v13

    move/from16 v48, v14

    goto :goto_2d

    .line 1213
    :catchall_8
    move-exception v0

    move-object/from16 v21, v7

    goto :goto_2c

    .line 1136
    :cond_48
    move v1, v13

    move v13, v3

    move v3, v1

    move-object/from16 v41, v2

    move-object/from16 v21, v7

    move-object v7, v14

    move-object/from16 v1, v16

    move-object/from16 v22, v17

    const/4 v2, 0x2

    const/16 v35, 0x1

    move v14, v5

    move/from16 v5, v32

    if-lez v3, :cond_49

    .line 1137
    new-instance v15, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda3;

    invoke-direct {v15, v3, v13, v14}, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda3;-><init>(III)V

    move-object/from16 v17, v15

    const/16 v15, 0x200

    const/16 v16, 0x18

    invoke-static/range {v12 .. v17}, Lcom/motorola/camera/custom/CustomImagingBridge;->gradeSurfaceInBatches(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IIIILcom/motorola/camera/custom/CustomImagingBridge$StripPixelProcessor;)Z

    move-result v15
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_9

    move/from16 v44, v13

    move/from16 v48, v14

    goto :goto_2d

    .line 1213
    :catchall_9
    move-exception v0

    :goto_2c
    move-object/from16 v1, v21

    goto/16 :goto_3b

    .line 1141
    :cond_49
    move/from16 v44, v13

    move/from16 v48, v14

    move/from16 v15, v35

    .line 1143
    :goto_2d
    if-nez v15, :cond_4a

    .line 1213
    :try_start_1d
    invoke-virtual/range {v41 .. v41}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_a

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1143
    return-void

    .line 1215
    :catchall_a
    move-exception v0

    move-object/from16 v1, v21

    goto/16 :goto_3f

    .line 1144
    :cond_4a
    if-eqz v36, :cond_4b

    :try_start_1e
    iget v13, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    iget v14, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->intensity:I

    move/from16 v16, v13

    move/from16 v17, v14

    move-object/from16 v15, v36

    move/from16 v19, v38

    move/from16 v18, v40

    move/from16 v13, v44

    move/from16 v14, v48

    invoke-static/range {v12 .. v19}, Lcom/motorola/camera/custom/CustomImagingBridge;->applyLook(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IILcom/motorola/camera/custom/LookFilterEngine;IIFF)Z

    move-result v12
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_9

    if-nez v12, :cond_4c

    .line 1213
    :try_start_1f
    invoke-virtual/range {v41 .. v41}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_a

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1146
    return-void

    .line 1144
    :cond_4b
    move-object/from16 v15, v36

    .line 1149
    :cond_4c
    nop

    .line 1150
    if-eqz v6, :cond_4e

    if-nez v49, :cond_4e

    .line 1151
    mul-int v1, v44, v48

    :try_start_20
    new-array v1, v1, [I

    .line 1152
    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v43, 0x0

    move/from16 v47, v44

    move-object/from16 v42, v1

    invoke-virtual/range {v41 .. v48}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_b

    move-object/from16 v14, v41

    move/from16 v13, v44

    move/from16 v12, v48

    .line 1153
    const v2, 0x404ccccd    # 3.2f

    :try_start_21
    invoke-static {v6, v1, v13, v12, v2}, Lcom/motorola/camera/custom/UltraHdrSynthesizer;->computeFromLinearAndSdr([F[IIIF)Lcom/motorola/camera/custom/UltraHdrSynthesizer$PlaneResult;

    move-result-object v1

    .line 1155
    nop

    .line 1156
    invoke-static {v1}, Lcom/motorola/camera/custom/UltraHdrSynthesizer;->toAndroidGainmap(Lcom/motorola/camera/custom/UltraHdrSynthesizer$PlaneResult;)Landroid/graphics/Gainmap;

    move-result-object v1

    .line 1157
    if-eqz v1, :cond_4d

    .line 1158
    nop

    .line 1159
    invoke-virtual {v14, v1}, Landroid/graphics/Bitmap;->setGainmap(Landroid/graphics/Gainmap;)V

    .line 1160
    move-object/from16 v49, v1

    goto :goto_2e

    .line 1157
    :cond_4d
    const/16 v35, 0x0

    .line 1162
    :goto_2e
    move/from16 v16, v3

    move-object/from16 v1, v49

    goto :goto_30

    .line 1213
    :catchall_b
    move-exception v0

    move-object/from16 v14, v41

    goto/16 :goto_39

    .line 1150
    :cond_4e
    move-object/from16 v14, v41

    move/from16 v13, v44

    move/from16 v12, v48

    .line 1162
    if-eqz v1, :cond_50

    if-nez v49, :cond_50

    .line 1163
    invoke-static {v14}, Lcom/motorola/camera/custom/UltraHdrSynthesizer;->sampleQuarterPeakStats(Landroid/graphics/Bitmap;)[B

    move-result-object v2

    .line 1164
    iget v6, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    .line 1165
    if-eqz v9, :cond_4f

    move/from16 v16, v3

    iget-object v3, v9, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->ev100:Ljava/lang/Float;

    goto :goto_2f

    :cond_4f
    move/from16 v16, v3

    move-object/from16 v3, v34

    .line 1164
    :goto_2f
    invoke-static {v6, v5, v3}, Lcom/motorola/camera/custom/UltraHdrSynthesizer;->resolveSynthUhdrHeadroom(FZLjava/lang/Float;)F

    move-result v3

    .line 1166
    invoke-static {v1, v2, v13, v12, v3}, Lcom/motorola/camera/custom/UltraHdrSynthesizer;->computeFromQuarterPeakStats([B[BIIF)Lcom/motorola/camera/custom/UltraHdrSynthesizer$PlaneResult;

    move-result-object v1

    .line 1168
    invoke-static {v1}, Lcom/motorola/camera/custom/UltraHdrSynthesizer;->toAndroidGainmap(Lcom/motorola/camera/custom/UltraHdrSynthesizer$PlaneResult;)Landroid/graphics/Gainmap;

    move-result-object v1

    .line 1169
    if-eqz v1, :cond_51

    .line 1170
    nop

    .line 1171
    invoke-virtual {v14, v1}, Landroid/graphics/Bitmap;->setGainmap(Landroid/graphics/Gainmap;)V

    .line 1172
    goto :goto_30

    .line 1162
    :cond_50
    move/from16 v16, v3

    .line 1176
    :cond_51
    move-object/from16 v1, v49

    const/16 v35, 0x0

    :goto_30
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    array-length v3, v8

    invoke-direct {v2, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1177
    if-eqz v15, :cond_52

    if-eqz v1, :cond_52

    .line 1178
    iget v3, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    iget v6, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->intensity:I

    invoke-static {v1, v3, v6}, Lcom/motorola/camera/custom/CustomImagingBridge;->adaptGainmap(Landroid/graphics/Gainmap;II)V

    .line 1179
    invoke-virtual {v14, v1}, Landroid/graphics/Bitmap;->setGainmap(Landroid/graphics/Gainmap;)V

    .line 1181
    :cond_52
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v6, 0x62

    invoke-virtual {v14, v3, v6, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v3
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_d

    if-nez v3, :cond_53

    .line 1213
    :try_start_22
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_a

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1182
    return-void

    .line 1184
    :cond_53
    :try_start_23
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    .line 1185
    nop

    .line 1186
    if-eqz v37, :cond_54

    if-eqz v39, :cond_54

    const-string v3, " ltm=1"

    goto :goto_31

    :cond_54
    move-object/from16 v3, v20

    .line 1187
    :goto_31
    if-eqz v37, :cond_55

    if-eqz v5, :cond_55

    if-nez v39, :cond_55

    const-string v5, " backlit=1"

    goto :goto_32

    :cond_55
    move-object/from16 v5, v20

    .line 1188
    :goto_32
    if-eqz v37, :cond_56

    if-eqz v29, :cond_56

    if-nez v39, :cond_56

    const-string v6, " hl=1"

    goto :goto_33

    :cond_56
    move-object/from16 v6, v20

    .line 1189
    :goto_33
    if-eqz v37, :cond_57

    if-eqz v30, :cond_57

    const-string v8, " zsharp=1"

    goto :goto_34

    :cond_57
    move-object/from16 v8, v20

    .line 1190
    :goto_34
    const/4 v12, 0x2

    if-lt v0, v12, :cond_59

    if-eqz v62, :cond_58

    const-string v12, " gpuRaw=1"

    goto :goto_35

    :cond_58
    move-object/from16 v12, v20

    :goto_35
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v1

    const-string v1, " zslRaw="

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_36

    :cond_59
    move-object/from16 v17, v1

    move-object/from16 v0, v20

    .line 1191
    :goto_36
    if-eqz v35, :cond_5a

    const-string v1, " uhdr=synth"

    goto :goto_37

    :cond_5a
    move-object/from16 v1, v20

    .line 1192
    :goto_37
    if-eqz v63, :cond_5b

    const-string v20, " p3=1"

    :cond_5b
    move-object/from16 v12, v20

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1193
    if-eqz v11, :cond_5e

    .line 1194
    if-eqz v0, :cond_5c

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5c

    .line 1195
    invoke-virtual {v11, v10, v0}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1196
    const-string v1, "UserComment"

    invoke-virtual {v11, v1, v0}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 1198
    :cond_5c
    invoke-static {v11, v9}, Lcom/motorola/camera/custom/CustomImagingBridge;->stampCompassExif(Lcom/motorola/camera/photometadata/PhotoMetadata;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V

    .line 1199
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length v3, v2

    const/high16 v5, 0x10000

    add-int/2addr v3, v5

    invoke-direct {v1, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1200
    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const/4 v5, 0x0

    invoke-virtual {v11, v3, v1, v5}, Lcom/motorola/camera/photometadata/PhotoMetadata;->saveJpegAttributes(Ljava/io/InputStream;Ljava/io/OutputStream;Z)V

    .line 1201
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 1202
    if-nez v17, :cond_5d

    goto :goto_38

    :cond_5d
    invoke-static {v2, v1}, Lcom/motorola/camera/custom/CustomImagingBridge;->preserveGainmapExifSafe([B[B)[B

    move-result-object v1

    :goto_38
    move-object v2, v1

    .line 1204
    :cond_5e
    move-object/from16 v3, v60

    if-eqz v3, :cond_60

    if-eqz v15, :cond_60

    .line 1205
    iget v1, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    iget v4, v4, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->intensity:I

    invoke-static {v3, v15, v1, v4}, Lcom/motorola/camera/custom/CustomImagingBridge;->gradeDepthOriginal(Ljava/nio/ByteBuffer;Lcom/motorola/camera/custom/LookFilterEngine;II)[B

    move-result-object v1
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_d

    .line 1206
    if-nez v1, :cond_5f

    .line 1213
    :try_start_24
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_a

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1206
    return-void

    .line 1207
    :cond_5f
    move-object/from16 v15, v22

    :try_start_25
    iget-object v3, v15, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mAuxImages:Ljava/util/HashMap;

    sget-object v4, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord$AuxiliaryImage;->DEPTH_RENDER_ORIGINAL:Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord$AuxiliaryImage;

    .line 1208
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 1207
    invoke-virtual {v3, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1210
    :cond_60
    move-object/from16 v1, p0

    iget-object v1, v1, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->setByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 1211
    array-length v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Applied post-pass p="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, v59

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " lut="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v3, v16

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " bytes="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v3, v61

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_d

    move-object/from16 v1, v21

    :try_start_26
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_c

    .line 1213
    :try_start_27
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 1214
    goto :goto_40

    .line 1213
    :catchall_c
    move-exception v0

    goto :goto_3e

    :catchall_d
    move-exception v0

    :goto_39
    move-object/from16 v1, v21

    goto :goto_3e

    :catchall_e
    move-exception v0

    :goto_3a
    move-object v1, v7

    :goto_3b
    move-object/from16 v14, v41

    goto :goto_3e

    .line 1037
    :cond_61
    move-object v14, v3

    move-object v1, v7

    .line 1213
    :goto_3c
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_10

    .line 1218
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1037
    return-void

    .line 1213
    :catchall_f
    move-exception v0

    move-object v14, v3

    :goto_3d
    move-object v1, v7

    :goto_3e
    :try_start_28
    invoke-virtual {v14}, Landroid/graphics/Bitmap;->recycle()V

    .line 1214
    throw v0
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_10

    .line 1215
    :catchall_10
    move-exception v0

    goto :goto_3f

    :catchall_11
    move-exception v0

    move-object v1, v7

    .line 1216
    :goto_3f
    :try_start_29
    const-string v2, "applyCustomLutIfEnabled failed, keeping original JPEG"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_12

    .line 1218
    :goto_40
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1219
    nop

    .line 1220
    return-void

    .line 1218
    :catchall_12
    move-exception v0

    sget-object v1, Lcom/motorola/camera/custom/CustomImagingBridge;->JPEG_GRADING:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 1219
    throw v0

    .line 921
    :cond_62
    :goto_41
    return-void
.end method

.method private static applyLook(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IILcom/motorola/camera/custom/LookFilterEngine;IIFF)Z
    .locals 6

    .line 1316
    new-instance v5, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda5;

    invoke-direct {v5, p3, p5}, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/camera/custom/LookFilterEngine;I)V

    const/16 v3, 0x200

    const/4 v4, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-static/range {v0 .. v5}, Lcom/motorola/camera/custom/CustomImagingBridge;->gradeSurfaceInBatches(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IIIILcom/motorola/camera/custom/CustomImagingBridge$StripPixelProcessor;)Z

    move-result p0

    move-object p1, v0

    move p2, v1

    move p3, v2

    if-nez p0, :cond_0

    .line 1318
    const/4 p0, 0x0

    return p0

    .line 1320
    :cond_0
    invoke-static {p4}, Lcom/motorola/camera/custom/LookOptics;->needsPass(I)Z

    move-result p0

    if-nez p0, :cond_1

    .line 1321
    const/4 p0, 0x1

    return p0

    .line 1323
    :cond_1
    invoke-static/range {p1 .. p7}, Lcom/motorola/camera/custom/LookOptics;->prepare(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IIIIFF)Lcom/motorola/camera/custom/LookOptics;

    move-result-object p0

    .line 1324
    new-instance p6, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda6;

    invoke-direct {p6, p0}, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/camera/custom/LookOptics;)V

    const/16 p4, 0x200

    const/4 p5, 0x0

    invoke-static/range {p1 .. p6}, Lcom/motorola/camera/custom/CustomImagingBridge;->gradeSurfaceInBatches(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IIIILcom/motorola/camera/custom/CustomImagingBridge$StripPixelProcessor;)Z

    move-result p0

    return p0
.end method

.method public static applySessionParameterOverrides(Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 5

    .line 603
    const-string v0, "CustomImagingBridge"

    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isCurrentFrontCamera()Z

    move-result v1

    .line 604
    sput-object p0, Lcom/motorola/camera/custom/CustomImagingBridge;->lastTelemetryCameraId:Ljava/lang/String;

    .line 605
    sput-boolean v1, Lcom/motorola/camera/custom/CustomImagingBridge;->lastTelemetryFront:Z

    .line 606
    sget-object v2, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    .line 607
    if-eqz v1, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->ctwoRearTcs3408Layout()Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    move-result-object v3

    .line 606
    :goto_0
    invoke-static {v2, p0, v1, v3}, Lcom/motorola/camera/custom/TelemetryCollector;->onCameraActive(Landroid/content/Context;Ljava/lang/String;ZLcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)V

    .line 608
    invoke-static {}, Lcom/motorola/camera/custom/CompassHudController;->onModeChanged()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 611
    goto :goto_1

    .line 609
    :catchall_0
    move-exception v1

    .line 610
    const-string v2, "TelemetryCollector.onCameraActive skipped"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 612
    :goto_1
    if-eqz p1, :cond_5

    if-nez p0, :cond_1

    goto :goto_3

    .line 614
    :cond_1
    :try_start_1
    invoke-static {p0}, Lcom/motorola/camera/custom/MultiFrameBurstController;->beginSession(Ljava/lang/String;)I

    .line 615
    invoke-static {}, Lcom/motorola/camera/custom/VideoConfigHelper;->resetAwbSwitchTracker()V

    .line 617
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->getSelectedProfile()I

    move-result v1

    .line 618
    const/16 v2, 0x9

    if-eq v1, v2, :cond_2

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    .line 624
    return-void

    .line 627
    :cond_2
    invoke-static {p0}, Lcom/motorola/camera/settings/SettingsManager;->getCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 628
    if-nez p0, :cond_3

    return-void

    .line 629
    :cond_3
    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/motorola/camera/custom/CustomImagingBridge;->getKeyNames(Landroid/hardware/camera2/CameraCharacteristics;Z)Ljava/util/Set;

    move-result-object p0

    .line 630
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    return-void

    .line 632
    :cond_4
    const-string v1, "org.codeaurora.qcamera3.sessionParameters.EnableAutoHDR"

    const-class v2, Ljava/lang/Integer;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p1, p0, v1, v2, v4}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 633
    const-string v1, "org.codeaurora.qcamera3.sessionParameters.EnableMFHDR"

    const-class v2, Ljava/lang/Integer;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p1, p0, v1, v2, v4}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 634
    const-string v1, "org.codeaurora.qcamera3.sessionParameters.EnableVSR"

    const-class v2, Ljava/lang/Integer;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p1, p0, v1, v2, v4}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 635
    const-string v1, "org.codeaurora.qcamera3.sessionParameters.enableMFNRAIDEMode"

    const-class v2, Ljava/lang/Byte;

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-static {p1, p0, v1, v2, v4}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 636
    const-string v1, "org.codeaurora.qcamera3.sessionParameters.enableMCTFwithReferenceFrame"

    const-class v2, Ljava/lang/Byte;

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-static {p1, p0, v1, v2, v4}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V

    .line 637
    const-string v1, "org.codeaurora.qcamera3.sessionParameters.enableQLL"

    const-class v2, Ljava/lang/Integer;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1, p0, v1, v2, v3}, Lcom/motorola/camera/custom/CustomImagingBridge;->setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 640
    goto :goto_2

    .line 638
    :catchall_1
    move-exception p0

    .line 639
    const-string p1, "applySessionParameterOverrides failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 641
    :goto_2
    return-void

    .line 612
    :cond_5
    :goto_3
    return-void
.end method

.method public static applyVideoRequestOverrides(Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Builder;I)V
    .locals 3

    .line 2465
    if-eqz p1, :cond_a

    if-nez p0, :cond_0

    goto/16 :goto_4

    .line 2467
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/motorola/camera/settings/SettingsManager;->getCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 2468
    if-nez p0, :cond_1

    return-void

    .line 2470
    :cond_1
    nop

    .line 2471
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    .line 2472
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 2473
    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    .line 2474
    :cond_2
    invoke-static {}, Lcom/motorola/camera/custom/VideoConfigHelper;->latestVideoAeUpperFps()I

    move-result v0

    if-lez v0, :cond_3

    .line 2475
    invoke-static {}, Lcom/motorola/camera/custom/VideoConfigHelper;->latestVideoAeUpperFps()I

    move-result v0

    goto :goto_0

    .line 2474
    :cond_3
    const/16 v0, 0x1e

    .line 2478
    :goto_0
    invoke-static {}, Lcom/motorola/camera/custom/VideoConfigHelper;->resolveVideoEdgeMode()I

    move-result v1

    .line 2479
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->EDGE_AVAILABLE_EDGE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 2480
    invoke-static {v2, v1}, Lcom/motorola/camera/settings/SettingsHelper;->isContainedInArray([II)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2481
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 2484
    :cond_4
    invoke-static {v0}, Lcom/motorola/camera/custom/VideoConfigHelper;->resolveVideoNoiseReductionMode(I)I

    move-result v0

    .line 2485
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->NOISE_REDUCTION_AVAILABLE_NOISE_REDUCTION_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 2486
    invoke-static {v1, v0}, Lcom/motorola/camera/settings/SettingsHelper;->isContainedInArray([II)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 2487
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 2490
    :cond_5
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_OPTICAL_STABILIZATION:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 2491
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->LENS_OPTICAL_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 2492
    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isDualCaptureMode()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_7

    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isDualCaptureVideoMode()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_1

    :cond_6
    const/4 v1, 0x0

    goto :goto_2

    :cond_7
    :goto_1
    move v1, v2

    .line 2493
    :goto_2
    invoke-static {p0, v0, v1}, Lcom/motorola/camera/custom/VideoConfigHelper;->shouldSetVideoOis([ILjava/lang/Integer;Z)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 2494
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->LENS_OPTICAL_STABILIZATION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 2497
    :cond_8
    const/4 p0, 0x3

    if-ne p2, p0, :cond_9

    .line 2498
    invoke-static {}, Lcom/motorola/camera/custom/VideoConfigHelper;->nextVideoAwbLockOverride()Ljava/lang/Boolean;

    move-result-object p0

    .line 2499
    if-eqz p0, :cond_9

    .line 2500
    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, p2, p0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2505
    :cond_9
    goto :goto_3

    .line 2503
    :catchall_0
    move-exception p0

    .line 2504
    const-string p1, "CustomImagingBridge"

    const-string p2, "applyVideoRequestOverrides failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2506
    :goto_3
    return-void

    .line 2465
    :cond_a
    :goto_4
    return-void
.end method

.method public static applyVideoSnapshotOverrides(Ljava/lang/String;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 3

    .line 2509
    if-eqz p1, :cond_6

    if-nez p0, :cond_0

    goto :goto_2

    .line 2511
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/motorola/camera/settings/SettingsManager;->getCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 2512
    if-nez p0, :cond_1

    return-void

    .line 2514
    :cond_1
    nop

    .line 2515
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->get(Landroid/hardware/camera2/CaptureRequest$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;

    .line 2516
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 2517
    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    .line 2518
    :cond_2
    invoke-static {}, Lcom/motorola/camera/custom/VideoConfigHelper;->latestVideoAeUpperFps()I

    move-result v0

    if-lez v0, :cond_3

    .line 2519
    invoke-static {}, Lcom/motorola/camera/custom/VideoConfigHelper;->latestVideoAeUpperFps()I

    move-result v0

    goto :goto_0

    .line 2518
    :cond_3
    const/16 v0, 0x1e

    .line 2522
    :goto_0
    invoke-static {}, Lcom/motorola/camera/custom/VideoConfigHelper;->resolveVideoEdgeMode()I

    move-result v1

    .line 2523
    sget-object v2, Landroid/hardware/camera2/CameraCharacteristics;->EDGE_AVAILABLE_EDGE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v2}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 2524
    invoke-static {v2, v1}, Lcom/motorola/camera/settings/SettingsHelper;->isContainedInArray([II)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 2525
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->EDGE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 2528
    :cond_4
    invoke-static {v0}, Lcom/motorola/camera/custom/VideoConfigHelper;->resolveVideoNoiseReductionMode(I)I

    move-result v0

    .line 2529
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->NOISE_REDUCTION_AVAILABLE_NOISE_REDUCTION_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 2530
    invoke-static {p0, v0}, Lcom/motorola/camera/settings/SettingsHelper;->isContainedInArray([II)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 2531
    sget-object p0, Landroid/hardware/camera2/CaptureRequest;->NOISE_REDUCTION_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2535
    :cond_5
    goto :goto_1

    .line 2533
    :catchall_0
    move-exception p0

    .line 2534
    const-string p1, "CustomImagingBridge"

    const-string v0, "applyVideoSnapshotOverrides failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2536
    :goto_1
    return-void

    .line 2509
    :cond_6
    :goto_2
    return-void
.end method

.method private static arraySurface([II)Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;
    .locals 1

    .line 1340
    new-instance v0, Lcom/motorola/camera/custom/CustomImagingBridge$3;

    invoke-direct {v0, p0, p1}, Lcom/motorola/camera/custom/CustomImagingBridge$3;-><init>([II)V

    return-object v0
.end method

.method public static awaitCameraDataReadyForGallery(Lcom/motorola/camera/CameraData;)V
    .locals 11

    .line 2217
    if-nez p0, :cond_0

    return-void

    .line 2220
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/motorola/camera/CameraData;->getId()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2223
    nop

    .line 2224
    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gtz p0, :cond_1

    return-void

    .line 2228
    :cond_1
    move-wide v4, v2

    .line 2232
    :goto_0
    :try_start_1
    invoke-static {v0, v1}, Lcom/motorola/camera/saving/SaveImageService;->getProcessingCameraData(J)Lcom/motorola/camera/CameraData;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    .line 2235
    :goto_1
    nop

    .line 2236
    const-string v6, "CustomImagingBridge"

    if-nez p0, :cond_4

    .line 2237
    cmp-long p0, v4, v2

    if-eqz p0, :cond_3

    .line 2238
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xf4240

    div-long/2addr v2, v4

    .line 2239
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Gallery launch waited "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "ms for mediaId="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2241
    :cond_3
    return-void

    .line 2243
    :cond_4
    cmp-long p0, v4, v2

    if-nez p0, :cond_5

    .line 2244
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    goto :goto_2

    .line 2245
    :cond_5
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v4

    const-wide v9, 0x165a0bc00L

    cmp-long p0, v7, v9

    if-ltz p0, :cond_6

    .line 2246
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Gallery launch timed out waiting for mediaId="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v6, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2247
    return-void

    .line 2250
    :cond_6
    :goto_2
    const-wide/16 v6, 0x23

    :try_start_2
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    .line 2254
    nop

    .line 2255
    goto :goto_0

    .line 2251
    :catch_0
    move-exception p0

    .line 2252
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 2253
    return-void

    .line 2233
    :catchall_0
    move-exception p0

    .line 2234
    return-void

    .line 2221
    :catchall_1
    move-exception p0

    .line 2222
    return-void
.end method

.method private static bitmapSurface(Landroid/graphics/Bitmap;I)Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;
    .locals 1

    .line 1329
    new-instance v0, Lcom/motorola/camera/custom/CustomImagingBridge$2;

    invoke-direct {v0, p0, p1}, Lcom/motorola/camera/custom/CustomImagingBridge$2;-><init>(Landroid/graphics/Bitmap;I)V

    return-object v0
.end method

.method private static calibratedFocalLengthPx(Ljava/lang/String;F)F
    .locals 3

    .line 1459
    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    cmpl-float v0, p1, v1

    if-gtz v0, :cond_0

    goto :goto_0

    .line 1461
    :cond_0
    if-eqz p0, :cond_1

    .line 1462
    :try_start_0
    invoke-static {p0}, Lcom/motorola/camera/settings/SettingsManager;->getCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 1463
    if-eqz p0, :cond_1

    .line 1464
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    .line 1465
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/util/SizeF;

    .line 1466
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    if-lez v1, :cond_1

    if-eqz p0, :cond_1

    .line 1467
    invoke-virtual {p0}, Landroid/util/SizeF;->getWidth()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Landroid/util/SizeF;->getWidth()F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    .line 1468
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/util/SizeF;->getWidth()F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    div-float/2addr v0, p0

    mul-float/2addr p1, v0

    return p1

    .line 1472
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 1473
    const/high16 p0, 0x43fa0000    # 500.0f

    mul-float/2addr p1, p0

    return p1

    .line 1459
    :cond_2
    :goto_0
    return v1
.end method

.method private static captureKey(Lcom/motorola/camera/fsm/camera/record/CaptureRecord;)J
    .locals 10

    .line 329
    const-wide/16 v0, 0x0

    if-nez p0, :cond_0

    return-wide v0

    .line 330
    :cond_0
    iget-object v2, p0, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mSeqId:Lcom/motorola/camera/fsm/camera/record/SequenceIdentifier;

    const/16 v3, 0x20

    const-wide/32 v4, 0x7fffffff

    const-wide v6, 0xffffffffL

    if-eqz v2, :cond_2

    .line 331
    iget-object v2, p0, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mSeqId:Lcom/motorola/camera/fsm/camera/record/SequenceIdentifier;

    iget v2, v2, Lcom/motorola/camera/fsm/camera/record/SequenceIdentifier;->mSeqId:I

    int-to-long v8, v2

    and-long/2addr v6, v8

    .line 332
    iget-wide v8, p0, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mUUID:J

    and-long/2addr v4, v8

    shl-long v2, v4, v3

    .line 333
    or-long/2addr v2, v6

    .line 334
    cmp-long p0, v2, v0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x1

    :goto_0
    return-wide v2

    .line 336
    :cond_2
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    int-to-long v8, v2

    and-long/2addr v6, v8

    .line 337
    iget-wide v8, p0, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mUUID:J

    and-long/2addr v4, v8

    shl-long v2, v4, v3

    or-long/2addr v2, v6

    const-wide/high16 v4, -0x8000000000000000L

    or-long/2addr v2, v4

    .line 338
    cmp-long p0, v2, v0

    if-eqz p0, :cond_3

    goto :goto_1

    :cond_3
    const-wide/16 v2, -0x1

    :goto_1
    return-wide v2
.end method

.method private static checkAdspRpcReadable()Z
    .locals 3

    .line 144
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "/dev/adsprpc-smd"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 145
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v2, :cond_0

    .line 146
    return v0

    .line 148
    :cond_0
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 149
    nop

    .line 150
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 149
    const/4 v0, 0x1

    return v0

    .line 150
    :catchall_0
    move-exception v1

    .line 151
    return v0

    .line 153
    :catchall_1
    move-exception v1

    .line 154
    return v0
.end method

.method public static clearStockMeishePhotoFilter()V
    .locals 8

    .line 2345
    :try_start_0
    const-class v0, Lcom/motorola/camera/settings/SettingsManager;

    .line 2346
    const-string v1, "MEISHE_PHOTO_LUT_FILE_NAME"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2347
    const-string v3, "MCF_MEISHE_EFFECTS_MODE_PHOTO"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 2348
    const-string v4, "set"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-class v6, Ljava/lang/Object;

    const/4 v7, 0x1

    aput-object v6, v5, v7

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 2349
    const-string v4, "Original"

    filled-new-array {v1, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 2350
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2351
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 2352
    return-void
.end method

.method public static configureGalleryIntent(Landroid/content/Intent;Z)V
    .locals 1

    .line 2263
    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 2264
    :cond_0
    const-string p1, "exit_on_swipe"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2265
    return-void

    .line 2263
    :cond_1
    :goto_0
    return-void
.end method

.method private static decodeMutable([B)Landroid/graphics/Bitmap;
    .locals 3

    .line 1283
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 1284
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    .line 1285
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 1286
    const/4 v1, 0x0

    array-length v2, p0

    invoke-static {p0, v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static developRawWideGamutGpuOrCpu([IIII[FF[F[FZF[FIII[F)[I
    .locals 15

    .line 1686
    const/4 v0, 0x0

    sput-boolean v0, Lcom/motorola/camera/custom/CustomImagingBridge;->lastDevelopUsedGpu:Z

    .line 1687
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/custom/GpuComputeContext;->acquire()Lcom/motorola/camera/custom/GpuComputeContext$Scope;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1688
    if-eqz v1, :cond_2

    :try_start_1
    iget-boolean v0, v1, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->active:Z

    if-eqz v0, :cond_2

    iget-boolean v0, v1, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->computeSupported:Z

    if-eqz v0, :cond_2

    .line 1689
    invoke-static/range {p7 .. p8}, Lcom/motorola/camera/custom/CleanBayerRawProcessor;->sensorCcmToProPhoto([FZ)[F

    move-result-object v9

    .line 1690
    invoke-static/range {p8 .. p8}, Lcom/motorola/camera/custom/CleanBayerRawProcessor;->proPhotoToOutputMatrix(Z)[F

    move-result-object v10

    .line 1691
    move-object v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v14, p14

    invoke-static/range {v2 .. v14}, Lcom/motorola/camera/custom/GpuRawPipeline;->demosaicWideGamutGpu([IIII[FF[F[F[F[FII[F)[I

    move-result-object v0

    .line 1694
    if-eqz v0, :cond_2

    array-length v2, v0

    mul-int v3, p1, p2

    if-ne v2, v3, :cond_2

    .line 1695
    const/4 v2, 0x1

    sput-boolean v2, Lcom/motorola/camera/custom/CustomImagingBridge;->lastDevelopUsedGpu:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1696
    nop

    .line 1699
    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1696
    :cond_0
    return-object v0

    .line 1687
    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_1

    :try_start_3
    invoke-virtual {v1}, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v2

    .line 1699
    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 1700
    :cond_3
    :goto_1
    invoke-static/range {p0 .. p14}, Lcom/motorola/camera/custom/CleanBayerRawProcessor;->processRawToWideGamutArgb([IIII[FF[F[FZF[FIII[F)[I

    move-result-object p0

    return-object p0
.end method

.method static effectPreference(Ljava/lang/String;II)I
    .locals 2

    .line 116
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/PersistBehavior;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 117
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 118
    if-ltz p0, :cond_0

    if-gt p0, p2, :cond_0

    move p1, p0

    :cond_0
    return p1

    .line 119
    :catch_0
    move-exception p0

    .line 120
    return p1
.end method

.method private static evaluateAutoPostGates([B)I
    .locals 11

    .line 892
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 893
    const/4 v1, 0x4

    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 894
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 895
    array-length v1, p0

    const/4 v2, 0x0

    invoke-static {p0, v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 896
    if-nez v3, :cond_0

    return v2

    .line 898
    :cond_0
    :try_start_0
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    .line 899
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    .line 900
    const/16 p0, 0x10

    if-lt v6, p0, :cond_5

    if-ge v10, p0, :cond_1

    goto :goto_0

    .line 901
    :cond_1
    mul-int p0, v6, v10

    new-array v4, p0, [I

    .line 902
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    move v9, v6

    invoke-virtual/range {v3 .. v10}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 903
    nop

    .line 904
    invoke-static {v4, p0}, Lcom/motorola/camera/custom/AppleStyleToneEngine;->evaluateAutoLtmGate([II)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 905
    const/4 v2, 0x1

    .line 907
    :cond_2
    invoke-static {v4, p0}, Lcom/motorola/camera/custom/AppleStyleToneEngine;->evaluateAutoHighlightGate([II)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 908
    or-int/lit8 v2, v2, 0x2

    .line 910
    :cond_3
    invoke-static {v4, p0}, Lcom/motorola/camera/custom/AppleStyleToneEngine;->evaluateAutoBacklitSubjectGate([II)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_4

    .line 911
    or-int/lit8 v2, v2, 0x4

    .line 913
    :cond_4
    nop

    .line 915
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 913
    return v2

    .line 915
    :cond_5
    :goto_0
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 900
    return v2

    .line 915
    :catchall_0
    move-exception v0

    move-object p0, v0

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 916
    throw p0
.end method

.method public static evaluateFrontAfTimeout(Ljava/lang/String;Landroid/hardware/camera2/TotalCaptureResult;)I
    .locals 3

    .line 2369
    const/4 p0, 0x0

    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isCurrentFrontCamera()Z

    move-result v0

    .line 2370
    if-eqz v0, :cond_7

    if-nez p1, :cond_0

    goto :goto_4

    .line 2371
    :cond_0
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 2372
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 2373
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, p0

    .line 2374
    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_1

    :cond_2
    move p1, p0

    .line 2375
    :goto_1
    const/4 v1, 0x1

    invoke-static {v1, v0}, Lcom/motorola/camera/custom/FrontAfHelper;->applies(ZI)Z

    move-result v2

    if-nez v2, :cond_3

    return p0

    .line 2376
    :cond_3
    invoke-static {v1, v0}, Lcom/motorola/camera/custom/FrontAfHelper;->noteResult(ZI)I

    .line 2377
    invoke-static {v1, v0, p1}, Lcom/motorola/camera/custom/FrontAfHelper;->shouldCompleteCurrent(ZII)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_4

    .line 2378
    return v1

    .line 2380
    :cond_4
    const/4 v0, 0x2

    if-eq p1, v0, :cond_6

    const/4 v1, 0x4

    if-ne p1, v1, :cond_5

    goto :goto_2

    .line 2381
    :cond_5
    goto :goto_3

    :cond_6
    :goto_2
    move p0, v0

    .line 2380
    :goto_3
    return p0

    .line 2370
    :cond_7
    :goto_4
    return p0

    .line 2382
    :catchall_0
    move-exception p1

    .line 2383
    return p0
.end method

.method public static exportCleanBayerJpeg(Ljava/nio/ByteBuffer;Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)V
    .locals 10

    .line 1847
    if-eqz p0, :cond_b

    if-eqz p1, :cond_b

    if-eqz p3, :cond_b

    if-nez p2, :cond_0

    goto/16 :goto_6

    .line 1848
    :cond_0
    iget v2, p3, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mWidth:I

    .line 1849
    iget v3, p3, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mHeight:I

    .line 1850
    invoke-static {p3}, Lcom/motorola/camera/custom/CustomImagingBridge;->getOrResolveForContainer(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object v6

    .line 1851
    iget-object v0, v6, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->resolved:[I

    const/4 v1, 0x6

    aget v0, v0, v1

    if-nez v0, :cond_1

    return-void

    .line 1852
    :cond_1
    const-string v9, "CustomImagingBridge"

    if-lez v2, :cond_a

    if-lez v3, :cond_a

    int-to-long v0, v2

    int-to-long v4, v3

    mul-long/2addr v0, v4

    const-wide/32 v4, 0x1312d00

    cmp-long v4, v0, v4

    if-lez v4, :cond_2

    goto/16 :goto_5

    .line 1857
    :cond_2
    const-wide/16 v4, 0x5

    mul-long/2addr v0, v4

    const-wide/16 v4, 0x4

    :try_start_0
    div-long/2addr v0, v4

    .line 1858
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    int-to-long v4, v4

    cmp-long v4, v4, v0

    if-gez v4, :cond_3

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v4

    int-to-long v4, v4

    cmp-long v0, v4, v0

    if-gez v0, :cond_3

    .line 1859
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Raw buffer too small: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v9, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1860
    return-void

    .line 1862
    :cond_3
    iget-object v0, p3, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    .line 1863
    if-eqz v0, :cond_9

    iget-object v1, v0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    if-eqz v1, :cond_9

    iget-object v1, v0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    iget-object v1, v1, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mMediaFile:Lcom/motorola/camera/storage/MediaFile;

    if-nez v1, :cond_4

    goto/16 :goto_3

    .line 1864
    :cond_4
    iget-object v0, v0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    iget-object v0, v0, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mMediaFile:Lcom/motorola/camera/storage/MediaFile;

    invoke-interface {v0}, Lcom/motorola/camera/storage/MediaFile;->asSharedMediaFile()Lcom/motorola/camera/storage/backend/MediaStoreFile;

    move-result-object v0

    .line 1865
    if-eqz v0, :cond_8

    iget-object v1, v0, Lcom/motorola/camera/storage/backend/MediaStoreFile;->mediaFilePath:Lcom/motorola/camera/storage/MediaFilePath;

    if-nez v1, :cond_5

    goto :goto_2

    .line 1867
    :cond_5
    iget-object v1, p3, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mFileName:Lcom/motorola/camera/saving/FileName;

    if-eqz v1, :cond_6

    iget-object p3, p3, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mFileName:Lcom/motorola/camera/saving/FileName;

    invoke-virtual {p3}, Lcom/motorola/camera/saving/FileName;->getName()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_6
    const-string p3, "IMG_CLEAN"

    .line 1868
    :goto_0
    const-string v1, ".dng"

    invoke-virtual {p3, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "_CLEAN.jpg"

    if-eqz v1, :cond_7

    .line 1869
    :try_start_1
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    const/4 v5, 0x0

    invoke-virtual {p3, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    move-object v7, p3

    goto :goto_1

    .line 1870
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    move-object v7, p3

    .line 1871
    :goto_1
    iget-object p3, v0, Lcom/motorola/camera/storage/backend/MediaStoreFile;->mediaFilePath:Lcom/motorola/camera/storage/MediaFilePath;

    invoke-virtual {p3, v7}, Lcom/motorola/camera/storage/MediaFilePath;->withFileName(Ljava/lang/String;)Lcom/motorola/camera/storage/MediaFilePath;

    move-result-object v8

    .line 1872
    invoke-static {p0}, Lcom/motorola/camera/custom/CustomImagingBridge;->toByteArray(Ljava/nio/ByteBuffer;)[B

    move-result-object v1

    .line 1874
    sget-object p0, Lcom/motorola/camera/custom/CustomImagingBridge;->RAW_EXPORT_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda0;

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v8}, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda0;-><init>([BIILandroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Lcom/motorola/camera/storage/MediaFilePath;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1878
    goto :goto_4

    .line 1865
    :cond_8
    :goto_2
    return-void

    .line 1863
    :cond_9
    :goto_3
    return-void

    .line 1876
    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 1877
    const-string p1, "exportCleanBayerJpeg dispatch failed (DNG unaffected)"

    invoke-static {v9, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1879
    :goto_4
    return-void

    .line 1853
    :cond_a
    :goto_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Skip CleanBayerRaw for unsupported size "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "x"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v9, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1854
    return-void

    .line 1847
    :cond_b
    :goto_6
    return-void
.end method

.method private static extractCameraId(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2557
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 2558
    :cond_0
    const/4 p1, 0x0

    if-eqz p0, :cond_4

    iget-object v0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    if-nez v0, :cond_1

    goto :goto_0

    .line 2559
    :cond_1
    iget-object v0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object v0, v0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mImageDataHolder:Lcom/motorola/camera/saving/ImageDataHolder;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object v0, v0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mImageDataHolder:Lcom/motorola/camera/saving/ImageDataHolder;

    iget-object v0, v0, Lcom/motorola/camera/saving/ImageDataHolder;->mCameraId:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 2560
    iget-object p0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object p0, p0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mImageDataHolder:Lcom/motorola/camera/saving/ImageDataHolder;

    iget-object p0, p0, Lcom/motorola/camera/saving/ImageDataHolder;->mCameraId:Ljava/lang/String;

    return-object p0

    .line 2562
    :cond_2
    iget-object p0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object p0, p0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    .line 2563
    if-eqz p0, :cond_3

    iget-object v0, p0, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mCameraId:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object p0, p0, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mCameraId:Ljava/lang/String;

    return-object p0

    .line 2565
    :cond_3
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/SettingsManager;->getCurrentCameraId()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 2566
    :catchall_0
    move-exception p0

    .line 2567
    return-object p1

    .line 2558
    :cond_4
    :goto_0
    return-object p1
.end method

.method private static extractCaptureResult(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)Landroid/hardware/camera2/TotalCaptureResult;
    .locals 4

    .line 2539
    const/4 v0, 0x0

    if-eqz p0, :cond_4

    iget-object v1, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    if-nez v1, :cond_0

    goto :goto_1

    .line 2540
    :cond_0
    iget-object v1, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object v1, v1, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mImageDataHolder:Lcom/motorola/camera/saving/ImageDataHolder;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object v1, v1, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mImageDataHolder:Lcom/motorola/camera/saving/ImageDataHolder;

    iget-object v1, v1, Lcom/motorola/camera/saving/ImageDataHolder;->mResult:Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz v1, :cond_1

    .line 2541
    iget-object p0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object p0, p0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mImageDataHolder:Lcom/motorola/camera/saving/ImageDataHolder;

    iget-object p0, p0, Lcom/motorola/camera/saving/ImageDataHolder;->mResult:Landroid/hardware/camera2/TotalCaptureResult;

    return-object p0

    .line 2543
    :cond_1
    iget-object p0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object p0, p0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    .line 2544
    instance-of v1, p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;

    if-eqz v1, :cond_3

    .line 2545
    check-cast p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;

    .line 2546
    iget-object v1, p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mCaptureHolders:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v1, :cond_3

    .line 2547
    iget-object v1, p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mCaptureHolders:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_3

    .line 2548
    iget-object v2, p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mCaptureHolders:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/camera/saving/CaptureHolder;

    .line 2549
    if-eqz v2, :cond_2

    iget-object v3, v2, Lcom/motorola/camera/saving/CaptureHolder;->mResult:Landroid/hardware/camera2/TotalCaptureResult;

    if-eqz v3, :cond_2

    iget-object p0, v2, Lcom/motorola/camera/saving/CaptureHolder;->mResult:Landroid/hardware/camera2/TotalCaptureResult;

    return-object p0

    .line 2547
    :cond_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 2553
    :cond_3
    return-object v0

    .line 2539
    :cond_4
    :goto_1
    return-object v0
.end method

.method private static extractCcm(Landroid/hardware/camera2/params/ColorSpaceTransform;)[F
    .locals 4

    .line 2159
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 2160
    :cond_0
    const/16 v0, 0x9

    new-array v1, v0, [Landroid/util/Rational;

    .line 2161
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/hardware/camera2/params/ColorSpaceTransform;->copyElements([Landroid/util/Rational;I)V

    .line 2162
    new-array p0, v0, [F

    .line 2163
    nop

    :goto_0
    if-ge v2, v0, :cond_3

    .line 2164
    aget-object v3, v1, v2

    if-eqz v3, :cond_1

    aget-object v3, v1, v2

    invoke-virtual {v3}, Landroid/util/Rational;->floatValue()F

    move-result v3

    goto :goto_1

    :cond_1
    rem-int/lit8 v3, v2, 0x4

    if-nez v3, :cond_2

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    aput v3, p0, v2

    .line 2163
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2166
    :cond_3
    return-object p0
.end method

.method private static extractTelemetryShotId(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2652
    nop

    .line 2653
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    if-eqz p0, :cond_1

    iget-object v0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mFileName:Lcom/motorola/camera/saving/FileName;

    if-eqz v0, :cond_1

    .line 2654
    iget-object p1, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mFileName:Lcom/motorola/camera/saving/FileName;

    invoke-virtual {p1}, Lcom/motorola/camera/saving/FileName;->getName()Ljava/lang/String;

    move-result-object p1

    .line 2656
    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    if-eqz p0, :cond_3

    iget-object v0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object v0, v0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object v0, v0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    iget-object v0, v0, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mFileName:Lcom/motorola/camera/saving/FileName;

    if-eqz v0, :cond_3

    .line 2659
    iget-object p0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object p0, p0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    iget-object p0, p0, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mFileName:Lcom/motorola/camera/saving/FileName;

    invoke-virtual {p0}, Lcom/motorola/camera/saving/FileName;->getName()Ljava/lang/String;

    move-result-object p1

    .line 2661
    :cond_3
    return-object p1
.end method

.method private static getKeyNames(Landroid/hardware/camera2/CameraCharacteristics;Z)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/camera2/CameraCharacteristics;",
            "Z)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 559
    if-nez p0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p0

    return-object p0

    .line 560
    :cond_0
    if-eqz p1, :cond_1

    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->SES_KEY_CACHE:Ljava/util/Map;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->REQ_KEY_CACHE:Ljava/util/Map;

    .line 561
    :goto_0
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    .line 562
    if-eqz v1, :cond_2

    return-object v1

    .line 563
    :cond_2
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 564
    nop

    .line 566
    const/4 v2, 0x0

    if-eqz p1, :cond_3

    .line 567
    :try_start_0
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCharacteristics;->getAvailableSessionKeys()Ljava/util/List;

    move-result-object v3

    goto :goto_1

    .line 568
    :cond_3
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCharacteristics;->getAvailableCaptureRequestKeys()Ljava/util/List;

    move-result-object v3

    .line 569
    :goto_1
    if-eqz v3, :cond_5

    .line 570
    nop

    .line 571
    const/4 v2, 0x1

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 572
    if-eqz v4, :cond_4

    invoke-virtual {v4}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 573
    invoke-virtual {v4}, Landroid/hardware/camera2/CaptureRequest$Key;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 575
    :cond_4
    goto :goto_2

    .line 577
    :catchall_0
    move-exception v3

    :cond_5
    nop

    .line 578
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 579
    if-eqz v2, :cond_7

    if-eqz p1, :cond_6

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7

    .line 580
    :cond_6
    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 582
    :cond_7
    return-object v1
.end method

.method private static getOrComputeDecision(Lcom/motorola/camera/fsm/camera/record/CaptureRecord;Lcom/motorola/camera/mcf/Mcf$SceneMode;ZZ)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;
    .locals 5

    .line 423
    if-nez p0, :cond_1

    .line 424
    nop

    .line 425
    if-nez p1, :cond_0

    .line 427
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/mcfmanagers/SceneModeManager;->getCurrentScene()Lcom/motorola/camera/mcf/Mcf$SceneMode;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 428
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 430
    :cond_0
    :goto_1
    invoke-static {p1, p2, p3}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveDecision(Lcom/motorola/camera/mcf/Mcf$SceneMode;ZZ)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object p0

    return-object p0

    .line 432
    :cond_1
    invoke-static {p0}, Lcom/motorola/camera/custom/CustomImagingBridge;->captureKey(Lcom/motorola/camera/fsm/camera/record/CaptureRecord;)J

    move-result-wide v0

    .line 433
    sget-object v2, Lcom/motorola/camera/custom/CustomImagingBridge;->SHOT_CACHE:Ljava/util/Map;

    monitor-enter v2

    .line 434
    :try_start_1
    sget-object v3, Lcom/motorola/camera/custom/CustomImagingBridge;->RECORD_DECISIONS:Ljava/util/Map;

    invoke-interface {v3, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    .line 435
    if-eqz v3, :cond_2

    .line 436
    monitor-exit v2

    return-object v3

    .line 438
    :cond_2
    sget-object v3, Lcom/motorola/camera/custom/CustomImagingBridge;->SHOT_CACHE:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    .line 439
    if-eqz v3, :cond_3

    .line 440
    sget-object p1, Lcom/motorola/camera/custom/CustomImagingBridge;->RECORD_DECISIONS:Ljava/util/Map;

    invoke-interface {p1, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 441
    monitor-exit v2

    return-object v3

    .line 443
    :cond_3
    nop

    .line 444
    nop

    .line 445
    instance-of v3, p0, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;

    if-eqz v3, :cond_5

    .line 446
    move-object v3, p0

    check-cast v3, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;

    .line 447
    if-nez p1, :cond_4

    iget-object p1, v3, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mSceneMode:Lcom/motorola/camera/mcf/Mcf$SceneMode;

    .line 448
    :cond_4
    iget-boolean v3, v3, Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;->mIsFlash:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v3, :cond_5

    const/4 p2, 0x1

    .line 450
    :cond_5
    if-nez p1, :cond_6

    .line 452
    :try_start_2
    invoke-static {}, Lcom/motorola/camera/mcfmanagers/SceneModeManager;->getCurrentScene()Lcom/motorola/camera/mcf/Mcf$SceneMode;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 453
    :goto_2
    goto :goto_3

    :catchall_1
    move-exception v3

    goto :goto_2

    .line 455
    :cond_6
    :goto_3
    :try_start_3
    invoke-static {p1, p2, p3}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveDecision(Lcom/motorola/camera/mcf/Mcf$SceneMode;ZZ)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object p1

    .line 456
    sget-object p2, Lcom/motorola/camera/custom/CustomImagingBridge;->RECORD_DECISIONS:Ljava/util/Map;

    invoke-interface {p2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    sget-object p0, Lcom/motorola/camera/custom/CustomImagingBridge;->SHOT_CACHE:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    monitor-exit v2

    return-object p1

    .line 459
    :catchall_2
    move-exception p0

    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p0
.end method

.method private static getOrResolveForContainer(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;
    .locals 3

    .line 463
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    iget-object v1, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    if-eqz v1, :cond_0

    .line 464
    iget-object p0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object p0, p0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    goto :goto_0

    .line 465
    :cond_0
    move-object p0, v0

    .line 466
    :goto_0
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFlashExpectedSafe()Z

    move-result v1

    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->isUiSpecialModeSafe()Z

    move-result v2

    invoke-static {p0, v0, v1, v2}, Lcom/motorola/camera/custom/CustomImagingBridge;->getOrComputeDecision(Lcom/motorola/camera/fsm/camera/record/CaptureRecord;Lcom/motorola/camera/mcf/Mcf$SceneMode;ZZ)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object p0

    return-object p0
.end method

.method static getProfileShortLabel(Landroid/content/Context;I)Ljava/lang/String;
    .locals 4

    .line 286
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    .line 287
    :goto_0
    nop

    .line 288
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 289
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    sget-object v2, Lcom/motorola/camera/custom/CustomImagingBridge;->PROFILE_VALUES:[Ljava/lang/CharSequence;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    .line 290
    sget-object v2, Lcom/motorola/camera/custom/CustomImagingBridge;->PROFILE_VALUES:[Ljava/lang/CharSequence;

    aget-object v2, v2, v1

    invoke-interface {v2, p1}, Ljava/lang/CharSequence;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 291
    nop

    .line 292
    goto :goto_2

    .line 289
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    move v1, v0

    .line 295
    :goto_2
    if-eqz p0, :cond_4

    .line 296
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    .line 297
    if-eqz p1, :cond_3

    const-string v2, "array"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v3, "port_profile_shorts"

    invoke-virtual {p1, v3, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    goto :goto_3

    :cond_3
    move p0, v0

    .line 298
    :goto_3
    if-eqz p0, :cond_4

    .line 299
    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 300
    if-eqz p0, :cond_4

    array-length p1, p0

    if-ge v1, p1, :cond_4

    .line 301
    aget-object p0, p0, v1

    return-object p0

    .line 305
    :cond_4
    sget-object p0, Lcom/motorola/camera/custom/CustomImagingBridge;->PROFILE_LABELS:[Ljava/lang/CharSequence;

    aget-object p0, p0, v1

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    .line 306
    const/16 p1, 0x28

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 307
    if-lez p1, :cond_5

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getSelectedProfile()I
    .locals 4

    .line 312
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/PersistBehavior;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 313
    if-nez v1, :cond_0

    return v0

    .line 314
    :cond_0
    const-string v2, "com.motorola.camera.post_processing_profile"

    const-string v3, "0"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/motorola/camera/custom/CustomImagingBridge;->parseProfileIndex(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 315
    :catchall_0
    move-exception v1

    .line 316
    return v0
.end method

.method private static gradeDepthOriginal(Ljava/nio/ByteBuffer;Lcom/motorola/camera/custom/LookFilterEngine;II)[B
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1291
    invoke-static {p0}, Lcom/motorola/camera/custom/CustomImagingBridge;->toByteArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    .line 1292
    invoke-static {p0}, Lcom/motorola/camera/custom/CustomImagingBridge;->decodeMutable([B)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1293
    const/4 v0, 0x0

    if-nez v1, :cond_0

    return-object v0

    .line 1295
    :cond_0
    :try_start_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_1

    .line 1309
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1295
    return-object v0

    .line 1296
    :cond_1
    :try_start_1
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->hasGainmap()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getGainmap()Landroid/graphics/Gainmap;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v2, v0

    .line 1297
    :goto_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    .line 1298
    invoke-static {v1, v4}, Lcom/motorola/camera/custom/CustomImagingBridge;->bitmapSurface(Landroid/graphics/Bitmap;I)Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;

    move-result-object v3

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x3f800000    # 1.0f

    move-object v6, p1

    move v7, p2

    move v8, p3

    invoke-static/range {v3 .. v10}, Lcom/motorola/camera/custom/CustomImagingBridge;->applyLook(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IILcom/motorola/camera/custom/LookFilterEngine;IIFF)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_3

    .line 1309
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1298
    return-object v0

    .line 1299
    :cond_3
    :try_start_2
    invoke-static {v2, v7, v8}, Lcom/motorola/camera/custom/CustomImagingBridge;->adaptGainmap(Landroid/graphics/Gainmap;II)V

    .line 1300
    if-eqz v2, :cond_4

    invoke-virtual {v1, v2}, Landroid/graphics/Bitmap;->setGainmap(Landroid/graphics/Gainmap;)V

    .line 1301
    :cond_4
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    array-length p2, p0

    invoke-direct {p1, p2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1302
    sget-object p2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 p3, 0x62

    invoke-virtual {v1, p2, p3, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez p2, :cond_5

    .line 1309
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1302
    return-object v0

    .line 1303
    :cond_5
    :try_start_3
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 1304
    new-instance p2, Lcom/motorola/camera/photometadata/PhotoMetadata;

    new-instance p3, Ljava/io/ByteArrayInputStream;

    invoke-direct {p3, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p2, p3}, Lcom/motorola/camera/photometadata/PhotoMetadata;-><init>(Ljava/io/InputStream;)V

    .line 1305
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    array-length p3, p1

    invoke-direct {p0, p3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1306
    new-instance p3, Ljava/io/ByteArrayInputStream;

    invoke-direct {p3, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const/4 v0, 0x0

    invoke-virtual {p2, p3, p0, v0}, Lcom/motorola/camera/photometadata/PhotoMetadata;->saveJpegAttributes(Ljava/io/InputStream;Ljava/io/OutputStream;Z)V

    .line 1307
    if-nez v2, :cond_6

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    goto :goto_1

    :cond_6
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    invoke-static {p1, p0}, Lcom/motorola/camera/custom/GainmapJpeg;->withExif([B[B)[B

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1309
    :goto_1
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1307
    return-object p0

    .line 1309
    :catchall_0
    move-exception v0

    move-object p0, v0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 1310
    throw p0
.end method

.method public static gradePixelBufferStrips([IIIIII)Z
    .locals 6

    .line 1442
    if-eqz p0, :cond_2

    if-lez p1, :cond_2

    if-lez p2, :cond_2

    if-lez p3, :cond_2

    if-gtz p5, :cond_0

    goto :goto_0

    .line 1443
    :cond_0
    array-length v0, p0

    mul-int v1, p1, p2

    if-ge v0, v1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 1444
    :cond_1
    new-instance v0, Lcom/motorola/camera/custom/CustomImagingBridge$4;

    invoke-direct {v0, p0, p1}, Lcom/motorola/camera/custom/CustomImagingBridge$4;-><init>([II)V

    new-instance v5, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda4;

    invoke-direct {v5, p5, p1, p2}, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda4;-><init>(III)V

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-static/range {v0 .. v5}, Lcom/motorola/camera/custom/CustomImagingBridge;->gradeSurfaceInBatches(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IIIILcom/motorola/camera/custom/CustomImagingBridge$StripPixelProcessor;)Z

    move-result p0

    return p0

    .line 1442
    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static gradeSurfaceInBatches(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IIIILcom/motorola/camera/custom/CustomImagingBridge$StripPixelProcessor;)Z
    .locals 26

    .line 1365
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    if-eqz v0, :cond_a

    if-eqz p5, :cond_a

    if-lez p1, :cond_a

    if-lez v1, :cond_a

    if-gtz v2, :cond_0

    const/16 v22, 0x1

    goto/16 :goto_8

    .line 1366
    :cond_0
    const/4 v4, 0x0

    move/from16 v5, p4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 1368
    new-instance v6, Ljava/util/ArrayList;

    const/4 v7, 0x4

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 1369
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 1370
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 1371
    nop

    .line 1372
    nop

    .line 1373
    nop

    .line 1375
    move v13, v1

    move v11, v4

    move v14, v11

    const/4 v12, 0x0

    :goto_0
    if-ge v11, v1, :cond_9

    .line 1376
    sub-int v15, v1, v11

    invoke-static {v2, v15}, Ljava/lang/Math;->min(II)I

    move-result v15

    .line 1377
    sub-int v10, v11, v5

    invoke-static {v4, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 1378
    const/16 v22, 0x1

    add-int v3, v11, v15

    add-int v7, v3, v5

    invoke-static {v1, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 1379
    sub-int v4, v7, v10

    .line 1380
    sub-int v16, v11, v10

    mul-int v2, v16, p1

    .line 1381
    move/from16 v24, v14

    mul-int v14, p1, v4

    new-array v14, v14, [I

    .line 1382
    move/from16 v25, v5

    const/4 v5, 0x0

    invoke-interface {v0, v10, v4, v14, v5}, Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;->readRows(II[II)V

    .line 1384
    if-eqz v12, :cond_2

    add-int v5, v13, v24

    if-ge v10, v5, :cond_2

    .line 1385
    invoke-static {v10, v13}, Ljava/lang/Math;->max(II)I

    move-result v16

    .line 1386
    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 1387
    sub-int v5, v5, v16

    .line 1388
    if-lez v5, :cond_1

    .line 1389
    sub-int v7, v16, v13

    mul-int v7, v7, p1

    sub-int v16, v16, v10

    move/from16 v20, v4

    mul-int v4, v16, p1

    mul-int v5, v5, p1

    invoke-static {v12, v7, v14, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1

    .line 1388
    :cond_1
    move/from16 v20, v4

    goto :goto_1

    .line 1384
    :cond_2
    move/from16 v20, v4

    .line 1395
    :goto_1
    invoke-interface {v6, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1396
    filled-new-array {v11, v15, v2}, [I

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1397
    nop

    .line 1398
    nop

    .line 1399
    sget-object v2, Lcom/motorola/camera/custom/CustomImagingBridge;->LUT_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v16, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda1;

    move/from16 v19, p1

    move-object/from16 v17, p5

    move/from16 v21, v10

    move-object/from16 v18, v14

    invoke-direct/range {v16 .. v21}, Lcom/motorola/camera/custom/CustomImagingBridge$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/camera/custom/CustomImagingBridge$StripPixelProcessor;[IIII)V

    move-object/from16 v4, v16

    invoke-interface {v2, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1402
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x4

    if-eq v2, v4, :cond_4

    if-lt v3, v1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    move/from16 v2, v22

    .line 1403
    :goto_3
    if-eqz v2, :cond_8

    .line 1404
    nop

    .line 1405
    nop

    .line 1406
    nop

    .line 1407
    nop

    .line 1408
    if-ge v3, v1, :cond_5

    if-lez v25, :cond_5

    .line 1409
    move/from16 v2, v25

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 1410
    sub-int/2addr v3, v5

    .line 1411
    mul-int v7, p1, v5

    new-array v7, v7, [I

    .line 1412
    const/4 v10, 0x0

    invoke-interface {v0, v3, v5, v7, v10}, Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;->readRows(II[II)V

    move v14, v5

    move-object v12, v7

    move v13, v3

    goto :goto_4

    .line 1408
    :cond_5
    move/from16 v2, v25

    .line 1414
    const/4 v12, 0x0

    const/4 v14, 0x0

    move v13, v3

    :goto_4
    const/4 v5, 0x0

    :goto_5
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v3

    if-ge v5, v3, :cond_7

    .line 1416
    :try_start_0
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/Future;

    invoke-interface {v3}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1425
    nop

    .line 1426
    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 1427
    const/16 v23, 0x0

    aget v7, v3, v23

    aget v10, v3, v22

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [I

    const/16 v16, 0x2

    aget v3, v3, v16

    invoke-interface {v0, v7, v10, v15, v3}, Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;->writeRows(II[II)V

    .line 1414
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 1423
    :catch_0
    move-exception v0

    .line 1424
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1417
    :catch_1
    move-exception v0

    .line 1418
    add-int/lit8 v5, v5, 0x1

    :goto_6
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_6

    .line 1419
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Future;

    move/from16 v1, v22

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 1418
    add-int/lit8 v5, v5, 0x1

    const/16 v22, 0x1

    goto :goto_6

    .line 1421
    :cond_6
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 1422
    const/16 v23, 0x0

    return v23

    .line 1429
    :cond_7
    const/16 v23, 0x0

    .line 1430
    nop

    .line 1431
    nop

    .line 1432
    invoke-interface {v6}, Ljava/util/List;->clear()V

    .line 1433
    invoke-interface {v8}, Ljava/util/List;->clear()V

    .line 1434
    invoke-interface {v9}, Ljava/util/List;->clear()V

    goto :goto_7

    .line 1403
    :cond_8
    move/from16 v2, v25

    const/16 v23, 0x0

    move/from16 v14, v24

    .line 1375
    :goto_7
    add-int v11, v11, p3

    move v5, v2

    move v7, v4

    move/from16 v4, v23

    move/from16 v2, p3

    goto/16 :goto_0

    .line 1437
    :cond_9
    const/16 v22, 0x1

    return v22

    .line 1365
    :cond_a
    const/16 v22, 0x1

    :goto_8
    return v22
.end method

.method public static initPostProcPreference(Landroidx/preference/PreferenceFragmentCompat;)V
    .locals 6

    .line 258
    const-string v0, "com.motorola.camera.post_processing_profile"

    if-nez p0, :cond_0

    return-void

    .line 260
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroidx/preference/PreferenceFragmentCompat;->findPreference(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/ListPreference;

    .line 261
    if-nez v1, :cond_1

    return-void

    .line 262
    :cond_1
    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Landroidx/preference/PreferenceFragmentCompat;->getContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_2
    sget-object p0, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    .line 263
    :goto_0
    sget-object v2, Lcom/motorola/camera/custom/CustomImagingBridge;->PROFILE_LABELS:[Ljava/lang/CharSequence;

    .line 264
    if-eqz p0, :cond_4

    .line 265
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 266
    if-eqz v3, :cond_3

    const-string v4, "port_postproc_entries"

    const-string v5, "array"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, v4, v5, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    .line 267
    :goto_1
    if-eqz p0, :cond_4

    .line 268
    invoke-virtual {v3, p0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 269
    if-eqz p0, :cond_4

    array-length v3, p0

    sget-object v4, Lcom/motorola/camera/custom/CustomImagingBridge;->PROFILE_VALUES:[Ljava/lang/CharSequence;

    array-length v4, v4

    if-ne v3, v4, :cond_4

    .line 270
    move-object v2, p0

    .line 274
    :cond_4
    invoke-virtual {v1, v2}, Landroidx/preference/ListPreference;->setEntries([Ljava/lang/CharSequence;)V

    .line 275
    sget-object p0, Lcom/motorola/camera/custom/CustomImagingBridge;->PROFILE_VALUES:[Ljava/lang/CharSequence;

    iput-object p0, v1, Landroidx/preference/ListPreference;->mEntryValues:[Ljava/lang/CharSequence;

    .line 276
    invoke-static {}, Lcom/motorola/camera/settings/PersistBehavior;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 277
    const-string v2, "0"

    if-eqz p0, :cond_5

    :try_start_1
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_5
    invoke-static {v2}, Lcom/motorola/camera/custom/CustomImagingBridge;->parseProfileIndex(Ljava/lang/String;)I

    move-result p0

    .line 278
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/preference/ListPreference;->setValue(Ljava/lang/String;)V

    .line 279
    invoke-static {p0}, Lcom/motorola/camera/custom/ScenePostProcSelector;->isProtectedProfile(I)Z

    move-result p0

    invoke-static {p0}, Lcom/motorola/camera/custom/LiveLookPreview;->setProfilePaused(Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 282
    goto :goto_2

    .line 280
    :catchall_0
    move-exception p0

    .line 281
    const-string v0, "CustomImagingBridge"

    const-string v1, "initPostProcPreference failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 283
    :goto_2
    return-void
.end method

.method public static initializeEffects(Landroid/content/Context;)V
    .locals 3

    .line 100
    sput-object p0, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    .line 101
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->getSelectedProfile()I

    move-result v0

    invoke-static {v0}, Lcom/motorola/camera/custom/ScenePostProcSelector;->isProtectedProfile(I)Z

    move-result v0

    invoke-static {v0}, Lcom/motorola/camera/custom/LiveLookPreview;->setProfilePaused(Z)V

    .line 102
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    .line 103
    new-instance v0, Ljava/io/File;

    const-string v1, "look-shader-v2-2.1.1"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 104
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    .line 105
    new-instance v1, Ljava/io/File;

    const-string v2, "shader-cache.bin"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 107
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 110
    :cond_1
    goto :goto_0

    .line 108
    :catch_0
    move-exception p0

    .line 112
    :cond_2
    :goto_0
    return-void
.end method

.method public static isCustomLutActive()Z
    .locals 1

    .line 825
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveDecisionForActiveScene(Z)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->shouldSkipStockColorTone(Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;)Z

    move-result v0

    return v0
.end method

.method public static isCustomLutActive(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)Z
    .locals 1

    .line 829
    if-eqz p0, :cond_0

    iget-object v0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    invoke-virtual {v0}, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->isRawData()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 830
    const/4 p0, 0x0

    return p0

    .line 832
    :cond_0
    invoke-static {p0}, Lcom/motorola/camera/custom/CustomImagingBridge;->getOrResolveForContainer(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/camera/custom/CustomImagingBridge;->shouldSkipStockColorTone(Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;)Z

    move-result p0

    return p0
.end method

.method private static isFlashExpectedSafe()Z
    .locals 1

    .line 343
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/mcfmanagers/SceneModeManager;->isFlashExpected()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    .line 344
    :catchall_0
    move-exception v0

    .line 345
    const/4 v0, 0x0

    return v0
.end method

.method private static isFrontCameraId(Ljava/lang/String;)Z
    .locals 1

    .line 2580
    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 2582
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isCurrentFrontCamera()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 2583
    :catchall_0
    move-exception p0

    .line 2584
    const/4 p0, 0x0

    return p0
.end method

.method public static isHdr10AvailableForCurrentFps()Z
    .locals 8

    .line 2329
    const/4 v0, 0x1

    :try_start_0
    const-class v1, Lcom/motorola/camera/settings/SettingsManager;

    .line 2330
    const-string v2, "VIDEO_FRAME_RATE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 2331
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 2332
    const-string v4, "get"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2333
    if-eqz v1, :cond_0

    .line 2334
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mValue"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 2335
    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_0

    .line 2336
    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/motorola/camera/custom/VideoConfigHelper;->shouldDisableHdr10ForFps(I)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/2addr v0, v1

    return v0

    .line 2339
    :catchall_0
    move-exception v1

    :cond_0
    nop

    .line 2340
    return v0
.end method

.method private static isRealtimeTimestampClock(Ljava/lang/String;)Z
    .locals 2

    .line 2589
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 2591
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/motorola/camera/settings/SettingsManager;->getCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 2592
    if-nez p0, :cond_1

    return v0

    .line 2593
    :cond_1
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_TIMESTAMP_SOURCE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    .line 2594
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_2

    move v0, v1

    :cond_2
    return v0

    .line 2595
    :catchall_0
    move-exception p0

    .line 2596
    return v0
.end method

.method private static isUiSpecialModeSafe()Z
    .locals 2

    .line 351
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isPortraitMode()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isSuperNightMode()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :cond_1
    return v0

    .line 352
    :catchall_0
    move-exception v1

    .line 353
    return v0
.end method

.method static synthetic lambda$applyCustomLutIfEnabled$0(II[F[FIIZZZFZI[IIII)V
    .locals 16

    .line 1133
    move/from16 v4, p0

    move/from16 v5, p1

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v11, p7

    move/from16 v12, p8

    move/from16 v13, p9

    move/from16 v14, p10

    move/from16 v15, p11

    move-object/from16 v0, p12

    move/from16 v1, p13

    move/from16 v2, p14

    move/from16 v3, p15

    invoke-static/range {v0 .. v15}, Lcom/motorola/camera/custom/AppleStyleToneEngine;->applyAutoLocalToneAndZoomAcutance([IIIIII[F[FIIZZZFZI)V

    return-void
.end method

.method static synthetic lambda$applyCustomLutIfEnabled$1(III[IIII)V
    .locals 1

    .line 1138
    move-object v0, p3

    move p3, p0

    move-object p0, v0

    move v0, p4

    move p4, p1

    move p1, v0

    move v0, p5

    move p5, p2

    move p2, v0

    invoke-static/range {p0 .. p6}, Lcom/motorola/camera/custom/AppleStyleToneEngine;->applyToArgbPixels([IIIIIII)V

    return-void
.end method

.method static synthetic lambda$applyLook$2(Lcom/motorola/camera/custom/LookFilterEngine;I[IIII)V
    .locals 0

    .line 1317
    const/4 p5, 0x0

    mul-int/2addr p3, p4

    invoke-virtual {p0, p2, p5, p3, p1}, Lcom/motorola/camera/custom/LookFilterEngine;->apply([IIII)V

    return-void
.end method

.method static synthetic lambda$applyLook$3(Lcom/motorola/camera/custom/LookOptics;[IIII)V
    .locals 0

    .line 1325
    invoke-virtual {p0, p1, p3, p4}, Lcom/motorola/camera/custom/LookOptics;->apply([III)V

    return-void
.end method

.method static synthetic lambda$exportCleanBayerJpeg$6([BIILandroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Lcom/motorola/camera/storage/MediaFilePath;)V
    .locals 0

    .line 1875
    invoke-static/range {p0 .. p7}, Lcom/motorola/camera/custom/CustomImagingBridge;->runCleanBayerExport([BIILandroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Lcom/motorola/camera/storage/MediaFilePath;)V

    return-void
.end method

.method static synthetic lambda$gradePixelBufferStrips$5(III[IIII)V
    .locals 1

    .line 1455
    move-object v0, p3

    move p3, p0

    move-object p0, v0

    move v0, p4

    move p4, p1

    move p1, v0

    move v0, p5

    move p5, p2

    move p2, v0

    invoke-static/range {p0 .. p6}, Lcom/motorola/camera/custom/AppleStyleToneEngine;->applyToArgbPixels([IIIIIII)V

    return-void
.end method

.method static synthetic lambda$gradeSurfaceInBatches$4(Lcom/motorola/camera/custom/CustomImagingBridge$StripPixelProcessor;[IIII)V
    .locals 0

    .line 1400
    invoke-interface {p0, p1, p2, p3, p4}, Lcom/motorola/camera/custom/CustomImagingBridge$StripPixelProcessor;->processStrip([IIII)V

    return-void
.end method

.method private static latestCompassForContainer(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Ljava/lang/String;Ljava/lang/String;)Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;
    .locals 1

    .line 2666
    invoke-static {p0, p2}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractTelemetryShotId(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2667
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 2668
    :cond_0
    sget-object p2, Lcom/motorola/camera/custom/CustomImagingBridge;->TELEMETRY_COMPASS_CACHE:Ljava/util/Map;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;

    return-object p0

    .line 2667
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static declared-synchronized loadLook(I)Lcom/motorola/camera/custom/LookFilterEngine;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/motorola/camera/custom/CustomImagingBridge;

    monitor-enter v0

    .line 125
    :try_start_0
    sget-object v1, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    .line 126
    if-eqz p0, :cond_3

    if-nez v1, :cond_0

    goto :goto_2

    .line 127
    :cond_0
    sget v2, Lcom/motorola/camera/custom/CustomImagingBridge;->loadedLook:I

    if-eq v2, p0, :cond_2

    .line 128
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "luts/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".clut"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 129
    :try_start_1
    invoke-static {v1}, Lcom/motorola/camera/custom/LookFilterEngine;->read(Ljava/io/InputStream;)Lcom/motorola/camera/custom/LookFilterEngine;

    move-result-object v2

    sput-object v2, Lcom/motorola/camera/custom/CustomImagingBridge;->cachedLook:Lcom/motorola/camera/custom/LookFilterEngine;

    .line 130
    sput p0, Lcom/motorola/camera/custom/CustomImagingBridge;->loadedLook:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 131
    if-eqz v1, :cond_2

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 128
    :catchall_0
    move-exception p0

    if-eqz v1, :cond_1

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p0

    .line 133
    :cond_2
    :goto_1
    sget-object p0, Lcom/motorola/camera/custom/CustomImagingBridge;->cachedLook:Lcom/motorola/camera/custom/LookFilterEngine;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    monitor-exit v0

    return-object p0

    .line 126
    :cond_3
    :goto_2
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 124
    :catchall_2
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p0
.end method

.method private static neutralize([FF)V
    .locals 4

    .line 1278
    const/4 v0, 0x0

    aget v1, p0, v0

    const v2, 0x3e59b3d0    # 0.2126f

    mul-float/2addr v1, v2

    const/4 v2, 0x1

    aget v2, p0, v2

    const v3, 0x3f371759    # 0.7152f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    const/4 v2, 0x2

    aget v2, p0, v2

    const v3, 0x3d93dd98    # 0.0722f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 1279
    nop

    :goto_0
    const/4 v2, 0x3

    if-ge v0, v2, :cond_0

    aget v2, p0, v0

    aget v3, p0, v0

    sub-float v3, v1, v3

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    aput v2, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1280
    :cond_0
    return-void
.end method

.method public static noteRawImageAvailable(JLjava/nio/ByteBuffer;)V
    .locals 14

    .line 1526
    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_4

    if-nez p2, :cond_0

    goto :goto_2

    .line 1528
    :cond_0
    :try_start_0
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1529
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    .line 1530
    if-lez v1, :cond_3

    const/high16 v4, 0x2000000

    if-le v1, v4, :cond_1

    goto :goto_0

    .line 1531
    :cond_1
    new-array v11, v1, [B

    .line 1532
    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1533
    invoke-static {}, Lcom/motorola/camera/custom/MultiFrameBurstController;->activeCameraId()Ljava/lang/String;

    move-result-object v0

    .line 1534
    if-nez v0, :cond_2

    invoke-static {}, Lcom/motorola/camera/settings/SettingsManager;->getCurrentCameraId()Ljava/lang/String;

    move-result-object v0

    :cond_2
    move-object v1, v0

    .line 1535
    const-wide/32 v4, 0x1fca055

    invoke-static {p0, p1, v4, v5}, Lcom/motorola/camera/custom/TelemetryCollector;->latestGyroExcursionRad(JJ)F

    move-result v8

    .line 1537
    invoke-static {}, Lcom/motorola/camera/custom/MultiFrameBurstController;->currentSessionGeneration()I

    move-result v0

    .line 1536
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-wide v9, p0

    move-wide v2, p0

    invoke-static/range {v0 .. v13}, Lcom/motorola/camera/custom/MultiFrameBurstController;->offerSessionFrame(ILjava/lang/String;JJIFFJ[BZZ)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 1530
    :cond_3
    :goto_0
    return-void

    .line 1539
    :catchall_0
    move-exception v0

    :goto_1
    nop

    .line 1540
    return-void

    .line 1526
    :cond_4
    :goto_2
    return-void
.end method

.method public static noteZslCaptureCompleted(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V
    .locals 21

    .line 1477
    move-object/from16 v0, p1

    if-nez v0, :cond_0

    return-void

    .line 1479
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isVideoMode()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1480
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1481
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1482
    invoke-static {v1}, Lcom/motorola/camera/custom/VideoConfigHelper;->onVideoFramePhysicalCamera(Ljava/lang/String;)V

    .line 1485
    :cond_1
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 1486
    sget-object v2, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v2}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 1487
    sget-object v3, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v3}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1488
    sget-object v4, Landroid/hardware/camera2/CaptureResult;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v4}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    .line 1489
    if-eqz v1, :cond_b

    if-eqz v2, :cond_b

    if-eqz v3, :cond_b

    if-nez v4, :cond_2

    goto/16 :goto_5

    .line 1490
    :cond_2
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    .line 1491
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    .line 1492
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 1493
    invoke-static {}, Lcom/motorola/camera/custom/MultiFrameBurstController;->activeCameraId()Ljava/lang/String;

    move-result-object v1

    .line 1494
    if-nez v1, :cond_3

    invoke-static {}, Lcom/motorola/camera/settings/SettingsManager;->getCurrentCameraId()Ljava/lang/String;

    move-result-object v1

    :cond_3
    move-object v6, v1

    .line 1495
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v6, v1}, Lcom/motorola/camera/custom/CustomImagingBridge;->calibratedFocalLengthPx(Ljava/lang/String;F)F

    move-result v12

    .line 1496
    invoke-static {v7, v8, v9, v10}, Lcom/motorola/camera/custom/TelemetryCollector;->latestGyroExcursionRad(JJ)F

    move-result v13

    .line 1497
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 1498
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_0

    :cond_4
    const/high16 v1, 0x7fc00000    # Float.NaN

    :goto_0
    move/from16 v18, v1

    .line 1499
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 1500
    const/4 v2, 0x0

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v19, v1

    goto :goto_1

    :cond_5
    move/from16 v19, v2

    .line 1501
    :goto_1
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->LENS_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 1502
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move/from16 v20, v1

    goto :goto_2

    :cond_6
    move/from16 v20, v2

    .line 1503
    :goto_2
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->STATISTICS_SCENE_FLICKER:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 1504
    if-eqz v1, :cond_7

    .line 1505
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Lcom/motorola/camera/custom/TelemetryCollector;->noteSceneFlicker(I)V

    .line 1507
    :cond_7
    nop

    .line 1508
    if-eqz p0, :cond_8

    invoke-virtual/range {p0 .. p0}, Landroid/hardware/camera2/CaptureRequest;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/motorola/camera/fsm/camera/record/SequenceIdentifier;

    if-eqz v1, :cond_8

    .line 1509
    invoke-virtual/range {p0 .. p0}, Landroid/hardware/camera2/CaptureRequest;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/camera/fsm/camera/record/SequenceIdentifier;

    iget v1, v1, Lcom/motorola/camera/fsm/camera/record/SequenceIdentifier;->mSeqId:I

    int-to-long v3, v1

    move-wide v14, v3

    goto :goto_3

    .line 1512
    :cond_8
    move-wide v14, v7

    :goto_3
    invoke-static {}, Lcom/motorola/camera/custom/MultiFrameBurstController;->currentSessionGeneration()I

    move-result v5

    const-wide/16 v3, 0x0

    cmp-long v1, v9, v3

    if-lez v1, :cond_9

    if-lez v11, :cond_9

    const/4 v2, 0x1

    :cond_9
    move/from16 v17, v2

    .line 1511
    const/16 v16, 0x0

    invoke-static/range {v5 .. v20}, Lcom/motorola/camera/custom/MultiFrameBurstController;->noteSessionMetadata(ILjava/lang/String;JJIFFJZZFII)V

    .line 1515
    sget-object v1, Landroid/hardware/camera2/CaptureResult;->LENS_APERTURE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v1}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 1516
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_a

    .line 1517
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_4

    :cond_a
    const v0, 0x3fcccccd    # 1.6f

    .line 1518
    :goto_4
    invoke-static {v9, v10, v11, v0}, Lcom/motorola/camera/custom/CompassSolarHelper;->computeEv100(JIF)D

    move-result-wide v0

    .line 1519
    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v2

    if-eqz v2, :cond_c

    .line 1520
    invoke-static {v0, v1}, Lcom/motorola/camera/custom/CompassHudController;->updateLatestEv100(D)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_6

    .line 1489
    :cond_b
    :goto_5
    return-void

    .line 1522
    :catchall_0
    move-exception v0

    :cond_c
    :goto_6
    nop

    .line 1523
    return-void
.end method

.method public static onCameraActivityResumed()V
    .locals 4

    .line 2269
    :try_start_0
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->isActive()Z

    move-result v0

    if-nez v0, :cond_3

    .line 2270
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->lastTelemetryCameraId:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2271
    if-nez v0, :cond_0

    .line 2272
    :try_start_1
    invoke-static {}, Lcom/motorola/camera/settings/SettingsManager;->getCurrentCameraId()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 2274
    :cond_0
    :goto_0
    if-eqz v0, :cond_3

    .line 2275
    :try_start_2
    sget-object v1, Lcom/motorola/camera/custom/CustomImagingBridge;->lastTelemetryCameraId:Ljava/lang/String;

    if-eqz v1, :cond_1

    sget-boolean v1, Lcom/motorola/camera/custom/CustomImagingBridge;->lastTelemetryFront:Z

    goto :goto_1

    :cond_1
    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFrontCameraId(Ljava/lang/String;)Z

    move-result v1

    .line 2276
    :goto_1
    sget-object v2, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    .line 2277
    if-eqz v1, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->ctwoRearTcs3408Layout()Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    move-result-object v3

    .line 2276
    :goto_2
    invoke-static {v2, v0, v1, v3}, Lcom/motorola/camera/custom/TelemetryCollector;->ensureCameraActive(Landroid/content/Context;Ljava/lang/String;ZLcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    .line 2280
    :catchall_1
    move-exception v0

    :cond_3
    :goto_3
    nop

    .line 2282
    :try_start_3
    invoke-static {}, Lcom/motorola/camera/custom/CompassHudController;->onResume()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 2283
    :goto_4
    goto :goto_5

    :catchall_2
    move-exception v0

    goto :goto_4

    .line 2284
    :goto_5
    return-void
.end method

.method public static onCameraPaused()V
    .locals 1

    .line 2288
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/custom/CompassHudController;->onPause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2289
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 2291
    :goto_1
    :try_start_1
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->onCameraPaused()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2292
    :goto_2
    goto :goto_3

    :catchall_1
    move-exception v0

    goto :goto_2

    .line 2293
    :goto_3
    return-void
.end method

.method public static onFactoryResetPreferences()V
    .locals 3

    .line 2313
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->onSessionResetKeepLastModeOff()V

    .line 2315
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/PersistBehavior;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 2316
    if-eqz v0, :cond_0

    .line 2317
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "com.motorola.camera.post_processing_profile"

    const-string v2, "0"

    .line 2318
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "port_compass_hud"

    .line 2319
    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2320
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2322
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/motorola/camera/custom/LiveLookPreview;->setProfilePaused(Z)V

    .line 2323
    invoke-static {}, Lcom/motorola/camera/custom/CompassHudController;->refreshVisibility()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2324
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 2325
    return-void
.end method

.method public static onFrontAfCaptureEnd()V
    .locals 0

    .line 2359
    invoke-static {}, Lcom/motorola/camera/custom/FrontAfHelper;->endCapture()V

    .line 2360
    return-void
.end method

.method public static onFrontAfCaptureStart()V
    .locals 0

    .line 2355
    invoke-static {}, Lcom/motorola/camera/custom/FrontAfHelper;->beginCapture()V

    .line 2356
    return-void
.end method

.method public static onSessionResetKeepLastModeOff()V
    .locals 3

    .line 2297
    const-string v0, "0"

    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/PersistBehavior;->getPreferences()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 2298
    if-eqz v1, :cond_0

    .line 2299
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "com.motorola.camera.look_preset"

    .line 2300
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "com.motorola.camera.bokeh_style"

    .line 2301
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "com.motorola.camera.look_intensity"

    const-string v2, "100"

    .line 2302
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 2303
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2305
    :cond_0
    const/16 v0, 0x64

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/motorola/camera/custom/LiveLookPreview;->select(II)V

    .line 2306
    invoke-static {v1}, Lcom/motorola/camera/custom/LiveLookPreview;->setCompare(Z)V

    .line 2307
    invoke-static {}, Lcom/motorola/camera/custom/EffectsUiController;->refreshPreview()V

    .line 2308
    invoke-static {}, Lcom/motorola/camera/custom/CompassHudController;->refreshVisibility()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2309
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 2310
    return-void
.end method

.method public static overrideSceneMode(Lcom/motorola/camera/mcf/Mcf$SceneMode;Z)Lcom/motorola/camera/mcf/Mcf$SceneMode;
    .locals 3

    .line 471
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->getSelectedProfile()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    .line 472
    return-object p0

    .line 474
    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_2

    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFlashExpectedSafe()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move p1, v1

    goto :goto_1

    :cond_2
    :goto_0
    move p1, v0

    .line 475
    :goto_1
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->isUiSpecialModeSafe()Z

    move-result v2

    .line 476
    invoke-static {p0, p1, v2}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveDecision(Lcom/motorola/camera/mcf/Mcf$SceneMode;ZZ)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object p1

    .line 477
    iget-object v2, p1, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->resolved:[I

    aget v2, v2, v1

    if-ne v2, v0, :cond_3

    .line 478
    sget-object p0, Lcom/motorola/camera/mcf/Mcf$SceneMode;->HAL_FRAME_STACK:Lcom/motorola/camera/mcf/Mcf$SceneMode;

    return-object p0

    .line 480
    :cond_3
    iget-object p1, p1, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->resolved:[I

    aget p1, p1, v1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_4

    .line 481
    sget-object p0, Lcom/motorola/camera/mcf/Mcf$SceneMode;->RAW_HDR:Lcom/motorola/camera/mcf/Mcf$SceneMode;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 485
    :cond_4
    goto :goto_2

    .line 483
    :catchall_0
    move-exception p1

    .line 484
    const-string v0, "CustomImagingBridge"

    const-string v1, "overrideSceneMode fallback"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 486
    :goto_2
    return-object p0
.end method

.method private static parseProfileIndex(Ljava/lang/String;)I
    .locals 2

    .line 248
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 250
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 251
    if-ltz p0, :cond_1

    const/16 v1, 0xa

    if-gt p0, v1, :cond_1

    move v0, p0

    :cond_1
    return v0

    .line 252
    :catchall_0
    move-exception p0

    .line 253
    return v0

    .line 248
    :cond_2
    :goto_0
    return v0
.end method

.method public static pickPreferredHfrRange([Landroid/util/Range;Landroid/util/Range;)Landroid/util/Range;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2400
    if-eqz p0, :cond_7

    array-length v0, p0

    if-eqz v0, :cond_7

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 2403
    :cond_0
    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2404
    array-length v1, p0

    new-array v1, v1, [[I

    .line 2405
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_3

    .line 2406
    aget-object v4, p0, v3

    .line 2407
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 2408
    :cond_1
    invoke-virtual {v4}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    filled-new-array {v5, v4}, [I

    move-result-object v4

    aput-object v4, v1, v3

    .line 2405
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2410
    :cond_3
    invoke-static {v0, v1}, Lcom/motorola/camera/custom/VideoConfigHelper;->pickPreferredHfrRange(I[[I)[I

    move-result-object v0

    .line 2411
    if-nez v0, :cond_4

    return-object p1

    .line 2412
    :cond_4
    array-length v1, p0

    move v3, v2

    :goto_2
    if-ge v3, v1, :cond_6

    aget-object v4, p0, v3

    .line 2413
    if-eqz v4, :cond_5

    invoke-virtual {v4}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v5

    if-eqz v5, :cond_5

    invoke-virtual {v4}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 2414
    invoke-virtual {v4}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aget v6, v0, v2

    if-ne v5, v6, :cond_5

    .line 2415
    invoke-virtual {v4}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x1

    aget v6, v0, v6

    if-ne v5, v6, :cond_5

    .line 2416
    return-object v4

    .line 2412
    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 2419
    :cond_6
    return-object p1

    .line 2401
    :cond_7
    :goto_3
    return-object p1
.end method

.method private static preserveGainmapExifSafe([B[B)[B
    .locals 0

    .line 1544
    :try_start_0
    invoke-static {p0, p1}, Lcom/motorola/camera/custom/GainmapJpeg;->withExif([B[B)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1545
    :catchall_0
    move-exception p0

    .line 1546
    return-object p1
.end method

.method private static readIsoSafe(Lcom/motorola/camera/photometadata/PhotoMetadata;)I
    .locals 3

    .line 878
    const/16 v0, 0x64

    if-nez p0, :cond_0

    return v0

    .line 880
    :cond_0
    :try_start_0
    const-string v1, "ISOSpeedRatings"

    invoke-virtual {p0, v1}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 881
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 882
    :cond_1
    const/16 v1, 0x2c

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 883
    if-lez v1, :cond_2

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 884
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 885
    if-lez p0, :cond_3

    move v0, p0

    :cond_3
    return v0

    .line 881
    :cond_4
    :goto_0
    return v0

    .line 886
    :catchall_0
    move-exception p0

    .line 887
    return v0
.end method

.method private static recordShotTelemetry(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 2677
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-static/range {v0 .. v7}, Lcom/motorola/camera/custom/CustomImagingBridge;->recordShotTelemetry(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static recordShotTelemetry(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;
    .locals 17

    .line 2690
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    if-eqz p1, :cond_0

    move-object/from16 v3, p1

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCaptureResult(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v2

    move-object v3, v2

    .line 2691
    :goto_0
    move-object/from16 v2, p2

    invoke-static {v0, v2}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCameraId(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2692
    move-object/from16 v4, p5

    invoke-static {v0, v4}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractTelemetryShotId(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2693
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 2694
    move-object v5, v4

    goto :goto_1

    .line 2695
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "shot_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .line 2696
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v15, p4

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ":"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2697
    sget-object v6, Lcom/motorola/camera/custom/CustomImagingBridge;->TELEMETRY_NOTE_CACHE:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 2698
    if-eqz v6, :cond_2

    .line 2699
    return-object v6

    .line 2701
    :cond_2
    const/16 v16, 0x0

    if-eqz v0, :cond_3

    iget-object v6, v0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    if-eqz v6, :cond_3

    iget-object v6, v0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object v6, v6, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    if-eqz v6, :cond_3

    iget-object v0, v0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    iget-object v0, v0, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->mCaptureRecord:Lcom/motorola/camera/fsm/camera/record/CaptureRecord;

    iget v0, v0, Lcom/motorola/camera/fsm/camera/record/CaptureRecord;->mCaptureMode:I

    .line 2703
    invoke-static {v0}, Lcom/motorola/camera/settings/SettingsHelper;->isPortraitMode(I)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    move/from16 v0, v16

    .line 2704
    :goto_2
    const/4 v6, 0x0

    if-eqz v1, :cond_4

    iget v7, v1, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    invoke-static {v7}, Ljava/lang/Float;->isFinite(F)Z

    move-result v7

    if-eqz v7, :cond_4

    iget v7, v1, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    goto :goto_3

    :cond_4
    move-object v7, v6

    .line 2705
    :goto_3
    invoke-static {v2}, Lcom/motorola/camera/custom/CustomImagingBridge;->isRealtimeTimestampClock(Ljava/lang/String;)Z

    move-result v2

    .line 2706
    invoke-static {}, Lcom/motorola/camera/custom/MultiFrameBurstController;->latestMergeGapMs()F

    move-result v8

    .line 2707
    invoke-static {v8}, Ljava/lang/Float;->isFinite(F)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    goto :goto_4

    :cond_5
    move-object v8, v6

    .line 2708
    :goto_4
    invoke-static {}, Lcom/motorola/camera/custom/MultiFrameBurstController;->latestMergeFocusSpread()F

    move-result v9

    .line 2709
    invoke-static {v9}, Ljava/lang/Float;->isFinite(F)Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    goto :goto_5

    :cond_6
    move-object v9, v6

    .line 2710
    :goto_5
    invoke-static {}, Lcom/motorola/camera/custom/MultiFrameBurstController;->wasLastMergeMotionRejected()Z

    move-result v10

    if-eqz v10, :cond_7

    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_6

    :cond_7
    move-object v10, v6

    .line 2711
    :goto_6
    invoke-static {}, Lcom/motorola/camera/custom/VideoConfigHelper;->latestVideoAeUpperFps()I

    move-result v11

    .line 2712
    if-lez v11, :cond_8

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    :cond_8
    move-object v11, v6

    .line 2713
    const/4 v12, 0x0

    move-object/from16 v13, p6

    move-object/from16 v14, p7

    move-object v6, v7

    move v7, v2

    invoke-static/range {v5 .. v14}, Lcom/motorola/camera/custom/TelemetryCollector;->shotMetadata(Ljava/lang/String;Ljava/lang/Float;ZLjava/lang/Float;Ljava/lang/Float;Ljava/lang/Boolean;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;

    move-result-object v2

    move-object v10, v5

    .line 2716
    if-eqz v1, :cond_9

    iget v5, v1, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    move v6, v5

    goto :goto_7

    :cond_9
    move/from16 v6, v16

    .line 2717
    :goto_7
    if-eqz v0, :cond_a

    if-eqz v1, :cond_a

    iget v0, v1, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->bokeh:I

    move v7, v0

    goto :goto_8

    :cond_a
    move/from16 v7, v16

    .line 2718
    :goto_8
    if-eqz v1, :cond_b

    iget v0, v1, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->profile:I

    goto :goto_9

    :cond_b
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->getSelectedProfile()I

    move-result v0

    :goto_9
    move v8, v0

    .line 2719
    invoke-static {v3, v2}, Lcom/motorola/camera/custom/TelemetryCollector;->sampleCompass(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;)Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;

    move-result-object v9

    .line 2720
    if-eqz v9, :cond_c

    .line 2721
    sget-object v0, Lcom/motorola/camera/custom/CustomImagingBridge;->TELEMETRY_COMPASS_CACHE:Ljava/util/Map;

    invoke-interface {v0, v4, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2723
    :cond_c
    move-object v0, v4

    move-object v5, v15

    move-object v4, v2

    invoke-static/range {v3 .. v9}, Lcom/motorola/camera/custom/TelemetryCollector;->buildShotTelemetryJson(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;Ljava/lang/String;IIILcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)Ljava/lang/String;

    move-result-object v1

    .line 2725
    const-string v2, "[^a-zA-Z0-9._-]"

    const-string v5, "_"

    invoke-virtual {v10, v2, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2726
    sget-object v5, Lcom/motorola/camera/custom/CustomImagingBridge;->application:Landroid/content/Context;

    invoke-static {v5, v2, v1}, Lcom/motorola/camera/custom/CustomImagingBridge;->writePublicTelemetrySidecar(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 2727
    move-object/from16 v5, p4

    invoke-static/range {v3 .. v8}, Lcom/motorola/camera/custom/TelemetryCollector;->buildConciseExifNote(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;Ljava/lang/String;III)Ljava/lang/String;

    move-result-object v1

    .line 2729
    sget-object v2, Lcom/motorola/camera/custom/CustomImagingBridge;->TELEMETRY_NOTE_CACHE:Ljava/util/Map;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2730
    return-object v1

    .line 2731
    :catchall_0
    move-exception v0

    .line 2732
    const-string v1, "CustomImagingBridge"

    const-string v2, "recordShotTelemetry skipped"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2733
    const-string v0, ""

    return-object v0
.end method

.method private static renderPortrait(Ljava/nio/ByteBuffer;Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;III)Landroid/graphics/Bitmap;
    .locals 3

    .line 1224
    invoke-static {p0}, Lcom/motorola/camera/custom/CustomImagingBridge;->toByteArray(Ljava/nio/ByteBuffer;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/camera/custom/CustomImagingBridge;->decodeMutable([B)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 1225
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1226
    :cond_0
    nop

    .line 1228
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isMutable()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->hasGainmap()Z

    move-result v1

    if-nez v1, :cond_6

    if-lez p3, :cond_1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ne v1, p3, :cond_6

    :cond_1
    if-lez p4, :cond_2

    .line 1229
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    if-ne p3, p4, :cond_6

    .line 1230
    :cond_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    int-to-long p3, p3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-long v1, v1

    mul-long/2addr p3, v1

    const-wide/32 v1, 0x1312d00

    cmp-long p3, p3, v1

    if-lez p3, :cond_3

    goto :goto_0

    .line 1231
    :cond_3
    invoke-static {p0, p1, p2}, Lcom/motorola/camera/custom/PortraitBokeh;->render(Landroid/graphics/Bitmap;Lcom/motorola/camera/fsm/camera/record/ImageCaptureRecord;I)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1232
    if-eqz p1, :cond_4

    move-object v0, p0

    .line 1237
    :cond_4
    if-nez p1, :cond_5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1232
    :cond_5
    return-object v0

    .line 1230
    :cond_6
    :goto_0
    nop

    .line 1237
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1230
    return-object v0

    .line 1237
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 1233
    :catch_0
    move-exception p1

    .line 1234
    :try_start_1
    const-string p2, "CustomImagingBridge"

    const-string p3, "Using stock portrait rendering"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1235
    nop

    .line 1237
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1235
    return-object v0

    .line 1237
    :goto_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 1238
    throw p1
.end method

.method private static resolveActiveScene(Z)[I
    .locals 0

    .line 418
    invoke-static {p0}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveDecisionForActiveScene(Z)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->resolved:[I

    return-object p0
.end method

.method private static resolveDecision(Lcom/motorola/camera/mcf/Mcf$SceneMode;ZZ)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;
    .locals 24

    .line 358
    nop

    .line 359
    nop

    .line 361
    const/high16 v1, 0x3f800000    # 1.0f

    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/SettingsManager;->getCurrentCameraType()Lcom/motorola/camera/settings/CameraType;

    move-result-object v0

    .line 362
    if-eqz v0, :cond_0

    .line 363
    invoke-static {v0}, Lcom/motorola/camera/settings/SettingsManager;->getZoomValue(Lcom/motorola/camera/settings/CameraType;)F

    move-result v0

    .line 365
    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const v2, 0x3b03126f    # 0.002f

    cmpl-float v2, v0, v2

    if-lez v2, :cond_0

    div-float/2addr v1, v0

    goto :goto_0

    .line 367
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    move v3, v1

    .line 369
    const/high16 v1, 0x42480000    # 50.0f

    :try_start_1
    invoke-static {}, Lcom/motorola/camera/IqConfigManager;->getInstance()Lcom/motorola/camera/IqConfigManager;

    move-result-object v0

    .line 371
    if-eqz v0, :cond_1

    iget v2, v0, Lcom/motorola/camera/IqConfigManager;->mLastLuxIdx:F

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_1

    iget v2, v0, Lcom/motorola/camera/IqConfigManager;->mLastLuxIdx:F

    const/4 v4, 0x0

    cmpl-float v2, v2, v4

    if-lez v2, :cond_1

    .line 372
    iget v1, v0, Lcom/motorola/camera/IqConfigManager;->mLastLuxIdx:F
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 374
    :catchall_1
    move-exception v0

    :cond_1
    :goto_1
    move v4, v1

    .line 376
    const-string v0, ""

    if-eqz p0, :cond_2

    invoke-virtual/range {p0 .. p0}, Lcom/motorola/camera/mcf/Mcf$SceneMode;->name()Ljava/lang/String;

    move-result-object v1

    move-object v5, v1

    goto :goto_2

    :cond_2
    move-object v5, v0

    .line 377
    :goto_2
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->getSelectedProfile()I

    move-result v2

    .line 378
    invoke-static {v2}, Lcom/motorola/camera/custom/ScenePostProcSelector;->isProtectedProfile(I)Z

    move-result v1

    .line 379
    const-string v6, "com.motorola.camera.look_preset"

    const/16 v7, 0xd

    const/4 v11, 0x0

    invoke-static {v6, v11, v7}, Lcom/motorola/camera/custom/CustomImagingBridge;->effectPreference(Ljava/lang/String;II)I

    move-result v6

    .line 380
    const-string v7, "com.motorola.camera.look_intensity"

    const/16 v8, 0x64

    invoke-static {v7, v8, v8}, Lcom/motorola/camera/custom/CustomImagingBridge;->effectPreference(Ljava/lang/String;II)I

    move-result v7

    .line 381
    const-string v8, "com.motorola.camera.bokeh_style"

    const/4 v12, 0x5

    invoke-static {v8, v11, v12}, Lcom/motorola/camera/custom/CustomImagingBridge;->effectPreference(Ljava/lang/String;II)I

    move-result v8

    .line 382
    if-eqz v1, :cond_3

    move v9, v11

    goto :goto_3

    :cond_3
    move v9, v6

    .line 383
    :goto_3
    if-nez v1, :cond_5

    if-nez v9, :cond_4

    goto :goto_4

    :cond_4
    move v10, v7

    goto :goto_5

    :cond_5
    :goto_4
    move v10, v11

    .line 384
    :goto_5
    if-eqz v1, :cond_6

    move v13, v11

    goto :goto_6

    :cond_6
    move v13, v8

    .line 385
    :goto_6
    const/4 v14, 0x1

    if-eqz v1, :cond_8

    if-gtz v6, :cond_7

    if-lez v8, :cond_8

    :cond_7
    move v1, v11

    move v11, v14

    goto :goto_7

    :cond_8
    move v1, v11

    .line 386
    :goto_7
    sget-boolean v8, Lcom/motorola/camera/custom/CustomImagingBridge;->HTP_RPC_AVAILABLE:Z

    move/from16 v6, p1

    move/from16 v7, p2

    invoke-static/range {v2 .. v10}, Lcom/motorola/camera/custom/ScenePostProcSelector;->resolveExtendedWithLook(IFFLjava/lang/String;ZZZII)[I

    move-result-object v7

    .line 389
    move v8, v9

    move v9, v10

    if-lez v8, :cond_9

    sget-object v6, Lcom/motorola/camera/custom/CustomImagingBridge;->LOOK_DISPLAY_NAMES:[Ljava/lang/String;

    array-length v6, v6

    if-ge v8, v6, :cond_9

    if-lez v9, :cond_9

    .line 390
    sget-object v6, Lcom/motorola/camera/custom/CustomImagingBridge;->LOOK_DISPLAY_NAMES:[Ljava/lang/String;

    aget-object v6, v6, v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Look: "

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, " ("

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v10, "%) | "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_8

    .line 391
    :cond_9
    if-eqz v11, :cond_a

    const-string v6, "Look: Paused | "

    goto :goto_8

    :cond_a
    move-object v6, v0

    .line 392
    :goto_8
    const/high16 v10, 0x41200000    # 10.0f

    mul-float v15, v3, v10

    .line 393
    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v15, v10

    .line 394
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v10

    aget v1, v7, v1

    aget v14, v7, v14

    const/16 v16, 0x2

    move/from16 p0, v12

    aget v12, v7, v16

    const/16 v16, 0x3

    move-object/from16 v17, v0

    aget v0, v7, v16

    const/16 v16, 0x4

    move/from16 p2, v3

    aget v3, v7, v16

    move/from16 v16, v4

    aget v4, v7, p0

    const/16 v18, 0x6

    move-object/from16 p0, v7

    aget v7, p0, v18

    .line 397
    move/from16 v18, v11

    const/16 v11, 0xa

    if-ne v2, v11, :cond_b

    const-string v11, " stock=1"

    goto :goto_9

    :cond_b
    move-object/from16 v11, v17

    .line 398
    :goto_9
    move/from16 v19, v13

    const/16 v13, 0x9

    if-ne v2, v13, :cond_c

    const-string v13, " mcf=0"

    goto :goto_a

    :cond_c
    move-object/from16 v13, v17

    .line 399
    :goto_a
    sget-boolean v20, Lcom/motorola/camera/custom/CustomImagingBridge;->HTP_RPC_AVAILABLE:Z

    if-nez v20, :cond_d

    const-string v20, " htp=0"

    move-object/from16 v23, v20

    move/from16 v20, v9

    move-object/from16 v9, v23

    goto :goto_b

    :cond_d
    move/from16 v20, v9

    move-object/from16 v9, v17

    .line 400
    :goto_b
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v21

    if-eqz v21, :cond_e

    move/from16 v21, v8

    move-object/from16 v22, v9

    move-object/from16 v5, v17

    goto :goto_c

    :cond_e
    move/from16 v21, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v22, v9

    const-string v9, " in="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 401
    :goto_c
    if-eqz p1, :cond_f

    const-string v8, " flash=1"

    goto :goto_d

    :cond_f
    move-object/from16 v8, v17

    .line 402
    :goto_d
    if-eqz v18, :cond_10

    const-string v9, " fxPause=1"

    goto :goto_e

    :cond_10
    move-object/from16 v9, v17

    :goto_e
    move-object/from16 v17, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p1, v8

    const-string v8, "Edge50Port v2.1.1 | "

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "p="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " z="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " lux="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " act="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " nr="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " edge="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, " mfnr="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sz="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " lut="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " raw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v1, v22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v8, p1

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v9, v17

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 403
    move v5, v2

    new-instance v2, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " fx="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v8, v21

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v9, v20

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v3, p0

    move/from16 v6, p2

    move/from16 v7, v16

    move/from16 v11, v18

    move/from16 v10, v19

    invoke-direct/range {v2 .. v11}, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;-><init>([ILjava/lang/String;IFFIIIZ)V

    return-object v2
.end method

.method private static resolveDecisionForActiveScene(Z)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;
    .locals 2

    .line 408
    if-nez p0, :cond_1

    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFlashExpectedSafe()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 409
    :goto_1
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->isUiSpecialModeSafe()Z

    move-result v0

    .line 410
    nop

    .line 412
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/mcfmanagers/SceneModeManager;->getCurrentScene()Lcom/motorola/camera/mcf/Mcf$SceneMode;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 413
    goto :goto_2

    :catchall_0
    move-exception v1

    const/4 v1, 0x0

    .line 414
    :goto_2
    invoke-static {v1, p0, v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveDecision(Lcom/motorola/camera/mcf/Mcf$SceneMode;ZZ)Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;

    move-result-object p0

    return-object p0
.end method

.method public static resolveEdgeMode(I)I
    .locals 2

    .line 495
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveActiveScene(Z)[I

    move-result-object v0

    const/4 v1, 0x2

    aget v0, v0, v1

    .line 496
    if-ltz v0, :cond_0

    move p0, v0

    :cond_0
    return p0
.end method

.method public static resolveEnableMfnr(Z)Z
    .locals 1

    .line 505
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFlashExpectedSafe()Z

    move-result v0

    invoke-static {p0, v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveEnableMfnr(ZZ)Z

    move-result p0

    return p0
.end method

.method public static resolveEnableMfnr(ZZ)Z
    .locals 1

    .line 509
    invoke-static {p1}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveActiveScene(Z)[I

    move-result-object p1

    const/4 v0, 0x3

    aget p1, p1, v0

    .line 510
    if-ltz p1, :cond_1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :cond_1
    :goto_0
    return p0
.end method

.method public static resolveJpegQuality(I)I
    .locals 1

    .line 325
    const/16 v0, 0x5f

    if-ne p0, v0, :cond_0

    const/16 p0, 0x62

    :cond_0
    return p0
.end method

.method public static resolveNoiseReduction(I)I
    .locals 2

    .line 490
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveActiveScene(Z)[I

    move-result-object v0

    const/4 v1, 0x1

    aget v0, v0, v1

    .line 491
    if-ltz v0, :cond_0

    move p0, v0

    :cond_0
    return p0
.end method

.method public static resolveQualcommVideoFpsRange(Ljava/lang/String;Landroid/util/Range;)Landroid/util/Range;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2423
    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 2426
    :cond_0
    invoke-virtual {p1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 2428
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isSlowMotionMode()Z

    move-result v1

    if-nez v1, :cond_7

    invoke-static {}, Lcom/motorola/camera/settings/SettingsHelper;->isDualCaptureVideoMode()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_3

    .line 2432
    :cond_1
    if-eqz p0, :cond_6

    .line 2433
    invoke-static {p0}, Lcom/motorola/camera/settings/SettingsManager;->getCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object p0

    .line 2434
    if-eqz p0, :cond_6

    .line 2435
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {p0, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/util/Range;

    .line 2436
    if-eqz p0, :cond_6

    array-length v1, p0

    if-lez v1, :cond_6

    .line 2437
    array-length v1, p0

    new-array v1, v1, [[I

    .line 2438
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_4

    .line 2439
    aget-object v4, p0, v3

    .line 2440
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v4}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 2441
    :cond_2
    invoke-virtual {v4}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    filled-new-array {v5, v4}, [I

    move-result-object v4

    aput-object v4, v1, v3

    .line 2438
    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2443
    :cond_4
    invoke-static {v0, v1, v2}, Lcom/motorola/camera/custom/VideoConfigHelper;->resolveVideoAeRange(I[[IZ)[I

    move-result-object v1

    .line 2444
    if-eqz v1, :cond_6

    .line 2445
    array-length v3, p0

    move v4, v2

    :goto_2
    if-ge v4, v3, :cond_6

    aget-object v5, p0, v4

    .line 2446
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 2447
    invoke-virtual {v5}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aget v7, v1, v2

    if-ne v6, v7, :cond_5

    .line 2448
    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x1

    aget v8, v1, v7

    if-ne v6, v8, :cond_5

    .line 2449
    aget p0, v1, v7

    invoke-static {p0}, Lcom/motorola/camera/custom/VideoConfigHelper;->noteResolvedVideoFps(I)V

    .line 2450
    return-object v5

    .line 2445
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 2459
    :cond_6
    goto :goto_4

    .line 2429
    :cond_7
    :goto_3
    invoke-static {v0}, Lcom/motorola/camera/custom/VideoConfigHelper;->noteResolvedVideoFps(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2430
    return-object p1

    .line 2457
    :catchall_0
    move-exception p0

    .line 2458
    const-string v1, "CustomImagingBridge"

    const-string v2, "resolveQualcommVideoFpsRange fallback"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2460
    :goto_4
    invoke-static {v0}, Lcom/motorola/camera/custom/VideoConfigHelper;->noteResolvedVideoFps(I)V

    .line 2461
    return-object p1

    .line 2424
    :cond_8
    :goto_5
    return-object p1
.end method

.method public static resolveSuperZoom(B)B
    .locals 2

    .line 500
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->resolveActiveScene(Z)[I

    move-result-object v0

    const/4 v1, 0x4

    aget v0, v0, v1

    .line 501
    if-ltz v0, :cond_0

    int-to-byte p0, v0

    :cond_0
    return p0
.end method

.method public static resolveVideoBitrate(IIZ)I
    .locals 0

    .line 2388
    invoke-static {p0, p1, p2}, Lcom/motorola/camera/custom/VideoConfigHelper;->resolveVideoBitrate(IIZ)I

    move-result p0

    return p0
.end method

.method private static runCleanBayerExport([BIILandroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Lcom/motorola/camera/storage/MediaFilePath;)V
    .locals 2

    .line 1886
    sget-object v1, Lcom/motorola/camera/custom/CustomImagingBridge;->RAW_EXPORT_SERIAL_LOCK:Ljava/lang/Object;

    monitor-enter v1

    .line 1887
    :try_start_0
    invoke-static/range {p0 .. p7}, Lcom/motorola/camera/custom/CustomImagingBridge;->runCleanBayerExportLocked([BIILandroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Lcom/motorola/camera/storage/MediaFilePath;)V

    .line 1888
    monitor-exit v1

    .line 1889
    return-void

    .line 1888
    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static runCleanBayerExportLocked([BIILandroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Lcom/motorola/camera/storage/MediaFilePath;)V
    .locals 46

    .line 1896
    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v9, p3

    const-string v12, "FocalLength"

    const-string v13, "CustomImagingBridge"

    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v14

    .line 1897
    int-to-long v4, v2

    int-to-long v6, v3

    mul-long/2addr v4, v6

    const-wide/16 v6, 0x5

    mul-long/2addr v6, v4

    const-wide/16 v10, 0x4

    div-long/2addr v6, v10

    .line 1898
    const-wide/16 v10, 0x2

    mul-long/2addr v4, v10

    .line 1900
    array-length v0, v1

    int-to-long v10, v0

    cmp-long v0, v10, v4

    const/4 v4, 0x1

    if-ltz v0, :cond_0

    .line 1901
    array-length v0, v1

    div-int/2addr v0, v3

    invoke-static {v1, v2, v3, v0, v4}, Lcom/motorola/camera/custom/CleanBayerRawProcessor;->unpackRaw16ToInt([BIIIZ)[I

    move-result-object v0

    move-object/from16 v16, v0

    goto :goto_0

    .line 1902
    :cond_0
    array-length v0, v1

    int-to-long v10, v0

    cmp-long v0, v10, v6

    if-ltz v0, :cond_38

    .line 1903
    array-length v0, v1

    div-int/2addr v0, v3

    invoke-static {v1, v2, v3, v0}, Lcom/motorola/camera/custom/CleanBayerRawProcessor;->unpackRaw10ToInt([BIII)[I

    move-result-object v0

    move-object/from16 v16, v0

    .line 1909
    :goto_0
    invoke-static/range {p4 .. p4}, Lcom/motorola/camera/settings/SettingsManager;->getCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    .line 1910
    nop

    .line 1911
    const/4 v6, 0x4

    new-array v7, v6, [F

    const/high16 v0, 0x42800000    # 64.0f

    const/4 v8, 0x0

    aput v0, v7, v8

    aput v0, v7, v4

    const/4 v10, 0x2

    aput v0, v7, v10

    const/4 v11, 0x3

    aput v0, v7, v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_10

    .line 1912
    nop

    .line 1913
    nop

    .line 1914
    nop

    .line 1916
    move/from16 v17, v10

    :try_start_1
    sget-object v0, Landroid/graphics/ColorSpace$Named;->DISPLAY_P3:Landroid/graphics/ColorSpace$Named;

    invoke-static {v0}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1917
    move/from16 v18, v11

    move-object v11, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    move/from16 v18, v11

    const/4 v11, 0x0

    .line 1918
    :goto_1
    if-eqz v11, :cond_1

    move/from16 v24, v4

    goto :goto_2

    :cond_1
    move/from16 v24, v8

    .line 1919
    :goto_2
    :try_start_2
    invoke-static/range {p4 .. p4}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFrontCameraId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v34, 0x0

    goto :goto_3

    :cond_2
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->latestRearAmbientCctK()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    move-object/from16 v34, v0

    .line 1921
    :goto_3
    if-eqz v5, :cond_a

    .line 1922
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_COLOR_FILTER_ARRANGEMENT:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1923
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_4

    :cond_3
    move v0, v8

    .line 1924
    :goto_4
    sget-object v10, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_BLACK_LEVEL_PATTERN:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v10}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/camera2/params/BlackLevelPattern;

    .line 1925
    if-eqz v10, :cond_4

    .line 1926
    invoke-virtual {v10, v8, v8}, Landroid/hardware/camera2/params/BlackLevelPattern;->getOffsetForIndex(II)I

    move-result v6

    int-to-float v6, v6

    aput v6, v7, v8

    .line 1927
    invoke-virtual {v10, v4, v8}, Landroid/hardware/camera2/params/BlackLevelPattern;->getOffsetForIndex(II)I

    move-result v6

    int-to-float v6, v6

    aput v6, v7, v4

    .line 1928
    invoke-virtual {v10, v8, v4}, Landroid/hardware/camera2/params/BlackLevelPattern;->getOffsetForIndex(II)I

    move-result v6

    int-to-float v6, v6

    aput v6, v7, v17

    .line 1929
    invoke-virtual {v10, v4, v4}, Landroid/hardware/camera2/params/BlackLevelPattern;->getOffsetForIndex(II)I

    move-result v6

    int-to-float v6, v6

    aput v6, v7, v18

    .line 1931
    :cond_4
    sget-object v6, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_WHITE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v6}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    .line 1932
    if-eqz v6, :cond_5

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-lez v10, :cond_5

    .line 1933
    invoke-virtual {v6}, Ljava/lang/Integer;->floatValue()F

    move-result v6

    goto :goto_5

    .line 1935
    :cond_5
    const v6, 0x447fc000    # 1023.0f

    :goto_5
    sget-object v10, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_COLOR_TRANSFORM1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v10}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/camera2/params/ColorSpaceTransform;

    invoke-static {v10}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCcm(Landroid/hardware/camera2/params/ColorSpaceTransform;)[F

    move-result-object v19

    .line 1936
    sget-object v10, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_COLOR_TRANSFORM2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v10}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/hardware/camera2/params/ColorSpaceTransform;

    invoke-static {v10}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCcm(Landroid/hardware/camera2/params/ColorSpaceTransform;)[F

    move-result-object v21

    .line 1937
    sget-object v10, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_REFERENCE_ILLUMINANT1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v10}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    .line 1938
    move/from16 v27, v4

    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_REFERENCE_ILLUMINANT2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Byte;

    .line 1939
    if-eqz v10, :cond_6

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    goto :goto_6

    :cond_6
    const/16 v10, 0x15

    :goto_6
    move/from16 v20, v10

    .line 1940
    if-eqz v4, :cond_7

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    goto :goto_7

    :cond_7
    const/16 v4, 0x11

    :goto_7
    move/from16 v22, v4

    .line 1941
    if-eqz v19, :cond_9

    .line 1942
    nop

    .line 1944
    if-eqz v34, :cond_8

    invoke-virtual/range {v34 .. v34}, Ljava/lang/Float;->floatValue()F

    move-result v4

    goto :goto_8

    :cond_8
    const/high16 v4, 0x7fc00000    # Float.NaN

    :goto_8
    move/from16 v23, v4

    .line 1942
    invoke-static/range {v19 .. v24}, Lcom/motorola/camera/custom/CleanBayerRawProcessor;->dualIlluminantSensorToOutputCcm([FI[FIFZ)[F

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_10

    move-object v10, v4

    move v4, v0

    goto :goto_9

    .line 1941
    :cond_9
    move v4, v0

    const/4 v10, 0x0

    goto :goto_9

    .line 1921
    :cond_a
    move/from16 v27, v4

    move v4, v8

    const v6, 0x447fc000    # 1023.0f

    const/4 v10, 0x0

    .line 1950
    :goto_9
    const/high16 v19, 0x3f800000    # 1.0f

    const/16 v20, 0x0

    :try_start_3
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_DYNAMIC_BLACK_LEVEL:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v9, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    .line 1951
    if-eqz v0, :cond_e

    array-length v8, v0

    const/4 v1, 0x4

    if-ne v8, v1, :cond_e

    .line 1952
    nop

    .line 1953
    const/4 v8, 0x0

    :goto_a
    if-ge v8, v1, :cond_d

    .line 1954
    aget v1, v0, v8

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_c

    aget v1, v0, v8

    cmpg-float v1, v1, v20

    if-ltz v1, :cond_c

    aget v1, v0, v8

    sub-float v22, v6, v19

    cmpl-float v1, v1, v22

    if-ltz v1, :cond_b

    goto :goto_b

    .line 1953
    :cond_b
    add-int/lit8 v8, v8, 0x1

    const/4 v1, 0x4

    goto :goto_a

    .line 1955
    :cond_c
    :goto_b
    nop

    .line 1956
    const/4 v1, 0x0

    goto :goto_c

    .line 1953
    :cond_d
    move/from16 v1, v27

    .line 1959
    :goto_c
    if-eqz v1, :cond_e

    .line 1960
    const/4 v1, 0x4

    const/4 v8, 0x0

    invoke-static {v0, v8, v7, v8, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_d

    .line 1963
    :catchall_1
    move-exception v0

    :cond_e
    :goto_d
    nop

    .line 1966
    if-eqz v10, :cond_f

    if-nez v24, :cond_10

    if-nez v34, :cond_10

    .line 1967
    :cond_f
    :try_start_4
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->COLOR_CORRECTION_TRANSFORM:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v9, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/ColorSpaceTransform;

    .line 1968
    if-eqz v0, :cond_10

    .line 1969
    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCcm(Landroid/hardware/camera2/params/ColorSpaceTransform;)[F

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_10

    .line 1970
    if-eqz v0, :cond_10

    move-object/from16 v22, v0

    goto :goto_e

    .line 1974
    :cond_10
    move-object/from16 v22, v10

    :goto_e
    nop

    .line 1975
    nop

    .line 1977
    :try_start_5
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_NOISE_PROFILE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v9, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/util/Pair;

    .line 1978
    if-eqz v0, :cond_14

    array-length v1, v0

    const/4 v8, 0x4

    if-lt v1, v8, :cond_14

    .line 1979
    new-array v1, v8, [F
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 1980
    :try_start_6
    new-array v10, v8, [F
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 1981
    move-object/from16 v23, v0

    const/4 v0, 0x0

    :goto_f
    if-ge v0, v8, :cond_15

    .line 1982
    :try_start_7
    aget-object v8, v23, v0

    .line 1983
    if-eqz v8, :cond_11

    move/from16 v28, v0

    iget-object v0, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v0, :cond_12

    iget-object v0, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->floatValue()F

    move-result v0

    goto :goto_10

    :cond_11
    move/from16 v28, v0

    :cond_12
    move/from16 v0, v20

    :goto_10
    aput v0, v1, v28

    .line 1984
    if-eqz v8, :cond_13

    iget-object v0, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v0, :cond_13

    iget-object v0, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->floatValue()F

    move-result v0

    goto :goto_11

    :cond_13
    move/from16 v0, v20

    :goto_11
    aput v0, v10, v28
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 1981
    add-int/lit8 v0, v28, 0x1

    const/4 v8, 0x4

    goto :goto_f

    .line 1987
    :catchall_2
    move-exception v0

    goto :goto_13

    :catchall_3
    move-exception v0

    goto :goto_12

    :cond_14
    const/4 v1, 0x0

    const/4 v10, 0x0

    goto :goto_13

    :catchall_4
    move-exception v0

    const/4 v1, 0x0

    :goto_12
    const/4 v10, 0x0

    :cond_15
    :goto_13
    move-object v8, v10

    .line 1989
    move/from16 v10, v18

    :try_start_8
    new-array v10, v10, [F

    const v0, 0x3fe66666    # 1.8f

    const/16 v21, 0x0

    aput v0, v10, v21

    aput v19, v10, v27

    const v0, 0x3fcccccd    # 1.6f

    aput v0, v10, v17

    .line 1990
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->COLOR_CORRECTION_GAINS:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v9, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/RggbChannelVector;

    .line 1991
    if-eqz v0, :cond_16

    .line 1992
    invoke-virtual {v0}, Landroid/hardware/camera2/params/RggbChannelVector;->getRed()F

    move-result v18

    const/16 v21, 0x0

    aput v18, v10, v21

    .line 1993
    invoke-virtual {v0}, Landroid/hardware/camera2/params/RggbChannelVector;->getGreenEven()F

    move-result v18

    invoke-virtual {v0}, Landroid/hardware/camera2/params/RggbChannelVector;->getGreenOdd()F

    move-result v19

    add-float v18, v18, v19

    const/high16 v19, 0x3f000000    # 0.5f

    mul-float v18, v18, v19

    aput v18, v10, v27

    .line 1994
    invoke-virtual {v0}, Landroid/hardware/camera2/params/RggbChannelVector;->getBlue()F

    move-result v0

    aput v0, v10, v17
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_10

    .line 1997
    :cond_16
    nop

    .line 1998
    nop

    .line 1999
    nop

    .line 2001
    :try_start_9
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->STATISTICS_LENS_SHADING_CORRECTION_MAP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v9, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/LensShadingMap;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    .line 2002
    if-eqz v0, :cond_17

    move-object/from16 v18, v1

    :try_start_a
    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getColumnCount()I

    move-result v1

    move/from16 v2, v17

    if-lt v1, v2, :cond_18

    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getRowCount()I

    move-result v1

    if-lt v1, v2, :cond_18

    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getGainFactorCount()I

    move-result v1

    if-lez v1, :cond_18

    .line 2003
    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getColumnCount()I

    move-result v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    .line 2004
    :try_start_b
    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getRowCount()I

    move-result v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 2005
    move/from16 v17, v1

    :try_start_c
    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getGainFactorCount()I

    move-result v1

    new-array v1, v1, [F
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 2006
    move/from16 v19, v2

    const/4 v2, 0x0

    :try_start_d
    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/params/LensShadingMap;->copyGainFactors([FI)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_16

    .line 2008
    :catchall_5
    move-exception v0

    goto :goto_16

    :catchall_6
    move-exception v0

    move/from16 v19, v2

    const/4 v2, 0x0

    goto :goto_15

    :catchall_7
    move-exception v0

    move/from16 v17, v1

    const/4 v2, 0x0

    move/from16 v19, v2

    goto :goto_15

    :catchall_8
    move-exception v0

    goto :goto_14

    .line 2002
    :cond_17
    move-object/from16 v18, v1

    :cond_18
    const/4 v2, 0x0

    .line 2008
    move/from16 v17, v2

    move/from16 v19, v17

    goto :goto_15

    :catchall_9
    move-exception v0

    move-object/from16 v18, v1

    :goto_14
    const/4 v2, 0x0

    move/from16 v17, v2

    move/from16 v19, v17

    :goto_15
    const/4 v1, 0x0

    :goto_16
    move-object/from16 v29, v1

    move/from16 v30, v17

    move/from16 v31, v19

    .line 2010
    nop

    .line 2012
    const/16 v1, 0x64

    :try_start_e
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v9, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 2013
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v17

    if-lez v17, :cond_19

    .line 2014
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    goto :goto_17

    .line 2016
    :catchall_a
    move-exception v0

    :cond_19
    :goto_17
    move/from16 v32, v1

    .line 2020
    nop

    .line 2021
    :try_start_f
    const-string v0, "singleRaw"

    .line 2022
    nop

    .line 2023
    nop

    .line 2024
    nop

    .line 2025
    nop

    .line 2026
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v25, v10

    move-wide/from16 v35, v14

    move/from16 v17, v27

    const/16 v37, 0x4

    move-object/from16 v10, p5

    move-object v15, v5

    move-object v5, v7

    move-object v14, v11

    move-object/from16 v7, v18

    move-object/from16 v11, p4

    invoke-static/range {v1 .. v11}, Lcom/motorola/camera/custom/CustomImagingBridge;->tryMultiFrameRawMerge([BIII[FF[F[FLandroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;)Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;

    move-result-object v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_10

    .line 2030
    const-string v8, ""

    if-eqz v1, :cond_1c

    .line 2031
    :try_start_10
    iget v0, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->width:I

    .line 2032
    iget v2, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->height:I

    .line 2033
    iget v4, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->cfaPattern:I

    .line 2034
    iget-object v7, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->blackLevel4:[F

    .line 2035
    iget v6, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->whiteLevel:F

    .line 2036
    const-string v3, "rawBurst"

    .line 2037
    iget v5, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->acceptedFrames:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 2038
    move v11, v2

    move-object/from16 p0, v3

    iget-wide v2, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->headroom:D

    const-wide v19, 0x4003333333333333L    # 2.4

    mul-double v2, v2, v19

    move/from16 v16, v4

    move-object/from16 p1, v5

    const-wide/high16 v4, 0x4020000000000000L    # 8.0

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    const-wide v4, 0x4004cccccccccccdL    # 2.6

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    double-to-float v2, v2

    .line 2039
    iget v3, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->acceptedFrames:I

    .line 2040
    iget-boolean v4, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->superResolved:Z

    if-eqz v4, :cond_1a

    const-string v4, " sr=1"

    goto :goto_18

    :cond_1a
    move-object v4, v8

    .line 2041
    :goto_18
    iget-boolean v5, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->usedGlGuide:Z

    if-eqz v5, :cond_1b

    const-string v5, " glGuide=1"

    goto :goto_19

    :cond_1b
    move-object v5, v8

    :goto_19
    move/from16 v19, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v20, v2

    const-string v2, " rawBurst="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2042
    iget-object v1, v1, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->raw:[I

    move-object/from16 v4, p0

    move-object/from16 v23, v7

    move/from16 v40, v11

    move/from16 v39, v19

    move/from16 v2, v20

    move-object/from16 v26, v22

    move/from16 v27, v24

    move-object/from16 v19, v1

    move/from16 v24, v6

    move/from16 v22, v16

    move-object/from16 v6, p1

    goto :goto_1a

    .line 2044
    :cond_1c
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 2045
    const v2, 0x40266666    # 2.6f

    move/from16 v39, p1

    move/from16 v40, p2

    move-object/from16 v23, v5

    move-object/from16 v19, v16

    move-object/from16 v26, v22

    move/from16 v27, v24

    move/from16 v22, v4

    move/from16 v24, v6

    move-object v4, v0

    move-object v6, v1

    move-object v0, v8

    .line 2047
    :goto_1a
    mul-int v1, v39, v40

    new-array v3, v1, [F

    .line 2048
    const/high16 v28, 0x3e800000    # 0.25f

    move-object/from16 v33, v3

    move/from16 v20, v39

    move/from16 v21, v40

    invoke-static/range {v19 .. v33}, Lcom/motorola/camera/custom/CustomImagingBridge;->developRawWideGamutGpuOrCpu([IIII[FF[F[FZF[FIII[F)[I

    move-result-object v38

    move/from16 v24, v27

    .line 2051
    sget-boolean v5, Lcom/motorola/camera/custom/CustomImagingBridge;->lastDevelopUsedGpu:Z

    .line 2052
    if-eqz v5, :cond_1d

    const-string v5, " gpuRaw=1"

    goto :goto_1b

    :cond_1d
    move-object v5, v8

    :goto_1b
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " proPhoto=1"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 2053
    iget-object v0, v10, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->resolved:[I

    const/4 v5, 0x5

    aget v43, v0, v5

    .line 2054
    if-lez v43, :cond_1e

    .line 2055
    const/16 v41, 0x200

    const/16 v42, 0x18

    invoke-static/range {v38 .. v43}, Lcom/motorola/camera/custom/CustomImagingBridge;->gradePixelBufferStrips([IIIIII)Z

    move-result v0

    move-object/from16 v7, v38

    move/from16 v5, v39

    if-nez v0, :cond_1f

    .line 2056
    const-string v0, "Abort CleanBayerRaw export because strip grading was interrupted"

    invoke-static {v13, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2057
    return-void

    .line 2054
    :cond_1e
    move-object/from16 v7, v38

    move/from16 v5, v39

    .line 2061
    :cond_1f
    iget v0, v10, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    if-lez v0, :cond_20

    iget v0, v10, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->intensity:I

    if-lez v0, :cond_20

    iget v0, v10, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->loadLook(I)Lcom/motorola/camera/custom/LookFilterEngine;

    move-result-object v0

    move-object/from16 v41, v0

    goto :goto_1c

    :cond_20
    const/16 v41, 0x0

    .line 2062
    :goto_1c
    if-eqz v41, :cond_21

    invoke-static {v7, v5}, Lcom/motorola/camera/custom/CustomImagingBridge;->arraySurface([II)Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;

    move-result-object v38

    iget v0, v10, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    move/from16 v42, v0

    iget v0, v10, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->intensity:I

    const/high16 v44, 0x3f800000    # 1.0f

    const/high16 v45, 0x3f800000    # 1.0f

    move/from16 v43, v0

    move/from16 v39, v5

    invoke-static/range {v38 .. v45}, Lcom/motorola/camera/custom/CustomImagingBridge;->applyLook(Lcom/motorola/camera/custom/CustomImagingBridge$PixelSurface;IILcom/motorola/camera/custom/LookFilterEngine;IIFF)Z

    move-result v0

    move/from16 p0, v0

    move/from16 v0, v40

    if-nez p0, :cond_22

    .line 2063
    return-void

    .line 2062
    :cond_21
    move/from16 v0, v40

    .line 2065
    :cond_22
    invoke-static {v3, v7, v5, v0, v2}, Lcom/motorola/camera/custom/UltraHdrSynthesizer;->computeFromLinearAndSdr([F[IIIF)Lcom/motorola/camera/custom/UltraHdrSynthesizer$PlaneResult;

    move-result-object v2

    .line 2067
    nop

    .line 2068
    invoke-static {v2}, Lcom/motorola/camera/custom/UltraHdrSynthesizer;->toAndroidGainmap(Lcom/motorola/camera/custom/UltraHdrSynthesizer$PlaneResult;)Landroid/graphics/Gainmap;

    move-result-object v2

    .line 2069
    if-eqz v41, :cond_23

    if-eqz v2, :cond_23

    .line 2070
    iget v3, v10, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    move/from16 p0, v1

    iget v1, v10, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->intensity:I

    invoke-static {v2, v3, v1}, Lcom/motorola/camera/custom/CustomImagingBridge;->adaptGainmap(Landroid/graphics/Gainmap;II)V

    goto :goto_1d

    .line 2069
    :cond_23
    move/from16 p0, v1

    .line 2073
    :goto_1d
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v5, v0, v1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_10

    .line 2074
    if-nez v1, :cond_24

    return-void

    .line 2077
    :cond_24
    if-eqz v24, :cond_25

    if-eqz v14, :cond_25

    .line 2078
    :try_start_11
    invoke-virtual {v1, v14}, Landroid/graphics/Bitmap;->setColorSpace(Landroid/graphics/ColorSpace;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    goto :goto_1e

    :catchall_b
    move-exception v0

    .line 2080
    :cond_25
    :goto_1e
    if-eqz v2, :cond_26

    .line 2081
    :try_start_12
    invoke-virtual {v1, v2}, Landroid/graphics/Bitmap;->setGainmap(Landroid/graphics/Gainmap;)V

    .line 2083
    :cond_26
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    div-int/lit8 v3, p0, 0x4

    invoke-direct {v0, v3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 2084
    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v5, 0x62

    invoke-virtual {v1, v3, v5, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    move-result v3
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_f

    if-nez v3, :cond_27

    .line 2087
    :try_start_13
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_10

    .line 2084
    return-void

    .line 2085
    :cond_27
    :try_start_14
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v14
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_f

    .line 2087
    :try_start_15
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 2088
    nop

    .line 2090
    move-object/from16 v1, p4

    const/4 v3, 0x0

    invoke-static {v14, v9, v3, v1, v3}, Lcom/motorola/camera/utility/ExifUtility;->appendExifToJpeg([BLandroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/mcf/McfMetadata;Ljava/lang/String;[B)[B

    move-result-object v5
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_10

    .line 2092
    const/4 v0, 0x0

    const/4 v7, 0x0

    move-object/from16 p0, v8

    move-object v8, v3

    move-object v3, v10

    move-object v10, v2

    move-object v2, v1

    move-object v1, v9

    move-object v9, v5

    move-object/from16 v5, p6

    :try_start_16
    invoke-static/range {v0 .. v7}, Lcom/motorola/camera/custom/CustomImagingBridge;->recordShotTelemetry(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2094
    invoke-static {v8, v4, v5}, Lcom/motorola/camera/custom/CustomImagingBridge;->latestCompassForContainer(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Ljava/lang/String;Ljava/lang/String;)Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;

    move-result-object v2

    .line 2095
    iget-object v4, v3, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->summary:Ljava/lang/String;

    .line 2096
    iget-boolean v6, v3, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->wroteMfnrNight:Z

    if-eqz v6, :cond_28

    const-string v6, " mfnrNight=1"

    goto :goto_1f

    :cond_28
    move-object/from16 v6, p0

    .line 2097
    :goto_1f
    iget v7, v3, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->appliedAntibandingHz:I

    if-lez v7, :cond_29

    iget v3, v3, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->appliedAntibandingHz:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " ab="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_20

    :cond_29
    move-object/from16 v3, p0

    .line 2098
    :goto_20
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2a

    move-object/from16 v0, p0

    goto :goto_21

    :cond_2a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_21
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2099
    if-eqz v9, :cond_34

    .line 2100
    new-instance v3, Lcom/motorola/camera/photometadata/PhotoMetadata;

    new-instance v4, Ljava/io/ByteArrayInputStream;

    invoke-direct {v4, v9}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v3, v4}, Lcom/motorola/camera/photometadata/PhotoMetadata;-><init>(Ljava/io/InputStream;)V

    .line 2101
    nop

    .line 2102
    if-eqz v2, :cond_2b

    .line 2103
    invoke-static {v3, v2}, Lcom/motorola/camera/custom/CustomImagingBridge;->stampCompassExif(Lcom/motorola/camera/photometadata/PhotoMetadata;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V

    .line 2104
    move/from16 v4, v17

    goto :goto_22

    .line 2102
    :cond_2b
    const/4 v4, 0x0

    .line 2106
    :goto_22
    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2f

    .line 2107
    nop

    .line 2108
    if-eqz v10, :cond_2c

    const-string v2, " uhdr=raw"

    goto :goto_23

    :cond_2c
    move-object/from16 v2, p0

    .line 2109
    :goto_23
    if-eqz v24, :cond_2d

    const-string v4, " p3=1"

    goto :goto_24

    :cond_2d
    move-object/from16 v4, p0

    .line 2110
    :goto_24
    if-eqz v34, :cond_2e

    invoke-virtual/range {v34 .. v34}, Ljava/lang/Float;->floatValue()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " cct="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_25

    :cond_2e
    move-object/from16 v8, p0

    :goto_25
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " cleanBayer=1"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2111
    const-string v2, "ImageDescription"

    invoke-virtual {v3, v2, v0}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 2112
    const-string v2, "UserComment"

    invoke-virtual {v3, v2, v0}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 2113
    move/from16 v4, v17

    .line 2115
    :cond_2f
    invoke-virtual {v3, v12}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_32

    .line 2116
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    .line 2117
    if-nez v0, :cond_31

    if-eqz v15, :cond_31

    .line 2118
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v15, v1}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [F

    .line 2119
    if-eqz v1, :cond_30

    array-length v2, v1

    if-lez v2, :cond_30

    .line 2120
    const/4 v8, 0x0

    aget v0, v1, v8

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_26

    .line 2119
    :cond_30
    const/4 v8, 0x0

    goto :goto_26

    .line 2117
    :cond_31
    const/4 v8, 0x0

    .line 2123
    :goto_26
    if-eqz v0, :cond_33

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const v2, 0x3dcccccd    # 0.1f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_33

    .line 2124
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/100"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v12, v0}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 2125
    move/from16 v4, v17

    goto :goto_27

    .line 2115
    :cond_32
    const/4 v8, 0x0

    .line 2128
    :cond_33
    :goto_27
    if-eqz v4, :cond_34

    .line 2129
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, v9

    add-int/lit16 v1, v1, 0x400

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 2130
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, v9}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v3, v1, v0, v8}, Lcom/motorola/camera/photometadata/PhotoMetadata;->saveJpegAttributes(Ljava/io/InputStream;Ljava/io/OutputStream;Z)V

    .line 2131
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    .line 2132
    array-length v1, v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    const/16 v2, 0x40

    if-le v1, v2, :cond_34

    .line 2133
    move-object v9, v0

    goto :goto_28

    .line 2137
    :catchall_c
    move-exception v0

    :cond_34
    :goto_28
    nop

    .line 2138
    if-eqz v10, :cond_35

    if-eqz v9, :cond_35

    .line 2139
    :try_start_17
    invoke-static {v14, v9}, Lcom/motorola/camera/custom/CustomImagingBridge;->preserveGainmapExifSafe([B[B)[B

    move-result-object v9

    .line 2142
    :cond_35
    invoke-static/range {p7 .. p7}, Lcom/motorola/camera/storage/MediaFile;->fromMediaFilePath(Lcom/motorola/camera/storage/MediaFilePath;)Lcom/motorola/camera/storage/backend/MediaStoreMediaFile;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/camera/storage/StorageUtils;->createMediaFileWithFallback(Lcom/motorola/camera/storage/MediaFile;)Lcom/motorola/camera/storage/MediaFile;

    move-result-object v0

    .line 2143
    if-nez v0, :cond_36

    return-void

    .line 2144
    :cond_36
    invoke-interface {v0}, Lcom/motorola/camera/storage/MediaFile;->getWriteFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    .line 2145
    if-nez v1, :cond_37

    return-void

    .line 2146
    :cond_37
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_10

    .line 2147
    :try_start_18
    invoke-virtual {v2, v9}, Ljava/io/FileOutputStream;->write([B)V

    .line 2148
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_d

    .line 2149
    :try_start_19
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 2150
    invoke-interface {v0}, Lcom/motorola/camera/storage/MediaFile;->finish()V

    .line 2151
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long v0, v0, v35

    const-wide/32 v2, 0xf4240

    div-long/2addr v0, v2

    .line 2152
    array-length v2, v9

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CleanBayerRaw async saved "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "B) in "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_10

    .line 2155
    goto :goto_2a

    .line 2146
    :catchall_d
    move-exception v0

    move-object v1, v0

    :try_start_1a
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_e

    goto :goto_29

    :catchall_e
    move-exception v0

    :try_start_1b
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_29
    throw v1

    .line 2087
    :catchall_f
    move-exception v0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 2088
    throw v0

    .line 1905
    :cond_38
    array-length v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Raw buffer too small: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_10

    .line 1906
    return-void

    .line 2153
    :catchall_10
    move-exception v0

    .line 2154
    const-string v1, "runCleanBayerExport failed cleanly (DNG unaffected)"

    invoke-static {v13, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2156
    :goto_2a
    return-void
.end method

.method private static sensorTransformToSrgbCcm([F)[F
    .locals 26

    .line 2171
    move-object/from16 v0, p0

    if-eqz v0, :cond_5

    array-length v2, v0

    const/16 v3, 0x9

    if-ge v2, v3, :cond_0

    const/16 v23, 0x0

    goto/16 :goto_3

    .line 2172
    :cond_0
    const/4 v2, 0x0

    aget v4, v0, v2

    const/4 v5, 0x1

    aget v6, v0, v5

    const/4 v7, 0x2

    aget v8, v0, v7

    .line 2173
    const/4 v9, 0x3

    aget v10, v0, v9

    const/4 v11, 0x4

    aget v12, v0, v11

    const/4 v13, 0x5

    aget v14, v0, v13

    .line 2174
    const/4 v15, 0x6

    aget v16, v0, v15

    const/16 v17, 0x7

    aget v18, v0, v17

    const/16 v19, 0x8

    aget v0, v0, v19

    .line 2175
    mul-float v20, v12, v0

    mul-float v21, v14, v18

    sub-float v20, v20, v21

    mul-float v21, v10, v0

    mul-float v22, v14, v16

    const/16 v23, 0x0

    sub-float v1, v21, v22

    neg-float v1, v1

    mul-float v21, v10, v18

    mul-float v22, v12, v16

    sub-float v21, v21, v22

    .line 2176
    mul-float v22, v6, v0

    mul-float v24, v8, v18

    move/from16 v25, v2

    sub-float v2, v22, v24

    neg-float v2, v2

    mul-float/2addr v0, v4

    mul-float v22, v8, v16

    sub-float v0, v0, v22

    mul-float v18, v18, v4

    mul-float v16, v16, v6

    move/from16 v22, v5

    sub-float v5, v18, v16

    neg-float v5, v5

    .line 2177
    mul-float v16, v6, v14

    mul-float v18, v8, v12

    sub-float v16, v16, v18

    mul-float/2addr v14, v4

    mul-float v18, v8, v10

    sub-float v14, v14, v18

    neg-float v14, v14

    mul-float/2addr v12, v4

    mul-float/2addr v10, v6

    sub-float/2addr v12, v10

    .line 2178
    mul-float v4, v4, v20

    mul-float/2addr v6, v1

    add-float/2addr v4, v6

    mul-float v8, v8, v21

    add-float/2addr v4, v8

    .line 2179
    invoke-static {v4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const v8, 0x3727c5ac    # 1.0E-5f

    cmpg-float v6, v6, v8

    if-gez v6, :cond_1

    goto :goto_2

    .line 2180
    :cond_1
    const/high16 v6, 0x3f800000    # 1.0f

    div-float/2addr v6, v4

    .line 2182
    mul-float v20, v20, v6

    mul-float/2addr v2, v6

    mul-float v16, v16, v6

    mul-float/2addr v1, v6

    mul-float/2addr v0, v6

    mul-float/2addr v14, v6

    mul-float v21, v21, v6

    mul-float/2addr v5, v6

    mul-float/2addr v12, v6

    new-array v4, v3, [F

    aput v20, v4, v25

    aput v2, v4, v22

    aput v16, v4, v7

    aput v1, v4, v9

    aput v0, v4, v11

    aput v14, v4, v13

    aput v21, v4, v15

    aput v5, v4, v17

    aput v12, v4, v19

    .line 2187
    new-array v0, v3, [F

    fill-array-data v0, :array_0

    .line 2192
    new-array v1, v3, [F

    .line 2193
    move/from16 v2, v25

    :goto_0
    if-ge v2, v9, :cond_3

    .line 2194
    move/from16 v3, v25

    :goto_1
    if-ge v3, v9, :cond_2

    .line 2195
    mul-int/lit8 v5, v2, 0x3

    add-int v6, v5, v3

    aget v8, v0, v5

    aget v10, v4, v3

    mul-float/2addr v8, v10

    add-int/lit8 v10, v5, 0x1

    aget v10, v0, v10

    add-int/lit8 v11, v3, 0x3

    aget v11, v4, v11

    mul-float/2addr v10, v11

    add-float/2addr v8, v10

    add-int/2addr v5, v7

    aget v5, v0, v5

    add-int/lit8 v10, v3, 0x6

    aget v10, v4, v10

    mul-float/2addr v5, v10

    add-float/2addr v8, v5

    aput v8, v1, v6

    .line 2194
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2193
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2200
    :cond_3
    return-object v1

    .line 2179
    :cond_4
    :goto_2
    return-object v23

    .line 2171
    :cond_5
    const/16 v23, 0x0

    :goto_3
    return-object v23

    nop

    :array_0
    .array-data 4
        0x404f65fe
        -0x403b3d08    # -1.5372f
        -0x4100b780    # -0.4986f
        -0x4087f62b    # -0.9689f
        0x3ff01a37    # 1.8758f
        0x3d29fbe7    # 0.0415f
        0x3d6425af    # 0.0557f
        -0x41af1aa0    # -0.204f
        0x3f874bc7    # 1.057f
    .end array-data
.end method

.method private static setVendorKeyIfSupported(Landroid/hardware/camera2/CaptureRequest$Builder;Ljava/util/Set;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Builder;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "TT;>;TT;)V"
        }
    .end annotation

    .line 587
    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 591
    :cond_0
    :try_start_0
    new-instance p1, Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-direct {p1, p2, p3}, Landroid/hardware/camera2/CaptureRequest$Key;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    .line 592
    invoke-virtual {p0, p1, p4}, Landroid/hardware/camera2/CaptureRequest$Builder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 593
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 594
    return-void

    .line 588
    :cond_1
    :goto_1
    return-void
.end method

.method public static shouldAllowInSensorCrop()Z
    .locals 2

    .line 514
    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->getSelectedProfile()I

    move-result v0

    .line 515
    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static shouldAllowMcf(Z)Z
    .locals 1

    .line 321
    if-eqz p0, :cond_0

    invoke-static {}, Lcom/motorola/camera/custom/CustomImagingBridge;->getSelectedProfile()I

    move-result p0

    const/16 v0, 0x9

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static shouldDisableHdr10ForFps(I)Z
    .locals 0

    .line 2392
    invoke-static {p0}, Lcom/motorola/camera/custom/VideoConfigHelper;->shouldDisableHdr10ForFps(I)Z

    move-result p0

    return p0
.end method

.method private static shouldSkipStockColorTone(Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;)Z
    .locals 4

    .line 818
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 819
    :cond_0
    iget v1, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->profile:I

    const/16 v2, 0x9

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    return v3

    .line 820
    :cond_1
    iget v1, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->profile:I

    invoke-static {v1}, Lcom/motorola/camera/custom/ScenePostProcSelector;->isProtectedProfile(I)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    .line 821
    :cond_2
    iget-object v1, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->resolved:[I

    const/4 v2, 0x5

    aget v1, v1, v2

    if-gtz v1, :cond_3

    iget v1, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    if-lez v1, :cond_4

    iget p0, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->intensity:I

    if-lez p0, :cond_4

    :cond_3
    move v0, v3

    :cond_4
    return v0
.end method

.method public static shouldThermalStepDownFps(II)Z
    .locals 0

    .line 2396
    invoke-static {p0, p1}, Lcom/motorola/camera/custom/VideoConfigHelper;->shouldThermalStepDownFps(II)Z

    move-result p0

    return p0
.end method

.method private static stampCompassExif(Lcom/motorola/camera/photometadata/PhotoMetadata;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V
    .locals 3

    .line 836
    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    iget-object v0, p1, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->accuracy:Ljava/lang/Integer;

    if-eqz v0, :cond_8

    iget-object v0, p1, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->accuracy:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_3

    .line 839
    :cond_0
    iget-object v0, p1, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->trueHeadingDeg:Ljava/lang/Float;

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->trueHeadingDeg:Ljava/lang/Float;

    goto :goto_0

    :cond_1
    iget-object v0, p1, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->headingDeg:Ljava/lang/Float;

    .line 840
    :goto_0
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_2

    .line 841
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Float;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/motorola/camera/custom/CompassSolarHelper;->formatExifDirection(D)Ljava/lang/String;

    move-result-object v0

    .line 842
    if-nez v0, :cond_3

    return-void

    .line 843
    :cond_3
    const-string v1, "GPSImgDirection"

    invoke-virtual {p0, v1}, Lcom/motorola/camera/photometadata/PhotoMetadata;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 844
    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 845
    :cond_4
    invoke-virtual {p0, v1, v0}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 846
    iget-object p1, p1, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->trueHeadingDeg:Ljava/lang/Float;

    if-eqz p1, :cond_5

    const-string p1, "T"

    goto :goto_1

    :cond_5
    const-string p1, "M"

    :goto_1
    const-string v0, "GPSImgDirectionRef"

    invoke-virtual {p0, v0, p1}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 848
    :cond_6
    return-void

    .line 840
    :cond_7
    :goto_2
    return-void

    .line 837
    :cond_8
    :goto_3
    return-void
.end method

.method private static stampExifDescription(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;[BLcom/motorola/camera/photometadata/PhotoMetadata;Ljava/lang/String;)V
    .locals 1

    .line 852
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->stampExifDescription(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;[BLcom/motorola/camera/photometadata/PhotoMetadata;Ljava/lang/String;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V

    .line 853
    return-void
.end method

.method private static stampExifDescription(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;[BLcom/motorola/camera/photometadata/PhotoMetadata;Ljava/lang/String;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V
    .locals 3

    .line 859
    const-string v0, "CustomImagingBridge"

    if-eqz p2, :cond_2

    if-eqz p3, :cond_2

    :try_start_0
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 860
    const-string v1, "ImageDescription"

    invoke-virtual {p2, v1, p3}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 861
    const-string v1, "UserComment"

    invoke-virtual {p2, v1, p3}, Lcom/motorola/camera/photometadata/PhotoMetadata;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 862
    invoke-static {p2, p4}, Lcom/motorola/camera/custom/CustomImagingBridge;->stampCompassExif(Lcom/motorola/camera/photometadata/PhotoMetadata;Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)V

    .line 863
    new-instance p4, Ljava/io/ByteArrayOutputStream;

    array-length v1, p1

    add-int/lit16 v1, v1, 0x800

    invoke-direct {p4, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 864
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const/4 v2, 0x0

    invoke-virtual {p2, v1, p4, v2}, Lcom/motorola/camera/photometadata/PhotoMetadata;->saveJpegAttributes(Ljava/io/InputStream;Ljava/io/OutputStream;Z)V

    .line 865
    invoke-virtual {p4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p4

    .line 866
    invoke-virtual {p2}, Lcom/motorola/camera/photometadata/PhotoMetadata;->isUltraHdr()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-static {p1, p4}, Lcom/motorola/camera/custom/GainmapJpeg;->withExif([B[B)[B

    move-result-object p4

    .line 867
    :cond_0
    if-eqz p4, :cond_1

    array-length p1, p4

    const/16 p2, 0x40

    if-le p1, p2, :cond_1

    .line 868
    iget-object p0, p0, Lcom/motorola/camera/saving/SaveImageService$ImageContainer;->mMediaData:Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;

    invoke-static {p4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/motorola/camera/capturedmediadata/CapturedImageMediaData;->setByteBuffer(Ljava/nio/ByteBuffer;)V

    .line 870
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Shot diag: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 872
    :catchall_0
    move-exception p0

    .line 873
    const-string p1, "stampExifDescription skipped"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    .line 874
    :cond_2
    :goto_0
    nop

    .line 875
    :goto_1
    return-void
.end method

.method private static toByteArray(Ljava/nio/ByteBuffer;)[B
    .locals 1

    .line 2204
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 2205
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/ByteBuffer;

    .line 2206
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    new-array v0, v0, [B

    .line 2207
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 2208
    return-object v0
.end method

.method private static tryMultiFrameRawMerge([BIII[FF[F[FLandroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;)Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;
    .locals 51

    .line 1555
    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v0, p8

    move-object/from16 v1, p9

    move-object/from16 v4, p10

    int-to-long v5, v2

    int-to-long v7, v3

    mul-long/2addr v5, v7

    const-wide/16 v7, 0x5

    mul-long/2addr v7, v5

    const-wide/16 v9, 0x4

    const/16 v18, 0x0

    const/high16 v11, 0x7fc00000    # Float.NaN

    const/4 v12, 0x0

    :try_start_0
    div-long/2addr v7, v9

    long-to-int v7, v7

    .line 1556
    const-wide/16 v8, 0x2

    mul-long/2addr v5, v8

    long-to-int v5, v5

    .line 1557
    mul-int/lit8 v6, v2, 0x10

    add-int v8, v5, v6

    add-int/2addr v6, v7

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 1558
    nop

    .line 1559
    const/4 v8, 0x5

    invoke-static {v4, v7, v6, v8}, Lcom/motorola/camera/custom/MultiFrameBurstController;->snapshotSessionFrames(Ljava/lang/String;III)[Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;

    move-result-object v6

    .line 1560
    array-length v8, v6

    const/4 v9, 0x1

    if-ge v8, v9, :cond_0

    .line 1561
    invoke-static {v12, v11, v11}, Lcom/motorola/camera/custom/MultiFrameBurstController;->recordMergeDiagnostics(ZFF)V

    .line 1562
    return-object v18

    .line 1565
    :cond_0
    nop

    .line 1566
    const-string v8, "3"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const/4 v13, 0x6

    if-eqz v8, :cond_1

    .line 1567
    const/4 v1, 0x4

    goto :goto_0

    .line 1568
    :cond_1
    if-eqz v1, :cond_2

    iget v8, v1, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->zoom:F

    const v15, 0x3fb9999a    # 1.45f

    cmpl-float v8, v8, v15

    if-ltz v8, :cond_2

    iget v1, v1, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->look:I

    if-eq v1, v13, :cond_2

    .line 1569
    const/4 v1, 0x3

    goto :goto_0

    .line 1572
    :cond_2
    move v1, v9

    :goto_0
    nop

    .line 1573
    nop

    .line 1574
    nop

    .line 1575
    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v4, v8}, Lcom/motorola/camera/custom/CustomImagingBridge;->calibratedFocalLengthPx(Ljava/lang/String;F)F

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 1576
    nop

    .line 1577
    nop

    .line 1578
    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v17, 0x64

    if-eqz v0, :cond_9

    .line 1579
    :try_start_1
    sget-object v11, Landroid/hardware/camera2/CaptureResult;->SENSOR_TIMESTAMP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v11}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Long;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1580
    move/from16 v23, v12

    :try_start_2
    sget-object v12, Landroid/hardware/camera2/CaptureResult;->SENSOR_EXPOSURE_TIME:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v12}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Long;

    .line 1581
    sget-object v13, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v13}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    .line 1582
    sget-object v15, Landroid/hardware/camera2/CaptureResult;->LENS_FOCAL_LENGTH:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v15}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Float;

    .line 1583
    sget-object v10, Landroid/hardware/camera2/CaptureResult;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v10}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    .line 1584
    sget-object v9, Landroid/hardware/camera2/CaptureResult;->LENS_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v0, v9}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1585
    if-eqz v11, :cond_3

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v28

    cmp-long v9, v28, v19

    if-lez v9, :cond_3

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v28

    goto :goto_1

    .line 1586
    :cond_3
    move-wide/from16 v28, v19

    :goto_1
    if-eqz v12, :cond_4

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v30

    cmp-long v9, v30, v19

    if-lez v9, :cond_4

    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    move-wide/from16 v25, v11

    goto :goto_2

    .line 1587
    :cond_4
    const-wide/32 v25, 0x989680

    :goto_2
    if-eqz v13, :cond_5

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-lez v9, :cond_5

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v17

    .line 1588
    :cond_5
    if-eqz v15, :cond_6

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v9

    cmpl-float v9, v9, v21

    if-lez v9, :cond_6

    .line 1589
    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v8

    invoke-static {v4, v8}, Lcom/motorola/camera/custom/CustomImagingBridge;->calibratedFocalLengthPx(Ljava/lang/String;F)F

    move-result v4

    move v8, v4

    .line 1591
    :cond_6
    if-eqz v10, :cond_7

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->isFinite(F)Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v10}, Ljava/lang/Float;->floatValue()F

    move-result v4

    goto :goto_3

    .line 1592
    :cond_7
    const/high16 v4, 0x7fc00000    # Float.NaN

    :goto_3
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v13, v8

    goto :goto_4

    :cond_8
    move v13, v8

    move/from16 v0, v23

    :goto_4
    move-wide/from16 v8, v25

    move/from16 v25, v17

    goto :goto_5

    .line 1660
    :catchall_0
    move-exception v0

    move/from16 v23, v12

    goto/16 :goto_1b

    .line 1578
    :cond_9
    move/from16 v23, v12

    move v13, v8

    move/from16 v25, v17

    move-wide/from16 v28, v19

    move/from16 v0, v23

    const/high16 v4, 0x7fc00000    # Float.NaN

    const-wide/32 v8, 0x989680

    .line 1596
    :goto_5
    cmp-long v26, v28, v19

    if-lez v26, :cond_a

    move-wide/from16 v10, v28

    goto :goto_6

    :cond_a
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v10

    .line 1595
    :goto_6
    invoke-static {v10, v11, v8, v9}, Lcom/motorola/camera/custom/TelemetryCollector;->latestGyroExcursionRad(JJ)F

    move-result v10

    .line 1597
    cmpg-float v11, v10, v21

    if-gez v11, :cond_b

    move/from16 v30, v21

    goto :goto_7

    :cond_b
    move/from16 v30, v10

    .line 1598
    :goto_7
    cmpl-float v10, v13, v21

    if-lez v10, :cond_c

    mul-float v10, v13, v30

    goto :goto_8

    :cond_c
    move/from16 v10, v21

    .line 1599
    :goto_8
    invoke-static {v6, v4}, Lcom/motorola/camera/custom/MultiFrameBurstController;->computeFocusSpreadDiopters([Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;F)F

    move-result v11

    .line 1600
    nop

    .line 1601
    if-lez v26, :cond_d

    move-wide/from16 v31, v28

    goto :goto_9

    :cond_d
    const-wide/high16 v31, -0x8000000000000000L

    .line 1602
    :goto_9
    array-length v12, v6

    const-wide v33, 0x7fffffffffffffffL

    move/from16 v15, v23

    move-wide/from16 v35, v33

    :goto_a
    if-ge v15, v12, :cond_10

    aget-object v14, v6, v15

    .line 1603
    move-wide/from16 p8, v8

    iget-wide v8, v14, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->timestampNs:J

    cmp-long v8, v8, v19

    if-lez v8, :cond_f

    .line 1604
    iget-wide v8, v14, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->timestampNs:J

    cmp-long v8, v8, v35

    if-gez v8, :cond_e

    iget-wide v8, v14, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->timestampNs:J

    move-wide/from16 v35, v8

    .line 1605
    :cond_e
    iget-wide v8, v14, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->timestampNs:J

    cmp-long v8, v8, v31

    if-lez v8, :cond_f

    iget-wide v8, v14, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->timestampNs:J

    move-wide/from16 v31, v8

    .line 1602
    :cond_f
    add-int/lit8 v15, v15, 0x1

    move-wide/from16 v8, p8

    goto :goto_a

    .line 1608
    :cond_10
    move-wide/from16 p8, v8

    cmp-long v8, v31, v35

    if-lez v8, :cond_11

    cmp-long v8, v35, v33

    if-gez v8, :cond_11

    sub-long v8, v31, v35

    long-to-float v8, v8

    const v9, 0x49742400    # 1000000.0f

    div-float/2addr v8, v9

    goto :goto_b

    :cond_11
    const/high16 v8, 0x7fc00000    # Float.NaN

    .line 1610
    :goto_b
    const/4 v9, 0x4

    if-ne v1, v9, :cond_12

    const/4 v9, 0x1

    goto :goto_c

    :cond_12
    move/from16 v9, v23

    :goto_c
    invoke-static {v6, v4, v0, v10, v9}, Lcom/motorola/camera/custom/MultiFrameBurstController;->hasFocusDriftOrMotion([Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;FIFZ)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1613
    const/4 v0, 0x1

    invoke-static {v0, v11, v8}, Lcom/motorola/camera/custom/MultiFrameBurstController;->recordMergeDiagnostics(ZFF)V

    .line 1614
    return-object v18

    .line 1617
    :cond_13
    const/4 v0, 0x3

    if-ne v1, v0, :cond_14

    const/16 v0, 0x8

    goto :goto_d

    :cond_14
    const/4 v0, 0x6

    .line 1618
    :goto_d
    new-instance v4, Lcom/motorola/camera/custom/MultiFrameRawEngine;

    invoke-direct {v4, v1, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;-><init>(II)V

    .line 1620
    cmp-long v0, v35, v33

    if-gez v0, :cond_15

    move-wide/from16 v0, v35

    goto :goto_e

    :cond_15
    move-wide/from16 v0, v28

    .line 1621
    :goto_e
    nop

    .line 1622
    nop

    .line 1623
    array-length v9, v6

    const-wide/16 v14, -0x1

    move/from16 v10, v23

    move/from16 v24, v10

    :goto_f
    if-ge v10, v9, :cond_1d

    aget-object v12, v6, v10

    .line 1624
    move/from16 v16, v8

    move/from16 v17, v9

    iget-wide v8, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->timestampNs:J

    cmp-long v8, v8, v14

    if-lez v8, :cond_1c

    if-lez v26, :cond_16

    iget-wide v8, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->timestampNs:J

    cmp-long v8, v8, v28

    if-nez v8, :cond_16

    move-wide/from16 v31, p8

    move-wide/from16 v43, v0

    move-object v1, v4

    move/from16 v38, v5

    move-object/from16 v22, v6

    move/from16 v37, v7

    move/from16 v27, v10

    move/from16 v40, v11

    move/from16 v39, v13

    move/from16 v41, v16

    move/from16 v23, v17

    const/16 v33, 0x1

    goto/16 :goto_14

    .line 1625
    :cond_16
    iget-object v8, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->raw:[B

    invoke-static {v8, v2, v3, v7, v5}, Lcom/motorola/camera/custom/CustomImagingBridge;->unpackRawAuto([BIIII)[I

    move-result-object v8

    .line 1626
    if-nez v8, :cond_17

    move-wide/from16 v31, p8

    move-wide/from16 v43, v0

    move-object v1, v4

    move/from16 v38, v5

    move-object/from16 v22, v6

    move/from16 v37, v7

    move/from16 v27, v10

    move/from16 v40, v11

    move/from16 v39, v13

    move/from16 v41, v16

    move/from16 v23, v17

    const/16 v33, 0x1

    goto/16 :goto_14

    .line 1627
    :cond_17
    iget-wide v14, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->exposureNs:J

    cmp-long v9, v14, v19

    if-lez v9, :cond_18

    iget-wide v14, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->exposureNs:J

    goto :goto_10

    :cond_18
    move-wide/from16 v14, p8

    .line 1628
    :goto_10
    iget v9, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->iso:I

    if-lez v9, :cond_19

    iget v9, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->iso:I

    goto :goto_11

    :cond_19
    move/from16 v9, v25

    .line 1629
    :goto_11
    iget v2, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->focalLengthPx:F

    cmpl-float v2, v2, v21

    if-lez v2, :cond_1a

    iget v2, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->focalLengthPx:F

    goto :goto_12

    :cond_1a
    move v2, v13

    .line 1630
    :goto_12
    iget v3, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->gyroExcursionRad:F

    cmpl-float v3, v3, v21

    if-ltz v3, :cond_1b

    iget v3, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->gyroExcursionRad:F

    goto :goto_13

    :cond_1b
    move/from16 v3, v21

    .line 1631
    :goto_13
    move/from16 v31, v3

    move-object/from16 p10, v4

    iget-wide v3, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->timestampNs:J

    invoke-static {v0, v1, v3, v4, v2}, Lcom/motorola/camera/custom/TelemetryCollector;->interFrameGyroShiftPx(JJF)[F

    move-result-object v3

    .line 1632
    move-wide/from16 v35, v0

    new-instance v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;

    move v1, v7

    move-object v4, v8

    iget-wide v7, v12, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->timestampNs:J

    move/from16 v32, v11

    move v11, v9

    move-wide/from16 v49, v14

    move v15, v10

    move-wide/from16 v9, v49

    aget v14, v3, v23

    const/16 v27, 0x1

    aget v3, v3, v27

    move-object/from16 v42, p10

    move/from16 v37, v1

    move-object v1, v4

    move/from16 v38, v5

    move-object/from16 v22, v6

    move-object/from16 v45, v12

    move/from16 v39, v13

    move/from16 v41, v16

    move/from16 v23, v17

    move/from16 v33, v27

    move/from16 v12, v31

    move/from16 v40, v32

    move-wide/from16 v43, v35

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v16, p6

    move-object/from16 v17, p7

    move-wide/from16 v31, p8

    move v13, v2

    move/from16 v27, v15

    move/from16 v2, p1

    move v15, v3

    move/from16 v3, p2

    invoke-direct/range {v0 .. v17}, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;-><init>([IIII[FFJJIFFFF[F[F)V

    move-object/from16 v1, v42

    invoke-virtual {v1, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->addFrame(Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;)V

    .line 1635
    move-object/from16 v0, v45

    iget-wide v4, v0, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->timestampNs:J

    .line 1636
    add-int/lit8 v24, v24, 0x1

    move-wide v14, v4

    goto :goto_14

    .line 1624
    :cond_1c
    move-wide/from16 v31, p8

    move-wide/from16 v43, v0

    move-object v1, v4

    move/from16 v38, v5

    move-object/from16 v22, v6

    move/from16 v37, v7

    move/from16 v27, v10

    move/from16 v40, v11

    move/from16 v39, v13

    move/from16 v41, v16

    move/from16 v23, v17

    const/16 v33, 0x1

    .line 1623
    :goto_14
    add-int/lit8 v10, v27, 0x1

    move-object v4, v1

    move-object/from16 v6, v22

    move/from16 v9, v23

    move-wide/from16 p8, v31

    move/from16 v7, v37

    move/from16 v5, v38

    move/from16 v13, v39

    move/from16 v11, v40

    move/from16 v8, v41

    move-wide/from16 v0, v43

    const/16 v23, 0x0

    goto/16 :goto_f

    .line 1638
    :cond_1d
    move-wide/from16 v31, p8

    move-wide/from16 v43, v0

    move-object v1, v4

    move/from16 v38, v5

    move/from16 v37, v7

    move/from16 v41, v8

    move/from16 v40, v11

    move/from16 v39, v13

    const/16 v33, 0x1

    if-nez v24, :cond_1e

    .line 1639
    move/from16 v0, v40

    move/from16 v4, v41

    const/4 v5, 0x0

    invoke-static {v5, v0, v4}, Lcom/motorola/camera/custom/MultiFrameBurstController;->recordMergeDiagnostics(ZFF)V

    .line 1640
    return-object v18

    .line 1642
    :cond_1e
    move/from16 v0, v40

    move/from16 v4, v41

    const/4 v5, 0x0

    move-object/from16 v6, p0

    move/from16 v7, v37

    move/from16 v8, v38

    invoke-static {v6, v2, v3, v7, v8}, Lcom/motorola/camera/custom/CustomImagingBridge;->unpackRawAuto([BIIII)[I

    move-result-object v6

    .line 1643
    if-nez v6, :cond_1f

    .line 1644
    invoke-static {v5, v0, v4}, Lcom/motorola/camera/custom/MultiFrameBurstController;->recordMergeDiagnostics(ZFF)V

    .line 1645
    return-object v18

    .line 1647
    :cond_1f
    cmp-long v7, v28, v14

    if-lez v7, :cond_20

    goto :goto_15

    :cond_20
    const-wide/16 v7, 0x1

    add-long v28, v14, v7

    :goto_15
    move-wide/from16 v7, v28

    .line 1648
    move/from16 v13, v39

    move-wide/from16 v9, v43

    invoke-static {v9, v10, v7, v8, v13}, Lcom/motorola/camera/custom/TelemetryCollector;->interFrameGyroShiftPx(JJF)[F

    move-result-object v9

    .line 1649
    move/from16 v40, v0

    new-instance v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;

    aget v14, v9, v5

    aget v15, v9, v33

    move-object/from16 v5, p4

    move-object/from16 v16, p6

    move-object/from16 v17, p7

    move-object/from16 v48, v1

    move/from16 v47, v4

    move-object v1, v6

    move/from16 v11, v25

    move/from16 v12, v30

    move-wide/from16 v9, v31

    move/from16 v46, v40

    move/from16 v4, p3

    move/from16 v6, p5

    invoke-direct/range {v0 .. v17}, Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;-><init>([IIII[FFJJIFFFF[F[F)V

    move-object/from16 v1, v48

    invoke-virtual {v1, v0}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->addFrame(Lcom/motorola/camera/custom/MultiFrameRawEngine$FrameInput;)V

    .line 1652
    nop

    .line 1653
    invoke-virtual {v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->size()I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_23

    .line 1654
    invoke-static {}, Lcom/motorola/camera/custom/GpuComputeContext;->acquire()Lcom/motorola/camera/custom/GpuComputeContext$Scope;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 1655
    if-eqz v3, :cond_21

    :try_start_3
    invoke-virtual {v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->mergeOnCurrentGlContext()Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;

    move-result-object v0

    goto :goto_16

    :cond_21
    invoke-virtual {v1}, Lcom/motorola/camera/custom/MultiFrameRawEngine;->merge()Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1656
    :goto_16
    if-eqz v3, :cond_24

    :try_start_4
    invoke-virtual {v3}, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_18

    .line 1654
    :catchall_1
    move-exception v0

    move-object v1, v0

    if-eqz v3, :cond_22

    :try_start_5
    invoke-virtual {v3}, Lcom/motorola/camera/custom/GpuComputeContext$Scope;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_17

    :catchall_2
    move-exception v0

    :try_start_6
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_22
    :goto_17
    throw v1

    .line 1653
    :cond_23
    move-object/from16 v0, v18

    .line 1658
    :cond_24
    :goto_18
    if-eqz v0, :cond_26

    iget v1, v0, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->acceptedFrames:I

    if-ge v1, v2, :cond_25

    goto :goto_19

    :cond_25
    const/4 v12, 0x0

    goto :goto_1a

    :cond_26
    :goto_19
    move/from16 v12, v33

    :goto_1a
    move/from16 v1, v46

    move/from16 v4, v47

    invoke-static {v12, v1, v4}, Lcom/motorola/camera/custom/MultiFrameBurstController;->recordMergeDiagnostics(ZFF)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 1659
    return-object v0

    .line 1660
    :catchall_3
    move-exception v0

    .line 1661
    :goto_1b
    const/high16 v1, 0x7fc00000    # Float.NaN

    const/4 v5, 0x0

    invoke-static {v5, v1, v1}, Lcom/motorola/camera/custom/MultiFrameBurstController;->recordMergeDiagnostics(ZFF)V

    .line 1662
    const-string v1, "CustomImagingBridge"

    const-string v2, "MultiFrameRaw merge skipped (singleRaw fallback)"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1663
    return-object v18
.end method

.method private static tryProfile0ZslRawUpgrade(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;IIZZ)Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;
    .locals 25

    .line 1731
    move-object/from16 v9, p1

    move/from16 v1, p2

    move/from16 v2, p3

    const/4 v15, 0x0

    const/16 v0, 0x40

    if-lt v1, v0, :cond_1d

    if-lt v2, v0, :cond_1d

    and-int/lit8 v0, v1, 0x3

    if-nez v0, :cond_1d

    and-int/lit8 v0, v2, 0x1

    if-nez v0, :cond_1d

    int-to-long v3, v1

    int-to-long v5, v2

    mul-long/2addr v3, v5

    const-wide/32 v5, 0x1312d00

    cmp-long v0, v3, v5

    if-lez v0, :cond_0

    move-object/from16 v16, v15

    goto/16 :goto_18

    .line 1735
    :cond_0
    move-object/from16 v0, p0

    :try_start_0
    invoke-static {v0, v15}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCameraId(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 1736
    invoke-static {v0}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCaptureResult(Lcom/motorola/camera/saving/SaveImageService$ImageContainer;)Landroid/hardware/camera2/TotalCaptureResult;

    move-result-object v8

    .line 1737
    if-eqz v10, :cond_1c

    if-nez v8, :cond_1

    move-object/from16 v16, v15

    goto/16 :goto_16

    .line 1739
    :cond_1
    const/4 v11, 0x0

    invoke-static {v1, v2, v11}, Lcom/motorola/camera/custom/MultiFrameBurstController;->estimateRawBytesForGeometry(IIZ)I

    move-result v0

    .line 1740
    const/4 v12, 0x1

    invoke-static {v1, v2, v12}, Lcom/motorola/camera/custom/MultiFrameBurstController;->estimateRawBytesForGeometry(IIZ)I

    move-result v3

    .line 1741
    if-gtz v0, :cond_2

    return-object v15

    .line 1742
    :cond_2
    mul-int/lit8 v4, v1, 0x10

    add-int/2addr v3, v4

    add-int/2addr v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1743
    nop

    .line 1744
    const/4 v4, 0x6

    invoke-static {v10, v0, v3, v4}, Lcom/motorola/camera/custom/MultiFrameBurstController;->snapshotSessionFrames(Ljava/lang/String;III)[Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;

    move-result-object v3

    .line 1745
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->latestCamera0TempC()Ljava/lang/Float;

    move-result-object v0

    .line 1746
    iget v4, v9, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->profile:I

    iget v5, v9, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->zoom:F

    iget v6, v9, Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;->lux:F

    .line 1748
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    move/from16 v21, v0

    goto :goto_0

    :cond_3
    const/high16 v21, 0x7fc00000    # Float.NaN

    :goto_0
    array-length v0, v3

    .line 1746
    move/from16 v19, p4

    move/from16 v20, p5

    move/from16 v22, v0

    move/from16 v16, v4

    move/from16 v17, v5

    move/from16 v18, v6

    invoke-static/range {v16 .. v22}, Lcom/motorola/camera/custom/MultiFrameBurstController;->resolveProfile0ZslRawFrameBudget(IFFZZFI)I

    move-result v4

    .line 1749
    const/4 v14, 0x2

    if-ge v4, v14, :cond_4

    return-object v15

    .line 1751
    :cond_4
    invoke-static {v10}, Lcom/motorola/camera/settings/SettingsManager;->getCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    move-result-object v5

    .line 1752
    if-nez v5, :cond_5

    return-object v15

    .line 1753
    :cond_5
    nop

    .line 1754
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_COLOR_FILTER_ARRANGEMENT:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v0}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1755
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v6, v0

    goto :goto_1

    :cond_6
    move v6, v11

    .line 1756
    :goto_1
    const/4 v0, 0x4

    move v7, v4

    new-array v4, v0, [F

    const/high16 v16, 0x42800000    # 64.0f

    aput v16, v4, v11

    aput v16, v4, v12

    aput v16, v4, v14

    const/4 v13, 0x3

    aput v16, v4, v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    .line 1757
    move-object/from16 v16, v15

    :try_start_1
    sget-object v15, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_BLACK_LEVEL_PATTERN:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v15}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroid/hardware/camera2/params/BlackLevelPattern;

    .line 1758
    if-eqz v15, :cond_7

    .line 1759
    move/from16 p4, v13

    invoke-virtual {v15, v11, v11}, Landroid/hardware/camera2/params/BlackLevelPattern;->getOffsetForIndex(II)I

    move-result v13

    int-to-float v13, v13

    aput v13, v4, v11

    .line 1760
    invoke-virtual {v15, v12, v11}, Landroid/hardware/camera2/params/BlackLevelPattern;->getOffsetForIndex(II)I

    move-result v13

    int-to-float v13, v13

    aput v13, v4, v12

    .line 1761
    invoke-virtual {v15, v11, v12}, Landroid/hardware/camera2/params/BlackLevelPattern;->getOffsetForIndex(II)I

    move-result v13

    int-to-float v13, v13

    aput v13, v4, v14

    .line 1762
    invoke-virtual {v15, v12, v12}, Landroid/hardware/camera2/params/BlackLevelPattern;->getOffsetForIndex(II)I

    move-result v13

    int-to-float v13, v13

    aput v13, v4, p4

    goto :goto_2

    .line 1758
    :cond_7
    move/from16 p4, v13

    .line 1764
    :goto_2
    sget-object v13, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_WHITE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v5, v13}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    .line 1765
    if-eqz v13, :cond_8

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-lez v15, :cond_8

    invoke-virtual {v13}, Ljava/lang/Integer;->floatValue()F

    move-result v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    goto :goto_3

    :cond_8
    const v13, 0x447fc000    # 1023.0f

    .line 1767
    :goto_3
    nop

    .line 1768
    nop

    .line 1770
    :try_start_2
    sget-object v15, Landroid/hardware/camera2/CaptureResult;->SENSOR_NOISE_PROFILE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v8, v15}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [Landroid/util/Pair;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 1771
    if-eqz v15, :cond_b

    move/from16 v17, v12

    :try_start_3
    array-length v12, v15

    if-lt v12, v0, :cond_c

    .line 1772
    new-array v12, v0, [F
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1773
    :try_start_4
    new-array v14, v0, [F
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 1774
    nop

    :goto_4
    if-ge v11, v0, :cond_d

    .line 1775
    :try_start_5
    aget-object v0, v15, v11

    .line 1776
    const/16 v20, 0x0

    if-eqz v0, :cond_9

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-eqz v1, :cond_9

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->floatValue()F

    move-result v1

    goto :goto_5

    :cond_9
    move/from16 v1, v20

    :goto_5
    aput v1, v12, v11

    .line 1777
    if-eqz v0, :cond_a

    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v1, :cond_a

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->floatValue()F

    move-result v20

    :cond_a
    aput v20, v14, v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1774
    add-int/lit8 v11, v11, 0x1

    move/from16 v1, p2

    const/4 v0, 0x4

    goto :goto_4

    .line 1780
    :catchall_0
    move-exception v0

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object/from16 v14, v16

    goto :goto_7

    :catchall_2
    move-exception v0

    goto :goto_6

    .line 1771
    :cond_b
    move/from16 v17, v12

    .line 1780
    :cond_c
    move-object/from16 v12, v16

    move-object v14, v12

    goto :goto_7

    :catchall_3
    move-exception v0

    move/from16 v17, v12

    :goto_6
    move-object/from16 v12, v16

    move-object v14, v12

    :cond_d
    :goto_7
    nop

    .line 1782
    :try_start_6
    array-length v0, v3

    sub-int/2addr v0, v7

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    .line 1783
    array-length v0, v3

    add-int/lit8 v0, v0, -0x1

    aget-object v0, v3, v0

    .line 1784
    iget-object v0, v0, Lcom/motorola/camera/custom/MultiFrameBurstController$BurstFrameSnapshot;->raw:[B

    .line 1785
    move/from16 v1, p2

    move-object v11, v5

    move v3, v6

    move-object v6, v12

    move v5, v13

    move-object v7, v14

    invoke-static/range {v0 .. v10}, Lcom/motorola/camera/custom/CustomImagingBridge;->tryMultiFrameRawMerge([BIII[FF[F[FLandroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/CustomImagingBridge$ShotDecision;Ljava/lang/String;)Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;

    move-result-object v15

    .line 1788
    if-eqz v15, :cond_1b

    iget v0, v15, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->acceptedFrames:I

    const/4 v3, 0x2

    if-lt v0, v3, :cond_1b

    iget v0, v15, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->width:I

    if-ne v0, v1, :cond_1b

    iget v0, v15, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->height:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    if-eq v0, v2, :cond_e

    goto/16 :goto_15

    .line 1793
    :cond_e
    nop

    .line 1795
    :try_start_7
    sget-object v0, Landroid/graphics/ColorSpace$Named;->DISPLAY_P3:Landroid/graphics/ColorSpace$Named;

    invoke-static {v0}, Landroid/graphics/ColorSpace;->get(Landroid/graphics/ColorSpace$Named;)Landroid/graphics/ColorSpace;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz v0, :cond_f

    move/from16 v0, v17

    goto :goto_8

    :cond_f
    const/4 v0, 0x0

    .line 1796
    :goto_8
    move v6, v0

    goto :goto_9

    :catchall_4
    move-exception v0

    const/4 v6, 0x0

    .line 1797
    :goto_9
    :try_start_8
    invoke-static {v10}, Lcom/motorola/camera/custom/CustomImagingBridge;->isFrontCameraId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    move-object/from16 v0, v16

    goto :goto_a

    :cond_10
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->latestRearAmbientCctK()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    .line 1798
    :goto_a
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_COLOR_TRANSFORM1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v11, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/camera2/params/ColorSpaceTransform;

    invoke-static {v3}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCcm(Landroid/hardware/camera2/params/ColorSpaceTransform;)[F

    move-result-object v19

    .line 1799
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_COLOR_TRANSFORM2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v11, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/camera2/params/ColorSpaceTransform;

    invoke-static {v3}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCcm(Landroid/hardware/camera2/params/ColorSpaceTransform;)[F

    move-result-object v21

    .line 1800
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_REFERENCE_ILLUMINANT1:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v11, v3}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 1801
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_REFERENCE_ILLUMINANT2:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v11, v4}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Byte;

    .line 1802
    if-eqz v19, :cond_14

    .line 1803
    nop

    .line 1804
    if-eqz v3, :cond_11

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_b

    :cond_11
    const/16 v3, 0x15

    :goto_b
    move/from16 v20, v3

    .line 1805
    if-eqz v4, :cond_12

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v3

    and-int/lit16 v3, v3, 0xff

    goto :goto_c

    :cond_12
    const/16 v3, 0x11

    :goto_c
    move/from16 v22, v3

    .line 1806
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v13

    move/from16 v23, v13

    goto :goto_d

    :cond_13
    const/high16 v23, 0x7fc00000    # Float.NaN

    .line 1803
    :goto_d
    move/from16 v24, v6

    invoke-static/range {v19 .. v24}, Lcom/motorola/camera/custom/CleanBayerRawProcessor;->dualIlluminantSensorToOutputCcm([FI[FIFZ)[F

    move-result-object v0

    goto :goto_e

    .line 1807
    :cond_14
    move-object/from16 v0, v16

    .line 1808
    :goto_e
    if-nez v0, :cond_15

    .line 1809
    sget-object v3, Landroid/hardware/camera2/CaptureResult;->COLOR_CORRECTION_TRANSFORM:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v8, v3}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/camera2/params/ColorSpaceTransform;

    .line 1810
    if-eqz v3, :cond_15

    invoke-static {v3}, Lcom/motorola/camera/custom/CustomImagingBridge;->extractCcm(Landroid/hardware/camera2/params/ColorSpaceTransform;)[F

    move-result-object v0

    move-object v7, v0

    goto :goto_f

    .line 1812
    :cond_15
    move-object v7, v0

    :goto_f
    move/from16 v3, p4

    new-array v3, v3, [F

    const v0, 0x3fe66666    # 1.8f

    const/16 v18, 0x0

    aput v0, v3, v18

    const/high16 v0, 0x3f800000    # 1.0f

    aput v0, v3, v17

    const v0, 0x3fcccccd    # 1.6f

    const/4 v4, 0x2

    aput v0, v3, v4

    .line 1813
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->COLOR_CORRECTION_GAINS:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v8, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/RggbChannelVector;

    .line 1814
    if-eqz v0, :cond_16

    .line 1815
    invoke-virtual {v0}, Landroid/hardware/camera2/params/RggbChannelVector;->getRed()F

    move-result v4

    const/16 v18, 0x0

    aput v4, v3, v18

    .line 1816
    invoke-virtual {v0}, Landroid/hardware/camera2/params/RggbChannelVector;->getGreenEven()F

    move-result v4

    invoke-virtual {v0}, Landroid/hardware/camera2/params/RggbChannelVector;->getGreenOdd()F

    move-result v5

    add-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    aput v4, v3, v17

    .line 1817
    invoke-virtual {v0}, Landroid/hardware/camera2/params/RggbChannelVector;->getBlue()F

    move-result v0

    const/4 v4, 0x2

    aput v0, v3, v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    .line 1819
    :cond_16
    nop

    .line 1820
    nop

    .line 1822
    :try_start_9
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->STATISTICS_LENS_SHADING_CORRECTION_MAP:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v8, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/params/LensShadingMap;

    .line 1823
    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getColumnCount()I

    move-result v4

    const/4 v5, 0x2

    if-lt v4, v5, :cond_17

    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getRowCount()I

    move-result v4

    if-lt v4, v5, :cond_17

    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getGainFactorCount()I

    move-result v4

    if-lez v4, :cond_17

    .line 1824
    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getColumnCount()I

    move-result v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    .line 1825
    :try_start_a
    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getRowCount()I

    move-result v5
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 1826
    :try_start_b
    invoke-virtual {v0}, Landroid/hardware/camera2/params/LensShadingMap;->getGainFactorCount()I

    move-result v9

    new-array v9, v9, [F
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 1827
    const/4 v10, 0x0

    :try_start_c
    invoke-virtual {v0, v9, v10}, Landroid/hardware/camera2/params/LensShadingMap;->copyGainFactors([FI)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_11

    .line 1829
    :catchall_5
    move-exception v0

    goto :goto_11

    :catchall_6
    move-exception v0

    const/4 v10, 0x0

    goto :goto_10

    :catchall_7
    move-exception v0

    const/4 v10, 0x0

    move v5, v10

    goto :goto_10

    .line 1823
    :cond_17
    const/4 v10, 0x0

    .line 1829
    move v4, v10

    move v5, v4

    move-object/from16 v9, v16

    goto :goto_11

    :catchall_8
    move-exception v0

    const/4 v10, 0x0

    move v4, v10

    move v5, v4

    :goto_10
    move-object/from16 v9, v16

    :goto_11
    move v11, v4

    move v12, v5

    .line 1830
    nop

    .line 1831
    :try_start_d
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->SENSOR_SENSITIVITY:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v8, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 1832
    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-lez v4, :cond_18

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v13, v0

    goto :goto_12

    .line 1834
    :cond_18
    const/16 v0, 0x64

    move v13, v0

    :goto_12
    mul-int v0, v1, v2

    new-array v14, v0, [F

    .line 1835
    iget-object v0, v15, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->raw:[I

    move/from16 v24, v6

    move-object v6, v3

    iget v3, v15, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->cfaPattern:I

    iget-object v4, v15, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->blackLevel4:[F

    iget v5, v15, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->whiteLevel:F

    move/from16 v18, v10

    move-object v10, v9

    const v9, 0x3e19999a    # 0.15f

    move/from16 v8, v24

    invoke-static/range {v0 .. v14}, Lcom/motorola/camera/custom/CustomImagingBridge;->developRawWideGamutGpuOrCpu([IIII[FF[F[FZF[FIII[F)[I

    move-result-object v2

    move v6, v8

    .line 1838
    new-instance v1, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;

    iget v4, v15, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->acceptedFrames:I

    iget-boolean v0, v15, Lcom/motorola/camera/custom/MultiFrameRawEngine$Result;->usedGlGuide:Z

    if-nez v0, :cond_1a

    sget-boolean v0, Lcom/motorola/camera/custom/CustomImagingBridge;->lastDevelopUsedGpu:Z

    if-eqz v0, :cond_19

    goto :goto_13

    :cond_19
    move/from16 v5, v18

    goto :goto_14

    :cond_1a
    :goto_13
    move/from16 v5, v17

    :goto_14
    move-object v3, v14

    invoke-direct/range {v1 .. v6}, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;-><init>([I[FIZZ)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    return-object v1

    .line 1790
    :cond_1b
    :goto_15
    return-object v16

    .line 1840
    :catchall_9
    move-exception v0

    goto :goto_17

    .line 1737
    :cond_1c
    move-object/from16 v16, v15

    :goto_16
    return-object v16

    .line 1840
    :catchall_a
    move-exception v0

    move-object/from16 v16, v15

    .line 1841
    :goto_17
    return-object v16

    .line 1731
    :cond_1d
    move-object/from16 v16, v15

    .line 1733
    :goto_18
    return-object v16
.end method

.method private static unpackRawAuto([BIIII)[I
    .locals 2

    .line 1668
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-gtz p2, :cond_0

    goto :goto_0

    .line 1669
    :cond_0
    array-length v1, p0

    if-lt v1, p4, :cond_1

    .line 1670
    array-length p3, p0

    div-int/2addr p3, p2

    const/4 p4, 0x1

    invoke-static {p0, p1, p2, p3, p4}, Lcom/motorola/camera/custom/CleanBayerRawProcessor;->unpackRaw16ToInt([BIIIZ)[I

    move-result-object p0

    return-object p0

    .line 1672
    :cond_1
    array-length p4, p0

    if-lt p4, p3, :cond_2

    .line 1673
    array-length p3, p0

    div-int/2addr p3, p2

    invoke-static {p0, p1, p2, p3}, Lcom/motorola/camera/custom/CleanBayerRawProcessor;->unpackRaw10ToInt([BIII)[I

    move-result-object p0

    return-object p0

    .line 1675
    :cond_2
    return-object v0

    .line 1668
    :cond_3
    :goto_0
    return-object v0
.end method

.method private static writePublicTelemetrySidecar(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 2601
    const-string v0, "is_pending"

    if-eqz p0, :cond_9

    if-eqz p2, :cond_9

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_7

    .line 2602
    :cond_0
    nop

    .line 2604
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2605
    goto :goto_0

    :catchall_0
    move-exception v2

    move-object v2, v1

    .line 2606
    :goto_0
    const-string v3, ".telemetry.json"

    if-eqz v2, :cond_6

    .line 2607
    nop

    .line 2609
    :try_start_1
    const-string v4, "external_primary"

    invoke-static {v4}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 2610
    if-eqz v4, :cond_4

    .line 2611
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 2612
    const-string v6, "_display_name"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2613
    const-string v6, "mime_type"

    const-string v7, "application/json"

    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2614
    const-string v6, "relative_path"

    const-string v7, "Documents/Edge50Telemetry"

    invoke-virtual {v5, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2615
    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2616
    invoke-virtual {v2, v4, v5}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 2617
    if-eqz v4, :cond_4

    .line 2618
    :try_start_2
    invoke-virtual {v2, v4}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 2619
    if-eqz v6, :cond_2

    .line 2620
    :try_start_3
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/OutputStream;->write([B)V

    .line 2621
    invoke-virtual {v6}, Ljava/io/OutputStream;->flush()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    .line 2618
    :catchall_1
    move-exception v0

    if-eqz v6, :cond_1

    :try_start_4
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v5

    :try_start_5
    invoke-virtual {v0, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw v0

    .line 2623
    :cond_2
    :goto_2
    if-eqz v6, :cond_3

    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V

    .line 2624
    :cond_3
    invoke-virtual {v5}, Landroid/content/ContentValues;->clear()V

    .line 2625
    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v0, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2626
    invoke-virtual {v2, v4, v5, v1, v1}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_3

    .line 2629
    :catchall_3
    move-exception v0

    goto :goto_4

    .line 2634
    :cond_4
    :goto_3
    goto :goto_6

    .line 2629
    :catchall_4
    move-exception v0

    move-object v4, v1

    .line 2630
    :goto_4
    if-eqz v4, :cond_5

    .line 2631
    :try_start_6
    invoke-virtual {v2, v4, v1, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v1

    .line 2633
    :cond_5
    :goto_5
    const-string v1, "CustomImagingBridge"

    const-string v2, "Public telemetry MediaStore write skipped"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2636
    :cond_6
    :goto_6
    const-string v0, "telemetry"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 2637
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2638
    :cond_7
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2639
    invoke-static {v0, p2}, Lcom/motorola/camera/custom/TelemetryCollector;->writeSidecarJsonIfEnabled(Ljava/io/File;Ljava/lang/String;)Z

    .line 2641
    :cond_8
    return-void

    .line 2601
    :cond_9
    :goto_7
    return-void
.end method
