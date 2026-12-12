.class public Lcom/baidubce/services/bos/model/DoesBucketExistRequest;
.super Lcom/baidubce/services/bos/model/GenericBucketRequest;
.source "DoesBucketExistRequest.java"

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 20
    invoke-direct { p0, p1 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/DoesBucketExistRequest;
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DoesBucketExistRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 17
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DoesBucketExistRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/DoesBucketExistRequest;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 17
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DoesBucketExistRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/DoesBucketExistRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/DoesBucketExistRequest;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/DoesBucketExistRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
