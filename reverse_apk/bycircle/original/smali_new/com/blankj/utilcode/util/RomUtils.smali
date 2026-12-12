.class public final Lcom/blankj/utilcode/util/RomUtils;
.super Ljava/lang/Object;
.source "RomUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/RomUtils$RomInfo;
  }
.end annotation

.field private final static ROM_360:[Ljava/lang/String;

.field private final static ROM_COOLPAD:[Ljava/lang/String;

.field private final static ROM_GIONEE:[Ljava/lang/String;

.field private final static ROM_GOOGLE:[Ljava/lang/String;

.field private final static ROM_HTC:[Ljava/lang/String;

.field private final static ROM_HUAWEI:[Ljava/lang/String;

.field private final static ROM_LEECO:[Ljava/lang/String;

.field private final static ROM_LENOVO:[Ljava/lang/String;

.field private final static ROM_LG:[Ljava/lang/String;

.field private final static ROM_MEIZU:[Ljava/lang/String;

.field private final static ROM_MOTOROLA:[Ljava/lang/String;

.field private final static ROM_NUBIA:[Ljava/lang/String;

.field private final static ROM_ONEPLUS:[Ljava/lang/String;

.field private final static ROM_OPPO:[Ljava/lang/String;

.field private final static ROM_SAMSUNG:[Ljava/lang/String;

.field private final static ROM_SMARTISAN:[Ljava/lang/String;

.field private final static ROM_SONY:[Ljava/lang/String;

.field private final static ROM_VIVO:[Ljava/lang/String;

.field private final static ROM_XIAOMI:[Ljava/lang/String;

.field private final static ROM_ZTE:[Ljava/lang/String;

.field private final static UNKNOWN:Ljava/lang/String; = "unknown"

.field private final static VERSION_PROPERTY_360:Ljava/lang/String; = "ro.build.uiversion"

.field private final static VERSION_PROPERTY_HUAWEI:Ljava/lang/String; = "ro.build.version.emui"

.field private final static VERSION_PROPERTY_LEECO:Ljava/lang/String; = "ro.letv.release.version"

.field private final static VERSION_PROPERTY_NUBIA:Ljava/lang/String; = "ro.build.rom.id"

.field private final static VERSION_PROPERTY_ONEPLUS:Ljava/lang/String; = "ro.rom.version"

.field private final static VERSION_PROPERTY_OPPO:Ljava/lang/String; = "ro.build.version.opporom"

.field private final static VERSION_PROPERTY_VIVO:Ljava/lang/String; = "ro.vivo.os.build.display.id"

.field private final static VERSION_PROPERTY_XIAOMI:Ljava/lang/String; = "ro.build.version.incremental"

.field private final static VERSION_PROPERTY_ZTE:Ljava/lang/String; = "ro.build.MiFavor_version"

.field private static bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;

.method static constructor <clinit>()V
  .registers 5
    const/4 v0, 1
  .line 26
    new-array v1, v0, [Ljava/lang/String;
    const-string v2, "huawei"
    const/4 v3, 0
    aput-object v2, v1, v3
    sput-object v1, Lcom/blankj/utilcode/util/RomUtils;->ROM_HUAWEI:[Ljava/lang/String;
  .line 27
    new-array v1, v0, [Ljava/lang/String;
    const-string/jumbo v2, "vivo"
    aput-object v2, v1, v3
    sput-object v1, Lcom/blankj/utilcode/util/RomUtils;->ROM_VIVO:[Ljava/lang/String;
  .line 28
    new-array v1, v0, [Ljava/lang/String;
    const-string/jumbo v2, "xiaomi"
    aput-object v2, v1, v3
    sput-object v1, Lcom/blankj/utilcode/util/RomUtils;->ROM_XIAOMI:[Ljava/lang/String;
  .line 29
    new-array v1, v0, [Ljava/lang/String;
    const-string v2, "oppo"
    aput-object v2, v1, v3
    sput-object v1, Lcom/blankj/utilcode/util/RomUtils;->ROM_OPPO:[Ljava/lang/String;
    const/4 v1, 2
  .line 30
    new-array v2, v1, [Ljava/lang/String;
    const-string v4, "leeco"
    aput-object v4, v2, v3
    const-string v4, "letv"
    aput-object v4, v2, v0
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_LEECO:[Ljava/lang/String;
  .line 31
    new-array v2, v1, [Ljava/lang/String;
    const-string v4, "360"
    aput-object v4, v2, v3
    const-string v4, "qiku"
    aput-object v4, v2, v0
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_360:[Ljava/lang/String;
  .line 32
    new-array v2, v0, [Ljava/lang/String;
    const-string/jumbo v4, "zte"
    aput-object v4, v2, v3
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_ZTE:[Ljava/lang/String;
  .line 33
    new-array v2, v0, [Ljava/lang/String;
    const-string v4, "oneplus"
    aput-object v4, v2, v3
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_ONEPLUS:[Ljava/lang/String;
  .line 34
    new-array v2, v0, [Ljava/lang/String;
    const-string v4, "nubia"
    aput-object v4, v2, v3
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_NUBIA:[Ljava/lang/String;
  .line 35
    new-array v2, v1, [Ljava/lang/String;
    const-string v4, "coolpad"
    aput-object v4, v2, v3
    const-string/jumbo v4, "yulong"
    aput-object v4, v2, v0
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_COOLPAD:[Ljava/lang/String;
  .line 36
    new-array v2, v1, [Ljava/lang/String;
    const-string v4, "lg"
    aput-object v4, v2, v3
    const-string v4, "lge"
    aput-object v4, v2, v0
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_LG:[Ljava/lang/String;
  .line 37
    new-array v2, v0, [Ljava/lang/String;
    const-string v4, "google"
    aput-object v4, v2, v3
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_GOOGLE:[Ljava/lang/String;
  .line 38
    new-array v2, v0, [Ljava/lang/String;
    const-string v4, "samsung"
    aput-object v4, v2, v3
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_SAMSUNG:[Ljava/lang/String;
  .line 39
    new-array v2, v0, [Ljava/lang/String;
    const-string v4, "meizu"
    aput-object v4, v2, v3
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_MEIZU:[Ljava/lang/String;
  .line 40
    new-array v2, v0, [Ljava/lang/String;
    const-string v4, "lenovo"
    aput-object v4, v2, v3
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_LENOVO:[Ljava/lang/String;
  .line 41
    new-array v2, v1, [Ljava/lang/String;
    const-string v4, "smartisan"
    aput-object v4, v2, v3
    const-string v4, "deltainno"
    aput-object v4, v2, v0
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_SMARTISAN:[Ljava/lang/String;
  .line 42
    new-array v2, v0, [Ljava/lang/String;
    const-string v4, "htc"
    aput-object v4, v2, v3
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_HTC:[Ljava/lang/String;
  .line 43
    new-array v2, v0, [Ljava/lang/String;
    const-string v4, "sony"
    aput-object v4, v2, v3
    sput-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_SONY:[Ljava/lang/String;
  .line 44
    new-array v1, v1, [Ljava/lang/String;
    const-string v2, "gionee"
    aput-object v2, v1, v3
    const-string v2, "amigo"
    aput-object v2, v1, v0
    sput-object v1, Lcom/blankj/utilcode/util/RomUtils;->ROM_GIONEE:[Ljava/lang/String;
  .line 45
    new-array v0, v0, [Ljava/lang/String;
    const-string v1, "motorola"
    aput-object v1, v0, v3
    sput-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_MOTOROLA:[Ljava/lang/String;
    const/4 v0, 0
  .line 58
    sput-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 61
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static getBrand()Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 357
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;
  .line 358
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L2
  .line 359
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 362
    const-string/jumbo v0, "unknown"
    return-object v0
.end method

.method private static getManufacturer()Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 347
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;
  .line 348
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L2
  .line 349
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 352
    const-string/jumbo v0, "unknown"
    return-object v0
.end method

.method public static getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
  .registers 5
  .line 250
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 251
    new-instance v0, Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    invoke-direct { v0 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
  .line 252
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getBrand()Ljava/lang/String;
    move-result-object v0
  .line 253
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getManufacturer()Ljava/lang/String;
    move-result-object v1
  .line 254
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_HUAWEI:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    const/4 v4, 0
    if-eqz v3, :L3
  .line 255
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 256
    const-string v0, "ro.build.version.emui"
    invoke-static { v0 }, Lcom/blankj/utilcode/util/RomUtils;->getRomVersion(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 257
    const-string v1, "_"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
  .line 258
    array-length v2, v1
    const/4 v3, 1
    if-le v2, v3, :L1
  .line 259
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v1, v3
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto :L2
  :L1
  .line 261
    sget-object v1, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  :L2
  .line 263
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-object v0
  :L3
  .line 265
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_VIVO:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L4
  .line 266
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 267
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    const-string v1, "ro.vivo.os.build.display.id"
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils;->getRomVersion(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 268
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-object v0
  :L4
  .line 270
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_XIAOMI:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L5
  .line 271
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 272
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    const-string v1, "ro.build.version.incremental"
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils;->getRomVersion(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 273
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-object v0
  :L5
  .line 275
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_OPPO:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L6
  .line 276
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 277
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    const-string v1, "ro.build.version.opporom"
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils;->getRomVersion(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 278
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-object v0
  :L6
  .line 280
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_LEECO:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L7
  .line 281
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 282
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    const-string v1, "ro.letv.release.version"
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils;->getRomVersion(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 283
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-object v0
  :L7
  .line 286
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_360:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L8
  .line 287
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 288
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    const-string v1, "ro.build.uiversion"
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils;->getRomVersion(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 289
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-object v0
  :L8
  .line 291
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_ZTE:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L9
  .line 292
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 293
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    const-string v1, "ro.build.MiFavor_version"
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils;->getRomVersion(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 294
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-object v0
  :L9
  .line 296
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_ONEPLUS:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L10
  .line 297
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 298
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    const-string v1, "ro.rom.version"
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils;->getRomVersion(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 299
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-object v0
  :L10
  .line 301
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_NUBIA:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L11
  .line 302
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 303
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    const-string v1, "ro.build.rom.id"
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils;->getRomVersion(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 304
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-object v0
  :L11
  .line 307
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_COOLPAD:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L12
  .line 308
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto/16 :L23
  :L12
  .line 309
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_LG:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L13
  .line 310
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto/16 :L23
  :L13
  .line 311
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_GOOGLE:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L14
  .line 312
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto/16 :L23
  :L14
  .line 313
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_SAMSUNG:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L15
  .line 314
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto/16 :L23
  :L15
  .line 315
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_MEIZU:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L16
  .line 316
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto :L23
  :L16
  .line 317
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_LENOVO:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L17
  .line 318
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto :L23
  :L17
  .line 319
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_SMARTISAN:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L18
  .line 320
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto :L23
  :L18
  .line 321
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_HTC:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L19
  .line 322
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto :L23
  :L19
  .line 323
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_SONY:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L20
  .line 324
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto :L23
  :L20
  .line 325
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_GIONEE:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L21
  .line 326
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto :L23
  :L21
  .line 327
    sget-object v2, Lcom/blankj/utilcode/util/RomUtils;->ROM_MOTOROLA:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L22
  .line 328
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    aget-object v1, v2, v4
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
    goto :L23
  :L22
  .line 330
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$002(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  :L23
  .line 332
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    const-string v1, ""
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils;->getRomVersion(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$102(Lcom/blankj/utilcode/util/RomUtils$RomInfo;Ljava/lang/String;)Ljava/lang/String;
  .line 333
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->bean:Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    return-object v0
.end method

.method private static getRomVersion(Ljava/lang/String;)Ljava/lang/String;
  .catchall { :L2 .. :L3 } :L3
  .registers 4
  .line 367
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
  .line 368
    invoke-static { p0 }, Lcom/blankj/utilcode/util/RomUtils;->getSystemProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    goto :L1
  :L0
  .line 367
    const-string p0, ""
  :L1
  .line 370
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const-string/jumbo v1, "unknown"
    if-nez v0, :L2
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  :L2
  .line 372
    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;
  .line 373
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L3
  .line 374
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
  :L3
  .line 378
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L4
    return-object v1
  :L4
    return-object p0
.end method

.method private static getSystemProperty(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 385
    invoke-static { p0 }, Lcom/blankj/utilcode/util/RomUtils;->getSystemPropertyByShell(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 386
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
    return-object v0
  :L0
  .line 387
    invoke-static { p0 }, Lcom/blankj/utilcode/util/RomUtils;->getSystemPropertyByStream(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 388
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L1
    goto :L2
  :L1
  .line 389
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 28
    if-ge v1, v2, :L2
  .line 390
    invoke-static { p0 }, Lcom/blankj/utilcode/util/RomUtils;->getSystemPropertyByReflect(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
    return-object v0
.end method

.method private static getSystemPropertyByReflect(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
  .line 431
    const-string v0, ""
  :L0
    const-string v1, "android.os.SystemProperties"
    invoke-static { v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
  .line 432
    const-string v2, "get"
    const/4 v3, 2
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Ljava/lang/String;
    const/4 v5, 0
    aput-object v4, v3, v5
    const-class v4, Ljava/lang/String;
    const/4 v5, 1
    aput-object v4, v3, v5
    invoke-virtual { v1, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 433
    filled-new-array { p0, v0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-virtual { v2, v1, p0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/String;
  :L1
    return-object p0
  :L2
    return-object v0
.end method

.method private static getSystemPropertyByShell(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L13
  .catchall { :L0 .. :L1 } :L9
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L8
  .catchall { :L1 .. :L2 } :L7
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L4
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L15
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L12
  .catch Ljava/io/IOException; { :L14 .. :L15 } :L15
  .registers 5
    const-string v0, "getprop "
    const/4 v1, 0
  :L0
  .line 399
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v2, p0 }, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
    move-result-object p0
  .line 400
    new-instance v0, Ljava/io/BufferedReader;
    new-instance v2, Ljava/io/InputStreamReader;
    invoke-virtual { p0 }, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;
    move-result-object p0
    invoke-direct { v2, p0 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    const/16 p0, 1024
    invoke-direct { v0, v2, p0 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
  :L1
  .line 401
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object p0
  :L2
    if-eqz p0, :L5
  :L3
  .line 409
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->close()V
  :L4
    return-object p0
  :L5
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->close()V
  :L6
    goto :L15
  :L7
    move-exception p0
    move-object v1, v0
    goto :L10
  :L8
    move-object v1, v0
    goto :L13
  :L9
    move-exception p0
  :L10
    if-eqz v1, :L12
  :L11
    invoke-virtual { v1 }, Ljava/io/BufferedReader;->close()V
  :L12
  .line 412
    throw p0
  :L13
    if-eqz v1, :L15
  :L14
  .line 409
    invoke-virtual { v1 }, Ljava/io/BufferedReader;->close()V
  :L15
  .line 413
    const-string p0, ""
    return-object p0
.end method

.method private static getSystemPropertyByStream(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
  .line 418
    const-string v0, ""
  :L0
    new-instance v1, Ljava/util/Properties;
    invoke-direct { v1 }, Ljava/util/Properties;-><init>()V
  .line 419
    new-instance v2, Ljava/io/FileInputStream;
    new-instance v3, Ljava/io/File;
  .line 420
    invoke-static { }, Landroid/os/Environment;->getRootDirectory()Ljava/io/File;
    move-result-object v4
    const-string v5, "build.prop"
    invoke-direct { v3, v4, v5 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-direct { v2, v3 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
  .line 422
    invoke-virtual { v1, v2 }, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
  .line 423
    invoke-virtual { v1, p0, v0 }, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    return-object v0
.end method

.method public static is360()Z
  .registers 2
  .line 115
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_360:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isCoolpad()Z
  .registers 2
  .line 151
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_COOLPAD:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isGionee()Z
  .registers 2
  .line 232
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_GIONEE:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isGoogle()Z
  .registers 2
  .line 169
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_GOOGLE:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isHtc()Z
  .registers 2
  .line 214
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_HTC:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isHuawei()Z
  .registers 2
  .line 70
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_HUAWEI:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isLeeco()Z
  .registers 2
  .line 106
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_LEECO:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isLenovo()Z
  .registers 2
  .line 196
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_LENOVO:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isLg()Z
  .registers 2
  .line 160
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_LG:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isMeizu()Z
  .registers 2
  .line 187
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_MEIZU:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isMotorola()Z
  .registers 2
  .line 241
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_MOTOROLA:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isNubia()Z
  .registers 2
  .line 142
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_NUBIA:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isOneplus()Z
  .registers 2
  .line 133
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_ONEPLUS:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isOppo()Z
  .registers 2
  .line 97
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_OPPO:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method private static varargs isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
  .registers 8
  .line 337
    array-length v0, p2
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L3
    aget-object v3, p2, v2
  .line 338
    invoke-virtual { p0, v3 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L2
    invoke-virtual { p1, v3 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L1
    goto :L2
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    const/4 p0, 1
    return p0
  :L3
    return v1
.end method

.method public static isSamsung()Z
  .registers 2
  .line 178
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_SAMSUNG:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isSmartisan()Z
  .registers 2
  .line 205
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_SMARTISAN:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isSony()Z
  .registers 2
  .line 223
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_SONY:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isVivo()Z
  .registers 2
  .line 79
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_VIVO:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isXiaomi()Z
  .registers 2
  .line 88
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_XIAOMI:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isZte()Z
  .registers 2
  .line 124
    sget-object v0, Lcom/blankj/utilcode/util/RomUtils;->ROM_ZTE:[Ljava/lang/String;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-static { }, Lcom/blankj/utilcode/util/RomUtils;->getRomInfo()Lcom/blankj/utilcode/util/RomUtils$RomInfo;
    move-result-object v1
    invoke-static { v1 }, Lcom/blankj/utilcode/util/RomUtils$RomInfo;->access$000(Lcom/blankj/utilcode/util/RomUtils$RomInfo;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method
