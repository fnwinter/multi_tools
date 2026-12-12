.class public final Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;
.super Lcom/clj/fastble/callback/BleScanAndConnectCallback;
.source "DeviceFragment2.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment2;->connectDevice(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1$WhenMappings;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0007*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u001c\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\"\u0010\t\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016J,\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u00102\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u00062\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016J\u0010\u0010\u0012\u001a\u00020\u00032\u0006\u0010\u0013\u001a\u00020\u0010H\u0016J\u0012\u0010\u0014\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0015\u001a\u00020\u00032\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0006H\u0016\u00a8\u0006\u0017"
  }
  d2 = {
    "com/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 662
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleScanAndConnectCallback;-><init>()V
    return-void
.end method

.method public onConnectFail(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/exception/BleException;)V
  .registers 3
  .line 668
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 669
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->showConnectFailDialog()V
    return-void
.end method

.method public onConnectSuccess(Lcom/clj/fastble/data/BleDevice;Landroid/bluetooth/BluetoothGatt;I)V
  .registers 12
    const-string p2, "bleDevice"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 673
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 674
    sget-object p2, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->deviceId:Ljava/lang/String;
    const-string v0, "deviceId"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 675
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/ble/BleTool;->setMBleDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 676
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 p2, 1
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/ble/BleTool;->setBind(Z)V
  .line 677
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->Companion:Lcom/ltwoo/estep/ble/DeviceType$Companion;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    const-string v0, "snNumber"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 2
    const/4 v1, 0
    invoke-static { p1, p3, v1, v0, v1 }, Lcom/ltwoo/estep/ble/DeviceType$Companion;->getType$default(Lcom/ltwoo/estep/ble/DeviceType$Companion;Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;ILjava/lang/Object;)Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
  .line 678
    sget-object p3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p3, p1 }, Lcom/ltwoo/estep/ble/BleTool;->setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
  .line 679
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->needUpdate:Ljava/lang/Boolean;
    invoke-virtual { p3 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p3
    if-eqz p3, :L8
  .line 681
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    new-instance p3, Landroid/content/Intent;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v2, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-direct { p3, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 682
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v0
    const-string v2, "deviceUpdateBean"
    if-nez v0, :L0
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v0, v1
  :L0
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getUpdateType()I
    move-result v0
    const-string/jumbo v3, "updateType"
    invoke-virtual { p3, v3, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p3
  .line 683
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v0
    if-nez v0, :L1
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v0, v1
  :L1
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getUpdateContent()Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v3, "updateContent"
    invoke-virtual { p3, v3, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 684
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v0
    if-nez v0, :L2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v0, v1
  :L2
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getDownUrl()Ljava/lang/String;
    move-result-object v0
    const-string v3, "downUrl"
    invoke-virtual { p3, v3, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 685
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v0
    if-nez v0, :L3
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v0, v1
  :L3
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getOldVersion()Ljava/lang/String;
    move-result-object v0
    const-string v3, "oldVersion"
    invoke-virtual { p3, v3, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 686
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v0
    if-nez v0, :L4
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v0, v1
  :L4
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getNewVersion()Ljava/lang/String;
    move-result-object v0
    const-string v3, "newVersion"
    invoke-virtual { p3, v3, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 687
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v0
    if-nez v0, :L5
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v0, v1
  :L5
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getChildVersion()Ljava/lang/String;
    move-result-object v0
    const-string v3, "childVersion"
    invoke-virtual { p3, v3, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 688
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    move-result-object v0
    if-nez v0, :L6
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    goto :L7
  :L6
    move-object v1, v0
  :L7
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->getUpgradeCategory()I
    move-result v0
    const-string/jumbo v1, "upgradeCategory"
    invoke-virtual { p3, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p3
  .line 689
    const-string v0, "isFromHome"
    invoke-virtual { p3, v0, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 681
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L8
  .line 693
    sget-object p2, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result p1
    aget p1, p2, p1
    const-string p2, "bikeGear"
    const-string p3, "defaultGear"
    const-string v0, "dbcId"
    const-string v1, "dmId"
    const-string/jumbo v2, "title"
    const-string v3, "password"
    const-string v4, "model"
    const/4 v5, 0
    const-string v6, "needBinding"
    packed-switch p1, :L21
    return-void
  :L9
  .line 798
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 799
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 800
    invoke-virtual { p2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 801
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 802
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 803
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 798
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L10
  .line 789
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 790
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 791
    invoke-virtual { p2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 792
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 793
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 794
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 789
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L11
  .line 780
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 781
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2507/Detail2507Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 782
    invoke-virtual { p2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 783
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 784
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 785
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 780
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L12
  .line 771
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 772
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 773
    invoke-virtual { p2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 774
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 775
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 776
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 771
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L13
  .line 762
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 763
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 764
    invoke-virtual { p2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 765
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 766
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 767
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 762
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L14
  .line 753
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 754
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 755
    invoke-virtual { p2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 756
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 757
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 758
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 753
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L15
  .line 744
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 745
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 746
    invoke-virtual { p2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 747
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 748
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 749
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 744
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L16
  .line 735
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 736
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 737
    invoke-virtual { p2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 738
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 739
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 740
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 735
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L17
  .line 726
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 727
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 728
    invoke-virtual { p2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 729
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 730
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 731
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 726
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L18
  .line 717
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 718
    new-instance p2, Landroid/content/Intent;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object p3
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-direct { p2, p3, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 719
    invoke-virtual { p2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p2
  .line 720
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { p2, v4, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 721
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->password:Ljava/lang/String;
    invoke-virtual { p2, v3, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 722
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p2, v2, p3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p2
  .line 717
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L19
  .line 706
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 707
    new-instance v2, Landroid/content/Intent;
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object v3
    const-class v7, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;
    invoke-direct { v2, v3, v7 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 708
    invoke-virtual { v2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object v2
  .line 709
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget v3, v3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dmId:I
    invoke-static { v3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 710
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget v2, v2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dbcId:I
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 711
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { v0, v4, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 712
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getDefaultGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, p3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 713
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)I
    move-result v0
    invoke-virtual { p3, p2, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p2
  .line 706
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L20
  .line 695
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 696
    new-instance v2, Landroid/content/Intent;
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object v3
    const-class v7, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;
    invoke-direct { v2, v3, v7 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 697
    invoke-virtual { v2, v6, v5 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object v2
  .line 698
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget v3, v3, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dmId:I
    invoke-static { v3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v1, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 699
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget v2, v2, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dbcId:I
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 700
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->$item:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->model:Ljava/lang/String;
    invoke-virtual { v0, v4, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 701
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getDefaultGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, p3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p3
  .line 702
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getBikeGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)I
    move-result v0
    invoke-virtual { p3, p2, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p2
  .line 695
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->startActivity(Landroid/content/Intent;)V
    return-void
  :L21
  .packed-switch 1
    :L20
    :L19
    :L18
    :L18
    :L18
    :L18
    :L17
    :L16
    :L16
    :L15
    :L15
    :L15
    :L14
    :L13
    :L12
    :L12
    :L11
    :L10
    :L9
  .end packed-switch
.end method

.method public onDisConnected(ZLcom/clj/fastble/data/BleDevice;Landroid/bluetooth/BluetoothGatt;I)V
  .registers 5
  .line 819
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 820
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 p3, 0
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/ble/BleTool;->setMBleDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 821
    const-string p2, "getString(...)"
    if-eqz p1, :L0
  .line 822
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    move-object p3, p1
    check-cast p3, Landroidx/fragment/app/Fragment;
    sget p4, Lcom/ltwoo/estep/R$string;->device_disconnected:I
    invoke-virtual { p1, p4 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p3, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    return-void
  :L0
  .line 824
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L1
  .line 825
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    move-object p3, p1
    check-cast p3, Landroidx/fragment/app/Fragment;
    sget p4, Lcom/ltwoo/estep/R$string;->device_disconnected_1:I
    invoke-virtual { p1, p4 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p3, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  .line 826
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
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
  .line 841
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 842
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->showConnectFailDialog()V
  :L0
    return-void
.end method

.method public onScanStarted(Z)V
  .registers 3
  .line 832
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$connectDevice$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    sget v0, Lcom/ltwoo/estep/R$string;->connecting:I
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->getString(I)Ljava/lang/String;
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
