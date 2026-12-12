.class public final Lcom/baidu/bbalbscesium/k/d/b;
.super Ljava/lang/Object;
.source ""

.field public final static a:Ljava/security/SecureRandom;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Ljava/security/SecureRandom;
    invoke-direct { v0 }, Ljava/security/SecureRandom;-><init>()V
    sput-object v0, Lcom/baidu/bbalbscesium/k/d/b;->a:Ljava/security/SecureRandom;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a(Ljava/math/BigInteger;)I
  .registers 1
    invoke-virtual { p0 }, Ljava/math/BigInteger;->bitLength()I
    move-result p0
    add-int/lit8 p0, p0, 7
    shr-int/lit8 p0, p0, 3
    return p0
.end method

.method private static a([BLjava/math/BigInteger;)Ljava/math/BigInteger;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 4
    new-instance v0, Ljava/math/BigInteger;
    const/4 v1, 1
    invoke-direct { v0, v1, p0 }, Ljava/math/BigInteger;-><init>(I[B)V
    invoke-virtual { v0, p1 }, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I
    move-result p0
    if-gez p0, :L0
    return-object v0
  :L0
    new-instance p0, Ljavax/crypto/BadPaddingException;
    const-string p1, "Message is larger than modulus"
    invoke-direct { p0, p1 }, Ljavax/crypto/BadPaddingException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static a(Ljava/math/BigInteger;I)[B
  .registers 5
    invoke-virtual { p0 }, Ljava/math/BigInteger;->toByteArray()[B
    move-result-object p0
    array-length v0, p0
    if-ne v0, p1, :L0
    return-object p0
  :L0
    add-int/lit8 v1, p1, 1
    const/4 v2, 0
    if-ne v0, v1, :L1
    aget-byte v1, p0, v2
    if-nez v1, :L1
    new-array v0, p1, [B
    const/4 v1, 1
    invoke-static { p0, v1, v0, v2, p1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v0
  :L1
    if-lt v0, p1, :L2
    const/4 p0, 0
    return-object p0
  :L2
    new-array v1, p1, [B
    sub-int/2addr p1, v0
    invoke-static { p0, v2, v1, p1, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v1
.end method

.method public static a([BII)[B
  .registers 5
    if-nez p1, :L0
    array-length v0, p0
    if-ne p2, v0, :L0
    return-object p0
  :L0
    new-array v0, p2, [B
    const/4 v1, 0
    invoke-static { p0, p1, v0, v1, p2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v0
.end method

.method public static a([BLcom/baidu/bbalbscesium/k/d/d;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 3
    invoke-interface { p1 }, Lcom/baidu/bbalbscesium/k/d/d;->a()Ljava/math/BigInteger;
    move-result-object v0
    invoke-interface { p1 }, Lcom/baidu/bbalbscesium/k/d/d;->b()Ljava/math/BigInteger;
    move-result-object p1
    invoke-static { p0, v0, p1 }, Lcom/baidu/bbalbscesium/k/d/b;->a([BLjava/math/BigInteger;Ljava/math/BigInteger;)[B
    move-result-object p0
    return-object p0
.end method

.method private static a([BLjava/math/BigInteger;Ljava/math/BigInteger;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/BadPaddingException;
    }
  .end annotation
  .registers 3
    invoke-static { p0, p1 }, Lcom/baidu/bbalbscesium/k/d/b;->a([BLjava/math/BigInteger;)Ljava/math/BigInteger;
    move-result-object p0
    invoke-virtual { p0, p2, p1 }, Ljava/math/BigInteger;->modPow(Ljava/math/BigInteger;Ljava/math/BigInteger;)Ljava/math/BigInteger;
    move-result-object p0
    invoke-static { p1 }, Lcom/baidu/bbalbscesium/k/d/b;->a(Ljava/math/BigInteger;)I
    move-result p1
    invoke-static { p0, p1 }, Lcom/baidu/bbalbscesium/k/d/b;->a(Ljava/math/BigInteger;I)[B
    move-result-object p0
    return-object p0
.end method
