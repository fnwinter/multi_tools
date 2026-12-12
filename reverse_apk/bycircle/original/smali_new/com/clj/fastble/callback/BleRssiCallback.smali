.class public abstract Lcom/clj/fastble/callback/BleRssiCallback;
.super Lcom/clj/fastble/callback/BleBaseCallback;
.source "BleRssiCallback.java"

.method public constructor <init>()V
  .registers 1
  .line 6
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleBaseCallback;-><init>()V
    return-void
.end method

.method public abstract onRssiFailure(Lcom/clj/fastble/exception/BleException;)V
.end method

.method public abstract onRssiSuccess(I)V
.end method
