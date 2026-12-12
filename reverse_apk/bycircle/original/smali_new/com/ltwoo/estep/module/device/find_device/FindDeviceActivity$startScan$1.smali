.class public final Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1;
.super Lcom/clj/fastble/callback/BleScanCallback;
.source "FindDeviceActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startScan()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0016\u0010\t\u001a\u00020\u00032\u000c\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u000bH\u0016\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1",
    "Lcom/clj/fastble/callback/BleScanCallback;",
    "onScanStarted",
    "",
    "success",
    "",
    "onScanning",
    "bleDevice",
    "Lcom/clj/fastble/data/BleDevice;",
    "onScanFinished",
    "scanResultList",
    "",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
  .line 419
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleScanCallback;-><init>()V
    return-void
.end method

.method public onScanFinished(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+",
      "Lcom/clj/fastble/data/BleDevice;",
      ">;)V"
    }
  .end annotation
  .registers 5
    const-string v0, "scanResultList"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 429
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$getMDeviceAdapter$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
    move-result-object v0
    const/4 v1, 0
    const-string v2, "mDeviceAdapter"
    if-nez v0, :L0
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v0, v1
  :L0
    invoke-static { p1 }, Lkotlin/jvm/internal/TypeIntrinsics;->asMutableList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->submitList(Ljava/util/List;)V
  .line 430
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$getMDeviceAdapter$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
    move-result-object p1
    if-nez p1, :L1
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L2
  :L1
    move-object v1, p1
  :L2
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$layout;->find_device_empty_view:I
    invoke-virtual { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->setStateViewLayout(Landroid/content/Context;I)V
  .line 431
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$getBinding(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->smartLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method public onScanStarted(Z)V
  .registers 2
  .line 421
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$getMDeviceAdapter$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
    move-result-object p1
    if-nez p1, :L0
    const-string p1, "mDeviceAdapter"
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 p1, 0
  :L0
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->clearScanDevice()V
    return-void
.end method

.method public onScanning(Lcom/clj/fastble/data/BleDevice;)V
  .registers 3
    const-string v0, "bleDevice"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 425
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$getMDeviceAdapter$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, "mDeviceAdapter"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->addDevice(Lcom/clj/fastble/data/BleDevice;)V
    return-void
.end method
