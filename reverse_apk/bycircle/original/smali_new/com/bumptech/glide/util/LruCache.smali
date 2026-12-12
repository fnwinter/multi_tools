.class public Lcom/bumptech/glide/util/LruCache;
.super Ljava/lang/Object;
.source "LruCache.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/util/LruCache$Entry;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    "Y:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field private final cache:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "TT;",
      "Lcom/bumptech/glide/util/LruCache$Entry<",
      "TY;>;>;"
    }
  .end annotation
.end field

.field private currentSize:J

.field private final initialMaxSize:J

.field private maxSize:J

.method public constructor <init>(J)V
  .registers 7
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    new-instance v0, Ljava/util/LinkedHashMap;
    const/high16 v1, 16192
    const/4 v2, 1
    const/16 v3, 100
    invoke-direct { v0, v3, v1, v2 }, Ljava/util/LinkedHashMap;-><init>(IFZ)V
    iput-object v0, p0, Lcom/bumptech/glide/util/LruCache;->cache:Ljava/util/Map;
  .line 30
    iput-wide p1, p0, Lcom/bumptech/glide/util/LruCache;->initialMaxSize:J
  .line 31
    iput-wide p1, p0, Lcom/bumptech/glide/util/LruCache;->maxSize:J
    return-void
.end method

.method private evict()V
  .registers 3
  .line 194
    iget-wide v0, p0, Lcom/bumptech/glide/util/LruCache;->maxSize:J
    invoke-virtual { p0, v0, v1 }, Lcom/bumptech/glide/util/LruCache;->trimToSize(J)V
    return-void
.end method

.method public clearMemory()V
  .registers 3
    const-wide/16 v0, 0
  .line 170
    invoke-virtual { p0, v0, v1 }, Lcom/bumptech/glide/util/LruCache;->trimToSize(J)V
    return-void
.end method

.method public declared-synchronized contains(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)Z"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 91
    iget-object v0, p0, Lcom/bumptech/glide/util/LruCache;->cache:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result p1
  :L1
    monitor-exit p0
    return p1
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized get(Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)TY;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 3
    monitor-enter p0
  :L0
  .line 101
    iget-object v0, p0, Lcom/bumptech/glide/util/LruCache;->cache:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/util/LruCache$Entry;
    if-eqz p1, :L2
  .line 102
    iget-object p1, p1, Lcom/bumptech/glide/util/LruCache$Entry;->value:Ljava/lang/Object;
  :L1
    goto :L3
  :L2
    const/4 p1, 0
  :L3
    monitor-exit p0
    return-object p1
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method

.method protected declared-synchronized getCount()I
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 62
    iget-object v0, p0, Lcom/bumptech/glide/util/LruCache;->cache:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->size()I
    move-result v0
  :L1
    monitor-exit p0
    return v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized getCurrentSize()J
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 82
    iget-wide v0, p0, Lcom/bumptech/glide/util/LruCache;->currentSize:J
  :L1
    monitor-exit p0
    return-wide v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized getMaxSize()J
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 77
    iget-wide v0, p0, Lcom/bumptech/glide/util/LruCache;->maxSize:J
  :L1
    monitor-exit p0
    return-wide v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method protected getSize(Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TY;)I"
    }
  .end annotation
  .registers 2
    const/4 p1, 1
    return p1
.end method

.method protected onItemEvicted(Ljava/lang/Object;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;TY;)V"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public declared-synchronized put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;TY;)TY;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L9
  .catchall { :L3 .. :L8 } :L9
  .catchall { :L10 .. :L11 } :L9
  .registers 10
    monitor-enter p0
  :L0
  .line 131
    invoke-virtual { p0, p2 }, Lcom/bumptech/glide/util/LruCache;->getSize(Ljava/lang/Object;)I
    move-result v0
    int-to-long v1, v0
  .line 132
    iget-wide v3, p0, Lcom/bumptech/glide/util/LruCache;->maxSize:J
    cmp-long v3, v1, v3
    const/4 v4, 0
    if-ltz v3, :L2
  .line 133
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/util/LruCache;->onItemEvicted(Ljava/lang/Object;Ljava/lang/Object;)V
  :L1
  .line 134
    monitor-exit p0
    return-object v4
  :L2
    if-eqz p2, :L4
  :L3
  .line 138
    iget-wide v5, p0, Lcom/bumptech/glide/util/LruCache;->currentSize:J
    add-long/2addr v5, v1
    iput-wide v5, p0, Lcom/bumptech/glide/util/LruCache;->currentSize:J
  :L4
  .line 140
    iget-object v1, p0, Lcom/bumptech/glide/util/LruCache;->cache:Ljava/util/Map;
    if-nez p2, :L5
    move-object v2, v4
    goto :L6
  :L5
    new-instance v2, Lcom/bumptech/glide/util/LruCache$Entry;
    invoke-direct { v2, p2, v0 }, Lcom/bumptech/glide/util/LruCache$Entry;-><init>(Ljava/lang/Object;I)V
  :L6
    invoke-interface { v1, p1, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/util/LruCache$Entry;
    if-eqz v0, :L7
  .line 142
    iget-wide v1, p0, Lcom/bumptech/glide/util/LruCache;->currentSize:J
    iget v3, v0, Lcom/bumptech/glide/util/LruCache$Entry;->size:I
    int-to-long v5, v3
    sub-long/2addr v1, v5
    iput-wide v1, p0, Lcom/bumptech/glide/util/LruCache;->currentSize:J
  .line 144
    iget-object v1, v0, Lcom/bumptech/glide/util/LruCache$Entry;->value:Ljava/lang/Object;
    invoke-virtual { v1, p2 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-nez p2, :L7
  .line 145
    iget-object p2, v0, Lcom/bumptech/glide/util/LruCache$Entry;->value:Ljava/lang/Object;
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/util/LruCache;->onItemEvicted(Ljava/lang/Object;Ljava/lang/Object;)V
  :L7
  .line 148
    invoke-direct { p0 }, Lcom/bumptech/glide/util/LruCache;->evict()V
    if-eqz v0, :L8
  .line 150
    iget-object v4, v0, Lcom/bumptech/glide/util/LruCache$Entry;->value:Ljava/lang/Object;
  :L8
    monitor-exit p0
    return-object v4
  :L9
    move-exception p1
  :L10
    monitor-exit p0
  :L11
    throw p1
.end method

.method public declared-synchronized remove(Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)TY;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 6
    monitor-enter p0
  :L0
  .line 160
    iget-object v0, p0, Lcom/bumptech/glide/util/LruCache;->cache:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/util/LruCache$Entry;
  :L1
    if-nez p1, :L2
  .line 162
    monitor-exit p0
    const/4 p1, 0
    return-object p1
  :L2
  .line 164
    iget-wide v0, p0, Lcom/bumptech/glide/util/LruCache;->currentSize:J
    iget v2, p1, Lcom/bumptech/glide/util/LruCache$Entry;->size:I
    int-to-long v2, v2
    sub-long/2addr v0, v2
    iput-wide v0, p0, Lcom/bumptech/glide/util/LruCache;->currentSize:J
  .line 165
    iget-object p1, p1, Lcom/bumptech/glide/util/LruCache$Entry;->value:Ljava/lang/Object;
  :L3
    monitor-exit p0
    return-object p1
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method

.method public declared-synchronized setSizeMultiplier(F)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L5 } :L2
  .registers 4
    monitor-enter p0
    const/4 v0, 0
    cmpg-float v0, p1, v0
    if-ltz v0, :L3
  :L0
  .line 45
    iget-wide v0, p0, Lcom/bumptech/glide/util/LruCache;->initialMaxSize:J
    long-to-float v0, v0
    mul-float/2addr v0, p1
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result p1
    int-to-long v0, p1
    iput-wide v0, p0, Lcom/bumptech/glide/util/LruCache;->maxSize:J
  .line 46
    invoke-direct { p0 }, Lcom/bumptech/glide/util/LruCache;->evict()V
  :L1
  .line 47
    monitor-exit p0
    return-void
  :L2
    move-exception p1
    goto :L4
  :L3
  .line 43
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Multiplier must be >= 0"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
    monitor-exit p0
  :L5
    throw p1
.end method

.method protected declared-synchronized trimToSize(J)V
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 10
    monitor-enter p0
  :L0
  .line 182
    iget-wide v0, p0, Lcom/bumptech/glide/util/LruCache;->currentSize:J
    cmp-long v0, v0, p1
    if-lez v0, :L2
  .line 183
    iget-object v0, p0, Lcom/bumptech/glide/util/LruCache;->cache:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  .line 184
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 185
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/bumptech/glide/util/LruCache$Entry;
  .line 186
    iget-wide v3, p0, Lcom/bumptech/glide/util/LruCache;->currentSize:J
    iget v5, v2, Lcom/bumptech/glide/util/LruCache$Entry;->size:I
    int-to-long v5, v5
    sub-long/2addr v3, v5
    iput-wide v3, p0, Lcom/bumptech/glide/util/LruCache;->currentSize:J
  .line 187
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
  .line 188
    invoke-interface { v0 }, Ljava/util/Iterator;->remove()V
  .line 189
    iget-object v0, v2, Lcom/bumptech/glide/util/LruCache$Entry;->value:Ljava/lang/Object;
    invoke-virtual { p0, v1, v0 }, Lcom/bumptech/glide/util/LruCache;->onItemEvicted(Ljava/lang/Object;Ljava/lang/Object;)V
  :L1
    goto :L0
  :L2
  .line 191
    monitor-exit p0
    return-void
  :L3
    move-exception p1
  :L4
    monitor-exit p0
  :L5
    throw p1
.end method
