.class public Lcom/clj/fastble/exception/GattException;
.super Lcom/clj/fastble/exception/BleException;
.source "GattException.java"

.field private gattStatus:I

.method public constructor <init>(I)V
  .registers 4
    const/16 v0, 101
  .line 9
    const-string v1, "Gatt Exception Occurred! "
    invoke-direct { p0, v0, v1 }, Lcom/clj/fastble/exception/BleException;-><init>(ILjava/lang/String;)V
  .line 10
    iput p1, p0, Lcom/clj/fastble/exception/GattException;->gattStatus:I
    return-void
.end method

.method public getGattStatus()I
  .registers 2
  .line 14
    iget v0, p0, Lcom/clj/fastble/exception/GattException;->gattStatus:I
    return v0
.end method

.method public setGattStatus(I)Lcom/clj/fastble/exception/GattException;
  .registers 2
  .line 18
    iput p1, p0, Lcom/clj/fastble/exception/GattException;->gattStatus:I
    return-object p0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 24
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "GattException{gattStatus="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/clj/fastble/exception/GattException;->gattStatus:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string/jumbo v1, "} "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 26
    invoke-super { p0 }, Lcom/clj/fastble/exception/BleException;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
