.class public abstract Lcom/bumptech/glide/util/pool/StateVerifier;
.super Ljava/lang/Object;
.source "StateVerifier.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/util/pool/StateVerifier$DebugStateVerifier;,
    Lcom/bumptech/glide/util/pool/StateVerifier$DefaultStateVerifier;
  }
.end annotation

.field private final static DEBUG:Z = false

.method private constructor <init>()V
  .registers 1
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/bumptech/glide/util/pool/StateVerifier$1;)V
  .registers 2
  .line 7
    invoke-direct { p0 }, Lcom/bumptech/glide/util/pool/StateVerifier;-><init>()V
    return-void
.end method

.method public static newInstance()Lcom/bumptech/glide/util/pool/StateVerifier;
  .registers 1
  .line 16
    new-instance v0, Lcom/bumptech/glide/util/pool/StateVerifier$DefaultStateVerifier;
    invoke-direct { v0 }, Lcom/bumptech/glide/util/pool/StateVerifier$DefaultStateVerifier;-><init>()V
    return-object v0
.end method

.method abstract setRecycled(Z)V
.end method

.method public abstract throwIfRecycled()V
.end method
