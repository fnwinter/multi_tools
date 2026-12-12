.class final Lio/reactivex/rxjava3/disposables/RunnableDisposable;
.super Lio/reactivex/rxjava3/disposables/ReferenceDisposable;
.source "RunnableDisposable.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lio/reactivex/rxjava3/disposables/ReferenceDisposable<",
    "Ljava/lang/Runnable;",
    ">;"
  }
.end annotation

.field private final static serialVersionUID:J = -8219729196779211169L

.method constructor <init>(Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 25
    invoke-direct { p0, p1 }, Lio/reactivex/rxjava3/disposables/ReferenceDisposable;-><init>(Ljava/lang/Object;)V
    return-void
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
  .line 20
    check-cast p1, Ljava/lang/Runnable;
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/disposables/RunnableDisposable;->onDisposed(Ljava/lang/Runnable;)V
    return-void
.end method

.method protected onDisposed(Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 30
    invoke-interface { p1 }, Ljava/lang/Runnable;->run()V
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 35
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "RunnableDisposable(disposed="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/disposables/RunnableDisposable;->isDisposed()Z
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lio/reactivex/rxjava3/disposables/RunnableDisposable;->get()Ljava/lang/Object;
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
