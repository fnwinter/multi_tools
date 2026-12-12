.class public final Lcom/baidu/bbalbscesium/m/a;
.super Ljava/lang/Object;
.source ""

.field private final static a:Ljava/lang/String; = "AES/CBC/PKCS5Padding"

.field private final static b:Ljava/lang/String; = "AES"

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 5
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;
    invoke-virtual { p1 }, Ljava/lang/String;->getBytes()[B
    move-result-object p1
    const-string v1, "AES"
    invoke-direct { v0, p1, v1 }, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V
    const-string p1, "AES/CBC/PKCS5Padding"
    invoke-static { p1 }, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object p1
    new-instance v1, Ljavax/crypto/spec/IvParameterSpec;
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    invoke-direct { v1, p0 }, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V
    const/4 p0, 2
    invoke-virtual { p1, p0, v0, v1 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    invoke-virtual { p1, p2 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object p0
    return-object p0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;[B)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 5
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;
    invoke-virtual { p1 }, Ljava/lang/String;->getBytes()[B
    move-result-object p1
    const-string v1, "AES"
    invoke-direct { v0, p1, v1 }, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V
    const-string p1, "AES/CBC/PKCS5Padding"
    invoke-static { p1 }, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object p1
    new-instance v1, Ljavax/crypto/spec/IvParameterSpec;
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    invoke-direct { v1, p0 }, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V
    const/4 p0, 1
    invoke-virtual { p1, p0, v0, v1 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    invoke-virtual { p1, p2 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object p0
    return-object p0
.end method
