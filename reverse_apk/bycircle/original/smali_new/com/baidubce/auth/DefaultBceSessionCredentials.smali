.class public Lcom/baidubce/auth/DefaultBceSessionCredentials;
.super Lcom/baidubce/auth/DefaultBceCredentials;
.implements Lcom/baidubce/auth/BceSessionCredentials;
.source "DefaultBceSessionCredentials.java"

.field private final sessionToken:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 10
    invoke-direct { p0, p1, p2 }, Lcom/baidubce/auth/DefaultBceCredentials;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 11
    const-string/jumbo p1, "token should not be null."
    invoke-static { p3, p1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 12
    invoke-virtual { p3 }, Ljava/lang/String;->isEmpty()Z
    move-result p1
    xor-int/lit8 p1, p1, 1
    const-string/jumbo p2, "token should not be empty."
    invoke-static { p1, p2 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 13
    iput-object p3, p0, Lcom/baidubce/auth/DefaultBceSessionCredentials;->sessionToken:Ljava/lang/String;
    return-void
.end method

.method public getSessionToken()Ljava/lang/String;
  .registers 2
  .line 22
    iget-object v0, p0, Lcom/baidubce/auth/DefaultBceSessionCredentials;->sessionToken:Ljava/lang/String;
    return-object v0
.end method
