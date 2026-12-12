.class public final Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$initListener$3;
.super Ljava/lang/Object;
.implements Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;
.source "FindDeviceActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->initListener()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$initListener$3$WhenMappings;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001a\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u001a\u0010\u0008\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\t"
  }
  d2 = {
    "com/ltwoo/estep/module/device/find_device/FindDeviceActivity$initListener$3",
    "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;",
    "onConnect",
    "",
    "bleDevice",
    "Lcom/clj/fastble/data/BleDevice;",
    "position",
    "",
    "onDisConnect",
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
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$initListener$3;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
  .line 188
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onConnect(Lcom/clj/fastble/data/BleDevice;I)V
  .registers 7
  .line 190
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p2
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result p2
    if-nez p2, :L3
  .line 191
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/clj/fastble/BleManager;->cancelScan()V
  .line 192
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$initListener$3;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
  .line 193
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$initListener$3$WhenMappings;->$EnumSwitchMapping$1:[I
    invoke-virtual { v0 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result v0
    aget v0, v1, v0
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 195
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->isBinding(Lcom/clj/fastble/data/BleDevice;)V
    return-void
  :L0
  .line 198
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->Companion:Lcom/ltwoo/estep/ble/DeviceType$Companion;
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "getName(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v2, 0
    const/4 v3, 2
    invoke-static { v0, v1, v2, v3, v2 }, Lcom/ltwoo/estep/ble/DeviceType$Companion;->getType$default(Lcom/ltwoo/estep/ble/DeviceType$Companion;Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;ILjava/lang/Object;)Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$initListener$3$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v0
    aget v0, v1, v0
    packed-switch v0, :L4
  .line 211
    invoke-static { p2, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$showPasswordDialog(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;)V
    return-void
  :L1
  .line 208
    invoke-static { p2, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$showPasswordDialog(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;)V
    return-void
  :L2
  .line 200
    invoke-static { p2, p1, v2, v3, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->connect$default(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;ILjava/lang/Object;)V
  :L3
    return-void
  :L4
  .packed-switch 1
    :L2
    :L2
    :L2
    :L1
    :L1
    :L1
    :L1
    :L1
    :L1
    :L1
    :L1
    :L1
    :L1
    :L1
    :L1
    :L1
    :L1
    :L1
  .end packed-switch
.end method

.method public onDisConnect(Lcom/clj/fastble/data/BleDevice;I)V
  .registers 3
  .line 221
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p2
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result p2
    if-eqz p2, :L0
  .line 222
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p2
    invoke-virtual { p2, p1 }, Lcom/clj/fastble/BleManager;->disconnect(Lcom/clj/fastble/data/BleDevice;)V
  :L0
    return-void
.end method
