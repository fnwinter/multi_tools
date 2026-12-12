.class public Lcom/bumptech/glide/load/engine/cache/MemoryCacheAdapter;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/cache/MemoryCache;
.source "MemoryCacheAdapter.java"

.field private listener:Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;

.method public constructor <init>()V
  .registers 1
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public clearMemory()V
  .registers 1
    return-void
.end method

.method public getCurrentSize()J
  .registers 3
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public getMaxSize()J
  .registers 3
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public put(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/Resource;)Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "*>;)",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "*>;"
    }
  .end annotation
  .registers 3
    if-eqz p2, :L0
  .line 38
    iget-object p1, p0, Lcom/bumptech/glide/load/engine/cache/MemoryCacheAdapter;->listener:Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;
    invoke-interface { p1, p2 }, Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;->onResourceRemoved(Lcom/bumptech/glide/load/engine/Resource;)V
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method public remove(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      ")",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "*>;"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return-object p1
.end method

.method public setResourceRemovedListener(Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;)V
  .registers 2
  .line 45
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/cache/MemoryCacheAdapter;->listener:Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;
    return-void
.end method

.method public setSizeMultiplier(F)V
  .registers 2
    return-void
.end method

.method public trimMemory(I)V
  .registers 2
    return-void
.end method
