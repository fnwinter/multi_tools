.class final Lio/reactivex/rxjava3/disposables/SubscriptionDisposable;
.super Lio/reactivex/rxjava3/disposables/ReferenceDisposable;
.source "SubscriptionDisposable.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lio/reactivex/rxjava3/disposables/ReferenceDisposable<",
    "Lorg/reactivestreams/Subscription;",
    ">;"
  }
.end annotation

.field private final static serialVersionUID:J = -707001650852963139L

.method constructor <init>(Lorg/reactivestreams/Subscription;)V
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
    check-cast p1, Lorg/reactivestreams/Subscription;
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/disposables/SubscriptionDisposable;->onDisposed(Lorg/reactivestreams/Subscription;)V
    return-void
.end method

.method protected onDisposed(Lorg/reactivestreams/Subscription;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 32
    invoke-interface { p1 }, Lorg/reactivestreams/Subscription;->cancel()V
    return-void
.end method
