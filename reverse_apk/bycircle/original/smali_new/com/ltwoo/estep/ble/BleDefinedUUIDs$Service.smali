.class public final Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
.super Ljava/lang/Object;
.source "BleDefinedUUIDs.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/ble/BleDefinedUUIDs;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Service"
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nBleDefinedUUIDs.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BleDefinedUUIDs.kt\ncom/ltwoo/estep/ble/BleDefinedUUIDs$Service\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,71:1\n1915#2,2:72\n*S KotlinDebug\n*F\n+ 1 BleDefinedUUIDs.kt\ncom/ltwoo/estep/ble/BleDefinedUUIDs$Service\n*L\n20#1:72,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0005R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0007R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007R\u0013\u0010\u000c\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u0007R\u0013\u0010\u000e\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0007\u00a8\u0006\u0011"
  }
  d2 = {
    "Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;",
    "",
    "<init>",
    "()V",
    "NORDIC_UART",
    "Ljava/util/UUID;",
    "getNORDIC_UART",
    "()Ljava/util/UUID;",
    "BATTERY",
    "getBATTERY",
    "T2_kinetic",
    "getT2_kinetic",
    "DEVICE_INFO",
    "getDEVICE_INFO",
    "OM6626_UART",
    "getOM6626_UART",
    "getService",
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

.field private final static DEVICE_INFO:Ljava/util/UUID;

.field public final static INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;

.field private final static NORDIC_UART:Ljava/util/UUID;

.field private final static OM6626_UART:Ljava/util/UUID;

.field private final static T2_kinetic:Ljava/util/UUID;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
    invoke-direct { v0 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
  .line 13
    const-string v0, "6e400001-b5a3-f393-e0a9-e50e24dcca9e"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
  .line 14
    const-string v0, "0000180f-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->BATTERY:Ljava/util/UUID;
  .line 15
    const-string v0, "00001818-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->T2_kinetic:Ljava/util/UUID;
  .line 16
    const-string v0, "0000180a-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->DEVICE_INFO:Ljava/util/UUID;
  .line 17
    const-string v0, "0000ff01-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->OM6626_UART:Ljava/util/UUID;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getBATTERY()Ljava/util/UUID;
  .registers 2
  .line 14
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->BATTERY:Ljava/util/UUID;
    return-object v0
.end method

.method public final getDEVICE_INFO()Ljava/util/UUID;
  .registers 2
  .line 16
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->DEVICE_INFO:Ljava/util/UUID;
    return-object v0
.end method

.method public final getNORDIC_UART()Ljava/util/UUID;
  .registers 2
  .line 13
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    return-object v0
.end method

.method public final getOM6626_UART()Ljava/util/UUID;
  .registers 2
  .line 17
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->OM6626_UART:Ljava/util/UUID;
    return-object v0
.end method

.method public final getService()Ljava/util/UUID;
  .registers 5
  .line 20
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
  .line 21
    invoke-virtual { v1 }, Landroid/bluetooth/BluetoothGattService;->getUuid()Ljava/util/UUID;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
    return-object v3
  :L1
  .line 23
    invoke-virtual { v1 }, Landroid/bluetooth/BluetoothGattService;->getUuid()Ljava/util/UUID;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->OM6626_UART:Ljava/util/UUID;
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
    return-object v2
  :L2
    const/4 v0, 0
    return-object v0
.end method

.method public final getT2_kinetic()Ljava/util/UUID;
  .registers 2
  .line 15
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->T2_kinetic:Ljava/util/UUID;
    return-object v0
.end method
