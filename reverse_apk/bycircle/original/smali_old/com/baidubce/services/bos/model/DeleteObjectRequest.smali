.class public Lcom/baidubce/services/bos/model/DeleteObjectRequest;
.super Lcom/baidubce/services/bos/model/GenericObjectRequest;
.source "DeleteObjectRequest.java"

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 21
    invoke-direct { p0, p1, p2 }, Lcom/baidubce/services/bos/model/GenericObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/DeleteObjectRequest;
  .registers 2
  .line 32
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DeleteObjectRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 18
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DeleteObjectRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/DeleteObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/DeleteObjectRequest;
  .registers 2
  .line 38
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DeleteObjectRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
  .registers 2
  .line 18
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DeleteObjectRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/DeleteObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 18
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DeleteObjectRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/DeleteObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/DeleteObjectRequest;
  .registers 2
  .line 26
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DeleteObjectRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
