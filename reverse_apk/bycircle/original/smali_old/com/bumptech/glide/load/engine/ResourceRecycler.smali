.class Lcom/bumptech/glide/load/engine/ResourceRecycler;
.super Ljava/lang/Object;
.source "ResourceRecycler.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/engine/ResourceRecycler$ResourceRecyclerCallback;
  }
.end annotation

.field private final handler:Landroid/os/Handler;

.field private isRecycling:Z

.method constructor <init>()V
  .registers 4
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 11
    new-instance v0, Landroid/os/Handler;
  .line 12
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    new-instance v2, Lcom/bumptech/glide/load/engine/ResourceRecycler$ResourceRecyclerCallback;
    invoke-direct { v2 }, Lcom/bumptech/glide/load/engine/ResourceRecycler$ResourceRecyclerCallback;-><init>()V
    invoke-direct { v0, v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/ResourceRecycler;->handler:Landroid/os/Handler;
    return-void
.end method

.method declared-synchronized recycle(Lcom/bumptech/glide/load/engine/Resource;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "*>;Z)V"
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 5
    monitor-enter p0
  :L0
  .line 15
    iget-boolean v0, p0, Lcom/bumptech/glide/load/engine/ResourceRecycler;->isRecycling:Z
    const/4 v1, 1
    if-nez v0, :L2
    if-eqz p2, :L1
    goto :L2
  :L1
  .line 21
    iput-boolean v1, p0, Lcom/bumptech/glide/load/engine/ResourceRecycler;->isRecycling:Z
  .line 22
    invoke-interface { p1 }, Lcom/bumptech/glide/load/engine/Resource;->recycle()V
    const/4 p1, 0
  .line 23
    iput-boolean p1, p0, Lcom/bumptech/glide/load/engine/ResourceRecycler;->isRecycling:Z
    goto :L3
  :L2
  .line 19
    iget-object p2, p0, Lcom/bumptech/glide/load/engine/ResourceRecycler;->handler:Landroid/os/Handler;
    invoke-virtual { p2, v1, p1 }, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/os/Message;->sendToTarget()V
  :L3
  .line 25
    monitor-exit p0
    return-void
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method
