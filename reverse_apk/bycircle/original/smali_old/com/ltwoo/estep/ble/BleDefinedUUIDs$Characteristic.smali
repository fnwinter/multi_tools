.class public Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;
.super Ljava/lang/Object;
.source "BleDefinedUUIDs.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/ble/BleDefinedUUIDs;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Characteristic"
.end annotation

.field public final static APPEARANCE:Ljava/util/UUID;

.field public final static BATTERY:Ljava/util/UUID;

.field public final static BATTERY_LEVEL:Ljava/util/UUID;

.field public final static BODY_SENSOR_LOCATION:Ljava/util/UUID;

.field public final static FIRMWARE_REVISION:Ljava/util/UUID;

.field public final static HEART_RATE_MEASUREMENT:Ljava/util/UUID;

.field public final static MANUFACTURER_STRING:Ljava/util/UUID;

.field public final static MODEL_NUMBER_STRING:Ljava/util/UUID;

.field public final static PLX_Continuous_Measurement:Ljava/util/UUID;

.field public final static RX_CHARACTERISTIC:Ljava/util/UUID;

.field public final static T2_kinetic:Ljava/util/UUID;

.field public final static TX_CHARACTERISTIC:Ljava/util/UUID;

.method static constructor <clinit>()V
  .registers 2
  .line 20
    const-string v0, "00002a37-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->HEART_RATE_MEASUREMENT:Ljava/util/UUID;
  .line 21
    const-string v0, "00002a29-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->MANUFACTURER_STRING:Ljava/util/UUID;
  .line 22
    const-string v0, "00002a24-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->MODEL_NUMBER_STRING:Ljava/util/UUID;
  .line 23
    const-string v0, "00002a01-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->APPEARANCE:Ljava/util/UUID;
  .line 24
    const-string v0, "00002a38-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->BODY_SENSOR_LOCATION:Ljava/util/UUID;
  .line 25
    const-string v0, "00002a19-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v1
    sput-object v1, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->BATTERY_LEVEL:Ljava/util/UUID;
  .line 26
    const-string v1, "00002a5f-0000-1000-8000-00805f9b34fb"
    invoke-static { v1 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v1
    sput-object v1, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->PLX_Continuous_Measurement:Ljava/util/UUID;
  .line 27
    const-string v1, "6e400002-b5a3-f393-e0a9-e50e24dcca9e"
    invoke-static { v1 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v1
    sput-object v1, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->RX_CHARACTERISTIC:Ljava/util/UUID;
  .line 28
    const-string v1, "6e400003-b5a3-f393-e0a9-e50e24dcca9e"
    invoke-static { v1 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v1
    sput-object v1, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->TX_CHARACTERISTIC:Ljava/util/UUID;
  .line 29
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->BATTERY:Ljava/util/UUID;
  .line 30
    const-string v0, "00002a63-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->T2_kinetic:Ljava/util/UUID;
  .line 31
    const-string v0, "00002a26-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->FIRMWARE_REVISION:Ljava/util/UUID;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
