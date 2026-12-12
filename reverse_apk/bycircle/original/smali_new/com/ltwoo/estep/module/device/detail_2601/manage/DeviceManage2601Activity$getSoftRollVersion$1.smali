.class public final Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$getSoftRollVersion$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "DeviceManage2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getSoftRollVersion(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$getSoftRollVersion$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$getSoftRollVersion$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
  .line 379
    check-cast p1, Landroid/content/Context;
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;)V
  .registers 5
    if-eqz p1, :L1
  .line 389
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$getSoftRollVersion$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
  .line 390
    iget v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L1
  .line 391
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    if-nez v1, :L0
  .line 392
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->tvNew:Landroid/widget/TextView;
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
    return-void
  :L0
  .line 394
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->tvNew:Landroid/widget/TextView;
    const/4 v2, 0
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 395
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->content:Ljava/lang/String;
    const-string v2, "content"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->access$setUpdateContent$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Ljava/lang/String;)V
  .line 396
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->downUrl:Ljava/lang/String;
    const-string v2, "downUrl"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->access$setDownUrl$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Ljava/lang/String;)V
  .line 397
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget v1, v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->updateType:I
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->access$setUpdateType$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;I)V
  .line 398
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->version:Ljava/lang/String;
    const-string/jumbo v1, "version"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->access$setNewVersion$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Ljava/lang/String;)V
  :L1
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 379
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$getSoftRollVersion$1;->_onNext(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
