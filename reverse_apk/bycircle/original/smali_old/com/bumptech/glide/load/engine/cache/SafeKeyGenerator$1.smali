.class Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$1;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/util/pool/FactoryPools$Factory;
.source "SafeKeyGenerator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/util/pool/FactoryPools$Factory<",
    "Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$PoolableDigestContainer;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;

.method constructor <init>(Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;)V
  .registers 2
  .line 26
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$1;->this$0:Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public create()Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$PoolableDigestContainer;
  .catch Ljava/security/NoSuchAlgorithmException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 30
    new-instance v0, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$PoolableDigestContainer;
    const-string v1, "SHA-256"
    invoke-static { v1 }, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$PoolableDigestContainer;-><init>(Ljava/security/MessageDigest;)V
  :L1
    return-object v0
  :L2
    move-exception v0
  .line 32
    new-instance v1, Ljava/lang/RuntimeException;
    invoke-direct { v1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V
    throw v1
.end method

.method public bridge synthetic create()Ljava/lang/Object;
  .registers 2
  .line 26
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$1;->create()Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$PoolableDigestContainer;
    move-result-object v0
    return-object v0
.end method
