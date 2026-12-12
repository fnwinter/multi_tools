.class public final Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;
.super Ljava/lang/Object;
.source "BleDefinedUUIDs.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/ble/BleDefinedUUIDs;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Characteristic"
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nBleDefinedUUIDs.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BleDefinedUUIDs.kt\ncom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,71:1\n1915#2,2:72\n1915#2,2:74\n*S KotlinDebug\n*F\n+ 1 BleDefinedUUIDs.kt\ncom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic\n*L\n45#1:72,2\n56#1:74,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0011\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0014\u001a\u0004\u0018\u00010\u0005J\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0005R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007R\u0013\u0010\u000c\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u0007R\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0007R\u0013\u0010\u0010\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0007R\u0013\u0010\u0012\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0007\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;",
    "",
    "<init>",
    "()V",
    "RX_CHARACTERISTIC",
    "Ljava/util/UUID;",
    "getRX_CHARACTERISTIC",
    "()Ljava/util/UUID;",
    "TX_CHARACTERISTIC",
    "getTX_CHARACTERISTIC",
    "BATTERY",
    "getBATTERY",
    "T2_kinetic",
    "getT2_kinetic",
    "FIRMWARE_REVISION",
    "getFIRMWARE_REVISION",
    "OM6626_RX",
    "getOM6626_RX",
    "OM6626_TX",
    "getOM6626_TX",
    "getRxCharacteristic",
    "getTxCharacteristic",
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

.field private final static BATTERY:Ljava/util/UUID;

.field private final static FIRMWARE_REVISION:Ljava/util/UUID;

.field public final static INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;

.field private final static OM6626_RX:Ljava/util/UUID;

.field private final static OM6626_TX:Ljava/util/UUID;

.field private final static RX_CHARACTERISTIC:Ljava/util/UUID;

.field private final static T2_kinetic:Ljava/util/UUID;

.field private final static TX_CHARACTERISTIC:Ljava/util/UUID;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;
    invoke-direct { v0 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;
  .line 33
    const-string v0, "6e400002-b5a3-f393-e0a9-e50e24dcca9e"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->RX_CHARACTERISTIC:Ljava/util/UUID;
  .line 34
    const-string v0, "6e400003-b5a3-f393-e0a9-e50e24dcca9e"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->TX_CHARACTERISTIC:Ljava/util/UUID;
  .line 35
    const-string v0, "00002a19-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->BATTERY:Ljava/util/UUID;
  .line 36
    const-string v0, "00002a63-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->T2_kinetic:Ljava/util/UUID;
  .line 37
    const-string v0, "00002a26-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->FIRMWARE_REVISION:Ljava/util/UUID;
  .line 40
    const-string v0, "0000ff02-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->OM6626_RX:Ljava/util/UUID;
  .line 42
    const-string v0, "0000ff03-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->OM6626_TX:Ljava/util/UUID;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getBATTERY()Ljava/util/UUID;
  .registers 2
  .line 35
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->BATTERY:Ljava/util/UUID;
    return-object v0
.end method

.method public final getFIRMWARE_REVISION()Ljava/util/UUID;
  .registers 2
  .line 37
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->FIRMWARE_REVISION:Ljava/util/UUID;
    return-object v0
.end method

.method public final getOM6626_RX()Ljava/util/UUID;
  .registers 2
  .line 40
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->OM6626_RX:Ljava/util/UUID;
    return-object v0
.end method

.method public final getOM6626_TX()Ljava/util/UUID;
  .registers 2
  .line 42
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->OM6626_TX:Ljava/util/UUID;
    return-object v0
.end method

.method public final getRX_CHARACTERISTIC()Ljava/util/UUID;
  .registers 2
  .line 33
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->RX_CHARACTERISTIC:Ljava/util/UUID;
    return-object v0
.end method

.method public final getRxCharacteristic()Ljava/util/UUID;
  .registers 5
  .line 45
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->getBluetoothGattServices(Lcom/clj/fastble/data/BleDevice;)Ljava/util/List;
    move-result-object v0
    const-string v1, "getBluetoothGattServices(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/lang/Iterable;
  .line 72
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/bluetooth/BluetoothGattService;
  .line 46
    invoke-virtual { v1 }, Landroid/bluetooth/BluetoothGattService;->getUuid()Ljava/util/UUID;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->getNORDIC_UART()Ljava/util/UUID;
    move-result-object v3
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 47
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->RX_CHARACTERISTIC:Ljava/util/UUID;
    return-object v0
  :L1
  .line 48
    invoke-virtual { v1 }, Landroid/bluetooth/BluetoothGattService;->getUuid()Ljava/util/UUID;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->getOM6626_UART()Ljava/util/UUID;
    move-result-object v2
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 49
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->OM6626_RX:Ljava/util/UUID;
    return-object v0
  :L2
    const/4 v0, 0
    return-object v0
.end method

.method public final getT2_kinetic()Ljava/util/UUID;
  .registers 2
  .line 36
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->T2_kinetic:Ljava/util/UUID;
    return-object v0
.end method

.method public final getTX_CHARACTERISTIC()Ljava/util/UUID;
  .registers 2
  .line 34
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->TX_CHARACTERISTIC:Ljava/util/UUID;
    return-object v0
.end method

.method public final getTxCharacteristic()Ljava/util/UUID;
  .registers 5
  .line 56
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->getBluetoothGattServices(Lcom/clj/fastble/data/BleDevice;)Ljava/util/List;
    move-result-object v0
    const-string v1, "getBluetoothGattServices(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Ljava/lang/Iterable;
  .line 74
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/bluetooth/BluetoothGattService;
  .line 57
    invoke-virtual { v1 }, Landroid/bluetooth/BluetoothGattService;->getUuid()Ljava/util/UUID;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->getNORDIC_UART()Ljava/util/UUID;
    move-result-object v3
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 58
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->TX_CHARACTERISTIC:Ljava/util/UUID;
    return-object v0
  :L1
  .line 59
    invoke-virtual { v1 }, Landroid/bluetooth/BluetoothGattService;->getUuid()Ljava/util/UUID;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->getOM6626_UART()Ljava/util/UUID;
    move-result-object v2
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 60
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->OM6626_TX:Ljava/util/UUID;
    return-object v0
  :L2
    const/4 v0, 0
    return-object v0
.end method
