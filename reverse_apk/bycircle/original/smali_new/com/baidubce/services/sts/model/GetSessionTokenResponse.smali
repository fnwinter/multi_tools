.class public Lcom/baidubce/services/sts/model/GetSessionTokenResponse;
.super Lcom/baidubce/model/AbstractBceResponse;
.source "GetSessionTokenResponse.java"

.field private accessKeyId:Ljava/lang/String;

.field private expiration:Ljava/util/Date;

.field private secretAccessKey:Ljava/lang/String;

.field private sessionToken:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Lcom/baidubce/model/AbstractBceResponse;-><init>()V
    return-void
.end method

.method public getAccessKeyId()Ljava/lang/String;
  .registers 2
  .line 29
    iget-object v0, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->accessKeyId:Ljava/lang/String;
    return-object v0
.end method

.method public getExpiration()Ljava/util/Date;
  .registers 2
  .line 53
    iget-object v0, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->expiration:Ljava/util/Date;
    return-object v0
.end method

.method public getSecretAccessKey()Ljava/lang/String;
  .registers 2
  .line 37
    iget-object v0, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->secretAccessKey:Ljava/lang/String;
    return-object v0
.end method

.method public getSessionToken()Ljava/lang/String;
  .registers 2
  .line 45
    iget-object v0, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->sessionToken:Ljava/lang/String;
    return-object v0
.end method

.method public setAccessKeyId(Ljava/lang/String;)V
  .registers 2
  .line 33
    iput-object p1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->accessKeyId:Ljava/lang/String;
    return-void
.end method

.method public setExpiration(Ljava/util/Date;)V
  .registers 2
  .line 57
    iput-object p1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->expiration:Ljava/util/Date;
    return-void
.end method

.method public setSecretAccessKey(Ljava/lang/String;)V
  .registers 2
  .line 41
    iput-object p1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->secretAccessKey:Ljava/lang/String;
    return-void
.end method

.method public setSessionToken(Ljava/lang/String;)V
  .registers 2
  .line 49
    iput-object p1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->sessionToken:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 4
  .line 62
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Credentials{accessKeyId='"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 63
    iget-object v1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->accessKeyId:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "', secretAccessKey='"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 64
    iget-object v1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->secretAccessKey:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "', sessionToken='"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 65
    iget-object v1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->sessionToken:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "', expiration="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 66
    iget-object v1, p0, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;->expiration:Ljava/util/Date;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    const/16 v1, 125
  .line 67
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 68
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
