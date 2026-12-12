.class Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;
.super Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;
.source "NTLMEngineImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/auth/NTLMEngineImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Type3Message"
.end annotation

.field protected domainBytes:[B

.field protected hostBytes:[B

.field protected lmResp:[B

.field protected ntResp:[B

.field protected sessionKey:[B

.field protected type2Flags:I

.field protected userBytes:[B

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BILjava/lang/String;[B)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .catch Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException; { :L0 .. :L6 } :L7
  .registers 16
  .line 1282
    invoke-direct { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;-><init>()V
  .line 1284
    iput p6, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->type2Flags:I
  .line 1287
    invoke-static { p2 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1600(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
  .line 1289
    invoke-static { p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1700(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 1292
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;
    move-object v2, p3
    move-object v3, p4
    move-object v4, p5
    move-object v5, p7
    move-object v6, p8
    invoke-direct/range { v0 .. v6 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;[B)V
    const/high16 p1, 128
    and-int/2addr p1, p6
    if-eqz p1, :L2
    if-eqz v6, :L2
    if-eqz v5, :L2
  :L0
  .line 1303
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMv2Response()[B
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->ntResp:[B
  .line 1304
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMv2Response()[B
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->lmResp:[B
    and-int/lit16 p1, p6, 128
    if-eqz p1, :L1
  .line 1306
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLanManagerSessionKey()[B
    move-result-object p1
    goto :L9
  :L1
  .line 1308
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMv2UserSessionKey()[B
    move-result-object p1
    goto :L9
  :L2
    const/high16 p1, 8
    and-int/2addr p1, p6
    if-eqz p1, :L4
  .line 1314
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLM2SessionResponse()[B
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->ntResp:[B
  .line 1315
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLM2SessionResponse()[B
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->lmResp:[B
    and-int/lit16 p1, p6, 128
    if-eqz p1, :L3
  .line 1317
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLanManagerSessionKey()[B
    move-result-object p1
    goto :L9
  :L3
  .line 1319
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLM2SessionResponseUserSessionKey()[B
    move-result-object p1
    goto :L9
  :L4
  .line 1322
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMResponse()[B
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->ntResp:[B
  .line 1323
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMResponse()[B
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->lmResp:[B
    and-int/lit16 p1, p6, 128
    if-eqz p1, :L5
  .line 1325
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLanManagerSessionKey()[B
    move-result-object p1
    goto :L9
  :L5
  .line 1327
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMUserSessionKey()[B
    move-result-object p1
  :L6
    goto :L9
  :L7
    const/4 p1, 0
  .line 1334
    new-array p1, p1, [B
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->ntResp:[B
  .line 1335
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMResponse()[B
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->lmResp:[B
    and-int/lit16 p1, p6, 128
    if-eqz p1, :L8
  .line 1337
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLanManagerSessionKey()[B
    move-result-object p1
    goto :L9
  :L8
  .line 1339
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMUserSessionKey()[B
    move-result-object p1
  :L9
    and-int/lit8 p3, p6, 16
    const/4 p4, 0
    if-eqz p3, :L11
    const/high16 p3, 16384
    and-int/2addr p3, p6
    if-eqz p3, :L10
  .line 1345
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getSecondaryKey()[B
    move-result-object p3
    invoke-static { p3, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->RC4([B[B)[B
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->sessionKey:[B
    goto :L12
  :L10
  .line 1347
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->sessionKey:[B
    goto :L12
  :L11
  .line 1350
    iput-object p4, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->sessionKey:[B
  :L12
  .line 1352
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object p1
    if-eqz p1, :L16
    if-eqz p2, :L13
  .line 1355
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p1
    goto :L14
  :L13
    move-object p1, p4
  :L14
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->hostBytes:[B
    if-eqz v1, :L15
  .line 1356
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
  .line 1357
    invoke-virtual { v1, p1 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p4
  :L15
    iput-object p4, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->domainBytes:[B
  .line 1358
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object p1
    invoke-virtual { v2, p1 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->userBytes:[B
    return-void
  :L16
  .line 1353
    new-instance p1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string p2, "Unicode not supported"
    invoke-direct { p1, p2 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method getResponse()Ljava/lang/String;
  .registers 14
  .line 1366
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->ntResp:[B
    array-length v0, v0
  .line 1367
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->lmResp:[B
    array-length v1, v1
  .line 1369
    iget-object v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->domainBytes:[B
    const/4 v3, 0
    if-eqz v2, :L0
    array-length v2, v2
    goto :L1
  :L0
    move v2, v3
  :L1
  .line 1370
    iget-object v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->hostBytes:[B
    if-eqz v4, :L2
    array-length v4, v4
    goto :L3
  :L2
    move v4, v3
  :L3
  .line 1371
    iget-object v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->userBytes:[B
    array-length v5, v5
  .line 1373
    iget-object v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->sessionKey:[B
    if-eqz v6, :L4
  .line 1374
    array-length v3, v6
  :L4
    add-int/lit8 v6, v1, 72
    add-int v7, v6, v0
    add-int v8, v7, v2
    add-int v9, v8, v5
    add-int v10, v9, v4
    add-int v11, v10, v3
    const/4 v12, 3
  .line 1389
    invoke-virtual { p0, v11, v12 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->prepareResponse(II)V
  .line 1392
    invoke-virtual { p0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1393
    invoke-virtual { p0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
    const/16 v1, 72
  .line 1396
    invoke-virtual { p0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addULong(I)V
  .line 1399
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1400
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1403
    invoke-virtual { p0, v6 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addULong(I)V
  .line 1406
    invoke-virtual { p0, v2 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1407
    invoke-virtual { p0, v2 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1410
    invoke-virtual { p0, v7 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addULong(I)V
  .line 1413
    invoke-virtual { p0, v5 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1414
    invoke-virtual { p0, v5 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1417
    invoke-virtual { p0, v8 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addULong(I)V
  .line 1420
    invoke-virtual { p0, v4 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1421
    invoke-virtual { p0, v4 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1424
    invoke-virtual { p0, v9 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addULong(I)V
  .line 1427
    invoke-virtual { p0, v3 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1428
    invoke-virtual { p0, v3 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1431
    invoke-virtual { p0, v10 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addULong(I)V
  .line 1434
    iget v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->type2Flags:I
    const v1, 524928
    and-int/2addr v1, v0
    const/high16 v2, 512
    or-int/2addr v1, v2
    const v2, 32768
    and-int/2addr v2, v0
    or-int/2addr v1, v2
    and-int/lit8 v2, v0, 32
    or-int/2addr v1, v2
    and-int/lit8 v2, v0, 16
    or-int/2addr v1, v2
    const/high16 v2, 8192
    and-int/2addr v2, v0
    or-int/2addr v1, v2
    const/high16 v2, -32768
    and-int/2addr v2, v0
    or-int/2addr v1, v2
    const/high16 v2, 16384
    and-int/2addr v2, v0
    or-int/2addr v1, v2
    const/high16 v2, 128
    and-int/2addr v2, v0
    or-int/2addr v1, v2
    and-int/lit8 v2, v0, 1
    or-int/2addr v1, v2
    and-int/lit8 v0, v0, 4
    or-int/2addr v0, v1
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addULong(I)V
    const/16 v0, 261
  .line 1462
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
    const/16 v0, 2600
  .line 1464
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addULong(I)V
    const/16 v0, 3840
  .line 1466
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addUShort(I)V
  .line 1469
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->lmResp:[B
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addBytes([B)V
  .line 1470
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->ntResp:[B
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addBytes([B)V
  .line 1471
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->domainBytes:[B
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addBytes([B)V
  .line 1472
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->userBytes:[B
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addBytes([B)V
  .line 1473
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->hostBytes:[B
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addBytes([B)V
  .line 1474
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->sessionKey:[B
    if-eqz v0, :L5
  .line 1475
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->addBytes([B)V
  :L5
  .line 1478
    invoke-super { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;->getResponse()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
