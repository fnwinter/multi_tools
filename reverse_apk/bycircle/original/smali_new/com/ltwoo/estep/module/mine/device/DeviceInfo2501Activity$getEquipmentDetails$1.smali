.class public final Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity$getEquipmentDetails$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "DeviceInfo2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->getEquipmentDetails()V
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
    "com/ltwoo/estep/module/mine/device/DeviceInfo2501Activity$getEquipmentDetails$1",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity$getEquipmentDetails$1;->this$0:Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;
  .line 25
    check-cast p1, Landroid/content/Context;
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;)V
  .registers 5
    if-eqz p1, :L0
  .line 35
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity$getEquipmentDetails$1;->this$0:Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;
  .line 36
    iget v1, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L0
  .line 37
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->access$getBinding(Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;)Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->tvChannel:Landroid/widget/TextView;
    iget-object v2, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;->data:Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;->channelName:Ljava/lang/String;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 38
    invoke-static { v0 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->access$getBinding(Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;)Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->tvSpeed:Landroid/widget/TextView;
    iget-object p1, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;->data:Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;
    iget p1, p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean$DataBean;->quickSeparation:I
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "S"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 25
    check-cast p1, Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity$getEquipmentDetails$1;->_onNext(Lcom/ltwoo/estep/module/mine/device/DeviceDetailBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
