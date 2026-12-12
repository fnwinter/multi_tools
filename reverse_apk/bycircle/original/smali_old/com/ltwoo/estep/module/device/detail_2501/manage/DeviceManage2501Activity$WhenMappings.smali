.class public final synthetic Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$WhenMappings;
.super Ljava/lang/Object;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4097
  name = "WhenMappings"
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field public final static synthetic $EnumSwitchMapping$0:[I

.field public final static synthetic $EnumSwitchMapping$1:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L7
  .catch Ljava/lang/NoSuchFieldError; { :L7 .. :L8 } :L8
  .catch Ljava/lang/NoSuchFieldError; { :L8 .. :L9 } :L9
  .catch Ljava/lang/NoSuchFieldError; { :L9 .. :L10 } :L10
  .registers 5
    invoke-static { }, Lcom/ltwoo/estep/ble/DeviceType;->values()[Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    const/4 v1, 1
  :L0
    sget-object v2, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2502:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v2
    aput v1, v0, v2
  :L1
    const/4 v2, 2
  :L2
    sget-object v3, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2504:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v3
    aput v2, v0, v3
  :L3
    const/4 v3, 3
  :L4
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2504_B:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v4 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v4
    aput v3, v0, v4
  :L5
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-static { }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->values()[Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
  :L6
    sget-object v4, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-virtual { v4 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result v4
    aput v1, v0, v4
  :L7
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result v1
    aput v2, v0, v1
  :L8
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->OFFLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result v1
    aput v3, v0, v1
  :L9
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->OFFLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L10
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$WhenMappings;->$EnumSwitchMapping$1:[I
    return-void
.end method
