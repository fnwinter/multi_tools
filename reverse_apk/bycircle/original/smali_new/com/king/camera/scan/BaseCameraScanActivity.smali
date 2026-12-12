.class public abstract Lcom/king/camera/scan/BaseCameraScanActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.implements Lcom/king/camera/scan/CameraScan$OnScanResultCallback;
.source "BaseCameraScanActivity.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Landroidx/appcompat/app/AppCompatActivity;",
    "Lcom/king/camera/scan/CameraScan$OnScanResultCallback<",
    "TT;>;"
  }
.end annotation

.field private final static CAMERA_PERMISSION_REQUEST_CODE:I = 134

.field protected ivFlashlight:Landroid/view/View;

.field private mCameraScan:Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
.end field

.field protected previewView:Landroidx/camera/view/PreviewView;

.method public constructor <init>()V
  .registers 1
  .line 48
    invoke-direct { p0 }, Landroidx/appcompat/app/AppCompatActivity;-><init>()V
    return-void
.end method

.method private releaseCamera()V
  .registers 2
  .line 141
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScanActivity;->mCameraScan:Lcom/king/camera/scan/CameraScan;
    if-eqz v0, :L0
  .line 142
    invoke-virtual { v0 }, Lcom/king/camera/scan/CameraScan;->release()V
  :L0
    return-void
.end method

.method public abstract createAnalyzer()Lcom/king/camera/scan/analyze/Analyzer;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/king/camera/scan/analyze/Analyzer<",
      "TT;>;"
    }
  .end annotation
.end method

.method public createCameraScan(Landroidx/camera/view/PreviewView;)Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/camera/view/PreviewView;",
      ")",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 228
    new-instance v0, Lcom/king/camera/scan/BaseCameraScan;
    invoke-direct { v0, p0, p1 }, Lcom/king/camera/scan/BaseCameraScan;-><init>(Landroidx/activity/ComponentActivity;Landroidx/camera/view/PreviewView;)V
    return-object v0
.end method

.method public getCameraScan()Lcom/king/camera/scan/CameraScan;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 216
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScanActivity;->mCameraScan:Lcom/king/camera/scan/CameraScan;
    return-object v0
.end method

.method public getFlashlightId()I
  .registers 2
  .line 207
    sget v0, Lcom/king/camera/scan/R$id;->ivFlashlight:I
    return v0
.end method

.method public getLayoutId()I
  .registers 2
  .line 189
    sget v0, Lcom/king/camera/scan/R$layout;->camera_scan:I
    return v0
.end method

.method public getPreviewViewId()I
  .registers 2
  .line 198
    sget v0, Lcom/king/camera/scan/R$id;->previewView:I
    return v0
.end method

.method public initCameraScan(Lcom/king/camera/scan/CameraScan;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/king/camera/scan/CameraScan<",
      "TT;>;)V"
    }
  .end annotation
  .registers 3
  .line 97
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->createAnalyzer()Lcom/king/camera/scan/analyze/Analyzer;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/king/camera/scan/CameraScan;->setAnalyzer(Lcom/king/camera/scan/analyze/Analyzer;)Lcom/king/camera/scan/CameraScan;
    move-result-object p1
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScanActivity;->ivFlashlight:Landroid/view/View;
  .line 98
    invoke-virtual { p1, v0 }, Lcom/king/camera/scan/CameraScan;->bindFlashlightView(Landroid/view/View;)Lcom/king/camera/scan/CameraScan;
    move-result-object p1
  .line 99
    invoke-virtual { p1, p0 }, Lcom/king/camera/scan/CameraScan;->setOnScanResultCallback(Lcom/king/camera/scan/CameraScan$OnScanResultCallback;)Lcom/king/camera/scan/CameraScan;
    return-void
.end method

.method public initUI()V
  .registers 3
  .line 80
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->getPreviewViewId()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroidx/camera/view/PreviewView;
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScanActivity;->previewView:Landroidx/camera/view/PreviewView;
  .line 81
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->getFlashlightId()I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L0
    if-eqz v0, :L0
  .line 83
    invoke-virtual { p0, v0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScanActivity;->ivFlashlight:Landroid/view/View;
    if-eqz v0, :L0
  .line 85
    new-instance v1, Lcom/king/camera/scan/BaseCameraScanActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/king/camera/scan/BaseCameraScanActivity$$ExternalSyntheticLambda0;-><init>(Lcom/king/camera/scan/BaseCameraScanActivity;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L0
  .line 88
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScanActivity;->previewView:Landroidx/camera/view/PreviewView;
    invoke-virtual { p0, v0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->createCameraScan(Landroidx/camera/view/PreviewView;)Lcom/king/camera/scan/CameraScan;
    move-result-object v0
    iput-object v0, p0, Lcom/king/camera/scan/BaseCameraScanActivity;->mCameraScan:Lcom/king/camera/scan/CameraScan;
  .line 89
    invoke-virtual { p0, v0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->initCameraScan(Lcom/king/camera/scan/CameraScan;)V
  .line 90
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->startCamera()V
    return-void
.end method

.method public isContentView()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method synthetic lambda$initUI$0$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScanActivity(Landroid/view/View;)V
  .registers 2
  .line 85
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->onClickFlashlight()V
    return-void
.end method

.method protected onClickFlashlight()V
  .registers 1
  .line 107
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->toggleTorchState()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 2
  .line 69
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V
  .line 70
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->isContentView()Z
    move-result p1
    if-eqz p1, :L0
  .line 71
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->getLayoutId()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/king/camera/scan/BaseCameraScanActivity;->setContentView(I)V
  :L0
  .line 73
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->initUI()V
    return-void
.end method

.method protected onDestroy()V
  .registers 1
  .line 170
    invoke-direct { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->releaseCamera()V
  .line 171
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
  .registers 5
  .line 148
    invoke-super { p0, p1, p2, p3 }, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    const/16 v0, 134
    if-ne p1, v0, :L0
  .line 150
    invoke-virtual { p0, p2, p3 }, Lcom/king/camera/scan/BaseCameraScanActivity;->requestCameraPermissionResult([Ljava/lang/String;[I)V
  :L0
    return-void
.end method

.method public requestCameraPermissionResult([Ljava/lang/String;[I)V
  .registers 4
  .line 161
    const-string v0, "android.permission.CAMERA"
    invoke-static { v0, p1, p2 }, Lcom/king/camera/scan/util/PermissionUtils;->requestPermissionsResult(Ljava/lang/String;[Ljava/lang/String;[I)Z
    move-result p1
    if-eqz p1, :L0
  .line 162
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->startCamera()V
    return-void
  :L0
  .line 164
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->finish()V
    return-void
.end method

.method public startCamera()V
  .registers 4
  .line 127
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScanActivity;->mCameraScan:Lcom/king/camera/scan/CameraScan;
    if-eqz v0, :L1
  .line 128
    const-string v0, "android.permission.CAMERA"
    invoke-static { p0, v0 }, Lcom/king/camera/scan/util/PermissionUtils;->checkPermission(Landroid/content/Context;Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
  .line 129
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScanActivity;->mCameraScan:Lcom/king/camera/scan/CameraScan;
    invoke-virtual { v0 }, Lcom/king/camera/scan/CameraScan;->startCamera()V
    return-void
  :L0
    const/4 v1, 0
  .line 131
    new-array v1, v1, [Ljava/lang/Object;
    const-string v2, "Camera permission not granted, requesting permission."
    invoke-static { v2, v1 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    const/16 v1, 134
  .line 132
    invoke-static { p0, v0, v1 }, Lcom/king/camera/scan/util/PermissionUtils;->requestPermission(Landroid/app/Activity;Ljava/lang/String;I)V
  :L1
    return-void
.end method

.method protected toggleTorchState()V
  .registers 4
  .line 114
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->getCameraScan()Lcom/king/camera/scan/CameraScan;
    move-result-object v0
    if-eqz v0, :L0
  .line 115
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->getCameraScan()Lcom/king/camera/scan/CameraScan;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/king/camera/scan/CameraScan;->isTorchEnabled()Z
    move-result v0
  .line 116
    invoke-virtual { p0 }, Lcom/king/camera/scan/BaseCameraScanActivity;->getCameraScan()Lcom/king/camera/scan/CameraScan;
    move-result-object v1
    xor-int/lit8 v2, v0, 1
    invoke-virtual { v1, v2 }, Lcom/king/camera/scan/CameraScan;->enableTorch(Z)V
  .line 117
    iget-object v1, p0, Lcom/king/camera/scan/BaseCameraScanActivity;->ivFlashlight:Landroid/view/View;
    if-eqz v1, :L0
    xor-int/lit8 v0, v0, 1
  .line 118
    invoke-virtual { v1, v0 }, Landroid/view/View;->setSelected(Z)V
  :L0
    return-void
.end method
