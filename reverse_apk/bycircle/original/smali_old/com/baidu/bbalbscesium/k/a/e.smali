.class public final Lcom/baidu/bbalbscesium/k/a/e;
.super Ljava/lang/Object;
.source ""

.field private final static k:I = 0

.field private final static l:I = 1

.field private final static m:I = 2

.field private final static n:I = 3

.field private final static o:I = 4

.field private final static p:I = 5

.field private final static q:I = 6

.field private a:[B

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:Lcom/baidu/bbalbscesium/k/a/i;

.field private h:Lcom/baidu/bbalbscesium/k/a/f;

.field private i:I

.field private j:Z

.method public constructor <init>(Lcom/baidu/bbalbscesium/k/a/b;I)V
  .registers 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/a/e;->a:[B
    const/4 v1, 0
    iput v1, p0, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    iput v1, p0, Lcom/baidu/bbalbscesium/k/a/e;->e:I
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    const/4 v0, 1
    iput v0, p0, Lcom/baidu/bbalbscesium/k/a/e;->i:I
    iput-boolean v1, p0, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    iput p2, p0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    iput p2, p0, Lcom/baidu/bbalbscesium/k/a/e;->c:I
    iput p2, p0, Lcom/baidu/bbalbscesium/k/a/e;->f:I
    mul-int/lit8 p2, p2, 2
    new-array p2, p2, [B
    iput-object p2, p0, Lcom/baidu/bbalbscesium/k/a/e;->a:[B
    new-instance p2, Lcom/baidu/bbalbscesium/k/a/d;
    invoke-direct { p2, p1 }, Lcom/baidu/bbalbscesium/k/a/d;-><init>(Lcom/baidu/bbalbscesium/k/a/b;)V
    iput-object p2, p0, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    new-instance p1, Lcom/baidu/bbalbscesium/k/a/h;
    iget p2, p0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    invoke-direct { p1, p2 }, Lcom/baidu/bbalbscesium/k/a/h;-><init>(I)V
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    return-void
.end method

.method private a([BI[BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/IllegalBlockSizeException;
    }
  .end annotation
  .registers 14
    if-eqz p1, :L5
    if-nez p5, :L0
    goto/16 :L5
  :L0
    iget v0, p0, Lcom/baidu/bbalbscesium/k/a/e;->i:I
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-eq v0, v1, :L2
    iget v1, p0, Lcom/baidu/bbalbscesium/k/a/e;->c:I
    rem-int v1, p5, v1
    if-eqz v1, :L2
    const/4 v1, 6
    if-eq v0, v1, :L2
    iget-object p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    const-string p2, " bytes"
    if-eqz p1, :L1
    new-instance p1, Ljavax/crypto/IllegalBlockSizeException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string p4, "Input length (with padding) not multiple of "
    invoke-direct { p3, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget p4, p0, Lcom/baidu/bbalbscesium/k/a/e;->c:I
    invoke-virtual { p3, p4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljavax/crypto/IllegalBlockSizeException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    new-instance p1, Ljavax/crypto/IllegalBlockSizeException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string p4, "Input length not multiple of "
    invoke-direct { p3, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget p4, p0, Lcom/baidu/bbalbscesium/k/a/e;->c:I
    invoke-virtual { p3, p4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljavax/crypto/IllegalBlockSizeException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
    iget-boolean v0, p0, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    if-eqz v0, :L3
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    move-object v2, p1
    move v3, p2
    move v4, p5
    move-object v5, p3
    move v6, p4
    invoke-virtual/range { v1 .. v6 }, Lcom/baidu/bbalbscesium/k/a/f;->b([BII[BI)V
    goto :L4
  :L3
    iget-object v2, p0, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    move-object v3, p1
    move v4, p2
    move v5, p5
    move-object v6, p3
    move v7, p4
    invoke-virtual/range { v2 .. v7 }, Lcom/baidu/bbalbscesium/k/a/f;->d([BII[BI)V
  :L4
    return p5
  :L5
    const/4 p1, 0
    return p1
.end method

.method static a(Ljava/security/Key;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;
    }
  .end annotation
  .registers 3
    if-eqz p0, :L2
    invoke-interface { p0 }, Ljava/security/Key;->getFormat()Ljava/lang/String;
    move-result-object v0
    const-string v1, "RAW"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p0 }, Ljava/security/Key;->getEncoded()[B
    move-result-object p0
    if-eqz p0, :L0
    return-object p0
  :L0
    new-instance p0, Ljava/security/InvalidKeyException;
    const-string v0, "RAW key bytes missing"
    invoke-direct { p0, v0 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p0
  :L1
    new-instance p0, Ljava/security/InvalidKeyException;
    const-string v0, "Wrong format: RAW bytes needed"
    invoke-direct { p0, v0 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p0
  :L2
    new-instance p0, Ljava/security/InvalidKeyException;
    const-string v0, "No key given"
    invoke-direct { p0, v0 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method a(I)I
  .registers 5
    iget v0, p0, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    add-int/2addr v0, p1
    iget-object p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    if-nez p1, :L0
    return v0
  :L0
    iget-boolean v1, p0, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    if-eqz v1, :L1
    return v0
  :L1
    iget v1, p0, Lcom/baidu/bbalbscesium/k/a/e;->c:I
    iget v2, p0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    if-eq v1, v2, :L3
    iget p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->f:I
    if-ge v0, p1, :L2
    return p1
  :L2
    add-int v1, v0, v2
    sub-int/2addr v0, p1
    rem-int/2addr v0, v2
    sub-int/2addr v1, v0
    return v1
  :L3
    invoke-interface { p1, v0 }, Lcom/baidu/bbalbscesium/k/a/i;->a(I)I
    move-result p1
    add-int/2addr v0, p1
    return v0
.end method

.method a([BII[BI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/IllegalBlockSizeException;,
      Ljavax/crypto/ShortBufferException;,
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 21
    move-object v6, p0
    move/from16 v0, p3
    move-object/from16 v7, p4
    iget v1, v6, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    add-int v5, v1, v0
    iget v1, v6, Lcom/baidu/bbalbscesium/k/a/e;->c:I
    iget v2, v6, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    const/4 v8, 0
    if-eq v1, v2, :L1
    iget v1, v6, Lcom/baidu/bbalbscesium/k/a/e;->f:I
    if-ge v5, v1, :L0
    sub-int/2addr v1, v5
    goto :L3
  :L0
    sub-int v1, v5, v1
    rem-int/2addr v1, v2
    sub-int v1, v2, v1
    goto :L3
  :L1
    iget-object v1, v6, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    if-eqz v1, :L2
    invoke-interface { v1, v5 }, Lcom/baidu/bbalbscesium/k/a/i;->a(I)I
    move-result v1
    goto :L3
  :L2
    move v1, v8
  :L3
    if-lez v1, :L5
    iget v2, v6, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    if-eq v1, v2, :L5
    iget-object v2, v6, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    if-eqz v2, :L5
    iget-boolean v2, v6, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    if-nez v2, :L4
    goto :L5
  :L4
    new-instance v0, Ljavax/crypto/IllegalBlockSizeException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Input length must be multiple of "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v2, v6, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " when decrypting with padded cipher"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljavax/crypto/IllegalBlockSizeException;-><init>(Ljava/lang/String;)V
    throw v0
  :L5
    iget-boolean v2, v6, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    if-nez v2, :L6
    iget-object v3, v6, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    if-eqz v3, :L6
    add-int v3, v5, v1
    move v9, v3
    goto :L7
  :L6
    move v9, v5
  :L7
    if-eqz v7, :L26
    array-length v3, v7
    sub-int v3, v3, p5
    const-string v10, " bytes needed"
    const-string v11, " bytes given, "
    const-string v12, "Output buffer too short: "
    if-eqz v2, :L8
    iget-object v4, v6, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    if-nez v4, :L9
  :L8
    if-lt v3, v9, :L25
  :L9
    if-eqz v2, :L10
    iget v4, v6, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    sub-int v4, v9, v4
    if-lt v3, v4, :L25
  :L10
    iget v4, v6, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    if-nez v4, :L12
    if-nez v2, :L11
    iget-object v2, v6, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    if-eqz v2, :L11
    goto :L12
  :L11
    move-object/from16 v1, p1
    move/from16 v2, p2
    goto :L16
  :L12
    new-array v2, v9, [B
    if-eqz v4, :L13
    iget-object v13, v6, Lcom/baidu/bbalbscesium/k/a/e;->a:[B
    invoke-static { v13, v8, v2, v8, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L13
    if-eqz v0, :L14
    iget v4, v6, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    move-object/from16 v13, p1
    move/from16 v14, p2
    invoke-static { v13, v14, v2, v4, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L14
    iget-boolean v0, v6, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    if-nez v0, :L15
    iget-object v0, v6, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    if-eqz v0, :L15
    invoke-interface { v0, v2, v5, v1 }, Lcom/baidu/bbalbscesium/k/a/i;->b([BII)V
  :L15
    move-object v1, v2
    move v2, v8
  :L16
    iget-boolean v0, v6, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    if-eqz v0, :L22
    if-ge v3, v9, :L17
    iget-object v0, v6, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    invoke-virtual { v0 }, Lcom/baidu/bbalbscesium/k/a/f;->g()V
  :L17
    new-array v9, v5, [B
    const/4 v4, 0
    move-object v0, p0
    move-object v3, v9
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/k/a/e;->a([BI[BII)I
    move-result v0
    iget-object v1, v6, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    if-eqz v1, :L19
    invoke-interface { v1, v9, v8, v0 }, Lcom/baidu/bbalbscesium/k/a/i;->a([BII)I
    move-result v0
    if-ltz v0, :L18
    goto :L19
  :L18
    new-instance v0, Ljavax/crypto/BadPaddingException;
    const-string v1, "Given final block not properly padded"
    invoke-direct { v0, v1 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw v0
  :L19
    array-length v1, v7
    sub-int v1, v1, p5
    if-lt v1, v0, :L21
    move v1, v8
  :L20
    if-ge v1, v0, :L23
    add-int v2, p5, v1
    aget-byte v3, v9, v1
    aput-byte v3, v7, v2
    add-int/lit8 v1, v1, 1
    goto :L20
  :L21
    iget-object v1, v6, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    invoke-virtual { v1 }, Lcom/baidu/bbalbscesium/k/a/f;->f()V
    new-instance v1, Ljavax/crypto/ShortBufferException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v12 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    array-length v3, v7
    sub-int v3, v3, p5
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljavax/crypto/ShortBufferException;-><init>(Ljava/lang/String;)V
    throw v1
  :L22
    move-object v0, p0
    move-object/from16 v3, p4
    move/from16 v4, p5
    move v5, v9
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/bbalbscesium/k/a/e;->a([BI[BII)I
    move-result v0
  :L23
    iput v8, v6, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    iget v1, v6, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    iput v1, v6, Lcom/baidu/bbalbscesium/k/a/e;->f:I
    iget v1, v6, Lcom/baidu/bbalbscesium/k/a/e;->i:I
    if-eqz v1, :L24
    iget-object v1, v6, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    invoke-virtual { v1 }, Lcom/baidu/bbalbscesium/k/a/f;->e()V
  :L24
    return v0
  :L25
    new-instance v0, Ljavax/crypto/ShortBufferException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v12 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v9 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljavax/crypto/ShortBufferException;-><init>(Ljava/lang/String;)V
    throw v0
  :L26
    new-instance v0, Ljavax/crypto/ShortBufferException;
    const-string v1, "Output buffer is null"
    invoke-direct { v0, v1 }, Ljavax/crypto/ShortBufferException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method a([BLjava/lang/String;)Ljava/security/Key;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;
    }
  .end annotation
  .catch Ljavax/crypto/BadPaddingException; { :L0 .. :L1 } :L3
  .catch Ljavax/crypto/IllegalBlockSizeException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
    array-length v0, p1
    const/4 v1, 0
    invoke-virtual { p0, p1, v1, v0 }, Lcom/baidu/bbalbscesium/k/a/e;->a([BII)[B
    move-result-object p1
  :L1
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;
    invoke-direct { v0, p1, p2 }, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V
    return-object v0
  :L2
    new-instance p1, Ljava/security/InvalidKeyException;
    const-string p2, "The wrapped key does not have the correct length"
    invoke-direct { p1, p2 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
    new-instance p1, Ljava/security/InvalidKeyException;
    const-string p2, "The wrapped key is not padded correctly"
    invoke-direct { p1, p2 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public a(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;Ljava/security/SecureRandom;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;,
      Ljava/security/InvalidAlgorithmParameterException;
    }
  .end annotation
  .registers 9
    const/4 v0, 2
    if-eq p1, v0, :L1
    const/4 v0, 4
    if-ne p1, v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    iput-boolean v0, p0, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    invoke-static { p2 }, Lcom/baidu/bbalbscesium/k/a/e;->a(Ljava/security/Key;)[B
    move-result-object p2
    if-nez p3, :L3
    const/4 p3, 0
    goto :L7
  :L3
    instance-of v0, p3, Ljavax/crypto/spec/IvParameterSpec;
    const-string v1, " bytes long"
    const-string v2, "Wrong IV length: must be "
    if-eqz v0, :L5
    check-cast p3, Ljavax/crypto/spec/IvParameterSpec;
    invoke-virtual { p3 }, Ljavax/crypto/spec/IvParameterSpec;->getIV()[B
    move-result-object p3
    if-eqz p3, :L4
    array-length v0, p3
    iget v3, p0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    if-ne v0, v3, :L4
    goto :L7
  :L4
    new-instance p1, Ljava/security/InvalidAlgorithmParameterException;
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget p3, p0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
    instance-of v0, p3, Ljavax/crypto/spec/RC2ParameterSpec;
    if-eqz v0, :L8
    check-cast p3, Ljavax/crypto/spec/RC2ParameterSpec;
    invoke-virtual { p3 }, Ljavax/crypto/spec/RC2ParameterSpec;->getIV()[B
    move-result-object p3
    if-eqz p3, :L7
    array-length v0, p3
    iget v3, p0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    if-ne v0, v3, :L6
    goto :L7
  :L6
    new-instance p1, Ljava/security/InvalidAlgorithmParameterException;
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget p3, p0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V
    throw p1
  :L7
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/baidu/bbalbscesium/k/a/e;->a(I[B[BLjava/security/SecureRandom;)V
    return-void
  :L8
    new-instance p1, Ljava/security/InvalidAlgorithmParameterException;
    const-string p2, "Wrong parameter type: IV expected"
    invoke-direct { p1, p2 }, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public a(I[B[BLjava/security/SecureRandom;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;,
      Ljava/security/InvalidAlgorithmParameterException;
    }
  .end annotation
  .registers 7
    const/4 v0, 2
    const/4 v1, 0
    if-eq p1, v0, :L1
    const/4 v0, 4
    if-ne p1, v0, :L0
    goto :L1
  :L0
    move p1, v1
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    iput-boolean p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    iget v0, p0, Lcom/baidu/bbalbscesium/k/a/e;->i:I
    if-nez v0, :L4
    if-nez p3, :L3
    goto :L7
  :L3
    new-instance p1, Ljava/security/InvalidAlgorithmParameterException;
    const-string p2, "ECB mode cannot use IV"
    invoke-direct { p1, p2 }, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
    if-nez p3, :L7
    if-nez p1, :L6
    if-nez p4, :L5
    sget-object p4, Lcom/baidu/bbalbscesium/k/a/c;->b:Ljava/security/SecureRandom;
  :L5
    iget p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    new-array p3, p1, [B
    invoke-virtual { p4, p3 }, Ljava/security/SecureRandom;->nextBytes([B)V
    goto :L7
  :L6
    new-instance p1, Ljava/security/InvalidAlgorithmParameterException;
    const-string p2, "Parameters missing"
    invoke-direct { p1, p2 }, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V
    throw p1
  :L7
    iput v1, p0, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    iget p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    iput p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->f:I
    iget-object p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    iget-boolean p4, p0, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    const-string v0, ""
    invoke-virtual { p1, p4, v0, p2, p3 }, Lcom/baidu/bbalbscesium/k/a/f;->a(ZLjava/lang/String;[B[B)V
    return-void
.end method

.method a(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/NoSuchAlgorithmException;
    }
  .end annotation
  .registers 5
    if-eqz p1, :L1
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    invoke-virtual { v1 }, Lcom/baidu/bbalbscesium/k/a/f;->b()Lcom/baidu/bbalbscesium/k/a/b;
    move-result-object v1
    const-string v2, "CBC"
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p1, 1
    iput p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->i:I
    new-instance p1, Lcom/baidu/bbalbscesium/k/a/d;
    invoke-direct { p1, v1 }, Lcom/baidu/bbalbscesium/k/a/d;-><init>(Lcom/baidu/bbalbscesium/k/a/b;)V
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    return-void
  :L0
    new-instance v0, Ljava/security/NoSuchAlgorithmException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Cipher mode: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " not found"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/security/NoSuchAlgorithmException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    new-instance p1, Ljava/security/NoSuchAlgorithmException;
    const-string v0, "null mode"
    invoke-direct { p1, v0 }, Ljava/security/NoSuchAlgorithmException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public a([BII)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/IllegalBlockSizeException;,
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .catch Ljavax/crypto/ShortBufferException; { :L0 .. :L1 } :L4
  .catch Ljavax/crypto/ShortBufferException; { :L2 .. :L3 } :L3
  .registers 12
  :L0
    invoke-virtual { p0, p3 }, Lcom/baidu/bbalbscesium/k/a/e;->a(I)I
    move-result v0
    new-array v7, v0, [B
    const/4 v6, 0
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v4, p3
    move-object v5, v7
    invoke-virtual/range { v1 .. v6 }, Lcom/baidu/bbalbscesium/k/a/e;->a([BII[BI)I
    move-result p1
    if-ge p1, v0, :L5
    new-array p2, p1, [B
  :L1
    if-eqz p1, :L3
    const/4 p3, 0
  :L2
    invoke-static { v7, p3, p2, p3, p1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L3
    move-object v7, p2
    goto :L5
  :L4
    const/4 p1, 0
    move-object v7, p1
  :L5
    return-object v7
.end method

.method b([BII[BI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/ShortBufferException;
    }
  .end annotation
  .registers 19
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move-object/from16 v7, p4
    iget v3, v0, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    add-int v4, v3, p3
    iget v5, v0, Lcom/baidu/bbalbscesium/k/a/e;->e:I
    sub-int/2addr v4, v5
    iget-object v5, v0, Lcom/baidu/bbalbscesium/k/a/e;->g:Lcom/baidu/bbalbscesium/k/a/i;
    if-eqz v5, :L0
    iget-boolean v5, v0, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    if-eqz v5, :L0
    iget v5, v0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    sub-int/2addr v4, v5
  :L0
    const/4 v9, 0
    if-lez v4, :L1
    iget v5, v0, Lcom/baidu/bbalbscesium/k/a/e;->c:I
    rem-int v5, v4, v5
    sub-int/2addr v4, v5
    move v10, v4
    goto :L2
  :L1
    move v10, v9
  :L2
    if-eqz v7, :L14
    array-length v4, v7
    sub-int v4, v4, p5
    if-lt v4, v10, :L14
    if-eqz v10, :L11
    new-array v4, v10, [B
    sub-int v5, v10, v3
    if-gez v5, :L3
    move v11, v9
    move v12, v10
    goto :L4
  :L3
    move v12, v3
    move v11, v5
  :L4
    if-eqz v3, :L5
    iget-object v3, v0, Lcom/baidu/bbalbscesium/k/a/e;->a:[B
    invoke-static { v3, v9, v4, v9, v12 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L5
    if-lez v11, :L6
    invoke-static { p1, p2, v4, v12, v11 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L6
    iget-boolean v3, v0, Lcom/baidu/bbalbscesium/k/a/e;->j:Z
    if-eqz v3, :L7
    iget-object v3, v0, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    const/4 v5, 0
    move v6, v10
    move-object/from16 v7, p4
    move/from16 v8, p5
    invoke-virtual/range { v3 .. v8 }, Lcom/baidu/bbalbscesium/k/a/f;->a([BII[BI)V
    goto :L8
  :L7
    iget-object v3, v0, Lcom/baidu/bbalbscesium/k/a/e;->h:Lcom/baidu/bbalbscesium/k/a/f;
    const/4 v5, 0
    move v6, v10
    move-object/from16 v7, p4
    move/from16 v8, p5
    invoke-virtual/range { v3 .. v8 }, Lcom/baidu/bbalbscesium/k/a/f;->c([BII[BI)V
  :L8
    iget v3, v0, Lcom/baidu/bbalbscesium/k/a/e;->c:I
    iget v4, v0, Lcom/baidu/bbalbscesium/k/a/e;->b:I
    if-eq v3, v4, :L10
    iget v3, v0, Lcom/baidu/bbalbscesium/k/a/e;->f:I
    if-ge v10, v3, :L9
    sub-int/2addr v3, v10
    iput v3, v0, Lcom/baidu/bbalbscesium/k/a/e;->f:I
    goto :L10
  :L9
    sub-int v3, v10, v3
    rem-int/2addr v3, v4
    sub-int/2addr v4, v3
    iput v4, v0, Lcom/baidu/bbalbscesium/k/a/e;->f:I
  :L10
    sub-int v3, p3, v11
    add-int/2addr v2, v11
    iget v4, v0, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    sub-int/2addr v4, v12
    iput v4, v0, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    if-lez v4, :L12
    iget-object v5, v0, Lcom/baidu/bbalbscesium/k/a/e;->a:[B
    invoke-static { v5, v12, v5, v9, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    goto :L12
  :L11
    move/from16 v3, p3
  :L12
    if-lez v3, :L13
    iget-object v4, v0, Lcom/baidu/bbalbscesium/k/a/e;->a:[B
    iget v5, v0, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    invoke-static { p1, v2, v4, v5, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L13
    iget v1, v0, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    add-int/2addr v1, v3
    iput v1, v0, Lcom/baidu/bbalbscesium/k/a/e;->d:I
    return v10
  :L14
    new-instance v1, Ljavax/crypto/ShortBufferException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Output buffer must be (at least) "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " bytes long"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljavax/crypto/ShortBufferException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method b(Ljava/security/Key;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/IllegalBlockSizeException;,
      Ljava/security/InvalidKeyException;
    }
  .end annotation
  .catch Ljavax/crypto/BadPaddingException; { :L0 .. :L2 } :L2
  .registers 4
  :L0
    invoke-interface { p1 }, Ljava/security/Key;->getEncoded()[B
    move-result-object p1
    if-eqz p1, :L1
    array-length v0, p1
    if-eqz v0, :L1
    array-length v0, p1
    const/4 v1, 0
    invoke-virtual { p0, p1, v1, v0 }, Lcom/baidu/bbalbscesium/k/a/e;->a([BII)[B
    move-result-object p1
    goto :L3
  :L1
    new-instance p1, Ljava/security/InvalidKeyException;
    const-string v0, "Cannot get an encoding of the key to be wrapped"
    invoke-direct { p1, v0 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
    const/4 p1, 0
  :L3
    return-object p1
.end method

.method public b([BII)[B
  .catch Ljavax/crypto/ShortBufferException; { :L0 .. :L2 } :L5
  .catch Ljavax/crypto/ShortBufferException; { :L3 .. :L4 } :L4
  .registers 12
  :L0
    invoke-virtual { p0, p3 }, Lcom/baidu/bbalbscesium/k/a/e;->a(I)I
    move-result v0
    new-array v7, v0, [B
    const/4 v6, 0
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v4, p3
    move-object v5, v7
    invoke-virtual/range { v1 .. v6 }, Lcom/baidu/bbalbscesium/k/a/e;->b([BII[BI)I
    move-result p1
    if-ne p1, v0, :L1
    goto :L6
  :L1
    new-array p2, p1, [B
  :L2
    const/4 p3, 0
  :L3
    invoke-static { v7, p3, p2, p3, p1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L4
    move-object v7, p2
    goto :L6
  :L5
    const/4 v7, 0
  :L6
    return-object v7
.end method
