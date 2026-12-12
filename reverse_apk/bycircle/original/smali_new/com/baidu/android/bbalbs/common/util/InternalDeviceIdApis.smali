.class public Lcom/baidu/android/bbalbs/common/util/InternalDeviceIdApis;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/android/bbalbs/common/util/InternalDeviceIdApis$TargetPackageCuidV270Info;
  }
.end annotation

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static a(Landroid/content/Context;)Lcom/baidu/bbalbscesium/h;
  .registers 1
    invoke-static { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->getCUID(Landroid/content/Context;)Ljava/lang/String;
    invoke-static { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->a(Landroid/content/Context;)Lcom/baidu/android/bbalbs/common/util/DeviceId;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/baidu/android/bbalbs/common/util/DeviceId;->b()Lcom/baidu/bbalbscesium/h;
    move-result-object p0
    return-object p0
.end method

.method public static getSelfC270Ids(Landroid/content/Context;)Ljava/lang/String;
  .registers 1
    invoke-static { p0 }, Lcom/baidu/android/bbalbs/common/util/InternalDeviceIdApis;->a(Landroid/content/Context;)Lcom/baidu/bbalbscesium/h;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/h;->b()Lcom/baidu/bbalbscesium/h$a;
    move-result-object p0
    if-eqz p0, :L0
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/h$a;->d()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
    const/4 p0, 0
    return-object p0
.end method

.method public static getTargetPackageCuid270Info(Landroid/content/Context;Ljava/lang/String;)Lcom/baidu/android/bbalbs/common/util/InternalDeviceIdApis$TargetPackageCuidV270Info;
  .registers 4
    invoke-static { p0 }, Lcom/baidu/android/bbalbs/common/util/InternalDeviceIdApis;->a(Landroid/content/Context;)Lcom/baidu/bbalbscesium/h;
    move-result-object p0
    new-instance v0, Lcom/baidu/android/bbalbs/common/util/InternalDeviceIdApis$TargetPackageCuidV270Info;
    invoke-direct { v0 }, Lcom/baidu/android/bbalbs/common/util/InternalDeviceIdApis$TargetPackageCuidV270Info;-><init>()V
    const-string/jumbo v1, "upc"
    invoke-virtual { p0, p1, v1 }, Lcom/baidu/bbalbscesium/h;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/baidu/bbalbscesium/h$a;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { v1 }, Lcom/baidu/bbalbscesium/h$a;->d()Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lcom/baidu/android/bbalbs/common/util/InternalDeviceIdApis$TargetPackageCuidV270Info;->upcChannelCuid:Ljava/lang/String;
  :L0
    const-string v1, "isc"
    invoke-virtual { p0, p1, v1 }, Lcom/baidu/bbalbscesium/h;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/baidu/bbalbscesium/h$a;
    move-result-object p0
    if-eqz p0, :L1
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/h$a;->d()Ljava/lang/String;
    move-result-object p0
    iput-object p0, v0, Lcom/baidu/android/bbalbs/common/util/InternalDeviceIdApis$TargetPackageCuidV270Info;->iscChannelCuid:Ljava/lang/String;
  :L1
    return-object v0
.end method
