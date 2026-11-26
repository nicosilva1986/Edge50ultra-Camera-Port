.class final Lcom/motorola/camera/custom/SubjectMaskSegmenter;
.super Ljava/lang/Object;
.source "SubjectMaskSegmenter.java"


# static fields
.field private static final LOCK:Ljava/lang/Object;

.field static final MODEL_ASSET_PATH:Ljava/lang/String; = "models/subject_seg.tflite"

.field private static available:Z

.field private static gpuDelegate:Ljava/lang/Object;

.field private static initialized:Z

.field private static inputHeight:I

.field private static inputWidth:I

.field private static interpreter:Ljava/lang/Object;

.field private static lastUsedGpuDelegate:Z

.field private static outputChannels:I

.field private static outputHeight:I

.field private static outputWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->LOCK:Ljava/lang/Object;

    .line 31
    const/16 v0, 0x100

    sput v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->inputWidth:I

    .line 32
    sput v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->inputHeight:I

    .line 33
    sput v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->outputWidth:I

    .line 34
    sput v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->outputHeight:I

    .line 35
    const/4 v0, 0x1

    sput v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->outputChannels:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static initLocked(Landroid/content/Context;)V
    .locals 10

    .line 145
    const/4 v0, 0x1

    sput-boolean v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->initialized:Z

    .line 146
    const/4 v1, 0x0

    sput-boolean v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->available:Z

    .line 147
    sput-boolean v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->lastUsedGpuDelegate:Z

    .line 148
    const-string v2, "models/subject_seg.tflite"

    invoke-static {p0, v2}, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->mapAssetModel(Landroid/content/Context;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;

    move-result-object p0

    .line 149
    if-nez p0, :cond_0

    return-void

    .line 151
    :cond_0
    :try_start_0
    const-string v2, "org.tensorflow.lite.Interpreter"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 152
    const-string v3, "org.tensorflow.lite.Interpreter$Options"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 153
    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 155
    const/4 v5, 0x2

    :try_start_1
    const-string v6, "setNumThreads"

    new-array v7, v0, [Ljava/lang/Class;

    sget-object v8, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v8, v7, v1

    invoke-virtual {v3, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 156
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v6, v4, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 157
    :catchall_0
    move-exception v6

    :goto_0
    nop

    .line 159
    :try_start_2
    const-string v6, "org.tensorflow.lite.gpu.GpuDelegate"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 160
    new-array v7, v1, [Ljava/lang/Class;

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    new-array v7, v1, [Ljava/lang/Object;

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 161
    const-string v7, "org.tensorflow.lite.Delegate"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    .line 162
    const-string v8, "addDelegate"

    new-array v9, v0, [Ljava/lang/Class;

    aput-object v7, v9, v1

    invoke-virtual {v3, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 163
    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v7, v4, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    sput-object v6, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->gpuDelegate:Ljava/lang/Object;

    .line 165
    sput-boolean v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->lastUsedGpuDelegate:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 169
    goto :goto_1

    .line 166
    :catchall_1
    move-exception v6

    .line 167
    const/4 v6, 0x0

    :try_start_3
    sput-object v6, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->gpuDelegate:Ljava/lang/Object;

    .line 168
    sput-boolean v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->lastUsedGpuDelegate:Z

    .line 170
    :goto_1
    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/nio/ByteBuffer;

    aput-object v6, v5, v1

    aput-object v3, v5, v0

    invoke-virtual {v2, v5}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    .line 171
    filled-new-array {p0, v4}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 172
    invoke-static {v2, p0}, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->inspectTensors(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 173
    sput-object p0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->interpreter:Ljava/lang/Object;

    .line 174
    sput-boolean v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->available:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 177
    goto :goto_2

    .line 175
    :catchall_2
    move-exception p0

    .line 176
    invoke-static {}, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->releaseLocked()V

    .line 178
    :goto_2
    return-void
.end method

.method private static inspectTensors(Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    .line 182
    :try_start_0
    const-string v0, "getInputTensor"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {p0, v0, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 183
    const-string v2, "getOutputTensor"

    new-array v3, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-virtual {p0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 184
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 185
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 186
    const/4 p1, 0x4

    const-string v2, "shape"

    const/4 v3, 0x2

    const/16 v5, 0x20

    if-eqz v0, :cond_0

    .line 187
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Class;

    invoke-virtual {v6, v2, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    new-array v7, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 188
    if-eqz v0, :cond_0

    array-length v6, v0

    if-lt v6, p1, :cond_0

    aget v6, v0, v1

    if-lt v6, v5, :cond_0

    aget v6, v0, v3

    if-lt v6, v5, :cond_0

    .line 189
    aget v6, v0, v1

    sput v6, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->inputHeight:I

    .line 190
    aget v0, v0, v3

    sput v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->inputWidth:I

    .line 193
    :cond_0
    if-eqz p0, :cond_2

    .line 194
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v6, v4, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    .line 195
    if-eqz p0, :cond_2

    array-length v0, p0

    const/4 v2, 0x3

    if-lt v0, v2, :cond_2

    aget v0, p0, v1

    if-lt v0, v5, :cond_2

    aget v0, p0, v3

    if-lt v0, v5, :cond_2

    .line 196
    aget v0, p0, v1

    sput v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->outputHeight:I

    .line 197
    aget v0, p0, v3

    sput v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->outputWidth:I

    .line 198
    array-length v0, p0

    if-lt v0, p1, :cond_1

    aget p1, p0, v2

    if-lt p1, v1, :cond_1

    aget v1, p0, v2

    :cond_1
    sput v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->outputChannels:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 201
    :catchall_0
    move-exception p0

    :cond_2
    :goto_0
    nop

    .line 202
    return-void
.end method

.method static isAvailable()Z
    .locals 2

    .line 41
    sget-object v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 42
    :try_start_0
    sget-boolean v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->available:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->interpreter:Ljava/lang/Object;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    .line 43
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static mapAssetModel(Landroid/content/Context;Ljava/lang/String;)Ljava/nio/MappedByteBuffer;
    .locals 13

    .line 206
    const-string v1, "close"

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    .line 207
    if-nez p0, :cond_0

    return-object v2

    .line 208
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v3, "openFd"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const-class v5, Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 209
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 210
    if-nez p0, :cond_1

    return-object v2

    .line 212
    :cond_1
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    .line 213
    const-string v0, "getFileDescriptor"

    new-array v3, v6, [Ljava/lang/Class;

    invoke-virtual {p1, v0, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/FileDescriptor;

    .line 214
    const-string v3, "getStartOffset"

    new-array v4, v6, [Ljava/lang/Class;

    invoke-virtual {p1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v6, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    .line 215
    const-string v3, "getDeclaredLength"

    new-array v4, v6, [Ljava/lang/Class;

    invoke-virtual {p1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v3, v6, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    .line 216
    if-eqz v0, :cond_3

    const-wide/16 v3, 0x0

    cmp-long p1, v11, v3

    if-gtz p1, :cond_2

    goto :goto_2

    .line 217
    :cond_2
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 218
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v7

    .line 219
    sget-object v8, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    invoke-virtual/range {v7 .. v12}, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 220
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 222
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    new-array v0, v6, [Ljava/lang/Class;

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v6, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 219
    :goto_0
    return-object v3

    .line 217
    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_5
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object p1, v0

    :try_start_6
    invoke-virtual {v3, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 222
    :cond_3
    :goto_2
    :try_start_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    new-array v0, v6, [Ljava/lang/Class;

    invoke-virtual {p1, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v6, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    .line 216
    :goto_3
    return-object v2

    .line 222
    :catchall_4
    move-exception v0

    move-object p1, v0

    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v3, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v6, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v0

    .line 223
    :goto_4
    :try_start_9
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 224
    :catchall_6
    move-exception v0

    .line 225
    return-object v2
.end method

.method static release()V
    .locals 2

    .line 230
    sget-object v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 231
    :try_start_0
    invoke-static {}, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->releaseLocked()V

    .line 232
    const/4 v1, 0x0

    sput-boolean v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->initialized:Z

    .line 233
    monitor-exit v0

    .line 234
    return-void

    .line 233
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static releaseLocked()V
    .locals 6

    .line 237
    const/4 v0, 0x0

    sput-boolean v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->available:Z

    .line 238
    sput-boolean v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->lastUsedGpuDelegate:Z

    .line 239
    sget-object v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->interpreter:Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "close"

    if-eqz v1, :cond_0

    .line 240
    :try_start_0
    sget-object v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->interpreter:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sget-object v4, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->interpreter:Ljava/lang/Object;

    new-array v5, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 241
    :goto_0
    sput-object v2, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->interpreter:Ljava/lang/Object;

    .line 243
    :cond_0
    sget-object v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->gpuDelegate:Ljava/lang/Object;

    if-eqz v1, :cond_1

    .line 244
    :try_start_1
    sget-object v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->gpuDelegate:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-array v4, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sget-object v3, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->gpuDelegate:Ljava/lang/Object;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 245
    :goto_1
    sput-object v2, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->gpuDelegate:Ljava/lang/Object;

    .line 247
    :cond_1
    return-void
.end method

.method static segmentSubjectMatte(Landroid/content/Context;[III)[B
    .locals 23

    .line 57
    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    if-eqz p0, :cond_11

    if-eqz v0, :cond_11

    const/4 v4, 0x2

    if-lt v1, v4, :cond_11

    if-lt v2, v4, :cond_11

    array-length v5, v0

    mul-int v6, v1, v2

    if-ge v5, v6, :cond_0

    const/16 v16, 0x0

    goto/16 :goto_b

    .line 60
    :cond_0
    sget-object v5, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->LOCK:Ljava/lang/Object;

    monitor-enter v5

    .line 61
    :try_start_0
    sget-boolean v7, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->initialized:Z

    if-nez v7, :cond_1

    .line 62
    invoke-static/range {p0 .. p0}, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->initLocked(Landroid/content/Context;)V

    .line 64
    :cond_1
    sget-boolean v7, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->available:Z

    if-eqz v7, :cond_10

    sget-object v7, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->interpreter:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v7, :cond_2

    const/16 v16, 0x0

    goto/16 :goto_a

    .line 68
    :cond_2
    :try_start_1
    sget v7, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->inputWidth:I

    .line 69
    sget v8, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->inputHeight:I

    .line 70
    sget v9, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->outputWidth:I

    .line 71
    sget v10, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->outputHeight:I

    .line 72
    sget v11, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->outputChannels:I

    .line 73
    mul-int v12, v7, v8

    mul-int/lit8 v12, v12, 0x3

    mul-int/lit8 v12, v12, 0x4

    invoke-static {v12}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v12

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 74
    const/4 v14, 0x0

    :goto_0
    if-ge v14, v8, :cond_4

    .line 75
    const/16 v16, 0x0

    add-int/lit8 v3, v2, -0x1

    mul-int v17, v14, v2

    const/16 p0, 0x0

    :try_start_2
    div-int v13, v17, v8

    invoke-static {v3, v13}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 76
    mul-int/2addr v3, v1

    .line 77
    move/from16 v13, p0

    :goto_1
    if-ge v13, v7, :cond_3

    .line 78
    add-int/lit8 v4, v1, -0x1

    mul-int v18, v13, v1

    div-int v15, v18, v7

    invoke-static {v4, v15}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 79
    add-int/2addr v4, v3

    aget v4, v0, v4

    .line 80
    ushr-int/lit8 v15, v4, 0x10

    const/16 v0, 0xff

    and-int/2addr v15, v0

    int-to-float v15, v15

    const v18, 0x3b808081

    mul-float v15, v15, v18

    invoke-virtual {v12, v15}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 81
    ushr-int/lit8 v15, v4, 0x8

    and-int/2addr v15, v0

    int-to-float v0, v15

    mul-float v0, v0, v18

    invoke-virtual {v12, v0}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 82
    and-int/lit16 v0, v4, 0xff

    int-to-float v0, v0

    mul-float v0, v0, v18

    invoke-virtual {v12, v0}, Ljava/nio/ByteBuffer;->putFloat(F)Ljava/nio/ByteBuffer;

    .line 77
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p1

    const/4 v4, 0x2

    goto :goto_1

    .line 74
    :cond_3
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v0, p1

    const/4 v4, 0x2

    goto :goto_0

    .line 85
    :cond_4
    const/16 p0, 0x0

    const/16 v16, 0x0

    invoke-virtual {v12}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/ByteBuffer;

    .line 87
    mul-int v0, v9, v10

    mul-int v3, v0, v11

    mul-int/lit8 v3, v3, 0x4

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 88
    sget-object v4, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->interpreter:Ljava/lang/Object;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v7, "run"

    const/4 v8, 0x2

    new-array v13, v8, [Ljava/lang/Class;

    const-class v8, Ljava/lang/Object;

    aput-object v8, v13, p0

    const-class v8, Ljava/lang/Object;

    const/4 v14, 0x1

    aput-object v8, v13, v14

    invoke-virtual {v4, v7, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 89
    sget-object v7, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->interpreter:Ljava/lang/Object;

    filled-new-array {v12, v3}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/ByteBuffer;

    .line 92
    new-array v4, v0, [F

    .line 93
    nop

    .line 94
    nop

    .line 95
    move/from16 v7, p0

    move v8, v7

    move v12, v8

    :goto_2
    if-ge v7, v0, :cond_b

    .line 97
    move/from16 p1, v14

    const/high16 v14, 0x41800000    # 16.0f

    const/16 v18, 0x0

    const/high16 v13, -0x3e800000    # -16.0f

    const-wide/high16 v19, 0x3ff0000000000000L    # 1.0

    const/4 v15, 0x2

    const/high16 v21, 0x3f800000    # 1.0f

    if-lt v11, v15, :cond_6

    .line 98
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v17

    .line 99
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v22

    .line 100
    nop

    :goto_3
    if-ge v15, v11, :cond_5

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getFloat()F

    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    .line 101
    :cond_5
    sub-float v15, v22, v17

    .line 102
    invoke-static {v14, v15}, Ljava/lang/Math;->min(FF)F

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    neg-float v13, v13

    float-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    add-double v13, v13, v19

    div-double v13, v19, v13

    double-to-float v13, v13

    .line 103
    goto :goto_5

    .line 104
    :cond_6
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->getFloat()F

    move-result v15

    .line 105
    cmpl-float v17, v15, v18

    if-ltz v17, :cond_7

    cmpg-float v17, v15, v21

    if-gtz v17, :cond_7

    .line 106
    move v13, v15

    goto :goto_4

    .line 107
    :cond_7
    invoke-static {v14, v15}, Ljava/lang/Math;->min(FF)F

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    neg-float v13, v13

    float-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    add-double v13, v13, v19

    div-double v13, v19, v13

    double-to-float v13, v13

    :goto_4
    nop

    .line 109
    :goto_5
    invoke-static {v13}, Ljava/lang/Float;->isFinite(F)Z

    move-result v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v14, :cond_8

    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return-object v16

    .line 110
    :cond_8
    move/from16 v14, v21

    :try_start_4
    invoke-static {v14, v13}, Ljava/lang/Math;->min(FF)F

    move-result v13

    move/from16 v14, v18

    invoke-static {v14, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 111
    aput v13, v4, v7

    .line 112
    const v14, 0x3f266666    # 0.65f

    cmpl-float v14, v13, v14

    if-lez v14, :cond_9

    move/from16 v8, p1

    .line 113
    :cond_9
    const v14, 0x3eb33333    # 0.35f

    cmpg-float v13, v13, v14

    if-gez v13, :cond_a

    move/from16 v12, p1

    .line 95
    :cond_a
    add-int/lit8 v7, v7, 0x1

    move/from16 v14, p1

    goto/16 :goto_2

    .line 115
    :cond_b
    move/from16 p1, v14

    if-eqz v8, :cond_f

    if-nez v12, :cond_c

    goto/16 :goto_8

    .line 119
    :cond_c
    new-array v0, v6, [B

    .line 120
    move/from16 v3, p0

    :goto_6
    if-ge v3, v2, :cond_e

    .line 121
    int-to-float v6, v3

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    int-to-float v8, v10

    mul-float/2addr v6, v8

    int-to-float v8, v2

    div-float/2addr v6, v8

    sub-float/2addr v6, v7

    .line 122
    add-int/lit8 v8, v10, -0x1

    float-to-double v11, v6

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v11, v11

    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    move/from16 v12, p0

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    .line 123
    add-int/lit8 v12, v11, 0x1

    invoke-static {v8, v12}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 124
    int-to-float v12, v11

    sub-float/2addr v6, v12

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v14, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    const/4 v14, 0x0

    invoke-static {v14, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 125
    mul-int v12, v3, v1

    .line 126
    const/4 v13, 0x0

    :goto_7
    if-ge v13, v1, :cond_d

    .line 127
    int-to-float v14, v13

    add-float/2addr v14, v7

    int-to-float v15, v9

    mul-float/2addr v14, v15

    int-to-float v15, v1

    div-float/2addr v14, v15

    sub-float/2addr v14, v7

    .line 128
    add-int/lit8 v15, v9, -0x1

    move/from16 v19, v8

    float-to-double v7, v14

    invoke-static {v7, v8}, Ljava/lang/Math;->floor(D)D

    move-result-wide v7

    double-to-int v7, v7

    invoke-static {v15, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/4 v8, 0x0

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 129
    add-int/lit8 v8, v7, 0x1

    invoke-static {v15, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    .line 130
    int-to-float v15, v7

    sub-float/2addr v14, v15

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v15, v14}, Ljava/lang/Math;->min(FF)F

    move-result v14

    move/from16 v21, v15

    const/4 v15, 0x0

    invoke-static {v15, v14}, Ljava/lang/Math;->max(FF)F

    move-result v14

    .line 131
    mul-int v18, v11, v9

    add-int v20, v18, v7

    aget v20, v4, v20

    sub-float v22, v21, v14

    mul-float v20, v20, v22

    add-int v18, v18, v8

    aget v18, v4, v18

    mul-float v18, v18, v14

    add-float v20, v20, v18

    .line 132
    mul-int v18, v19, v9

    add-int v7, v18, v7

    aget v7, v4, v7

    mul-float v7, v7, v22

    add-int v18, v18, v8

    aget v8, v4, v18

    mul-float/2addr v8, v14

    add-float/2addr v7, v8

    .line 133
    const/high16 v21, 0x3f800000    # 1.0f

    sub-float v8, v21, v6

    mul-float v20, v20, v8

    mul-float/2addr v7, v6

    add-float v20, v20, v7

    .line 134
    add-int v7, v12, v13

    const/high16 v8, 0x437f0000    # 255.0f

    mul-float v20, v20, v8

    invoke-static/range {v20 .. v20}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/16 v14, 0xff

    invoke-static {v14, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v14, 0x0

    invoke-static {v14, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, v0, v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 126
    add-int/lit8 v13, v13, 0x1

    move/from16 v8, v19

    const/high16 v7, 0x3f000000    # 0.5f

    goto :goto_7

    .line 120
    :cond_d
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/high16 v21, 0x3f800000    # 1.0f

    add-int/lit8 v3, v3, 0x1

    move/from16 p0, v14

    goto/16 :goto_6

    .line 137
    :cond_e
    :try_start_5
    monitor-exit v5

    return-object v0

    .line 116
    :cond_f
    :goto_8
    monitor-exit v5

    return-object v16

    .line 138
    :catchall_0
    move-exception v0

    goto :goto_9

    :catchall_1
    move-exception v0

    const/16 v16, 0x0

    .line 139
    :goto_9
    monitor-exit v5

    return-object v16

    .line 64
    :cond_10
    const/16 v16, 0x0

    .line 65
    :goto_a
    monitor-exit v5

    return-object v16

    .line 141
    :catchall_2
    move-exception v0

    monitor-exit v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw v0

    .line 57
    :cond_11
    const/16 v16, 0x0

    .line 58
    :goto_b
    return-object v16
.end method

.method static usedGpuDelegate()Z
    .locals 2

    .line 47
    sget-object v0, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 48
    :try_start_0
    sget-boolean v1, Lcom/motorola/camera/custom/SubjectMaskSegmenter;->lastUsedGpuDelegate:Z

    monitor-exit v0

    return v1

    .line 49
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
