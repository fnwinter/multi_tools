.class public Lcom/bumptech/glide/load/engine/cache/LruResourceCache;
.super Lcom/bumptech/glide/util/LruCache;
.implements Lcom/bumptech/glide/load/engine/cache/MemoryCache;
.source "LruResourceCache.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/bumptech/glide/util/LruCache<",
    "Lcom/bumptech/glide/load/Key;",
    "Lcom/bumptech/glide/load/engine/Resource<",
    "*>;>;",
    "Lcom/bumptech/glide/load/engine/cache/MemoryCache;"
  }
.end annotation

.field private listener:Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;

.method public constructor <init>(J)V
  .registers 3
  .line 20
    invoke-direct { p0, p1, p2 }, Lcom/bumptech/glide/util/LruCache;-><init>(J)V
    return-void
.end method

.method protected getSize(Lcom/bumptech/glide/load/engine/Resource;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "*>;)I"
    }
  .end annotation
  .registers 2
    if-nez p1, :L0
    const/4 p1, 0
  .line 38
    invoke-super { p0, p1 }, Lcom/bumptech/glide/util/LruCache;->getSize(Ljava/lang/Object;)I
    move-result p1
    return p1
  :L0
  .line 40
    invoke-interface { p1 }, Lcom/bumptech/glide/load/engine/Resource;->getSize()I
    move-result p1
    return p1
.end method

.method protected bridge synthetic getSize(Ljava/lang/Object;)I
  .registers 2
  .line 11
    check-cast p1, Lcom/bumptech/glide/load/engine/Resource;
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/engine/cache/LruResourceCache;->getSize(Lcom/bumptech/glide/load/engine/Resource;)I
    move-result p1
    return p1
.end method

.method protected onItemEvicted(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/Resource;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "*>;)V"
    }
  .end annotation
  .registers 3
  .line 30
    iget-object p1, p0, Lcom/bumptech/glide/load/engine/cache/LruResourceCache;->listener:Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;
    if-eqz p1, :L0
    if-eqz p2, :L0
  .line 31
    invoke-interface { p1, p2 }, Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;->onResourceRemoved(Lcom/bumptech/glide/load/engine/Resource;)V
  :L0
    return-void
.end method

.method protected bridge synthetic onItemEvicted(Ljava/lang/Object;Ljava/lang/Object;)V
  .registers 3
  .line 11
    check-cast p1, Lcom/bumptech/glide/load/Key;
    check-cast p2, Lcom/bumptech/glide/load/engine/Resource;
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/load/engine/cache/LruResourceCache;->onItemEvicted(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/Resource;)V
    return-void
.end method

.method public bridge synthetic put(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/Resource;)Lcom/bumptech/glide/load/engine/Resource;
  .registers 3
  .line 11
    invoke-super { p0, p1, p2 }, Lcom/bumptech/glide/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/Resource;
    return-object p1
.end method

.method public bridge synthetic remove(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/Resource;
  .registers 2
  .line 11
    invoke-super { p0, p1 }, Lcom/bumptech/glide/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/Resource;
    return-object p1
.end method

.method public setResourceRemovedListener(Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;)V
  .registers 2
  .line 25
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/cache/LruResourceCache;->listener:Lcom/bumptech/glide/load/engine/cache/MemoryCache$ResourceRemovedListener;
    return-void
.end method

.method public trimMemory(I)V
  .registers 6
    const/16 v0, 40
    if-lt p1, v0, :L0
  .line 50
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/cache/LruResourceCache;->clearMemory()V
    return-void
  :L0
    const/16 v0, 20
    if-ge p1, v0, :L2
    const/16 v0, 15
    if-ne p1, v0, :L1
    goto :L2
  :L1
    return-void
  :L2
  .line 56
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/cache/LruResourceCache;->getMaxSize()J
    move-result-wide v0
    const-wide/16 v2, 2
    div-long/2addr v0, v2
    invoke-virtual { p0, v0, v1 }, Lcom/bumptech/glide/load/engine/cache/LruResourceCache;->trimToSize(J)V
    return-void
.end method
