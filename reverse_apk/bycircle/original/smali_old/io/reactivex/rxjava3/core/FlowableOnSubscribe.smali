.class public interface abstract Lio/reactivex/rxjava3/core/FlowableOnSubscribe;
.super Ljava/lang/Object;
.source "FlowableOnSubscribe.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation
.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation

.method public abstract subscribe(Lio/reactivex/rxjava3/core/FlowableEmitter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "emitter"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/FlowableEmitter<",
      "TT;>;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Throwable;
    }
  .end annotation
.end method
