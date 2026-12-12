.class public Lcom/baidu/trace/api/bos/TextWatermarkCommand;
.super Ljava/lang/Object;

.field private a:Ljava/lang/String;

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:Ljava/lang/String;

.field private h:Lcom/baidu/trace/api/bos/FontFamily;

.field private i:Lcom/baidu/trace/api/bos/FontStyle;

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 9
    iput v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->b:I
    const/16 v0, 10
    iput v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->c:I
    iput v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->d:I
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->e:I
    const/16 v0, 30
    iput v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->f:I
    const-string v0, "000000"
    iput-object v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->g:Ljava/lang/String;
    sget-object v0, Lcom/baidu/trace/api/bos/FontFamily;->SimSun:Lcom/baidu/trace/api/bos/FontFamily;
    iput-object v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->h:Lcom/baidu/trace/api/bos/FontFamily;
    sget-object v0, Lcom/baidu/trace/api/bos/FontStyle;->normal:Lcom/baidu/trace/api/bos/FontStyle;
    iput-object v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->i:Lcom/baidu/trace/api/bos/FontStyle;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIIILjava/lang/String;Lcom/baidu/trace/api/bos/FontFamily;Lcom/baidu/trace/api/bos/FontStyle;)V
  .registers 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 9
    iput v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->b:I
    const/16 v0, 10
    iput v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->c:I
    iput v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->d:I
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->e:I
    const/16 v0, 30
    iput v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->f:I
    const-string v0, "000000"
    iput-object v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->g:Ljava/lang/String;
    sget-object v0, Lcom/baidu/trace/api/bos/FontFamily;->SimSun:Lcom/baidu/trace/api/bos/FontFamily;
    iput-object v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->h:Lcom/baidu/trace/api/bos/FontFamily;
    sget-object v0, Lcom/baidu/trace/api/bos/FontStyle;->normal:Lcom/baidu/trace/api/bos/FontStyle;
    iput-object p1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->a:Ljava/lang/String;
    iput p2, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->b:I
    iput p3, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->c:I
    iput p4, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->d:I
    iput p5, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->e:I
    iput p6, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->f:I
    iput-object p7, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->g:Ljava/lang/String;
    iput-object p8, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->h:Lcom/baidu/trace/api/bos/FontFamily;
    iput-object p9, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->i:Lcom/baidu/trace/api/bos/FontStyle;
    return-void
.end method

.method public getAngle()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->e:I
    return v0
.end method

.method public getFontColor()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->g:Ljava/lang/String;
    return-object v0
.end method

.method public getFontFamily()Lcom/baidu/trace/api/bos/FontFamily;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->h:Lcom/baidu/trace/api/bos/FontFamily;
    return-object v0
.end method

.method public getFontSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->f:I
    return v0
.end method

.method public getFontStyle()Lcom/baidu/trace/api/bos/FontStyle;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->i:Lcom/baidu/trace/api/bos/FontStyle;
    return-object v0
.end method

.method public getGravity()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->b:I
    return v0
.end method

.method public getGravityX()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->c:I
    return v0
.end method

.method public getGravityY()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->d:I
    return v0
.end method

.method public getText()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->a:Ljava/lang/String;
    return-object v0
.end method

.method public setAngle(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->e:I
    return-void
.end method

.method public setFontColor(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->g:Ljava/lang/String;
    return-void
.end method

.method public setFontFamily(Lcom/baidu/trace/api/bos/FontFamily;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->h:Lcom/baidu/trace/api/bos/FontFamily;
    return-void
.end method

.method public setFontSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->f:I
    return-void
.end method

.method public setFontStyle(Lcom/baidu/trace/api/bos/FontStyle;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->i:Lcom/baidu/trace/api/bos/FontStyle;
    return-void
.end method

.method public setGravity(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->b:I
    return-void
.end method

.method public setGravityX(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->c:I
    return-void
.end method

.method public setGravityY(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->d:I
    return-void
.end method

.method public setText(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->a:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 12
    iget-object v0, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->a:Ljava/lang/String;
    iget v1, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->b:I
    iget v2, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->c:I
    iget v3, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->d:I
    iget v4, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->e:I
    iget v5, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->f:I
    iget-object v6, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->g:Ljava/lang/String;
    iget-object v7, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->h:Lcom/baidu/trace/api/bos/FontFamily;
    iget-object v8, p0, Lcom/baidu/trace/api/bos/TextWatermarkCommand;->i:Lcom/baidu/trace/api/bos/FontStyle;
    new-instance v9, Ljava/lang/StringBuilder;
    const-string v10, "TextWatermarkCommand [text="
    invoke-direct { v9, v10 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v9, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v9, ", gravity="
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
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
    const-string v1, ", fontSize="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fontColor="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fontFamily="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fontStyle="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
