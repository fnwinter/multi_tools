.class public final Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;
.super Ljava/lang/Object;
.source "AndroidSchedulers.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers$MainHolder;
  }
.end annotation

.field private final static MAIN_THREAD:Lio/reactivex/rxjava3/core/Scheduler;

.method static constructor <clinit>()V
  .registers 1
  .line 33
    new-instance v0, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers$$ExternalSyntheticLambda0;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers$$ExternalSyntheticLambda0;-><init>()V
  .line 34
    invoke-static { v0 }, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->initMainThreadScheduler(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    sput-object v0, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->MAIN_THREAD:Lio/reactivex/rxjava3/core/Scheduler;
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .line 87
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 88
    new-instance v0, Ljava/lang/AssertionError;
    const-string v1, "No instances."
    invoke-direct { v0, v1 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v0
.end method

.method public static from(Landroid/os/Looper;)Lio/reactivex/rxjava3/core/Scheduler;
  .registers 2
    const/4 v0, 1
  .line 55
    invoke-static { p0, v0 }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->from(Landroid/os/Looper;Z)Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p0
    return-object p0
.end method

.method public static from(Landroid/os/Looper;Z)Lio/reactivex/rxjava3/core/Scheduler;
  .registers 4
    if-eqz p0, :L0
  .line 84
    new-instance v0, Lio/reactivex/rxjava3/android/schedulers/HandlerScheduler;
    new-instance v1, Landroid/os/Handler;
    invoke-direct { v1, p0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-direct { v0, v1, p1 }, Lio/reactivex/rxjava3/android/schedulers/HandlerScheduler;-><init>(Landroid/os/Handler;Z)V
    return-object v0
  :L0
  .line 67
    new-instance p0, Ljava/lang/NullPointerException;
    const-string p1, "looper == null"
    invoke-direct { p0, p1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static synthetic lambda$static$0()Lio/reactivex/rxjava3/core/Scheduler;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 1
  .line 34
    sget-object v0, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers$MainHolder;->DEFAULT:Lio/reactivex/rxjava3/core/Scheduler;
    return-object v0
.end method

.method public static mainThread()Lio/reactivex/rxjava3/core/Scheduler;
  .registers 1
  .line 44
    sget-object v0, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->MAIN_THREAD:Lio/reactivex/rxjava3/core/Scheduler;
    invoke-static { v0 }, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->onMainThreadScheduler(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    return-object v0
.end method
