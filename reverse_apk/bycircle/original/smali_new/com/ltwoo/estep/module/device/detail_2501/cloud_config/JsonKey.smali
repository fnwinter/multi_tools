.class public final Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/JsonKey;
.super Ljava/lang/Object;
.source "JsonKey.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u000c\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/JsonKey;",
    "",
    "<init>",
    "()V",
    "back_isPositive",
    "",
    "back_all_tuning",
    "front_isPositive",
    "front_all_tuning",
    "continuousShiftSpeed",
    "continuousShiftLevel",
    "gearProtect",
    "oneTouchShift",
    "flywheelType",
    "transportMode",
    "autoHalfGear",
    "speed",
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

.field public final static INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/JsonKey;

.field public final static autoHalfGear:Ljava/lang/String; = "autoHalfGear"

.field public final static back_all_tuning:Ljava/lang/String; = "back_all_tuning"

.field public final static back_isPositive:Ljava/lang/String; = "back_isPositive"

.field public final static continuousShiftLevel:Ljava/lang/String; = "continuousShiftLevel"

.field public final static continuousShiftSpeed:Ljava/lang/String; = "continuousShiftSpeed"

.field public final static flywheelType:Ljava/lang/String; = "flywheelType"

.field public final static front_all_tuning:Ljava/lang/String; = "front_all_tuning"

.field public final static front_isPositive:Ljava/lang/String; = "front_isPositive"

.field public final static gearProtect:Ljava/lang/String; = "gearProtect"

.field public final static oneTouchShift:Ljava/lang/String; = "oneTouchShift"

.field public final static speed:Ljava/lang/String; = "speed"

.field public final static transportMode:Ljava/lang/String; = "transportMode"

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/JsonKey;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/JsonKey;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/JsonKey;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/JsonKey;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
