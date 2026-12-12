.class public abstract Lio/reactivex/rxjava3/flowables/GroupedFlowable;
.super Lio/reactivex/rxjava3/core/Flowable;
.source "GroupedFlowable.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<K:",
    "Ljava/lang/Object;",
    "T:",
    "Ljava/lang/Object;",
    ">",
    "Lio/reactivex/rxjava3/core/Flowable<",
    "TT;>;"
  }
.end annotation

.field final key:Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TK;"
    }
  .end annotation
.end field

.method protected constructor <init>(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "key"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TK;)V"
    }
  .end annotation
  .registers 2
  .line 41
    invoke-direct { p0 }, Lio/reactivex/rxjava3/core/Flowable;-><init>()V
  .line 42
    iput-object p1, p0, Lio/reactivex/rxjava3/flowables/GroupedFlowable;->key:Ljava/lang/Object;
    return-void
.end method

.method public getKey()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TK;"
    }
  .end annotation
  .registers 2
  .line 52
    iget-object v0, p0, Lio/reactivex/rxjava3/flowables/GroupedFlowable;->key:Ljava/lang/Object;
    return-object v0
.end method
