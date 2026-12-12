.class public Lcom/baidubce/services/bos/model/DeleteBucketRequest;
.super Lcom/baidubce/services/bos/model/GenericBucketRequest;
.source "DeleteBucketRequest.java"

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 29
    invoke-direct { p0, p1 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/DeleteBucketRequest;
  .registers 2
  .line 43
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DeleteBucketRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 21
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DeleteBucketRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/DeleteBucketRequest;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 21
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DeleteBucketRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/DeleteBucketRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/DeleteBucketRequest;
  .registers 2
  .line 33
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DeleteBucketRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
