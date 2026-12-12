.class public Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "InitiateMultipartUploadResponse.java"

.field private bucketName:Ljava/lang/String;

.field private key:Ljava/lang/String;

.field private uploadId:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
    return-void
.end method

.method public getBucketName()Ljava/lang/String;
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;->bucketName:Ljava/lang/String;
    return-object v0
.end method

.method public getKey()Ljava/lang/String;
  .registers 2
  .line 59
    iget-object v0, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;->key:Ljava/lang/String;
    return-object v0
.end method

.method public getUploadId()Ljava/lang/String;
  .registers 2
  .line 77
    iget-object v0, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;->uploadId:Ljava/lang/String;
    return-object v0
.end method

.method public setBucketName(Ljava/lang/String;)V
  .registers 2
  .line 50
    iput-object p1, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;->bucketName:Ljava/lang/String;
    return-void
.end method

.method public setKey(Ljava/lang/String;)V
  .registers 2
  .line 68
    iput-object p1, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;->key:Ljava/lang/String;
    return-void
.end method

.method public setUploadId(Ljava/lang/String;)V
  .registers 2
  .line 86
    iput-object p1, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadResponse;->uploadId:Ljava/lang/String;
    return-void
.end method
