.class public final Lcom/baidu/bbalbscesium/m/d;
.super Ljava/lang/Object;
.source ""

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a([B)[B
  .catch Ljava/security/NoSuchAlgorithmException; { :L0 .. :L1 } :L2
  .registers 2
  :L0
    const-string v0, "SHA-1"
    invoke-static { v0 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/security/MessageDigest;->digest([B)[B
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
    new-instance v0, Ljava/lang/RuntimeException;
    invoke-direct { v0, p0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method
