.class Lcom/bumptech/glide/load/engine/LockedResource$1;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/util/pool/FactoryPools$Factory;
.source "LockedResource.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/LockedResource;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/util/pool/FactoryPools$Factory<",
    "Lcom/bumptech/glide/load/engine/LockedResource<",
    "*>;>;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public create()Lcom/bumptech/glide/load/engine/LockedResource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/bumptech/glide/load/engine/LockedResource<",
      "*>;"
    }
  .end annotation
  .registers 2
  .line 24
    new-instance v0, Lcom/bumptech/glide/load/engine/LockedResource;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/LockedResource;-><init>()V
    return-object v0
.end method

.method public bridge synthetic create()Ljava/lang/Object;
  .registers 2
  .line 21
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/LockedResource$1;->create()Lcom/bumptech/glide/load/engine/LockedResource;
    move-result-object v0
    return-object v0
.end method
