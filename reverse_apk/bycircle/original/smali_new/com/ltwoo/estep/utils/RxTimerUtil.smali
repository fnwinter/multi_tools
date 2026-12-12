.class public Lcom/ltwoo/estep/utils/RxTimerUtil;
.super Ljava/lang/Object;
.source "RxTimerUtil.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;
  }
.end annotation

.field private static mDisposable:Lio/reactivex/rxjava3/disposables/Disposable;

.method static bridge synthetic \u002d$$Nest$sfputmDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 1
    sput-object p0, Lcom/ltwoo/estep/utils/RxTimerUtil;->mDisposable:Lio/reactivex/rxjava3/disposables/Disposable;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static cancel()V
  .registers 2
  .line 101
    sget-object v0, Lcom/ltwoo/estep/utils/RxTimerUtil;->mDisposable:Lio/reactivex/rxjava3/disposables/Disposable;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lio/reactivex/rxjava3/disposables/Disposable;->isDisposed()Z
    move-result v0
    if-nez v0, :L0
  .line 102
    sget-object v0, Lcom/ltwoo/estep/utils/RxTimerUtil;->mDisposable:Lio/reactivex/rxjava3/disposables/Disposable;
    invoke-interface { v0 }, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V
  .line 103
    const-string v0, "mDisposable"
    const-string v1, "====\u5b9a\u65f6\u5668\u53d6\u6d88======"
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static cancel(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "tag"
    }
  .end annotation
  .registers 3
  .line 110
    sget-object v0, Lcom/ltwoo/estep/utils/RxTimerUtil;->mDisposable:Lio/reactivex/rxjava3/disposables/Disposable;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lio/reactivex/rxjava3/disposables/Disposable;->isDisposed()Z
    move-result v0
    if-nez v0, :L0
  .line 111
    sget-object v0, Lcom/ltwoo/estep/utils/RxTimerUtil;->mDisposable:Lio/reactivex/rxjava3/disposables/Disposable;
    invoke-interface { v0 }, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V
  .line 112
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "====\u5b9a\u65f6\u5668\u53d6\u6d88======"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string v0, "mDisposable"
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method public static interval(JLcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      16
    }
    names = {
      "milliseconds",
      "next"
    }
  .end annotation
  .registers 4
  .line 69
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-static { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->interval(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
  .line 70
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    new-instance p1, Lcom/ltwoo/estep/utils/RxTimerUtil$2;
    invoke-direct { p1, p2 }, Lcom/ltwoo/estep/utils/RxTimerUtil$2;-><init>(Lcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;)V
  .line 71
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public static timer(JLcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      16
    }
    names = {
      "milliseconds",
      "next"
    }
  .end annotation
  .registers 4
  .line 33
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-static { p0, p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->timer(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
  .line 34
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p0
    new-instance p1, Lcom/ltwoo/estep/utils/RxTimerUtil$1;
    invoke-direct { p1, p2 }, Lcom/ltwoo/estep/utils/RxTimerUtil$1;-><init>(Lcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;)V
  .line 35
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method
