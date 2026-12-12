.class public Lcom/liulishuo/okdownload/core/file/FileLock;
.super Ljava/lang/Object;
.source "FileLock.java"

.field private final static TAG:Ljava/lang/String; = "FileLock"

.field private final static WAIT_RELEASE_LOCK_NANO:J

.field private final fileLockCountMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/concurrent/atomic/AtomicInteger;",
      ">;"
    }
  .end annotation
.end field

.field private final waitThreadForFileLockMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/Thread;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 3
  .line 91
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    const-wide/16 v1, 100
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/TimeUnit;->toNanos(J)J
    move-result-wide v0
    sput-wide v0, Lcom/liulishuo/okdownload/core/file/FileLock;->WAIT_RELEASE_LOCK_NANO:J
    return-void
.end method

.method constructor <init>()V
  .registers 3
  .line 48
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-direct { p0, v0, v1 }, Lcom/liulishuo/okdownload/core/file/FileLock;-><init>(Ljava/util/Map;Ljava/util/Map;)V
    return-void
.end method

.method constructor <init>(Ljava/util/Map;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/concurrent/atomic/AtomicInteger;",
      ">;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/Thread;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
  .line 44
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->waitThreadForFileLockMap:Ljava/util/Map;
    return-void
.end method

.method public decreaseLock(Ljava/lang/String;)V
  .catchall { :L0 .. :L1 } :L13
  .catchall { :L2 .. :L4 } :L9
  .catchall { :L6 .. :L8 } :L7
  .catchall { :L10 .. :L11 } :L9
  .catchall { :L14 .. :L15 } :L13
  .registers 7
  .line 67
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
    monitor-enter v0
  :L0
  .line 68
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/concurrent/atomic/AtomicInteger;
  .line 69
    monitor-exit v0
  :L1
    if-eqz v1, :L12
  .line 71
    invoke-virtual { v1 }, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I
    move-result v0
    if-nez v0, :L12
  .line 72
    const-string v0, "FileLock"
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "decreaseLock decrease lock-count to 0 "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v0, v2 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 74
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->waitThreadForFileLockMap:Ljava/util/Map;
    monitor-enter v0
  :L2
  .line 75
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->waitThreadForFileLockMap:Ljava/util/Map;
    invoke-interface { v2, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Thread;
    if-eqz v2, :L3
  .line 77
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->waitThreadForFileLockMap:Ljava/util/Map;
    invoke-interface { v3, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L3
  .line 79
    monitor-exit v0
  :L4
    if-eqz v2, :L5
  .line 82
    const-string v0, "FileLock"
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "decreaseLock "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " unpark locked thread "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 83
    invoke-virtual { p0, v2 }, Lcom/liulishuo/okdownload/core/file/FileLock;->unpark(Ljava/lang/Thread;)V
  :L5
  .line 85
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
    monitor-enter v1
  :L6
  .line 86
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 87
    monitor-exit v1
    return-void
  :L7
    move-exception p1
    monitor-exit v1
  :L8
    throw p1
  :L9
    move-exception p1
  :L10
  .line 79
    monitor-exit v0
  :L11
    throw p1
  :L12
    return-void
  :L13
    move-exception p1
  :L14
  .line 69
    monitor-exit v0
  :L15
    throw p1
.end method

.method public increaseLock(Ljava/lang/String;)V
  .catchall { :L0 .. :L1 } :L6
  .catchall { :L2 .. :L4 } :L3
  .catchall { :L7 .. :L8 } :L6
  .registers 6
  .line 53
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
    monitor-enter v0
  :L0
  .line 54
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/concurrent/atomic/AtomicInteger;
  .line 55
    monitor-exit v0
  :L1
    if-nez v1, :L5
  .line 57
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;
    const/4 v0, 0
    invoke-direct { v1, v0 }, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V
  .line 58
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
    monitor-enter v0
  :L2
  .line 59
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
    invoke-interface { v2, p1, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 60
    monitor-exit v0
    goto :L5
  :L3
    move-exception p1
    monitor-exit v0
  :L4
    throw p1
  :L5
  .line 62
    const-string v0, "FileLock"
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "increaseLock increase lock-count to "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1 }, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I
    move-result v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L6
    move-exception p1
  :L7
  .line 55
    monitor-exit v0
  :L8
    throw p1
.end method

.method isNotLocked(Ljava/util/concurrent/atomic/AtomicInteger;)Z
  .registers 2
  .line 113
    invoke-virtual { p1 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result p1
    if-gtz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method park()V
  .registers 3
  .line 118
    sget-wide v0, Lcom/liulishuo/okdownload/core/file/FileLock;->WAIT_RELEASE_LOCK_NANO:J
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-static { v0 }, Ljava/util/concurrent/locks/LockSupport;->park(Ljava/lang/Object;)V
    return-void
.end method

.method unpark(Ljava/lang/Thread;)V
  .registers 2
  .line 123
    invoke-static { p1 }, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V
    return-void
.end method

.method public waitForRelease(Ljava/lang/String;)V
  .catchall { :L0 .. :L1 } :L11
  .catchall { :L3 .. :L4 } :L7
  .catchall { :L8 .. :L9 } :L7
  .catchall { :L12 .. :L13 } :L11
  .registers 6
  .line 95
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
    monitor-enter v0
  :L0
  .line 96
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->fileLockCountMap:Ljava/util/Map;
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/concurrent/atomic/AtomicInteger;
  .line 97
    monitor-exit v0
  :L1
    if-eqz v1, :L10
  .line 98
    invoke-virtual { v1 }, Ljava/util/concurrent/atomic/AtomicInteger;->get()I
    move-result v0
    if-gtz v0, :L2
    goto :L10
  :L2
  .line 100
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->waitThreadForFileLockMap:Ljava/util/Map;
    monitor-enter v0
  :L3
  .line 101
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/FileLock;->waitThreadForFileLockMap:Ljava/util/Map;
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v3
    invoke-interface { v2, p1, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 102
    monitor-exit v0
  :L4
  .line 103
    const-string v0, "FileLock"
    new-instance v2, Ljava/lang/StringBuilder;
    const-string/jumbo v3, "waitForRelease start "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v0, v2 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  :L5
  .line 105
    invoke-virtual { p0, v1 }, Lcom/liulishuo/okdownload/core/file/FileLock;->isNotLocked(Ljava/util/concurrent/atomic/AtomicInteger;)Z
    move-result v0
    if-eqz v0, :L6
  .line 108
    const-string v0, "FileLock"
    new-instance v1, Ljava/lang/StringBuilder;
    const-string/jumbo v2, "waitForRelease finish "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L6
  .line 106
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/FileLock;->park()V
    goto :L5
  :L7
    move-exception p1
  :L8
  .line 102
    monitor-exit v0
  :L9
    throw p1
  :L10
    return-void
  :L11
    move-exception p1
  :L12
  .line 97
    monitor-exit v0
  :L13
    throw p1
.end method
