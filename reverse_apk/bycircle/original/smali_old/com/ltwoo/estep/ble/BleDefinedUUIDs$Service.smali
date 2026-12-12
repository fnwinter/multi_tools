.class public Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
.super Ljava/lang/Object;
.source "BleDefinedUUIDs.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/ble/BleDefinedUUIDs;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Service"
.end annotation

.field public final static BATTERY:Ljava/util/UUID;

.field public final static DEVICE_INFO:Ljava/util/UUID;

.field public final static HEART_RATE:Ljava/util/UUID;

.field public final static NORDIC_UART:Ljava/util/UUID;

.field public final static T2_kinetic:Ljava/util/UUID;

.method static constructor <clinit>()V
  .registers 1
  .line 11
    const-string v0, "0000180d-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->HEART_RATE:Ljava/util/UUID;
  .line 12
    const-string v0, "6e400001-b5a3-f393-e0a9-e50e24dcca9e"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
  .line 13
    const-string v0, "0000180f-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->BATTERY:Ljava/util/UUID;
  .line 14
    const-string v0, "00001818-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->T2_kinetic:Ljava/util/UUID;
  .line 15
    const-string v0, "0000180a-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->DEVICE_INFO:Ljava/util/UUID;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
