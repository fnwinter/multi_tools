.class public final Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;
.super Lcom/clj/fastble/callback/BleScanAndConnectCallback;
.source "DeviceFragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment;->connectDevice(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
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
    "com/ltwoo/estep/module/device/DeviceFragment$connectDevice$1",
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
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic $item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 508
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleScanAndConnectCallback;-><init>()V
    return-void
.end method

.method public onConnectFail(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/exception/BleException;)V
  .registers 3
  .line 514
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 515
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->showConnectFailDialog()V
    return-void
.end method

.method public onConnectSuccess(Lcom/clj/fastble/data/BleDevice;Landroid/bluetooth/BluetoothGatt;I)V
  .registers 13
    const-string p2, "bleDevice"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 519
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 520
    sget-object p2, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->deviceId:Ljava/lang/String;
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 521
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/ble/BleTool;->setMBleDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 522
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 p2, 1
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/ble/BleTool;->setBind(Z)V
  .line 523
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->needUpdate:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    const/4 p3, 0
    if-eqz p1, :L8
  .line 525
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    new-instance v0, Landroid/content/Intent;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    const-class v2, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 526
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    const-string v2, "deviceUpdateBean"
    if-nez v1, :L0
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, p3
  :L0
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getUpdateType()I
    move-result v1
    const-string v3, "updateType"
    invoke-virtual { v0, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v0
  .line 527
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L1
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, p3
  :L1
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getUpdateContent()Ljava/lang/String;
    move-result-object v1
    const-string v3, "updateContent"
    invoke-virtual { v0, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 528
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, p3
  :L2
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getDownUrl()Ljava/lang/String;
    move-result-object v1
    const-string v3, "downUrl"
    invoke-virtual { v0, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 529
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L3
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, p3
  :L3
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getOldVersion()Ljava/lang/String;
    move-result-object v1
    const-string v3, "oldVersion"
    invoke-virtual { v0, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 530
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L4
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, p3
  :L4
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getNewVersion()Ljava/lang/String;
    move-result-object v1
    const-string v3, "newVersion"
    invoke-virtual { v0, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 531
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L5
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, p3
  :L5
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getChildVersion()Ljava/lang/String;
    move-result-object v1
    const-string v3, "childVersion"
    invoke-virtual { v0, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 532
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v1
    if-nez v1, :L6
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L7
  :L6
    move-object p3, v1
  :L7
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getUpgradeCategory()I
    move-result p3
    const-string v1, "upgradeCategory"
    invoke-virtual { v0, v1, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p3
  .line 533
    const-string v0, "isFromHome"
    invoke-virtual { p3, v0, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 525
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
    goto/16 :L19
  :L8
  .line 537
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    const-string p2, "snNumber"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    const-string v0, "LTOED2601"
    check-cast v0, Ljava/lang/CharSequence;
    const/4 v1, 0
    const/4 v2, 2
    invoke-static { p1, v0, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    const-string v0, "bikeGear"
    const-string v3, "defaultGear"
    const-string v4, "dbcId"
    const-string v5, "dmId"
    const-string v6, "model"
    const-string v7, "needBinding"
    if-nez p1, :L18
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    const-string v8, "LTOED00"
    check-cast v8, Ljava/lang/CharSequence;
    invoke-static { p1, v8, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L9
    goto/16 :L18
  :L9
  .line 548
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    const-string v8, "LTOED2606"
    check-cast v8, Ljava/lang/CharSequence;
    invoke-static { p1, v8, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L10
  .line 549
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
  .line 550
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;
    invoke-direct { p2, p3, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 551
    invoke-virtual { p2, v7, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 552
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dmId:I
    invoke-static { p3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v5, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 553
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDbcId$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 554
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v6, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 555
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDefaultGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 556
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)I
    move-result p3
    invoke-virtual { p2, v0, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p2
  .line 549
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
    goto/16 :L19
  :L10
  .line 559
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    const-string v0, "2501"
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { p1, v0, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    const-string v0, "2504"
    const-string v3, "2503"
    const-string v4, "title"
    const-string v5, "password"
    if-nez p1, :L14
  .line 560
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    move-object v8, v3
    check-cast v8, Ljava/lang/CharSequence;
    invoke-static { p1, v8, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L14
  .line 561
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    move-object v8, v0
    check-cast v8, Ljava/lang/CharSequence;
    invoke-static { p1, v8, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L11
    goto/16 :L14
  :L11
  .line 584
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    const-string v0, "LTOED2201"
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { p1, v0, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L12
  .line 585
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
  .line 586
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 587
    invoke-virtual { p2, v7, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 588
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v6, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 589
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v5, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 590
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 585
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
    goto/16 :L19
  :L12
  .line 593
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    const-string v0, "LTOED2202"
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { p1, v0, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L13
  .line 594
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
  .line 595
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 596
    invoke-virtual { p2, v7, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 597
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v6, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 598
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v5, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 599
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 594
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
    goto/16 :L19
  :L13
  .line 602
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    const-string p2, "LTOED7402"
    check-cast p2, Ljava/lang/CharSequence;
    invoke-static { p1, p2, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L19
  .line 603
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
  .line 604
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 605
    invoke-virtual { p2, v7, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 606
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v6, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 607
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v5, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 608
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 603
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
    goto/16 :L19
  :L14
  .line 563
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    check-cast v3, Ljava/lang/CharSequence;
    invoke-static { p1, v3, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L15
  .line 564
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503:Lcom/ltwoo/estep/ble/DeviceType;
    goto :L17
  :L15
  .line 567
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/CharSequence;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { p1, v0, v1, v2, p3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L16
  .line 568
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2504:Lcom/ltwoo/estep/ble/DeviceType;
    goto :L17
  :L16
  .line 572
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2501:Lcom/ltwoo/estep/ble/DeviceType;
  :L17
  .line 575
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
  .line 576
    new-instance p3, Landroid/content/Intent;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-direct { p3, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 577
    invoke-virtual { p3, v7, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p3
  .line 578
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object v0, v0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p3, v6, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 579
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object v0, v0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p3, v5, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 580
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object v0, v0, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p3, v4, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 581
    const-string v0, "type"
    check-cast p1, Ljava/io/Serializable;
    invoke-virtual { p3, v0, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;
    move-result-object p1
  .line 575
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
    goto :L19
  :L18
  .line 538
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
  .line 539
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;
    invoke-direct { p2, p3, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 540
    invoke-virtual { p2, v7, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 541
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dmId:I
    invoke-static { p3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v5, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 542
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDbcId$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 543
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v6, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 544
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getDefaultGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 545
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-static { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)I
    move-result p3
    invoke-virtual { p2, v0, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p2
  .line 538
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
  :L19
    return-void
.end method

.method public onDisConnected(ZLcom/clj/fastble/data/BleDevice;Landroid/bluetooth/BluetoothGatt;I)V
  .registers 5
  .line 621
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 622
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 p3, 0
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/ble/BleTool;->setMBleDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 623
    const-string p2, "getString(...)"
    if-eqz p1, :L0
  .line 624
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    move-object p3, p1
    check-cast p3, Landroidx/fragment/app/Fragment;
    sget p4, Lcom/ltwoo/estep/R$string;->device_disconnected:I
    invoke-virtual { p1, p4 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p3, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    goto :L1
  :L0
  .line 626
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L1
  .line 627
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    move-object p3, p1
    check-cast p3, Landroidx/fragment/app/Fragment;
    sget p4, Lcom/ltwoo/estep/R$string;->device_disconnected_1:I
    invoke-virtual { p1, p4 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p3, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  .line 628
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object p1
    const-string p2, "requireContext(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-class p2, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  :L1
    return-void
.end method

.method public onScanFinished(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
    if-nez p1, :L0
  .line 643
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 644
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->showConnectFailDialog()V
  :L0
    return-void
.end method

.method public onScanStarted(Z)V
  .registers 3
  .line 634
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment;
    sget v0, Lcom/ltwoo/estep/R$string;->connecting:I
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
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
