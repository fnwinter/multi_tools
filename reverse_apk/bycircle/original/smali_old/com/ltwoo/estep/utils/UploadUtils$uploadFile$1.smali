.class public final Lcom/ltwoo/estep/utils/UploadUtils$uploadFile$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "UploadUtils.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/utils/UploadUtils;->uploadFile(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lkotlin/jvm/functions/Function1;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/base/UploadBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00042\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0002H\u0014J\u0012\u0010\t\u001a\u00020\u00042\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0014\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/utils/UploadUtils$uploadFile$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/base/UploadBean;",
    "onSubscribe",
    "",
    "d",
    "Lio/reactivex/rxjava3/disposables/Disposable;",
    "_onNext",
    "t",
    "_onError",
    "message",
    "",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic $onSuccess:Lkotlin/jvm/functions/Function1;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function1<",
      "Lcom/ltwoo/estep/base/UploadBean;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/ltwoo/estep/base/UploadBean;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p2, p0, Lcom/ltwoo/estep/utils/UploadUtils$uploadFile$1;->$onSuccess:Lkotlin/jvm/functions/Function1;
    const/4 p2, 1
  .line 40
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/base/UploadBean;)V
  .registers 3
    if-eqz p1, :L0
  .line 45
    iget-object v0, p0, Lcom/ltwoo/estep/utils/UploadUtils$uploadFile$1;->$onSuccess:Lkotlin/jvm/functions/Function1;
  .line 46
    invoke-interface { v0, p1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 40
    check-cast p1, Lcom/ltwoo/estep/base/UploadBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/utils/UploadUtils$uploadFile$1;->_onNext(Lcom/ltwoo/estep/base/UploadBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
