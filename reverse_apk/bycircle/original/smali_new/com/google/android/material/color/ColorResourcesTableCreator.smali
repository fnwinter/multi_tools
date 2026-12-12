.class final Lcom/google/android/material/color/ColorResourcesTableCreator;
.super Ljava/lang/Object;
.source "ColorResourcesTableCreator.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;,
    Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;,
    Lcom/google/android/material/color/ColorResourcesTableCreator$ResTable;,
    Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;,
    Lcom/google/android/material/color/ColorResourcesTableCreator$TypeChunk;,
    Lcom/google/android/material/color/ColorResourcesTableCreator$TypeSpecChunk;,
    Lcom/google/android/material/color/ColorResourcesTableCreator$PackageChunk;,
    Lcom/google/android/material/color/ColorResourcesTableCreator$StringStyledSpan;,
    Lcom/google/android/material/color/ColorResourcesTableCreator$StringPoolChunk;,
    Lcom/google/android/material/color/ColorResourcesTableCreator$ResChunkHeader;
  }
.end annotation

.field private final static ANDROID_PACKAGE_ID:B = 1t

.field private final static ANDROID_PACKAGE_INFO:Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;

.field private final static APPLICATION_PACKAGE_ID:B = 127t

.field private final static COLOR_RESOURCE_COMPARATOR:Ljava/util/Comparator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Comparator<",
      "Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;",
      ">;"
    }
  .end annotation
.end field

.field private final static HEADER_TYPE_PACKAGE:S = 512S

.field private final static HEADER_TYPE_RES_TABLE:S = 2S

.field private final static HEADER_TYPE_STRING_POOL:S = 1S

.field private final static HEADER_TYPE_TYPE:S = 513S

.field private final static HEADER_TYPE_TYPE_SPEC:S = 514S

.field private final static RESOURCE_TYPE_NAME_COLOR:Ljava/lang/String; = "color"

.field private static typeIdColor:B

.method static constructor <clinit>()V
  .registers 3
  .line 57
    new-instance v0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;
    const/4 v1, 1
    const-string v2, "android"
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;-><init>(ILjava/lang/String;)V
    sput-object v0, Lcom/google/android/material/color/ColorResourcesTableCreator;->ANDROID_PACKAGE_INFO:Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;
  .line 60
    new-instance v0, Lcom/google/android/material/color/ColorResourcesTableCreator$1;
    invoke-direct { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$1;-><init>()V
    sput-object v0, Lcom/google/android/material/color/ColorResourcesTableCreator;->COLOR_RESOURCE_COMPARATOR:Ljava/util/Comparator;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$1200(C)[B
  .registers 1
  .line 41
    invoke-static { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->charToByteArray(C)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$1300()B
  .registers 1
  .line 41
    sget-byte v0, Lcom/google/android/material/color/ColorResourcesTableCreator;->typeIdColor:B
    return v0
.end method

.method static synthetic access$400()Ljava/util/Comparator;
  .registers 1
  .line 41
    sget-object v0, Lcom/google/android/material/color/ColorResourcesTableCreator;->COLOR_RESOURCE_COMPARATOR:Ljava/util/Comparator;
    return-object v0
.end method

.method static synthetic access$500(I)[B
  .registers 1
  .line 41
    invoke-static { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->intToByteArray(I)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$600(S)[B
  .registers 1
  .line 41
    invoke-static { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->shortToByteArray(S)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$800(Ljava/lang/String;)[B
  .registers 1
  .line 41
    invoke-static { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->stringToByteArrayUtf8(Ljava/lang/String;)[B
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$900(Ljava/lang/String;)[B
  .registers 1
  .line 41
    invoke-static { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->stringToByteArray(Ljava/lang/String;)[B
    move-result-object p0
    return-object p0
.end method

.method private static charToByteArray(C)[B
  .registers 4
    and-int/lit16 v0, p0, 255
    int-to-byte v0, v0
    shr-int/lit8 p0, p0, 8
    and-int/lit16 p0, p0, 255
    int-to-byte p0, p0
    const/4 v1, 2
  .line 604
    new-array v1, v1, [B
    const/4 v2, 0
    aput-byte v0, v1, v2
    const/4 v0, 1
    aput-byte p0, v1, v0
    return-object v1
.end method

.method private static varargs concat([[B)[B
  .registers 8
  .line 655
    array-length v0, p0
    const/4 v1, 0
    move v2, v1
    move v3, v2
  :L0
    if-ge v2, v0, :L1
    aget-object v4, p0, v2
  .line 656
    array-length v4, v4
    add-int/2addr v3, v4
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 658
    new-array v0, v3, [B
  .line 660
    array-length v2, p0
    move v3, v1
    move v4, v3
  :L2
    if-ge v3, v2, :L3
    aget-object v5, p0, v3
  .line 661
    array-length v6, v5
    invoke-static { v5, v1, v0, v4, v6 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 662
    array-length v5, v5
    add-int/2addr v4, v5
    add-int/lit8 v3, v3, 1
    goto :L2
  :L3
    return-object v0
.end method

.method static create(Landroid/content/Context;Ljava/util/Map;)[B
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;)[B"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 10
  .line 69
    invoke-interface { p1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->isEmpty()Z
    move-result v0
    if-nez v0, :L8
  .line 72
    new-instance v0, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;
  .line 73
    invoke-virtual { p0 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const/16 v2, 127
    invoke-direct { v0, v2, v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;-><init>(ILjava/lang/String;)V
  .line 75
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 77
    invoke-interface { p1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
    const/4 v3, 0
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L6
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
  .line 78
    new-instance v4, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;
  .line 80
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Integer;
    invoke-virtual { v5 }, Ljava/lang/Integer;->intValue()I
    move-result v5
  .line 81
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v6
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/Integer;
    invoke-virtual { v7 }, Ljava/lang/Integer;->intValue()I
    move-result v7
    invoke-virtual { v6, v7 }, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    move-result-object v6
  .line 82
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/Integer;
    invoke-virtual { v7 }, Ljava/lang/Integer;->intValue()I
    move-result v7
    invoke-direct { v4, v5, v6, v7 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;-><init>(ILjava/lang/String;I)V
  .line 84
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v5
  .line 85
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    invoke-virtual { v5, v3 }, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;
    move-result-object v3
    const-string v5, "color"
  .line 86
    invoke-virtual { v3, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L5
  .line 94
    invoke-static { v4 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;->access$300(Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;)B
    move-result v3
    const/4 v5, 1
    if-ne v3, v5, :L1
  .line 95
    sget-object v3, Lcom/google/android/material/color/ColorResourcesTableCreator;->ANDROID_PACKAGE_INFO:Lcom/google/android/material/color/ColorResourcesTableCreator$PackageInfo;
    goto :L2
  :L1
  .line 96
    invoke-static { v4 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;->access$300(Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;)B
    move-result v3
    if-ne v3, v2, :L4
    move-object v3, v0
  :L2
  .line 102
    invoke-interface { v1, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :L3
  .line 103
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
    invoke-interface { v1, v3, v5 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
  .line 105
    invoke-interface { v1, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
    invoke-interface { v3, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move-object v3, v4
    goto :L0
  :L4
  .line 99
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "Not supported with unknown package id: "
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 100
    invoke-static { v4 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;->access$300(Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;)B
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L5
  .line 87
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "Non color resource found: name="
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 89
    invoke-static { v4 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;->access$100(Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ", typeId="
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 91
    invoke-static { v4 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;->access$200(Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;)B
    move-result v0
    and-int/lit16 v0, v0, 255
    invoke-static { v0 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L6
  .line 110
    invoke-static { v3 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;->access$200(Lcom/google/android/material/color/ColorResourcesTableCreator$ColorResource;)B
    move-result p0
    sput-byte p0, Lcom/google/android/material/color/ColorResourcesTableCreator;->typeIdColor:B
    if-eqz p0, :L7
  .line 114
    new-instance p0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { p0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 115
    new-instance p1, Lcom/google/android/material/color/ColorResourcesTableCreator$ResTable;
    invoke-direct { p1, v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ResTable;-><init>(Ljava/util/Map;)V
    invoke-virtual { p1, p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator$ResTable;->writeTo(Ljava/io/ByteArrayOutputStream;)V
  .line 116
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
    return-object p0
  :L7
  .line 112
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "No color resources found for harmonization."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L8
  .line 70
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "No color resources provided for harmonization."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static encodeLengthUtf8(S)[B
  .registers 6
    const/4 v0, 0
    const/4 v1, 1
    const/16 v2, 127
    if-le p0, v2, :L0
    const/4 v3, 2
  .line 649
    new-array v3, v3, [B
    shr-int/lit8 v4, p0, 8
    and-int/2addr v2, v4
    or-int/lit16 v2, v2, 128
    int-to-byte v2, v2
    aput-byte v2, v3, v0
    and-int/lit16 p0, p0, 255
    int-to-byte p0, p0
    aput-byte p0, v3, v1
    return-object v3
  :L0
  .line 650
    new-array v1, v1, [B
    and-int/lit16 p0, p0, 255
    int-to-byte p0, p0
    aput-byte p0, v1, v0
    return-object v1
.end method

.method private static intToByteArray(I)[B
  .registers 6
    and-int/lit16 v0, p0, 255
    int-to-byte v0, v0
    shr-int/lit8 v1, p0, 8
    and-int/lit16 v1, v1, 255
    int-to-byte v1, v1
    shr-int/lit8 v2, p0, 16
    and-int/lit16 v2, v2, 255
    int-to-byte v2, v2
    shr-int/lit8 p0, p0, 24
    and-int/lit16 p0, p0, 255
    int-to-byte p0, p0
    const/4 v3, 4
  .line 610
    new-array v3, v3, [B
    const/4 v4, 0
    aput-byte v0, v3, v4
    const/4 v0, 1
    aput-byte v1, v3, v0
    const/4 v0, 2
    aput-byte v2, v3, v0
    const/4 v0, 3
    aput-byte p0, v3, v0
    return-object v3
.end method

.method private static shortToByteArray(S)[B
  .registers 4
    and-int/lit16 v0, p0, 255
    int-to-byte v0, v0
    shr-int/lit8 p0, p0, 8
    and-int/lit16 p0, p0, 255
    int-to-byte p0, p0
    const/4 v1, 2
  .line 598
    new-array v1, v1, [B
    const/4 v2, 0
    aput-byte v0, v1, v2
    const/4 v0, 1
    aput-byte p0, v1, v0
    return-object v1
.end method

.method private static stringToByteArray(Ljava/lang/String;)[B
  .registers 10
  .line 619
    invoke-virtual { p0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object p0
  .line 620
    array-length v0, p0
    mul-int/lit8 v0, v0, 2
    add-int/lit8 v1, v0, 4
    new-array v1, v1, [B
  .line 621
    array-length v2, p0
    int-to-short v2, v2
    invoke-static { v2 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->shortToByteArray(S)[B
    move-result-object v2
    const/4 v3, 0
  .line 622
    aget-byte v4, v2, v3
    aput-byte v4, v1, v3
    const/4 v4, 1
  .line 623
    aget-byte v2, v2, v4
    aput-byte v2, v1, v4
    move v2, v3
  :L0
  .line 624
    array-length v5, p0
    if-ge v2, v5, :L1
  .line 625
    aget-char v5, p0, v2
    invoke-static { v5 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->charToByteArray(C)[B
    move-result-object v5
    mul-int/lit8 v6, v2, 2
    add-int/lit8 v7, v6, 2
  .line 626
    aget-byte v8, v5, v3
    aput-byte v8, v1, v7
    add-int/lit8 v6, v6, 3
  .line 627
    aget-byte v5, v5, v4
    aput-byte v5, v1, v6
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    add-int/lit8 p0, v0, 2
  .line 629
    aput-byte v3, v1, p0
    add-int/lit8 v0, v0, 3
  .line 630
    aput-byte v3, v1, v0
    return-object v1
.end method

.method private static stringToByteArrayUtf8(Ljava/lang/String;)[B
  .registers 5
  .line 635
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v0
  .line 636
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result p0
    int-to-short p0, p0
    invoke-static { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->encodeLengthUtf8(S)[B
    move-result-object p0
  .line 637
    array-length v1, v0
    int-to-short v1, v1
    invoke-static { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->encodeLengthUtf8(S)[B
    move-result-object v1
    const/4 v2, 1
  .line 639
    new-array v2, v2, [B
    const/4 v3, 0
    aput-byte v3, v2, v3
    filled-new-array { p0, v1, v0, v2 }, [[B
    move-result-object p0
    invoke-static { p0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->concat([[B)[B
    move-result-object p0
    return-object p0
.end method
