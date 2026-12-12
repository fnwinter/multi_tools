.class public abstract Lcom/clj/fastble/callback/BleScanAndConnectCallback;
.super Lcom/clj/fastble/callback/BleGattCallback;
.implements Lcom/clj/fastble/callback/BleScanPresenterImp;
.source "BleScanAndConnectCallback.java"

.method public constructor <init>()V
  .registers 1
  .line 6
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleGattCallback;-><init>()V
    return-void
.end method

.method public onLeScan(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
    return-void
.end method

.method public abstract onScanFinished(Lcom/clj/fastble/data/BleDevice;)V
.end method
