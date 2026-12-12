.class public final synthetic Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$WhenMappings;
.super Ljava/lang/Object;
.source "DeviceConfig2501.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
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
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->values()[Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
  :L0
    sget-object v1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->HAS_NONE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->HAS_FRONT:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->QUERY_DEVICE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$FrontPolicy;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$WhenMappings;->$EnumSwitchMapping$0:[I
    return-void
.end method
