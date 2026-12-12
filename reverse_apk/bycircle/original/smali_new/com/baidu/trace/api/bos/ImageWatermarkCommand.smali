.class public Lcom/baidu/trace/api/bos/ImageWatermarkCommand;
.super Ljava/lang/Object;

.field private a:Ljava/lang/String;

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 9
    iput v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->b:I
    const/16 v0, 10
    iput v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->c:I
    iput v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->d:I
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->e:I
    const/16 v0, 100
    iput v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->f:I
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIII)V
  .registers 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->a:Ljava/lang/String;
    iput p2, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->b:I
    iput p3, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->c:I
    iput p4, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->d:I
    iput p5, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->e:I
    iput p6, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->f:I
    return-void
.end method

.method public getAngle()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->e:I
    return v0
.end method

.method public getGravity()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->b:I
    return v0
.end method

.method public getGravityX()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->c:I
    return v0
.end method

.method public getGravityY()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->d:I
    return v0
.end method

.method public getObjectKey()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->a:Ljava/lang/String;
    return-object v0
.end method

.method public getOpacity()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->f:I
    return v0
.end method

.method public setAngle(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->e:I
    return-void
.end method

.method public setGravity(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->b:I
    return-void
.end method

.method public setGravityX(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->c:I
    return-void
.end method

.method public setGravityY(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->d:I
    return-void
.end method

.method public setObjectKey(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->a:Ljava/lang/String;
    return-void
.end method

.method public setOpacity(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->f:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 9
    iget-object v0, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->a:Ljava/lang/String;
    iget v1, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->b:I
    iget v2, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->c:I
    iget v3, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->d:I
    iget v4, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->e:I
    iget v5, p0, Lcom/baidu/trace/api/bos/ImageWatermarkCommand;->f:I
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "ImageWatermarkCommand [objectKey="
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, ", gravity="
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", gravityX="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", gravityY="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", angle="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", opacity="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
