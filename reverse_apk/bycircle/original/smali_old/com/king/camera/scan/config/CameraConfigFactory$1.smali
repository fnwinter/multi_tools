.class Lcom/king/camera/scan/config/CameraConfigFactory$1;
.super Lcom/king/camera/scan/config/AdaptiveCameraConfig;
.source "CameraConfigFactory.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/king/camera/scan/config/CameraConfigFactory;->createDefaultCameraConfig(Landroid/content/Context;I)Lcom/king/camera/scan/config/CameraConfig;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$lensFacing:I

.method constructor <init>(Landroid/content/Context;I)V
  .registers 3
  .line 30
    iput p2, p0, Lcom/king/camera/scan/config/CameraConfigFactory$1;->val$lensFacing:I
    invoke-direct { p0, p1 }, Lcom/king/camera/scan/config/AdaptiveCameraConfig;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public options(Landroidx/camera/core/CameraSelector$Builder;)Landroidx/camera/core/CameraSelector;
  .registers 4
  .line 34
    iget v0, p0, Lcom/king/camera/scan/config/CameraConfigFactory$1;->val$lensFacing:I
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 35
    invoke-virtual { p1, v0 }, Landroidx/camera/core/CameraSelector$Builder;->requireLensFacing(I)Landroidx/camera/core/CameraSelector$Builder;
  :L0
  .line 37
    invoke-super { p0, p1 }, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->options(Landroidx/camera/core/CameraSelector$Builder;)Landroidx/camera/core/CameraSelector;
    move-result-object p1
    return-object p1
.end method
