.class public abstract Lcom/clj/fastble/exception/BleException;
.super Ljava/lang/Object;
.implements Ljava/io/Serializable;
.source "BleException.java"

.field public final static ERROR_CODE_GATT:I = 101

.field public final static ERROR_CODE_OTHER:I = 102

.field public final static ERROR_CODE_TIMEOUT:I = 100

.field private final static serialVersionUID:J = 8004414918500865564L

.field private code:I

.field private description:Ljava/lang/String;

.method public constructor <init>(ILjava/lang/String;)V
  .registers 3
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    iput p1, p0, Lcom/clj/fastble/exception/BleException;->code:I
  .line 19
    iput-object p2, p0, Lcom/clj/fastble/exception/BleException;->description:Ljava/lang/String;
    return-void
.end method

.method public getCode()I
  .registers 2
  .line 23
    iget v0, p0, Lcom/clj/fastble/exception/BleException;->code:I
    return v0
.end method

.method public getDescription()Ljava/lang/String;
  .registers 2
  .line 32
    iget-object v0, p0, Lcom/clj/fastble/exception/BleException;->description:Ljava/lang/String;
    return-object v0
.end method

.method public setCode(I)Lcom/clj/fastble/exception/BleException;
  .registers 2
  .line 27
    iput p1, p0, Lcom/clj/fastble/exception/BleException;->code:I
    return-object p0
.end method

.method public setDescription(Ljava/lang/String;)Lcom/clj/fastble/exception/BleException;
  .registers 2
  .line 36
    iput-object p1, p0, Lcom/clj/fastble/exception/BleException;->description:Ljava/lang/String;
    return-object p0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 42
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "BleException { code="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/clj/fastble/exception/BleException;->code:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", description='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/clj/fastble/exception/BleException;->description:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "'}"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
