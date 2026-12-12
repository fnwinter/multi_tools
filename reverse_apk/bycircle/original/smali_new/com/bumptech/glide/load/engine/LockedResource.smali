.class final Lcom/bumptech/glide/load/engine/LockedResource;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/Resource;
.implements Lcom/bumptech/glide/util/pool/FactoryPools$Poolable;
.source "LockedResource.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Z:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/engine/Resource<",
    "TZ;>;",
    "Lcom/bumptech/glide/util/pool/FactoryPools$Poolable;"
  }
.end annotation

.field private final static POOL:Landroidx/core/util/Pools$Pool;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/core/util/Pools$Pool<",
      "Lcom/bumptech/glide/load/engine/LockedResource<",
      "*>;>;"
    }
  .end annotation
.end field

.field private isLocked:Z

.field private isRecycled:Z

.field private final stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;

.field private toWrap:Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/engine/Resource<",
      "TZ;>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 2
  .line 18
    new-instance v0, Lcom/bumptech/glide/load/engine/LockedResource$1;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/LockedResource$1;-><init>()V
    const/16 v1, 20
  .line 19
    invoke-static { v1, v0 }, Lcom/bumptech/glide/util/pool/FactoryPools;->threadSafe(ILcom/bumptech/glide/util/pool/FactoryPools$Factory;)Landroidx/core/util/Pools$Pool;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/engine/LockedResource;->POOL:Landroidx/core/util/Pools$Pool;
    return-void
.end method

.method constructor <init>()V
  .registers 2
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 27
    invoke-static { }, Lcom/bumptech/glide/util/pool/StateVerifier;->newInstance()Lcom/bumptech/glide/util/pool/StateVerifier;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    return-void
.end method

.method private init(Lcom/bumptech/glide/load/engine/Resource;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "TZ;>;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 45
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->isRecycled:Z
    const/4 v0, 1
  .line 46
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->isLocked:Z
  .line 47
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/LockedResource;->toWrap:Lcom/bumptech/glide/load/engine/Resource;
    return-void
.end method

.method static obtain(Lcom/bumptech/glide/load/engine/Resource;)Lcom/bumptech/glide/load/engine/LockedResource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Z:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "TZ;>;)",
      "Lcom/bumptech/glide/load/engine/LockedResource<",
      "TZ;>;"
    }
  .end annotation
  .registers 2
  .line 35
    sget-object v0, Lcom/bumptech/glide/load/engine/LockedResource;->POOL:Landroidx/core/util/Pools$Pool;
    invoke-interface { v0 }, Landroidx/core/util/Pools$Pool;->acquire()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/load/engine/LockedResource;
    invoke-static { v0 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/load/engine/LockedResource;
  .line 36
    invoke-direct { v0, p0 }, Lcom/bumptech/glide/load/engine/LockedResource;->init(Lcom/bumptech/glide/load/engine/Resource;)V
    return-object v0
.end method

.method private release()V
  .registers 2
    const/4 v0, 0
  .line 51
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->toWrap:Lcom/bumptech/glide/load/engine/Resource;
  .line 52
    sget-object v0, Lcom/bumptech/glide/load/engine/LockedResource;->POOL:Landroidx/core/util/Pools$Pool;
    invoke-interface { v0, p0 }, Landroidx/core/util/Pools$Pool;->release(Ljava/lang/Object;)Z
    return-void
.end method

.method public get()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TZ;"
    }
  .end annotation
  .registers 2
  .line 76
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->toWrap:Lcom/bumptech/glide/load/engine/Resource;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/Resource;->get()Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method public getResourceClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "TZ;>;"
    }
  .end annotation
  .registers 2
  .line 70
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->toWrap:Lcom/bumptech/glide/load/engine/Resource;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/Resource;->getResourceClass()Ljava/lang/Class;
    move-result-object v0
    return-object v0
.end method

.method public getSize()I
  .registers 2
  .line 81
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->toWrap:Lcom/bumptech/glide/load/engine/Resource;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/Resource;->getSize()I
    move-result v0
    return v0
.end method

.method public getVerifier()Lcom/bumptech/glide/util/pool/StateVerifier;
  .registers 2
  .line 98
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    return-object v0
.end method

.method public declared-synchronized recycle()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 86
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    invoke-virtual { v0 }, Lcom/bumptech/glide/util/pool/StateVerifier;->throwIfRecycled()V
    const/4 v0, 1
  .line 88
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->isRecycled:Z
  .line 89
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->isLocked:Z
    if-nez v0, :L1
  .line 90
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->toWrap:Lcom/bumptech/glide/load/engine/Resource;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/Resource;->recycle()V
  .line 91
    invoke-direct { p0 }, Lcom/bumptech/glide/load/engine/LockedResource;->release()V
  :L1
  .line 93
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method declared-synchronized unlock()V
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L2 .. :L4 } :L3
  .registers 3
    monitor-enter p0
  :L0
  .line 56
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->stateVerifier:Lcom/bumptech/glide/util/pool/StateVerifier;
    invoke-virtual { v0 }, Lcom/bumptech/glide/util/pool/StateVerifier;->throwIfRecycled()V
  .line 58
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->isLocked:Z
    if-eqz v0, :L2
    const/4 v0, 0
  .line 61
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->isLocked:Z
  .line 62
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/LockedResource;->isRecycled:Z
    if-eqz v0, :L1
  .line 63
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/LockedResource;->recycle()V
  :L1
  .line 65
    monitor-exit p0
    return-void
  :L2
  .line 59
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Already unlocked"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
    move-exception v0
    monitor-exit p0
  :L4
    throw v0
.end method
