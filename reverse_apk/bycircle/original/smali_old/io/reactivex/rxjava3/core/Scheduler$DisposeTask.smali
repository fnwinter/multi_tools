.class final Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/disposables/Disposable;
.implements Ljava/lang/Runnable;
.implements Lio/reactivex/rxjava3/schedulers/SchedulerRunnableIntrospection;
.source "Scheduler.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/reactivex/rxjava3/core/Scheduler;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "DisposeTask"
.end annotation

.field final decoratedRun:Ljava/lang/Runnable;

.field runner:Ljava/lang/Thread;

.field final w:Lio/reactivex/rxjava3/core/Scheduler$Worker;

.method constructor <init>(Ljava/lang/Runnable;Lio/reactivex/rxjava3/core/Scheduler$Worker;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "decoratedRun",
      "w"
    }
  .end annotation
  .registers 3
  .line 580
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 581
    iput-object p1, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->decoratedRun:Ljava/lang/Runnable;
  .line 582
    iput-object p2, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->w:Lio/reactivex/rxjava3/core/Scheduler$Worker;
    return-void
.end method

.method public dispose()V
  .registers 3
  .line 598
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->runner:Ljava/lang/Thread;
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    if-ne v0, v1, :L0
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->w:Lio/reactivex/rxjava3/core/Scheduler$Worker;
    instance-of v1, v0, Lio/reactivex/rxjava3/internal/schedulers/NewThreadWorker;
    if-eqz v1, :L0
  .line 599
    check-cast v0, Lio/reactivex/rxjava3/internal/schedulers/NewThreadWorker;
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/internal/schedulers/NewThreadWorker;->shutdown()V
    goto :L1
  :L0
  .line 601
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->w:Lio/reactivex/rxjava3/core/Scheduler$Worker;
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Scheduler$Worker;->dispose()V
  :L1
    return-void
.end method

.method public getWrappedRunnable()Ljava/lang/Runnable;
  .registers 2
  .line 612
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->decoratedRun:Ljava/lang/Runnable;
    return-object v0
.end method

.method public isDisposed()Z
  .registers 2
  .line 607
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->w:Lio/reactivex/rxjava3/core/Scheduler$Worker;
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Scheduler$Worker;->isDisposed()Z
    move-result v0
    return v0
.end method

.method public run()V
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .line 587
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    iput-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->runner:Ljava/lang/Thread;
    const/4 v0, 0
  :L0
  .line 589
    iget-object v1, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->decoratedRun:Ljava/lang/Runnable;
    invoke-interface { v1 }, Ljava/lang/Runnable;->run()V
  :L1
  .line 591
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->dispose()V
  .line 592
    iput-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->runner:Ljava/lang/Thread;
    return-void
  :L2
    move-exception v1
  .line 591
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->dispose()V
  .line 592
    iput-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$DisposeTask;->runner:Ljava/lang/Thread;
  .line 593
    throw v1
.end method
