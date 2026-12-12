.class public Lcom/baidu/android/bbalbs/common/util/CommonParam;
.super Ljava/lang/Object;
.source ""

.annotation runtime Ljava/lang/Deprecated;
.end annotation

.field private final static a:Z = false

.field private final static b:Ljava/lang/String; = "CommonParam"

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getCUID(Landroid/content/Context;)Ljava/lang/String;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
    invoke-static { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->getCUID(Landroid/content/Context;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
