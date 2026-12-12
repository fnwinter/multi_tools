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
  .registers 21
    move-object v0, p0
    move/from16 v1, p6
  .line 1282
    invoke-direct { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMMessage;-><init>()V
  .line 1284
    iput v1, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->type2Flags:I
  .line 1287
    invoke-static { p2 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1600(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 1289
    invoke-static { p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1700(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10
  .line 1292
    new-instance v11, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;
    move-object v3, v11
    move-object v4, v10
    move-object v5, p3
    move-object/from16 v6, p4
    move-object/from16 v7, p5
    move-object/from16 v8, p7
    move-object/from16 v9, p8
    invoke-direct/range { v3 .. v9 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;[B)V
    const/high16 v3, 128
    and-int/2addr v3, v1
    if-eqz v3, :L2
    if-eqz p8, :L2
    if-eqz p7, :L2
  :L0
  .line 1303
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMv2Response()[B
    move-result-object v3
    iput-object v3, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->ntResp:[B
  .line 1304
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMv2Response()[B
    move-result-object v3
    iput-object v3, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->lmResp:[B
    and-int/lit16 v3, v1, 128
    if-eqz v3, :L1
  .line 1306
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLanManagerSessionKey()[B
    move-result-object v3
    goto :L9
  :L1
  .line 1308
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMv2UserSessionKey()[B
    move-result-object v3
    goto :L9
  :L2
    const/high16 v3, 8
    and-int/2addr v3, v1
    if-eqz v3, :L4
  .line 1314
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLM2SessionResponse()[B
    move-result-object v3
    iput-object v3, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->ntResp:[B
  .line 1315
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLM2SessionResponse()[B
    move-result-object v3
    iput-object v3, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->lmResp:[B
    and-int/lit16 v3, v1, 128
    if-eqz v3, :L3
  .line 1317
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLanManagerSessionKey()[B
    move-result-object v3
    goto :L9
  :L3
  .line 1319
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLM2SessionResponseUserSessionKey()[B
    move-result-object v3
    goto :L9
  :L4
  .line 1322
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMResponse()[B
    move-result-object v3
    iput-object v3, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->ntResp:[B
  .line 1323
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMResponse()[B
    move-result-object v3
    iput-object v3, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->lmResp:[B
    and-int/lit16 v3, v1, 128
    if-eqz v3, :L5
  .line 1325
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLanManagerSessionKey()[B
    move-result-object v3
    goto :L9
  :L5
  .line 1327
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMUserSessionKey()[B
    move-result-object v3
  :L6
    goto :L9
  :L7
    const/4 v3, 0
  .line 1334
    new-array v3, v3, [B
    iput-object v3, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->ntResp:[B
  .line 1335
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMResponse()[B
    move-result-object v3
    iput-object v3, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->lmResp:[B
    and-int/lit16 v3, v1, 128
    if-eqz v3, :L8
  .line 1337
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLanManagerSessionKey()[B
    move-result-object v3
    goto :L9
  :L8
  .line 1339
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMUserSessionKey()[B
    move-result-object v3
  :L9
    and-int/lit8 v4, v1, 16
    const/4 v5, 0
    if-eqz v4, :L11
    const/high16 v4, 16384
    and-int/2addr v1, v4
    if-eqz v1, :L10
  .line 1345
    invoke-virtual { v11 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getSecondaryKey()[B
    move-result-object v1
    invoke-static { v1, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->RC4([B[B)[B
    move-result-object v1
    iput-object v1, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->sessionKey:[B
    goto :L12
  :L10
  .line 1347
    iput-object v3, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->sessionKey:[B
    goto :L12
  :L11
  .line 1350
    iput-object v5, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->sessionKey:[B
  :L12
  .line 1352
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object v1
    if-eqz v1, :L16
    if-eqz v2, :L13
  .line 1355
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v1
    goto :L14
  :L13
    move-object v1, v5
  :L14
    iput-object v1, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->hostBytes:[B
    if-eqz v10, :L15
  .line 1356
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
  .line 1357
    invoke-virtual { v10, v1 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v1
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v5
  :L15
    iput-object v5, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->domainBytes:[B
  .line 1358
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$1500()Ljava/nio/charset/Charset;
    move-result-object v1
    move-object v2, p3
    invoke-virtual { p3, v1 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v1
    iput-object v1, v0, Lcom/baidubce/auth/NTLMEngineImpl$Type3Message;->userBytes:[B
    return-void
  :L16
  .line 1353
    new-instance v1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    const-string v2, "Unicode not supported"
    invoke-direct { v1, v2 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;)V
    throw v1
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
