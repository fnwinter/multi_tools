.class Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;
.super Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;
.source "NTLMEngineImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/auth/NTLMEngineImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Type1Message"
.end annotation

.field private final domainBytes:[B

.field private final hostBytes:[B

.method constructor <init>()V
  .registers 2
  .line 1087
    invoke-direct { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;-><init>()V
    const/4 v0, 0
  .line 1088
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->hostBytes:[B
  .line 1089
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->domainBytes:[B
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 5
  .line 1071
    invoke-direct { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;-><init>()V
  .line 1072
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object v0
    if-eqz v0, :L3
  .line 1076
    invoke-static { p2 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1600(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
  .line 1078
    invoke-static { p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1700(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    const/4 v0, 0
    if-eqz p2, :L0
  .line 1081
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object v1
    invoke-virtual { p2, v1 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p2
    goto :L1
  :L0
    move-object p2, v0
  :L1
    iput-object p2, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->hostBytes:[B
    if-eqz p1, :L2
  .line 1082
    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
  .line 1083
    invoke-virtual { p1, p2 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v0
  :L2
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->domainBytes:[B
    return-void
  :L3
  .line 1073
    new-instance p1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string p2, "Unicode not supported"
    invoke-direct { p1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method getResponse()Ljava/lang/String;
  .registers 3
    const/4 v0, 1
    const/16 v1, 40
  .line 1104
    invoke-virtual { p0, v1, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->prepareResponse(II)V
    const v0, -1576500735
  .line 1107
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addULong(I)V
    const/4 v0, 0
  .line 1132
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addUShort(I)V
  .line 1133
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addUShort(I)V
  .line 1136
    invoke-virtual { p0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addULong(I)V
  .line 1139
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addUShort(I)V
  .line 1140
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addUShort(I)V
  .line 1143
    invoke-virtual { p0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addULong(I)V
    const/16 v0, 261
  .line 1146
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addUShort(I)V
    const/16 v0, 2600
  .line 1148
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addULong(I)V
    const/16 v0, 3840
  .line 1150
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addUShort(I)V
  .line 1153
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->hostBytes:[B
    if-eqz v0, :L0
  .line 1154
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addBytes([B)V
  :L0
  .line 1157
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->domainBytes:[B
    if-eqz v0, :L1
  .line 1158
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type1Message;->addBytes([B)V
  :L1
  .line 1161
    invoke-super { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->getResponse()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
