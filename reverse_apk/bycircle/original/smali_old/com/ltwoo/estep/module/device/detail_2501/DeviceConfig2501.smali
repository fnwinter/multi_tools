.class public final Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
.super Ljava/lang/Object;
.source "DeviceConfig2501.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0011\n\u0002\u0010\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0006\u0010\u001c\u001a\u00020\u001dR\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001a\u0010\u0010\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0007\"\u0004\u0008\u0012\u0010\tR\u001a\u0010\u0013\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0007\"\u0004\u0008\u0015\u0010\tR\u001a\u0010\u0016\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u0017\u0010\u0003\u001a\u0004\u0008\u0018\u0010\rR\u001a\u0010\u0019\u001a\u00020\u000b8FX\u0087\u0004\u00a2\u0006\u000c\u0012\u0004\u0008\u001a\u0010\u0003\u001a\u0004\u0008\u001b\u0010\r\u00a8\u0006\u001e"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;",
    "",
    "<init>",
    "()V",
    "speed",
    "",
    "getSpeed",
    "()I",
    "setSpeed",
    "(I)V",
    "firmware_version",
    "",
    "getFirmware_version",
    "()Ljava/lang/String;",
    "setFirmware_version",
    "(Ljava/lang/String;)V",
    "currentBackGear",
    "getCurrentBackGear",
    "setCurrentBackGear",
    "currentFrontGear",
    "getCurrentFrontGear",
    "setCurrentFrontGear",
    "backGearDisplay",
    "getBackGearDisplay$annotations",
    "getBackGearDisplay",
    "frontGearDisplay",
    "getFrontGearDisplay$annotations",
    "getFrontGearDisplay",
    "reset",
    "",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;

.field private static currentBackGear:I

.field private static currentFrontGear:I

.field private static firmware_version:Ljava/lang/String;

.field private static speed:I

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    const/16 v0, 12
  .line 5
    sput v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->speed:I
  .line 6
    const-string v0, "0"
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->firmware_version:Ljava/lang/String;
    const/4 v0, 1
  .line 7
    sput v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->currentBackGear:I
  .line 8
    sput v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->currentFrontGear:I
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final static getBackGearDisplay()Ljava/lang/String;
  .registers 2
  .line 13
    sget v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->speed:I
    sget v1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->currentBackGear:I
    sub-int/2addr v0, v1
    add-int/lit8 v0, v0, 1
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic getBackGearDisplay$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final static getFrontGearDisplay()Ljava/lang/String;
  .registers 1
  .line 19
    sget v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->currentFrontGear:I
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static synthetic getFrontGearDisplay$annotations()V
  .annotation runtime Lkotlin/jvm/JvmStatic;
  .end annotation
  .registers 0
    return-void
.end method

.method public final getCurrentBackGear()I
  .registers 2
  .line 7
    sget v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->currentBackGear:I
    return v0
.end method

.method public final getCurrentFrontGear()I
  .registers 2
  .line 8
    sget v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->currentFrontGear:I
    return v0
.end method

.method public final getFirmware_version()Ljava/lang/String;
  .registers 2
  .line 6
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->firmware_version:Ljava/lang/String;
    return-object v0
.end method

.method public final getSpeed()I
  .registers 2
  .line 5
    sget v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->speed:I
    return v0
.end method

.method public final reset()V
  .registers 2
    const/16 v0, 12
  .line 23
    sput v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->speed:I
    const/4 v0, 1
  .line 24
    sput v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->currentBackGear:I
  .line 25
    sput v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->currentFrontGear:I
  .line 26
    const-string v0, "0.0.0"
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->firmware_version:Ljava/lang/String;
    return-void
.end method

.method public final setCurrentBackGear(I)V
  .registers 2
  .line 7
    sput p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->currentBackGear:I
    return-void
.end method

.method public final setCurrentFrontGear(I)V
  .registers 2
  .line 8
    sput p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->currentFrontGear:I
    return-void
.end method

.method public final setFirmware_version(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 6
    sput-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->firmware_version:Ljava/lang/String;
    return-void
.end method

.method public final setSpeed(I)V
  .registers 2
  .line 5
    sput p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->speed:I
    return-void
.end method
