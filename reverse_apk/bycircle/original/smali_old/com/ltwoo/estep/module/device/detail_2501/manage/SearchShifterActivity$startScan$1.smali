.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1;
.super Lcom/clj/fastble/callback/BleScanCallback;
.source "SearchShifterActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->startScan()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0016\u0010\n\u001a\u00020\u00032\u000c\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u000cH\u0016\u00a8\u0006\r"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1",
    "Lcom/clj/fastble/callback/BleScanCallback;",
    "onScanStarted",
    "",
    "success",
    "",
    "onLeScan",
    "bleDevice",
    "Lcom/clj/fastble/data/BleDevice;",
    "onScanning",
    "onScanFinished",
    "scanResultList",
    "",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
  .line 322
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleScanCallback;-><init>()V
    return-void
.end method

.method public onLeScan(Lcom/clj/fastble/data/BleDevice;)V
  .registers 3
    const-string v0, "bleDevice"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 330
    invoke-super { p0, p1 }, Lcom/clj/fastble/callback/BleScanCallback;->onLeScan(Lcom/clj/fastble/data/BleDevice;)V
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
  .line 338
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->access$getMDeviceAdapter$p(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;)Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;
    move-result-object v0
    const/4 v1, 0
    const-string v2, "mDeviceAdapter"
    if-nez v0, :L0
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v0, v1
  :L0
    invoke-static { p1 }, Lkotlin/jvm/internal/TypeIntrinsics;->asMutableList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->submitList(Ljava/util/List;)V
  .line 339
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->access$getMDeviceAdapter$p(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;)Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;
    move-result-object p1
    if-nez p1, :L1
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L2
  :L1
    move-object v1, p1
  :L2
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$layout;->find_device_empty_view:I
    invoke-virtual { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->setStateViewLayout(Landroid/content/Context;I)V
  .line 340
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;)Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->smartLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method public onScanStarted(Z)V
  .registers 9
  .line 324
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->access$getMDeviceAdapter$p(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;)Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;
    move-result-object p1
    const/4 v0, 0
    if-nez p1, :L0
    const-string p1, "mDeviceAdapter"
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object p1, v0
  :L0
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->submitList(Ljava/util/List;)V
  .line 325
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->access$getMDevice2900Adapter$p(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;)Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$Device2900Adapter;
    move-result-object p1
    if-nez p1, :L1
    const-string p1, "mDevice2900Adapter"
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L2
  :L1
    move-object v0, p1
  :L2
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    check-cast p1, Ljava/util/List;
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$Device2900Adapter;->submitList(Ljava/util/List;)V
  .line 326
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2503_B;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2503_B;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/Command_2503_B;->getC_2B00()Ljava/lang/String;
    move-result-object v0
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const/4 v5, 6
    const/4 v6, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-static/range { v1 .. v6 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method public onScanning(Lcom/clj/fastble/data/BleDevice;)V
  .registers 3
    const-string v0, "bleDevice"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 334
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$startScan$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->access$getMDeviceAdapter$p(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;)Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, "mDeviceAdapter"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$DeviceAdapter;->addDevice(Lcom/clj/fastble/data/BleDevice;)V
    return-void
.end method
