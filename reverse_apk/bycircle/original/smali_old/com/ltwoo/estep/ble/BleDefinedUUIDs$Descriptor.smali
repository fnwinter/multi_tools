.class public Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;
.super Ljava/lang/Object;
.source "BleDefinedUUIDs.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/ble/BleDefinedUUIDs;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Descriptor"
.end annotation

.field public final static CHAR_CLIENT_CONFIG:Ljava/util/UUID;

.method static constructor <clinit>()V
  .registers 1
  .line 36
    const-string v0, "00002902-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;->CHAR_CLIENT_CONFIG:Ljava/util/UUID;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
