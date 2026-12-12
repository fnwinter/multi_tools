.class public final Lcom/baidu/trace/api/bos/BosGetObjectResponse;
.super Lcom/baidu/trace/api/bos/BosObjectResponse;

.field private c:Ljava/lang/String;

.field private d:Lcom/baidubce/services/bos/model/ObjectMetadata;

.field private e:Ljava/io/ByteArrayOutputStream;

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/api/bos/BosObjectResponse;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->d:Lcom/baidubce/services/bos/model/ObjectMetadata;
    iput-object v0, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->e:Ljava/io/ByteArrayOutputStream;
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/bos/BosObjectResponse;-><init>(IILjava/lang/String;)V
    const/4 p1, 0
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->d:Lcom/baidubce/services/bos/model/ObjectMetadata;
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->e:Ljava/io/ByteArrayOutputStream;
    return-void
.end method

.method public final getETag()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->c:Ljava/lang/String;
    return-object v0
.end method

.method public final getMetaData()Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->d:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-object v0
.end method

.method public final getObjectContent()Ljava/io/ByteArrayOutputStream;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->e:Ljava/io/ByteArrayOutputStream;
    return-object v0
.end method

.method public final setETag(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->c:Ljava/lang/String;
    return-void
.end method

.method public final setMetaData(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->d:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public final setObjectContent(Ljava/io/ByteArrayOutputStream;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->e:Ljava/io/ByteArrayOutputStream;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 11
    iget-object v0, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->d:Lcom/baidubce/services/bos/model/ObjectMetadata;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L0
    const-string v0, ""
  :L1
    iget-object v1, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->e:Ljava/io/ByteArrayOutputStream;
    if-eqz v1, :L2
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result v1
    goto :L3
  :L2
    const/4 v1, 0
  :L3
    iget v2, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->tag:I
    iget v3, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->status:I
    iget-object v4, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->message:Ljava/lang/String;
    iget-object v5, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->a:Lcom/baidu/trace/api/bos/BosObjectType;
    iget-object v6, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->b:Ljava/lang/String;
    iget-object v7, p0, Lcom/baidu/trace/api/bos/BosGetObjectResponse;->c:Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;
    const-string v9, "BosGetObjectResponse [tag="
    invoke-direct { v8, v9 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v8, ", status="
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ", message="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ", objectType="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ", objectKey="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ", eTag="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ", metaData="
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", objectContent size="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
