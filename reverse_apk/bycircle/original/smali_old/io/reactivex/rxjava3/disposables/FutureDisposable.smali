.class final Lio/reactivex/rxjava3/disposables/FutureDisposable;
.super Ljava/util/concurrent/atomic/AtomicReference;
.implements Lio/reactivex/rxjava3/disposables/Disposable;
.source "FutureDisposable.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/util/concurrent/atomic/AtomicReference<",
    "Ljava/util/concurrent/Future<",
    "*>;>;",
    "Lio/reactivex/rxjava3/disposables/Disposable;"
  }
.end annotation

.field private final static serialVersionUID:J = 6545242830671168775L

.field private final allowInterrupt:Z

.method constructor <init>(Ljava/util/concurrent/Future;Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "run",
      "allowInterrupt"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/Future<",
      "*>;Z)V"
    }
  .end annotation
  .registers 3
  .line 28
    invoke-direct { p0, p1 }, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V
  .line 29
    iput-boolean p2, p0, Lio/reactivex/rxjava3/disposables/FutureDisposable;->allowInterrupt:Z
    return-void
.end method

.method public dispose()V
  .registers 3
    const/4 v0, 0
  .line 40
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/disposables/FutureDisposable;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/Future;
    if-eqz v0, :L0
  .line 42
    iget-boolean v1, p0, Lio/reactivex/rxjava3/disposables/FutureDisposable;->allowInterrupt:Z
    invoke-interface { v0, v1 }, Ljava/util/concurrent/Future;->cancel(Z)Z
  :L0
    return-void
.end method

.method public isDisposed()Z
  .registers 2
  .line 34
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/disposables/FutureDisposable;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/Future;
    if-eqz v0, :L1
  .line 35
    invoke-interface { v0 }, Ljava/util/concurrent/Future;->isDone()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    return v0
.end method
