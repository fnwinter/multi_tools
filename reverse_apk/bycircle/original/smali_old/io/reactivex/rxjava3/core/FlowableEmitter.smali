.class public interface abstract Lio/reactivex/rxjava3/core/FlowableEmitter;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/core/Emitter;
.source "FlowableEmitter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lio/reactivex/rxjava3/core/Emitter<",
    "TT;>;"
  }
.end annotation

.method public abstract isCancelled()Z
.end method

.method public abstract requested()J
.end method

.method public abstract serialize()Lio/reactivex/rxjava3/core/FlowableEmitter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/core/FlowableEmitter<",
      "TT;>;"
    }
  .end annotation
.end method

.method public abstract setCancellable(Lio/reactivex/rxjava3/functions/Cancellable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "c"
    }
  .end annotation
.end method

.method public abstract setDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "d"
    }
  .end annotation
.end method

.method public abstract tryOnError(Ljava/lang/Throwable;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "t"
    }
  .end annotation
.end method
