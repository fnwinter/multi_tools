.class final Lcom/bumptech/glide/disklrucache/DiskLruCache$DiskLruCacheThreadFactory;
.super Ljava/lang/Object;
.implements Ljava/util/concurrent/ThreadFactory;
.source "DiskLruCache.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/disklrucache/DiskLruCache;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "DiskLruCacheThreadFactory"
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 932
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/bumptech/glide/disklrucache/DiskLruCache$1;)V
  .registers 2
  .line 932
    invoke-direct { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$DiskLruCacheThreadFactory;-><init>()V
    return-void
.end method

.method public declared-synchronized newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 935
    new-instance v0, Ljava/lang/Thread;
    const-string v1, "glide-disk-lru-cache-thread"
    invoke-direct { v0, p1, v1 }, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    const/4 p1, 1
  .line 936
    invoke-virtual { v0, p1 }, Ljava/lang/Thread;->setPriority(I)V
  :L1
  .line 937
    monitor-exit p0
    return-object v0
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
