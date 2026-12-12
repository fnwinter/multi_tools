.class public abstract Lcom/clj/fastble/callback/BleWriteCallback;
.super Lcom/clj/fastble/callback/BleBaseCallback;
.source "BleWriteCallback.java"

.method public constructor <init>()V
  .registers 1
  .line 6
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleBaseCallback;-><init>()V
    return-void
.end method

.method public abstract onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
.end method

.method public abstract onWriteSuccess(II[B)V
.end method
