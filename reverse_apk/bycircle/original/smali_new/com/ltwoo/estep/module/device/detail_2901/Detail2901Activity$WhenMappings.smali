.class public final synthetic Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$WhenMappings;
.super Ljava/lang/Object;
.source "Detail2901Activity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity;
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
  .catch Ljava/lang/NoSuchFieldError; { :L3 .. :L4 } :L4
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .catch Ljava/lang/NoSuchFieldError; { :L5 .. :L6 } :L6
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L7
  .registers 3
    invoke-static { }, Lcom/ltwoo/estep/ble/DeviceType;->values()[Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
  :L0
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2300:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2902:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2901:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2103:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2105:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L5
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_3001:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    const/4 v2, 6
    aput v2, v0, v1
  :L6
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2900:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v1
    const/4 v2, 7
    aput v2, v0, v1
  :L7
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2901/Detail2901Activity$WhenMappings;->$EnumSwitchMapping$0:[I
    return-void
.end method
