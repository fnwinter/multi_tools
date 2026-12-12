.class Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;
.super Ljava/lang/Object;
.source "NTLMEngineImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/auth/NTLMEngineImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "NTLMMessage"
.end annotation

.field private currentOutputPosition:I

.field private messageContents:[B

.method constructor <init>()V
  .registers 2
  .line 898
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 888
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    const/4 v0, 0
  .line 893
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->currentOutputPosition:I
    return-void
.end method

.method constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 6
  .line 904
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 888
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    const/4 v0, 0
  .line 893
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->currentOutputPosition:I
  .line 905
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1000()Ljava/nio/charset/Charset;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p1
    const/4 v1, 2
    invoke-static { p1, v1 }, Landroid/util/Base64;->decode([BI)[B
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
  .line 907
    array-length p1, p1
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1100()[B
    move-result-object v1
    array-length v1, v1
    if-lt p1, v1, :L4
  :L0
  .line 911
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1100()[B
    move-result-object p1
    array-length p1, p1
    if-ge v0, p1, :L2
  .line 912
    iget-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    aget-byte p1, p1, v0
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1100()[B
    move-result-object v1
    aget-byte v1, v1, v0
    if-ne p1, v1, :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 913
    new-instance p1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string p2, "NTLM message expected - instead got unrecognized bytes"
    invoke-direct { p1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 920
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1100()[B
    move-result-object p1
    array-length p1, p1
    invoke-virtual { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->readULong(I)I
    move-result p1
    if-ne p1, p2, :L3
  .line 926
    iget-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    array-length p1, p1
    iput p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->currentOutputPosition:I
    return-void
  :L3
  .line 922
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "NTLM type "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { p2 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v1, " message expected - instead got type "
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 923
    invoke-static { p1 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw v0
  :L4
  .line 908
    new-instance p1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string p2, "NTLM message decoding error - packet too short"
    invoke-direct { p1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method protected addByte(B)V
  .registers 4
  .line 1005
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->currentOutputPosition:I
    aput-byte p1, v0, v1
    add-int/lit8 v1, v1, 1
  .line 1006
    iput v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->currentOutputPosition:I
    return-void
.end method

.method protected addBytes([B)V
  .registers 7
    if-nez p1, :L0
    return-void
  :L0
  .line 1018
    array-length v0, p1
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L2
    aget-byte v2, p1, v1
  .line 1019
    iget-object v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->currentOutputPosition:I
    aput-byte v2, v3, v4
    add-int/lit8 v4, v4, 1
  .line 1020
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->currentOutputPosition:I
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    return-void
.end method

.method protected addULong(I)V
  .registers 3
    and-int/lit16 v0, p1, 255
    int-to-byte v0, v0
  .line 1036
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->addByte(B)V
    shr-int/lit8 v0, p1, 8
    and-int/lit16 v0, v0, 255
    int-to-byte v0, v0
  .line 1037
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->addByte(B)V
    shr-int/lit8 v0, p1, 16
    and-int/lit16 v0, v0, 255
    int-to-byte v0, v0
  .line 1038
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->addByte(B)V
    shr-int/lit8 p1, p1, 24
    and-int/lit16 p1, p1, 255
    int-to-byte p1, p1
  .line 1039
    invoke-virtual { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->addByte(B)V
    return-void
.end method

.method protected addUShort(I)V
  .registers 3
    and-int/lit16 v0, p1, 255
    int-to-byte v0, v0
  .line 1028
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->addByte(B)V
    shr-int/lit8 p1, p1, 8
    and-int/lit16 p1, p1, 255
    int-to-byte p1, p1
  .line 1029
    invoke-virtual { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->addByte(B)V
    return-void
.end method

.method protected getMessageLength()I
  .registers 2
  .line 941
    iget v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->currentOutputPosition:I
    return v0
.end method

.method protected getPreambleLength()I
  .registers 2
  .line 934
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1100()[B
    move-result-object v0
    array-length v0, v0
    add-int/lit8 v0, v0, 4
    return v0
.end method

.method getResponse()Ljava/lang/String;
  .registers 5
  .line 1050
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    array-length v1, v0
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->currentOutputPosition:I
    if-le v1, v2, :L0
  .line 1051
    new-array v1, v2, [B
    const/4 v3, 0
  .line 1052
    invoke-static { v0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    move-object v0, v1
  :L0
    const/4 v1, 2
  .line 1057
    invoke-static { v0, v1 }, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method protected prepareResponse(II)V
  .registers 3
  .line 993
    new-array p1, p1, [B
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    const/4 p1, 0
  .line 994
    iput p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->currentOutputPosition:I
  .line 995
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1100()[B
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->addBytes([B)V
  .line 996
    invoke-virtual { p0, p2 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->addULong(I)V
    return-void
.end method

.method protected readByte(I)B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 5
  .line 948
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    array-length v1, v0
    add-int/lit8 v2, p1, 1
    if-lt v1, v2, :L0
  .line 951
    aget-byte p1, v0, p1
    return p1
  :L0
  .line 949
    new-instance p1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string v0, "NTLM: Message too short"
    invoke-direct { p1, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method protected readBytes([BI)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 6
  .line 958
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    array-length v1, v0
    array-length v2, p1
    add-int/2addr v2, p2
    if-lt v1, v2, :L0
    const/4 v1, 0
  .line 961
    array-length v2, p1
    invoke-static { v0, p2, p1, v1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-void
  :L0
  .line 959
    new-instance p1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string p2, "NTLM: Message too short"
    invoke-direct { p1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method protected readSecurityBuffer(I)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 982
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    invoke-static { v0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1400([BI)[B
    move-result-object p1
    return-object p1
.end method

.method protected readULong(I)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 975
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    invoke-static { v0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1300([BI)I
    move-result p1
    return p1
.end method

.method protected readUShort(I)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 968
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->messageContents:[B
    invoke-static { v0, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1200([BI)I
    move-result p1
    return p1
.end method
