.class public final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1;
.super Lcom/clj/fastble/callback/BleReadCallback;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->readAndNotifyBattery()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016\u00a8\u0006\t"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1",
    "Lcom/clj/fastble/callback/BleReadCallback;",
    "onReadSuccess",
    "",
    "data",
    "",
    "onReadFailure",
    "exception",
    "Lcom/clj/fastble/exception/BleException;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
  .line 167
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleReadCallback;-><init>()V
    return-void
.end method

.method public onReadFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
    return-void
.end method

.method public onReadSuccess([B)V
  .registers 7
  .line 169
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 170
    invoke-static { p1 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p1
    const-string v0, "bytesToHex(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    const-string v0, "toUpperCase(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 171
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBatteryObserve()Landroidx/lifecycle/MutableLiveData;
    move-result-object v0
    const/16 v1, 16
    invoke-static { v1 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v1
    invoke-static { p1, v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { v0, p1 }, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V
  .line 173
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p1
  .line 174
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
  .line 175
    sget-object v1, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->BATTERY:Ljava/util/UUID;
    invoke-virtual { v1 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v1
  .line 176
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->BATTERY:Ljava/util/UUID;
    invoke-virtual { v2 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v2
  .line 177
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1$onReadSuccess$1;
    iget-object v4, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-direct { v3, v4 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1$onReadSuccess$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v3, Lcom/clj/fastble/callback/BleNotifyCallback;
  .line 173
    invoke-virtual { p1, v0, v1, v2, v3 }, Lcom/clj/fastble/BleManager;->notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleNotifyCallback;)V
    return-void
.end method
