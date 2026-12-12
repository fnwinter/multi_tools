.class public interface abstract Lio/reactivex/rxjava3/core/SingleConverter;
.super Ljava/lang/Object;
.source "SingleConverter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    "R:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation
.annotation runtime Ljava/lang/FunctionalInterface;
.end annotation

.method public abstract apply(Lio/reactivex/rxjava3/core/Single;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "upstream"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/core/Single<",
      "TT;>;)TR;"
    }
  .end annotation
.end method
