.class public final Lio/reactivex/rxjava3/disposables/SerialDisposable;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/disposables/Disposable;
.source "SerialDisposable.java"

.field final resource:Ljava/util/concurrent/atomic/AtomicReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/atomic/AtomicReference<",
      "Lio/reactivex/rxjava3/disposables/Disposable;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 33
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;
    invoke-direct { v0 }, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V
    iput-object v0, p0, Lio/reactivex/rxjava3/disposables/SerialDisposable;->resource:Ljava/util/concurrent/atomic/AtomicReference;
    return-void
.end method

.method public constructor <init>(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "initialDisposable"
    }
  .end annotation
  .registers 3
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;
    invoke-direct { v0, p1 }, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lio/reactivex/rxjava3/disposables/SerialDisposable;->resource:Ljava/util/concurrent/atomic/AtomicReference;
    return-void
.end method

.method public dispose()V
  .registers 2
  .line 81
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/SerialDisposable;->resource:Ljava/util/concurrent/atomic/AtomicReference;
    invoke-static { v0 }, Lio/reactivex/rxjava3/internal/disposables/DisposableHelper;->dispose(Ljava/util/concurrent/atomic/AtomicReference;)Z
    return-void
.end method

.method public get()Lio/reactivex/rxjava3/disposables/Disposable;
  .registers 3
  .line 72
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/SerialDisposable;->resource:Ljava/util/concurrent/atomic/AtomicReference;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lio/reactivex/rxjava3/disposables/Disposable;
  .line 73
    sget-object v1, Lio/reactivex/rxjava3/internal/disposables/DisposableHelper;->DISPOSED:Lio/reactivex/rxjava3/internal/disposables/DisposableHelper;
    if-ne v0, v1, :L0
  .line 74
    invoke-static { }, Lio/reactivex/rxjava3/disposables/Disposable;->disposed()Lio/reactivex/rxjava3/disposables/Disposable;
    move-result-object v0
  :L0
    return-object v0
.end method

.method public isDisposed()Z
  .registers 2
  .line 86
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/SerialDisposable;->resource:Ljava/util/concurrent/atomic/AtomicReference;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lio/reactivex/rxjava3/disposables/Disposable;
    invoke-static { v0 }, Lio/reactivex/rxjava3/internal/disposables/DisposableHelper;->isDisposed(Lio/reactivex/rxjava3/disposables/Disposable;)Z
    move-result v0
    return v0
.end method

.method public replace(Lio/reactivex/rxjava3/disposables/Disposable;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "next"
    }
  .end annotation
  .registers 3
  .line 63
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/SerialDisposable;->resource:Ljava/util/concurrent/atomic/AtomicReference;
    invoke-static { v0, p1 }, Lio/reactivex/rxjava3/internal/disposables/DisposableHelper;->replace(Ljava/util/concurrent/atomic/AtomicReference;Lio/reactivex/rxjava3/disposables/Disposable;)Z
    move-result p1
    return p1
.end method

.method public set(Lio/reactivex/rxjava3/disposables/Disposable;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "next"
    }
  .end annotation
  .registers 3
  .line 52
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/SerialDisposable;->resource:Ljava/util/concurrent/atomic/AtomicReference;
    invoke-static { v0, p1 }, Lio/reactivex/rxjava3/internal/disposables/DisposableHelper;->set(Ljava/util/concurrent/atomic/AtomicReference;Lio/reactivex/rxjava3/disposables/Disposable;)Z
    move-result p1
    return p1
.end method
