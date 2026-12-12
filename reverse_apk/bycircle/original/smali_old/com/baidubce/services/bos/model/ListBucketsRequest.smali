.class public Lcom/baidubce/services/bos/model/ListBucketsRequest;
.super Lcom/baidubce/model/AbstractBceRequest;
.source "ListBucketsRequest.java"

.method public constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Lcom/baidubce/model/AbstractBceRequest;-><init>()V
    return-void
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 21
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListBucketsRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/ListBucketsRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/ListBucketsRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListBucketsRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
