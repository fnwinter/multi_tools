.class Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;
.super Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;
.source "NTLMEngineImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/auth/NTLMEngineImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Type2Message"
.end annotation

.field protected challenge:[B

.field protected flags:I

.field protected target:Ljava/lang/String;

.field protected targetInfo:[B

.method constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 5
    const/4 v0, 2
  .line 1176
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;-><init>(Ljava/lang/String;I)V
    const/16 p1, 8
  .line 1193
    new-array p1, p1, [B
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->challenge:[B
    const/16 v0, 24
  .line 1194
    invoke-virtual { p0, p1, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->readBytes([BI)V
    const/16 p1, 20
  .line 1196
    invoke-virtual { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->readULong(I)I
    move-result v0
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->flags:I
    and-int/lit8 v0, v0, 1
    if-eqz v0, :L5
    const/4 v0, 0
  .line 1205
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->target:Ljava/lang/String;
  .line 1209
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->getMessageLength()I
    move-result v1
    if-lt v1, p1, :L3
    const/16 p1, 12
  .line 1210
    invoke-virtual { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->readSecurityBuffer(I)[B
    move-result-object p1
  .line 1211
    array-length v1, p1
    if-eqz v1, :L3
  :L0
  .line 1213
    new-instance v1, Ljava/lang/String;
    const-string v2, "UnicodeLittleUnmarked"
    invoke-direct { v1, p1, v2 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    iput-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->target:Ljava/lang/String;
  :L1
    goto :L3
  :L2
    move-exception p1
  .line 1215
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    invoke-virtual { p1 }, Ljava/io/UnsupportedEncodingException;->getMessage()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
  :L3
  .line 1221
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->targetInfo:[B
  .line 1223
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->getMessageLength()I
    move-result p1
    const/16 v0, 48
    if-lt p1, v0, :L4
    const/16 p1, 40
  .line 1224
    invoke-virtual { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->readSecurityBuffer(I)[B
    move-result-object p1
  .line 1225
    array-length v0, p1
    if-eqz v0, :L4
  .line 1226
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->targetInfo:[B
  :L4
    return-void
  :L5
  .line 1199
    new-instance p1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "NTLM type 2 message indicates no support for Unicode. Flags are: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->flags:I
  .line 1201
    invoke-static { v1 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method getChallenge()[B
  .registers 2
  .line 1235
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->challenge:[B
    return-object v0
.end method

.method getFlags()I
  .registers 2
  .line 1256
    iget v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->flags:I
    return v0
.end method

.method getTarget()Ljava/lang/String;
  .registers 2
  .line 1242
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->target:Ljava/lang/String;
    return-object v0
.end method

.method getTargetInfo()[B
  .registers 2
  .line 1249
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type2Message;->targetInfo:[B
    return-object v0
.end method
