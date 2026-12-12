.class public Lcom/baidubce/services/bos/model/GetBucketLocationRequest;
.super Lcom/baidubce/services/bos/model/GenericBucketRequest;
.source "GetBucketLocationRequest.java"

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 18
    invoke-direct { p0, p1 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 9
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetBucketLocationRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GetBucketLocationRequest;
    move-result-object p1
    return-object p1
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GetBucketLocationRequest;
  .registers 2
  .line 27
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetBucketLocationRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 9
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetBucketLocationRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/GetBucketLocationRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/GetBucketLocationRequest;
  .registers 2
  .line 22
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetBucketLocationRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
