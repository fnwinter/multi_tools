.class public final Lcom/baidu/lbsapi/auth/tracesdk/p;
.super Ljava/lang/Object;

.field private static a:Ljava/security/KeyPair;

.method public static a(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L3
    sget-object v0, Lcom/baidu/lbsapi/auth/tracesdk/p;->a:Ljava/security/KeyPair;
    if-nez v0, :L0
    goto :L3
  :L0
    const-string v0, "RSA/ECB/PKCS1Padding"
    invoke-static { v0 }, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;
    move-result-object v0
    sget-object v2, Lcom/baidu/lbsapi/auth/tracesdk/p;->a:Ljava/security/KeyPair;
    invoke-virtual { v2 }, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;
    move-result-object v2
    const/4 v3, 1
    invoke-virtual { v0, v3, v2 }, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-virtual { p0, v2 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljavax/crypto/Cipher;->doFinal([B)[B
    move-result-object p0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-virtual { v0 }, Ljava/nio/charset/Charset;->name()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/b;->a([BLjava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-object v1
.end method
