.class public final Lcom/motorola/camera/custom/TelemetryCollector;
.super Ljava/lang/Object;
.source "TelemetryCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;,
        Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;,
        Lcom/motorola/camera/custom/TelemetryCollector$Session;,
        Lcom/motorola/camera/custom/TelemetryCollector$Stream;,
        Lcom/motorola/camera/custom/TelemetryCollector$Series;,
        Lcom/motorola/camera/custom/TelemetryCollector$Integral;,
        Lcom/motorola/camera/custom/TelemetryCollector$Observation;,
        Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;
    }
.end annotation


# static fields
.field private static final EXTRA_DIAG_KEYS:[Ljava/lang/String;

.field private static final IMU_PERIOD_US:I = 0x9c4

.field private static final KEYS:[Ljava/lang/String;

.field private static final MAX_IMU_GAP_NS:J = 0x17d7840L

.field private static final RESULT_KEYS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/hardware/camera2/CaptureResult$Key<",
            "*>;>;"
        }
    .end annotation
.end field

.field public static final SCHEMA_VERSION:I = 0x1

.field private static final SECOND:J = 0x3b9aca00L

.field private static final SIDECAR_MOVE_LOCK:Ljava/lang/Object;

.field private static final ZONES:[Ljava/lang/String;

.field private static volatile active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

.field private static generation:J

.field private static volatile latestSceneMainsHz:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetZONES()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->ZONES:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smvalidTriplet([F)Z
    .locals 0

    invoke-static {p0}, Lcom/motorola/camera/custom/TelemetryCollector;->validTriplet([F)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smvendorStream(Landroid/hardware/Sensor;)Lcom/motorola/camera/custom/TelemetryCollector$Stream;
    .locals 0

    invoke-static {p0}, Lcom/motorola/camera/custom/TelemetryCollector;->vendorStream(Landroid/hardware/Sensor;)Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 8

    .line 45
    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "camera-0"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "camera-1"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "cam-therm"

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const-string v2, "msm-therm"

    const/4 v6, 0x3

    aput-object v2, v1, v6

    const-string v2, "mmi_battery"

    const/4 v7, 0x4

    aput-object v2, v1, v7

    sput-object v1, Lcom/motorola/camera/custom/TelemetryCollector;->ZONES:[Ljava/lang/String;

    .line 46
    const/16 v1, 0xe

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "SENSOR_TIMESTAMP"

    aput-object v2, v1, v3

    const-string v2, "SENSOR_EXPOSURE_TIME"

    aput-object v2, v1, v4

    const-string v2, "SENSOR_FRAME_DURATION"

    aput-object v2, v1, v5

    const-string v2, "SENSOR_SENSITIVITY"

    aput-object v2, v1, v6

    const-string v2, "SENSOR_ROLLING_SHUTTER_SKEW"

    aput-object v2, v1, v7

    const-string v2, "LENS_FOCAL_LENGTH"

    aput-object v2, v1, v0

    const/4 v0, 0x6

    const-string v2, "LENS_APERTURE"

    aput-object v2, v1, v0

    const/4 v0, 0x7

    const-string v2, "LENS_FOCUS_DISTANCE"

    aput-object v2, v1, v0

    const/16 v0, 0x8

    const-string v2, "CONTROL_AF_STATE"

    aput-object v2, v1, v0

    const/16 v0, 0x9

    const-string v2, "CONTROL_AE_STATE"

    aput-object v2, v1, v0

    const/16 v0, 0xa

    const-string v2, "CONTROL_AWB_STATE"

    aput-object v2, v1, v0

    const/16 v0, 0xb

    const-string v2, "STATISTICS_SCENE_FLICKER"

    aput-object v2, v1, v0

    const/16 v0, 0xc

    const-string v2, "COLOR_CORRECTION_GAINS"

    aput-object v2, v1, v0

    const/16 v0, 0xd

    const-string v2, "COLOR_CORRECTION_TRANSFORM"

    aput-object v2, v1, v0

    sput-object v1, Lcom/motorola/camera/custom/TelemetryCollector;->KEYS:[Ljava/lang/String;

    .line 52
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "LENS_OPTICAL_STABILIZATION_MODE"

    aput-object v1, v0, v3

    const-string v1, "LENS_STATE"

    aput-object v1, v0, v4

    const-string v1, "LOGICAL_MULTI_CAMERA_ACTIVE_PHYSICAL_ID"

    aput-object v1, v0, v5

    sput-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->EXTRA_DIAG_KEYS:[Ljava/lang/String;

    .line 56
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->resultKeys()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->RESULT_KEYS:Ljava/util/Map;

    .line 60
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->SIDECAR_MOVE_LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendJson(Ljava/lang/StringBuilder;Ljava/lang/Object;)V
    .locals 5

    .line 1261
    instance-of v0, p1, Ljava/util/Map;

    const/16 v1, 0x2c

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 1262
    const/16 v0, 0x7b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1263
    nop

    .line 1264
    check-cast p1, Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1265
    if-nez v0, :cond_0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1266
    :cond_0
    nop

    .line 1267
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/motorola/camera/custom/TelemetryCollector;->escapeJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v4, 0x3a

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1268
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/motorola/camera/custom/TelemetryCollector;->appendJson(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 1269
    move v0, v2

    goto :goto_0

    .line 1270
    :cond_1
    const/16 p1, 0x7d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1271
    goto :goto_3

    :cond_2
    instance-of v0, p1, [F

    if-eqz v0, :cond_5

    .line 1272
    const/16 v0, 0x5b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1273
    check-cast p1, [F

    .line 1274
    nop

    :goto_1
    array-length v0, p1

    if-ge v2, v0, :cond_4

    .line 1275
    if-eqz v2, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1276
    :cond_3
    aget v0, p1, v2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/motorola/camera/custom/TelemetryCollector;->appendJson(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 1274
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1278
    :cond_4
    const/16 p1, 0x5d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1279
    goto :goto_3

    :cond_5
    instance-of v0, p1, Ljava/lang/Number;

    if-eqz v0, :cond_7

    .line 1280
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_6
    const-string p1, "null"

    :goto_2
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1281
    :cond_7
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_8

    .line 1282
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1284
    :cond_8
    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/motorola/camera/custom/TelemetryCollector;->escapeJson(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1286
    :goto_3
    return-void
.end method

.method public static buildConciseExifNote(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;Ljava/lang/String;III)Ljava/lang/String;
    .locals 4

    .line 1179
    const-string v0, "SENSOR_SENSITIVITY"

    invoke-static {p0, v0}, Lcom/motorola/camera/custom/TelemetryCollector;->readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1180
    const-string v1, "SENSOR_EXPOSURE_TIME"

    invoke-static {p0, v1}, Lcom/motorola/camera/custom/TelemetryCollector;->readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 1181
    const-string v2, "LENS_OPTICAL_STABILIZATION_MODE"

    invoke-static {p0, v2}, Lcom/motorola/camera/custom/TelemetryCollector;->readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 1182
    if-eqz p1, :cond_0

    iget-object v2, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->oisMode:Ljava/lang/Integer;

    if-eqz v2, :cond_0

    iget-object p0, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->oisMode:Ljava/lang/Integer;

    goto :goto_0

    .line 1183
    :cond_0
    instance-of v2, p0, Ljava/lang/Integer;

    if-eqz v2, :cond_1

    check-cast p0, Ljava/lang/Integer;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 1184
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0xa0

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 1185
    const-string v3, "telemetry=1 capture="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p2}, Lcom/motorola/camera/custom/TelemetryCollector;->method(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 1186
    const-string v3, " look="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 1187
    const-string p3, " bokeh="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 1188
    const-string p3, " profile="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1189
    if-eqz v0, :cond_2

    const-string p2, " ISO="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1190
    :cond_2
    if-eqz v1, :cond_3

    const-string p2, " exposureNs="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1191
    :cond_3
    if-eqz p1, :cond_4

    iget-object p2, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->iqLuxIdx:Ljava/lang/Float;

    if-eqz p2, :cond_4

    iget-object p2, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->iqLuxIdx:Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 1192
    const-string p2, " iqLuxIdx="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->iqLuxIdx:Ljava/lang/Float;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1194
    :cond_4
    if-eqz p0, :cond_5

    const-string p2, " ois="

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1195
    :cond_5
    if-eqz p1, :cond_b

    .line 1196
    iget-object p0, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->aeFps:Ljava/lang/Integer;

    if-eqz p0, :cond_6

    const-string p0, " aeFps="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p2, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->aeFps:Ljava/lang/Integer;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1197
    :cond_6
    iget-object p0, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->mergeCount:Ljava/lang/Integer;

    if-eqz p0, :cond_7

    const-string p0, " merge="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p2, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->mergeCount:Ljava/lang/Integer;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1198
    :cond_7
    iget-object p0, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->gapMs:Ljava/lang/Float;

    if-eqz p0, :cond_8

    iget-object p0, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->gapMs:Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 1199
    const-string p0, " gapMs="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object p3, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->gapMs:Ljava/lang/Float;

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string p4, "%.1f"

    invoke-static {p2, p4, p3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1201
    :cond_8
    iget-object p0, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->focusSpreadD:Ljava/lang/Float;

    if-eqz p0, :cond_9

    iget-object p0, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->focusSpreadD:Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 1202
    const-string p0, " focusSpreadD="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object p3, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->focusSpreadD:Ljava/lang/Float;

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string p4, "%.2f"

    invoke-static {p2, p4, p3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1204
    :cond_9
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p2, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->motionRejected:Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    const-string p0, " motion=1"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1205
    :cond_a
    iget-object p0, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->depthSource:Ljava/lang/String;

    if-eqz p0, :cond_b

    iget-object p0, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->depthSource:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_b

    const-string p0, " depth="

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->depthSource:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1207
    :cond_b
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static buildShotTelemetryJson(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;Ljava/lang/String;III)Ljava/lang/String;
    .locals 7

    .line 855
    nop

    .line 856
    invoke-static {p0, p1}, Lcom/motorola/camera/custom/TelemetryCollector;->sampleCompass(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;)Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;

    move-result-object v6

    .line 855
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-static/range {v0 .. v6}, Lcom/motorola/camera/custom/TelemetryCollector;->buildShotTelemetryJson(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;Ljava/lang/String;IIILcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static buildShotTelemetryJson(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;Ljava/lang/String;IIILcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)Ljava/lang/String;
    .locals 18

    .line 862
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 863
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "schemaVersion"

    invoke-interface {v2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 864
    if-nez v1, :cond_0

    const/4 v6, 0x0

    goto :goto_0

    :cond_0
    iget-object v6, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->shotId:Ljava/lang/String;

    :goto_0
    const-string v7, "shotId"

    invoke-interface {v2, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 865
    if-nez v1, :cond_1

    const/4 v6, 0x0

    goto :goto_1

    :cond_1
    iget-object v6, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->cameraId:Ljava/lang/String;

    :goto_1
    const-string v7, "cameraId"

    invoke-interface {v2, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 866
    if-nez v1, :cond_2

    const/4 v6, 0x0

    goto :goto_2

    :cond_2
    iget-object v6, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->isFront:Ljava/lang/Boolean;

    :goto_2
    const-string v7, "isFront"

    invoke-interface {v2, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 867
    const-string v6, "captureMethod"

    invoke-static/range {p2 .. p2}, Lcom/motorola/camera/custom/TelemetryCollector;->method(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 868
    const-string v6, "lookId"

    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 869
    const-string v6, "bokehId"

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 870
    const-string v6, "profileId"

    invoke-static/range {p5 .. p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 871
    if-nez v1, :cond_3

    const/4 v6, 0x0

    goto :goto_3

    :cond_3
    iget-object v6, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->iqLuxIdx:Ljava/lang/Float;

    :goto_3
    const-string v7, "iqLuxIdx"

    invoke-interface {v2, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 872
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 873
    sget-object v7, Lcom/motorola/camera/custom/TelemetryCollector;->KEYS:[Ljava/lang/String;

    array-length v8, v7

    const/4 v9, 0x0

    move v10, v9

    :goto_4
    if-ge v10, v8, :cond_5

    aget-object v11, v7, v10

    .line 874
    invoke-static {v0, v11}, Lcom/motorola/camera/custom/TelemetryCollector;->readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v12

    .line 876
    instance-of v13, v12, Ljava/lang/Long;

    if-eqz v13, :cond_4

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    :cond_4
    invoke-interface {v6, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 873
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 878
    :cond_5
    const-string v7, "captureResult"

    invoke-interface {v2, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 879
    const-string v7, "STATISTICS_SCENE_FLICKER"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 880
    nop

    .line 881
    invoke-virtual {v4, v7}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v4, 0x32

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_5

    :cond_6
    const/4 v4, 0x0

    .line 882
    :goto_5
    const/4 v8, 0x2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    const/16 v4, 0x3c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 883
    :cond_7
    const-string v7, "cameraSceneMainsClassHz"

    invoke-interface {v2, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 884
    const-string v4, "SENSOR_TIMESTAMP"

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/motorola/camera/custom/TelemetryCollector;->nanos(Ljava/lang/Object;)J

    move-result-wide v11

    const-string v4, "SENSOR_EXPOSURE_TIME"

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/motorola/camera/custom/TelemetryCollector;->nanos(Ljava/lang/Object;)J

    move-result-wide v13

    .line 885
    sget-object v4, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 886
    invoke-static {v4, v1, v11, v12}, Lcom/motorola/camera/custom/TelemetryCollector;->reason(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;J)Ljava/lang/String;

    move-result-object v6

    .line 887
    if-nez v6, :cond_8

    const-wide/16 v15, 0x0

    cmp-long v7, v13, v15

    if-gtz v7, :cond_8

    const-string v7, "missingExposureTime"

    goto :goto_6

    :cond_8
    move-object v7, v6

    .line 888
    :goto_6
    new-array v10, v8, [Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    sget-object v15, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->GYRO:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    aput-object v15, v10, v9

    sget-object v15, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->ACCEL:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    aput-object v15, v10, v3

    move v15, v9

    :goto_7
    move/from16 v17, v3

    const-string v3, "noSample"

    if-ge v15, v8, :cond_d

    move/from16 p2, v8

    aget-object v8, v10, v15

    .line 889
    sget-object v5, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->GYRO:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    if-ne v8, v5, :cond_9

    move v5, v15

    move/from16 v15, v17

    goto :goto_8

    :cond_9
    move v5, v15

    move v15, v9

    .line 890
    :goto_8
    invoke-static {v4, v8, v7}, Lcom/motorola/camera/custom/TelemetryCollector;->streamReason(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$Stream;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 891
    if-eqz v15, :cond_a

    const-string v16, "gyro"

    goto :goto_9

    :cond_a
    const-string v16, "accelerometer"

    :goto_9
    move/from16 p4, v5

    move-object/from16 v5, v16

    .line 892
    if-nez v7, :cond_b

    move-object/from16 p5, v7

    iget-object v7, v4, Lcom/motorola/camera/custom/TelemetryCollector$Session;->history:Ljava/util/EnumMap;

    invoke-virtual {v7, v8}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/motorola/camera/custom/TelemetryCollector$Series;

    goto :goto_a

    :cond_b
    move-object/from16 p5, v7

    const/4 v7, 0x0

    .line 893
    :goto_a
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    const-string v9, "insufficientCoverage"

    :cond_c
    move-object/from16 v16, v9

    .line 891
    move-object v9, v10

    move-object v10, v7

    move-object v7, v9

    move/from16 v9, p4

    invoke-static/range {v10 .. v16}, Lcom/motorola/camera/custom/TelemetryCollector;->motion(Lcom/motorola/camera/custom/TelemetryCollector$Series;JJZLjava/lang/String;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v2, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 888
    add-int/lit8 v15, v9, 0x1

    move/from16 v8, p2

    move-object v10, v7

    move/from16 v3, v17

    const/4 v9, 0x0

    move-object/from16 v7, p5

    goto :goto_7

    .line 895
    :cond_d
    move/from16 p2, v8

    sget-object v5, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->RGB:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-static {v4, v5, v11, v12, v6}, Lcom/motorola/camera/custom/TelemetryCollector;->observe(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$Stream;JLjava/lang/String;)Lcom/motorola/camera/custom/TelemetryCollector$Observation;

    move-result-object v5

    .line 896
    if-nez v6, :cond_e

    iget-object v7, v4, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    goto :goto_b

    :cond_e
    const/4 v7, 0x0

    :goto_b
    invoke-static {v5, v7}, Lcom/motorola/camera/custom/TelemetryCollector;->spectrum(Lcom/motorola/camera/custom/TelemetryCollector$Observation;Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)Ljava/util/Map;

    move-result-object v5

    const-string v7, "rearSpectral"

    invoke-interface {v2, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 897
    sget-object v5, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->ALS:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-static {v4, v5, v11, v12, v6}, Lcom/motorola/camera/custom/TelemetryCollector;->observe(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$Stream;JLjava/lang/String;)Lcom/motorola/camera/custom/TelemetryCollector$Observation;

    move-result-object v5

    .line 898
    invoke-virtual {v5}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->json()Ljava/util/Map;

    move-result-object v7

    .line 899
    if-nez v6, :cond_f

    iget-object v8, v4, Lcom/motorola/camera/custom/TelemetryCollector$Session;->sensors:Ljava/util/EnumMap;

    sget-object v9, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->ALS:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-virtual {v8, v9}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/hardware/Sensor;

    goto :goto_c

    :cond_f
    const/4 v8, 0x0

    .line 901
    :goto_c
    if-eqz v8, :cond_10

    invoke-virtual {v8}, Landroid/hardware/Sensor;->getType()I

    move-result v8

    const/4 v9, 0x5

    if-ne v8, v9, :cond_10

    const/4 v8, 0x0

    invoke-virtual {v5, v8}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->channel(I)Ljava/lang/Float;

    move-result-object v5

    goto :goto_d

    :cond_10
    const/4 v5, 0x0

    :goto_d
    const-string v8, "lux"

    invoke-interface {v7, v8, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 902
    const-string v5, "rearAls"

    invoke-interface {v2, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 903
    sget-object v5, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->TOF:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-static {v4, v5, v11, v12, v6}, Lcom/motorola/camera/custom/TelemetryCollector;->observe(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$Stream;JLjava/lang/String;)Lcom/motorola/camera/custom/TelemetryCollector$Observation;

    move-result-object v5

    .line 904
    invoke-virtual {v5}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->json()Ljava/util/Map;

    move-result-object v7

    .line 905
    iget-object v8, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    invoke-static {v8}, Lcom/motorola/camera/custom/TelemetryCollector;->decodeCtwoTofDistanceMm([F)Ljava/lang/Float;

    move-result-object v8

    .line 906
    iget-object v9, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    const/4 v10, 0x4

    if-eqz v9, :cond_11

    iget-object v9, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    array-length v9, v9

    if-lt v9, v10, :cond_11

    iget-object v9, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    aget v9, v9, v17

    invoke-static {v9}, Ljava/lang/Float;->isFinite(F)Z

    move-result v9

    if-eqz v9, :cond_11

    iget-object v9, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    aget v9, v9, v17

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    goto :goto_e

    :cond_11
    const/4 v9, 0x0

    .line 907
    :goto_e
    iget-object v13, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    if-eqz v13, :cond_12

    iget-object v13, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    array-length v13, v13

    if-lt v13, v10, :cond_12

    iget-object v10, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    aget v10, v10, p2

    invoke-static {v10}, Ljava/lang/Float;->isFinite(F)Z

    move-result v10

    if-eqz v10, :cond_12

    iget-object v10, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    aget v10, v10, p2

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_f

    :cond_12
    const/4 v10, 0x0

    .line 908
    :goto_f
    const-string v13, "distanceMm"

    invoke-interface {v7, v13, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 909
    const-string v13, "signalCount"

    invoke-interface {v7, v13, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 910
    const-string v9, "statusFlag"

    invoke-interface {v7, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 911
    if-eqz v8, :cond_13

    const/4 v5, 0x0

    goto :goto_10

    :cond_13
    iget-object v8, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    if-nez v8, :cond_14

    iget-object v5, v5, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->reason:Ljava/lang/String;

    goto :goto_10

    :cond_14
    const-string v5, "unverifiedUnits"

    :goto_10
    const-string v8, "distanceReason"

    invoke-interface {v7, v8, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 912
    const-string v5, "rearTof"

    invoke-interface {v2, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 914
    new-instance v10, Lcom/motorola/camera/custom/TelemetryCollector$Observation;

    if-nez v6, :cond_15

    iget-object v4, v4, Lcom/motorola/camera/custom/TelemetryCollector$Session;->thermal:Lcom/motorola/camera/custom/TelemetryCollector$Series;

    goto :goto_11

    :cond_15
    const/4 v4, 0x0

    .line 915
    :goto_11
    if-nez v6, :cond_16

    move-object/from16 v16, v3

    goto :goto_12

    :cond_16
    move-object/from16 v16, v6

    :goto_12
    const-wide/32 v14, 0x77359400

    move-wide v12, v11

    move-object v11, v4

    invoke-direct/range {v10 .. v16}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;-><init>(Lcom/motorola/camera/custom/TelemetryCollector$Series;JJLjava/lang/String;)V

    .line 916
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 917
    iget-object v4, v10, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->timestamp:Ljava/lang/Long;

    if-nez v4, :cond_17

    const/4 v4, 0x0

    goto :goto_13

    :cond_17
    iget-object v4, v10, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->timestamp:Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_13
    const-string v5, "sampledNs"

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 918
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 919
    const/4 v8, 0x0

    :goto_14
    sget-object v5, Lcom/motorola/camera/custom/TelemetryCollector;->ZONES:[Ljava/lang/String;

    array-length v5, v5

    if-ge v8, v5, :cond_1c

    .line 920
    iget-object v5, v10, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    if-eqz v5, :cond_19

    iget-object v5, v10, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    aget v5, v5, v8

    invoke-static {v5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-nez v5, :cond_18

    goto :goto_15

    :cond_18
    iget-object v5, v10, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    aget v5, v5, v8

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    goto :goto_16

    :cond_19
    :goto_15
    const/4 v5, 0x0

    .line 921
    :goto_16
    sget-object v6, Lcom/motorola/camera/custom/TelemetryCollector;->ZONES:[Ljava/lang/String;

    aget-object v6, v6, v8

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 922
    if-nez v5, :cond_1b

    sget-object v5, Lcom/motorola/camera/custom/TelemetryCollector;->ZONES:[Ljava/lang/String;

    aget-object v5, v5, v8

    iget-object v6, v10, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->reason:Ljava/lang/String;

    if-nez v6, :cond_1a

    const-string v6, "unavailableOrInvalid"

    goto :goto_17

    :cond_1a
    iget-object v6, v10, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->reason:Ljava/lang/String;

    :goto_17
    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 919
    :cond_1b
    add-int/lit8 v8, v8, 0x1

    goto :goto_14

    .line 924
    :cond_1c
    const-string v5, "reasons"

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 925
    const-string v4, "thermalC"

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 926
    if-eqz p6, :cond_1d

    move-object/from16 v3, p6

    goto :goto_18

    :cond_1d
    invoke-static/range {p0 .. p1}, Lcom/motorola/camera/custom/TelemetryCollector;->sampleCompass(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;)Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;

    move-result-object v3

    :goto_18
    invoke-static {v3}, Lcom/motorola/camera/custom/TelemetryCollector;->compassJson(Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "compass"

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 927
    const-string v3, "LENS_OPTICAL_STABILIZATION_MODE"

    invoke-static {v0, v3}, Lcom/motorola/camera/custom/TelemetryCollector;->readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 928
    if-eqz v1, :cond_1e

    iget-object v3, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->oisMode:Ljava/lang/Integer;

    if-eqz v3, :cond_1e

    iget-object v0, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->oisMode:Ljava/lang/Integer;

    goto :goto_19

    .line 929
    :cond_1e
    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_1f

    check-cast v0, Ljava/lang/Integer;

    goto :goto_19

    :cond_1f
    const/4 v0, 0x0

    .line 930
    :goto_19
    const-string v3, "diagnostics"

    const-string v4, "oisMode"

    if-eqz v1, :cond_28

    iget-object v5, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->gapMs:Ljava/lang/Float;

    if-nez v5, :cond_20

    iget-object v5, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->focusSpreadD:Ljava/lang/Float;

    if-nez v5, :cond_20

    iget-object v5, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->motionRejected:Ljava/lang/Boolean;

    if-nez v5, :cond_20

    iget-object v5, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->aeFps:Ljava/lang/Integer;

    if-nez v5, :cond_20

    if-nez v0, :cond_20

    iget-object v5, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->mergeCount:Ljava/lang/Integer;

    if-nez v5, :cond_20

    iget-object v5, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->depthSource:Ljava/lang/String;

    if-eqz v5, :cond_28

    .line 932
    :cond_20
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    .line 933
    iget-object v6, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->gapMs:Ljava/lang/Float;

    if-eqz v6, :cond_21

    iget-object v6, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->gapMs:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v6

    if-eqz v6, :cond_21

    const-string v6, "gapMs"

    iget-object v7, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->gapMs:Ljava/lang/Float;

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 934
    :cond_21
    iget-object v6, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->focusSpreadD:Ljava/lang/Float;

    if-eqz v6, :cond_22

    iget-object v6, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->focusSpreadD:Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v6

    if-eqz v6, :cond_22

    const-string v6, "focusSpreadD"

    iget-object v7, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->focusSpreadD:Ljava/lang/Float;

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 935
    :cond_22
    iget-object v6, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->motionRejected:Ljava/lang/Boolean;

    if-eqz v6, :cond_23

    const-string v6, "motionRejected"

    iget-object v7, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->motionRejected:Ljava/lang/Boolean;

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 936
    :cond_23
    iget-object v6, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->aeFps:Ljava/lang/Integer;

    if-eqz v6, :cond_24

    const-string v6, "aeFps"

    iget-object v7, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->aeFps:Ljava/lang/Integer;

    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 937
    :cond_24
    if-eqz v0, :cond_25

    invoke-interface {v5, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 938
    :cond_25
    iget-object v0, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->mergeCount:Ljava/lang/Integer;

    if-eqz v0, :cond_26

    const-string v0, "mergeCount"

    iget-object v4, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->mergeCount:Ljava/lang/Integer;

    invoke-interface {v5, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 939
    :cond_26
    iget-object v0, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->depthSource:Ljava/lang/String;

    if-eqz v0, :cond_27

    iget-object v0, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->depthSource:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_27

    const-string v0, "depthSource"

    iget-object v1, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->depthSource:Ljava/lang/String;

    invoke-interface {v5, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 940
    :cond_27
    invoke-interface {v2, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1a

    .line 941
    :cond_28
    if-eqz v0, :cond_29

    .line 942
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 943
    invoke-interface {v1, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 944
    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1b

    .line 941
    :cond_29
    :goto_1a
    nop

    .line 946
    :goto_1b
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 947
    const/4 v1, 0x3

    new-array v3, v1, [Ljava/lang/String;

    const-string v4, "humidityPct"

    const/4 v8, 0x0

    aput-object v4, v3, v8

    const-string v4, "pressureHpa"

    aput-object v4, v3, v17

    const-string v4, "ambientTempC"

    aput-object v4, v3, p2

    move v9, v8

    :goto_1c
    if-ge v9, v1, :cond_2a

    aget-object v4, v3, v9

    .line 948
    const/4 v5, 0x0

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 949
    const-string v6, "notPresentOnHardware"

    invoke-interface {v0, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 947
    add-int/lit8 v9, v9, 0x1

    goto :goto_1c

    .line 951
    :cond_2a
    const-string v1, "unavailableReasons"

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 952
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x76c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 953
    invoke-static {v0, v2}, Lcom/motorola/camera/custom/TelemetryCollector;->appendJson(Ljava/lang/StringBuilder;Ljava/lang/Object;)V

    .line 954
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static compassJson(Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 1081
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1082
    const-string v1, "headingDeg"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->headingDeg:Ljava/lang/Float;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1083
    const-string v1, "trueHeadingDeg"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->trueHeadingDeg:Ljava/lang/Float;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1084
    const-string v1, "pitchDeg"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->pitchDeg:Ljava/lang/Float;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1085
    const-string v1, "rollDeg"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->rollDeg:Ljava/lang/Float;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1086
    const-string v1, "accuracy"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->accuracy:Ljava/lang/Integer;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1087
    const-string v1, "magneticDeclinationDeg"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->magneticDeclinationDeg:Ljava/lang/Float;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1088
    const-string v1, "cardinal"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->cardinal:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1089
    const-string v1, "sunAzimuthDeg"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->sunAzimuthDeg:Ljava/lang/Double;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1090
    const-string v1, "sunElevationDeg"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->sunElevationDeg:Ljava/lang/Double;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1091
    const-string v1, "cameraSunAngleDeg"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->cameraSunAngleDeg:Ljava/lang/Double;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1092
    const-string v1, "ev100"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->ev100:Ljava/lang/Float;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1093
    iget-boolean v1, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->physicalOutdoorBacklit:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "physicalOutdoorBacklit"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1094
    const-string v1, "status"

    iget-object v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->status:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1095
    const-string v1, "unavailableReason"

    iget-object p0, p0, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;->unavailableReason:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1096
    return-object v0
.end method

.method public static ctwoRearTcs3408Layout()Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;
    .locals 11

    .line 100
    new-instance v0, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x4

    const/4 v3, 0x5

    const/4 v4, 0x2

    const/4 v5, 0x6

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v10}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;-><init>(IIIIII[DIILcom/motorola/camera/custom/TelemetryCollector-IA;)V

    return-object v0
.end method

.method public static decodeCtwoTofDistanceMm([F)Ljava/lang/Float;
    .locals 3

    .line 211
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    array-length v1, p0

    const/4 v2, 0x4

    if-lt v1, v2, :cond_3

    const/4 v1, 0x3

    aget v2, p0, v1

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 212
    :cond_0
    aget p0, p0, v1

    .line 213
    const/high16 v1, 0x42480000    # 50.0f

    cmpg-float v1, p0, v1

    if-ltz v1, :cond_2

    const v1, 0x459c4000    # 5000.0f

    cmpl-float v1, p0, v1

    if-lez v1, :cond_1

    goto :goto_0

    .line 214
    :cond_1
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 213
    :cond_2
    :goto_0
    return-object v0

    .line 211
    :cond_3
    :goto_1
    return-object v0
.end method

.method public static declared-synchronized ensureCameraActive(Landroid/content/Context;Ljava/lang/String;ZLcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)V
    .locals 3

    const-class v0, Lcom/motorola/camera/custom/TelemetryCollector;

    monitor-enter v0

    .line 186
    :try_start_0
    sget-object v1, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 187
    if-eqz v1, :cond_1

    iget-boolean v2, v1, Lcom/motorola/camera/custom/TelemetryCollector$Session;->closed:Z

    if-nez v2, :cond_1

    iget-boolean v2, v1, Lcom/motorola/camera/custom/TelemetryCollector$Session;->front:Z

    if-ne v2, p2, :cond_1

    if-nez p1, :cond_0

    iget-object v1, v1, Lcom/motorola/camera/custom/TelemetryCollector$Session;->cameraId:Ljava/lang/String;

    if-nez v1, :cond_1

    goto :goto_0

    :cond_0
    iget-object v1, v1, Lcom/motorola/camera/custom/TelemetryCollector$Session;->cameraId:Ljava/lang/String;

    .line 188
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 189
    :goto_0
    monitor-exit v0

    return-void

    .line 191
    :cond_1
    :try_start_1
    invoke-static {p0, p1, p2, p3}, Lcom/motorola/camera/custom/TelemetryCollector;->onCameraActive(Landroid/content/Context;Ljava/lang/String;ZLcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 192
    monitor-exit v0

    return-void

    .line 185
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static escapeJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 1238
    if-nez p0, :cond_0

    const-string p0, "null"

    return-object p0

    .line 1239
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1240
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 1241
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 1242
    sparse-switch v3, :sswitch_data_0

    .line 1251
    const/16 v4, 0x20

    if-lt v3, v4, :cond_2

    invoke-static {v3}, Ljava/lang/Character;->isSurrogate(C)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 1244
    :sswitch_0
    const-string v3, "\\\\"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1243
    :sswitch_1
    const-string v3, "\\\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1248
    :sswitch_2
    const-string v3, "\\r"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1246
    :sswitch_3
    const-string v3, "\\f"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1247
    :sswitch_4
    const-string v3, "\\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1249
    :sswitch_5
    const-string v3, "\\t"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1245
    :sswitch_6
    const-string v3, "\\b"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1254
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1252
    :cond_2
    :goto_1
    const-string v4, "\\u"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1253
    const/16 v4, 0xc

    :goto_2
    if-ltz v4, :cond_3

    shr-int v5, v3, v4

    and-int/lit8 v5, v5, 0xf

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, -0x4

    goto :goto_2

    .line 1240
    :cond_3
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1257
    :cond_4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_6
        0x9 -> :sswitch_5
        0xa -> :sswitch_4
        0xc -> :sswitch_3
        0xd -> :sswitch_2
        0x22 -> :sswitch_1
        0x5c -> :sswitch_0
    .end sparse-switch
.end method

.method public static estimateCctKelvin(DDD[D)Ljava/lang/Double;
    .locals 11

    .line 494
    move-object/from16 v0, p6

    const-wide/16 v1, 0x0

    cmpl-double v3, p0, v1

    const/4 v4, 0x0

    if-lez v3, :cond_5

    cmpl-double v3, p2, v1

    if-lez v3, :cond_5

    cmpl-double v3, p4, v1

    if-lez v3, :cond_5

    if-eqz v0, :cond_5

    array-length v3, v0

    const/16 v5, 0x9

    if-eq v3, v5, :cond_0

    goto/16 :goto_1

    .line 495
    :cond_0
    const/4 v3, 0x0

    aget-wide v5, v0, v3

    mul-double/2addr v5, p0

    const/4 v3, 0x1

    aget-wide v7, v0, v3

    mul-double/2addr v7, p2

    add-double/2addr v5, v7

    const/4 v3, 0x2

    aget-wide v7, v0, v3

    mul-double/2addr v7, p4

    add-double/2addr v5, v7

    .line 496
    const/4 v3, 0x3

    aget-wide v7, v0, v3

    mul-double/2addr v7, p0

    const/4 v3, 0x4

    aget-wide v9, v0, v3

    mul-double/2addr v9, p2

    add-double/2addr v7, v9

    const/4 v3, 0x5

    aget-wide v9, v0, v3

    mul-double/2addr v9, p4

    add-double/2addr v7, v9

    .line 497
    const/4 v3, 0x6

    aget-wide v9, v0, v3

    mul-double/2addr v9, p0

    const/4 p0, 0x7

    aget-wide p0, v0, p0

    mul-double/2addr p0, p2

    add-double/2addr v9, p0

    const/16 p0, 0x8

    aget-wide p0, v0, p0

    mul-double/2addr p0, p4

    add-double/2addr v9, p0

    .line 498
    add-double p0, v5, v7

    add-double/2addr p0, v9

    .line 499
    cmpl-double v0, v5, v1

    if-lez v0, :cond_4

    cmpl-double v0, v7, v1

    if-lez v0, :cond_4

    cmpl-double v0, v9, v1

    if-lez v0, :cond_4

    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 500
    :cond_1
    div-double/2addr v5, p0

    div-double/2addr v7, p0

    .line 501
    const-wide p0, 0x3fc7c84b5dcc63f1L    # 0.1858

    sub-double v0, v7, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x3e7ad7f29abcaf48L    # 1.0E-7

    cmpg-double v0, v0, v2

    if-gez v0, :cond_2

    return-object v4

    .line 502
    :cond_2
    const-wide v0, 0x3fd53f7ced916873L    # 0.332

    sub-double/2addr v5, v0

    sub-double/2addr p0, v7

    div-double/2addr v5, p0

    .line 503
    const-wide p0, 0x407c100000000000L    # 449.0

    mul-double/2addr p0, v5

    const-wide v0, 0x40ab8a0000000000L    # 3525.0

    add-double/2addr p0, v0

    mul-double/2addr p0, v5

    const-wide v0, 0x40baa74ccccccccdL    # 6823.3

    add-double/2addr p0, v0

    mul-double/2addr p0, v5

    const-wide v0, 0x40b590547ae147aeL    # 5520.33

    add-double/2addr p0, v0

    .line 504
    const-wide v0, 0x40a6440000000000L    # 2850.0

    cmpl-double v0, p0, v0

    if-ltz v0, :cond_3

    const-wide v0, 0x40c3880000000000L    # 10000.0

    cmpg-double v0, p0, v0

    if-gtz v0, :cond_3

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    :cond_3
    return-object v4

    .line 499
    :cond_4
    :goto_0
    return-object v4

    .line 494
    :cond_5
    :goto_1
    return-object v4
.end method

.method public static estimateIrCompensatedCctK(FLjava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;FLjava/lang/Float;F)F
    .locals 0

    .line 224
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    if-nez p1, :cond_0

    const/high16 p0, 0x7fc00000    # Float.NaN

    return p0

    .line 225
    :cond_0
    const/high16 p1, 0x44fa0000    # 2000.0f

    cmpg-float p2, p6, p1

    if-ltz p2, :cond_4

    if-eqz p5, :cond_4

    invoke-virtual {p5}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result p2

    if-eqz p2, :cond_4

    const/high16 p2, 0x3f800000    # 1.0f

    cmpg-float p3, p4, p2

    if-gtz p3, :cond_1

    goto :goto_1

    .line 228
    :cond_1
    invoke-virtual {p5}, Ljava/lang/Float;->floatValue()F

    move-result p3

    div-float/2addr p3, p4

    .line 229
    invoke-static {p3}, Ljava/lang/Float;->isFinite(F)Z

    move-result p4

    if-eqz p4, :cond_3

    const/high16 p4, 0x3f000000    # 0.5f

    cmpg-float p5, p3, p4

    if-gtz p5, :cond_2

    goto :goto_0

    .line 232
    :cond_2
    sub-float/2addr p6, p1

    const p1, 0x461c4000    # 10000.0f

    div-float/2addr p6, p1

    invoke-static {p2, p6}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 233
    sub-float/2addr p3, p4

    const/high16 p4, 0x45480000    # 3200.0f

    mul-float/2addr p3, p4

    const/high16 p4, 0x44c80000    # 1600.0f

    invoke-static {p4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->max(FF)F

    move-result p2

    mul-float/2addr p2, p1

    .line 234
    add-float/2addr p0, p2

    .line 235
    const p1, 0x463b8000    # 12000.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const p1, 0x44bb8000    # 1500.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0

    .line 230
    :cond_3
    :goto_0
    return p0

    .line 226
    :cond_4
    :goto_1
    return p0
.end method

.method private static finiteArray([F)[F
    .locals 3

    .line 743
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget v2, p0, v1

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 744
    :cond_1
    return-object p0
.end method

.method public static gyroExcursionRad([J[[F)Ljava/lang/Double;
    .locals 26

    .line 633
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    array-length v3, v0

    const/4 v4, 0x2

    if-lt v3, v4, :cond_6

    array-length v3, v0

    array-length v5, v1

    if-eq v3, v5, :cond_0

    move-object/from16 v21, v2

    goto/16 :goto_3

    .line 634
    :cond_0
    new-instance v6, Lcom/motorola/camera/custom/TelemetryCollector$Integral;

    const/4 v3, 0x1

    invoke-direct {v6, v3}, Lcom/motorola/camera/custom/TelemetryCollector$Integral;-><init>(Z)V

    .line 635
    const/4 v5, 0x0

    move v7, v5

    :goto_0
    array-length v8, v0

    if-ge v7, v8, :cond_5

    .line 636
    aget-wide v8, v0, v7

    const-wide/16 v10, 0x0

    cmp-long v8, v8, v10

    if-ltz v8, :cond_4

    aget-object v8, v1, v7

    invoke-static {v8}, Lcom/motorola/camera/custom/TelemetryCollector;->validTriplet([F)Z

    move-result v8

    if-nez v8, :cond_1

    move-object/from16 v21, v2

    goto/16 :goto_2

    .line 637
    :cond_1
    if-nez v7, :cond_2

    move-object/from16 v21, v2

    move/from16 v22, v3

    move/from16 v23, v4

    move v5, v7

    goto :goto_1

    .line 638
    :cond_2
    aget-wide v8, v0, v7

    add-int/lit8 v10, v7, -0x1

    aget-wide v11, v0, v10

    cmp-long v8, v8, v11

    if-gtz v8, :cond_3

    return-object v2

    .line 639
    :cond_3
    aget-object v8, v1, v10

    aget-object v9, v1, v7

    .line 640
    aget-wide v11, v0, v7

    aget-wide v13, v0, v10

    sub-long/2addr v11, v13

    long-to-double v10, v11

    const-wide v12, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v10, v12

    aget v12, v8, v5

    float-to-double v12, v12

    aget v14, v8, v3

    float-to-double v14, v14

    aget v8, v8, v4

    move-object/from16 v21, v2

    move/from16 v22, v3

    float-to-double v2, v8

    aget v8, v9, v5

    move/from16 v23, v4

    float-to-double v4, v8

    aget v8, v9, v22

    float-to-double v0, v8

    aget v8, v9, v23

    float-to-double v8, v8

    move-wide/from16 v17, v0

    move-wide/from16 v19, v8

    move-wide/from16 v24, v4

    move v5, v7

    move-wide v7, v10

    move-wide v9, v12

    move-wide v11, v14

    move-wide v13, v2

    move-wide/from16 v15, v24

    invoke-virtual/range {v6 .. v20}, Lcom/motorola/camera/custom/TelemetryCollector$Integral;->step(DDDDDDD)V

    .line 635
    :goto_1
    add-int/lit8 v7, v5, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v21

    move/from16 v3, v22

    move/from16 v4, v23

    const/4 v5, 0x0

    goto :goto_0

    .line 636
    :cond_4
    move-object/from16 v21, v2

    :goto_2
    return-object v21

    .line 642
    :cond_5
    iget-wide v0, v6, Lcom/motorola/camera/custom/TelemetryCollector$Integral;->excursion:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0

    .line 633
    :cond_6
    move-object/from16 v21, v2

    :goto_3
    return-object v21
.end method

.method public static interFrameGyroShiftPx(JJF)[F
    .locals 32

    .line 564
    move/from16 v0, p4

    sget-object v1, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 565
    const/4 v2, 0x0

    if-eqz v1, :cond_c

    const-wide/16 v3, 0x0

    cmp-long v5, p0, v3

    if-lez v5, :cond_c

    cmp-long v5, p2, v3

    if-lez v5, :cond_c

    const/4 v5, 0x0

    cmpl-float v5, v0, v5

    if-gtz v5, :cond_0

    move-object/from16 v19, v2

    goto/16 :goto_4

    .line 566
    :cond_0
    sub-long v5, p2, p0

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    .line 567
    cmp-long v7, v5, v3

    const/4 v8, 0x2

    if-nez v7, :cond_1

    new-array v0, v8, [F

    fill-array-data v0, :array_0

    return-object v0

    .line 568
    :cond_1
    const-wide/32 v9, 0x1dcd6500

    cmp-long v7, v5, v9

    if-lez v7, :cond_2

    return-object v2

    .line 569
    :cond_2
    invoke-static/range {p0 .. p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    .line 570
    cmp-long v7, p2, p0

    if-ltz v7, :cond_3

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_3
    const/high16 v7, -0x40800000    # -1.0f

    .line 571
    :goto_0
    iget-object v1, v1, Lcom/motorola/camera/custom/TelemetryCollector$Session;->history:Ljava/util/EnumMap;

    sget-object v11, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->GYRO:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-virtual {v1, v11}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;

    .line 572
    if-nez v1, :cond_4

    return-object v2

    .line 573
    :cond_4
    monitor-enter v1

    .line 574
    :try_start_0
    invoke-virtual {v1, v9, v10}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->lowerBound(J)I

    move-result v11

    add-long/2addr v5, v9

    invoke-virtual {v1, v5, v6}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->lowerBound(J)I

    move-result v12

    .line 575
    iget v13, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    if-eq v11, v13, :cond_b

    iget v13, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    if-ne v12, v13, :cond_5

    move-object/from16 v19, v2

    goto/16 :goto_3

    .line 576
    :cond_5
    iget-object v13, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->times:[J

    invoke-virtual {v1, v11}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v14

    aget-wide v13, v13, v14

    cmp-long v13, v13, v9

    if-lez v13, :cond_6

    add-int/lit8 v11, v11, -0x1

    .line 577
    :cond_6
    if-gez v11, :cond_7

    monitor-exit v1

    return-object v2

    .line 578
    :cond_7
    nop

    .line 579
    nop

    .line 580
    const-wide/16 v13, 0x0

    move-wide v15, v13

    :goto_1
    if-ge v11, v12, :cond_a

    .line 581
    invoke-virtual {v1, v11}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v17

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v1, v11}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v18

    .line 582
    move-object/from16 v19, v2

    iget-object v2, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->times:[J

    move-wide/from16 v20, v3

    aget-wide v3, v2, v17

    iget-object v2, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->times:[J

    move-wide/from16 v22, v9

    aget-wide v8, v2, v18

    move/from16 p0, v11

    sub-long v10, v8, v3

    .line 583
    cmp-long v2, v10, v20

    if-lez v2, :cond_9

    const-wide/32 v24, 0x17d7840

    cmp-long v2, v10, v24

    if-lez v2, :cond_8

    goto/16 :goto_2

    .line 584
    :cond_8
    move/from16 p1, v12

    move-wide/from16 p2, v13

    move-wide/from16 v12, v22

    invoke-static {v12, v13, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v22

    invoke-static {v5, v6, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    .line 585
    move-wide/from16 v24, v3

    sub-long v2, v22, v24

    long-to-double v2, v2

    long-to-double v10, v10

    div-double/2addr v2, v10

    move-wide/from16 v26, v2

    sub-long v2, v8, v24

    long-to-double v2, v2

    div-double/2addr v2, v10

    .line 586
    iget v4, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->width:I

    mul-int v17, v17, v4

    iget v4, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->width:I

    mul-int v18, v18, v4

    .line 587
    iget-object v4, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    aget v4, v4, v17

    float-to-double v10, v4

    iget-object v4, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    add-int/lit8 v17, v17, 0x1

    aget v4, v4, v17

    move-wide/from16 v24, v2

    float-to-double v2, v4

    .line 588
    iget-object v4, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    aget v4, v4, v18

    move-wide/from16 v28, v2

    float-to-double v2, v4

    sub-double/2addr v2, v10

    iget-object v4, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    add-int/lit8 v18, v18, 0x1

    aget v4, v4, v18

    move-wide/from16 v17, v2

    float-to-double v2, v4

    sub-double v2, v2, v28

    .line 589
    const-wide/high16 v30, 0x3fe0000000000000L    # 0.5

    add-double v24, v26, v24

    mul-double v24, v24, v30

    mul-double v17, v17, v24

    add-double v10, v10, v17

    .line 590
    mul-double v24, v24, v2

    add-double v2, v28, v24

    .line 591
    sub-long v8, v8, v22

    long-to-double v8, v8

    const-wide v17, 0x41cdcd6500000000L    # 1.0E9

    div-double v8, v8, v17

    .line 592
    mul-double/2addr v10, v8

    add-double/2addr v15, v10

    .line 593
    mul-double/2addr v2, v8

    add-double v2, p2, v2

    .line 580
    move/from16 v11, p0

    move-wide v9, v12

    const/4 v8, 0x2

    move/from16 v12, p1

    move-wide v13, v2

    move-object/from16 v2, v19

    move-wide/from16 v3, v20

    goto/16 :goto_1

    .line 583
    :cond_9
    :goto_2
    monitor-exit v1

    return-object v19

    .line 596
    :cond_a
    move-wide/from16 p2, v13

    float-to-double v2, v7

    mul-double v13, v2, p2

    float-to-double v4, v0

    mul-double/2addr v13, v4

    const-wide/high16 v6, 0x4050000000000000L    # 64.0

    invoke-static {v6, v7, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v8

    const-wide/high16 v10, -0x3fb0000000000000L    # -64.0

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->max(DD)D

    move-result-wide v8

    double-to-float v0, v8

    .line 597
    mul-double/2addr v2, v15

    mul-double/2addr v2, v4

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v2

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    double-to-float v2, v2

    .line 598
    const/4 v3, 0x2

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v0, v3, v4

    const/4 v0, 0x1

    aput v2, v3, v0

    monitor-exit v1

    return-object v3

    .line 575
    :cond_b
    move-object/from16 v19, v2

    :goto_3
    monitor-exit v1

    return-object v19

    .line 599
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 565
    :cond_c
    move-object/from16 v19, v2

    :goto_4
    return-object v19

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public static isActive()Z
    .locals 1

    .line 175
    sget-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 176
    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->closed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isSaveLocationAllowed()Z
    .locals 7

    .line 1101
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "com.motorola.camera.settings.PersistBehavior"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 1102
    const-string v2, "getPreferences"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1103
    if-eqz v1, :cond_0

    .line 1104
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v4, "getBoolean"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v3

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v0

    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1105
    const-string v4, "com.motorola.camera.geo_location_state"

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1106
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    return v3

    .line 1108
    :catchall_0
    move-exception v1

    :cond_0
    nop

    .line 1109
    return v0
.end method

.method public static latestCamera0TempC()Ljava/lang/Float;
    .locals 5

    .line 257
    sget-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 258
    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-boolean v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->closed:Z

    if-eqz v2, :cond_0

    goto :goto_0

    .line 259
    :cond_0
    iget-object v0, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->thermal:Lcom/motorola/camera/custom/TelemetryCollector$Series;

    .line 260
    monitor-enter v0

    .line 261
    :try_start_0
    iget v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    if-nez v2, :cond_1

    monitor-exit v0

    return-object v1

    .line 262
    :cond_1
    iget v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v0, v2}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v2

    .line 263
    iget-object v4, v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;->sizes:[I

    aget v4, v4, v2

    if-ge v4, v3, :cond_2

    monitor-exit v0

    return-object v1

    .line 264
    :cond_2
    iget-object v3, v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    iget v4, v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;->width:I

    mul-int/2addr v2, v4

    aget v2, v3, v2

    .line 265
    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_3

    const/high16 v3, -0x3de00000    # -40.0f

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_3

    const/high16 v3, 0x43160000    # 150.0f

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :cond_3
    monitor-exit v0

    return-object v1

    .line 266
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 258
    :cond_4
    :goto_0
    return-object v1
.end method

.method public static latestGyroExcursionRad(JJ)F
    .locals 9

    .line 548
    sget-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 549
    const/high16 v1, -0x40800000    # -1.0f

    if-eqz v0, :cond_2

    const-wide/16 v2, 0x0

    cmp-long v4, p0, v2

    if-lez v4, :cond_2

    cmp-long v2, p2, v2

    if-gtz v2, :cond_0

    goto :goto_0

    .line 551
    :cond_0
    :try_start_0
    iget-object v0, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->history:Ljava/util/EnumMap;

    sget-object v2, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->GYRO:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-virtual {v0, v2}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/motorola/camera/custom/TelemetryCollector$Series;

    const/4 v7, 0x1

    const/4 v8, 0x0

    move-wide v3, p0

    move-wide v5, p2

    invoke-static/range {v2 .. v8}, Lcom/motorola/camera/custom/TelemetryCollector;->motion(Lcom/motorola/camera/custom/TelemetryCollector$Series;JJZLjava/lang/String;)Ljava/util/Map;

    move-result-object p0

    .line 552
    const-string p1, "angularExcursionRad"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 553
    instance-of p1, p0, Ljava/lang/Number;

    if-eqz p1, :cond_1

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return v1

    .line 554
    :catchall_0
    move-exception v0

    .line 555
    return v1

    .line 549
    :cond_2
    :goto_0
    return v1
.end method

.method public static latestRearAmbientCctK()F
    .locals 14

    .line 607
    sget-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 608
    const/high16 v1, 0x7fc00000    # Float.NaN

    if-eqz v0, :cond_8

    iget-boolean v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->front:Z

    if-nez v2, :cond_8

    iget-object v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    if-eqz v2, :cond_8

    iget-object v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v2}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetdriverCctChannel(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)I

    move-result v2

    if-gez v2, :cond_0

    goto/16 :goto_3

    .line 609
    :cond_0
    iget-object v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->history:Ljava/util/EnumMap;

    sget-object v3, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->RGB:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-virtual {v2, v3}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/motorola/camera/custom/TelemetryCollector$Series;

    .line 610
    if-nez v2, :cond_1

    return v1

    .line 611
    :cond_1
    monitor-enter v2

    .line 612
    :try_start_0
    iget v3, v2, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    if-nez v3, :cond_2

    monitor-exit v2

    return v1

    .line 613
    :cond_2
    iget v3, v2, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v3

    .line 614
    iget-object v4, v2, Lcom/motorola/camera/custom/TelemetryCollector$Series;->sizes:[I

    aget v4, v4, v3

    .line 615
    const/4 v5, 0x6

    if-ge v4, v5, :cond_3

    monitor-exit v2

    return v1

    .line 616
    :cond_3
    iget v5, v2, Lcom/motorola/camera/custom/TelemetryCollector$Series;->width:I

    mul-int/2addr v3, v5

    .line 617
    iget-object v5, v2, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    iget-object v6, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v6}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetdriverCctChannel(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)I

    move-result v6

    add-int/2addr v6, v3

    aget v7, v5, v6

    .line 618
    iget-object v5, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v5}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetdriverLuxChannel(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)I

    move-result v5

    const/4 v6, 0x0

    if-ltz v5, :cond_4

    iget-object v5, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v5}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetdriverLuxChannel(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)I

    move-result v5

    if-ge v5, v4, :cond_4

    .line 619
    iget-object v5, v2, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    iget-object v8, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v8}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetdriverLuxChannel(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)I

    move-result v8

    add-int/2addr v8, v3

    aget v5, v5, v8

    move v13, v5

    goto :goto_0

    :cond_4
    move v13, v6

    .line 620
    :goto_0
    iget-object v5, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v5}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetchannels(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[I

    move-result-object v5

    const/4 v8, 0x3

    aget v5, v5, v8

    if-ltz v5, :cond_5

    iget-object v5, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v5}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetchannels(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[I

    move-result-object v5

    aget v5, v5, v8

    if-ge v5, v4, :cond_5

    .line 621
    iget-object v5, v2, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    iget-object v6, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v6}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetchannels(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[I

    move-result-object v6

    aget v6, v6, v8

    add-int/2addr v6, v3

    aget v6, v5, v6

    goto :goto_1

    :cond_5
    nop

    :goto_1
    move v11, v6

    .line 622
    iget-object v5, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v5}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetchannels(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[I

    move-result-object v5

    const/4 v6, 0x4

    aget v5, v5, v6

    if-ltz v5, :cond_6

    iget-object v5, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v5}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetchannels(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[I

    move-result-object v5

    aget v5, v5, v6

    if-ge v5, v4, :cond_6

    .line 623
    iget-object v4, v2, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    iget-object v0, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->layout:Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;

    invoke-static {v0}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetchannels(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[I

    move-result-object v0

    aget v0, v0, v6

    add-int/2addr v3, v0

    aget v0, v4, v3

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_2

    :cond_6
    const/4 v0, 0x0

    :goto_2
    move-object v12, v0

    .line 624
    invoke-static {v7}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_7

    const/high16 v0, 0x44e10000    # 1800.0f

    cmpl-float v0, v7, v0

    if-ltz v0, :cond_7

    const v0, 0x463b8000    # 12000.0f

    cmpg-float v0, v7, v0

    if-gtz v0, :cond_7

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, v13, v0

    if-ltz v0, :cond_7

    const/high16 v0, 0x42c80000    # 100.0f

    cmpl-float v0, v11, v0

    if-ltz v0, :cond_7

    .line 625
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-static/range {v7 .. v13}, Lcom/motorola/camera/custom/TelemetryCollector;->estimateIrCompensatedCctK(FLjava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;FLjava/lang/Float;F)F

    move-result v0

    monitor-exit v2

    return v0

    .line 627
    :cond_7
    monitor-exit v2

    return v1

    .line 628
    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 608
    :cond_8
    :goto_3
    return v1
.end method

.method public static latestRearTofDistanceMm()Ljava/lang/Float;
    .locals 5

    .line 240
    sget-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 241
    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-boolean v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->closed:Z

    if-nez v2, :cond_4

    iget-boolean v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->front:Z

    if-eqz v2, :cond_0

    goto :goto_0

    .line 242
    :cond_0
    iget-object v0, v0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->history:Ljava/util/EnumMap;

    sget-object v2, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->TOF:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-virtual {v0, v2}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;

    .line 243
    if-nez v0, :cond_1

    return-object v1

    .line 244
    :cond_1
    monitor-enter v0

    .line 245
    :try_start_0
    iget v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    if-nez v2, :cond_2

    monitor-exit v0

    return-object v1

    .line 246
    :cond_2
    iget v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v2

    .line 247
    iget-object v3, v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;->sizes:[I

    aget v3, v3, v2

    .line 248
    const/4 v4, 0x4

    if-ge v3, v4, :cond_3

    monitor-exit v0

    return-object v1

    .line 249
    :cond_3
    iget v1, v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;->width:I

    mul-int/2addr v2, v1

    .line 250
    iget-object v1, v0, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    add-int/2addr v3, v2

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->copyOfRange([FII)[F

    move-result-object v1

    .line 251
    invoke-static {v1}, Lcom/motorola/camera/custom/TelemetryCollector;->decodeCtwoTofDistanceMm([F)Ljava/lang/Float;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 252
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 241
    :cond_4
    :goto_0
    return-object v1
.end method

.method public static latestSceneMainsHz()I
    .locals 1

    .line 203
    sget v0, Lcom/motorola/camera/custom/TelemetryCollector;->latestSceneMainsHz:I

    return v0
.end method

.method private static method(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 748
    const-string v0, "vendor"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "singleRaw"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "rawBurst"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 749
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown capture method"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 748
    :cond_1
    :goto_0
    return-object p0
.end method

.method private static motion(Lcom/motorola/camera/custom/TelemetryCollector$Series;JJZLjava/lang/String;)Ljava/util/Map;
    .locals 36
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/motorola/camera/custom/TelemetryCollector$Series;",
            "JJZ",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 646
    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move/from16 v0, p5

    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 647
    const-string v7, "sampleCount"

    const/4 v8, 0x0

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 648
    const-string v7, "achievedHz"

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 649
    if-eqz v0, :cond_0

    const-string v7, "rmsRadPerSec"

    goto :goto_0

    :cond_0
    const-string v7, "rmsMps2"

    .line 650
    :goto_0
    if-eqz v0, :cond_1

    const-string v9, "peakRadPerSec"

    goto :goto_1

    :cond_1
    const-string v9, "peakMps2"

    .line 651
    :goto_1
    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 652
    invoke-interface {v6, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 653
    if-eqz v0, :cond_2

    const-string v10, "angularExcursionRad"

    invoke-interface {v6, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    :cond_2
    const-string v10, "reason"

    move-object/from16 v11, p6

    invoke-interface {v6, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 655
    if-eqz v1, :cond_d

    const-wide/16 v10, 0x0

    cmp-long v12, v2, v10

    if-lez v12, :cond_d

    cmp-long v10, p3, v10

    if-lez v10, :cond_d

    const-wide v10, 0x7fffffffffffffffL

    sub-long v10, v10, p3

    cmp-long v10, v2, v10

    if-lez v10, :cond_3

    goto/16 :goto_5

    .line 656
    :cond_3
    add-long v10, v2, p3

    .line 657
    monitor-enter p0

    .line 658
    :try_start_0
    invoke-virtual/range {p0 .. p2}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->lowerBound(J)I

    move-result v12

    invoke-virtual {v1, v10, v11}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->lowerBound(J)I

    move-result v13

    .line 659
    sub-int v14, v13, v12

    .line 660
    iget v15, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    if-ge v13, v15, :cond_4

    iget-object v15, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->times:[J

    invoke-virtual {v1, v13}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v16

    aget-wide v15, v15, v16

    cmp-long v15, v15, v10

    if-nez v15, :cond_4

    add-int/lit8 v14, v14, 0x1

    .line 661
    :cond_4
    const-string v15, "sampleCount"

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v15, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 662
    const-wide v17, 0x41cdcd6500000000L    # 1.0E9

    const/4 v8, 0x2

    if-lt v14, v8, :cond_5

    .line 663
    iget-object v8, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->times:[J

    add-int v15, v12, v14

    add-int/lit8 v15, v15, -0x1

    invoke-virtual {v1, v15}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v15

    aget-wide v19, v8, v15

    iget-object v8, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->times:[J

    invoke-virtual {v1, v12}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v15

    aget-wide v21, v8, v15

    move/from16 p6, v14

    sub-long v14, v19, v21

    .line 664
    const-string v8, "achievedHz"

    move-object/from16 v19, v9

    add-int/lit8 v9, p6, -0x1

    int-to-double v4, v9

    mul-double v4, v4, v17

    long-to-double v14, v14

    div-double/2addr v4, v14

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-interface {v6, v8, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 662
    :cond_5
    move-object/from16 v19, v9

    .line 666
    :goto_2
    iget v4, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    if-eq v12, v4, :cond_c

    iget v4, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    if-ne v13, v4, :cond_6

    goto/16 :goto_4

    .line 667
    :cond_6
    iget-object v4, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->times:[J

    invoke-virtual {v1, v12}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v5

    aget-wide v4, v4, v5

    cmp-long v4, v4, v2

    if-lez v4, :cond_7

    add-int/lit8 v12, v12, -0x1

    .line 668
    :cond_7
    if-gez v12, :cond_8

    monitor-exit p0

    return-object v6

    .line 669
    :cond_8
    new-instance v4, Lcom/motorola/camera/custom/TelemetryCollector$Integral;

    invoke-direct {v4, v0}, Lcom/motorola/camera/custom/TelemetryCollector$Integral;-><init>(Z)V

    .line 670
    nop

    :goto_3
    if-ge v12, v13, :cond_a

    .line 671
    invoke-virtual {v1, v12}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v5

    add-int/lit8 v12, v12, 0x1

    invoke-virtual {v1, v12}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v8

    .line 672
    iget-object v9, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->times:[J

    aget-wide v14, v9, v5

    iget-object v9, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->times:[J

    move-object/from16 v20, v4

    move/from16 p6, v5

    aget-wide v4, v9, v8

    move/from16 v21, v8

    sub-long v8, v4, v14

    .line 673
    const-wide/32 v22, 0x17d7840

    cmp-long v22, v8, v22

    if-lez v22, :cond_9

    .line 674
    const-string v0, "reason"

    const-string v2, "sampleGap"

    invoke-interface {v6, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 675
    monitor-exit p0

    return-object v6

    .line 677
    :cond_9
    invoke-static {v2, v3, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v22

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    .line 678
    sub-long v2, v22, v14

    long-to-double v2, v2

    long-to-double v8, v8

    div-double/2addr v2, v8

    sub-long v14, v4, v14

    long-to-double v14, v14

    div-double/2addr v14, v8

    .line 679
    iget v8, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->width:I

    mul-int v8, v8, p6

    iget v9, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->width:I

    mul-int v9, v9, v21

    .line 680
    iget-object v0, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    aget v0, v0, v8

    move-wide/from16 v24, v2

    float-to-double v2, v0

    iget-object v0, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    add-int/lit8 v21, v8, 0x1

    aget v0, v0, v21

    move-wide/from16 v26, v2

    float-to-double v2, v0

    iget-object v0, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    add-int/lit8 v8, v8, 0x2

    aget v0, v0, v8

    move-wide/from16 v28, v2

    float-to-double v2, v0

    .line 681
    iget-object v0, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    aget v0, v0, v9

    move-wide/from16 v30, v2

    float-to-double v2, v0

    sub-double v2, v2, v26

    iget-object v0, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    add-int/lit8 v8, v9, 0x1

    aget v0, v0, v8

    move-wide/from16 v32, v2

    float-to-double v2, v0

    sub-double v2, v2, v28

    iget-object v0, v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    add-int/lit8 v9, v9, 0x2

    aget v0, v0, v9

    float-to-double v8, v0

    sub-double v8, v8, v30

    .line 682
    sub-long v4, v4, v22

    long-to-double v4, v4

    div-double v21, v4, v17

    mul-double v4, v24, v32

    add-double v4, v26, v4

    mul-double v34, v24, v2

    add-double v34, v28, v34

    mul-double v23, v24, v8

    add-double v23, v30, v23

    mul-double v32, v32, v14

    add-double v25, v26, v32

    mul-double/2addr v2, v14

    add-double v2, v28, v2

    mul-double/2addr v14, v8

    add-double v8, v30, v14

    move-wide/from16 v31, v2

    move-wide/from16 v27, v23

    move-wide/from16 v29, v25

    move-wide/from16 v25, v34

    move-wide/from16 v23, v4

    move-wide/from16 v33, v8

    invoke-virtual/range {v20 .. v34}, Lcom/motorola/camera/custom/TelemetryCollector$Integral;->step(DDDDDDD)V

    move-object/from16 v0, v20

    .line 670
    move-wide/from16 v2, p1

    move-object v4, v0

    move/from16 v0, p5

    goto/16 :goto_3

    .line 684
    :cond_a
    move-object v0, v4

    iget-wide v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Integral;->squareSeconds:D

    move-wide/from16 v4, p3

    long-to-double v4, v4

    div-double v4, v4, v17

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-interface {v6, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 685
    iget-wide v2, v0, Lcom/motorola/camera/custom/TelemetryCollector$Integral;->peak:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    move-object/from16 v9, v19

    invoke-interface {v6, v9, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 686
    if-eqz p5, :cond_b

    const-string v2, "angularExcursionRad"

    iget-wide v3, v0, Lcom/motorola/camera/custom/TelemetryCollector$Integral;->excursion:D

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-interface {v6, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    :cond_b
    const-string v0, "reason"

    const/4 v2, 0x0

    invoke-interface {v6, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 688
    monitor-exit p0

    .line 689
    return-object v6

    .line 666
    :cond_c
    :goto_4
    monitor-exit p0

    return-object v6

    .line 688
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 655
    :cond_d
    :goto_5
    return-object v6
.end method

.method private static nanos(Ljava/lang/Object;)J
    .locals 2

    .line 1173
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public static normalizeThermalCelsius(DZ)Ljava/lang/Double;
    .locals 2

    .line 465
    if-eqz p2, :cond_0

    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double/2addr p0, v0

    .line 466
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result p2

    if-eqz p2, :cond_1

    const-wide/high16 v0, -0x3fbc000000000000L    # -40.0

    cmpl-double p2, p0, v0

    if-ltz p2, :cond_1

    const-wide v0, 0x4062c00000000000L    # 150.0

    cmpg-double p2, p0, v0

    if-gtz p2, :cond_1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static noteSceneFlicker(I)V
    .locals 1

    .line 196
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const/16 p0, 0x32

    sput p0, Lcom/motorola/camera/custom/TelemetryCollector;->latestSceneMainsHz:I

    goto :goto_0

    .line 197
    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const/16 p0, 0x3c

    sput p0, Lcom/motorola/camera/custom/TelemetryCollector;->latestSceneMainsHz:I

    goto :goto_0

    .line 198
    :cond_1
    if-nez p0, :cond_2

    const/4 p0, 0x0

    sput p0, Lcom/motorola/camera/custom/TelemetryCollector;->latestSceneMainsHz:I

    .line 199
    :cond_2
    :goto_0
    return-void
.end method

.method private static observe(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$Stream;JLjava/lang/String;)Lcom/motorola/camera/custom/TelemetryCollector$Observation;
    .locals 7

    .line 800
    new-instance v0, Lcom/motorola/camera/custom/TelemetryCollector$Observation;

    if-nez p4, :cond_0

    iget-object v1, p0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->history:Ljava/util/EnumMap;

    invoke-virtual {v1, p1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/camera/custom/TelemetryCollector$Series;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-wide/32 v4, 0x3b9aca00

    invoke-static {p0, p1, p4}, Lcom/motorola/camera/custom/TelemetryCollector;->streamReason(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$Stream;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-wide v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;-><init>(Lcom/motorola/camera/custom/TelemetryCollector$Series;JJLjava/lang/String;)V

    return-object v0
.end method

.method public static onCameraActive(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 1

    .line 145
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/motorola/camera/custom/TelemetryCollector;->onCameraActive(Landroid/content/Context;Ljava/lang/String;ZLcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)V

    .line 146
    return-void
.end method

.method public static declared-synchronized onCameraActive(Landroid/content/Context;Ljava/lang/String;ZLcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)V
    .locals 10

    const-class v1, Lcom/motorola/camera/custom/TelemetryCollector;

    monitor-enter v1

    .line 149
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->onCameraPaused()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 150
    if-nez p0, :cond_0

    monitor-exit v1

    return-void

    .line 151
    :cond_0
    nop

    .line 154
    :try_start_1
    const-class v0, Landroid/content/Context;

    const-string v2, "getSystemService"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 155
    const-string v2, "sensor"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;
    :try_end_1
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 156
    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    :goto_0
    move-object v8, v0

    .line 157
    :try_start_2
    new-instance v2, Lcom/motorola/camera/custom/TelemetryCollector$Session;

    sget-wide v3, Lcom/motorola/camera/custom/TelemetryCollector;->generation:J

    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    sput-wide v3, Lcom/motorola/camera/custom/TelemetryCollector;->generation:J

    move-object v5, p0

    move-object v6, p1

    move v7, p2

    move-object v9, p3

    invoke-direct/range {v2 .. v9}, Lcom/motorola/camera/custom/TelemetryCollector$Session;-><init>(JLandroid/content/Context;Ljava/lang/String;ZLandroid/hardware/SensorManager;Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 159
    :try_start_3
    invoke-virtual {v2}, Lcom/motorola/camera/custom/TelemetryCollector$Session;->start()V

    .line 160
    sput-object v2, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 163
    goto :goto_1

    .line 161
    :catch_1
    move-exception v0

    .line 162
    :try_start_4
    invoke-virtual {v2}, Lcom/motorola/camera/custom/TelemetryCollector$Session;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 164
    :goto_1
    monitor-exit v1

    return-void

    .line 148
    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method

.method public static declared-synchronized onCameraPaused()V
    .locals 3

    const-class v0, Lcom/motorola/camera/custom/TelemetryCollector;

    monitor-enter v0

    .line 167
    :try_start_0
    sget-object v1, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 168
    const/4 v2, 0x0

    sput-object v2, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 169
    const/4 v2, 0x0

    sput v2, Lcom/motorola/camera/custom/TelemetryCollector;->latestSceneMainsHz:I

    .line 170
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/motorola/camera/custom/TelemetryCollector$Session;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 171
    :cond_0
    monitor-exit v0

    return-void

    .line 166
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static readDeclinationReflect(FFFJ)Ljava/lang/Double;
    .locals 5

    .line 1163
    :try_start_0
    const-string v0, "android.hardware.GeomagneticField"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 1164
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Class;

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x2

    aput-object v2, v1, v4

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x3

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 1165
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    filled-new-array {p0, p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 1166
    const-string p1, "getDeclination"

    new-array p2, v3, [Ljava/lang/Class;

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array p2, v3, [Ljava/lang/Object;

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1167
    :catchall_0
    move-exception p0

    .line 1168
    const/4 p0, 0x0

    return-object p0
.end method

.method private static readLine(Ljava/nio/file/Path;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 486
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->newBufferedReader(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/io/BufferedReader;

    move-result-object p0

    .line 487
    :try_start_0
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    .line 488
    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 489
    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V

    .line 488
    :cond_1
    return-object v0

    .line 486
    :catchall_0
    move-exception v0

    if-eqz p0, :cond_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v0
.end method

.method private static readLocationFixReflect(Landroid/content/Context;J)[D
    .locals 24

    .line 1113
    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1115
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "checkSelfPermission"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1116
    const-string v3, "android.permission.ACCESS_COARSE_LOCATION"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 1117
    const-string v5, "android.permission.ACCESS_FINE_LOCATION"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v2, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1118
    instance-of v5, v3, Ljava/lang/Integer;

    if-eqz v5, :cond_1

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    move v3, v7

    .line 1119
    :goto_0
    instance-of v5, v2, Ljava/lang/Integer;

    if-eqz v5, :cond_2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_2

    move v2, v4

    goto :goto_1

    :cond_2
    move v2, v7

    .line 1120
    :goto_1
    if-nez v3, :cond_3

    if-nez v2, :cond_3

    return-object v1

    .line 1121
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getSystemService"

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v7

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 1122
    const-string v3, "location"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 1123
    if-nez v2, :cond_4

    return-object v1

    .line 1124
    :cond_4
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 1125
    const-string v3, "getLastKnownLocation"

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v7

    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 1126
    nop

    .line 1127
    nop

    .line 1128
    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/String;

    const-string v0, "passive"

    aput-object v0, v6, v7

    const-string v0, "gps"

    aput-object v0, v6, v4

    const-string v0, "network"

    const/4 v8, 0x2

    aput-object v0, v6, v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    const-wide/16 v9, -0x1

    move-object v12, v1

    move v11, v7

    :goto_2
    const-string v0, "getLongitude"

    const-string v13, "getLatitude"

    if-ge v11, v5, :cond_a

    :try_start_1
    aget-object v14, v6, v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 1130
    :try_start_2
    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v3, v2, v14}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    .line 1131
    if-nez v14, :cond_5

    move-object/from16 v16, v1

    move/from16 v17, v4

    goto/16 :goto_6

    .line 1132
    :cond_5
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object/from16 v16, v1

    :try_start_3
    const-string v1, "getTime"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move/from16 v17, v4

    :try_start_4
    new-array v4, v7, [Ljava/lang/Class;

    invoke-virtual {v15, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v7, [Ljava/lang/Object;

    invoke-virtual {v1, v14, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v18

    .line 1133
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v4, v7, [Ljava/lang/Class;

    invoke-virtual {v1, v13, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v7, [Ljava/lang/Object;

    invoke-virtual {v1, v14, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v20

    .line 1134
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v4, v7, [Ljava/lang/Class;

    invoke-virtual {v1, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v7, [Ljava/lang/Object;

    invoke-virtual {v0, v14, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    .line 1135
    invoke-static/range {v20 .. v21}, Ljava/lang/Math;->abs(D)D

    move-result-wide v20

    const-wide v22, 0x4056800000000000L    # 90.0

    cmpl-double v4, v20, v22

    if-gtz v4, :cond_9

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-wide v20, 0x4066800000000000L    # 180.0

    cmpl-double v0, v0, v20

    if-gtz v0, :cond_9

    const-wide/16 v0, 0x0

    cmp-long v0, v18, v0

    if-lez v0, :cond_9

    cmp-long v0, v18, p1

    if-gtz v0, :cond_9

    sub-long v0, p1, v18

    const-wide/32 v20, 0x36ee80

    cmp-long v0, v0, v20

    if-lez v0, :cond_6

    goto :goto_4

    .line 1138
    :cond_6
    if-eqz v12, :cond_7

    cmp-long v0, v18, v9

    if-lez v0, :cond_8

    .line 1139
    :cond_7
    nop

    .line 1140
    move-object v12, v14

    move-wide/from16 v9, v18

    .line 1142
    :cond_8
    :goto_3
    goto :goto_6

    .line 1136
    :cond_9
    :goto_4
    goto :goto_6

    .line 1142
    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object/from16 v16, v1

    :goto_5
    move/from16 v17, v4

    goto :goto_3

    .line 1128
    :goto_6
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, v16

    move/from16 v4, v17

    goto/16 :goto_2

    .line 1144
    :cond_a
    move-object/from16 v16, v1

    move/from16 v17, v4

    if-nez v12, :cond_b

    return-object v16

    .line 1145
    :cond_b
    :try_start_5
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v2, v7, [Ljava/lang/Class;

    invoke-virtual {v1, v13, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v7, [Ljava/lang/Object;

    invoke-virtual {v1, v12, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    .line 1146
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    new-array v4, v7, [Ljava/lang/Class;

    invoke-virtual {v3, v0, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v7, [Ljava/lang/Object;

    invoke-virtual {v0, v12, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 1147
    nop

    .line 1149
    const-wide/16 v9, 0x0

    :try_start_6
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-string v11, "hasAltitude"

    new-array v13, v7, [Ljava/lang/Class;

    invoke-virtual {v6, v11, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v11, v7, [Ljava/lang/Object;

    invoke-virtual {v6, v12, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1150
    if-eqz v0, :cond_c

    .line 1151
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v6, "getAltitude"

    new-array v11, v7, [Ljava/lang/Class;

    invoke-virtual {v0, v6, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v6, v7, [Ljava/lang/Object;

    invoke-virtual {v0, v12, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    .line 1152
    invoke-static {v11, v12}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-eqz v0, :cond_c

    move-wide v9, v11

    goto :goto_7

    .line 1154
    :catchall_3
    move-exception v0

    :cond_c
    :goto_7
    nop

    .line 1155
    :try_start_7
    new-array v0, v5, [D

    aput-wide v1, v0, v7

    aput-wide v3, v0, v17

    aput-wide v9, v0, v8
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    return-object v0

    .line 1156
    :catchall_4
    move-exception v0

    goto :goto_8

    :catchall_5
    move-exception v0

    move-object/from16 v16, v1

    .line 1157
    :goto_8
    return-object v16
.end method

.method private static readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;
    .locals 11

    .line 708
    sget-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->RESULT_KEYS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CaptureResult$Key;

    .line 709
    const/4 v1, 0x0

    if-eqz p0, :cond_a

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 711
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/hardware/camera2/TotalCaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p0

    .line 712
    instance-of v0, p0, Landroid/hardware/camera2/params/RggbChannelVector;

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_1

    .line 713
    check-cast p0, Landroid/hardware/camera2/params/RggbChannelVector;

    .line 714
    invoke-virtual {p0}, Landroid/hardware/camera2/params/RggbChannelVector;->getRed()F

    move-result p1

    invoke-virtual {p0}, Landroid/hardware/camera2/params/RggbChannelVector;->getGreenEven()F

    move-result v0

    invoke-virtual {p0}, Landroid/hardware/camera2/params/RggbChannelVector;->getGreenOdd()F

    move-result v7

    invoke-virtual {p0}, Landroid/hardware/camera2/params/RggbChannelVector;->getBlue()F

    move-result p0

    new-array v4, v4, [F

    aput p1, v4, v6

    aput v0, v4, v5

    aput v7, v4, v3

    aput p0, v4, v2

    invoke-static {v4}, Lcom/motorola/camera/custom/TelemetryCollector;->finiteArray([F)[F

    move-result-object p0

    return-object p0

    .line 716
    :cond_1
    instance-of v0, p0, Landroid/hardware/camera2/params/ColorSpaceTransform;

    if-eqz v0, :cond_4

    .line 717
    const/16 p1, 0x9

    new-array v0, p1, [Landroid/util/Rational;

    .line 718
    check-cast p0, Landroid/hardware/camera2/params/ColorSpaceTransform;

    invoke-virtual {p0, v0, v6}, Landroid/hardware/camera2/params/ColorSpaceTransform;->copyElements([Landroid/util/Rational;I)V

    .line 719
    new-array p0, p1, [F

    .line 720
    nop

    :goto_0
    if-ge v6, p1, :cond_3

    .line 721
    aget-object v2, v0, v6

    if-nez v2, :cond_2

    return-object v1

    .line 722
    :cond_2
    aget-object v2, v0, v6

    invoke-virtual {v2}, Landroid/util/Rational;->floatValue()F

    move-result v2

    aput v2, p0, v6

    .line 720
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 724
    :cond_3
    invoke-static {p0}, Lcom/motorola/camera/custom/TelemetryCollector;->finiteArray([F)[F

    move-result-object p0

    return-object p0

    .line 726
    :cond_4
    instance-of v0, p0, Ljava/lang/Number;

    if-nez v0, :cond_5

    return-object v1

    .line 727
    :cond_5
    move-object v0, p0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    .line 728
    invoke-static {v7, v8}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_9

    const-wide/16 v9, 0x0

    cmpg-double v0, v7, v9

    if-gez v0, :cond_6

    goto :goto_3

    .line 729
    :cond_6
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_7
    goto :goto_1

    :sswitch_0
    const-string v0, "LENS_FOCAL_LENGTH"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_2

    :sswitch_1
    const-string v0, "SENSOR_SENSITIVITY"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    move v2, v3

    goto :goto_2

    :sswitch_2
    const-string v0, "SENSOR_FRAME_DURATION"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    move v2, v5

    goto :goto_2

    :sswitch_3
    const-string v0, "LENS_APERTURE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    move v2, v4

    goto :goto_2

    :sswitch_4
    const-string v0, "SENSOR_EXPOSURE_TIME"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_7

    move v2, v6

    goto :goto_2

    :goto_1
    const/4 v2, -0x1

    :goto_2
    packed-switch v2, :pswitch_data_0

    .line 737
    return-object p0

    .line 735
    :pswitch_0
    cmpl-double p1, v7, v9

    if-lez p1, :cond_8

    move-object v1, p0

    :cond_8
    return-object v1

    .line 728
    :cond_9
    :goto_3
    return-object v1

    .line 739
    :catch_0
    move-exception p0

    return-object v1

    .line 709
    :cond_a
    :goto_4
    return-object v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x612550c0 -> :sswitch_4
        -0x24ccde4f -> :sswitch_3
        -0x1e65a095 -> :sswitch_2
        -0x14086e86 -> :sswitch_1
        0x7cca87c1 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method static readThermalZones(Ljava/nio/file/Path;)[F
    .locals 6

    .line 470
    sget-object v0, Lcom/motorola/camera/custom/TelemetryCollector;->ZONES:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [F

    .line 471
    const/high16 v1, 0x7fc00000    # Float.NaN

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 472
    :try_start_0
    const-string v1, "thermal_zone*"

    invoke-static {p0, v1}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;Ljava/lang/String;)Ljava/nio/file/DirectoryStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 473
    :try_start_1
    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/nio/file/Path;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 475
    :try_start_2
    sget-object v3, Lcom/motorola/camera/custom/TelemetryCollector;->ZONES:[Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, "type"

    invoke-interface {v2, v4}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v4

    invoke-static {v4}, Lcom/motorola/camera/custom/TelemetryCollector;->readLine(Ljava/nio/file/Path;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 476
    if-gez v3, :cond_0

    goto :goto_0

    .line 477
    :cond_0
    const-string v4, "temp"

    invoke-interface {v2, v4}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Lcom/motorola/camera/custom/TelemetryCollector;->readLine(Ljava/nio/file/Path;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    const/4 v2, 0x1

    invoke-static {v4, v5, v2}, Lcom/motorola/camera/custom/TelemetryCollector;->normalizeThermalCelsius(DZ)Ljava/lang/Double;

    move-result-object v2

    .line 478
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Double;->floatValue()F

    move-result v2

    aput v2, v0, v3
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 479
    :catch_0
    move-exception v2

    :cond_1
    :goto_1
    nop

    .line 480
    goto :goto_0

    .line 481
    :cond_2
    if-eqz p0, :cond_4

    :try_start_3
    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_3

    .line 472
    :catchall_0
    move-exception v1

    if-eqz p0, :cond_3

    :try_start_4
    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    :try_start_5
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw v1
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_1

    .line 481
    :catch_1
    move-exception p0

    .line 482
    :cond_4
    :goto_3
    return-object v0
.end method

.method private static reason(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;J)Ljava/lang/String;
    .locals 4

    .line 753
    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    invoke-static {p1}, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->-$$Nest$fgetgeneration(Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;)J

    move-result-wide v0

    iget-wide v2, p0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->id:J

    cmp-long p0, v0, v2

    if-eqz p0, :cond_0

    goto :goto_1

    .line 754
    :cond_0
    iget-boolean p0, p1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->realtimeClock:Z

    if-nez p0, :cond_1

    const-string p0, "clockUnverified"

    return-object p0

    .line 755
    :cond_1
    const-wide/16 p0, 0x0

    cmp-long p0, p2, p0

    if-gtz p0, :cond_2

    const-string p0, "missingTimestamp"

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return-object p0

    .line 753
    :cond_3
    :goto_1
    const-string p0, "sessionUnavailable"

    return-object p0
.end method

.method private static resultKeys()Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/hardware/camera2/CaptureResult$Key<",
            "*>;>;"
        }
    .end annotation

    .line 693
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 694
    sget-object v1, Lcom/motorola/camera/custom/TelemetryCollector;->KEYS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x0

    if-ge v4, v2, :cond_0

    aget-object v6, v1, v4

    .line 696
    :try_start_0
    const-class v7, Landroid/hardware/camera2/CaptureResult;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/camera2/CaptureResult$Key;

    invoke-interface {v0, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 697
    :catch_0
    move-exception v5

    :goto_1
    nop

    .line 694
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 699
    :cond_0
    sget-object v1, Lcom/motorola/camera/custom/TelemetryCollector;->EXTRA_DIAG_KEYS:[Ljava/lang/String;

    array-length v2, v1

    :goto_2
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 701
    :try_start_1
    const-class v6, Landroid/hardware/camera2/CaptureResult;

    invoke-virtual {v6, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/hardware/camera2/CaptureResult$Key;

    invoke-interface {v0, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    .line 702
    :catch_1
    move-exception v4

    :goto_3
    nop

    .line 699
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 704
    :cond_1
    return-object v0
.end method

.method public static sampleCompass(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;)Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;
    .locals 2

    .line 995
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lcom/motorola/camera/custom/TelemetryCollector;->sampleCompassAt(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;J)Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;

    move-result-object p0

    return-object p0
.end method

.method static sampleCompassAt(Landroid/hardware/camera2/TotalCaptureResult;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;J)Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;
    .locals 31

    .line 999
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v4, p2

    .line 1000
    const-string v2, "SENSOR_EXPOSURE_TIME"

    invoke-static {v0, v2}, Lcom/motorola/camera/custom/TelemetryCollector;->readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 1001
    const-string v3, "SENSOR_SENSITIVITY"

    invoke-static {v0, v3}, Lcom/motorola/camera/custom/TelemetryCollector;->readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 1002
    const-string v6, "LENS_APERTURE"

    invoke-static {v0, v6}, Lcom/motorola/camera/custom/TelemetryCollector;->readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    .line 1003
    instance-of v7, v2, Ljava/lang/Long;

    const/4 v8, 0x0

    if-eqz v7, :cond_0

    instance-of v7, v3, Ljava/lang/Integer;

    if-eqz v7, :cond_0

    instance-of v7, v6, Ljava/lang/Number;

    if-eqz v7, :cond_0

    .line 1004
    check-cast v2, Ljava/lang/Long;

    .line 1005
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v3

    .line 1004
    invoke-static {v9, v10, v2, v3}, Lcom/motorola/camera/custom/CompassSolarHelper;->computeEv100(JIF)D

    move-result-wide v2

    .line 1006
    invoke-static {v2, v3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    goto :goto_0

    .line 1008
    :cond_0
    move-object v2, v8

    :goto_0
    if-nez v2, :cond_1

    move-object/from16 v20, v8

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Double;->floatValue()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    move-object/from16 v20, v3

    .line 1009
    :goto_1
    if-nez v2, :cond_2

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    :goto_2
    move-wide v9, v2

    .line 1011
    sget-object v2, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    .line 1012
    const-string v3, "SENSOR_TIMESTAMP"

    invoke-static {v0, v3}, Lcom/motorola/camera/custom/TelemetryCollector;->readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/Long;

    if-eqz v3, :cond_3

    .line 1013
    const-string v3, "SENSOR_TIMESTAMP"

    invoke-static {v0, v3}, Lcom/motorola/camera/custom/TelemetryCollector;->readTag(Landroid/hardware/camera2/TotalCaptureResult;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_3
    move-object v0, v8

    .line 1012
    :goto_3
    invoke-static {v0}, Lcom/motorola/camera/custom/TelemetryCollector;->nanos(Ljava/lang/Object;)J

    move-result-wide v13

    .line 1014
    invoke-static {v2, v1, v13, v14}, Lcom/motorola/camera/custom/TelemetryCollector;->reason(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;J)Ljava/lang/String;

    move-result-object v0

    .line 1015
    if-nez v0, :cond_4

    .line 1016
    new-instance v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;

    iget-object v3, v2, Lcom/motorola/camera/custom/TelemetryCollector$Session;->history:Ljava/util/EnumMap;

    sget-object v6, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->ROTATION:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-virtual {v3, v6}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/motorola/camera/custom/TelemetryCollector$Series;

    sget-object v3, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->ROTATION:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-static {v2, v3, v8}, Lcom/motorola/camera/custom/TelemetryCollector;->streamReason(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$Stream;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    const-wide/32 v15, 0x77359400

    invoke-direct/range {v11 .. v17}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;-><init>(Lcom/motorola/camera/custom/TelemetryCollector$Series;JJLjava/lang/String;)V

    goto :goto_4

    .line 1017
    :cond_4
    new-instance v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;

    const/4 v12, 0x0

    const-wide/32 v15, 0x77359400

    move-object/from16 v17, v0

    invoke-direct/range {v11 .. v17}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;-><init>(Lcom/motorola/camera/custom/TelemetryCollector$Series;JJLjava/lang/String;)V

    .line 1018
    :goto_4
    iget-object v3, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    if-nez v3, :cond_8

    if-eqz v2, :cond_8

    if-eqz v0, :cond_8

    const-string v3, "sessionUnavailable"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1019
    if-nez v1, :cond_5

    move-object v3, v8

    const/16 p0, 0x1

    const/16 v18, 0x0

    goto :goto_6

    :cond_5
    invoke-static {v1}, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->-$$Nest$fgetgeneration(Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;)J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    const/16 p0, 0x1

    const/16 v18, 0x0

    iget-wide v6, v2, Lcom/motorola/camera/custom/TelemetryCollector$Session;->id:J

    cmp-long v3, v15, v6

    if-eqz v3, :cond_6

    move/from16 v3, p0

    goto :goto_5

    :cond_6
    move/from16 v3, v18

    :goto_5
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    :goto_6
    invoke-virtual {v0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 1020
    iget-object v0, v2, Lcom/motorola/camera/custom/TelemetryCollector$Session;->history:Ljava/util/EnumMap;

    sget-object v3, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->ROTATION:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    invoke-virtual {v0, v3}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/motorola/camera/custom/TelemetryCollector$Series;

    .line 1021
    monitor-enter v3

    .line 1022
    :try_start_0
    iget v0, v3, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    if-lez v0, :cond_7

    .line 1023
    iget v0, v3, Lcom/motorola/camera/custom/TelemetryCollector$Series;->size:I

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v3, v0}, Lcom/motorola/camera/custom/TelemetryCollector$Series;->slot(I)I

    move-result v0

    .line 1024
    iget v6, v3, Lcom/motorola/camera/custom/TelemetryCollector$Series;->width:I

    mul-int/2addr v6, v0

    .line 1025
    iget-object v7, v3, Lcom/motorola/camera/custom/TelemetryCollector$Series;->data:[F

    iget-object v12, v3, Lcom/motorola/camera/custom/TelemetryCollector$Series;->sizes:[I

    aget v0, v12, v0

    add-int/2addr v0, v6

    invoke-static {v7, v6, v0}, Ljava/util/Arrays;->copyOfRange([FII)[F

    move-result-object v0

    iput-object v0, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    .line 1026
    iput-object v8, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->reason:Ljava/lang/String;

    .line 1028
    :cond_7
    monitor-exit v3

    goto :goto_7

    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 1018
    :cond_8
    const/16 p0, 0x1

    const/16 v18, 0x0

    .line 1030
    :cond_9
    :goto_7
    iget-object v0, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    if-eqz v0, :cond_16

    iget-object v0, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    array-length v0, v0

    const/4 v3, 0x4

    if-ge v0, v3, :cond_a

    goto/16 :goto_11

    .line 1036
    :cond_a
    iget-object v0, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    array-length v0, v0

    const/4 v6, 0x5

    if-lt v0, v6, :cond_b

    iget-object v0, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    aget v0, v0, v3

    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    aget v0, v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    move v15, v0

    goto :goto_8

    :cond_b
    move/from16 v15, v18

    .line 1037
    :goto_8
    if-eqz v1, :cond_c

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, v1, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;->isFront:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    move-wide/from16 v16, v13

    move/from16 v14, p0

    goto :goto_9

    :cond_c
    move-wide/from16 v16, v13

    move/from16 v14, v18

    .line 1038
    :goto_9
    iget-object v11, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    const/4 v12, 0x4

    const/4 v13, 0x0

    invoke-static/range {v11 .. v17}, Lcom/motorola/camera/custom/CompassSolarHelper;->computeOrientation([FIIZIJ)Lcom/motorola/camera/custom/CompassSolarHelper$OrientationReading;

    move-result-object v6

    .line 1040
    if-eqz v6, :cond_15

    iget v0, v6, Lcom/motorola/camera/custom/CompassSolarHelper$OrientationReading;->headingDeg:F

    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_10

    .line 1045
    :cond_d
    iget v0, v6, Lcom/motorola/camera/custom/CompassSolarHelper$OrientationReading;->headingDeg:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    .line 1046
    nop

    .line 1047
    nop

    .line 1048
    nop

    .line 1049
    nop

    .line 1050
    nop

    .line 1051
    nop

    .line 1052
    const/4 v11, 0x2

    if-ge v15, v11, :cond_e

    const-string v0, "uncalibrated"

    goto :goto_a

    :cond_e
    const-string v0, "ok"

    :goto_a
    move-object/from16 v22, v0

    .line 1053
    nop

    .line 1055
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->isSaveLocationAllowed()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, v2, Lcom/motorola/camera/custom/TelemetryCollector$Session;->appContext:Landroid/content/Context;

    invoke-static {v0, v4, v5}, Lcom/motorola/camera/custom/TelemetryCollector;->readLocationFixReflect(Landroid/content/Context;J)[D

    move-result-object v0

    move-object v12, v0

    goto :goto_b

    :cond_f
    move-object v12, v8

    .line 1056
    :goto_b
    if-eqz v12, :cond_12

    .line 1057
    aget-wide v0, v12, v18

    aget-wide v2, v12, p0

    invoke-static/range {v0 .. v5}, Lcom/motorola/camera/custom/CompassSolarHelper;->computeSolarPosition(DDJ)Lcom/motorola/camera/custom/CompassSolarHelper$SolarPosition;

    move-result-object v0

    .line 1058
    iget-wide v1, v0, Lcom/motorola/camera/custom/CompassSolarHelper$SolarPosition;->azimuthDeg:D

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    .line 1059
    iget-wide v2, v0, Lcom/motorola/camera/custom/CompassSolarHelper$SolarPosition;->elevationDeg:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 1060
    aget-wide v13, v12, v18

    double-to-float v3, v13

    aget-wide v13, v12, p0

    double-to-float v13, v13

    aget-wide v11, v12, v11

    double-to-float v11, v11

    invoke-static {v3, v13, v11, v4, v5}, Lcom/motorola/camera/custom/TelemetryCollector;->readDeclinationReflect(FFFJ)Ljava/lang/Double;

    move-result-object v3

    .line 1061
    iget v4, v6, Lcom/motorola/camera/custom/CompassSolarHelper$OrientationReading;->headingDeg:F

    float-to-double v4, v4

    .line 1062
    if-eqz v3, :cond_11

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Double;->isFinite(D)Z

    move-result v11

    if-eqz v11, :cond_11

    .line 1063
    invoke-virtual {v3}, Ljava/lang/Double;->floatValue()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    .line 1064
    iget v5, v6, Lcom/motorola/camera/custom/CompassSolarHelper$OrientationReading;->headingDeg:F

    float-to-double v11, v5

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    add-double/2addr v11, v13

    const-wide v13, 0x4076800000000000L    # 360.0

    rem-double/2addr v11, v13

    .line 1065
    const-wide/16 v16, 0x0

    cmpg-double v3, v11, v16

    if-gez v3, :cond_10

    add-double/2addr v11, v13

    .line 1066
    :cond_10
    double-to-float v3, v11

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    .line 1067
    move-wide/from16 v23, v11

    goto :goto_c

    .line 1069
    :cond_11
    move-wide/from16 v23, v4

    move-object v3, v8

    move-object v4, v3

    :goto_c
    iget v5, v6, Lcom/motorola/camera/custom/CompassSolarHelper$OrientationReading;->pitchDeg:F

    float-to-double v11, v5

    iget-wide v13, v0, Lcom/motorola/camera/custom/CompassSolarHelper$SolarPosition;->azimuthDeg:D

    move-wide/from16 v16, v9

    iget-wide v8, v0, Lcom/motorola/camera/custom/CompassSolarHelper$SolarPosition;->elevationDeg:D

    move-wide/from16 v29, v8

    move-wide/from16 v25, v11

    move-wide/from16 v27, v13

    invoke-static/range {v23 .. v30}, Lcom/motorola/camera/custom/CompassSolarHelper;->angularSeparationDeg(DDDD)D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    .line 1071
    iget-wide v11, v0, Lcom/motorola/camera/custom/CompassSolarHelper$SolarPosition;->elevationDeg:D

    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    move-wide/from16 v9, v16

    invoke-static/range {v9 .. v15}, Lcom/motorola/camera/custom/CompassSolarHelper;->isPhysicalOutdoorBacklit(DDDI)Z

    move-result v0

    .line 1072
    move/from16 v21, v0

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    move-object v11, v3

    move-object/from16 v19, v8

    const/16 v23, 0x0

    move-object v8, v4

    goto :goto_e

    .line 1073
    :cond_12
    invoke-static {}, Lcom/motorola/camera/custom/TelemetryCollector;->isSaveLocationAllowed()Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v0, "locationUnavailable"

    goto :goto_d

    :cond_13
    const-string v0, "locationSettingOff"

    :goto_d
    move-object/from16 v23, v0

    move/from16 v21, v18

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    .line 1075
    :goto_e
    if-eqz v11, :cond_14

    move-object v0, v11

    goto :goto_f

    :cond_14
    move-object v0, v7

    :goto_f
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Lcom/motorola/camera/custom/CompassSolarHelper;->formatCardinal(D)Ljava/lang/String;

    move-result-object v16

    .line 1076
    new-instance v9, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;

    iget v0, v6, Lcom/motorola/camera/custom/CompassSolarHelper$OrientationReading;->pitchDeg:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    iget v0, v6, Lcom/motorola/camera/custom/CompassSolarHelper$OrientationReading;->rollDeg:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    move-object v10, v7

    move-object v15, v8

    invoke-direct/range {v9 .. v23}, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;-><init>(Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Integer;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Float;ZLjava/lang/String;Ljava/lang/String;)V

    return-object v9

    .line 1041
    :cond_15
    :goto_10
    new-instance v9, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const-string v22, "invalidOrientation"

    const-string v23, "invalidOrientation"

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    invoke-direct/range {v9 .. v23}, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;-><init>(Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Integer;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Float;ZLjava/lang/String;Ljava/lang/String;)V

    return-object v9

    .line 1031
    :cond_16
    :goto_11
    iget-object v0, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->reason:Ljava/lang/String;

    if-eqz v0, :cond_17

    iget-object v0, v11, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->reason:Ljava/lang/String;

    goto :goto_12

    :cond_17
    const-string v0, "noSample"

    :goto_12
    move-object/from16 v22, v0

    .line 1032
    new-instance v9, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v23, v22

    invoke-direct/range {v9 .. v23}, Lcom/motorola/camera/custom/TelemetryCollector$CompassSnapshot;-><init>(Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Integer;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Float;ZLjava/lang/String;Ljava/lang/String;)V

    return-object v9
.end method

.method public static shotMetadata(Ljava/lang/String;Ljava/lang/Float;Z)Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;
    .locals 13

    .line 132
    new-instance v0, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;

    sget-object v4, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    invoke-direct/range {v0 .. v12}, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;-><init>(Ljava/lang/String;Ljava/lang/Float;ZLcom/motorola/camera/custom/TelemetryCollector$Session;Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Boolean;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lcom/motorola/camera/custom/TelemetryCollector-IA;)V

    return-object v0
.end method

.method public static shotMetadata(Ljava/lang/String;Ljava/lang/Float;ZLjava/lang/Float;Ljava/lang/Float;Ljava/lang/Boolean;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;
    .locals 13

    .line 140
    new-instance v0, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;

    sget-object v4, Lcom/motorola/camera/custom/TelemetryCollector;->active:Lcom/motorola/camera/custom/TelemetryCollector$Session;

    const/4 v12, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-direct/range {v0 .. v12}, Lcom/motorola/camera/custom/TelemetryCollector$ShotMetadata;-><init>(Ljava/lang/String;Ljava/lang/Float;ZLcom/motorola/camera/custom/TelemetryCollector$Session;Ljava/lang/Float;Ljava/lang/Float;Ljava/lang/Boolean;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Lcom/motorola/camera/custom/TelemetryCollector-IA;)V

    return-object v0
.end method

.method private static spectrum(Lcom/motorola/camera/custom/TelemetryCollector$Observation;Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)Ljava/util/Map;
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/motorola/camera/custom/TelemetryCollector$Observation;",
            "Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 804
    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->json()Ljava/util/Map;

    move-result-object v1

    .line 805
    const/4 v2, 0x5

    new-array v3, v2, [Ljava/lang/String;

    const-string v4, "redCounts"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "greenCounts"

    const/4 v6, 0x1

    aput-object v4, v3, v6

    const-string v4, "blueCounts"

    const/4 v7, 0x2

    aput-object v4, v3, v7

    const-string v4, "clearCounts"

    const/4 v8, 0x3

    aput-object v4, v3, v8

    const-string v4, "widebandCounts"

    const/4 v9, 0x4

    aput-object v4, v3, v9

    .line 806
    new-array v4, v2, [Ljava/lang/Float;

    .line 807
    move v10, v5

    :goto_0
    const/4 v11, 0x0

    if-ge v10, v2, :cond_1

    .line 808
    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static/range {p1 .. p1}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetchannels(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[I

    move-result-object v11

    aget v11, v11, v10

    invoke-virtual {v0, v11}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->channel(I)Ljava/lang/Float;

    move-result-object v11

    :goto_1
    aput-object v11, v4, v10

    .line 809
    aget-object v11, v3, v10

    aget-object v12, v4, v10

    invoke-interface {v1, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 807
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 811
    :cond_1
    iget-object v3, v0, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->values:[F

    const-string v10, "reason"

    if-eqz v3, :cond_2

    if-nez p1, :cond_2

    const-string v3, "unverifiedLayout"

    invoke-interface {v1, v10, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 812
    :cond_2
    nop

    .line 813
    aget-object v3, v4, v5

    if-eqz v3, :cond_3

    aget-object v3, v4, v6

    if-eqz v3, :cond_3

    aget-object v3, v4, v7

    if-eqz v3, :cond_3

    if-eqz p1, :cond_3

    invoke-static/range {p1 .. p1}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetxyzMatrix(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[D

    move-result-object v3

    if-eqz v3, :cond_3

    .line 814
    aget-object v3, v4, v5

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-double v12, v3

    aget-object v3, v4, v6

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-double v14, v3

    aget-object v3, v4, v7

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    move/from16 v19, v2

    float-to-double v2, v3

    invoke-static/range {p1 .. p1}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetxyzMatrix(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[D

    move-result-object v18

    move-wide/from16 v16, v2

    invoke-static/range {v12 .. v18}, Lcom/motorola/camera/custom/TelemetryCollector;->estimateCctKelvin(DDD[D)Ljava/lang/Double;

    move-result-object v2

    goto :goto_2

    .line 813
    :cond_3
    move/from16 v19, v2

    .line 816
    move-object v2, v11

    :goto_2
    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 817
    const/high16 v10, 0x42c80000    # 100.0f

    if-nez v2, :cond_a

    if-eqz p1, :cond_a

    invoke-static/range {p1 .. p1}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetdriverCctChannel(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)I

    move-result v12

    if-ltz v12, :cond_a

    .line 818
    invoke-static/range {p1 .. p1}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetdriverCctChannel(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)I

    move-result v12

    invoke-virtual {v0, v12}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->channel(I)Ljava/lang/Float;

    move-result-object v12

    .line 819
    invoke-static/range {p1 .. p1}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetdriverLuxChannel(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)I

    move-result v13

    if-ltz v13, :cond_4

    invoke-static/range {p1 .. p1}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetdriverLuxChannel(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)I

    move-result v13

    invoke-virtual {v0, v13}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->channel(I)Ljava/lang/Float;

    move-result-object v13

    goto :goto_3

    :cond_4
    move-object v13, v11

    .line 820
    :goto_3
    aget-object v8, v4, v8

    .line 821
    if-eqz v13, :cond_5

    const-string v14, "driverLux"

    invoke-interface {v1, v14, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 822
    :cond_5
    const/16 v14, 0x8

    invoke-virtual {v0, v14}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->channel(I)Ljava/lang/Float;

    move-result-object v14

    .line 823
    const/16 v15, 0x9

    invoke-virtual {v0, v15}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->channel(I)Ljava/lang/Float;

    move-result-object v15

    .line 824
    const/16 v16, 0x0

    if-eqz v14, :cond_6

    invoke-virtual {v14}, Ljava/lang/Float;->floatValue()F

    move-result v17

    cmpl-float v17, v17, v16

    if-lez v17, :cond_6

    move/from16 v17, v5

    const-string v5, "analogGain"

    invoke-interface {v1, v5, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_6
    move/from16 v17, v5

    .line 825
    :goto_4
    if-eqz v15, :cond_7

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v5

    cmpl-float v5, v5, v16

    if-lez v5, :cond_7

    const-string v5, "integrationTimeMs"

    invoke-interface {v1, v5, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 826
    :cond_7
    if-eqz v12, :cond_9

    invoke-virtual {v12}, Ljava/lang/Float;->floatValue()F

    move-result v5

    const v14, 0x44bb8000    # 1500.0f

    cmpl-float v5, v5, v14

    if-ltz v5, :cond_9

    invoke-virtual {v12}, Ljava/lang/Float;->floatValue()F

    move-result v5

    const v14, 0x466a6000    # 15000.0f

    cmpg-float v5, v5, v14

    if-gtz v5, :cond_9

    if-eqz v13, :cond_9

    .line 827
    invoke-virtual {v13}, Ljava/lang/Float;->floatValue()F

    move-result v5

    const/high16 v14, 0x3f800000    # 1.0f

    cmpl-float v5, v5, v14

    if-ltz v5, :cond_9

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v5

    cmpl-float v5, v5, v10

    if-ltz v5, :cond_9

    .line 828
    nop

    .line 829
    invoke-virtual {v12}, Ljava/lang/Float;->floatValue()F

    move-result v20

    aget-object v21, v4, v17

    aget-object v22, v4, v6

    aget-object v23, v4, v7

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v24

    aget-object v25, v4, v9

    invoke-virtual {v13}, Ljava/lang/Float;->floatValue()F

    move-result v26

    .line 828
    invoke-static/range {v20 .. v26}, Lcom/motorola/camera/custom/TelemetryCollector;->estimateIrCompensatedCctK(FLjava/lang/Float;Ljava/lang/Float;Ljava/lang/Float;FLjava/lang/Float;F)F

    move-result v2

    .line 830
    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    .line 831
    :cond_8
    goto :goto_5

    :cond_9
    if-nez v3, :cond_8

    .line 832
    const-string v3, "lowLightNoise"

    .line 835
    :cond_a
    :goto_5
    const-string v4, "cctK"

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 836
    if-nez v2, :cond_d

    if-nez v3, :cond_d

    .line 837
    if-eqz p1, :cond_c

    invoke-static/range {p1 .. p1}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetxyzMatrix(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[D

    move-result-object v2

    if-nez v2, :cond_b

    goto :goto_6

    :cond_b
    const-string v2, "invalidChromaticity"

    goto :goto_7

    :cond_c
    :goto_6
    const-string v2, "uncalibrated"

    :goto_7
    move-object v3, v2

    .line 839
    :cond_d
    const-string v2, "cctReason"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 840
    if-nez p1, :cond_e

    move-object v0, v11

    goto :goto_8

    :cond_e
    invoke-static/range {p1 .. p1}, Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;->-$$Nest$fgetchannels(Lcom/motorola/camera/custom/TelemetryCollector$SpectralLayout;)[I

    move-result-object v2

    aget v2, v2, v19

    invoke-virtual {v0, v2}, Lcom/motorola/camera/custom/TelemetryCollector$Observation;->channel(I)Ljava/lang/Float;

    move-result-object v0

    .line 841
    :goto_8
    nop

    .line 842
    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/high16 v3, 0x42480000    # 50.0f

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_f

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpl-float v2, v2, v10

    if-nez v2, :cond_10

    :cond_f
    const/16 v2, 0x32

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_9

    .line 843
    :cond_10
    move-object v2, v11

    :goto_9
    const/high16 v3, 0x42f00000    # 120.0f

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v4

    const/high16 v5, 0x42700000    # 60.0f

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_11

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v4

    cmpl-float v4, v4, v3

    if-nez v4, :cond_12

    :cond_11
    const/16 v2, 0x3c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 844
    :cond_12
    const-string v4, "reportedFlickerHz"

    invoke-interface {v1, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 845
    const-string v4, "mainsClassHz"

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 846
    if-nez v2, :cond_13

    move-object v2, v11

    goto :goto_a

    :cond_13
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    mul-int/2addr v2, v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :goto_a
    const-string v4, "nominalOpticalHz"

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 848
    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpl-float v2, v2, v10

    if-eqz v2, :cond_14

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpl-float v2, v2, v3

    if-nez v2, :cond_15

    :cond_14
    move-object v11, v0

    :cond_15
    const-string v0, "opticalFlickerHz"

    invoke-interface {v1, v0, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 849
    return-object v1
.end method

.method private static streamReason(Lcom/motorola/camera/custom/TelemetryCollector$Session;Lcom/motorola/camera/custom/TelemetryCollector$Stream;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 759
    if-eqz p2, :cond_0

    return-object p2

    .line 760
    :cond_0
    iget-object p0, p0, Lcom/motorola/camera/custom/TelemetryCollector$Session;->status:Ljava/util/EnumMap;

    invoke-virtual {p0, p1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static validTriplet([F)Z
    .locals 3

    .line 508
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    array-length v1, p0

    const/4 v2, 0x3

    if-lt v1, v2, :cond_0

    aget v1, p0, v0

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    aget v2, p0, v1

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    aget p0, p0, v2

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result p0

    if-eqz p0, :cond_0

    move v0, v1

    :cond_0
    return v0
.end method

.method private static vendorStream(Landroid/hardware/Sensor;)Lcom/motorola/camera/custom/TelemetryCollector$Stream;
    .locals 3

    .line 409
    invoke-virtual {p0}, Landroid/hardware/Sensor;->getStringType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 410
    invoke-virtual {p0}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x5f

    const/16 v2, 0x20

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 411
    const-string v1, "com.motorola.sensor.tof"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->TOF:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    return-object p0

    .line 412
    :cond_0
    const-string v0, "front"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return-object v1

    .line 413
    :cond_1
    const-string v0, "tcs3408"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "alternate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "rear"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, 0x1

    .line 414
    :goto_1
    if-nez v0, :cond_4

    return-object v1

    .line 415
    :cond_4
    const-string v0, "rgb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object p0, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->RGB:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    return-object p0

    .line 416
    :cond_5
    const-string v0, "light"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "als"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_6

    goto :goto_2

    .line 417
    :cond_6
    return-object v1

    .line 416
    :cond_7
    :goto_2
    sget-object p0, Lcom/motorola/camera/custom/TelemetryCollector$Stream;->ALS:Lcom/motorola/camera/custom/TelemetryCollector$Stream;

    return-object p0
.end method

.method public static writeSidecarJsonIfEnabled(Ljava/io/File;Ljava/lang/String;)Z
    .locals 6

    .line 1212
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    .line 1213
    :cond_0
    nop

    .line 1215
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/Path;->toAbsolutePath()Ljava/nio/file/Path;

    move-result-object p0

    .line 1216
    invoke-interface {p0}, Ljava/nio/file/Path;->getParent()Ljava/nio/file/Path;

    move-result-object v2

    const-string v3, ".telemetry-"

    const-string v4, ".tmp"

    new-array v5, v0, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v2, v3, v4, v5}, Ljava/nio/file/Files;->createTempFile(Ljava/nio/file/Path;Ljava/lang/String;Ljava/lang/String;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v1

    .line 1217
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    new-array v2, v0, [Ljava/nio/file/OpenOption;

    invoke-static {v1, p1, v2}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    .line 1218
    sget-object p1, Lcom/motorola/camera/custom/TelemetryCollector;->SIDECAR_MOVE_LOCK:Ljava/lang/Object;

    monitor-enter p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1220
    const/4 v2, 0x2

    const/4 v3, 0x1

    :try_start_1
    new-array v2, v2, [Ljava/nio/file/CopyOption;

    sget-object v4, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    aput-object v4, v2, v0

    sget-object v4, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v4, v2, v3

    invoke-static {v1, p0, v2}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_1
    .catch Ljava/nio/file/AtomicMoveNotSupportedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1224
    goto :goto_1

    .line 1225
    :catchall_0
    move-exception p0

    goto :goto_3

    .line 1221
    :catch_0
    move-exception v2

    .line 1223
    :try_start_2
    invoke-interface {v1}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object v2

    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_2

    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1230
    if-eqz v1, :cond_1

    .line 1231
    :try_start_3
    invoke-static {v1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    :catch_1
    move-exception p0

    .line 1223
    :cond_1
    :goto_0
    return v0

    .line 1225
    :cond_2
    :goto_1
    :try_start_4
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1226
    nop

    .line 1230
    if-eqz v1, :cond_3

    .line 1231
    :try_start_5
    invoke-static {v1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_2

    goto :goto_2

    :catch_2
    move-exception p0

    .line 1226
    :cond_3
    :goto_2
    return v3

    .line 1225
    :goto_3
    :try_start_6
    monitor-exit p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw p0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_4
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_4
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 1230
    :catchall_1
    move-exception p0

    if-eqz v1, :cond_4

    .line 1231
    :try_start_8
    invoke-static {v1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_8} :catch_3

    goto :goto_4

    :catch_3
    move-exception p1

    .line 1233
    :cond_4
    :goto_4
    throw p0

    .line 1227
    :catch_4
    move-exception p0

    .line 1228
    nop

    .line 1230
    if-eqz v1, :cond_5

    .line 1231
    :try_start_9
    invoke-static {v1}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_5
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_9} :catch_5

    goto :goto_5

    :catch_5
    move-exception p0

    .line 1228
    :cond_5
    :goto_5
    return v0

    .line 1212
    :cond_6
    :goto_6
    return v0
.end method
