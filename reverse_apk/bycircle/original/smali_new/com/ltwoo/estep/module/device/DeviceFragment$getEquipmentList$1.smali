.class public final Lcom/ltwoo/estep/module/device/DeviceFragment$getEquipmentList$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "DeviceFragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment;->getEquipmentList()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/device/DeviceListBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/DeviceFragment$getEquipmentList$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/device/DeviceListBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/content/Context;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$getEquipmentList$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    const/4 p1, 0
  .line 170
    invoke-direct { p0, p2, p1 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 3
  .line 172
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$getEquipmentList$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/DeviceListBean;)V
  .registers 5
    if-eqz p1, :L2
  .line 181
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$getEquipmentList$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
  .line 182
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 183
    iget v1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L2
  .line 184
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean;->data:Ljava/util/List;
    const-string v2, "data"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Ljava/util/Collection;
    invoke-interface { v1 }, Ljava/util/Collection;->isEmpty()Z
    move-result v1
    if-nez v1, :L1
  .line 185
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getEquipmentAdapter$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, "equipmentAdapter"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean;->data:Ljava/util/List;
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;->submitList(Ljava/util/List;)V
    return-void
  :L1
  .line 187
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$clearAdapter(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
  .line 188
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->fragDeviceCl:Landroidx/constraintlayout/widget/ConstraintLayout;
    sget v0, Lcom/ltwoo/estep/R$drawable;->none_device_bg:I
    invoke-virtual { p1, v0 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundResource(I)V
  :L2
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 170
    check-cast p1, Lcom/ltwoo/estep/module/device/DeviceListBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$getEquipmentList$1;->_onNext(Lcom/ltwoo/estep/module/device/DeviceListBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
