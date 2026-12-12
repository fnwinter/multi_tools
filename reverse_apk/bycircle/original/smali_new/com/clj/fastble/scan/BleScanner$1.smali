.class Lcom/clj/fastble/scan/BleScanner$1;
.super Lcom/clj/fastble/scan/BleScanPresenter;
.source "BleScanner.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/clj/fastble/scan/BleScanner;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/clj/fastble/scan/BleScanner;

.method constructor <init>(Lcom/clj/fastble/scan/BleScanner;)V
  .registers 2
  .line 33
    iput-object p1, p0, Lcom/clj/fastble/scan/BleScanner$1;->this$0:Lcom/clj/fastble/scan/BleScanner;
    invoke-direct { p0 }, Lcom/clj/fastble/scan/BleScanPresenter;-><init>()V
    return-void
.end method

.method public onLeScan(Lcom/clj/fastble/data/BleDevice;)V
  .registers 3
  .line 45
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanner$1;->this$0:Lcom/clj/fastble/scan/BleScanner;
    invoke-static { v0 }, Lcom/clj/fastble/scan/BleScanner;->access$100(Lcom/clj/fastble/scan/BleScanner;)Lcom/clj/fastble/scan/BleScanPresenter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanPresenter;->ismNeedConnect()Z
    move-result v0
    if-eqz v0, :L0
  .line 46
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanner$1;->this$0:Lcom/clj/fastble/scan/BleScanner;
  .line 47
    invoke-static { v0 }, Lcom/clj/fastble/scan/BleScanner;->access$100(Lcom/clj/fastble/scan/BleScanner;)Lcom/clj/fastble/scan/BleScanPresenter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanPresenter;->getBleScanPresenterImp()Lcom/clj/fastble/callback/BleScanPresenterImp;
    move-result-object v0
    check-cast v0, Lcom/clj/fastble/callback/BleScanAndConnectCallback;
    if-eqz v0, :L1
  .line 49
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleScanAndConnectCallback;->onLeScan(Lcom/clj/fastble/data/BleDevice;)V
    return-void
  :L0
  .line 52
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanner$1;->this$0:Lcom/clj/fastble/scan/BleScanner;
    invoke-static { v0 }, Lcom/clj/fastble/scan/BleScanner;->access$100(Lcom/clj/fastble/scan/BleScanner;)Lcom/clj/fastble/scan/BleScanPresenter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanPresenter;->getBleScanPresenterImp()Lcom/clj/fastble/callback/BleScanPresenterImp;
    move-result-object v0
    check-cast v0, Lcom/clj/fastble/callback/BleScanCallback;
    if-eqz v0, :L1
  .line 54
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleScanCallback;->onLeScan(Lcom/clj/fastble/data/BleDevice;)V
  :L1
    return-void
.end method

.method public onScanFinished(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/clj/fastble/data/BleDevice;",
      ">;)V"
    }
  .end annotation
  .registers 7
  .line 69
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanner$1;->this$0:Lcom/clj/fastble/scan/BleScanner;
    invoke-static { v0 }, Lcom/clj/fastble/scan/BleScanner;->access$100(Lcom/clj/fastble/scan/BleScanner;)Lcom/clj/fastble/scan/BleScanPresenter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanPresenter;->ismNeedConnect()Z
    move-result v0
    if-eqz v0, :L3
  .line 70
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanner$1;->this$0:Lcom/clj/fastble/scan/BleScanner;
  .line 71
    invoke-static { v0 }, Lcom/clj/fastble/scan/BleScanner;->access$100(Lcom/clj/fastble/scan/BleScanner;)Lcom/clj/fastble/scan/BleScanPresenter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanPresenter;->getBleScanPresenterImp()Lcom/clj/fastble/callback/BleScanPresenterImp;
    move-result-object v0
    check-cast v0, Lcom/clj/fastble/callback/BleScanAndConnectCallback;
    if-eqz p1, :L2
  .line 72
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 1
    if-ge v1, v2, :L0
    goto :L2
  :L0
    if-eqz v0, :L1
    const/4 v1, 0
  .line 78
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/clj/fastble/data/BleDevice;
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/callback/BleScanAndConnectCallback;->onScanFinished(Lcom/clj/fastble/data/BleDevice;)V
  :L1
  .line 81
    new-instance v1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v2, Lcom/clj/fastble/scan/BleScanner$1$1;
    invoke-direct { v2, p0, p1, v0 }, Lcom/clj/fastble/scan/BleScanner$1$1;-><init>(Lcom/clj/fastble/scan/BleScanner$1;Ljava/util/List;Lcom/clj/fastble/callback/BleScanAndConnectCallback;)V
    const-wide/16 v3, 100
    invoke-virtual { v1, v2, v3, v4 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
  :L2
    if-eqz v0, :L4
    const/4 p1, 0
  .line 74
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleScanAndConnectCallback;->onScanFinished(Lcom/clj/fastble/data/BleDevice;)V
    return-void
  :L3
  .line 89
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanner$1;->this$0:Lcom/clj/fastble/scan/BleScanner;
    invoke-static { v0 }, Lcom/clj/fastble/scan/BleScanner;->access$100(Lcom/clj/fastble/scan/BleScanner;)Lcom/clj/fastble/scan/BleScanPresenter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanPresenter;->getBleScanPresenterImp()Lcom/clj/fastble/callback/BleScanPresenterImp;
    move-result-object v0
    check-cast v0, Lcom/clj/fastble/callback/BleScanCallback;
    if-eqz v0, :L4
  .line 91
    invoke-virtual { v0, p1 }, Lcom/clj/fastble/callback/BleScanCallback;->onScanFinished(Ljava/util/List;)V
  :L4
    return-void
.end method

.method public onScanStarted(Z)V
  .registers 3
  .line 37
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanner$1;->this$0:Lcom/clj/fastble/scan/BleScanner;
    invoke-static { v0 }, Lcom/clj/fastble/scan/BleScanner;->access$100(Lcom/clj/fastble/scan/BleScanner;)Lcom/clj/fastble/scan/BleScanPresenter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanPresenter;->getBleScanPresenterImp()Lcom/clj/fastble/callback/BleScanPresenterImp;
    move-result-object v0
    if-eqz v0, :L0
  .line 39
    invoke-interface { v0, p1 }, Lcom/clj/fastble/callback/BleScanPresenterImp;->onScanStarted(Z)V
  :L0
    return-void
.end method

.method public onScanning(Lcom/clj/fastble/data/BleDevice;)V
  .registers 3
  .line 61
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanner$1;->this$0:Lcom/clj/fastble/scan/BleScanner;
    invoke-static { v0 }, Lcom/clj/fastble/scan/BleScanner;->access$100(Lcom/clj/fastble/scan/BleScanner;)Lcom/clj/fastble/scan/BleScanPresenter;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanPresenter;->getBleScanPresenterImp()Lcom/clj/fastble/callback/BleScanPresenterImp;
    move-result-object v0
    if-eqz v0, :L0
  .line 63
    invoke-interface { v0, p1 }, Lcom/clj/fastble/callback/BleScanPresenterImp;->onScanning(Lcom/clj/fastble/data/BleDevice;)V
  :L0
    return-void
.end method
