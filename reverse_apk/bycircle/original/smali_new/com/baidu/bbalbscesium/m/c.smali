.class public final Lcom/baidu/bbalbscesium/m/c;
.super Ljava/lang/Object;
.source ""

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a([BLjava/lang/String;Z)Ljava/lang/String;
  .registers 9
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    array-length v1, p0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L3
    aget-byte v3, p0, v2
    and-int/lit16 v3, v3, 255
    invoke-static { v3 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v3
    if-eqz p2, :L1
    invoke-virtual { v3 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v3
  :L1
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v4
    const/4 v5, 1
    if-ne v4, v5, :L2
    const-string v4, "0"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static a([BZ)Ljava/lang/String;
  .catch Ljava/security/NoSuchAlgorithmException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
    const-string v0, "MD5"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/security/MessageDigest;->reset()V
    invoke-virtual { v0, p0 }, Ljava/security/MessageDigest;->update([B)V
    invoke-virtual { v0 }, Ljava/security/MessageDigest;->digest()[B
    move-result-object p0
    const-string v0, ""
    invoke-static { p0, v0, p1 }, Lcom/baidu/bbalbscesium/m/c;->a([BLjava/lang/String;Z)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
    new-instance p1, Ljava/lang/RuntimeException;
    invoke-direct { p1, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw p1
.end method
