.class public Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;
.super Lcom/baidubce/services/bos/model/GenericUploadRequest;
.source "AbortMultipartUploadRequest.java"

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 33
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidubce/services/bos/model/GenericUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;
  .registers 2
  .line 51
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;
  .registers 2
  .line 64
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;
  .registers 2
  .line 38
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;
  .registers 2
  .line 77
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;->setUploadId(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericUploadRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;->withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/AbortMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method
