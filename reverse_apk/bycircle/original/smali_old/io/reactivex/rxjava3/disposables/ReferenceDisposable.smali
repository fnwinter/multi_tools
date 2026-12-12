.class abstract Lio/reactivex/rxjava3/disposables/ReferenceDisposable;
.super Ljava/util/concurrent/atomic/AtomicReference;
.implements Lio/reactivex/rxjava3/disposables/Disposable;
.source "ReferenceDisposable.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/util/concurrent/atomic/AtomicReference<",
    "TT;>;",
    "Lio/reactivex/rxjava3/disposables/Disposable;"
  }
.end annotation

.field private final static serialVersionUID:J = 6537757548749041217L

.method constructor <init>(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 3
  .line 32
    const-string v0, "value is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V
    return-void
.end method

.method public final dispose()V
  .registers 2
  .line 39
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/disposables/ReferenceDisposable;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v0, 0
  .line 41
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/disposables/ReferenceDisposable;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
  .line 43
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/disposables/ReferenceDisposable;->onDisposed(Ljava/lang/Object;)V
  :L0
    return-void
.end method

.method public final isDisposed()Z
  .registers 2
  .line 50
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/disposables/ReferenceDisposable;->get()Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method protected abstract onDisposed(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
.end method
