.class public final Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$addEquipment$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "RearDerailleur2606Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;->addEquipment(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/base/BaseBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$addEquipment$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/base/BaseBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;Landroid/content/Context;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$addEquipment$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;
    const/4 p1, 0
  .line 731
    invoke-direct { p0, p2, p1 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/base/BaseBean;)V
  .registers 6
    if-eqz p1, :L2
  .line 741
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$addEquipment$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;
  .line 742
    iget v1, p1, Lcom/ltwoo/estep/base/BaseBean;->code:I
    const/16 v2, 200
    const-string v3, "getString(...)"
    if-eq v1, v2, :L1
    const/16 v2, 202
    if-eq v1, v2, :L0
  .line 753
    move-object p1, v0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v1, Lcom/ltwoo/estep/R$string;->binding_device_failed_hint:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  .line 754
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/fragment/app/FragmentActivity;->finish()V
    return-void
  :L0
  .line 749
    move-object v1, v0
    check-cast v1, Landroidx/fragment/app/Fragment;
    iget-object p1, p1, Lcom/ltwoo/estep/base/BaseBean;->msg:Ljava/lang/String;
    const-string v2, "msg"
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  .line 750
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/fragment/app/FragmentActivity;->finish()V
    return-void
  :L1
  .line 744
    move-object p1, v0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v1, Lcom/ltwoo/estep/R$string;->binding_device_succeeded:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  .line 745
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 v1, 1
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/ble/BleTool;->setBind(Z)V
  .line 746
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;->getDeviceGearNum()V
  :L2
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 731
    check-cast p1, Lcom/ltwoo/estep/base/BaseBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment$addEquipment$1;->_onNext(Lcom/ltwoo/estep/base/BaseBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
