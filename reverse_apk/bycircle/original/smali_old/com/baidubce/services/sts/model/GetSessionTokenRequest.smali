.class public Lcom/baidubce/services/sts/model/GetSessionTokenRequest;
.super Lcom/baidubce/model/AbstractBceRequest;
.source "GetSessionTokenRequest.java"

.field private acl:Ljava/lang/String;

.field private durationSeconds:Ljava/lang/Integer;

.method public constructor <init>()V
  .registers 2
  .line 18
    invoke-direct { p0 }, Lcom/baidubce/model/AbstractBceRequest;-><init>()V
    const v0, 43200
  .line 19
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->durationSeconds:Ljava/lang/Integer;
    return-void
.end method

.method public getAcl()Ljava/lang/String;
  .registers 2
  .line 43
    iget-object v0, p0, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->acl:Ljava/lang/String;
    return-object v0
.end method

.method public getDurationSeconds()Ljava/lang/Integer;
  .registers 2
  .line 30
    iget-object v0, p0, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->durationSeconds:Ljava/lang/Integer;
    return-object v0
.end method

.method public setAcl(Ljava/lang/String;)V
  .registers 2
  .line 47
    iput-object p1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->acl:Ljava/lang/String;
    return-void
.end method

.method public setDurationSeconds(Ljava/lang/Integer;)V
  .registers 2
  .line 34
    iput-object p1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->durationSeconds:Ljava/lang/Integer;
    return-void
.end method

.method public withAcl(Ljava/lang/String;)Lcom/baidubce/services/sts/model/GetSessionTokenRequest;
  .registers 2
  .line 51
    iput-object p1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->acl:Ljava/lang/String;
    return-object p0
.end method

.method public withDurationSeconds(Ljava/lang/Integer;)Lcom/baidubce/services/sts/model/GetSessionTokenRequest;
  .registers 2
  .line 38
    iput-object p1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->durationSeconds:Ljava/lang/Integer;
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 18
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/sts/model/GetSessionTokenRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/sts/model/GetSessionTokenRequest;
  .registers 2
  .line 25
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
