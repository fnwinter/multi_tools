.class public final Lcom/baidu/bbalbscesium/k/d/c;
.super Ljava/lang/Object;
.source ""

.field private final static j:[B

.field private final static k:I = 1

.field private final static l:I = 2

.field private final static m:I = 3

.field private final static n:I = 4

.field private final static o:Ljava/lang/String; = "NoPadding"

.field public final static p:Ljava/lang/String; = "PKCS1Padding"

.field private final static q:Ljava/lang/String; = "OAEP"

.field private a:I

.field private b:Ljava/lang/String;

.field private c:Lcom/baidu/bbalbscesium/k/d/f;

.field private d:Ljavax/crypto/spec/OAEPParameterSpec;

.field private e:[B

.field private f:I

.field private g:I

.field private h:Lcom/baidu/bbalbscesium/k/d/d;

.field private i:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
    new-array v0, v0, [B
    sput-object v0, Lcom/baidu/bbalbscesium/k/d/c;->j:[B
    return-void
.end method

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->d:Ljavax/crypto/spec/OAEPParameterSpec;
    const-string v0, "SHA-1"
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->i:Ljava/lang/String;
    const-string v0, "PKCS1Padding"
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->b:Ljava/lang/String;
    return-void
.end method

.method private a(ILcom/baidu/bbalbscesium/k/d/d;Ljava/security/SecureRandom;Ljava/security/spec/AlgorithmParameterSpec;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;,
      Ljava/security/InvalidAlgorithmParameterException;
    }
  .end annotation
  .registers 12
    const/4 v0, 0
    const/4 v1, 3
    const/4 v2, 2
    const/4 v3, 4
    const/4 v4, 1
    if-eq p1, v4, :L2
    if-eq p1, v2, :L1
    if-eq p1, v1, :L2
    if-ne p1, v3, :L0
    goto :L1
  :L0
    new-instance p2, Ljava/security/InvalidKeyException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string p4, "Unknown mode: "
    invoke-direct { p3, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p2
  :L1
    move p1, v0
    goto :L3
  :L2
    move p1, v4
  :L3
    instance-of v5, p2, Lcom/baidu/bbalbscesium/k/d/d;
    if-eqz v5, :L18
    if-eqz p1, :L4
    move v5, v4
    goto :L5
  :L4
    move v5, v3
  :L5
    iput v5, p0, Lcom/baidu/bbalbscesium/k/d/c;->a:I
    iput-object p2, p0, Lcom/baidu/bbalbscesium/k/d/c;->h:Lcom/baidu/bbalbscesium/k/d/d;
    invoke-interface { p2 }, Lcom/baidu/bbalbscesium/k/d/d;->a()Ljava/math/BigInteger;
    move-result-object p2
    invoke-static { p2 }, Lcom/baidu/bbalbscesium/k/d/b;->a(Ljava/math/BigInteger;)I
    move-result p2
    iput p2, p0, Lcom/baidu/bbalbscesium/k/d/c;->g:I
    iput v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->f:I
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->b:Ljava/lang/String;
    const-string v5, "NoPadding"
    const-string v6, "Parameters not supported"
    if-ne v0, v5, :L7
    if-nez p4, :L6
    invoke-static { v1, p2, p3 }, Lcom/baidu/bbalbscesium/k/d/f;->a(IILjava/security/SecureRandom;)Lcom/baidu/bbalbscesium/k/d/f;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/d/c;->c:Lcom/baidu/bbalbscesium/k/d/f;
    new-array p1, p2, [B
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/d/c;->e:[B
    return-void
  :L6
    new-instance p1, Ljava/security/InvalidAlgorithmParameterException;
    invoke-direct { p1, v6 }, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V
    throw p1
  :L7
    const-string v5, "PKCS1Padding"
    if-ne v0, v5, :L12
    if-nez p4, :L11
    iget p4, p0, Lcom/baidu/bbalbscesium/k/d/c;->a:I
    if-gt p4, v2, :L8
    goto :L9
  :L8
    move v2, v4
  :L9
    invoke-static { v2, p2, p3 }, Lcom/baidu/bbalbscesium/k/d/f;->a(IILjava/security/SecureRandom;)Lcom/baidu/bbalbscesium/k/d/f;
    move-result-object p3
    iput-object p3, p0, Lcom/baidu/bbalbscesium/k/d/c;->c:Lcom/baidu/bbalbscesium/k/d/f;
    if-eqz p1, :L10
    invoke-virtual { p3 }, Lcom/baidu/bbalbscesium/k/d/f;->a()I
    move-result p1
    new-array p1, p1, [B
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/d/c;->e:[B
    return-void
  :L10
    new-array p1, p2, [B
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/d/c;->e:[B
    return-void
  :L11
    new-instance p1, Ljava/security/InvalidAlgorithmParameterException;
    invoke-direct { p1, v6 }, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V
    throw p1
  :L12
    iget v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->a:I
    if-eq v0, v1, :L17
    if-eq v0, v3, :L17
    if-eqz p4, :L14
    instance-of v0, p4, Ljavax/crypto/spec/OAEPParameterSpec;
    if-eqz v0, :L13
    check-cast p4, Ljavax/crypto/spec/OAEPParameterSpec;
    goto :L15
  :L13
    new-instance p1, Ljava/security/InvalidAlgorithmParameterException;
    const-string p2, "Wrong Parameters for OAEP Padding"
    invoke-direct { p1, p2 }, Ljava/security/InvalidAlgorithmParameterException;-><init>(Ljava/lang/String;)V
    throw p1
  :L14
    new-instance p4, Ljavax/crypto/spec/OAEPParameterSpec;
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->i:Ljava/lang/String;
    sget-object v1, Ljava/security/spec/MGF1ParameterSpec;->SHA1:Ljava/security/spec/MGF1ParameterSpec;
    sget-object v2, Ljavax/crypto/spec/PSource$PSpecified;->DEFAULT:Ljavax/crypto/spec/PSource$PSpecified;
    const-string v4, "MGF1"
    invoke-direct { p4, v0, v4, v1, v2 }, Ljavax/crypto/spec/OAEPParameterSpec;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;Ljavax/crypto/spec/PSource;)V
  :L15
    invoke-static { v3, p2, p3, p4 }, Lcom/baidu/bbalbscesium/k/d/f;->a(IILjava/security/SecureRandom;Ljavax/crypto/spec/OAEPParameterSpec;)Lcom/baidu/bbalbscesium/k/d/f;
    move-result-object p3
    iput-object p3, p0, Lcom/baidu/bbalbscesium/k/d/c;->c:Lcom/baidu/bbalbscesium/k/d/f;
    if-eqz p1, :L16
    invoke-virtual { p3 }, Lcom/baidu/bbalbscesium/k/d/f;->a()I
    move-result p1
    new-array p1, p1, [B
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/d/c;->e:[B
    return-void
  :L16
    new-array p1, p2, [B
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/d/c;->e:[B
    return-void
  :L17
    new-instance p1, Ljava/security/InvalidKeyException;
    const-string p2, "OAEP cannot be used to sign or verify signatures"
    invoke-direct { p1, p2 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p1
  :L18
    new-instance p1, Ljava/security/InvalidKeyException;
    const-string p2, "only support helios key"
    invoke-direct { p1, p2 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private a()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;,
      Ljavax/crypto/IllegalBlockSizeException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L9
  .catchall { :L2 .. :L3 } :L9
  .catchall { :L4 .. :L8 } :L9
  .registers 7
    iget v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->f:I
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/d/c;->e:[B
    array-length v2, v1
    if-gt v0, v2, :L10
    const/4 v2, 0
  :L0
    iget v3, p0, Lcom/baidu/bbalbscesium/k/d/c;->a:I
  :L1
    const/4 v4, 1
    if-eq v3, v4, :L7
    const/4 v4, 2
    const-string v5, "only verify supported"
    if-eq v3, v4, :L6
    const/4 v4, 3
    if-eq v3, v4, :L5
    const/4 v4, 4
    if-ne v3, v4, :L4
  :L2
    invoke-static { v1, v2, v0 }, Lcom/baidu/bbalbscesium/k/d/b;->a([BII)[B
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/d/c;->h:Lcom/baidu/bbalbscesium/k/d/d;
    invoke-static { v0, v1 }, Lcom/baidu/bbalbscesium/k/d/b;->a([BLcom/baidu/bbalbscesium/k/d/d;)[B
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/d/c;->c:Lcom/baidu/bbalbscesium/k/d/f;
    invoke-virtual { v1, v0 }, Lcom/baidu/bbalbscesium/k/d/f;->d([B)[B
    move-result-object v0
  :L3
    iput v2, p0, Lcom/baidu/bbalbscesium/k/d/c;->f:I
    return-object v0
  :L4
    new-instance v0, Ljava/lang/AssertionError;
    const-string v1, "Internal error"
    invoke-direct { v0, v1 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v0
  :L5
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-direct { v0, v5 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
  :L6
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-direct { v0, v5 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
  :L7
    iget-object v3, p0, Lcom/baidu/bbalbscesium/k/d/c;->c:Lcom/baidu/bbalbscesium/k/d/f;
    invoke-virtual { v3, v1, v2, v0 }, Lcom/baidu/bbalbscesium/k/d/f;->a([BII)[B
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/d/c;->h:Lcom/baidu/bbalbscesium/k/d/d;
    invoke-static { v0, v1 }, Lcom/baidu/bbalbscesium/k/d/b;->a([BLcom/baidu/bbalbscesium/k/d/d;)[B
    move-result-object v0
  :L8
    iput v2, p0, Lcom/baidu/bbalbscesium/k/d/c;->f:I
    return-object v0
  :L9
    move-exception v0
    iput v2, p0, Lcom/baidu/bbalbscesium/k/d/c;->f:I
    throw v0
  :L10
    new-instance v0, Ljavax/crypto/IllegalBlockSizeException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Data must not be longer than "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/bbalbscesium/k/d/c;->e:[B
    array-length v2, v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " bytes"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljavax/crypto/IllegalBlockSizeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private b([BII)V
  .registers 8
    if-eqz p3, :L3
    if-nez p1, :L0
    goto :L3
  :L0
    iget v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->f:I
    add-int v1, v0, p3
    iget-object v2, p0, Lcom/baidu/bbalbscesium/k/d/c;->e:[B
    array-length v3, v2
    if-le v1, v3, :L2
    array-length p1, v2
    add-int/lit8 p1, p1, 1
  :L1
    iput p1, p0, Lcom/baidu/bbalbscesium/k/d/c;->f:I
    return-void
  :L2
    invoke-static { p1, p2, v2, v0, p3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    iget p1, p0, Lcom/baidu/bbalbscesium/k/d/c;->f:I
    add-int/2addr p1, p3
    goto :L1
  :L3
    return-void
.end method

.method public a(ILcom/baidu/bbalbscesium/k/d/d;Ljava/security/SecureRandom;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;
    }
  .end annotation
  .catch Ljava/security/InvalidAlgorithmParameterException; { :L0 .. :L1 } :L2
  .registers 5
    const/4 v0, 0
  :L0
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/baidu/bbalbscesium/k/d/c;->a(ILcom/baidu/bbalbscesium/k/d/d;Ljava/security/SecureRandom;Ljava/security/spec/AlgorithmParameterSpec;)V
  :L1
    return-void
  :L2
    move-exception p1
    new-instance p2, Ljava/security/InvalidKeyException;
    const-string p3, "Wrong parameters"
    invoke-direct { p2, p3 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Ljava/security/InvalidKeyException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
    throw p2
.end method

.method public a(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/NoSuchAlgorithmException;
    }
  .end annotation
  .registers 5
    const-string v0, "ECB"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
    new-instance v0, Ljava/security/NoSuchAlgorithmException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unsupported mode "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/security/NoSuchAlgorithmException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public a([BII)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;,
      Ljavax/crypto/IllegalBlockSizeException;
    }
  .end annotation
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/bbalbscesium/k/d/c;->b([BII)V
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/k/d/c;->a()[B
    move-result-object p1
    return-object p1
.end method

.method public b(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/NoSuchPaddingException;
    }
  .end annotation
  .registers 5
    const-string v0, "NoPadding"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->b:Ljava/lang/String;
    return-void
  :L0
    const-string v0, "PKCS1Padding"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->b:Ljava/lang/String;
    return-void
  :L1
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "oaeppadding"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    const-string v2, "OAEP"
    if-eqz v1, :L2
    iput-object v2, p0, Lcom/baidu/bbalbscesium/k/d/c;->b:Ljava/lang/String;
    return-void
  :L2
    const-string v1, "oaepwith"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L3
    const-string v1, "andmgf1padding"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
    iput-object v2, p0, Lcom/baidu/bbalbscesium/k/d/c;->b:Ljava/lang/String;
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/lit8 v0, v0, -14
    const/16 v1, 8
    invoke-virtual { p1, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/d/c;->i:Ljava/lang/String;
    new-instance v0, Ljavax/crypto/NoSuchPaddingException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "MessageDigest not available for "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljavax/crypto/NoSuchPaddingException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
    new-instance v0, Ljavax/crypto/NoSuchPaddingException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Padding "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " not supported"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljavax/crypto/NoSuchPaddingException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
