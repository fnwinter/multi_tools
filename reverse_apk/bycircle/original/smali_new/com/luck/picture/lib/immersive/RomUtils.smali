.class public Lcom/luck/picture/lib/immersive/RomUtils;
.super Ljava/lang/Object;
.source "RomUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/luck/picture/lib/immersive/RomUtils$AvailableRomType;
  }
.end annotation

.field private final static ROM_SAMSUNG:[Ljava/lang/String;

.field private final static UNKNOWN:Ljava/lang/String; = "unknown"

.field private static romType:Ljava/lang/Integer;

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 1
  .line 21
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "samsung"
    aput-object v2, v0, v1
    sput-object v0, Lcom/luck/picture/lib/immersive/RomUtils;->ROM_SAMSUNG:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static getBrand()Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 175
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;
  .line 176
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L2
  .line 177
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 180
    const-string/jumbo v0, "unknown"
    return-object v0
.end method

.method public static getFlymeVersion()I
  .registers 4
  .line 68
    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;
  .line 69
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    const/4 v2, 0
    if-nez v1, :L0
    const-string v1, "Flyme"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L0
  .line 70
    const-string v3, ""
    invoke-virtual { v0, v1, v3 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 71
    const-string v1, "OS"
    invoke-virtual { v0, v1, v3 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 72
    const-string v1, " "
    invoke-virtual { v0, v1, v3 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 1
  .line 75
    invoke-virtual { v0, v2, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
  .line 77
    invoke-static { v0 }, Lcom/luck/picture/lib/immersive/RomUtils;->stringToInt(Ljava/lang/String;)I
    move-result v0
    return v0
  :L0
    return v2
.end method

.method public static getLightStatusBarAvailableRomType()I
  .registers 1
  .line 35
    sget-object v0, Lcom/luck/picture/lib/immersive/RomUtils;->romType:Ljava/lang/Integer;
    if-eqz v0, :L0
  .line 36
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
  :L0
  .line 39
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->isMIUIV6OrAbove()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  .line 40
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    sput-object v0, Lcom/luck/picture/lib/immersive/RomUtils;->romType:Ljava/lang/Integer;
  .line 41
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
  :L1
  .line 44
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->isFlymeV4OrAbove()Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 2
  .line 45
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    sput-object v0, Lcom/luck/picture/lib/immersive/RomUtils;->romType:Ljava/lang/Integer;
  .line 46
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
  :L2
  .line 49
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->isAndroid5OrAbove()Z
    move-result v0
    if-eqz v0, :L3
    const/4 v0, 3
  .line 50
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    sput-object v0, Lcom/luck/picture/lib/immersive/RomUtils;->romType:Ljava/lang/Integer;
  .line 51
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
  :L3
    const/4 v0, 4
  .line 54
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    sput-object v0, Lcom/luck/picture/lib/immersive/RomUtils;->romType:Ljava/lang/Integer;
  .line 55
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method public static getMIUIVersionCode()I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  .line 101
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->getSystemProperty()Ljava/lang/String;
    move-result-object v0
  .line 103
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L3
  :L0
  .line 105
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ValueOf;->toInt(Ljava/lang/Object;)I
    move-result v0
  :L1
    return v0
  :L2
    move-exception v0
  .line 108
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    const/4 v0, 0
    return v0
.end method

.method private static getManufacturer()Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 165
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;
  .line 166
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L2
  .line 167
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 170
    const-string/jumbo v0, "unknown"
    return-object v0
.end method

.method private static getSystemProperty()Ljava/lang/String;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L12
  .catchall { :L0 .. :L1 } :L6
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L13
  .catchall { :L1 .. :L2 } :L5
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L10
  .catch Ljava/io/IOException; { :L14 .. :L15 } :L16
  .registers 4
    const/4 v0, 0
  :L0
  .line 125
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v1
    const-string v2, "getprop ro.miui.ui.version.code"
    invoke-virtual { v1, v2 }, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
    move-result-object v1
  .line 126
    new-instance v2, Ljava/io/BufferedReader;
    new-instance v3, Ljava/io/InputStreamReader;
    invoke-virtual { v1 }, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    invoke-direct { v3, v1 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    const/16 v1, 1024
    invoke-direct { v2, v3, v1 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
  :L1
  .line 127
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v1
  .line 128
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  :L2
  .line 134
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  :L3
    return-object v1
  :L4
    move-exception v0
  .line 136
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
    return-object v1
  :L5
    move-exception v0
    goto :L7
  :L6
    move-exception v1
    move-object v2, v0
    move-object v0, v1
  :L7
    if-eqz v2, :L11
  :L8
  .line 134
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  :L9
    goto :L11
  :L10
    move-exception v1
  .line 136
    invoke-virtual { v1 }, Ljava/io/IOException;->printStackTrace()V
  :L11
  .line 139
    throw v0
  :L12
    move-object v2, v0
  :L13
    if-eqz v2, :L17
  :L14
  .line 134
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  :L15
    goto :L17
  :L16
    move-exception v1
  .line 136
    invoke-virtual { v1 }, Ljava/io/IOException;->printStackTrace()V
  :L17
    return-object v0
.end method

.method private static isAndroid5OrAbove()Z
  .registers 1
    const/4 v0, 1
    return v0
.end method

.method private static isFlymeV4OrAbove()Z
  .registers 2
  .line 61
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->getFlymeVersion()I
    move-result v0
    const/4 v1, 4
    if-lt v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method private static isMIUIV6OrAbove()Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  .line 85
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->getSystemProperty()Ljava/lang/String;
    move-result-object v0
  .line 86
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L3
  :L0
  .line 88
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ValueOf;->toInt(Ljava/lang/Object;)I
    move-result v0
  :L1
    const/4 v1, 4
    if-lt v0, v1, :L3
    const/4 v0, 1
    return v0
  :L2
    move-exception v0
  .line 93
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    const/4 v0, 0
    return v0
.end method

.method private static varargs isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
  .registers 8
  .line 155
    array-length v0, p2
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L3
    aget-object v3, p2, v2
  .line 156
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
  .registers 3
  .line 149
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->getBrand()Ljava/lang/String;
    move-result-object v0
  .line 150
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->getManufacturer()Ljava/lang/String;
    move-result-object v1
  .line 151
    sget-object v2, Lcom/luck/picture/lib/immersive/RomUtils;->ROM_SAMSUNG:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/luck/picture/lib/immersive/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public static stringToInt(Ljava/lang/String;)I
  .registers 2
  .line 190
    const-string v0, "^[-\\+]?[\\d]+$"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
  .line 191
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/ValueOf;->toInt(Ljava/lang/Object;)I
    move-result p0
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method
