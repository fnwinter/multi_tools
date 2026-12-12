.class final Lio/reactivex/rxjava3/disposables/AutoCloseableDisposable;
.super Lio/reactivex/rxjava3/disposables/ReferenceDisposable;
.source "AutoCloseableDisposable.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lio/reactivex/rxjava3/disposables/ReferenceDisposable<",
    "Ljava/lang/AutoCloseable;",
    ">;"
  }
.end annotation

.field private final static serialVersionUID:J = -6646144244598696847L

.method constructor <init>(Ljava/lang/AutoCloseable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 28
    invoke-direct { p0, p1 }, Lio/reactivex/rxjava3/disposables/ReferenceDisposable;-><init>(Ljava/lang/Object;)V
    return-void
.end method

.method protected onDisposed(Ljava/lang/AutoCloseable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 34
    invoke-interface { p1 }, Ljava/lang/AutoCloseable;->close()V
  :L1
    return-void
  :L2
    move-exception p1
  .line 36
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/util/ExceptionHelper;->wrapOrThrow(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
    move-result-object p1
    throw p1
.end method

.method protected bridge synthetic onDisposed(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 23
    check-cast p1, Ljava/lang/AutoCloseable;
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/disposables/AutoCloseableDisposable;->onDisposed(Ljava/lang/AutoCloseable;)V
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 42
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "AutoCloseableDisposable(disposed="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/disposables/AutoCloseableDisposable;->isDisposed()Z
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/disposables/AutoCloseableDisposable;->get()Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
