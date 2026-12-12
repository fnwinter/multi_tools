.class public abstract Lcom/clj/fastble/callback/BleMtuChangedCallback;
.super Lcom/clj/fastble/callback/BleBaseCallback;
.source "BleMtuChangedCallback.java"

.method public constructor <init>()V
  .registers 1
  .line 6
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleBaseCallback;-><init>()V
    return-void
.end method

.method public abstract onMtuChanged(I)V
.end method

.method public abstract onSetMTUFailure(Lcom/clj/fastble/exception/BleException;)V
.end method
