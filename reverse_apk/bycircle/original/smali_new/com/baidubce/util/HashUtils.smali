.class public Lcom/baidubce/util/HashUtils;
.super Ljava/lang/Object;
.source "HashUtils.java"

.field private final static UTF8:Ljava/nio/charset/Charset;

.method static constructor <clinit>()V
  .registers 1
  .line 32
    const-string v0, "UTF-8"
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    sput-object v0, Lcom/baidubce/util/HashUtils;->UTF8:Ljava/nio/charset/Charset;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static computeHash(Ljava/io/InputStream;Ljava/security/MessageDigest;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L6
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L5
  .catch Ljava/lang/Exception; { :L7 .. :L8 } :L9
  .registers 8
  .line 47
    const-string v0, "Fail to close InputStream."
    const/16 v1, 16384
  :L0
    new-array v2, v1, [B
  :L1
    const/4 v3, 0
  .line 49
    invoke-virtual { p0, v2, v3, v1 }, Ljava/io/InputStream;->read([BII)I
    move-result v4
    const/4 v5, -1
    if-eq v4, v5, :L2
  .line 50
    invoke-virtual { p1, v2, v3, v4 }, Ljava/security/MessageDigest;->update([BII)V
    goto :L1
  :L2
  .line 52
    invoke-virtual { p1 }, Ljava/security/MessageDigest;->digest()[B
    move-result-object p1
  :L3
  .line 55
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L4
    return-object p1
  :L5
    move-exception p0
  .line 57
    new-instance p1, Lcom/baidubce/BceClientException;
    invoke-direct { p1, v0, p0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p1
  :L6
    move-exception p1
  :L7
  .line 55
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L8
  .line 57
    throw p1
  :L9
    move-exception p0
    new-instance p1, Lcom/baidubce/BceClientException;
    invoke-direct { p1, v0, p0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p1
.end method

.method public static computeMd5Hash(Ljava/io/InputStream;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/NoSuchAlgorithmException;,
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 38
    const-string v0, "MD5"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/baidubce/util/HashUtils;->computeHash(Ljava/io/InputStream;Ljava/security/MessageDigest;)[B
    move-result-object p0
    return-object p0
.end method

.method public static computeSha256Hash(Ljava/io/InputStream;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/NoSuchAlgorithmException;,
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 42
    const-string v0, "SHA-256"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/baidubce/util/HashUtils;->computeHash(Ljava/io/InputStream;Ljava/security/MessageDigest;)[B
    move-result-object p0
    return-object p0
.end method

.method public static sha256Hex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
  .line 64
    const-string v0, "HmacSHA256"
  :L0
    invoke-static { v0 }, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;
    move-result-object v1
  .line 65
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;
    sget-object v3, Lcom/baidubce/util/HashUtils;->UTF8:Ljava/nio/charset/Charset;
    invoke-virtual { p0, v3 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
    invoke-direct { v2, p0, v0 }, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V
    invoke-virtual { v1, v2 }, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V
  .line 66
    new-instance p0, Ljava/lang/String;
    invoke-virtual { p1, v3 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljavax/crypto/Mac;->doFinal([B)[B
    move-result-object p1
    invoke-static { p1 }, Lcom/baidubce/util/ConvertUtils;->encodeHex([B)[C
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/String;-><init>([C)V
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 68
    new-instance p1, Lcom/baidubce/BceClientException;
    const-string v0, "Fail to generate the signature"
    invoke-direct { p1, v0, p0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p1
.end method
