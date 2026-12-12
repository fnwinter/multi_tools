.class public abstract Lcom/clj/fastble/callback/BleBaseCallback;
.super Ljava/lang/Object;
.source "BleBaseCallback.java"

.field private handler:Landroid/os/Handler;

.field private key:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getHandler()Landroid/os/Handler;
  .registers 2
  .line 20
    iget-object v0, p0, Lcom/clj/fastble/callback/BleBaseCallback;->handler:Landroid/os/Handler;
    return-object v0
.end method

.method public getKey()Ljava/lang/String;
  .registers 2
  .line 12
    iget-object v0, p0, Lcom/clj/fastble/callback/BleBaseCallback;->key:Ljava/lang/String;
    return-object v0
.end method

.method public setHandler(Landroid/os/Handler;)V
  .registers 2
  .line 24
    iput-object p1, p0, Lcom/clj/fastble/callback/BleBaseCallback;->handler:Landroid/os/Handler;
    return-void
.end method

.method public setKey(Ljava/lang/String;)V
  .registers 2
  .line 16
    iput-object p1, p0, Lcom/clj/fastble/callback/BleBaseCallback;->key:Ljava/lang/String;
    return-void
.end method
