.class Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLockPool;
.super Ljava/lang/Object;
.source "DiskCacheWriteLocker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "WriteLockPool"
.end annotation

.field private final static MAX_POOL_SIZE:I = 10

.field private final pool:Ljava/util/Queue;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Queue<",
      "Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 2
  .line 84
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 81
    new-instance v0, Ljava/util/ArrayDeque;
    invoke-direct { v0 }, Ljava/util/ArrayDeque;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLockPool;->pool:Ljava/util/Queue;
    return-void
.end method

.method obtain()Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock;
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 3
  .line 88
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLockPool;->pool:Ljava/util/Queue;
    monitor-enter v0
  :L0
  .line 89
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLockPool;->pool:Ljava/util/Queue;
    invoke-interface { v1 }, Ljava/util/Queue;->poll()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock;
  .line 90
    monitor-exit v0
  :L1
    if-nez v1, :L2
  .line 92
    new-instance v0, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock;-><init>()V
    return-object v0
  :L2
    return-object v1
  :L3
    move-exception v1
  :L4
  .line 90
    monitor-exit v0
  :L5
    throw v1
.end method

.method offer(Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock;)V
  .catchall { :L0 .. :L3 } :L2
  .registers 5
  .line 98
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLockPool;->pool:Ljava/util/Queue;
    monitor-enter v0
  :L0
  .line 99
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLockPool;->pool:Ljava/util/Queue;
    invoke-interface { v1 }, Ljava/util/Queue;->size()I
    move-result v1
    const/16 v2, 10
    if-ge v1, v2, :L1
  .line 100
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLockPool;->pool:Ljava/util/Queue;
    invoke-interface { v1, p1 }, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z
  :L1
  .line 102
    monitor-exit v0
    return-void
  :L2
    move-exception p1
    monitor-exit v0
  :L3
    throw p1
.end method
