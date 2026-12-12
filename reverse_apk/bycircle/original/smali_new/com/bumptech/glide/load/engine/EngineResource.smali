.class Lcom/bumptech/glide/load/engine/EngineResource;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/Resource;
.source "EngineResource.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Z:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/engine/Resource<",
    "TZ;>;"
  }
.end annotation

.field private acquired:I

.field private final isMemoryCacheable:Z

.field private final isRecyclable:Z

.field private isRecycled:Z

.field private final key:Lcom/bumptech/glide/load/Key;

.field private final listener:Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;

.field private final resource:Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/engine/Resource<",
      "TZ;>;"
    }
  .end annotation
.end field

.method constructor <init>(Lcom/bumptech/glide/load/engine/Resource;ZZLcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "TZ;>;ZZ",
      "Lcom/bumptech/glide/load/Key;",
      "Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;",
      ")V"
    }
  .end annotation
  .registers 6
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 33
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/Resource;
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/EngineResource;->resource:Lcom/bumptech/glide/load/engine/Resource;
  .line 34
    iput-boolean p2, p0, Lcom/bumptech/glide/load/engine/EngineResource;->isMemoryCacheable:Z
  .line 35
    iput-boolean p3, p0, Lcom/bumptech/glide/load/engine/EngineResource;->isRecyclable:Z
  .line 36
    iput-object p4, p0, Lcom/bumptech/glide/load/engine/EngineResource;->key:Lcom/bumptech/glide/load/Key;
  .line 37
    invoke-static { p5 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/EngineResource;->listener:Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
    return-void
.end method

.method declared-synchronized acquire()V
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L2 .. :L4 } :L3
  .registers 3
    monitor-enter p0
  :L0
  .line 89
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->isRecycled:Z
    if-nez v0, :L2
  .line 92
    iget v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->acquired:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->acquired:I
  :L1
  .line 93
    monitor-exit p0
    return-void
  :L2
  .line 90
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Cannot acquire a recycled resource"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
    move-exception v0
    monitor-exit p0
  :L4
    throw v0
.end method

.method public get()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TZ;"
    }
  .end annotation
  .registers 2
  .line 57
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->resource:Lcom/bumptech/glide/load/engine/Resource;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/Resource;->get()Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method

.method getResource()Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "TZ;>;"
    }
  .end annotation
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->resource:Lcom/bumptech/glide/load/engine/Resource;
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
  .line 51
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->resource:Lcom/bumptech/glide/load/engine/Resource;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/Resource;->getResourceClass()Ljava/lang/Class;
    move-result-object v0
    return-object v0
.end method

.method public getSize()I
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->resource:Lcom/bumptech/glide/load/engine/Resource;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/Resource;->getSize()I
    move-result v0
    return v0
.end method

.method isMemoryCacheable()Z
  .registers 2
  .line 45
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->isMemoryCacheable:Z
    return v0
.end method

.method public declared-synchronized recycle()V
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L5 } :L4
  .registers 3
    monitor-enter p0
  :L0
  .line 67
    iget v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->acquired:I
    if-gtz v0, :L3
  .line 70
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->isRecycled:Z
    if-nez v0, :L2
    const/4 v0, 1
  .line 73
    iput-boolean v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->isRecycled:Z
  .line 74
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->isRecyclable:Z
    if-eqz v0, :L1
  .line 75
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->resource:Lcom/bumptech/glide/load/engine/Resource;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/Resource;->recycle()V
  :L1
  .line 77
    monitor-exit p0
    return-void
  :L2
  .line 71
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Cannot recycle a resource that has already been recycled"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
  .line 68
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Cannot recycle a resource while it is still acquired"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L4
    move-exception v0
    monitor-exit p0
  :L5
    throw v0
.end method

.method release()V
  .catchall { :L0 .. :L3 } :L6
  .catchall { :L5 .. :L7 } :L6
  .registers 3
  .line 107
    monitor-enter p0
  :L0
  .line 108
    iget v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->acquired:I
    if-lez v0, :L5
    const/4 v1, 1
    sub-int/2addr v0, v1
  .line 111
    iput v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->acquired:I
    if-nez v0, :L1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
  .line 114
    monitor-exit p0
  :L3
    if-eqz v1, :L4
  .line 116
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->listener:Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/EngineResource;->key:Lcom/bumptech/glide/load/Key;
    invoke-interface { v0, v1, p0 }, Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;->onResourceReleased(Lcom/bumptech/glide/load/Key;Lcom/bumptech/glide/load/engine/EngineResource;)V
  :L4
    return-void
  :L5
  .line 109
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Cannot release a recycled or not yet acquired resource"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L6
    move-exception v0
  .line 114
    monitor-exit p0
  :L7
    throw v0
.end method

.method public declared-synchronized toString()Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    const-string v0, "EngineResource{isMemoryCacheable="
    monitor-enter p0
  :L0
  .line 122
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/EngineResource;->isMemoryCacheable:Z
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", listener="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/EngineResource;->listener:Lcom/bumptech/glide/load/engine/EngineResource$ResourceListener;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", key="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/EngineResource;->key:Lcom/bumptech/glide/load/Key;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", acquired="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/bumptech/glide/load/engine/EngineResource;->acquired:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isRecycled="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/bumptech/glide/load/engine/EngineResource;->isRecycled:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", resource="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/EngineResource;->resource:Lcom/bumptech/glide/load/engine/Resource;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
    monitor-exit p0
    return-object v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method
