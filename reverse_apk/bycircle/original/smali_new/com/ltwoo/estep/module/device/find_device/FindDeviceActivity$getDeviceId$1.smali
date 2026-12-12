.class public final Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getDeviceId$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "FindDeviceActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getDeviceId(Lcom/clj/fastble/data/BleDevice;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/find_device/FindDeviceActivity$getDeviceId$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;",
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

.field final synthetic $bleDevice:Lcom/clj/fastble/data/BleDevice;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getDeviceId$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getDeviceId$1;->$bleDevice:Lcom/clj/fastble/data/BleDevice;
  .line 752
    check-cast p1, Landroid/content/Context;
    const/4 p2, 0
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;)V
  .registers 6
    if-eqz p1, :L0
  .line 761
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getDeviceId$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getDeviceId$1;->$bleDevice:Lcom/clj/fastble/data/BleDevice;
  .line 762
    iget v2, p1, Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;->code:I
    const/16 v3, 200
    if-ne v2, v3, :L0
  .line 763
    sget-object v2, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;->data:Ljava/lang/String;
    const-string v3, "data"
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
    const/4 p1, 2
    const/4 v2, 0
  .line 764
    invoke-static { v0, v1, v2, p1, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->connect$default(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;ILjava/lang/Object;)V
  :L0
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 752
    check-cast p1, Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getDeviceId$1;->_onNext(Lcom/ltwoo/estep/module/device/find_device/DeviceIdBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
