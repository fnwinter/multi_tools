.class public interface abstract Lio/reactivex/rxjava3/core/Observer;
.super Ljava/lang/Object;
.source "Observer.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.method public abstract onComplete()V
.end method

.method public abstract onError(Ljava/lang/Throwable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "e"
    }
  .end annotation
.end method

.method public abstract onNext(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "t"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
.end method

.method public abstract onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "d"
    }
  .end annotation
.end method
