.class public Lcom/baidubce/model/GenericAccountRequest;
.super Lcom/baidubce/model/AbstractBceRequest;
.source "GenericAccountRequest.java"

.method public constructor <init>()V
  .registers 1
  .line 20
    invoke-direct { p0 }, Lcom/baidubce/model/AbstractBceRequest;-><init>()V
    return-void
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 20
    invoke-virtual { p0, p1 }, Lcom/baidubce/model/GenericAccountRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/GenericAccountRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/GenericAccountRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/model/GenericAccountRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
