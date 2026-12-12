.class public abstract Lcom/clj/fastble/callback/BleScanCallback;
.super Ljava/lang/Object;
.implements Lcom/clj/fastble/callback/BleScanPresenterImp;
.source "BleScanCallback.java"

.method public constructor <init>()V
  .registers 1
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLeScan(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
    return-void
.end method

.method public abstract onScanFinished(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/clj/fastble/data/BleDevice;",
      ">;)V"
    }
  .end annotation
.end method
