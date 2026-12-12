.class public final Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$addEquipment$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "Detail2202Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->addEquipment()V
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
    "com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$addEquipment$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$addEquipment$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
  .line 469
    check-cast p1, Landroid/content/Context;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/base/BaseBean;)V
  .registers 6
    if-eqz p1, :L2
  .line 478
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$addEquipment$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
  .line 479
    iget v1, p1, Lcom/ltwoo/estep/base/BaseBean;->code:I
    const/16 v2, 200
    const-string v3, "getString(...)"
    if-eq v1, v2, :L1
    const/16 v2, 202
    if-eq v1, v2, :L0
  .line 489
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->binding_device_failed_hint:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 486
    check-cast v0, Landroid/content/Context;
    iget-object p1, p1, Lcom/ltwoo/estep/base/BaseBean;->msg:Ljava/lang/String;
    const-string v1, "msg"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 481
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->binding_device_succeeded:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 482
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/ble/BleTool;->setBind(Z)V
  .line 483
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/module/device/find_device/BindToBikeEvent;
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/ltwoo/estep/module/device/find_device/BindToBikeEvent;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  :L2
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 469
    check-cast p1, Lcom/ltwoo/estep/base/BaseBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$addEquipment$1;->_onNext(Lcom/ltwoo/estep/base/BaseBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
