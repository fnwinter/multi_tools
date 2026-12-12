.class public Lcom/baidubce/auth/DefaultBceCredentials;
.super Ljava/lang/Object;
.implements Lcom/baidubce/auth/BceCredentials;
.source "DefaultBceCredentials.java"

.field private final accessKeyId:Ljava/lang/String;

.field private final secretKey:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 5
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    const-string v0, "accessKeyId should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 37
    invoke-virtual { p1 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    xor-int/lit8 v0, v0, 1
    const-string v1, "accessKeyId should not be empty."
    invoke-static { v0, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 38
    const-string v0, "secretKey should not be null."
    invoke-static { p2, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 39
    invoke-virtual { p2 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    xor-int/lit8 v0, v0, 1
    const-string v1, "secretKey should not be empty."
    invoke-static { v0, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 40
    iput-object p1, p0, Lcom/baidubce/auth/DefaultBceCredentials;->accessKeyId:Ljava/lang/String;
  .line 41
    iput-object p2, p0, Lcom/baidubce/auth/DefaultBceCredentials;->secretKey:Ljava/lang/String;
    return-void
.end method

.method public getAccessKeyId()Ljava/lang/String;
  .registers 2
  .line 49
    iget-object v0, p0, Lcom/baidubce/auth/DefaultBceCredentials;->accessKeyId:Ljava/lang/String;
    return-object v0
.end method

.method public getSecretKey()Ljava/lang/String;
  .registers 2
  .line 57
    iget-object v0, p0, Lcom/baidubce/auth/DefaultBceCredentials;->secretKey:Ljava/lang/String;
    return-object v0
.end method
