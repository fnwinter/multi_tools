.class public final synthetic Lio/reactivex/rxjava3/android/MainThreadDisposable$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lio/reactivex/rxjava3/android/MainThreadDisposable;

.method public synthetic constructor <init>(Lio/reactivex/rxjava3/android/MainThreadDisposable;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lio/reactivex/rxjava3/android/MainThreadDisposable$$ExternalSyntheticLambda0;->f$0:Lio/reactivex/rxjava3/android/MainThreadDisposable;
    return-void
.end method

.method public final run()V
  .registers 2
  .line 0
    iget-object v0, p0, Lio/reactivex/rxjava3/android/MainThreadDisposable$$ExternalSyntheticLambda0;->f$0:Lio/reactivex/rxjava3/android/MainThreadDisposable;
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/android/MainThreadDisposable;->onDispose()V
    return-void
.end method
