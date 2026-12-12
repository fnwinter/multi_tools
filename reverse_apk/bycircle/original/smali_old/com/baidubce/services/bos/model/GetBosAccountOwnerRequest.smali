.class public Lcom/baidubce/services/bos/model/GetBosAccountOwnerRequest;
.super Lcom/baidubce/model/AbstractBceRequest;
.source "GetBosAccountOwnerRequest.java"

.method public constructor <init>()V
  .registers 1
  .line 18
    invoke-direct { p0 }, Lcom/baidubce/model/AbstractBceRequest;-><init>()V
    return-void
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 18
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetBosAccountOwnerRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/GetBosAccountOwnerRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/GetBosAccountOwnerRequest;
  .registers 2
  .line 20
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetBosAccountOwnerRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
