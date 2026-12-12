.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$connect$1;
.super Lcom/clj/fastble/callback/BleGattCallback;
.source "SearchShifterActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->connect(Lcom/clj/fastble/data/BleDevice;Z)V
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
    "com/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$connect$1",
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
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic $isRightShifter:Z

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;Z)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    iput-boolean p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$connect$1;->$isRightShifter:Z
  .line 263
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleGattCallback;-><init>()V
    return-void
.end method

.method public onConnectFail(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/exception/BleException;)V
  .registers 4
    const-string v0, "bleDevice"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "exception"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 269
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 270
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->showConnectFailDialog()V
    return-void
.end method

.method public onConnectSuccess(Lcom/clj/fastble/data/BleDevice;Landroid/bluetooth/BluetoothGatt;I)V
  .registers 6
    const-string p3, "bleDevice"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p3, "gatt"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 274
    sget-object p2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/ble/BleTool;->setMShifterDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 275
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 278
    iget-boolean p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$connect$1;->$isRightShifter:Z
    const/16 p3, 11
    const/16 v0, 10
    const-string v1, "getName(...)"
    if-eqz p2, :L0
  .line 279
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p2, "R"
    check-cast p2, Ljava/lang/CharSequence;
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { p1, v0, p3, p2 }, Lkotlin/text/StringsKt;->replaceRange(Ljava/lang/CharSequence;IILjava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    goto :L1
  :L0
  .line 281
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p2, "L"
    check-cast p2, Ljava/lang/CharSequence;
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { p1, v0, p3, p2 }, Lkotlin/text/StringsKt;->replaceRange(Ljava/lang/CharSequence;IILjava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
  :L1
  .line 283
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    new-instance p3, Landroid/content/Intent;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
    invoke-direct { p3, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 284
    const-string v0, "snNumber"
    invoke-virtual { p3, v0, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 283
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public onDisConnected(ZLcom/clj/fastble/data/BleDevice;Landroid/bluetooth/BluetoothGatt;I)V
  .registers 5
    const-string p1, "bleDevice"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "gatt"
    invoke-static { p3, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 293
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/ble/BleTool;->setMShifterDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 294
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    return-void
.end method

.method public onStartConnect()V
  .registers 3
  .line 265
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity$connect$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    sget v1, Lcom/ltwoo/estep/R$string;->loading:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    return-void
.end method
