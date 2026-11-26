.class final Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;
.super Ljava/lang/Object;
.source "CustomImagingBridge.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/motorola/camera/custom/CustomImagingBridge;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ZslRawUpgradeResult"
.end annotation


# instance fields
.field final acceptedFrames:I

.field final argb:[I

.field final displayP3:Z

.field final linearPeak:[F

.field final usedGpu:Z


# direct methods
.method constructor <init>([I[FIZZ)V
    .locals 0

    .line 1701
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1702
    iput-object p1, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->argb:[I

    .line 1703
    iput-object p2, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->linearPeak:[F

    .line 1704
    iput p3, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->acceptedFrames:I

    .line 1705
    iput-boolean p4, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->usedGpu:Z

    .line 1706
    iput-boolean p5, p0, Lcom/motorola/camera/custom/CustomImagingBridge$ZslRawUpgradeResult;->displayP3:Z

    .line 1707
    return-void
.end method
