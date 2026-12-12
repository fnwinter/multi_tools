.class Lcom/ltwoo/estep/utils/RxTimerUtil$1;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/core/Observer;
.source "RxTimerUtil.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/utils/RxTimerUtil;->timer(JLcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lio/reactivex/rxjava3/core/Observer<",
    "Ljava/lang/Long;",
    ">;"
  }
.end annotation

.field final synthetic val$next:Lcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;

.method constructor <init>(Lcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      "val$next"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/utils/RxTimerUtil$1;->val$next:Lcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onComplete()V
  .registers 1
  .line 57
    invoke-static { }, Lcom/ltwoo/estep/utils/RxTimerUtil;->cancel()V
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "e"
    }
  .end annotation
  .registers 2
  .line 51
    invoke-static { }, Lcom/ltwoo/estep/utils/RxTimerUtil;->cancel()V
    return-void
.end method

.method public onNext(Ljava/lang/Long;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "number"
    }
  .end annotation
  .registers 2
  .line 43
    iget-object p1, p0, Lcom/ltwoo/estep/utils/RxTimerUtil$1;->val$next:Lcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;
    if-eqz p1, :L0
  .line 44
    invoke-interface { p1 }, Lcom/ltwoo/estep/utils/RxTimerUtil$IRxNext;->doNext()V
  :L0
    return-void
.end method

.method public bridge synthetic onNext(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "number"
    }
  .end annotation
  .registers 2
  .line 35
    check-cast p1, Ljava/lang/Long;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/utils/RxTimerUtil$1;->onNext(Ljava/lang/Long;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "disposable"
    }
  .end annotation
  .registers 2
  .line 38
    invoke-static { p1 }, Lcom/ltwoo/estep/utils/RxTimerUtil;->\u002d$$Nest$sfputmDisposable(Lio/reactivex/rxjava3/disposables/Disposable;)V
    return-void
.end method
