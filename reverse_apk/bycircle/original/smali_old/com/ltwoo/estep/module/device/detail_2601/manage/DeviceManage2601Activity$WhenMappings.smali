.class public final synthetic Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$WhenMappings;
.super Ljava/lang/Object;
.source "DeviceManage2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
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

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L3 .. :L4 } :L4
  .registers 3
    invoke-static { }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->values()[Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
  :L0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->OFFLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->OFFLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$WhenMappings;->$EnumSwitchMapping$0:[I
    return-void
.end method
