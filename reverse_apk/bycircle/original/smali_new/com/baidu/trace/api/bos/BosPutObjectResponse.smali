.class public final Lcom/baidu/trace/api/bos/BosPutObjectResponse;
.super Lcom/baidu/trace/api/bos/BosObjectResponse;

.field private c:Ljava/lang/String;

.field private d:Lcom/baidubce/services/bos/model/ObjectMetadata;

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/api/bos/BosObjectResponse;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->d:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/bos/BosObjectResponse;-><init>(IILjava/lang/String;)V
    const/4 p1, 0
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->d:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public final getETag()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->c:Ljava/lang/String;
    return-object v0
.end method

.method public final getMetaData()Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->d:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-object v0
.end method

.method public final setETag(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->c:Ljava/lang/String;
    return-void
.end method

.method public final setMetaData(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->d:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 10
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->d:Lcom/baidubce/services/bos/model/ObjectMetadata;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L0
    const-string v0, ""
  :L1
    iget v1, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->tag:I
    iget v2, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->status:I
    iget-object v3, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->message:Ljava/lang/String;
    iget-object v4, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->a:Lcom/baidu/trace/api/bos/BosObjectType;
    iget-object v5, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->b:Ljava/lang/String;
    iget-object v6, p0, Lcom/baidu/trace/api/bos/BosPutObjectResponse;->c:Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "BosPutObjectResponse [tag="
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v7, ", status="
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", message="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", objectType="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", objectKey="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", eTag="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", metaData="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
