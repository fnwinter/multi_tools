.class public final Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;
.super Ljava/lang/Object;
.source "RxAndroidPlugins.java"

.field private static volatile onInitMainThreadHandler:Lio/reactivex/rxjava3/functions/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lio/reactivex/rxjava3/functions/Function<",
      "Ljava/util/concurrent/Callable<",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;"
    }
  .end annotation
.end field

.field private static volatile onMainThreadHandler:Lio/reactivex/rxjava3/functions/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lio/reactivex/rxjava3/functions/Function<",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;"
    }
  .end annotation
.end field

.method private constructor <init>()V
  .registers 3
  .line 111
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 112
    new-instance v0, Ljava/lang/AssertionError;
    const-string v1, "No instances."
    invoke-direct { v0, v1 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v0
.end method

.method static apply(Lio/reactivex/rxjava3/functions/Function;Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      "R:",
      "Ljava/lang/Object;",
      ">(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "TT;TR;>;TT;)TR;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 105
    invoke-interface { p0, p1 }, Lio/reactivex/rxjava3/functions/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 107
    invoke-static { p0 }, Lio/reactivex/rxjava3/exceptions/Exceptions;->propagate(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
    move-result-object p0
    throw p0
.end method

.method static applyRequireNonNull(Lio/reactivex/rxjava3/functions/Function;Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Scheduler;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "Ljava/util/concurrent/Callable<",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;",
      "Ljava/util/concurrent/Callable<",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Scheduler;"
    }
  .end annotation
  .registers 2
  .line 96
    invoke-static { p0, p1 }, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->apply(Lio/reactivex/rxjava3/functions/Function;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lio/reactivex/rxjava3/core/Scheduler;
    if-eqz p0, :L0
    return-object p0
  :L0
  .line 98
    new-instance p0, Ljava/lang/NullPointerException;
    const-string p1, "Scheduler Callable returned null"
    invoke-direct { p0, p1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static callRequireNonNull(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Scheduler;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/Callable<",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Scheduler;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L2
  .registers 2
  :L0
  .line 85
    invoke-interface { p0 }, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lio/reactivex/rxjava3/core/Scheduler;
    if-eqz p0, :L1
    return-object p0
  :L1
  .line 87
    new-instance p0, Ljava/lang/NullPointerException;
    const-string v0, "Scheduler Callable returned null"
    invoke-direct { p0, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
  :L2
    move-exception p0
  .line 91
    invoke-static { p0 }, Lio/reactivex/rxjava3/exceptions/Exceptions;->propagate(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
    move-result-object p0
    throw p0
.end method

.method public static getInitMainThreadSchedulerHandler()Lio/reactivex/rxjava3/functions/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/functions/Function<",
      "Ljava/util/concurrent/Callable<",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;"
    }
  .end annotation
  .registers 1
  .line 64
    sget-object v0, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->onInitMainThreadHandler:Lio/reactivex/rxjava3/functions/Function;
    return-object v0
.end method

.method public static getOnMainThreadSchedulerHandler()Lio/reactivex/rxjava3/functions/Function;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lio/reactivex/rxjava3/functions/Function<",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;"
    }
  .end annotation
  .registers 1
  .line 72
    sget-object v0, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->onMainThreadHandler:Lio/reactivex/rxjava3/functions/Function;
    return-object v0
.end method

.method public static initMainThreadScheduler(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Scheduler;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/concurrent/Callable<",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;)",
      "Lio/reactivex/rxjava3/core/Scheduler;"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L1
  .line 37
    sget-object v0, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->onInitMainThreadHandler:Lio/reactivex/rxjava3/functions/Function;
    if-nez v0, :L0
  .line 39
    invoke-static { p0 }, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->callRequireNonNull(Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p0
    return-object p0
  :L0
  .line 41
    invoke-static { v0, p0 }, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->applyRequireNonNull(Lio/reactivex/rxjava3/functions/Function;Ljava/util/concurrent/Callable;)Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p0
    return-object p0
  :L1
  .line 35
    new-instance p0, Ljava/lang/NullPointerException;
    const-string v0, "scheduler == null"
    invoke-direct { p0, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static onMainThreadScheduler(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Scheduler;
  .registers 2
    if-eqz p0, :L1
  .line 52
    sget-object v0, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->onMainThreadHandler:Lio/reactivex/rxjava3/functions/Function;
    if-nez v0, :L0
    return-object p0
  :L0
  .line 56
    invoke-static { v0, p0 }, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->apply(Lio/reactivex/rxjava3/functions/Function;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lio/reactivex/rxjava3/core/Scheduler;
    return-object p0
  :L1
  .line 50
    new-instance p0, Ljava/lang/NullPointerException;
    const-string v0, "scheduler == null"
    invoke-direct { p0, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static reset()V
  .registers 1
    const/4 v0, 0
  .line 79
    invoke-static { v0 }, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->setInitMainThreadSchedulerHandler(Lio/reactivex/rxjava3/functions/Function;)V
  .line 80
    invoke-static { v0 }, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->setMainThreadSchedulerHandler(Lio/reactivex/rxjava3/functions/Function;)V
    return-void
.end method

.method public static setInitMainThreadSchedulerHandler(Lio/reactivex/rxjava3/functions/Function;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "Ljava/util/concurrent/Callable<",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;)V"
    }
  .end annotation
  .registers 1
  .line 30
    sput-object p0, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->onInitMainThreadHandler:Lio/reactivex/rxjava3/functions/Function;
    return-void
.end method

.method public static setMainThreadSchedulerHandler(Lio/reactivex/rxjava3/functions/Function;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/functions/Function<",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      "Lio/reactivex/rxjava3/core/Scheduler;",
      ">;)V"
    }
  .end annotation
  .registers 1
  .line 45
    sput-object p0, Lio/reactivex/rxjava3/android/plugins/RxAndroidPlugins;->onMainThreadHandler:Lio/reactivex/rxjava3/functions/Function;
    return-void
.end method
