.class final Lio/reactivex/rxjava3/core/Scheduler$PeriodicDirectTask;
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
  name = "PeriodicDirectTask"
.end annotation

.field volatile disposed:Z

.field final run:Ljava/lang/Runnable;

.field final worker:Lio/reactivex/rxjava3/core/Scheduler$Worker;

.method constructor <init>(Ljava/lang/Runnable;Lio/reactivex/rxjava3/core/Scheduler$Worker;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "run",
      "worker"
    }
  .end annotation
  .registers 3
  .line 534
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 535
    iput-object p1, p0, Lio/reactivex/rxjava3/core/Scheduler$PeriodicDirectTask;->run:Ljava/lang/Runnable;
  .line 536
    iput-object p2, p0, Lio/reactivex/rxjava3/core/Scheduler$PeriodicDirectTask;->worker:Lio/reactivex/rxjava3/core/Scheduler$Worker;
    return-void
.end method

.method public dispose()V
  .registers 2
    const/4 v0, 1
  .line 554
    iput-boolean v0, p0, Lio/reactivex/rxjava3/core/Scheduler$PeriodicDirectTask;->disposed:Z
  .line 555
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$PeriodicDirectTask;->worker:Lio/reactivex/rxjava3/core/Scheduler$Worker;
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/core/Scheduler$Worker;->dispose()V
    return-void
.end method

.method public getWrappedRunnable()Ljava/lang/Runnable;
  .registers 2
  .line 565
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$PeriodicDirectTask;->run:Ljava/lang/Runnable;
    return-object v0
.end method

.method public isDisposed()Z
  .registers 2
  .line 560
    iget-boolean v0, p0, Lio/reactivex/rxjava3/core/Scheduler$PeriodicDirectTask;->disposed:Z
    return v0
.end method

.method public run()V
  .catchall { :L0 .. :L1 } :L2
  .registers 3
  .line 541
    iget-boolean v0, p0, Lio/reactivex/rxjava3/core/Scheduler$PeriodicDirectTask;->disposed:Z
    if-nez v0, :L3
  :L0
  .line 543
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Scheduler$PeriodicDirectTask;->run:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 545
    invoke-static { v0 }, Lio/reactivex/rxjava3/exceptions/Exceptions;->throwIfFatal(Ljava/lang/Throwable;)V
  .line 546
    iget-object v1, p0, Lio/reactivex/rxjava3/core/Scheduler$PeriodicDirectTask;->worker:Lio/reactivex/rxjava3/core/Scheduler$Worker;
    invoke-virtual { v1 }, Lio/reactivex/rxjava3/core/Scheduler$Worker;->dispose()V
  .line 547
    invoke-static { v0 }, Lio/reactivex/rxjava3/internal/util/ExceptionHelper;->wrapOrThrow(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
    move-result-object v0
    throw v0
  :L3
    return-void
.end method
