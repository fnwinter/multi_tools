.class public Lcom/clj/fastble/data/BleConnectStateParameter;
.super Ljava/lang/Object;
.source "BleConnectStateParameter.java"

.field private isActive:Z

.field private status:I

.method public constructor <init>(I)V
  .registers 2
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 10
    iput p1, p0, Lcom/clj/fastble/data/BleConnectStateParameter;->status:I
    return-void
.end method

.method public getStatus()I
  .registers 2
  .line 14
    iget v0, p0, Lcom/clj/fastble/data/BleConnectStateParameter;->status:I
    return v0
.end method

.method public isActive()Z
  .registers 2
  .line 22
    iget-boolean v0, p0, Lcom/clj/fastble/data/BleConnectStateParameter;->isActive:Z
    return v0
.end method

.method public setActive(Z)V
  .registers 2
  .line 26
    iput-boolean p1, p0, Lcom/clj/fastble/data/BleConnectStateParameter;->isActive:Z
    return-void
.end method

.method public setStatus(I)V
  .registers 2
  .line 18
    iput p1, p0, Lcom/clj/fastble/data/BleConnectStateParameter;->status:I
    return-void
.end method
