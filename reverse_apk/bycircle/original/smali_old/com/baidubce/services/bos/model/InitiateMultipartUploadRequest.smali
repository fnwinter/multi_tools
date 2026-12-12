.class public Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;
.super Lcom/baidubce/services/bos/model/GenericObjectRequest;
.source "InitiateMultipartUploadRequest.java"

.field private objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;

.field private storageClass:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 47
    invoke-direct { p0, p1, p2 }, Lcom/baidubce/services/bos/model/GenericObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 29
    new-instance p1, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    iput-object p1, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 2
  .line 102
    iget-object v0, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-object v0
.end method

.method public getStorageClass()Ljava/lang/String;
  .registers 2
  .line 141
    iget-object v0, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->storageClass:Ljava/lang/String;
    return-object v0
.end method

.method public setObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 2
  .line 113
    iput-object p1, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public setStorageClass(Ljava/lang/String;)V
  .registers 2
  .line 151
    iput-object p1, p0, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->storageClass:Ljava/lang/String;
    return-void
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;
  .registers 2
  .line 71
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;
  .registers 2
  .line 90
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public withMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;
  .registers 2
  .line 130
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->setObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;
  .registers 2
  .line 52
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public withStorageClass(Ljava/lang/String;)Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;
  .registers 2
  .line 163
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/InitiateMultipartUploadRequest;->setStorageClass(Ljava/lang/String;)V
    return-object p0
.end method
