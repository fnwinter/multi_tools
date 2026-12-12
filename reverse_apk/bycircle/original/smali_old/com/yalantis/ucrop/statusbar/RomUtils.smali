.class public Lcom/yalantis/ucrop/statusbar/RomUtils;
.super Ljava/lang/Object;
.source "RomUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/yalantis/ucrop/statusbar/RomUtils$AvailableRomType;
  }
.end annotation

.field private final static ROM_SAMSUNG:[Ljava/lang/String;

.field private final static UNKNOWN:Ljava/lang/String; = "unknown"

.field private static romType:Ljava/lang/Integer;

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 1
  .line 19
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "samsung"
    aput-object v2, v0, v1
    sput-object v0, Lcom/yalantis/ucrop/statusbar/RomUtils;->ROM_SAMSUNG:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static getBrand()Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 173
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;
  .line 174
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L2
  .line 175
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 178
    const-string v0, "unknown"
    return-object v0
.end method

.method public static getFlymeVersion()I
  .registers 4
  .line 66
    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;
  .line 67
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    const/4 v2, 0
    if-nez v1, :L0
    const-string v1, "Flyme"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :L0
  .line 68
    const-string v3, ""
    invoke-virtual { v0, v1, v3 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 69
    const-string v1, "OS"
    invoke-virtual { v0, v1, v3 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 70
    const-string v1, " "
    invoke-virtual { v0, v1, v3 }, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 1
  .line 73
    invoke-virtual { v0, v2, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
  .line 75
    invoke-static { v0 }, Lcom/yalantis/ucrop/statusbar/RomUtils;->stringToInt(Ljava/lang/String;)I
    move-result v0
    return v0
  :L0
    return v2
.end method

.method public static getLightStatausBarAvailableRomType()I
  .registers 1
  .line 33
    sget-object v0, Lcom/yalantis/ucrop/statusbar/RomUtils;->romType:Ljava/lang/Integer;
    if-eqz v0, :L0
  .line 34
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
  :L0
  .line 37
    invoke-static { }, Lcom/yalantis/ucrop/statusbar/RomUtils;->isMIUIV6OrAbove()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
  .line 38
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    sput-object v0, Lcom/yalantis/ucrop/statusbar/RomUtils;->romType:Ljava/lang/Integer;
  .line 39
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
  :L1
  .line 42
    invoke-static { }, Lcom/yalantis/ucrop/statusbar/RomUtils;->isFlymeV4OrAbove()Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 2
  .line 43
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    sput-object v0, Lcom/yalantis/ucrop/statusbar/RomUtils;->romType:Ljava/lang/Integer;
  .line 44
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
  :L2
  .line 47
    invoke-static { }, Lcom/yalantis/ucrop/statusbar/RomUtils;->isAndroid5OrAbove()Z
    move-result v0
    if-eqz v0, :L3
    const/4 v0, 3
  .line 48
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    sput-object v0, Lcom/yalantis/ucrop/statusbar/RomUtils;->romType:Ljava/lang/Integer;
  .line 49
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
  :L3
    const/4 v0, 4
  .line 52
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    sput-object v0, Lcom/yalantis/ucrop/statusbar/RomUtils;->romType:Ljava/lang/Integer;
  .line 53
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    return v0
.end method

.method public static getMIUIVersionCode()I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  .line 99
    invoke-static { }, Lcom/yalantis/ucrop/statusbar/RomUtils;->getSystemProperty()Ljava/lang/String;
    move-result-object v0
  .line 101
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L3
  :L0
  .line 103
    invoke-static { v0 }, Lcom/yalantis/ucrop/statusbar/RomUtils;->toInt(Ljava/lang/Object;)I
    move-result v0
  :L1
    return v0
  :L2
    move-exception v0
  .line 106
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    const/4 v0, 0
    return v0
.end method

.method private static getManufacturer()Ljava/lang/String;
  .catchall { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 163
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;
  .line 164
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L2
  .line 165
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 168
    const-string v0, "unknown"
    return-object v0
.end method

.method private static getSystemProperty()Ljava/lang/String;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L13
  .catchall { :L0 .. :L1 } :L7
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L14
  .catchall { :L1 .. :L2 } :L6
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .catch Ljava/io/IOException; { :L9 .. :L10 } :L11
  .catch Ljava/io/IOException; { :L15 .. :L16 } :L17
  .registers 4
    const/4 v0, 0
  :L0
  .line 123
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v1
    const-string v2, "getprop ro.miui.ui.version.code"
    invoke-virtual { v1, v2 }, Ljava/lang/Runtime;->exec(Ljava/lang/String;)Ljava/lang/Process;
    move-result-object v1
  .line 124
    new-instance v2, Ljava/io/BufferedReader;
    new-instance v3, Ljava/io/InputStreamReader;
    invoke-virtual { v1 }, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    invoke-direct { v3, v1 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    const/16 v1, 1024
    invoke-direct { v2, v3, v1 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
  :L1
  .line 125
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v1
  .line 126
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  :L2
  .line 132
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  :L3
    goto :L5
  :L4
    move-exception v0
  .line 134
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L5
    return-object v1
  :L6
    move-exception v0
    goto :L8
  :L7
    move-exception v1
    move-object v2, v0
    move-object v0, v1
  :L8
    if-eqz v2, :L12
  :L9
  .line 132
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  :L10
    goto :L12
  :L11
    move-exception v1
  .line 134
    invoke-virtual { v1 }, Ljava/io/IOException;->printStackTrace()V
  :L12
  .line 137
    throw v0
  :L13
    move-object v2, v0
  :L14
    if-eqz v2, :L18
  :L15
  .line 132
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  :L16
    goto :L18
  :L17
    move-exception v1
  .line 134
    invoke-virtual { v1 }, Ljava/io/IOException;->printStackTrace()V
  :L18
    return-object v0
.end method

.method private static isAndroid5OrAbove()Z
  .registers 1
    const/4 v0, 1
    return v0
.end method

.method private static isFlymeV4OrAbove()Z
  .registers 2
  .line 59
    invoke-static { }, Lcom/yalantis/ucrop/statusbar/RomUtils;->getFlymeVersion()I
    move-result v0
    const/4 v1, 4
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private static isMIUIV6OrAbove()Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  .line 83
    invoke-static { }, Lcom/yalantis/ucrop/statusbar/RomUtils;->getSystemProperty()Ljava/lang/String;
    move-result-object v0
  .line 84
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L3
  :L0
  .line 86
    invoke-static { v0 }, Lcom/yalantis/ucrop/statusbar/RomUtils;->toInt(Ljava/lang/Object;)I
    move-result v0
  :L1
    const/4 v1, 4
    if-lt v0, v1, :L3
    const/4 v0, 1
    return v0
  :L2
    move-exception v0
  .line 91
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    const/4 v0, 0
    return v0
.end method

.method private static varargs isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
  .registers 8
  .line 153
    array-length v0, p2
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L3
    aget-object v3, p2, v2
  .line 154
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
  .line 147
    invoke-static { }, Lcom/yalantis/ucrop/statusbar/RomUtils;->getBrand()Ljava/lang/String;
    move-result-object v0
  .line 148
    invoke-static { }, Lcom/yalantis/ucrop/statusbar/RomUtils;->getManufacturer()Ljava/lang/String;
    move-result-object v1
  .line 149
    sget-object v2, Lcom/yalantis/ucrop/statusbar/RomUtils;->ROM_SAMSUNG:[Ljava/lang/String;
    invoke-static { v0, v1, v2 }, Lcom/yalantis/ucrop/statusbar/RomUtils;->isRightRom(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public static stringToInt(Ljava/lang/String;)I
  .registers 2
  .line 188
    const-string v0, "^[-\\+]?[\\d]+$"
    invoke-static { v0 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v0
  .line 189
    invoke-virtual { v0, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/regex/Matcher;->matches()Z
    move-result v0
    if-eqz v0, :L0
    invoke-static { p0 }, Lcom/yalantis/ucrop/statusbar/RomUtils;->toInt(Ljava/lang/Object;)I
    move-result p0
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static toInt(Ljava/lang/Object;)I
  .registers 2
    const/4 v0, 0
  .line 194
    invoke-static { p0, v0 }, Lcom/yalantis/ucrop/statusbar/RomUtils;->toInt(Ljava/lang/Object;I)I
    move-result p0
    return p0
.end method

.method public static toInt(Ljava/lang/Object;I)I
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L3
  .registers 4
  .line 198
    const-string v0, "."
    if-nez p0, :L0
    return p1
  :L0
  .line 203
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
  .line 204
    invoke-virtual { p0, v0 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L1
  .line 205
    invoke-virtual { p0, v0 }, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I
    move-result v0
    const/4 v1, 0
    invoke-virtual { p0, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
    goto :L2
  :L1
  .line 207
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
  :L2
    move p1, p0
  :L3
    return p1
.end method
