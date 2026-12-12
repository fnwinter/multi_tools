.class public final Lcom/google/gson/internal/JavaVersion;
.super Ljava/lang/Object;
.source "JavaVersion.java"

.field private final static majorJavaVersion:I

.method static constructor <clinit>()V
  .registers 1
  .line 26
    invoke-static { }, Lcom/google/gson/internal/JavaVersion;->determineMajorJavaVersion()I
    move-result v0
    sput v0, Lcom/google/gson/internal/JavaVersion;->majorJavaVersion:I
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 96
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static determineMajorJavaVersion()I
  .registers 1
  .line 29
    const-string v0, "java.version"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 30
    invoke-static { v0 }, Lcom/google/gson/internal/JavaVersion;->parseMajorJavaVersion(Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private static extractBeginningInt(Ljava/lang/String;)I
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L3 } :L4
  .registers 5
  :L0
  .line 62
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v1, 0
  :L1
  .line 63
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    if-ge v1, v2, :L2
  .line 64
    invoke-virtual { p0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v2
  .line 65
    invoke-static { v2 }, Ljava/lang/Character;->isDigit(C)Z
    move-result v3
    if-eqz v3, :L2
  .line 66
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
  .line 71
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
  :L3
    return p0
  :L4
    const/4 p0, -1
    return p0
.end method

.method public static getMajorJavaVersion()I
  .registers 1
  .line 83
    sget v0, Lcom/google/gson/internal/JavaVersion;->majorJavaVersion:I
    return v0
.end method

.method public static isJava9OrLater()Z
  .registers 2
  .line 93
    sget v0, Lcom/google/gson/internal/JavaVersion;->majorJavaVersion:I
    const/16 v1, 9
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private static parseDotted(Ljava/lang/String;)I
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L1 } :L3
  .registers 4
  :L0
  .line 48
    const-string v0, "[._]"
    const/4 v1, 3
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;
    move-result-object p0
    const/4 v0, 0
  .line 49
    aget-object v0, p0, v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L2
  .line 50
    array-length v2, p0
    if-le v2, v1, :L2
  .line 51
    aget-object p0, p0, v1
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
  :L1
    return p0
  :L2
    return v0
  :L3
    const/4 p0, -1
    return p0
.end method

.method static parseMajorJavaVersion(Ljava/lang/String;)I
  .registers 3
  .line 35
    invoke-static { p0 }, Lcom/google/gson/internal/JavaVersion;->parseDotted(Ljava/lang/String;)I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L0
  .line 37
    invoke-static { p0 }, Lcom/google/gson/internal/JavaVersion;->extractBeginningInt(Ljava/lang/String;)I
    move-result v0
  :L0
    if-ne v0, v1, :L1
    const/4 p0, 6
    return p0
  :L1
    return v0
.end method
