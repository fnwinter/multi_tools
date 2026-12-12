.class public abstract Lcom/baidubce/model/AbstractBceRequest;
.super Ljava/lang/Object;
.source "AbstractBceRequest.java"

.field private credentials:Lcom/baidubce/auth/BceCredentials;

.method public constructor <init>()V
  .registers 1
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getRequestCredentials()Lcom/baidubce/auth/BceCredentials;
  .registers 2
  .line 35
    iget-object v0, p0, Lcom/baidubce/model/AbstractBceRequest;->credentials:Lcom/baidubce/auth/BceCredentials;
    return-object v0
.end method

.method public setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
  .registers 2
  .line 46
    iput-object p1, p0, Lcom/baidubce/model/AbstractBceRequest;->credentials:Lcom/baidubce/auth/BceCredentials;
    return-void
.end method

.method public abstract withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
.end method
