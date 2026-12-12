.class public final Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getSoftRollTwoVersion$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "Detail2202Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getSoftRollTwoVersion()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getSoftRollTwoVersion$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;",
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
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getSoftRollTwoVersion$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
  .line 545
    check-cast p1, Landroid/content/Context;
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;)V
  .registers 6
    if-eqz p1, :L1
  .line 555
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getSoftRollTwoVersion$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
  .line 556
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->code:Ljava/lang/Integer;
    if-nez v1, :L0
    goto/16 :L1
  :L0
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    const/16 v2, 200
    if-ne v1, v2, :L1
  .line 557
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    if-eqz v1, :L1
    const/4 v1, 0
  .line 558
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->setJumpToForceUpgrade(Z)V
  .line 560
    new-instance v1, Landroid/content/Intent;
    move-object v2, v0
    check-cast v2, Landroid/content/Context;
    const-class v3, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-direct { v1, v2, v3 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 561
    iget-object v2, p1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->content:Ljava/lang/String;
    const-string v3, "updateContent"
    invoke-virtual { v1, v3, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 562
    iget-object v2, p1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->downUrl:Ljava/lang/String;
    const-string v3, "downUrl"
    invoke-virtual { v1, v3, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 563
    iget-object v2, p1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->updateType:Ljava/lang/Integer;
    const-string v3, "updateType"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v2, Ljava/lang/Number;
    invoke-virtual { v2 }, Ljava/lang/Number;->intValue()I
    move-result v2
    invoke-virtual { v1, v3, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v1
  .line 564
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;
    move-result-object v2
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2202DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "oldVersion"
    invoke-virtual { v1, v3, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 565
    iget-object v2, p1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->version:Ljava/lang/String;
    const-string v3, "newVersion"
    invoke-virtual { v1, v3, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 566
    const-string v2, "childVersion"
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getChildVersion$p(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 567
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->upgradeCategory:Ljava/lang/Integer;
    const-string v2, "upgradeCategory"
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/Number;
    invoke-virtual { p1 }, Ljava/lang/Number;->intValue()I
    move-result p1
    invoke-virtual { v1, v2, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
  .line 559
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->startActivity(Landroid/content/Intent;)V
  :L1
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 545
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getSoftRollTwoVersion$1;->_onNext(Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
