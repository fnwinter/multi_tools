.class public final Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;
.super Ljava/lang/Object;
.source "BleDefinedUUIDs.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/ble/BleDefinedUUIDs;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Descriptor"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
  }
  d2 = {
    "Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;",
    "",
    "<init>",
    "()V",
    "CHAR_CLIENT_CONFIG",
    "Ljava/util/UUID;",
    "getCHAR_CLIENT_CONFIG",
    "()Ljava/util/UUID;",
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

.field private final static CHAR_CLIENT_CONFIG:Ljava/util/UUID;

.field public final static INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;
    invoke-direct { v0 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;
  .line 68
    const-string v0, "00002902-0000-1000-8000-00805f9b34fb"
    invoke-static { v0 }, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;->CHAR_CLIENT_CONFIG:Ljava/util/UUID;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getCHAR_CLIENT_CONFIG()Ljava/util/UUID;
  .registers 2
  .line 68
    sget-object v0, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Descriptor;->CHAR_CLIENT_CONFIG:Ljava/util/UUID;
    return-object v0
.end method
