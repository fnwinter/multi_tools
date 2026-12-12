.class public final synthetic Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$WhenMappings;
.super Ljava/lang/Object;
.source "Detail2201Activity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4121
  name = "WhenMappings"
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field public final static synthetic $EnumSwitchMapping$0:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .registers 3
    invoke-static { }, Lcom/ltwoo/estep/ble/DeviceType;->values()[Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
  :L0
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2201:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2201_B:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2201_JC:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity$WhenMappings;->$EnumSwitchMapping$0:[I
    return-void
.end method
