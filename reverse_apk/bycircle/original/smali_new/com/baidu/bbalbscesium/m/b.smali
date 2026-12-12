.class public final Lcom/baidu/bbalbscesium/m/b;
.super Ljava/lang/Object;
.source ""

.field private final static a:[B

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 64
    new-array v0, v0, [B
    fill-array-data v0, :L0
    sput-object v0, Lcom/baidu/bbalbscesium/m/b;->a:[B
    return-void
  :L0
  .array-data 1
    65t
    66t
    67t
    68t
    69t
    70t
    71t
    72t
    73t
    74t
    75t
    76t
    77t
    78t
    79t
    80t
    81t
    82t
    83t
    84t
    85t
    86t
    87t
    88t
    89t
    90t
    97t
    98t
    99t
    100t
    101t
    102t
    103t
    104t
    105t
    106t
    107t
    108t
    109t
    110t
    111t
    112t
    113t
    114t
    115t
    116t
    117t
    118t
    119t
    120t
    121t
    122t
    48t
    49t
    50t
    51t
    52t
    53t
    54t
    55t
    56t
    57t
    43t
    47t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a([BLjava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/UnsupportedEncodingException;
    }
  .end annotation
  .registers 15
    array-length v0, p0
    mul-int/lit8 v0, v0, 4
    div-int/lit8 v0, v0, 3
    div-int/lit8 v1, v0, 76
    add-int/lit8 v1, v1, 3
    add-int/2addr v0, v1
    new-array v0, v0, [B
    array-length v1, p0
    array-length v2, p0
    rem-int/lit8 v2, v2, 3
    sub-int/2addr v1, v2
    const/4 v2, 0
    move v3, v2
    move v4, v3
    move v5, v4
  :L0
    const/4 v6, 2
    if-ge v3, v1, :L3
    add-int/lit8 v7, v4, 1
    sget-object v8, Lcom/baidu/bbalbscesium/m/b;->a:[B
    aget-byte v9, p0, v3
    and-int/lit16 v9, v9, 255
    shr-int/2addr v9, v6
    aget-byte v9, v8, v9
    aput-byte v9, v0, v4
    add-int/lit8 v9, v4, 2
    aget-byte v10, p0, v3
    and-int/lit8 v10, v10, 3
    shl-int/lit8 v10, v10, 4
    add-int/lit8 v11, v3, 1
    aget-byte v12, p0, v11
    and-int/lit16 v12, v12, 255
    shr-int/lit8 v12, v12, 4
    or-int/2addr v10, v12
    aget-byte v10, v8, v10
    aput-byte v10, v0, v7
    add-int/lit8 v7, v4, 3
    aget-byte v10, p0, v11
    and-int/lit8 v10, v10, 15
    shl-int/lit8 v6, v10, 2
    add-int/lit8 v10, v3, 2
    aget-byte v11, p0, v10
    and-int/lit16 v11, v11, 255
    shr-int/lit8 v11, v11, 6
    or-int/2addr v6, v11
    aget-byte v6, v8, v6
    aput-byte v6, v0, v9
    add-int/lit8 v6, v4, 4
    aget-byte v9, p0, v10
    and-int/lit8 v9, v9, 63
    aget-byte v8, v8, v9
    aput-byte v8, v0, v7
    sub-int v7, v6, v5
    rem-int/lit8 v7, v7, 76
    if-nez v7, :L1
    if-eqz v6, :L1
    add-int/lit8 v4, v4, 5
    const/16 v7, 10
    aput-byte v7, v0, v6
    add-int/lit8 v5, v5, 1
    goto :L2
  :L1
    move v4, v6
  :L2
    add-int/lit8 v3, v3, 3
    goto :L0
  :L3
    array-length v3, p0
    rem-int/lit8 v3, v3, 3
    const/16 v5, 61
    const/4 v7, 1
    if-eq v3, v7, :L5
    if-eq v3, v6, :L4
    goto :L6
  :L4
    add-int/lit8 v3, v4, 1
    sget-object v8, Lcom/baidu/bbalbscesium/m/b;->a:[B
    aget-byte v9, p0, v1
    and-int/lit16 v9, v9, 255
    shr-int/2addr v9, v6
    aget-byte v9, v8, v9
    aput-byte v9, v0, v4
    add-int/lit8 v9, v4, 2
    aget-byte v10, p0, v1
    and-int/lit8 v10, v10, 3
    shl-int/lit8 v10, v10, 4
    add-int/2addr v1, v7
    aget-byte v7, p0, v1
    and-int/lit16 v7, v7, 255
    shr-int/lit8 v7, v7, 4
    or-int/2addr v7, v10
    aget-byte v7, v8, v7
    aput-byte v7, v0, v3
    add-int/lit8 v3, v4, 3
    aget-byte p0, p0, v1
    and-int/lit8 p0, p0, 15
    shl-int/2addr p0, v6
    aget-byte p0, v8, p0
    aput-byte p0, v0, v9
    add-int/lit8 v4, v4, 4
    aput-byte v5, v0, v3
    goto :L6
  :L5
    add-int/lit8 v3, v4, 1
    sget-object v7, Lcom/baidu/bbalbscesium/m/b;->a:[B
    aget-byte v8, p0, v1
    and-int/lit16 v8, v8, 255
    shr-int/lit8 v6, v8, 2
    aget-byte v6, v7, v6
    aput-byte v6, v0, v4
    add-int/lit8 v6, v4, 2
    aget-byte p0, p0, v1
    and-int/lit8 p0, p0, 3
    shl-int/lit8 p0, p0, 4
    aget-byte p0, v7, p0
    aput-byte p0, v0, v3
    add-int/lit8 p0, v4, 3
    aput-byte v5, v0, v6
    add-int/lit8 v4, v4, 4
    aput-byte v5, v0, p0
  :L6
    new-instance p0, Ljava/lang/String;
    invoke-direct { p0, v0, v2, v4, p1 }, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    return-object p0
.end method

.method public static a([B)[B
  .registers 2
    array-length v0, p0
    invoke-static { p0, v0 }, Lcom/baidu/bbalbscesium/m/b;->a([BI)[B
    move-result-object p0
    return-object p0
.end method

.method public static a([BI)[B
  .registers 18
    div-int/lit8 v0, p1, 4
    const/4 v1, 3
    mul-int/2addr v0, v1
    const/4 v2, 0
    if-nez v0, :L0
    new-array v0, v2, [B
    return-object v0
  :L0
    new-array v0, v0, [B
    move/from16 v3, p1
    move v4, v2
  :L1
    add-int/lit8 v5, v3, -1
    aget-byte v5, p0, v5
    const/16 v6, 10
    if-eq v5, v6, :L17
    const/16 v7, 13
    if-eq v5, v7, :L17
    const/16 v8, 32
    if-eq v5, v8, :L17
    const/16 v9, 9
    if-ne v5, v9, :L2
    goto/16 :L17
  :L2
    const/16 v10, 61
    if-ne v5, v10, :L3
    add-int/lit8 v4, v4, 1
    goto/16 :L17
  :L3
    move v5, v2
    move v10, v5
    move v11, v10
    move v12, v11
  :L4
    const v13, 65280
    const/high16 v14, 255
    if-ge v5, v3, :L14
    aget-byte v15, p0, v5
    if-eq v15, v6, :L13
    if-eq v15, v7, :L13
    if-eq v15, v8, :L13
    if-ne v15, v9, :L5
    goto :L13
  :L5
    const/16 v6, 65
    if-lt v15, v6, :L6
    const/16 v6, 90
    if-gt v15, v6, :L6
    add-int/lit8 v15, v15, -65
    goto :L10
  :L6
    const/16 v6, 97
    if-lt v15, v6, :L7
    const/16 v6, 122
    if-gt v15, v6, :L7
    add-int/lit8 v15, v15, -71
    goto :L10
  :L7
    const/16 v6, 48
    if-lt v15, v6, :L8
    const/16 v6, 57
    if-gt v15, v6, :L8
    add-int/lit8 v15, v15, 4
    goto :L10
  :L8
    const/16 v6, 43
    if-ne v15, v6, :L9
    const/16 v15, 62
    goto :L10
  :L9
    const/16 v6, 47
    if-ne v15, v6, :L12
    const/16 v15, 63
  :L10
    shl-int/lit8 v6, v11, 6
    int-to-byte v11, v15
    or-int/2addr v11, v6
    rem-int/lit8 v6, v12, 4
    if-ne v6, v1, :L11
    add-int/lit8 v6, v10, 1
    and-int/2addr v14, v11
    shr-int/lit8 v14, v14, 16
    int-to-byte v14, v14
    aput-byte v14, v0, v10
    add-int/lit8 v14, v10, 2
    and-int/2addr v13, v11
    shr-int/lit8 v13, v13, 8
    int-to-byte v13, v13
    aput-byte v13, v0, v6
    add-int/lit8 v10, v10, 3
    and-int/lit16 v6, v11, 255
    int-to-byte v6, v6
    aput-byte v6, v0, v14
  :L11
    add-int/lit8 v12, v12, 1
    goto :L13
  :L12
    const/4 v0, 0
    return-object v0
  :L13
    add-int/lit8 v5, v5, 1
    const/16 v6, 10
    goto :L4
  :L14
    if-lez v4, :L16
    mul-int/lit8 v1, v4, 6
    shl-int v1, v11, v1
    add-int/lit8 v3, v10, 1
    and-int v5, v1, v14
    shr-int/lit8 v5, v5, 16
    int-to-byte v5, v5
    aput-byte v5, v0, v10
    const/4 v5, 1
    if-ne v4, v5, :L15
    add-int/lit8 v10, v10, 2
    and-int/2addr v1, v13
    shr-int/lit8 v1, v1, 8
    int-to-byte v1, v1
    aput-byte v1, v0, v3
    goto :L16
  :L15
    move v10, v3
  :L16
    new-array v1, v10, [B
    invoke-static { v0, v2, v1, v2, v10 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v1
  :L17
    add-int/lit8 v3, v3, -1
    goto/16 :L1
.end method
