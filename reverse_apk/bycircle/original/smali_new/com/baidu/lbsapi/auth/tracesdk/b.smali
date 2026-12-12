.class public final Lcom/baidu/lbsapi/auth/tracesdk/b;
.super Ljava/lang/Object;

.field private final static a:[B

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 64
    new-array v0, v0, [B
    fill-array-data v0, :L0
    sput-object v0, Lcom/baidu/lbsapi/auth/tracesdk/b;->a:[B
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

.method public static a([BLjava/lang/String;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/UnsupportedEncodingException;
    }
  .end annotation
  .registers 14
    array-length v0, p0
    const/4 v1, 2
    shl-int/2addr v0, v1
    div-int/lit8 v0, v0, 3
    div-int/lit8 v2, v0, 76
    add-int/lit8 v2, v2, 3
    add-int/2addr v0, v2
    new-array v0, v0, [B
    array-length v2, p0
    array-length v3, p0
    rem-int/lit8 v3, v3, 3
    sub-int/2addr v2, v3
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L0
    if-ge v4, v2, :L1
    add-int/lit8 v6, v5, 1
    sget-object v7, Lcom/baidu/lbsapi/auth/tracesdk/b;->a:[B
    aget-byte v8, p0, v4
    and-int/lit16 v8, v8, 255
    shr-int/2addr v8, v1
    aget-byte v8, v7, v8
    aput-byte v8, v0, v5
    add-int/lit8 v8, v5, 2
    aget-byte v9, p0, v4
    and-int/lit8 v9, v9, 3
    shl-int/lit8 v9, v9, 4
    add-int/lit8 v10, v4, 1
    aget-byte v11, p0, v10
    and-int/lit16 v11, v11, 255
    shr-int/lit8 v11, v11, 4
    or-int/2addr v9, v11
    aget-byte v9, v7, v9
    aput-byte v9, v0, v6
    add-int/lit8 v6, v5, 3
    aget-byte v9, p0, v10
    and-int/lit8 v9, v9, 15
    shl-int/2addr v9, v1
    add-int/lit8 v10, v4, 2
    aget-byte v11, p0, v10
    and-int/lit16 v11, v11, 255
    shr-int/lit8 v11, v11, 6
    or-int/2addr v9, v11
    aget-byte v9, v7, v9
    aput-byte v9, v0, v8
    add-int/lit8 v5, v5, 4
    aget-byte v8, p0, v10
    and-int/lit8 v8, v8, 63
    aget-byte v7, v7, v8
    aput-byte v7, v0, v6
    add-int/lit8 v4, v4, 3
    goto :L0
  :L1
    array-length v4, p0
    rem-int/lit8 v4, v4, 3
    const/16 v6, 61
    const/4 v7, 1
    if-eq v4, v7, :L3
    if-eq v4, v1, :L2
    goto :L4
  :L2
    add-int/lit8 v4, v5, 1
    sget-object v8, Lcom/baidu/lbsapi/auth/tracesdk/b;->a:[B
    aget-byte v9, p0, v2
    and-int/lit16 v9, v9, 255
    shr-int/2addr v9, v1
    aget-byte v9, v8, v9
    aput-byte v9, v0, v5
    add-int/lit8 v9, v5, 2
    aget-byte v10, p0, v2
    and-int/lit8 v10, v10, 3
    shl-int/lit8 v10, v10, 4
    add-int/2addr v2, v7
    aget-byte v7, p0, v2
    and-int/lit16 v7, v7, 255
    shr-int/lit8 v7, v7, 4
    or-int/2addr v7, v10
    aget-byte v7, v8, v7
    aput-byte v7, v0, v4
    add-int/lit8 v4, v5, 3
    aget-byte p0, p0, v2
    and-int/lit8 p0, p0, 15
    shl-int/2addr p0, v1
    aget-byte p0, v8, p0
    aput-byte p0, v0, v9
    add-int/lit8 v5, v5, 4
    aput-byte v6, v0, v4
    goto :L4
  :L3
    add-int/lit8 v4, v5, 1
    sget-object v7, Lcom/baidu/lbsapi/auth/tracesdk/b;->a:[B
    aget-byte v8, p0, v2
    and-int/lit16 v8, v8, 255
    shr-int/lit8 v1, v8, 2
    aget-byte v1, v7, v1
    aput-byte v1, v0, v5
    add-int/lit8 v1, v5, 2
    aget-byte p0, p0, v2
    and-int/lit8 p0, p0, 3
    shl-int/lit8 p0, p0, 4
    aget-byte p0, v7, p0
    aput-byte p0, v0, v4
    add-int/lit8 p0, v5, 3
    aput-byte v6, v0, v1
    add-int/lit8 v5, v5, 4
    aput-byte v6, v0, p0
  :L4
    new-instance p0, Ljava/lang/String;
    invoke-direct { p0, v0, v3, v5, p1 }, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    return-object p0
.end method
