.class final Lcom/clj/fastble/scan/BleScanPresenter$ScanHandler;
.super Landroid/os/Handler;
.source "BleScanPresenter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/clj/fastble/scan/BleScanPresenter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "ScanHandler"
.end annotation

.field private final mBleScanPresenter:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/clj/fastble/scan/BleScanPresenter;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Landroid/os/Looper;Lcom/clj/fastble/scan/BleScanPresenter;)V
  .registers 3
  .line 47
    invoke-direct { p0, p1 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
  .line 48
    new-instance p1, Ljava/lang/ref/WeakReference;
    invoke-direct { p1, p2 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object p1, p0, Lcom/clj/fastble/scan/BleScanPresenter$ScanHandler;->mBleScanPresenter:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 4
  .line 53
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanPresenter$ScanHandler;->mBleScanPresenter:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/clj/fastble/scan/BleScanPresenter;
    if-eqz v0, :L0
  .line 55
    iget v1, p1, Landroid/os/Message;->what:I
    if-nez v1, :L0
  .line 56
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast p1, Lcom/clj/fastble/data/BleDevice;
    if-eqz p1, :L0
  .line 58
    invoke-static { v0, p1 }, Lcom/clj/fastble/scan/BleScanPresenter;->access$000(Lcom/clj/fastble/scan/BleScanPresenter;Lcom/clj/fastble/data/BleDevice;)V
  :L0
    return-void
.end method
