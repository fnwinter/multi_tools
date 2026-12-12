.class public interface abstract Lio/reactivex/rxjava3/disposables/Disposable;
.super Ljava/lang/Object;
.source "Disposable.java"

.method public static disposed()Lio/reactivex/rxjava3/disposables/Disposable;
  .registers 1
  .line 158
    sget-object v0, Lio/reactivex/rxjava3/internal/disposables/EmptyDisposable;->INSTANCE:Lio/reactivex/rxjava3/internal/disposables/EmptyDisposable;
    return-object v0
.end method

.method public static empty()Lio/reactivex/rxjava3/disposables/Disposable;
  .registers 1
  .line 148
    sget-object v0, Lio/reactivex/rxjava3/internal/functions/Functions;->EMPTY_RUNNABLE:Ljava/lang/Runnable;
    invoke-static { v0 }, Lio/reactivex/rxjava3/disposables/Disposable;->fromRunnable(Ljava/lang/Runnable;)Lio/reactivex/rxjava3/disposables/Disposable;
    move-result-object v0
    return-object v0
.end method

.method public static fromAction(Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "action"
    }
  .end annotation
  .registers 2
  .line 63
    const-string v0, "action is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 64
    new-instance v0, Lio/reactivex/rxjava3/disposables/ActionDisposable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/disposables/ActionDisposable;-><init>(Lio/reactivex/rxjava3/functions/Action;)V
    return-object v0
.end method

.method public static fromAutoCloseable(Ljava/lang/AutoCloseable;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "autoCloseable"
    }
  .end annotation
  .registers 2
  .line 123
    const-string v0, "autoCloseable is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 124
    new-instance v0, Lio/reactivex/rxjava3/disposables/AutoCloseableDisposable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/disposables/AutoCloseableDisposable;-><init>(Ljava/lang/AutoCloseable;)V
    return-object v0
.end method

.method public static fromFuture(Ljava/util/concurrent/Future;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "future"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/Future<",
      "*>;)",
      "Lio/reactivex/rxjava3/disposables/Disposable;"
    }
  .end annotation
  .registers 2
  .line 80
    const-string v0, "future is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    const/4 v0, 1
  .line 81
    invoke-static { p0, v0 }, Lio/reactivex/rxjava3/disposables/Disposable;->fromFuture(Ljava/util/concurrent/Future;Z)Lio/reactivex/rxjava3/disposables/Disposable;
    move-result-object p0
    return-object p0
.end method

.method public static fromFuture(Ljava/util/concurrent/Future;Z)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "future",
      "allowInterrupt"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/Future<",
      "*>;Z)",
      "Lio/reactivex/rxjava3/disposables/Disposable;"
    }
  .end annotation
  .registers 3
  .line 95
    const-string v0, "future is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 96
    new-instance v0, Lio/reactivex/rxjava3/disposables/FutureDisposable;
    invoke-direct { v0, p0, p1 }, Lio/reactivex/rxjava3/disposables/FutureDisposable;-><init>(Ljava/util/concurrent/Future;Z)V
    return-object v0
.end method

.method public static fromRunnable(Ljava/lang/Runnable;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "run"
    }
  .end annotation
  .registers 2
  .line 49
    const-string v0, "run is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 50
    new-instance v0, Lio/reactivex/rxjava3/disposables/RunnableDisposable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/disposables/RunnableDisposable;-><init>(Ljava/lang/Runnable;)V
    return-object v0
.end method

.method public static fromSubscription(Lorg/reactivestreams/Subscription;)Lio/reactivex/rxjava3/disposables/Disposable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "subscription"
    }
  .end annotation
  .registers 2
  .line 109
    const-string v0, "subscription is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 110
    new-instance v0, Lio/reactivex/rxjava3/disposables/SubscriptionDisposable;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/disposables/SubscriptionDisposable;-><init>(Lorg/reactivestreams/Subscription;)V
    return-object v0
.end method

.method public static toAutoCloseable(Lio/reactivex/rxjava3/disposables/Disposable;)Ljava/lang/AutoCloseable;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "disposable"
    }
  .end annotation
  .registers 2
  .line 137
    const-string v0, "disposable is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 138
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    new-instance v0, Lio/reactivex/rxjava3/disposables/Disposable$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/disposables/Disposable$$ExternalSyntheticLambda0;-><init>(Lio/reactivex/rxjava3/disposables/Disposable;)V
    return-object v0
.end method

.method public abstract dispose()V
.end method

.method public abstract isDisposed()Z
.end method
