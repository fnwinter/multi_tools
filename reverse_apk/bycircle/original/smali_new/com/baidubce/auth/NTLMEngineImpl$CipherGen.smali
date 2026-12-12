.class public Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;
.super Ljava/lang/Object;
.source "NTLMEngineImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/auth/NTLMEngineImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 12
  name = "CipherGen"
.end annotation

.field protected final challenge:[B

.field protected clientChallenge:[B

.field protected clientChallenge2:[B

.field protected final domain:Ljava/lang/String;

.field protected lanManagerSessionKey:[B

.field protected lm2SessionResponse:[B

.field protected lmHash:[B

.field protected lmResponse:[B

.field protected lmUserSessionKey:[B

.field protected lmv2Hash:[B

.field protected lmv2Response:[B

.field protected ntlm2SessionResponse:[B

.field protected ntlm2SessionResponseUserSessionKey:[B

.field protected ntlmHash:[B

.field protected ntlmResponse:[B

.field protected ntlmUserSessionKey:[B

.field protected ntlmv2Blob:[B

.field protected ntlmv2Hash:[B

.field protected ntlmv2Response:[B

.field protected ntlmv2UserSessionKey:[B

.field protected final password:Ljava/lang/String;

.field protected secondaryKey:[B

.field protected final target:Ljava/lang/String;

.field protected final targetInformation:[B

.field protected timestamp:[B

.field protected final user:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;[B)V
  .registers 18
    const/4 v9, 0
    const/4 v10, 0
    const/4 v7, 0
    const/4 v8, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
    move-object/from16 v5, p5
    move-object/from16 v6, p6
  .line 342
    invoke-direct/range { v0 .. v10 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;[B[B[B[B[B)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[BLjava/lang/String;[B[B[B[B[B)V
  .registers 12
  .line 327
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 307
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmHash:[B
  .line 308
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmResponse:[B
  .line 309
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmHash:[B
  .line 310
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmResponse:[B
  .line 311
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Hash:[B
  .line 312
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmv2Hash:[B
  .line 313
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmv2Response:[B
  .line 314
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Blob:[B
  .line 315
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Response:[B
  .line 316
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlm2SessionResponse:[B
  .line 317
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lm2SessionResponse:[B
  .line 318
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmUserSessionKey:[B
  .line 319
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmUserSessionKey:[B
  .line 320
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2UserSessionKey:[B
  .line 321
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlm2SessionResponseUserSessionKey:[B
  .line 322
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lanManagerSessionKey:[B
  .line 328
    iput-object p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->domain:Ljava/lang/String;
  .line 329
    iput-object p5, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->target:Ljava/lang/String;
  .line 330
    iput-object p2, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->user:Ljava/lang/String;
  .line 331
    iput-object p3, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->password:Ljava/lang/String;
  .line 332
    iput-object p4, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->challenge:[B
  .line 333
    iput-object p6, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->targetInformation:[B
  .line 334
    iput-object p7, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->clientChallenge:[B
  .line 335
    iput-object p8, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->clientChallenge2:[B
  .line 336
    iput-object p9, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->secondaryKey:[B
  .line 337
    iput-object p10, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->timestamp:[B
    return-void
.end method

.method public getClientChallenge()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 350
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->clientChallenge:[B
    if-nez v0, :L0
  .line 351
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$000()[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->clientChallenge:[B
  :L0
  .line 353
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->clientChallenge:[B
    return-object v0
.end method

.method public getClientChallenge2()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 361
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->clientChallenge2:[B
    if-nez v0, :L0
  .line 362
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$000()[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->clientChallenge2:[B
  :L0
  .line 364
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->clientChallenge2:[B
    return-object v0
.end method

.method public getLM2SessionResponse()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 5
  .line 511
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lm2SessionResponse:[B
    if-nez v0, :L0
  .line 512
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getClientChallenge()[B
    move-result-object v0
    const/16 v1, 24
  .line 513
    new-array v1, v1, [B
    iput-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lm2SessionResponse:[B
  .line 514
    array-length v2, v0
    const/4 v3, 0
    invoke-static { v0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 515
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lm2SessionResponse:[B
    array-length v0, v0
    array-length v2, v1
    invoke-static { v1, v0, v2, v3 }, Ljava/util/Arrays;->fill([BIIB)V
  :L0
  .line 517
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lm2SessionResponse:[B
    return-object v0
.end method

.method public getLMHash()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 383
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmHash:[B
    if-nez v0, :L0
  .line 384
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->password:Ljava/lang/String;
    invoke-static { v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$200(Ljava/lang/String;)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmHash:[B
  :L0
  .line 386
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmHash:[B
    return-object v0
.end method

.method public getLMResponse()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 394
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmResponse:[B
    if-nez v0, :L0
  .line 395
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMHash()[B
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->challenge:[B
    invoke-static { v0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$300([B[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmResponse:[B
  :L0
  .line 397
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmResponse:[B
    return-object v0
.end method

.method public getLMUserSessionKey()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 6
  .line 525
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmUserSessionKey:[B
    if-nez v0, :L0
    const/16 v0, 16
  .line 526
    new-array v1, v0, [B
    iput-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmUserSessionKey:[B
  .line 527
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMHash()[B
    move-result-object v1
    iget-object v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmUserSessionKey:[B
    const/4 v3, 0
    const/16 v4, 8
    invoke-static { v1, v3, v2, v3, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 528
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmUserSessionKey:[B
    invoke-static { v1, v4, v0, v3 }, Ljava/util/Arrays;->fill([BIIB)V
  :L0
  .line 530
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmUserSessionKey:[B
    return-object v0
.end method

.method public getLMv2Hash()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 4
  .line 427
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmv2Hash:[B
    if-nez v0, :L0
  .line 428
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->domain:Ljava/lang/String;
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->user:Ljava/lang/String;
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMHash()[B
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$500(Ljava/lang/String;Ljava/lang/String;[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmv2Hash:[B
  :L0
  .line 430
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmv2Hash:[B
    return-object v0
.end method

.method public getLMv2Response()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 4
  .line 489
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmv2Response:[B
    if-nez v0, :L0
  .line 490
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMv2Hash()[B
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->challenge:[B
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getClientChallenge()[B
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$800([B[B[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmv2Response:[B
  :L0
  .line 492
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lmv2Response:[B
    return-object v0
.end method

.method public getLanManagerSessionKey()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 8
  .line 581
    const-string v0, "DES/ECB/NoPadding"
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lanManagerSessionKey:[B
    if-nez v1, :L3
    const/16 v1, 14
  :L0
  .line 583
    new-array v2, v1, [B
  .line 584
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMHash()[B
    move-result-object v3
    const/16 v4, 8
    const/4 v5, 0
    invoke-static { v3, v5, v2, v5, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    const/16 v3, -67
  .line 585
    invoke-static { v2, v4, v1, v3 }, Ljava/util/Arrays;->fill([BIIB)V
  .line 586
    invoke-static { v2, v5 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$900([BI)Ljava/security/Key;
    move-result-object v1
    const/4 v3, 7
  .line 587
    invoke-static { v2, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$900([BI)Ljava/security/Key;
    move-result-object v2
  .line 588
    new-array v3, v4, [B
  .line 589
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLMResponse()[B
    move-result-object v6
    invoke-static { v6, v5, v3, v5, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 590
    invoke-static { v0 }, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object v4
    const/4 v6, 1
  .line 591
    invoke-virtual { v4, v6, v1 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
  .line 592
    invoke-virtual { v4, v3 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object v1
  .line 593
    invoke-static { v0 }, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object v0
  .line 594
    invoke-virtual { v0, v6, v2 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
  .line 595
    invoke-virtual { v0, v3 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object v0
    const/16 v2, 16
  .line 596
    new-array v2, v2, [B
    iput-object v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lanManagerSessionKey:[B
  .line 597
    array-length v3, v1
    invoke-static { v1, v5, v2, v5, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 598
    iget-object v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lanManagerSessionKey:[B
    array-length v1, v1
    array-length v3, v0
    invoke-static { v0, v5, v2, v1, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 600
    new-instance v1, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    invoke-virtual { v0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v1
  :L3
  .line 603
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->lanManagerSessionKey:[B
    return-object v0
.end method

.method public getNTLM2SessionResponse()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 4
  .line 500
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlm2SessionResponse:[B
    if-nez v0, :L0
  .line 501
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMHash()[B
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->challenge:[B
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getClientChallenge()[B
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->ntlm2SessionResponse([B[B[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlm2SessionResponse:[B
  :L0
  .line 503
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlm2SessionResponse:[B
    return-object v0
.end method

.method public getNTLM2SessionResponseUserSessionKey()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 6
  .line 565
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlm2SessionResponseUserSessionKey:[B
    if-nez v0, :L0
  .line 566
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getLM2SessionResponse()[B
    move-result-object v0
  .line 567
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->challenge:[B
    array-length v2, v1
    array-length v3, v0
    add-int/2addr v2, v3
    new-array v2, v2, [B
  .line 568
    array-length v3, v1
    const/4 v4, 0
    invoke-static { v1, v4, v2, v4, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 569
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->challenge:[B
    array-length v1, v1
    array-length v3, v0
    invoke-static { v0, v4, v2, v1, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 571
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMUserSessionKey()[B
    move-result-object v0
    invoke-static { v2, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->hmacMD5([B[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlm2SessionResponseUserSessionKey:[B
  :L0
  .line 573
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlm2SessionResponseUserSessionKey:[B
    return-object v0
.end method

.method public getNTLMHash()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 405
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmHash:[B
    if-nez v0, :L0
  .line 406
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->password:Ljava/lang/String;
    invoke-static { v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$400(Ljava/lang/String;)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmHash:[B
  :L0
  .line 408
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmHash:[B
    return-object v0
.end method

.method public getNTLMResponse()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 416
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmResponse:[B
    if-nez v0, :L0
  .line 417
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMHash()[B
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->challenge:[B
    invoke-static { v0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$300([B[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmResponse:[B
  :L0
  .line 419
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmResponse:[B
    return-object v0
.end method

.method public getNTLMUserSessionKey()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 3
  .line 538
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmUserSessionKey:[B
    if-nez v0, :L0
  .line 539
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;
    invoke-direct { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;-><init>()V
  .line 540
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMHash()[B
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->update([B)V
  .line 541
    invoke-virtual { v0 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->getOutput()[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmUserSessionKey:[B
  :L0
  .line 543
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmUserSessionKey:[B
    return-object v0
.end method

.method public getNTLMv2Blob()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 4
  .line 467
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Blob:[B
    if-nez v0, :L0
  .line 468
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getClientChallenge2()[B
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->targetInformation:[B
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getTimestamp()[B
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$700([B[B[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Blob:[B
  :L0
  .line 470
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Blob:[B
    return-object v0
.end method

.method public getNTLMv2Hash()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 4
  .line 438
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Hash:[B
    if-nez v0, :L0
  .line 439
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->domain:Ljava/lang/String;
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->user:Ljava/lang/String;
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMHash()[B
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$600(Ljava/lang/String;Ljava/lang/String;[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Hash:[B
  :L0
  .line 441
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Hash:[B
    return-object v0
.end method

.method public getNTLMv2Response()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 4
  .line 478
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Response:[B
    if-nez v0, :L0
  .line 479
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMv2Hash()[B
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->challenge:[B
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMv2Blob()[B
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->access$800([B[B[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Response:[B
  :L0
  .line 481
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2Response:[B
    return-object v0
.end method

.method public getNTLMv2UserSessionKey()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 6
  .line 551
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2UserSessionKey:[B
    if-nez v0, :L0
  .line 552
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMv2Hash()[B
    move-result-object v0
    const/16 v1, 16
  .line 553
    new-array v2, v1, [B
  .line 554
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->getNTLMv2Response()[B
    move-result-object v3
    const/4 v4, 0
    invoke-static { v3, v4, v2, v4, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 555
    invoke-static { v2, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->hmacMD5([B[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2UserSessionKey:[B
  :L0
  .line 557
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->ntlmv2UserSessionKey:[B
    return-object v0
.end method

.method public getSecondaryKey()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/baidubce/auth/NTLMEngineImpl$NTLMEngineException;
    }
  .end annotation
  .registers 2
  .line 372
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->secondaryKey:[B
    if-nez v0, :L0
  .line 373
    invoke-static { }, Lcom/baidubce/auth/NTLMEngineImpl;->access$100()[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->secondaryKey:[B
  :L0
  .line 375
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->secondaryKey:[B
    return-object v0
.end method

.method public getTimestamp()[B
  .registers 7
  .line 448
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->timestamp:[B
    if-nez v0, :L1
  .line 449
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    const-wide v2, 11644473600000L
    add-long/2addr v0, v2
    const-wide/16 v2, 10000
    mul-long/2addr v0, v2
    const/16 v2, 8
  .line 453
    new-array v3, v2, [B
    iput-object v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->timestamp:[B
    const/4 v3, 0
  :L0
    if-ge v3, v2, :L1
  .line 455
    iget-object v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->timestamp:[B
    long-to-int v5, v0
    int-to-byte v5, v5
    aput-byte v5, v4, v3
    ushr-long/2addr v0, v2
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
  .line 459
    iget-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$CipherGen;->timestamp:[B
    return-object v0
.end method
