.class public interface abstract Lio/reactivex/rxjava3/core/Emitter;
.super Ljava/lang/Object;
.source "Emitter.java"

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
      "error"
    }
  .end annotation
.end method

.method public abstract onNext(Ljava/lang/Object;)V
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
