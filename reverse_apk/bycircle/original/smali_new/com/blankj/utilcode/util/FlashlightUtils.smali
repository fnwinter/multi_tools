.class public final Lcom/blankj/utilcode/util/FlashlightUtils;
.super Ljava/lang/Object;
.source "FlashlightUtils.java"

.field private static mCamera:Landroid/hardware/Camera;

.field private static mSurfaceTexture:Landroid/graphics/SurfaceTexture;

.method private constructor <init>()V
  .registers 3
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 27
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static destroy()V
  .registers 1
  .line 83
    sget-object v0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
    if-nez v0, :L0
    return-void
  :L0
  .line 84
    invoke-virtual { v0 }, Landroid/hardware/Camera;->release()V
    const/4 v0, 0
  .line 85
    sput-object v0, Lcom/blankj/utilcode/util/FlashlightUtils;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;
  .line 86
    sput-object v0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
    return-void
.end method

.method private static init()Z
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  .line 90
    sget-object v0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
    const-string v1, "FlashlightUtils"
    const/4 v2, 0
    if-nez v0, :L3
  :L0
  .line 92
    invoke-static { v2 }, Landroid/hardware/Camera;->open(I)Landroid/hardware/Camera;
    move-result-object v0
    sput-object v0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
  .line 93
    new-instance v0, Landroid/graphics/SurfaceTexture;
    invoke-direct { v0, v2 }, Landroid/graphics/SurfaceTexture;-><init>(I)V
    sput-object v0, Lcom/blankj/utilcode/util/FlashlightUtils;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 95
    const-string v3, "init failed: "
    invoke-static { v1, v3, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    return v2
  :L3
  .line 99
    sget-object v0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
    if-nez v0, :L4
  .line 100
    const-string v0, "init failed."
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v2
  :L4
    const/4 v0, 1
    return v0
.end method

.method public static isFlashlightEnable()Z
  .registers 2
  .line 36
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
  .line 37
    invoke-virtual { v0 }, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const-string v1, "android.hardware.camera.flash"
  .line 38
    invoke-virtual { v0, v1 }, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public static isFlashlightOn()Z
  .registers 2
  .line 47
    invoke-static { }, Lcom/blankj/utilcode/util/FlashlightUtils;->init()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
  .line 48
    sget-object v0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
    invoke-virtual { v0 }, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;
    move-result-object v0
  .line 49
    const-string/jumbo v1, "torch"
    invoke-virtual { v0 }, Landroid/hardware/Camera$Parameters;->getFlashMode()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static setFlashlightStatus(Z)V
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L3
  .registers 4
  .line 58
    invoke-static { }, Lcom/blankj/utilcode/util/FlashlightUtils;->init()Z
    move-result v0
    if-nez v0, :L0
    goto :L5
  :L0
  .line 59
    sget-object v0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
    invoke-virtual { v0 }, Landroid/hardware/Camera;->getParameters()Landroid/hardware/Camera$Parameters;
    move-result-object v0
    if-eqz p0, :L4
  .line 61
    invoke-virtual { v0 }, Landroid/hardware/Camera$Parameters;->getFlashMode()Ljava/lang/String;
    move-result-object p0
    const-string/jumbo v1, "torch"
    invoke-virtual { v1, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L5
  :L1
  .line 63
    sget-object p0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
    sget-object v2, Lcom/blankj/utilcode/util/FlashlightUtils;->mSurfaceTexture:Landroid/graphics/SurfaceTexture;
    invoke-virtual { p0, v2 }, Landroid/hardware/Camera;->setPreviewTexture(Landroid/graphics/SurfaceTexture;)V
  .line 64
    sget-object p0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
    invoke-virtual { p0 }, Landroid/hardware/Camera;->startPreview()V
  .line 65
    invoke-virtual { v0, v1 }, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V
  .line 66
    sget-object p0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
    invoke-virtual { p0, v0 }, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V
  :L2
    return-void
  :L3
    move-exception p0
  .line 68
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    goto :L5
  :L4
  .line 72
    invoke-virtual { v0 }, Landroid/hardware/Camera$Parameters;->getFlashMode()Ljava/lang/String;
    move-result-object p0
    const-string v1, "off"
    invoke-virtual { v1, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L5
  .line 73
    invoke-virtual { v0, v1 }, Landroid/hardware/Camera$Parameters;->setFlashMode(Ljava/lang/String;)V
  .line 74
    sget-object p0, Lcom/blankj/utilcode/util/FlashlightUtils;->mCamera:Landroid/hardware/Camera;
    invoke-virtual { p0, v0 }, Landroid/hardware/Camera;->setParameters(Landroid/hardware/Camera$Parameters;)V
  :L5
    return-void
.end method
