.class public final Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;
.super Lcom/clj/fastble/callback/BleGattCallback;
.source "FindDeviceActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->connect(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00005\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0018\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J \u0010\t\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016J(\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\rH\u0016\u00a8\u0006\u0011"
  }
  d2 = {
    "com/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1",
    "Lcom/clj/fastble/callback/BleGattCallback;",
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

.field final synthetic $password:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Ljava/lang/String;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;->$password:Ljava/lang/String;
  .line 239
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleGattCallback;-><init>()V
    return-void
.end method

.method public onConnectFail(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/exception/BleException;)V
  .registers 4
    const-string v0, "bleDevice"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "exception"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 245
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 246
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->showConnectFailDialog()V
    return-void
.end method

.method public onConnectSuccess(Lcom/clj/fastble/data/BleDevice;Landroid/bluetooth/BluetoothGatt;I)V
  .registers 4
    const-string p3, "bleDevice"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p3, "gatt"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 250
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/ble/BleTool;->setMBleDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 251
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 252
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;->$password:Ljava/lang/String;
    invoke-static { p2, p1, p3 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$gotoDetail(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
    return-void
.end method

.method public onDisConnected(ZLcom/clj/fastble/data/BleDevice;Landroid/bluetooth/BluetoothGatt;I)V
  .registers 5
    const-string p4, "bleDevice"
    invoke-static { p2, p4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p2, "gatt"
    invoke-static { p3, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 261
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 p3, 0
    invoke-virtual { p2, p3 }, Lcom/ltwoo/estep/ble/BleTool;->setMBleDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 262
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 263
    const-string p2, "getString(...)"
    if-eqz p1, :L0
  .line 264
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    move-object p3, p1
    check-cast p3, Landroid/content/Context;
    sget p4, Lcom/ltwoo/estep/R$string;->device_disconnected:I
    invoke-virtual { p1, p4 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p3, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 266
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L1
  .line 267
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    move-object p3, p1
    check-cast p3, Landroid/content/Context;
    sget p4, Lcom/ltwoo/estep/R$string;->device_disconnected_1:I
    invoke-virtual { p1, p4 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p3, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 268
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    check-cast p1, Landroid/content/Context;
    const-class p2, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
  :L1
    return-void
.end method

.method public onStartConnect()V
  .registers 3
  .line 241
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    sget v1, Lcom/ltwoo/estep/R$string;->loading:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-void
.end method
