.class Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "EngineJob.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/EngineJob;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "CallResourceReady"
.end annotation

.field private final cb:Lcom/bumptech/glide/request/ResourceCallback;

.field final synthetic this$0:Lcom/bumptech/glide/load/engine/EngineJob;

.method constructor <init>(Lcom/bumptech/glide/load/engine/EngineJob;Lcom/bumptech/glide/request/ResourceCallback;)V
  .registers 3
  .line 415
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 416
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->cb:Lcom/bumptech/glide/request/ResourceCallback;
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L1 } :L8
  .catchall { :L1 .. :L3 } :L5
  .catchall { :L3 .. :L4 } :L8
  .catchall { :L6 .. :L7 } :L5
  .catchall { :L7 .. :L9 } :L8
  .registers 5
  .line 423
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->cb:Lcom/bumptech/glide/request/ResourceCallback;
    invoke-interface { v0 }, Lcom/bumptech/glide/request/ResourceCallback;->getLock()Ljava/lang/Object;
    move-result-object v0
    monitor-enter v0
  :L0
  .line 424
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    monitor-enter v1
  :L1
  .line 425
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    iget-object v2, v2, Lcom/bumptech/glide/load/engine/EngineJob;->cbs:Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->cb:Lcom/bumptech/glide/request/ResourceCallback;
    invoke-virtual { v2, v3 }, Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;->contains(Lcom/bumptech/glide/request/ResourceCallback;)Z
    move-result v2
    if-eqz v2, :L2
  .line 427
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    iget-object v2, v2, Lcom/bumptech/glide/load/engine/EngineJob;->engineResource:Lcom/bumptech/glide/load/engine/EngineResource;
    invoke-virtual { v2 }, Lcom/bumptech/glide/load/engine/EngineResource;->acquire()V
  .line 428
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->cb:Lcom/bumptech/glide/request/ResourceCallback;
    invoke-virtual { v2, v3 }, Lcom/bumptech/glide/load/engine/EngineJob;->callCallbackOnResourceReady(Lcom/bumptech/glide/request/ResourceCallback;)V
  .line 429
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->cb:Lcom/bumptech/glide/request/ResourceCallback;
    invoke-virtual { v2, v3 }, Lcom/bumptech/glide/load/engine/EngineJob;->removeCallback(Lcom/bumptech/glide/request/ResourceCallback;)V
  :L2
  .line 431
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallResourceReady;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    invoke-virtual { v2 }, Lcom/bumptech/glide/load/engine/EngineJob;->decrementPendingCallbacks()V
  .line 432
    monitor-exit v1
  :L3
  .line 433
    monitor-exit v0
  :L4
    return-void
  :L5
    move-exception v2
  :L6
  .line 432
    monitor-exit v1
  :L7
    throw v2
  :L8
    move-exception v1
  .line 433
    monitor-exit v0
  :L9
    throw v1
.end method
