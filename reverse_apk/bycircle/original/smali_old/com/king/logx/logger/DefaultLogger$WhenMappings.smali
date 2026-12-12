.class public final synthetic Lcom/king/logx/logger/DefaultLogger$WhenMappings;
.super Ljava/lang/Object;
.source "DefaultLogger.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/king/logx/logger/DefaultLogger;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4097
  name = "WhenMappings"
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.field public final static synthetic $EnumSwitchMapping$0:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .registers 3
    invoke-static { }, Lcom/king/logx/logger/LogFormat;->values()[Lcom/king/logx/logger/LogFormat;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
  :L0
    sget-object v1, Lcom/king/logx/logger/LogFormat;->PRETTY:Lcom/king/logx/logger/LogFormat;
    invoke-virtual { v1 }, Lcom/king/logx/logger/LogFormat;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v1, Lcom/king/logx/logger/LogFormat;->PLAIN:Lcom/king/logx/logger/LogFormat;
    invoke-virtual { v1 }, Lcom/king/logx/logger/LogFormat;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sput-object v0, Lcom/king/logx/logger/DefaultLogger$WhenMappings;->$EnumSwitchMapping$0:[I
    return-void
.end method
