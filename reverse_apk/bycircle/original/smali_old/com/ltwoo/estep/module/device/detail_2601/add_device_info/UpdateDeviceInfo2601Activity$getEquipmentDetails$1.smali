.class public final Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getEquipmentDetails$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "UpdateDeviceInfo2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->getEquipmentDetails()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getEquipmentDetails$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getEquipmentDetails$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;
  .line 329
    check-cast p1, Landroid/content/Context;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;)V
  .registers 7
    if-eqz p1, :L5
  .line 339
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getEquipmentDetails$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;
  .line 340
    iget v1, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L5
  .line 341
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->access$getMenuAdapter$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;)Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
    move-result-object v1
    const/4 v2, 0
    const-string v3, "menuAdapter"
    if-nez v1, :L0
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v2
  :L0
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    const/4 v4, 0
    invoke-interface { v1, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/module/mine/MenuBean;
    iget-object v4, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;->data:Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;
    iget-object v4, v4, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;->dbName:Ljava/lang/String;
    invoke-virtual { v1, v4 }, Lcom/ltwoo/estep/module/mine/MenuBean;->setValue(Ljava/lang/String;)V
  .line 342
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->access$getMenuAdapter$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;)Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
    move-result-object v1
    if-nez v1, :L1
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v2
  :L1
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    const/4 v4, 1
    invoke-interface { v1, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/module/mine/MenuBean;
    iget-object v4, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;->data:Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;
    iget-object v4, v4, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;->dbcName:Ljava/lang/String;
    invoke-virtual { v1, v4 }, Lcom/ltwoo/estep/module/mine/MenuBean;->setValue(Ljava/lang/String;)V
  .line 343
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->access$getMenuAdapter$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;)Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
    move-result-object v1
    if-nez v1, :L2
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v2
  :L2
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    const/4 v4, 2
    invoke-interface { v1, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/module/mine/MenuBean;
    iget-object v4, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;->data:Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;
    iget-object v4, v4, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;->dmName:Ljava/lang/String;
    invoke-virtual { v1, v4 }, Lcom/ltwoo/estep/module/mine/MenuBean;->setValue(Ljava/lang/String;)V
  .line 344
    iget-object v1, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;->data:Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;
    iget v1, v1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;->dbId:I
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->access$setDbId$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Ljava/lang/String;)V
  .line 345
    iget-object v1, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;->data:Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;
    iget v1, v1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;->dbcId:I
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->access$setDbcId$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Ljava/lang/String;)V
  .line 346
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;->data:Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;
    iget p1, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;->dmId:I
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->access$setDmId$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;Ljava/lang/String;)V
  .line 347
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;->access$getMenuAdapter$p(Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity;)Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;
    move-result-object p1
    if-nez p1, :L3
    invoke-static { v3 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L4
  :L3
    move-object v2, p1
  :L4
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$MenuAdapter;->notifyDataSetChanged()V
  :L5
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 329
    check-cast p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/UpdateDeviceInfo2601Activity$getEquipmentDetails$1;->_onNext(Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
