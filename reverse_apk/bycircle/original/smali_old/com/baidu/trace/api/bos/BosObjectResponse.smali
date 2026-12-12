.class public Lcom/baidu/trace/api/bos/BosObjectResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field protected a:Lcom/baidu/trace/api/bos/BosObjectType;

.field protected b:Ljava/lang/String;

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseResponse;-><init>()V
    sget-object v0, Lcom/baidu/trace/api/bos/BosObjectType;->image:Lcom/baidu/trace/api/bos/BosObjectType;
    iput-object v0, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->a:Lcom/baidu/trace/api/bos/BosObjectType;
    const-string v0, ""
    iput-object v0, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->b:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    sget-object p1, Lcom/baidu/trace/api/bos/BosObjectType;->image:Lcom/baidu/trace/api/bos/BosObjectType;
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->a:Lcom/baidu/trace/api/bos/BosObjectType;
    const-string p1, ""
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->b:Ljava/lang/String;
    return-void
.end method

.method public getObjectKey()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->b:Ljava/lang/String;
    return-object v0
.end method

.method public getObjectType()Lcom/baidu/trace/api/bos/BosObjectType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->a:Lcom/baidu/trace/api/bos/BosObjectType;
    return-object v0
.end method

.method public setObjectKey(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->b:Ljava/lang/String;
    return-void
.end method

.method public setObjectType(Lcom/baidu/trace/api/bos/BosObjectType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->a:Lcom/baidu/trace/api/bos/BosObjectType;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 8
    iget v0, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->message:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->a:Lcom/baidu/trace/api/bos/BosObjectType;
    iget-object v4, p0, Lcom/baidu/trace/api/bos/BosObjectResponse;->b:Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "BosObjectResponse [tag="
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, ", status="
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", message="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", objectType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", objectKey="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
