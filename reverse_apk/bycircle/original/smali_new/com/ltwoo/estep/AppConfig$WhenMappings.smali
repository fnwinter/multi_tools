.class public final synthetic Lcom/ltwoo/estep/AppConfig$WhenMappings;
.super Ljava/lang/Object;
.source "AppConfig.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/AppConfig;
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
  .registers 3
    invoke-static { }, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->values()[Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
  :L0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->DEBUG:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sput-object v0, Lcom/ltwoo/estep/AppConfig$WhenMappings;->$EnumSwitchMapping$0:[I
    return-void
.end method
