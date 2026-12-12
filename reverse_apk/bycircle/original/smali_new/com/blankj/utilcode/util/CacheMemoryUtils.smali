.class public final Lcom/blankj/utilcode/util/CacheMemoryUtils;
.super Ljava/lang/Object;
.implements Lcom/blankj/utilcode/constant/CacheConstants;
.source "CacheMemoryUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;
  }
.end annotation

.field private final static CACHE_MAP:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Lcom/blankj/utilcode/util/CacheMemoryUtils;",
      ">;"
    }
  .end annotation
.end field

.field private final static DEFAULT_MAX_COUNT:I = 256

.field private final mCacheKey:Ljava/lang/String;

.field private final mMemoryCache:Landroidx/collection/LruCache;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/collection/LruCache<",
      "Ljava/lang/String;",
      "Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 23
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->CACHE_MAP:Ljava/util/Map;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Landroidx/collection/LruCache;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Landroidx/collection/LruCache<",
      "Ljava/lang/String;",
      "Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 68
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 69
    iput-object p1, p0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->mCacheKey:Ljava/lang/String;
  .line 70
    iput-object p2, p0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->mMemoryCache:Landroidx/collection/LruCache;
    return-void
.end method

.method public static getInstance()Lcom/blankj/utilcode/util/CacheMemoryUtils;
  .registers 1
    const/16 v0, 256
  .line 34
    invoke-static { v0 }, Lcom/blankj/utilcode/util/CacheMemoryUtils;->getInstance(I)Lcom/blankj/utilcode/util/CacheMemoryUtils;
    move-result-object v0
    return-object v0
.end method

.method public static getInstance(I)Lcom/blankj/utilcode/util/CacheMemoryUtils;
  .registers 2
  .line 44
    invoke-static { p0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/blankj/utilcode/util/CacheMemoryUtils;->getInstance(Ljava/lang/String;I)Lcom/blankj/utilcode/util/CacheMemoryUtils;
    move-result-object p0
    return-object p0
.end method

.method public static getInstance(Ljava/lang/String;I)Lcom/blankj/utilcode/util/CacheMemoryUtils;
  .catchall { :L0 .. :L3 } :L2
  .registers 6
  .line 55
    sget-object v0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->CACHE_MAP:Ljava/util/Map;
    invoke-interface { v0, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/CacheMemoryUtils;
    if-nez v1, :L4
  .line 57
    const-class v2, Lcom/blankj/utilcode/util/CacheMemoryUtils;
    monitor-enter v2
  :L0
  .line 58
    invoke-interface { v0, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/CacheMemoryUtils;
    if-nez v1, :L1
  .line 60
    new-instance v1, Lcom/blankj/utilcode/util/CacheMemoryUtils;
    new-instance v3, Landroidx/collection/LruCache;
    invoke-direct { v3, p1 }, Landroidx/collection/LruCache;-><init>(I)V
    invoke-direct { v1, p0, v3 }, Lcom/blankj/utilcode/util/CacheMemoryUtils;-><init>(Ljava/lang/String;Landroidx/collection/LruCache;)V
  .line 61
    invoke-interface { v0, p0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 63
    monitor-exit v2
    return-object v1
  :L2
    move-exception p0
    monitor-exit v2
  :L3
    throw p0
  :L4
    return-object v1
.end method

.method public clear()V
  .registers 2
  .line 156
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->mMemoryCache:Landroidx/collection/LruCache;
    invoke-virtual { v0 }, Landroidx/collection/LruCache;->evictAll()V
    return-void
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/String;",
      ")TT;"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 109
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/CacheMemoryUtils;->get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public get(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/String;",
      "TT;)TT;"
    }
  .end annotation
  .registers 8
  .line 121
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->mMemoryCache:Landroidx/collection/LruCache;
    invoke-virtual { v0, p1 }, Landroidx/collection/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;
    if-nez v0, :L0
    return-object p2
  :L0
  .line 123
    iget-wide v1, v0, Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;->dueTime:J
    const-wide/16 v3, -1
    cmp-long v1, v1, v3
    if-eqz v1, :L2
    iget-wide v1, v0, Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;->dueTime:J
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v3
    cmp-long v1, v1, v3
    if-ltz v1, :L1
    goto :L2
  :L1
  .line 127
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->mMemoryCache:Landroidx/collection/LruCache;
    invoke-virtual { v0, p1 }, Landroidx/collection/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    return-object p2
  :L2
  .line 125
    iget-object p1, v0, Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;->value:Ljava/lang/Object;
    return-object p1
.end method

.method public getCacheCount()I
  .registers 2
  .line 137
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->mMemoryCache:Landroidx/collection/LruCache;
    invoke-virtual { v0 }, Landroidx/collection/LruCache;->size()I
    move-result v0
    return v0
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 4
    const/4 v0, -1
  .line 85
    invoke-virtual { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/CacheMemoryUtils;->put(Ljava/lang/String;Ljava/lang/Object;I)V
    return-void
.end method

.method public put(Ljava/lang/String;Ljava/lang/Object;I)V
  .registers 8
    if-nez p2, :L0
    return-void
  :L0
    if-gez p3, :L1
    const-wide/16 v0, -1
    goto :L2
  :L1
  .line 97
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    mul-int/lit16 p3, p3, 1000
    int-to-long v2, p3
    add-long/2addr v0, v2
  :L2
  .line 98
    iget-object p3, p0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->mMemoryCache:Landroidx/collection/LruCache;
    new-instance v2, Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;
    invoke-direct { v2, v0, v1, p2 }, Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;-><init>(JLjava/lang/Object;)V
    invoke-virtual { p3, p1, v2 }, Landroidx/collection/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public remove(Ljava/lang/String;)Ljava/lang/Object;
  .registers 3
  .line 147
    iget-object v0, p0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->mMemoryCache:Landroidx/collection/LruCache;
    invoke-virtual { v0, p1 }, Landroidx/collection/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 149
    iget-object p1, p1, Lcom/blankj/utilcode/util/CacheMemoryUtils$CacheValue;->value:Ljava/lang/Object;
    return-object p1
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 75
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Lcom/blankj/utilcode/util/CacheMemoryUtils;->mCacheKey:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "@"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
