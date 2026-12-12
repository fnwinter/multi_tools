.class public final Lcom/baidu/bbalbscesium/k/d/f;
.super Ljava/lang/Object;
.source ""

.field public final static h:I = 1

.field public final static i:I = 2

.field public final static j:I = 3

.field public final static k:I = 4

.field private final static l:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "[B>;"
    }
  .end annotation
.end field

.field private final a:I

.field private final b:I

.field private c:Ljava/security/SecureRandom;

.field private final d:I

.field private e:Ljava/security/MessageDigest;

.field private f:Ljava/security/MessageDigest;

.field private g:[B

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    invoke-static { v0 }, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v0
    sput-object v0, Lcom/baidu/bbalbscesium/k/d/f;->l:Ljava/util/Map;
    return-void
.end method

.method private constructor <init>(IILjava/security/SecureRandom;Ljavax/crypto/spec/OAEPParameterSpec;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;,
      Ljava/security/InvalidAlgorithmParameterException;
    }
  .end annotation
  .catch Ljava/security/NoSuchAlgorithmException; { :L0 .. :L3 } :L3
  .catch Ljava/security/NoSuchAlgorithmException; { :L5 .. :L6 } :L8
  .registers 9
    const-string v0, "Unsupported pSource algo: "
    const-string v1, "Unsupported MGF algo: "
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput p1, p0, Lcom/baidu/bbalbscesium/k/d/f;->a:I
    iput p2, p0, Lcom/baidu/bbalbscesium/k/d/f;->b:I
    iput-object p3, p0, Lcom/baidu/bbalbscesium/k/d/f;->c:Ljava/security/SecureRandom;
    const/16 p3, 64
    if-lt p2, p3, :L13
    const/4 p3, 1
    if-eq p1, p3, :L12
    const/4 p3, 2
    if-eq p1, p3, :L12
    const/4 v2, 3
    if-eq p1, v2, :L11
    const/4 v2, 4
    if-ne p1, v2, :L10
    const-string p1, "SHA-1"
    if-eqz p4, :L4
  :L0
    invoke-virtual { p4 }, Ljavax/crypto/spec/OAEPParameterSpec;->getDigestAlgorithm()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p4 }, Ljavax/crypto/spec/OAEPParameterSpec;->getMGFAlgorithm()Ljava/lang/String;
    move-result-object v2
    const-string v3, "MGF1"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L2
    invoke-virtual { p4 }, Ljavax/crypto/spec/OAEPParameterSpec;->getMGFParameters()Ljava/security/spec/AlgorithmParameterSpec;
    move-result-object v1
    check-cast v1, Ljava/security/spec/MGF1ParameterSpec;
    invoke-virtual { v1 }, Ljava/security/spec/MGF1ParameterSpec;->getDigestAlgorithm()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p4 }, Ljavax/crypto/spec/OAEPParameterSpec;->getPSource()Ljavax/crypto/spec/PSource;
    move-result-object p4
    invoke-virtual { p4 }, Ljavax/crypto/spec/PSource;->getAlgorithm()Ljava/lang/String;
    move-result-object v2
    const-string v3, "PSpecified"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L1
    check-cast p4, Ljavax/crypto/spec/PSource$PSpecified;
    invoke-virtual { p4 }, Ljavax/crypto/spec/PSource$PSpecified;->getValue()[B
    move-result-object p4
    move-object v0, p4
    move-object p4, p1
    move-object p1, v1
    goto :L5
  :L1
    new-instance p2, Ljava/security/InvalidAlgorithmParameterException;
    new-instance p3, Ljava/lang/StringBuilder;
    invoke-direct { p3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-direct { p2, p3 }, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V
    throw p2
  :L2
    new-instance p2, Ljava/security/InvalidAlgorithmParameterException;
    new-instance p3, Ljava/lang/StringBuilder;
    invoke-direct { p3, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-direct { p2, p3 }, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V
    throw p2
  :L3
    move-exception p2
    goto :L9
  :L4
    const/4 p4, 0
    move-object v0, p4
    move-object p4, p1
  :L5
    invoke-static { p4 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v1
    iput-object v1, p0, Lcom/baidu/bbalbscesium/k/d/f;->e:Ljava/security/MessageDigest;
    invoke-static { p1 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v1
    iput-object v1, p0, Lcom/baidu/bbalbscesium/k/d/f;->f:Ljava/security/MessageDigest;
  :L6
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/d/f;->e:Ljava/security/MessageDigest;
    invoke-static { v1, v0 }, Lcom/baidu/bbalbscesium/k/d/f;->a(Ljava/security/MessageDigest;[B)[B
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->g:[B
    array-length v0, v0
    sub-int/2addr p2, p3
    mul-int/2addr v0, p3
    sub-int/2addr p2, v0
    iput p2, p0, Lcom/baidu/bbalbscesium/k/d/f;->d:I
    if-lez p2, :L7
    return-void
  :L7
    new-instance p2, Ljava/security/InvalidKeyException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string v0, "Key is too short for encryption using OAEPPadding with "
    invoke-direct { p3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string p4, " and MGF1"
    invoke-virtual { p3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p2
  :L8
    move-exception p2
    move-object p1, p4
  :L9
    new-instance p3, Ljava/security/InvalidKeyException;
    new-instance p4, Ljava/lang/StringBuilder;
    const-string v0, "Digest "
    invoke-direct { p4, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p4, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p4, " not available"
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p3, p1, p2 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p3
  :L10
    new-instance p2, Ljava/security/InvalidKeyException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string p4, "Invalid padding: "
    invoke-direct { p3, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p2
  :L11
    iput p2, p0, Lcom/baidu/bbalbscesium/k/d/f;->d:I
    return-void
  :L12
    add-int/lit8 p2, p2, -11
    iput p2, p0, Lcom/baidu/bbalbscesium/k/d/f;->d:I
    return-void
  :L13
    new-instance p1, Ljava/security/InvalidKeyException;
    const-string p2, "Padded size must be at least 64"
    invoke-direct { p1, p2 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public static a(II)Lcom/baidu/bbalbscesium/k/d/f;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;,
      Ljava/security/InvalidAlgorithmParameterException;
    }
  .end annotation
  .registers 4
    new-instance v0, Lcom/baidu/bbalbscesium/k/d/f;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, v1, v1 }, Lcom/baidu/bbalbscesium/k/d/f;-><init>(IILjava/security/SecureRandom;Ljavax/crypto/spec/OAEPParameterSpec;)V
    return-object v0
.end method

.method public static a(IILjava/security/SecureRandom;)Lcom/baidu/bbalbscesium/k/d/f;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;,
      Ljava/security/InvalidAlgorithmParameterException;
    }
  .end annotation
  .registers 5
    new-instance v0, Lcom/baidu/bbalbscesium/k/d/f;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, p2, v1 }, Lcom/baidu/bbalbscesium/k/d/f;-><init>(IILjava/security/SecureRandom;Ljavax/crypto/spec/OAEPParameterSpec;)V
    return-object v0
.end method

.method public static a(IILjava/security/SecureRandom;Ljavax/crypto/spec/OAEPParameterSpec;)Lcom/baidu/bbalbscesium/k/d/f;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;,
      Ljava/security/InvalidAlgorithmParameterException;
    }
  .end annotation
  .registers 5
    new-instance v0, Lcom/baidu/bbalbscesium/k/d/f;
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/baidu/bbalbscesium/k/d/f;-><init>(IILjava/security/SecureRandom;Ljavax/crypto/spec/OAEPParameterSpec;)V
    return-object v0
.end method

.method private a([BII[BII)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .catch Ljava/security/DigestException; { :L1 .. :L2 } :L5
  .registers 14
    const/4 v0, 4
    new-array v0, v0, [B
    const/16 v1, 20
    new-array v2, v1, [B
  :L0
    if-lez p6, :L6
    iget-object v3, p0, Lcom/baidu/bbalbscesium/k/d/f;->f:Ljava/security/MessageDigest;
    invoke-virtual { v3, p1, p2, p3 }, Ljava/security/MessageDigest;->update([BII)V
    iget-object v3, p0, Lcom/baidu/bbalbscesium/k/d/f;->f:Ljava/security/MessageDigest;
    invoke-virtual { v3, v0 }, Ljava/security/MessageDigest;->update([B)V
  :L1
    iget-object v3, p0, Lcom/baidu/bbalbscesium/k/d/f;->f:Ljava/security/MessageDigest;
    const/4 v4, 0
    invoke-virtual { v3, v2, v4, v1 }, Ljava/security/MessageDigest;->digest([BII)I
  :L2
    if-ge v4, v1, :L3
    if-lez p6, :L3
    add-int/lit8 v3, p5, 1
    aget-byte v5, p4, p5
    add-int/lit8 v6, v4, 1
    aget-byte v4, v2, v4
    xor-int/2addr v4, v5
    int-to-byte v4, v4
    aput-byte v4, p4, p5
    add-int/lit8 p6, p6, -1
    move p5, v3
    move v4, v6
    goto :L2
  :L3
    if-lez p6, :L0
    const/4 v3, 3
  :L4
    aget-byte v4, v0, v3
    add-int/lit8 v4, v4, 1
    int-to-byte v4, v4
    aput-byte v4, v0, v3
    if-nez v4, :L0
    if-lez v3, :L0
    add-int/lit8 v3, v3, -1
    goto :L4
  :L5
    move-exception p1
    new-instance p2, Ljavax/crypto/BadPaddingException;
    invoke-virtual { p1 }, Ljava/security/DigestException;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p2
  :L6
    return-void
.end method

.method private static a(Ljava/security/MessageDigest;[B)[B
  .registers 4
    if-eqz p1, :L1
    array-length v0, p1
    if-nez v0, :L0
    goto :L1
  :L0
    invoke-virtual { p0, p1 }, Ljava/security/MessageDigest;->digest([B)[B
    move-result-object p0
    return-object p0
  :L1
    invoke-virtual { p0 }, Ljava/security/MessageDigest;->getAlgorithm()Ljava/lang/String;
    move-result-object p1
    sget-object v0, Lcom/baidu/bbalbscesium/k/d/f;->l:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [B
    if-nez v1, :L2
    invoke-virtual { p0 }, Ljava/security/MessageDigest;->digest()[B
    move-result-object p0
    invoke-interface { v0, p1, p0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object p0
  :L2
    return-object v1
.end method

.method private b([B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 10
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->c:Ljava/security/SecureRandom;
    if-nez v0, :L0
    sget-object v0, Lcom/baidu/bbalbscesium/k/d/b;->a:Ljava/security/SecureRandom;
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->c:Ljava/security/SecureRandom;
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->g:[B
    array-length v4, v0
    new-array v0, v4, [B
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/d/f;->c:Ljava/security/SecureRandom;
    invoke-virtual { v1, v0 }, Ljava/security/SecureRandom;->nextBytes([B)V
    iget v1, p0, Lcom/baidu/bbalbscesium/k/d/f;->b:I
    new-array v2, v1, [B
    const/4 v3, 0
    const/4 v5, 1
    invoke-static { v0, v3, v2, v5, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    add-int/lit8 v6, v4, 1
    sub-int v7, v1, v6
    iget v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->b:I
    array-length v1, p1
    sub-int/2addr v0, v1
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/d/f;->g:[B
    invoke-static { v1, v3, v2, v6, v4 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    add-int/lit8 v1, v0, -1
    aput-byte v5, v2, v1
    array-length v1, p1
    invoke-static { p1, v3, v2, v0, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    const/4 v3, 1
    move-object v5, v2
    move-object v1, p0
    invoke-direct/range { v1 .. v7 }, Lcom/baidu/bbalbscesium/k/d/f;->a([BII[BII)V
    move v3, v6
    const/4 v6, 1
    move v1, v7
    move v7, v4
    move v4, v1
    move-object v1, p0
    invoke-direct/range { v1 .. v7 }, Lcom/baidu/bbalbscesium/k/d/f;->a([BII[BII)V
    return-object v2
.end method

.method private c([B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 8
    iget v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->b:I
    new-array v1, v0, [B
    array-length v2, p1
    sub-int/2addr v0, v2
    array-length v2, p1
    const/4 v3, 0
    invoke-static { p1, v3, v1, v0, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    iget v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->b:I
    add-int/lit8 v0, v0, -3
    array-length p1, p1
    sub-int/2addr v0, p1
    aput-byte v3, v1, v3
    iget p1, p0, Lcom/baidu/bbalbscesium/k/d/f;->a:I
    int-to-byte v2, p1
    const/4 v3, 1
    aput-byte v2, v1, v3
    const/4 v2, -1
    const/4 v4, 2
    if-ne p1, v3, :L1
  :L0
    add-int/lit8 p1, v0, -1
    if-lez v0, :L7
    add-int/lit8 v0, v4, 1
    aput-byte v2, v1, v4
    move v4, v0
    move v0, p1
    goto :L0
  :L1
    iget-object p1, p0, Lcom/baidu/bbalbscesium/k/d/f;->c:Ljava/security/SecureRandom;
    if-nez p1, :L2
    sget-object p1, Lcom/baidu/bbalbscesium/k/d/b;->a:Ljava/security/SecureRandom;
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/d/f;->c:Ljava/security/SecureRandom;
  :L2
    const/16 p1, 64
    new-array p1, p1, [B
  :L3
    add-int/lit8 v3, v0, -1
    if-lez v0, :L7
  :L4
    if-gez v2, :L5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->c:Ljava/security/SecureRandom;
    invoke-virtual { v0, p1 }, Ljava/security/SecureRandom;->nextBytes([B)V
    const/16 v2, 63
  :L5
    add-int/lit8 v0, v2, -1
    aget-byte v2, p1, v2
    and-int/lit16 v2, v2, 255
    if-eqz v2, :L6
    add-int/lit8 v5, v4, 1
    int-to-byte v2, v2
    aput-byte v2, v1, v4
    move v2, v0
    move v0, v3
    move v4, v5
    goto :L3
  :L6
    move v2, v0
    goto :L4
  :L7
    return-object v1
.end method

.method private e([B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 11
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->g:[B
    array-length v4, v0
    const/4 v0, 0
    aget-byte v1, p1, v0
    if-nez v1, :L7
    add-int/lit8 v3, v4, 1
    array-length v1, p1
    sub-int v7, v1, v3
    const/4 v6, 1
    move-object v5, p1
    move v1, v7
    move v7, v4
    move v4, v1
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v1 .. v7 }, Lcom/baidu/bbalbscesium/k/d/f;->a([BII[BII)V
    move v8, v7
    move v7, v4
    move v4, v8
    const/4 p1, 1
    move-object v5, v2
    move v6, v3
    move v3, p1
    invoke-direct/range { v1 .. v7 }, Lcom/baidu/bbalbscesium/k/d/f;->a([BII[BII)V
    move v3, v6
    move p1, v0
  :L0
    if-ge p1, v4, :L2
    iget-object v5, v1, Lcom/baidu/bbalbscesium/k/d/f;->g:[B
    aget-byte v5, v5, p1
    add-int v6, v3, p1
    aget-byte v6, v2, v6
    if-ne v5, v6, :L1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L1
    new-instance p1, Ljavax/crypto/BadPaddingException;
    const-string v0, "lHash mismatch"
    invoke-direct { p1, v0 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
    add-int/2addr v3, v4
  :L3
    aget-byte p1, v2, v3
    if-nez p1, :L5
    add-int/lit8 v3, v3, 1
    array-length p1, v2
    if-ge v3, p1, :L4
    goto :L3
  :L4
    new-instance p1, Ljavax/crypto/BadPaddingException;
    const-string v0, "Padding string not terminated"
    invoke-direct { p1, v0 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
    const/4 v4, 1
    add-int/2addr v3, v4
    if-ne p1, v4, :L6
    array-length p1, v2
    sub-int/2addr p1, v3
    new-array v4, p1, [B
    invoke-static { v2, v3, v4, v0, p1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v4
  :L6
    new-instance p1, Ljavax/crypto/BadPaddingException;
    const-string v0, "Padding string not terminated by 0x01 byte"
    invoke-direct { p1, v0 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p1
  :L7
    move-object v1, p0
    new-instance p1, Ljavax/crypto/BadPaddingException;
    const-string v0, "Data must start with zero"
    invoke-direct { p1, v0 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private f([B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 8
    const/4 v0, 0
    aget-byte v1, p1, v0
    if-nez v1, :L7
    const/4 v1, 1
    aget-byte v2, p1, v1
    iget v3, p0, Lcom/baidu/bbalbscesium/k/d/f;->a:I
    if-ne v2, v3, :L6
    const/4 v2, 2
  :L0
    add-int/lit8 v3, v2, 1
    aget-byte v2, p1, v2
    const/16 v4, 255
    and-int/2addr v2, v4
    if-nez v2, :L2
    array-length v1, p1
    sub-int/2addr v1, v3
    iget v2, p0, Lcom/baidu/bbalbscesium/k/d/f;->d:I
    if-gt v1, v2, :L1
    new-array v2, v1, [B
    array-length v3, p1
    sub-int/2addr v3, v1
    invoke-static { p1, v3, v2, v0, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v2
  :L1
    new-instance p1, Ljavax/crypto/BadPaddingException;
    const-string v0, "Padding string too short"
    invoke-direct { p1, v0 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
    array-length v5, p1
    if-eq v3, v5, :L5
    iget v5, p0, Lcom/baidu/bbalbscesium/k/d/f;->a:I
    if-ne v5, v1, :L4
    if-ne v2, v4, :L3
    goto :L4
  :L3
    new-instance p1, Ljavax/crypto/BadPaddingException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Padding byte not 0xff: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
    move v2, v3
    goto :L0
  :L5
    new-instance p1, Ljavax/crypto/BadPaddingException;
    const-string v0, "Padding string not terminated"
    invoke-direct { p1, v0 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p1
  :L6
    new-instance v0, Ljavax/crypto/BadPaddingException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Blocktype mismatch: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    aget-byte p1, p1, v1
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw v0
  :L7
    new-instance p1, Ljavax/crypto/BadPaddingException;
    const-string v0, "Data must start with zero"
    invoke-direct { p1, v0 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public a()I
  .registers 2
    iget v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->d:I
    return v0
.end method

.method public a([B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 5
    array-length v0, p1
    iget v1, p0, Lcom/baidu/bbalbscesium/k/d/f;->d:I
    const/4 v2, 1
    if-gt v0, v1, :L3
    iget v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->a:I
    if-eq v0, v2, :L2
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-eq v0, v1, :L1
    const/4 v1, 4
    if-ne v0, v1, :L0
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/k/d/f;->b([B)[B
    move-result-object p1
    return-object p1
  :L0
    new-instance p1, Ljava/lang/AssertionError;
    invoke-direct { p1 }, Ljava/lang/AssertionError;-><init>()V
    throw p1
  :L1
    return-object p1
  :L2
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/k/d/f;->c([B)[B
    move-result-object p1
    return-object p1
  :L3
    new-instance p1, Ljavax/crypto/BadPaddingException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Data must be shorter than "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidu/bbalbscesium/k/d/f;->d:I
    add-int/2addr v1, v2
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " bytes"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public a([BII)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 4
    invoke-static { p1, p2, p3 }, Lcom/baidu/bbalbscesium/k/d/b;->a([BII)[B
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/baidu/bbalbscesium/k/d/f;->a([B)[B
    move-result-object p1
    return-object p1
.end method

.method public b([BII)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 4
    invoke-static { p1, p2, p3 }, Lcom/baidu/bbalbscesium/k/d/b;->a([BII)[B
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/baidu/bbalbscesium/k/d/f;->d([B)[B
    move-result-object p1
    return-object p1
.end method

.method public d([B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 4
    array-length v0, p1
    iget v1, p0, Lcom/baidu/bbalbscesium/k/d/f;->b:I
    if-ne v0, v1, :L3
    iget v0, p0, Lcom/baidu/bbalbscesium/k/d/f;->a:I
    const/4 v1, 1
    if-eq v0, v1, :L2
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-eq v0, v1, :L1
    const/4 v1, 4
    if-ne v0, v1, :L0
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/k/d/f;->e([B)[B
    move-result-object p1
    return-object p1
  :L0
    new-instance p1, Ljava/lang/AssertionError;
    invoke-direct { p1 }, Ljava/lang/AssertionError;-><init>()V
    throw p1
  :L1
    return-object p1
  :L2
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/k/d/f;->f([B)[B
    move-result-object p1
    return-object p1
  :L3
    new-instance p1, Ljavax/crypto/BadPaddingException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Padded length must be "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidu/bbalbscesium/k/d/f;->b:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
