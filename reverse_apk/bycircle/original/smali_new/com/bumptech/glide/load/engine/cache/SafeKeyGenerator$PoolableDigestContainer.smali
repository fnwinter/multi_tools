.class final Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$PoolableDigestContainer;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/util/pool/FactoryPools$Poolable;
.source "SafeKeyGenerator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "PoolableDigestContainer"
.end annotation

.field final messageDigest:Ljava/security/MessageDigest;

.field private final stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;

.method constructor <init>(Ljava/security/MessageDigest;)V
  .registers 3
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 65
    invoke-static { }, Lcom/bumptech/glide/util/pool/StateVerifier;->newInstance()Lcom/bumptech/glide/util/pool/StateVerifier;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$PoolableDigestContainer;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
  .line 68
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$PoolableDigestContainer;->messageDigest:Ljava/security/MessageDigest;
    return-void
.end method

.method public getVerifier()Lcom/bumptech/glide/util/pool/StateVerifier;
  .registers 2
  .line 74
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/cache/SafeKeyGenerator$PoolableDigestContainer;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    return-object v0
.end method
