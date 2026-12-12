.class Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock;
.super Ljava/lang/Object;
.source "DiskCacheWriteLocker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "WriteLock"
.end annotation

.field interestedThreads:I

.field final lock:Ljava/util/concurrent/locks/Lock;

.method constructor <init>()V
  .registers 2
  .line 76
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 72
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;
    invoke-direct { v0 }, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/cache/DiskCacheWriteLocker$WriteLock;->lock:Ljava/util/concurrent/locks/Lock;
    return-void
.end method
