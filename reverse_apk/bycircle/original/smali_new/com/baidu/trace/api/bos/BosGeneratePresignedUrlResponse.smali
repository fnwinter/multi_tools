.class public final Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;
.super Lcom/baidu/trace/api/bos/BosObjectResponse;

.field private c:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/api/bos/BosObjectResponse;-><init>()V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/bos/BosObjectResponse;-><init>(IILjava/lang/String;)V
    return-void
.end method

.method public final getUrl()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->c:Ljava/lang/String;
    return-object v0
.end method

.method public final setUrl(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->c:Ljava/lang/String;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 9
    iget v0, p0, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->message:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->a:Lcom/baidu/trace/api/bos/BosObjectType;
    iget-object v4, p0, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->b:Ljava/lang/String;
    iget-object v5, p0, Lcom/baidu/trace/api/bos/BosGeneratePresignedUrlResponse;->c:Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "BosGeneratePresignedUrlResponse [tag="
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, ", status="
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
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
    const-string v1, ", url="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
