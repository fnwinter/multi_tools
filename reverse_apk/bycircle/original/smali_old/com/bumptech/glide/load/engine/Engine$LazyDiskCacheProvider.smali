.class Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/DecodeJob$DiskCacheProvider;
.source "Engine.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/Engine;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "LazyDiskCacheProvider"
.end annotation

.field private volatile diskCache:Lcom/bumptech/glide/load/engine/cache/DiskCache;

.field private final factory:Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;

.method constructor <init>(Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;)V
  .registers 2
  .line 444
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 445
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->factory:Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;
    return-void
.end method

.method declared-synchronized clearDiskCacheIfCreated()V
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 2
    monitor-enter p0
  :L0
  .line 450
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->diskCache:Lcom/bumptech/glide/load/engine/cache/DiskCache;
  :L1
    if-nez v0, :L2
  .line 451
    monitor-exit p0
    return-void
  :L2
  .line 453
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->diskCache:Lcom/bumptech/glide/load/engine/cache/DiskCache;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/cache/DiskCache;->clear()V
  :L3
  .line 454
    monitor-exit p0
    return-void
  :L4
    move-exception v0
  :L5
    monitor-exit p0
  :L6
    throw v0
.end method

.method public getDiskCache()Lcom/bumptech/glide/load/engine/cache/DiskCache;
  .catchall { :L0 .. :L4 } :L3
  .registers 2
  .line 458
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->diskCache:Lcom/bumptech/glide/load/engine/cache/DiskCache;
    if-nez v0, :L5
  .line 459
    monitor-enter p0
  :L0
  .line 460
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->diskCache:Lcom/bumptech/glide/load/engine/cache/DiskCache;
    if-nez v0, :L1
  .line 461
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->factory:Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;->build()Lcom/bumptech/glide/load/engine/cache/DiskCache;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->diskCache:Lcom/bumptech/glide/load/engine/cache/DiskCache;
  :L1
  .line 463
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->diskCache:Lcom/bumptech/glide/load/engine/cache/DiskCache;
    if-nez v0, :L2
  .line 464
    new-instance v0, Lcom/bumptech/glide/load/engine/cache/DiskCacheAdapter;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/cache/DiskCacheAdapter;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->diskCache:Lcom/bumptech/glide/load/engine/cache/DiskCache;
  :L2
  .line 466
    monitor-exit p0
    goto :L5
  :L3
    move-exception v0
    monitor-exit p0
  :L4
    throw v0
  :L5
  .line 468
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/Engine$LazyDiskCacheProvider;->diskCache:Lcom/bumptech/glide/load/engine/cache/DiskCache;
    return-object v0
.end method
