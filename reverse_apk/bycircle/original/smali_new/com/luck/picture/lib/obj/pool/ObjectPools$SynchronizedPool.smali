.class public Lcom/luck/picture/lib/obj/pool/ObjectPools$SynchronizedPool;
.super Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;
.source "ObjectPools.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/luck/picture/lib/obj/pool/ObjectPools;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "SynchronizedPool"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool<",
    "TT;>;"
  }
.end annotation

.field private final mLock:Ljava/lang/Object;

.method public constructor <init>()V
  .registers 2
  .line 63
    invoke-direct { p0 }, Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;-><init>()V
  .line 64
    new-instance v0, Ljava/lang/Object;
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    iput-object v0, p0, Lcom/luck/picture/lib/obj/pool/ObjectPools$SynchronizedPool;->mLock:Ljava/lang/Object;
    return-void
.end method

.method public acquire()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L1
  .registers 3
  .line 68
    iget-object v0, p0, Lcom/luck/picture/lib/obj/pool/ObjectPools$SynchronizedPool;->mLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 69
    invoke-super { p0 }, Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;->acquire()Ljava/lang/Object;
    move-result-object v1
    monitor-exit v0
    return-object v1
  :L1
    move-exception v1
  .line 70
    monitor-exit v0
  :L2
    throw v1
.end method

.method public destroy()V
  .catchall { :L0 .. :L2 } :L1
  .registers 3
  .line 82
    iget-object v0, p0, Lcom/luck/picture/lib/obj/pool/ObjectPools$SynchronizedPool;->mLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 83
    invoke-super { p0 }, Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;->destroy()V
  .line 84
    monitor-exit v0
    return-void
  :L1
    move-exception v1
    monitor-exit v0
  :L2
    throw v1
.end method

.method public release(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)Z"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L1
  .registers 3
  .line 75
    iget-object v0, p0, Lcom/luck/picture/lib/obj/pool/ObjectPools$SynchronizedPool;->mLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 76
    invoke-super { p0, p1 }, Lcom/luck/picture/lib/obj/pool/ObjectPools$SimpleObjectPool;->release(Ljava/lang/Object;)Z
    move-result p1
    monitor-exit v0
    return p1
  :L1
    move-exception p1
  .line 77
    monitor-exit v0
  :L2
    throw p1
.end method
