.class public final Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;
.super Lcom/clj/fastble/callback/BleScanAndConnectCallback;
.source "BicycleDetailActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->connectDevice(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0007*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u001c\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\"\u0010\t\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016J,\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u00062\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0010\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0010H\u0016J\u0012\u0010\u0014\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0015\u001a\u00020\u00032\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0006H\u0016\u00a8\u0006\u0017"
  }
  d2 = {
    "com/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1",
    "Lcom/clj/fastble/callback/BleScanAndConnectCallback;",
    "onStartConnect",
    "",
    "onConnectFail",
    "bleDevice",
    "Lcom/clj/fastble/data/BleDevice;",
    "exception",
    "Lcom/clj/fastble/exception/BleException;",
    "onConnectSuccess",
    "gatt",
    "Landroid/bluetooth/BluetoothGatt;",
    "status",
    "",
    "onDisConnected",
    "isActiveDisConnected",
    "",
    "device",
    "onScanStarted",
    "success",
    "onScanning",
    "onScanFinished",
    "scanResult",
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

.field final synthetic $item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;

.field final synthetic this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 317
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleScanAndConnectCallback;-><init>()V
    return-void
.end method

.method public onConnectFail(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/exception/BleException;)V
  .registers 3
  .line 323
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 324
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->showConnectFailDialog()V
    return-void
.end method

.method public onConnectSuccess(Lcom/clj/fastble/data/BleDevice;Landroid/bluetooth/BluetoothGatt;I)V
  .registers 14
    const-string p2, "bleDevice"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 328
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 329
    sget-object p2, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->deviceId:Ljava/lang/String;
    const-string v0, "deviceId"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 330
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/ble/BleTool;->setMBleDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 331
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 p3, 1
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/ble/BleTool;->setBind(Z)V
  .line 332
    iget-object p2, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p2, p2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->needUpdate:Ljava/lang/Boolean;
    invoke-virtual { p2 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p2
    const/4 v0, 0
    if-eqz p2, :L8
  .line 334
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
  .line 335
    new-instance p2, Landroid/content/Intent;
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    check-cast v1, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-direct { p2, v1, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 336
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    const-string v2, "deviceUpdateBean"
    if-nez v1, :L0
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v0
  :L0
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getUpdateType()I
    move-result v1
    const-string/jumbo v3, "updateType"
    invoke-virtual { p2, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p2
  .line 337
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L1
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v0
  :L1
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getUpdateContent()Ljava/lang/String;
    move-result-object v1
    const-string/jumbo v3, "updateContent"
    invoke-virtual { p2, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 338
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v0
  :L2
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getDownUrl()Ljava/lang/String;
    move-result-object v1
    const-string v3, "downUrl"
    invoke-virtual { p2, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 339
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L3
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v0
  :L3
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getOldVersion()Ljava/lang/String;
    move-result-object v1
    const-string v3, "oldVersion"
    invoke-virtual { p2, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 340
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L4
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v0
  :L4
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getNewVersion()Ljava/lang/String;
    move-result-object v1
    const-string v3, "newVersion"
    invoke-virtual { p2, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 341
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L5
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v0
  :L5
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getChildVersion()Ljava/lang/String;
    move-result-object v1
    const-string v3, "childVersion"
    invoke-virtual { p2, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 342
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L6
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L7
  :L6
    move-object v0, v1
  :L7
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getUpgradeCategory()I
    move-result v0
    const-string/jumbo v1, "upgradeCategory"
    invoke-virtual { p2, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p2
  .line 343
    const-string v0, "isFromHome"
    invoke-virtual { p2, v0, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 334
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->startActivity(Landroid/content/Intent;)V
    return-void
  :L8
  .line 347
    iget-object p2, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p2, p2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    const-string p3, "snNumber"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Ljava/lang/CharSequence;
    const-string v1, "LTOED2601"
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 0
    const/4 v3, 2
    invoke-static { p2, v1, v2, v3, v0 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p2
    const-string v1, "bikeGear"
    const-string v4, "defaultGear"
    const-string v5, "dbcId"
    const-string v6, "dmId"
    const-string v7, "model"
    const-string v8, "needBinding"
    if-nez p2, :L18
    iget-object p2, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p2, p2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Ljava/lang/CharSequence;
    const-string v9, "LTOED00"
    check-cast v9, Ljava/lang/CharSequence;
    invoke-static { p2, v9, v2, v3, v0 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L9
    goto/16 :L18
  :L9
  .line 358
    iget-object p2, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p2, p2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Ljava/lang/CharSequence;
    const-string v9, "LTOED2606"
    check-cast v9, Ljava/lang/CharSequence;
    invoke-static { p2, v9, v2, v3, v0 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L10
  .line 359
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
  .line 360
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    check-cast p3, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 361
    invoke-virtual { p2, v8, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 362
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dmId:I
    invoke-static { p3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v6, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 363
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dbcId:I
    invoke-static { p3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v5, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 364
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v7, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 365
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { p3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getDefaultGear$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 366
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { p3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getBikeGear$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)I
    move-result p3
    invoke-virtual { p2, v1, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p2
  .line 359
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->startActivity(Landroid/content/Intent;)V
    return-void
  :L10
  .line 369
    iget-object p2, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p2, p2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Ljava/lang/CharSequence;
    const-string v1, "2501"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { p2, v1, v2, v3, v0 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p2
    const-string v1, "2503"
    const-string v4, "getName(...)"
    const-string/jumbo v5, "title"
    const-string v6, "password"
    if-nez p2, :L15
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object p2
    invoke-static { p2, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p2, Ljava/lang/CharSequence;
    move-object v9, v1
    check-cast v9, Ljava/lang/CharSequence;
    invoke-static { p2, v9, v2, v3, v0 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L11
    goto/16 :L15
  :L11
  .line 384
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    const-string p2, "LTOED2201"
    check-cast p2, Ljava/lang/CharSequence;
    invoke-static { p1, p2, v2, v3, v0 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L12
  .line 385
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
  .line 386
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    check-cast p3, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 387
    invoke-virtual { p2, v8, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 388
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v7, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 389
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v6, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 390
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v5, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 385
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->startActivity(Landroid/content/Intent;)V
    return-void
  :L12
  .line 393
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    const-string p2, "LTOED2202"
    check-cast p2, Ljava/lang/CharSequence;
    invoke-static { p1, p2, v2, v3, v0 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L13
  .line 394
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
  .line 395
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    check-cast p3, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 396
    invoke-virtual { p2, v8, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 397
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v7, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 398
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v6, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 399
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v5, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 394
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->startActivity(Landroid/content/Intent;)V
    return-void
  :L13
  .line 402
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    const-string p2, "LTOED7402"
    check-cast p2, Ljava/lang/CharSequence;
    invoke-static { p1, p2, v2, v3, v0 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L14
  .line 403
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
  .line 404
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    check-cast p3, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 405
    invoke-virtual { p2, v8, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 406
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v7, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 407
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v6, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 408
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v5, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 403
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->startActivity(Landroid/content/Intent;)V
  :L14
    return-void
  :L15
  .line 370
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { p1, v1, v2, v3, v0 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L16
  .line 371
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503:Lcom/ltwoo/estep/ble/DeviceType;
    goto :L17
  :L16
  .line 373
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2501:Lcom/ltwoo/estep/ble/DeviceType;
  :L17
  .line 375
    iget-object p2, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
  .line 376
    new-instance p3, Landroid/content/Intent;
    iget-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-direct { p3, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 377
    invoke-virtual { p3, v8, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p3
  .line 378
    iget-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object v0, v0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p3, v7, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 379
    iget-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object v0, v0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p3, v6, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 380
    iget-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object v0, v0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p3, v5, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 381
    const-string/jumbo v0, "type"
    check-cast p1, Ljava/io/Serializable;
    invoke-virtual { p3, v0, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;
    move-result-object p1
  .line 375
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->startActivity(Landroid/content/Intent;)V
    return-void
  :L18
  .line 348
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
  .line 349
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    check-cast p3, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 350
    invoke-virtual { p2, v8, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 351
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dmId:I
    invoke-static { p3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v6, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 352
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dbcId:I
    invoke-static { p3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v5, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 353
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v7, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 354
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { p3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getDefaultGear$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 355
    iget-object p3, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-static { p3 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->access$getBikeGear$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)I
    move-result p3
    invoke-virtual { p2, v1, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p2
  .line 348
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public onDisConnected(ZLcom/clj/fastble/data/BleDevice;Landroid/bluetooth/BluetoothGatt;I)V
  .registers 5
  .line 421
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 422
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 p3, 0
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/ble/BleTool;->setMBleDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 423
    const-string p2, "getString(...)"
    if-eqz p1, :L0
  .line 424
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    move-object p3, p1
    check-cast p3, Landroid/content/Context;
    sget p4, Lcom/ltwoo/estep/R$string;->device_disconnected:I
    invoke-virtual { p1, p4 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p3, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 426
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L1
  .line 427
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    move-object p3, p1
    check-cast p3, Landroid/content/Context;
    sget p4, Lcom/ltwoo/estep/R$string;->device_disconnected_1:I
    invoke-virtual { p1, p4 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p3, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 428
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    check-cast p1, Landroid/content/Context;
    const-class p2, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  :L1
    return-void
.end method

.method public onScanFinished(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
    if-nez p1, :L0
  .line 443
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 444
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->showConnectFailDialog()V
  :L0
    return-void
.end method

.method public onScanStarted(Z)V
  .registers 3
  .line 434
    iget-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
    sget v0, Lcom/ltwoo/estep/R$string;->connecting:I
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-void
.end method

.method public onScanning(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
    return-void
.end method

.method public onStartConnect()V
  .registers 1
    return-void
.end method
