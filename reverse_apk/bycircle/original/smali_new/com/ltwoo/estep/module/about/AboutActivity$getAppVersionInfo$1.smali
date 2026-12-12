.class public final Lcom/ltwoo/estep/module/about/AboutActivity$getAppVersionInfo$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "AboutActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/about/AboutActivity;->getAppVersionInfo()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/about/AboutActivity$getAppVersionInfo$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;",
    "_onError",
    "",
    "message",
    "",
    "onSubscribe",
    "d",
    "Lio/reactivex/rxjava3/disposables/Disposable;",
    "_onNext",
    "t",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/about/AboutActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/about/AboutActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/about/AboutActivity$getAppVersionInfo$1;->this$0:Lcom/ltwoo/estep/module/about/AboutActivity;
  .line 57
    check-cast p1, Landroid/content/Context;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;)V
  .registers 6
    if-eqz p1, :L3
  .line 68
    iget-object v0, p0, Lcom/ltwoo/estep/module/about/AboutActivity$getAppVersionInfo$1;->this$0:Lcom/ltwoo/estep/module/about/AboutActivity;
  .line 69
    iget v1, p1, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;->code:I
    const/16 v2, 202
    if-ne v1, v2, :L0
  .line 70
    move-object v1, v0
    check-cast v1, Landroid/content/Context;
    iget-object v2, p1, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;->msg:Ljava/lang/String;
    const-string v3, "msg"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L0
  .line 72
    iget v1, p1, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L3
  .line 74
    iget-object v1, p1, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;->data:Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;
    const-string v2, "getString(...)"
    if-eqz v1, :L2
  .line 76
    invoke-static { }, Lcom/blankj/utilcode/util/AppUtils;->getAppVersionCode()I
    move-result v1
    iget-object v3, p1, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;->data:Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;
    iget v3, v3, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;->versionNum:I
    if-ge v1, v3, :L1
    sget-object v1, Lcom/ltwoo/estep/utils/DownLoadUtil;->INSTANCE:Lcom/ltwoo/estep/utils/DownLoadUtil;
    check-cast v0, Landroid/content/Context;
    iget-object p1, p1, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;->data:Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;
    const-string v2, "data"
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v1, v0, p1 }, Lcom/ltwoo/estep/utils/DownLoadUtil;->showUpdateDialog(Landroid/content/Context;Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean$DataBean;)V
    return-void
  :L1
  .line 78
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->currently_the_latest_version:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L2
  .line 83
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->currently_the_latest_version:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/about/AboutActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L3
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 57
    check-cast p1, Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/about/AboutActivity$getAppVersionInfo$1;->_onNext(Lcom/ltwoo/estep/module/app_update/AppVersionInfoBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
