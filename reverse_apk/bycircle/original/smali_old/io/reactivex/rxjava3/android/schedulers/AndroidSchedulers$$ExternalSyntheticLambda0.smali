.class public final synthetic Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Ljava/util/concurrent/Callable;
.source "D8$$SyntheticClass"

.method public synthetic constructor <init>()V
  .registers 1
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final call()Ljava/lang/Object;
  .registers 2
  .line 0
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->lambda$static$0()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    return-object v0
.end method
