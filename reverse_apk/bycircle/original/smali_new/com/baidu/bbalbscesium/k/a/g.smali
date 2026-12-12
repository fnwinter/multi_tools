.class public Lcom/baidu/bbalbscesium/k/a/g;
.super Ljava/lang/Object;
.source ""

.field private static volatile a:[B

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidAlgorithmParameterException;,
      Ljava/security/InvalidKeyException;,
      Ljavax/crypto/BadPaddingException;,
      Ljavax/crypto/IllegalBlockSizeException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L2
  .registers 5
    sget-object v0, Lcom/baidu/bbalbscesium/k/a/g;->a:[B
    if-nez v0, :L4
    const-class v0, Lcom/baidu/bbalbscesium/k/a/g;
    monitor-enter v0
  :L0
    sget-object v1, Lcom/baidu/bbalbscesium/k/a/g;->a:[B
    if-nez v1, :L1
    invoke-static { }, Lcom/baidu/bbalbscesium/k/c/b;->a()[B
    move-result-object v1
    const/16 v2, 16
    new-array v3, v2, [B
    const/4 v4, 0
    invoke-static { v1, v4, v3, v4, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    new-instance v1, Lcom/baidu/bbalbscesium/k/a/c;
    invoke-direct { v1 }, Lcom/baidu/bbalbscesium/k/a/c;-><init>()V
    const/4 v2, 2
    invoke-virtual { v1, v2, v3, v3 }, Lcom/baidu/bbalbscesium/k/a/c;->a(I[B[B)V
    const/16 v2, 32
    new-array v2, v2, [B
    fill-array-data v2, :L5
    invoke-virtual { v1, v2 }, Lcom/baidu/bbalbscesium/k/a/c;->a([B)[B
    move-result-object v1
    sput-object v1, Lcom/baidu/bbalbscesium/k/a/g;->a:[B
  :L1
    monitor-exit v0
    goto :L4
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
  :L4
    sget-object v0, Lcom/baidu/bbalbscesium/k/a/g;->a:[B
    return-object v0
  :L5
  .array-data 1
    -71t
    -100t
    -115t
    26t
    39t
    -124t
    14t
    14t
    -31t
    -46t
    -56t
    1t
    25t
    -127t
    -99t
    -107t
    -54t
    51t
    46t
    14t
    68t
    -68t
    -19t
    28t
    66t
    19t
    -113t
    5t
    25t
    -11t
    -123t
    50t
  .end array-data
.end method
