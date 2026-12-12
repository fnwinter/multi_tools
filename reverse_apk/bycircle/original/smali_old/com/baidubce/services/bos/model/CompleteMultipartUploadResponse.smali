.class public Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "CompleteMultipartUploadResponse.java"

.field private bucketName:Ljava/lang/String;

.field private eTag:Ljava/lang/String;

.field private key:Ljava/lang/String;

.field private location:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
    return-void
.end method

.method public getBucketName()Ljava/lang/String;
  .registers 2
  .line 65
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;->bucketName:Ljava/lang/String;
    return-object v0
.end method

.method public getETag()Ljava/lang/String;
  .registers 2
  .line 98
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;->eTag:Ljava/lang/String;
    return-object v0
.end method

.method public getKey()Ljava/lang/String;
  .registers 2
  .line 81
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;->key:Ljava/lang/String;
    return-object v0
.end method

.method public getLocation()Ljava/lang/String;
  .registers 2
  .line 47
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;->location:Ljava/lang/String;
    return-object v0
.end method

.method public setBucketName(Ljava/lang/String;)V
  .registers 2
  .line 74
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;->bucketName:Ljava/lang/String;
    return-void
.end method

.method public setETag(Ljava/lang/String;)V
  .registers 2
  .line 109
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;->eTag:Ljava/lang/String;
    return-void
.end method

.method public setKey(Ljava/lang/String;)V
  .registers 2
  .line 88
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;->key:Ljava/lang/String;
    return-void
.end method

.method public setLocation(Ljava/lang/String;)V
  .registers 2
  .line 56
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadResponse;->location:Ljava/lang/String;
    return-void
.end method
