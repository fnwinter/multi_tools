.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getForceUpgradeVersion$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->getForceUpgradeVersion(Ljava/lang/String;Ljava/lang/String;)V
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
    "com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getForceUpgradeVersion$1",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic $deviceType:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Ljava/lang/String;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getForceUpgradeVersion$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getForceUpgradeVersion$1;->$deviceType:Ljava/lang/String;
  .line 755
    check-cast p1, Landroid/content/Context;
    const/4 p2, 1
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;)V
  .registers 19
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    if-eqz v1, :L3
  .line 765
    iget-object v2, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getForceUpgradeVersion$1;->$deviceType:Ljava/lang/String;
    iget-object v3, v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getForceUpgradeVersion$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
  .line 766
    iget-object v4, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->code:Ljava/lang/Integer;
    if-nez v4, :L0
    goto/16 :L3
  :L0
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    const/16 v5, 200
    if-ne v4, v5, :L3
  .line 767
    iget-object v4, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    if-eqz v4, :L3
  .line 770
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2900:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v4 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v4
    invoke-static { v2, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    const/4 v5, 1
    const-string v6, "isForceUpgrade"
    const-string v7, "newVersion"
    const-string v8, "downUrl"
    const-string/jumbo v9, "updateContent"
    const-string/jumbo v10, "updateType"
    if-eqz v4, :L1
  .line 771
    move-object v2, v3
    check-cast v2, Landroidx/lifecycle/LifecycleOwner;
    invoke-static { v2 }, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;
    move-result-object v2
    move-object v11, v2
    check-cast v11, Lkotlinx/coroutines/CoroutineScope;
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1;
    const/4 v4, 0
    invoke-direct { v2, v4 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getForceUpgradeVersion$1$_onNext$1$1;-><init>(Lkotlin/coroutines/Continuation;)V
    move-object v14, v2
    check-cast v14, Lkotlin/jvm/functions/Function2;
    const/4 v15, 3
    const/16 v16, 0
    const/4 v12, 0
    const/4 v13, 0
    invoke-static/range { v11 .. v16 }, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
  .line 776
    new-instance v2, Landroid/content/Intent;
    move-object v4, v3
    check-cast v4, Landroid/content/Context;
    const-class v11, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
    invoke-direct { v2, v4, v11 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 777
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2900:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v4 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v4
    new-instance v11, Ljava/lang/StringBuilder;
    const-string v12, "LTOST"
    invoke-direct { v11, v12 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v11, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const-string v11, "snNumber"
    invoke-virtual { v2, v11, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v2
  .line 778
    iget-object v4, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v4, v4, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->content:Ljava/lang/String;
    invoke-virtual { v2, v9, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v2
  .line 779
    iget-object v4, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v4, v4, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->downUrl:Ljava/lang/String;
    invoke-virtual { v2, v8, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v2
  .line 780
    iget-object v4, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v4, v4, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->updateType:Ljava/lang/Integer;
    invoke-static { v4, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v4, Ljava/lang/Number;
    invoke-virtual { v4 }, Ljava/lang/Number;->intValue()I
    move-result v4
    invoke-virtual { v2, v10, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v2
  .line 781
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->version:Ljava/lang/String;
    invoke-virtual { v2, v7, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 782
    invoke-virtual { v1, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object v1
  .line 776
    invoke-virtual { v3, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->startActivity(Landroid/content/Intent;)V
    return-void
  :L1
  .line 785
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2401:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v4 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v4
    invoke-static { v2, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L2
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2404:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v4 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v4
    invoke-static { v2, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L3
  :L2
  .line 786
    new-instance v2, Landroid/content/Intent;
    move-object v4, v3
    check-cast v4, Landroid/content/Context;
  .line 787
    const-class v11, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;
  .line 786
    invoke-direct { v2, v4, v11 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 788
    invoke-virtual { v2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object v2
  .line 789
    iget-object v4, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v4, v4, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->content:Ljava/lang/String;
    invoke-virtual { v2, v9, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v2
  .line 790
    iget-object v4, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v4, v4, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->downUrl:Ljava/lang/String;
    invoke-virtual { v2, v8, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v2
  .line 791
    iget-object v4, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v4, v4, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->updateType:Ljava/lang/Integer;
    invoke-static { v4, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v4, Ljava/lang/Number;
    invoke-virtual { v4 }, Ljava/lang/Number;->intValue()I
    move-result v4
    invoke-virtual { v2, v10, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v2
  .line 792
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;->data:Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean$DataBean;->version:Ljava/lang/String;
    invoke-virtual { v2, v7, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 786
    invoke-virtual { v3, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->startActivity(Landroid/content/Intent;)V
  :L3
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 755
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$getForceUpgradeVersion$1;->_onNext(Lcom/ltwoo/estep/module/device/detail_2202/SoftRollTwoVersionBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
