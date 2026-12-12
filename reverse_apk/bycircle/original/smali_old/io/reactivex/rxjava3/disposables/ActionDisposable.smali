.class final Lio/reactivex/rxjava3/disposables/ActionDisposable;
.super Lio/reactivex/rxjava3/disposables/ReferenceDisposable;
.source "ActionDisposable.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lio/reactivex/rxjava3/disposables/ReferenceDisposable<",
    "Lio/reactivex/rxjava3/functions/Action;",
    ">;"
  }
.end annotation

.field private final static serialVersionUID:J = -8219729196779211169L

.method constructor <init>(Lio/reactivex/rxjava3/functions/Action;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 27
    invoke-direct { p0, p1 }, Lio/reactivex/rxjava3/disposables/ReferenceDisposable;-><init>(Ljava/lang/Object;)V
    return-void
.end method

.method protected onDisposed(Lio/reactivex/rxjava3/functions/Action;)V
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
  .line 33
    invoke-interface { p1 }, Lio/reactivex/rxjava3/functions/Action;->run()V
  :L1
    return-void
  :L2
    move-exception p1
  .line 35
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
  .line 22
    check-cast p1, Lio/reactivex/rxjava3/functions/Action;
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/disposables/ActionDisposable;->onDisposed(Lio/reactivex/rxjava3/functions/Action;)V
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 41
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "ActionDisposable(disposed="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/disposables/ActionDisposable;->isDisposed()Z
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/disposables/ActionDisposable;->get()Ljava/lang/Object;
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
