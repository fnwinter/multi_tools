.class final Lcom/bumptech/glide/load/engine/ActiveResources;
.super Ljava/lang/Object;
.source "ActiveResources.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;,
    Lcom/bumptech/glide/load/engine/ActiveResources$DequeuedResourceCallback;
  }
.end annotation

.field final activeEngineResources:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/bumptech/glide/load/Key;",
      "Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;",
      ">;"
    }
  .end annotation
.end field

.field private volatile cb:Lcom/bumptech/glide/load/engine/ActiveResources$DequeuedResourceCallback;

.field private final isActiveResourceRetentionAllowed:Z

.field private volatile isShutdown:Z

.field private listener:Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;

.field private final monitorClearedResourcesExecutor:Ljava/util/concurrent/Executor;

.field private final resourceReferenceQueue:Ljava/lang/ref/ReferenceQueue;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/ReferenceQueue<",
      "Lcom/bumptech/glide/load/engine/EngineResource<",
      "*>;>;"
    }
  .end annotation
.end field

.method constructor <init>(Z)V
  .registers 3
  .line 32
    new-instance v0, Lcom/bumptech/glide/load/engine/ActiveResources$1;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/ActiveResources$1;-><init>()V
  .line 34
    invoke-static { v0 }, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;
    move-result-object v0
  .line 32
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/load/engine/ActiveResources;-><init>(ZLjava/util/concurrent/Executor;)V
    return-void
.end method

.method constructor <init>(ZLjava/util/concurrent/Executor;)V
  .registers 4
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->activeEngineResources:Ljava/util/Map;
  .line 24
    new-instance v0, Ljava/lang/ref/ReferenceQueue;
    invoke-direct { v0 }, Ljava/lang/ref/ReferenceQueue;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->resourceReferenceQueue:Ljava/lang/ref/ReferenceQueue;
  .line 54
    iput-boolean p1, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->isActiveResourceRetentionAllowed:Z
  .line 55
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->monitorClearedResourcesExecutor:Ljava/util/concurrent/Executor;
  .line 57
    new-instance p1, Lcom/bumptech/glide/load/engine/ActiveResources$2;
    invoke-direct { p1, p0 }, Lcom/bumptech/glide/load/engine/ActiveResources$2;-><init>(Lcom/bumptech/glide/load/engine/ActiveResources;)V
    invoke-interface { p2, p1 }, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method declared-synchronized activate(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      "Lcom/bumptech/glide/load/engine/EngineResource<",
      "*>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 6
    monitor-enter p0
  :L0
  .line 75
    new-instance v0, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->resourceReferenceQueue:Ljava/lang/ref/ReferenceQueue;
    iget-boolean v2, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->isActiveResourceRetentionAllowed:Z
    invoke-direct { v0, p1, p2, v1, v2 }, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;-><init>(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;Ljava/lang/ref/ReferenceQueue;Z)V
  .line 79
    iget-object p2, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->activeEngineResources:Ljava/util/Map;
    invoke-interface { p2, p1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;
    if-eqz p1, :L1
  .line 81
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;->reset()V
  :L1
  .line 83
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method cleanReferenceQueue()V
  .catch Ljava/lang/InterruptedException; { :L1 .. :L2 } :L3
  .registers 2
  :L0
  .line 126
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->isShutdown:Z
    if-nez v0, :L4
  :L1
  .line 128
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->resourceReferenceQueue:Ljava/lang/ref/ReferenceQueue;
    invoke-virtual { v0 }, Ljava/lang/ref/ReferenceQueue;->remove()Ljava/lang/ref/Reference;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;
  .line 129
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/load/engine/ActiveResources;->cleanupActiveReference(Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;)V
  .line 132
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->cb:Lcom/bumptech/glide/load/engine/ActiveResources$DequeuedResourceCallback;
    if-eqz v0, :L0
  .line 134
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/ActiveResources$DequeuedResourceCallback;->onResourceDequeued()V
  :L2
    goto :L0
  :L3
  .line 138
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Thread;->interrupt()V
    goto :L0
  :L4
    return-void
.end method

.method cleanupActiveReference(Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;)V
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L3 .. :L5 } :L4
  .registers 9
  .line 109
    monitor-enter p0
  :L0
  .line 110
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->activeEngineResources:Ljava/util/Map;
    iget-object v1, p1, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;->key:Lcom/bumptech/glide/load/Key;
    invoke-interface { v0, v1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 112
    iget-boolean v0, p1, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;->isCacheable:Z
    if-eqz v0, :L3
    iget-object v0, p1, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;->resource:Lcom/bumptech/glide/load/engine/Resource;
    if-nez v0, :L1
    goto :L3
  :L1
  .line 115
    monitor-exit p0
  :L2
  .line 117
    new-instance v0, Lcom/bumptech/glide/load/engine/EngineResource;
    iget-object v2, p1, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;->resource:Lcom/bumptech/glide/load/engine/Resource;
    iget-object v5, p1, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;->key:Lcom/bumptech/glide/load/Key;
    iget-object v6, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->listener:Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
    const/4 v3, 1
    const/4 v4, 0
    move-object v1, v0
    invoke-direct/range { v1 .. v6 }, Lcom/bumptech/glide/load/engine/EngineResource;-><init>(Lcom/bumptech/glide/load/engine/Resource;ZZLcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;)V
  .line 120
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->listener:Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
    iget-object p1, p1, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;->key:Lcom/bumptech/glide/load/Key;
    invoke-interface { v1, p1, v0 }, Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;->onResourceReleased(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;)V
    return-void
  :L3
  .line 113
    monitor-exit p0
    return-void
  :L4
    move-exception p1
  .line 115
    monitor-exit p0
  :L5
    throw p1
.end method

.method declared-synchronized deactivate(Lcom/bumptech/glide/load/Key;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 86
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->activeEngineResources:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;
    if-eqz p1, :L1
  .line 88
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;->reset()V
  :L1
  .line 90
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method declared-synchronized get(Lcom/bumptech/glide/load/Key;)Lcom/bumptech/glide/load/engine/EngineResource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/Key;",
      ")",
      "Lcom/bumptech/glide/load/engine/EngineResource<",
      "*>;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 3
    monitor-enter p0
  :L0
  .line 94
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->activeEngineResources:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;
  :L1
    if-nez p1, :L2
  .line 96
    monitor-exit p0
    const/4 p1, 0
    return-object p1
  :L2
  .line 99
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/load/engine/EngineResource;
    if-nez v0, :L3
  .line 101
    invoke-virtual { p0, p1 }, Lcom/bumptech/glide/load/engine/ActiveResources;->cleanupActiveReference(Lcom/bumptech/glide/load/engine/ActiveResources$ResourceWeakReference;)V
  :L3
  .line 103
    monitor-exit p0
    return-object v0
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method

.method setDequeuedResourceCallback(Lcom/bumptech/glide/load/engine/ActiveResources$DequeuedResourceCallback;)V
  .registers 2
  .line 145
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->cb:Lcom/bumptech/glide/load/engine/ActiveResources$DequeuedResourceCallback;
    return-void
.end method

.method setListener(Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;)V
  .catchall { :L0 .. :L1 } :L7
  .catchall { :L1 .. :L2 } :L4
  .catchall { :L2 .. :L3 } :L7
  .catchall { :L5 .. :L6 } :L4
  .catchall { :L6 .. :L8 } :L7
  .registers 3
  .line 67
    monitor-enter p1
  :L0
  .line 68
    monitor-enter p0
  :L1
  .line 69
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->listener:Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
  .line 70
    monitor-exit p0
  :L2
  .line 71
    monitor-exit p1
  :L3
    return-void
  :L4
    move-exception v0
  :L5
  .line 70
    monitor-exit p0
  :L6
    throw v0
  :L7
    move-exception v0
  .line 71
    monitor-exit p1
  :L8
    throw v0
.end method

.method shutdown()V
  .registers 3
    const/4 v0, 1
  .line 155
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->isShutdown:Z
  .line 156
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/ActiveResources;->monitorClearedResourcesExecutor:Ljava/util/concurrent/Executor;
    instance-of v1, v0, Ljava/util/concurrent/ExecutorService;
    if-eqz v1, :L0
  .line 157
    check-cast v0, Ljava/util/concurrent/ExecutorService;
  .line 158
    invoke-static { v0 }, Lcom/bumptech/glide/util/Executors;->shutdownAndAwaitTermination(Ljava/util/concurrent/ExecutorService;)V
  :L0
    return-void
.end method
