.class public Lcom/king/camera/scan/BaseCameraScan;
.super Lcom/king/camera/scan/CameraScan;
.source "BaseCameraScan.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/king/camera/scan/CameraScan<",
    "TT;>;"
  }
.end annotation

.field private final static HOVER_TAP_SLOP:I = 20

.field private final static HOVER_TAP_TIMEOUT:I = 150

.field private final static ZOOM_STEP_SIZE:F = 0.1F

.field private flashlightView:Landroid/view/View;

.field private volatile isAnalyze:Z

.field private volatile isAnalyzeResult:Z

.field private volatile isAutoStopAnalyze:Z

.field private isClickTap:Z

.field private mAmbientLightManager:Lcom/king/camera/scan/manager/AmbientLightManager;

.field private mAnalyzer:Lcom/king/camera/scan/analyze/Analyzer;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/king/camera/scan/analyze/Analyzer<",
      "TT;>;"
    }
  .end annotation
.end field

.field private mBeepManager:Lcom/king/camera/scan/manager/BeepManager;

.field private mCamera:Landroidx/camera/core/Camera;

.field private mCameraConfig:Lcom/king/camera/scan/config/CameraConfig;

.field private mCameraProviderFuture:Lcom/google/common/util/concurrent/ListenableFuture;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/common/util/concurrent/ListenableFuture<",
      "Landroidx/camera/lifecycle/ProcessCameraProvider;",
      ">;"
    }
  .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mDownX:F

.field private mDownY:F

.field private mExecutorService:Ljava/util/concurrent/ExecutorService;

.field private mLastHoveTapTime:J

.field private final mLifecycleOwner:Landroidx/lifecycle/LifecycleOwner;

.field private mOnAnalyzeListener:Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener<",
      "TT;>;"
    }
  .end annotation
.end field

.field private mOnScanResultCallback:Lcom/king/camera/scan/CameraScan$OnScanResultCallback;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/king/camera/scan/CameraScan$OnScanResultCallback<",
      "TT;>;"
    }
  .end annotation
.end field

.field private final mPreviewView:Landroidx/camera/view/PreviewView;

.field private mResultLiveData:Landroidx/lifecycle/MutableLiveData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/lifecycle/MutableLiveData<",
      "Lcom/king/camera/scan/AnalyzeResult<",
      "TT;>;>;"
    }
  .end annotation
.end field

.field private mZoomGestureDetector:Lcom/king/camera/scan/internal/ZoomGestureDetector;

.method public constructor <init>(Landroid/content/Context;Landroidx/lifecycle/LifecycleOwner;Landroidx/camera/view/PreviewView;)V
  .registers 5
  .line 177
    invoke-direct { p0 }, Lcom/king/camera/scan/CameraScan;-><init>()V
    const/4 v0, 1
  .line 119
    iput-boolean v0, p0, Lcom/king/camera/scan/BaseCameraScan;->isAnalyze:Z
  .line 123
    iput-boolean v0, p0, Lcom/king/camera/scan/BaseCameraScan;->isAutoStopAnalyze:Z
  .line 178
    iput-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->mContext:Landroid/content/Context;
  .line 179
    iput-object p2, p0, Lcom/king/camera/scan/BaseCameraScan;->mLifecycleOwner:Landroidx/lifecycle/LifecycleOwner;
  .line 180
    iput-object p3, p0, Lcom/king/camera/scan/BaseCameraScan;->mPreviewView:Landroidx/camera/view/PreviewView;
  .line 181
    invoke-direct { p0 }, Lcom/king/camera/scan/BaseCameraScan;->initData()V
    return-void
.end method

.method public constructor <init>(Landroidx/activity/ComponentActivity;Landroidx/camera/view/PreviewView;)V
  .registers 3
  .line 170
    invoke-direct { p0, p1, p1, p2 }, Lcom/king/camera/scan/BaseCameraScan;-><init>(Landroid/content/Context;Landroidx/lifecycle/LifecycleOwner;Landroidx/camera/view/PreviewView;)V
    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/Fragment;Landroidx/camera/view/PreviewView;)V
  .registers 4
  .line 174
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p1 }, Landroidx/fragment/app/Fragment;->getViewLifecycleOwner()Landroidx/lifecycle/LifecycleOwner;
    move-result-object p1
    invoke-direct { p0, v0, p1, p2 }, Lcom/king/camera/scan/BaseCameraScan;-><init>(Landroid/content/Context;Landroidx/lifecycle/LifecycleOwner;Landroidx/camera/view/PreviewView;)V
    return-void
.end method

.method static synthetic access$000(Lcom/king/camera/scan/BaseCameraScan;)Landroidx/lifecycle/MutableLiveData;
  .registers 1
  .line 73
    iget-object p0, p0, Lcom/king/camera/scan/BaseCameraScan;->mResultLiveData:Landroidx/lifecycle/MutableLiveData;
    return-object p0
.end method

.method private distance(FFFF)F
  .registers 5
    sub-float/2addr p1, p3
    sub-float/2addr p2, p4
    mul-float/2addr p1, p1
    mul-float/2addr p2, p2
    add-float/2addr p1, p2
    float-to-double p1, p1
  .line 291
    invoke-static { p1, p2 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide p1
    double-to-float p1, p1
    return p1
.end method

.method private getZoomState()Landroidx/camera/core/ZoomState;
  .registers 2
  .line 537
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    if-eqz v0, :L0
  .line 538
    invoke-interface { v0 }, Landroidx/camera/core/Camera;->getCameraInfo()Landroidx/camera/core/CameraInfo;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/camera/core/CameraInfo;->getZoomState()Landroidx/lifecycle/LiveData;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/camera/core/ZoomState;
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method private declared-synchronized handleAnalyzeResult(Lcom/king/camera/scan/AnalyzeResult;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/king/camera/scan/AnalyzeResult<",
      "TT;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L5 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 4
    monitor-enter p0
  :L0
  .line 369
    iget-boolean v0, p0, Lcom/king/camera/scan/BaseCameraScan;->isAnalyzeResult:Z
    if-nez v0, :L6
    iget-boolean v0, p0, Lcom/king/camera/scan/BaseCameraScan;->isAnalyze:Z
    if-nez v0, :L1
    goto :L6
  :L1
    const/4 v0, 1
  .line 372
    iput-boolean v0, p0, Lcom/king/camera/scan/BaseCameraScan;->isAnalyzeResult:Z
  .line 373
    iget-boolean v0, p0, Lcom/king/camera/scan/BaseCameraScan;->isAutoStopAnalyze:Z
    const/4 v1, 0
    if-eqz v0, :L2
  .line 374
    iput-boolean v1, p0, Lcom/king/camera/scan/BaseCameraScan;->isAnalyze:Z
  :L2
  .line 376
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mBeepManager:Lcom/king/camera/scan/manager/BeepManager;
    if-eqz v0, :L3
  .line 377
    invoke-virtual { v0 }, Lcom/king/camera/scan/manager/BeepManager;->playBeepSoundAndVibrate()V
  :L3
  .line 379
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mOnScanResultCallback:Lcom/king/camera/scan/CameraScan$OnScanResultCallback;
    if-eqz v0, :L4
  .line 380
    invoke-interface { v0, p1 }, Lcom/king/camera/scan/CameraScan$OnScanResultCallback;->onScanResultCallback(Lcom/king/camera/scan/AnalyzeResult;)V
  :L4
  .line 382
    iput-boolean v1, p0, Lcom/king/camera/scan/BaseCameraScan;->isAnalyzeResult:Z
  :L5
  .line 383
    monitor-exit p0
    return-void
  :L6
  .line 370
    monitor-exit p0
    return-void
  :L7
    move-exception p1
  :L8
    monitor-exit p0
  :L9
    throw p1
.end method

.method private handlePreviewViewClickTap(Landroid/view/MotionEvent;)V
  .registers 6
  .line 258
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L5
  .line 259
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-eqz v0, :L4
    if-eq v0, v1, :L3
    const/4 v2, 2
    if-eq v0, v2, :L0
    goto :L5
  :L0
  .line 267
    iget v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mDownX:F
    iget v2, p0, Lcom/king/camera/scan/BaseCameraScan;->mDownY:F
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    invoke-direct { p0, v0, v2, v3, p1 }, Lcom/king/camera/scan/BaseCameraScan;->distance(FFFF)F
    move-result p1
    const/high16 v0, 16800
    cmpg-float p1, p1, v0
    if-gez p1, :L1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    iput-boolean v1, p0, Lcom/king/camera/scan/BaseCameraScan;->isClickTap:Z
    return-void
  :L3
  .line 270
    iget-boolean v0, p0, Lcom/king/camera/scan/BaseCameraScan;->isClickTap:Z
    if-eqz v0, :L5
    iget-wide v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mLastHoveTapTime:J
    const-wide/16 v2, 150
    add-long/2addr v0, v2
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    cmp-long v0, v0, v2
    if-lez v0, :L5
  .line 272
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    invoke-direct { p0, v0, p1 }, Lcom/king/camera/scan/BaseCameraScan;->startFocusAndMetering(FF)V
    return-void
  :L4
  .line 261
    iput-boolean v1, p0, Lcom/king/camera/scan/BaseCameraScan;->isClickTap:Z
  .line 262
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mDownX:F
  .line 263
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    iput p1, p0, Lcom/king/camera/scan/BaseCameraScan;->mDownY:F
  .line 264
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mLastHoveTapTime:J
  :L5
    return-void
.end method

.method private initData()V
  .registers 4
  .line 189
    invoke-static { }, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mExecutorService:Ljava/util/concurrent/ExecutorService;
  .line 190
    new-instance v0, Landroidx/lifecycle/MutableLiveData;
    invoke-direct { v0 }, Landroidx/lifecycle/MutableLiveData;-><init>()V
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mResultLiveData:Landroidx/lifecycle/MutableLiveData;
  .line 191
    iget-object v1, p0, Lcom/king/camera/scan/BaseCameraScan;->mLifecycleOwner:Landroidx/lifecycle/LifecycleOwner;
    new-instance v2, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda1;
    invoke-direct { v2, p0 }, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda1;-><init>(Lcom/king/camera/scan/BaseCameraScan;)V
    invoke-virtual { v0, v1, v2 }, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V
  .line 199
    new-instance v0, Lcom/king/camera/scan/BaseCameraScan$1;
    invoke-direct { v0, p0 }, Lcom/king/camera/scan/BaseCameraScan$1;-><init>(Lcom/king/camera/scan/BaseCameraScan;)V
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mOnAnalyzeListener:Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener;
  .line 211
    new-instance v0, Lcom/king/camera/scan/internal/ZoomGestureDetector;
    iget-object v1, p0, Lcom/king/camera/scan/BaseCameraScan;->mContext:Landroid/content/Context;
    new-instance v2, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda2;
    invoke-direct { v2, p0 }, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda2;-><init>(Lcom/king/camera/scan/BaseCameraScan;)V
    invoke-direct { v0, v1, v2 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;-><init>(Landroid/content/Context;Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;)V
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mZoomGestureDetector:Lcom/king/camera/scan/internal/ZoomGestureDetector;
  .line 226
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mPreviewView:Landroidx/camera/view/PreviewView;
    new-instance v1, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda3;-><init>(Lcom/king/camera/scan/BaseCameraScan;)V
    invoke-virtual { v0, v1 }, Landroidx/camera/view/PreviewView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 234
    new-instance v0, Lcom/king/camera/scan/manager/BeepManager;
    iget-object v1, p0, Lcom/king/camera/scan/BaseCameraScan;->mContext:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/king/camera/scan/manager/BeepManager;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mBeepManager:Lcom/king/camera/scan/manager/BeepManager;
  .line 235
    new-instance v0, Lcom/king/camera/scan/manager/AmbientLightManager;
    iget-object v1, p0, Lcom/king/camera/scan/BaseCameraScan;->mContext:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/king/camera/scan/manager/AmbientLightManager;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mAmbientLightManager:Lcom/king/camera/scan/manager/AmbientLightManager;
  .line 236
    invoke-virtual { v0 }, Lcom/king/camera/scan/manager/AmbientLightManager;->register()V
  .line 237
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mAmbientLightManager:Lcom/king/camera/scan/manager/AmbientLightManager;
    new-instance v1, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda4;-><init>(Lcom/king/camera/scan/BaseCameraScan;)V
    invoke-virtual { v0, v1 }, Lcom/king/camera/scan/manager/AmbientLightManager;->setOnLightSensorEventListener(Lcom/king/camera/scan/manager/AmbientLightManager$OnLightSensorEventListener;)V
    return-void
.end method

.method private startFocusAndMetering(FF)V
  .registers 5
  .line 301
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    if-eqz v0, :L0
  .line 302
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mPreviewView:Landroidx/camera/view/PreviewView;
    invoke-virtual { v0 }, Landroidx/camera/view/PreviewView;->getMeteringPointFactory()Landroidx/camera/core/MeteringPointFactory;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Landroidx/camera/core/MeteringPointFactory;->createPoint(FF)Landroidx/camera/core/MeteringPoint;
    move-result-object v0
  .line 303
    new-instance v1, Landroidx/camera/core/FocusMeteringAction$Builder;
    invoke-direct { v1, v0 }, Landroidx/camera/core/FocusMeteringAction$Builder;-><init>(Landroidx/camera/core/MeteringPoint;)V
    invoke-virtual { v1 }, Landroidx/camera/core/FocusMeteringAction$Builder;->build()Landroidx/camera/core/FocusMeteringAction;
    move-result-object v0
  .line 304
    iget-object v1, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    invoke-interface { v1 }, Landroidx/camera/core/Camera;->getCameraInfo()Landroidx/camera/core/CameraInfo;
    move-result-object v1
    invoke-interface { v1, v0 }, Landroidx/camera/core/CameraInfo;->isFocusMeteringSupported(Landroidx/camera/core/FocusMeteringAction;)Z
    move-result v1
    if-eqz v1, :L0
  .line 305
    iget-object v1, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    invoke-interface { v1 }, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;
    move-result-object v1
    invoke-interface { v1, v0 }, Landroidx/camera/core/CameraControl;->startFocusAndMetering(Landroidx/camera/core/FocusMeteringAction;)Lcom/google/common/util/concurrent/ListenableFuture;
  .line 306
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    invoke-static { p2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p2
    filled-new-array { p1, p2 }, [Ljava/lang/Object;
    move-result-object p1
    const-string p2, "startFocusAndMetering: %f, %f"
    invoke-static { p2, p1 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
  :L0
    return-void
.end method

.method public bindFlashlightView(Landroid/view/View;)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      ")",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 561
    iput-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->flashlightView:Landroid/view/View;
  .line 562
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mAmbientLightManager:Lcom/king/camera/scan/manager/AmbientLightManager;
    if-eqz v0, :L2
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 563
    invoke-virtual { v0, p1 }, Lcom/king/camera/scan/manager/AmbientLightManager;->setLightSensorEnabled(Z)V
  :L2
    return-object p0
.end method

.method public enableTorch(Z)V
  .registers 3
  .line 480
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScan;->hasFlashUnit()Z
    move-result v0
    if-eqz v0, :L0
  .line 481
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    invoke-interface { v0 }, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;
    move-result-object v0
    invoke-interface { v0, p1 }, Landroidx/camera/core/CameraControl;->enableTorch(Z)Lcom/google/common/util/concurrent/ListenableFuture;
  :L0
    return-void
.end method

.method public getCamera()Landroidx/camera/core/Camera;
  .registers 2
  .line 527
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    return-object v0
.end method

.method public hasFlashUnit()Z
  .registers 3
  .line 496
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    if-eqz v0, :L0
  .line 497
    invoke-interface { v0 }, Landroidx/camera/core/Camera;->getCameraInfo()Landroidx/camera/core/CameraInfo;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/camera/core/CameraInfo;->hasFlashUnit()Z
    move-result v0
    return v0
  :L0
  .line 499
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mContext:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    const-string v1, "android.hardware.camera.flash"
    invoke-virtual { v0, v1 }, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public isTorchEnabled()Z
  .registers 4
  .line 487
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 488
    invoke-interface { v0 }, Landroidx/camera/core/Camera;->getCameraInfo()Landroidx/camera/core/CameraInfo;
    move-result-object v0
    invoke-interface { v0 }, Landroidx/camera/core/CameraInfo;->getTorchState()Landroidx/lifecycle/LiveData;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    if-eqz v0, :L0
  .line 489
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/4 v2, 1
    if-ne v0, v2, :L0
    return v2
  :L0
    return v1
.end method

.method synthetic lambda$initData$0$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScan(Lcom/king/camera/scan/AnalyzeResult;)V
  .registers 2
  .line 0
    if-eqz p1, :L0
  .line 193
    invoke-direct { p0, p1 }, Lcom/king/camera/scan/BaseCameraScan;->handleAnalyzeResult(Lcom/king/camera/scan/AnalyzeResult;)V
    return-void
  :L0
  .line 194
    iget-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->mOnScanResultCallback:Lcom/king/camera/scan/CameraScan$OnScanResultCallback;
    if-eqz p1, :L1
  .line 195
    invoke-interface { p1 }, Lcom/king/camera/scan/CameraScan$OnScanResultCallback;->onScanResultFailure()V
  :L1
    return-void
.end method

.method synthetic lambda$initData$1$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScan(Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;)Z
  .registers 3
  .line 213
    instance-of v0, p1, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;
    if-eqz v0, :L0
  .line 214
    check-cast p1, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;
  .line 215
    invoke-virtual { p1 }, Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent$Move;->getIncrementalScaleFactor()F
    move-result p1
  .line 217
    invoke-direct { p0 }, Lcom/king/camera/scan/BaseCameraScan;->getZoomState()Landroidx/camera/core/ZoomState;
    move-result-object v0
    if-eqz v0, :L0
  .line 219
    invoke-interface { v0 }, Landroidx/camera/core/ZoomState;->getZoomRatio()F
    move-result v0
    mul-float/2addr v0, p1
  .line 220
    invoke-virtual { p0, v0 }, Lcom/king/camera/scan/BaseCameraScan;->zoomTo(F)V
  :L0
    const/4 p1, 1
    return p1
.end method

.method synthetic lambda$initData$2$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScan(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 3
  .line 227
    invoke-direct { p0, p2 }, Lcom/king/camera/scan/BaseCameraScan;->handlePreviewViewClickTap(Landroid/view/MotionEvent;)V
  .line 228
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScan;->isNeedTouchZoom()Z
    move-result p1
    if-eqz p1, :L0
  .line 229
    iget-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->mZoomGestureDetector:Lcom/king/camera/scan/internal/ZoomGestureDetector;
    invoke-virtual { p1, p2 }, Lcom/king/camera/scan/internal/ZoomGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method synthetic lambda$initData$3$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScan(ZF)V
  .registers 4
  .line 238
    iget-object p2, p0, Lcom/king/camera/scan/BaseCameraScan;->flashlightView:Landroid/view/View;
    if-eqz p2, :L1
    const/4 v0, 0
    if-eqz p1, :L0
  .line 240
    invoke-virtual { p2 }, Landroid/view/View;->getVisibility()I
    move-result p1
    if-eqz p1, :L1
  .line 241
    iget-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->flashlightView:Landroid/view/View;
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
  .line 242
    iget-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->flashlightView:Landroid/view/View;
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScan;->isTorchEnabled()Z
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setSelected(Z)V
    return-void
  :L0
  .line 244
    invoke-virtual { p2 }, Landroid/view/View;->getVisibility()I
    move-result p1
    if-nez p1, :L1
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScan;->isTorchEnabled()Z
    move-result p1
    if-nez p1, :L1
  .line 245
    iget-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->flashlightView:Landroid/view/View;
    const/4 p2, 4
    invoke-virtual { p1, p2 }, Landroid/view/View;->setVisibility(I)V
  .line 246
    iget-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->flashlightView:Landroid/view/View;
    invoke-virtual { p1, v0 }, Landroid/view/View;->setSelected(Z)V
  :L1
    return-void
.end method

.method synthetic lambda$startCamera$4$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScan(Landroidx/camera/core/ImageProxy;)V
  .registers 4
  .line 338
    iget-boolean v0, p0, Lcom/king/camera/scan/BaseCameraScan;->isAnalyze:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/king/camera/scan/BaseCameraScan;->isAnalyzeResult:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mAnalyzer:Lcom/king/camera/scan/analyze/Analyzer;
    if-eqz v0, :L0
  .line 339
    iget-object v1, p0, Lcom/king/camera/scan/BaseCameraScan;->mOnAnalyzeListener:Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener;
    invoke-interface { v0, p1, v1 }, Lcom/king/camera/scan/analyze/Analyzer;->analyze(Landroidx/camera/core/ImageProxy;Lcom/king/camera/scan/analyze/Analyzer$OnAnalyzeListener;)V
  :L0
  .line 341
    invoke-interface { p1 }, Landroidx/camera/core/ImageProxy;->close()V
    return-void
.end method

.method synthetic lambda$startCamera$5$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScan()V
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 11
  .line 0
    const-string v0, "ImageAnalysis resolution: "
    const-string v1, "Preview resolution: "
  :L0
  .line 328
    iget-object v2, p0, Lcom/king/camera/scan/BaseCameraScan;->mCameraConfig:Lcom/king/camera/scan/config/CameraConfig;
    new-instance v3, Landroidx/camera/core/CameraSelector$Builder;
    invoke-direct { v3 }, Landroidx/camera/core/CameraSelector$Builder;-><init>()V
    invoke-virtual { v2, v3 }, Lcom/king/camera/scan/config/CameraConfig;->options(Landroidx/camera/core/CameraSelector$Builder;)Landroidx/camera/core/CameraSelector;
    move-result-object v2
  .line 330
    iget-object v3, p0, Lcom/king/camera/scan/BaseCameraScan;->mCameraConfig:Lcom/king/camera/scan/config/CameraConfig;
    new-instance v4, Landroidx/camera/core/Preview$Builder;
    invoke-direct { v4 }, Landroidx/camera/core/Preview$Builder;-><init>()V
    invoke-virtual { v3, v4 }, Lcom/king/camera/scan/config/CameraConfig;->options(Landroidx/camera/core/Preview$Builder;)Landroidx/camera/core/Preview;
    move-result-object v3
  .line 332
    iget-object v4, p0, Lcom/king/camera/scan/BaseCameraScan;->mPreviewView:Landroidx/camera/view/PreviewView;
    invoke-virtual { v4 }, Landroidx/camera/view/PreviewView;->getSurfaceProvider()Landroidx/camera/core/Preview$SurfaceProvider;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroidx/camera/core/Preview;->setSurfaceProvider(Landroidx/camera/core/Preview$SurfaceProvider;)V
  .line 334
    iget-object v4, p0, Lcom/king/camera/scan/BaseCameraScan;->mCameraConfig:Lcom/king/camera/scan/config/CameraConfig;
    new-instance v5, Landroidx/camera/core/ImageAnalysis$Builder;
    invoke-direct { v5 }, Landroidx/camera/core/ImageAnalysis$Builder;-><init>()V
    const/4 v6, 1
  .line 335
    invoke-virtual { v5, v6 }, Landroidx/camera/core/ImageAnalysis$Builder;->setOutputImageFormat(I)Landroidx/camera/core/ImageAnalysis$Builder;
    move-result-object v5
    const/4 v7, 0
  .line 336
    invoke-virtual { v5, v7 }, Landroidx/camera/core/ImageAnalysis$Builder;->setBackpressureStrategy(I)Landroidx/camera/core/ImageAnalysis$Builder;
    move-result-object v5
  .line 334
    invoke-virtual { v4, v5 }, Lcom/king/camera/scan/config/CameraConfig;->options(Landroidx/camera/core/ImageAnalysis$Builder;)Landroidx/camera/core/ImageAnalysis;
    move-result-object v4
  .line 337
    iget-object v5, p0, Lcom/king/camera/scan/BaseCameraScan;->mExecutorService:Ljava/util/concurrent/ExecutorService;
    new-instance v8, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda5;
    invoke-direct { v8, p0 }, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda5;-><init>(Lcom/king/camera/scan/BaseCameraScan;)V
    invoke-virtual { v4, v5, v8 }, Landroidx/camera/core/ImageAnalysis;->setAnalyzer(Ljava/util/concurrent/Executor;Landroidx/camera/core/ImageAnalysis$Analyzer;)V
  .line 343
    iget-object v5, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    if-eqz v5, :L1
  .line 344
    iget-object v5, p0, Lcom/king/camera/scan/BaseCameraScan;->mCameraProviderFuture:Lcom/google/common/util/concurrent/ListenableFuture;
    invoke-interface { v5 }, Lcom/google/common/util/concurrent/ListenableFuture;->get()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroidx/camera/lifecycle/ProcessCameraProvider;
    invoke-virtual { v5 }, Landroidx/camera/lifecycle/ProcessCameraProvider;->unbindAll()V
  :L1
  .line 347
    iget-object v5, p0, Lcom/king/camera/scan/BaseCameraScan;->mCameraProviderFuture:Lcom/google/common/util/concurrent/ListenableFuture;
    invoke-interface { v5 }, Lcom/google/common/util/concurrent/ListenableFuture;->get()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroidx/camera/lifecycle/ProcessCameraProvider;
    iget-object v8, p0, Lcom/king/camera/scan/BaseCameraScan;->mLifecycleOwner:Landroidx/lifecycle/LifecycleOwner;
    const/4 v9, 2
    new-array v9, v9, [Landroidx/camera/core/UseCase;
    aput-object v3, v9, v7
    aput-object v4, v9, v6
    invoke-virtual { v5, v8, v2, v9 }, Landroidx/camera/lifecycle/ProcessCameraProvider;->bindToLifecycle(Landroidx/lifecycle/LifecycleOwner;Landroidx/camera/core/CameraSelector;[Landroidx/camera/core/UseCase;)Landroidx/camera/core/Camera;
    move-result-object v2
    iput-object v2, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
  .line 348
    invoke-virtual { v3 }, Landroidx/camera/core/Preview;->getResolutionInfo()Landroidx/camera/core/ResolutionInfo;
    move-result-object v2
    if-eqz v2, :L2
  .line 350
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2 }, Landroidx/camera/core/ResolutionInfo;->getResolution()Landroid/util/Size;
    move-result-object v1
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-array v2, v7, [Ljava/lang/Object;
    invoke-static { v1, v2 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
  :L2
  .line 352
    invoke-virtual { v4 }, Landroidx/camera/core/ImageAnalysis;->getResolutionInfo()Landroidx/camera/core/ResolutionInfo;
    move-result-object v1
    if-eqz v1, :L5
  .line 354
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1 }, Landroidx/camera/core/ResolutionInfo;->getResolution()Landroid/util/Size;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    new-array v1, v7, [Ljava/lang/Object;
    invoke-static { v0, v1 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
  :L3
    return-void
  :L4
    move-exception v0
  .line 357
    invoke-static { v0 }, Lcom/king/logx/LogX;->e(Ljava/lang/Throwable;)V
  :L5
    return-void
.end method

.method public lineZoomIn()V
  .registers 3
  .line 451
    invoke-direct { p0 }, Lcom/king/camera/scan/BaseCameraScan;->getZoomState()Landroidx/camera/core/ZoomState;
    move-result-object v0
    if-eqz v0, :L0
  .line 453
    invoke-interface { v0 }, Landroidx/camera/core/ZoomState;->getLinearZoom()F
    move-result v0
    const v1, 1036831949
    add-float/2addr v0, v1
    const/high16 v1, 16256
    cmpg-float v1, v0, v1
    if-gtz v1, :L0
  .line 455
    iget-object v1, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    invoke-interface { v1 }, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;
    move-result-object v1
    invoke-interface { v1, v0 }, Landroidx/camera/core/CameraControl;->setLinearZoom(F)Lcom/google/common/util/concurrent/ListenableFuture;
  :L0
    return-void
.end method

.method public lineZoomOut()V
  .registers 3
  .line 462
    invoke-direct { p0 }, Lcom/king/camera/scan/BaseCameraScan;->getZoomState()Landroidx/camera/core/ZoomState;
    move-result-object v0
    if-eqz v0, :L0
  .line 464
    invoke-interface { v0 }, Landroidx/camera/core/ZoomState;->getLinearZoom()F
    move-result v0
    const v1, 1036831949
    sub-float/2addr v0, v1
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-ltz v1, :L0
  .line 466
    iget-object v1, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    invoke-interface { v1 }, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;
    move-result-object v1
    invoke-interface { v1, v0 }, Landroidx/camera/core/CameraControl;->setLinearZoom(F)Lcom/google/common/util/concurrent/ListenableFuture;
  :L0
    return-void
.end method

.method public lineZoomTo(F)V
  .registers 3
  .line 473
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    if-eqz v0, :L0
  .line 474
    invoke-interface { v0 }, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;
    move-result-object v0
    invoke-interface { v0, p1 }, Landroidx/camera/core/CameraControl;->setLinearZoom(F)Lcom/google/common/util/concurrent/ListenableFuture;
  :L0
    return-void
.end method

.method public release()V
  .registers 2
    const/4 v0, 0
  .line 545
    iput-boolean v0, p0, Lcom/king/camera/scan/BaseCameraScan;->isAnalyze:Z
    const/4 v0, 0
  .line 546
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->flashlightView:Landroid/view/View;
  .line 547
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mAmbientLightManager:Lcom/king/camera/scan/manager/AmbientLightManager;
    if-eqz v0, :L0
  .line 548
    invoke-virtual { v0 }, Lcom/king/camera/scan/manager/AmbientLightManager;->unregister()V
  :L0
  .line 550
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mBeepManager:Lcom/king/camera/scan/manager/BeepManager;
    if-eqz v0, :L1
  .line 551
    invoke-virtual { v0 }, Lcom/king/camera/scan/manager/BeepManager;->close()V
  :L1
  .line 553
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mExecutorService:Ljava/util/concurrent/ExecutorService;
    if-eqz v0, :L2
  .line 554
    invoke-interface { v0 }, Ljava/util/concurrent/ExecutorService;->shutdown()V
  :L2
  .line 556
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScan;->stopCamera()V
    return-void
.end method

.method public setAnalyzeImage(Z)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 398
    iput-boolean p1, p0, Lcom/king/camera/scan/BaseCameraScan;->isAnalyze:Z
    return-object p0
.end method

.method public setAnalyzer(Lcom/king/camera/scan/analyze/Analyzer;)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/king/camera/scan/analyze/Analyzer<",
      "TT;>;)",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 410
    iput-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->mAnalyzer:Lcom/king/camera/scan/analyze/Analyzer;
    return-object p0
.end method

.method public setAutoStopAnalyze(Z)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 404
    iput-boolean p1, p0, Lcom/king/camera/scan/BaseCameraScan;->isAutoStopAnalyze:Z
    return-object p0
.end method

.method public setBrightLightLux(F)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(F)",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 578
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mAmbientLightManager:Lcom/king/camera/scan/manager/AmbientLightManager;
    if-eqz v0, :L0
  .line 579
    invoke-virtual { v0, p1 }, Lcom/king/camera/scan/manager/AmbientLightManager;->setBrightLightLux(F)V
  :L0
    return-object p0
.end method

.method public setCameraConfig(Lcom/king/camera/scan/config/CameraConfig;)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/king/camera/scan/config/CameraConfig;",
      ")",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 314
    iput-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->mCameraConfig:Lcom/king/camera/scan/config/CameraConfig;
  :L0
    return-object p0
.end method

.method public setDarkLightLux(F)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(F)",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 570
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mAmbientLightManager:Lcom/king/camera/scan/manager/AmbientLightManager;
    if-eqz v0, :L0
  .line 571
    invoke-virtual { v0, p1 }, Lcom/king/camera/scan/manager/AmbientLightManager;->setDarkLightLux(F)V
  :L0
    return-object p0
.end method

.method public setOnScanResultCallback(Lcom/king/camera/scan/CameraScan$OnScanResultCallback;)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/king/camera/scan/CameraScan$OnScanResultCallback<",
      "TT;>;)",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 520
    iput-object p1, p0, Lcom/king/camera/scan/BaseCameraScan;->mOnScanResultCallback:Lcom/king/camera/scan/CameraScan$OnScanResultCallback;
    return-object p0
.end method

.method public setPlayBeep(Z)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 512
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mBeepManager:Lcom/king/camera/scan/manager/BeepManager;
    if-eqz v0, :L0
  .line 513
    invoke-virtual { v0, p1 }, Lcom/king/camera/scan/manager/BeepManager;->setPlayBeep(Z)V
  :L0
    return-object p0
.end method

.method public setVibrate(Z)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 504
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mBeepManager:Lcom/king/camera/scan/manager/BeepManager;
    if-eqz v0, :L0
  .line 505
    invoke-virtual { v0, p1 }, Lcom/king/camera/scan/manager/BeepManager;->setVibrate(Z)V
  :L0
    return-object p0
.end method

.method public startCamera()V
  .registers 4
  .line 321
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCameraConfig:Lcom/king/camera/scan/config/CameraConfig;
    if-nez v0, :L0
  .line 322
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mContext:Landroid/content/Context;
    const/4 v1, -1
    invoke-static { v0, v1 }, Lcom/king/camera/scan/config/CameraConfigFactory;->createDefaultCameraConfig(Landroid/content/Context;I)Lcom/king/camera/scan/config/CameraConfig;
    move-result-object v0
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCameraConfig:Lcom/king/camera/scan/config/CameraConfig;
  :L0
  .line 324
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Landroidx/camera/lifecycle/ProcessCameraProvider;->getInstance(Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture;
    move-result-object v0
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCameraProviderFuture:Lcom/google/common/util/concurrent/ListenableFuture;
  .line 325
    new-instance v1, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda0;-><init>(Lcom/king/camera/scan/BaseCameraScan;)V
    iget-object v2, p0, Lcom/king/camera/scan/BaseCameraScan;->mContext:Landroid/content/Context;
  .line 360
    invoke-static { v2 }, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;
    move-result-object v2
  .line 325
    invoke-interface { v0, v1, v2 }, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    return-void
.end method

.method public stopCamera()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  .line 387
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCameraProviderFuture:Lcom/google/common/util/concurrent/ListenableFuture;
    if-eqz v0, :L3
  :L0
  .line 389
    invoke-interface { v0 }, Lcom/google/common/util/concurrent/ListenableFuture;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/camera/lifecycle/ProcessCameraProvider;
    invoke-virtual { v0 }, Landroidx/camera/lifecycle/ProcessCameraProvider;->unbindAll()V
  :L1
    return-void
  :L2
    move-exception v0
  .line 391
    invoke-static { v0 }, Lcom/king/logx/LogX;->e(Ljava/lang/Throwable;)V
  :L3
    return-void
.end method

.method public zoomIn()V
  .registers 4
  .line 416
    invoke-direct { p0 }, Lcom/king/camera/scan/BaseCameraScan;->getZoomState()Landroidx/camera/core/ZoomState;
    move-result-object v0
    if-eqz v0, :L0
  .line 418
    invoke-interface { v0 }, Landroidx/camera/core/ZoomState;->getZoomRatio()F
    move-result v1
    const v2, 1036831949
    add-float/2addr v1, v2
  .line 419
    invoke-interface { v0 }, Landroidx/camera/core/ZoomState;->getMaxZoomRatio()F
    move-result v0
    cmpg-float v0, v1, v0
    if-gtz v0, :L0
  .line 421
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    invoke-interface { v0 }, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;
    move-result-object v0
    invoke-interface { v0, v1 }, Landroidx/camera/core/CameraControl;->setZoomRatio(F)Lcom/google/common/util/concurrent/ListenableFuture;
  :L0
    return-void
.end method

.method public zoomOut()V
  .registers 4
  .line 428
    invoke-direct { p0 }, Lcom/king/camera/scan/BaseCameraScan;->getZoomState()Landroidx/camera/core/ZoomState;
    move-result-object v0
    if-eqz v0, :L0
  .line 430
    invoke-interface { v0 }, Landroidx/camera/core/ZoomState;->getZoomRatio()F
    move-result v1
    const v2, 1036831949
    sub-float/2addr v1, v2
  .line 431
    invoke-interface { v0 }, Landroidx/camera/core/ZoomState;->getMinZoomRatio()F
    move-result v0
    cmpl-float v0, v1, v0
    if-ltz v0, :L0
  .line 433
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    invoke-interface { v0 }, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;
    move-result-object v0
    invoke-interface { v0, v1 }, Landroidx/camera/core/CameraControl;->setZoomRatio(F)Lcom/google/common/util/concurrent/ListenableFuture;
  :L0
    return-void
.end method

.method public zoomTo(F)V
  .registers 4
  .line 440
    invoke-direct { p0 }, Lcom/king/camera/scan/BaseCameraScan;->getZoomState()Landroidx/camera/core/ZoomState;
    move-result-object v0
    if-eqz v0, :L0
  .line 442
    invoke-interface { v0 }, Landroidx/camera/core/ZoomState;->getMaxZoomRatio()F
    move-result v1
  .line 443
    invoke-interface { v0 }, Landroidx/camera/core/ZoomState;->getMinZoomRatio()F
    move-result v0
  .line 444
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result p1
  .line 445
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan;->mCamera:Landroidx/camera/core/Camera;
    invoke-interface { v0 }, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;
    move-result-object v0
    invoke-interface { v0, p1 }, Landroidx/camera/core/CameraControl;->setZoomRatio(F)Lcom/google/common/util/concurrent/ListenableFuture;
  :L0
    return-void
.end method
