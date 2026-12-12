.class public abstract Lcom/king/zxing/BarcodeCameraScanFragment;
.super Lcom/king/camera/scan/BaseCameraScanFragment;
.source "BarcodeCameraScanFragment.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/king/camera/scan/BaseCameraScanFragment<",
    "Lcom/google/zxing/Result;",
    ">;"
  }
.end annotation

.field protected viewfinderView:Lcom/king/view/viewfinderview/ViewfinderView;

.method public constructor <init>()V
  .registers 1
  .line 22
    invoke-direct { p0 }, Lcom/king/camera/scan/BaseCameraScanFragment;-><init>()V
    return-void
.end method

.method public createAnalyzer()Lcom/king/camera/scan/analyze/Analyzer;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/king/camera/scan/analyze/Analyzer<",
      "Lcom/google/zxing/Result;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 38
    new-instance v0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;
    invoke-direct { v0 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;-><init>()V
    return-object v0
.end method

.method public getLayoutId()I
  .registers 2
  .line 48
    sget v0, Lcom/king/zxing/R$layout;->zxl_camera_scan:I
    return v0
.end method

.method public getViewfinderViewId()I
  .registers 2
  .line 58
    sget v0, Lcom/king/zxing/R$id;->viewfinderView:I
    return v0
.end method

.method public initUI()V
  .registers 3
  .line 28
    invoke-virtual { p0 }, Lcom/king/zxing/BarcodeCameraScanFragment;->getViewfinderViewId()I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L0
    if-eqz v0, :L0
  .line 30
    invoke-virtual { p0 }, Lcom/king/zxing/BarcodeCameraScanFragment;->getRootView()Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/king/view/viewfinderview/ViewfinderView;
    iput-object v0, p0, Lcom/king/zxing/BarcodeCameraScanFragment;->viewfinderView:Lcom/king/view/viewfinderview/ViewfinderView;
  :L0
  .line 32
    invoke-super { p0 }, Lcom/king/camera/scan/BaseCameraScanFragment;->initUI()V
    return-void
.end method
