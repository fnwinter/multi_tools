.class Lcom/bumptech/glide/load/engine/EngineJob$CallLoadFailed;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "EngineJob.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/EngineJob;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "CallLoadFailed"
.end annotation

.field private final cb:Lcom/bumptech/glide/request/ResourceCallback;

.field final synthetic this$0:Lcom/bumptech/glide/load/engine/EngineJob;

.method constructor <init>(Lcom/bumptech/glide/load/engine/EngineJob;Lcom/bumptech/glide/request/ResourceCallback;)V
  .registers 3
  .line 391
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallLoadFailed;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 392
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallLoadFailed;->cb:Lcom/bumptech/glide/request/ResourceCallback;
    return-void
.end method

.method public run()V
  .catchall { :L0 .. :L1 } :L8
  .catchall { :L1 .. :L3 } :L5
  .catchall { :L3 .. :L4 } :L8
  .catchall { :L6 .. :L7 } :L5
  .catchall { :L7 .. :L9 } :L8
  .registers 5
  .line 399
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallLoadFailed;->cb:Lcom/bumptech/glide/request/ResourceCallback;
    invoke-interface { v0 }, Lcom/bumptech/glide/request/ResourceCallback;->getLock()Ljava/lang/Object;
    move-result-object v0
    monitor-enter v0
  :L0
  .line 400
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallLoadFailed;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    monitor-enter v1
  :L1
  .line 401
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallLoadFailed;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    iget-object v2, v2, Lcom/bumptech/glide/load/engine/EngineJob;->cbs:Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallLoadFailed;->cb:Lcom/bumptech/glide/request/ResourceCallback;
    invoke-virtual { v2, v3 }, Lcom/bumptech/glide/load/engine/EngineJob$ResourceCallbacksAndExecutors;->contains(Lcom/bumptech/glide/request/ResourceCallback;)Z
    move-result v2
    if-eqz v2, :L2
  .line 402
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallLoadFailed;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallLoadFailed;->cb:Lcom/bumptech/glide/request/ResourceCallback;
    invoke-virtual { v2, v3 }, Lcom/bumptech/glide/load/engine/EngineJob;->callCallbackOnLoadFailed(Lcom/bumptech/glide/request/ResourceCallback;)V
  :L2
  .line 405
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/EngineJob$CallLoadFailed;->this$0:Lcom/bumptech/glide/load/engine/EngineJob;
    invoke-virtual { v2 }, Lcom/bumptech/glide/load/engine/EngineJob;->decrementPendingCallbacks()V
  .line 406
    monitor-exit v1
  :L3
  .line 407
    monitor-exit v0
  :L4
    return-void
  :L5
    move-exception v2
  :L6
  .line 406
    monitor-exit v1
  :L7
    throw v2
  :L8
    move-exception v1
  .line 407
    monitor-exit v0
  :L9
    throw v1
.end method
