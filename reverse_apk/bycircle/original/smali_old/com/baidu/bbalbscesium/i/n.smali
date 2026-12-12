.class Lcom/baidu/bbalbscesium/i/n;
.super Ljava/lang/Object;
.source ""

.field private final static g:I = 16

.field private final static h:I = 13

.field private final static i:I = -1640531535

.field private final static j:I = -2048144777

.field private final static k:I = -1028477379

.field private final static l:I = 668265263

.field private final static m:I = 374761393

.field private final a:[B

.field private final b:[I

.field private final c:[B

.field private final d:I

.field private e:I

.field private f:I

.method protected constructor <init>()V
  .registers 2
    const/4 v0, 0
    invoke-direct { p0, v0 }, Lcom/baidu/bbalbscesium/i/n;-><init>(I)V
    return-void
.end method

.method protected constructor <init>(I)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
    new-array v0, v0, [B
    iput-object v0, p0, Lcom/baidu/bbalbscesium/i/n;->a:[B
    const/4 v0, 4
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/baidu/bbalbscesium/i/n;->b:[I
    const/16 v0, 16
    new-array v0, v0, [B
    iput-object v0, p0, Lcom/baidu/bbalbscesium/i/n;->c:[B
    iput p1, p0, Lcom/baidu/bbalbscesium/i/n;->d:I
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/n;->b()V
    return-void
.end method

.method private static a([BI)I
  .registers 4
    const/4 v0, 4
    invoke-static { p0, p1, v0 }, Lcom/baidu/bbalbscesium/i/n;->b([BII)J
    move-result-wide p0
    const-wide v0, 4294967295L
    and-long/2addr p0, v0
    long-to-int p0, p0
    return p0
.end method

.method private static b([BII)J
  .registers 10
    const/16 v0, 8
    if-gt p2, v0, :L2
    const-wide/16 v0, 0
    const/4 v2, 0
  :L0
    if-ge v2, p2, :L1
    add-int v3, p1, v2
    aget-byte v3, p0, v3
    int-to-long v3, v3
    const-wide/16 v5, 255
    and-long/2addr v3, v5
    mul-int/lit8 v5, v2, 8
    shl-long/2addr v3, v5
    or-long/2addr v0, v3
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return-wide v0
  :L2
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "can't read more than eight bytes into a long value"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private b()V
  .registers 5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/n;->b:[I
    iget v1, p0, Lcom/baidu/bbalbscesium/i/n;->d:I
    const v2, 606290984
    add-int/2addr v2, v1
    const/4 v3, 0
    aput v2, v0, v3
    const v2, -2048144777
    add-int/2addr v2, v1
    const/4 v3, 1
    aput v2, v0, v3
    const/4 v2, 2
    aput v1, v0, v2
    const v2, -1640531535
    sub-int/2addr v1, v2
    const/4 v2, 3
    aput v1, v0, v2
    return-void
.end method

.method private b([BI)V
  .registers 15
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/n;->b:[I
    const/4 v1, 0
    aget v2, v0, v1
    const/4 v3, 1
    aget v4, v0, v3
    const/4 v5, 2
    aget v6, v0, v5
    const/4 v7, 3
    aget v0, v0, v7
    invoke-static { p1, p2 }, Lcom/baidu/bbalbscesium/i/n;->a([BI)I
    move-result v8
    const v9, -2048144777
    mul-int/2addr v8, v9
    add-int/2addr v2, v8
    const/16 v8, 13
    invoke-static { v2, v8 }, Ljava/lang/Integer;->rotateLeft(II)I
    move-result v2
    const v10, -1640531535
    mul-int/2addr v2, v10
    add-int/lit8 v11, p2, 4
    invoke-static { p1, v11 }, Lcom/baidu/bbalbscesium/i/n;->a([BI)I
    move-result v11
    mul-int/2addr v11, v9
    add-int/2addr v4, v11
    invoke-static { v4, v8 }, Ljava/lang/Integer;->rotateLeft(II)I
    move-result v4
    mul-int/2addr v4, v10
    add-int/lit8 v11, p2, 8
    invoke-static { p1, v11 }, Lcom/baidu/bbalbscesium/i/n;->a([BI)I
    move-result v11
    mul-int/2addr v11, v9
    add-int/2addr v6, v11
    invoke-static { v6, v8 }, Ljava/lang/Integer;->rotateLeft(II)I
    move-result v6
    mul-int/2addr v6, v10
    add-int/lit8 p2, p2, 12
    invoke-static { p1, p2 }, Lcom/baidu/bbalbscesium/i/n;->a([BI)I
    move-result p1
    mul-int/2addr p1, v9
    add-int/2addr v0, p1
    invoke-static { v0, v8 }, Ljava/lang/Integer;->rotateLeft(II)I
    move-result p1
    mul-int/2addr p1, v10
    iget-object p2, p0, Lcom/baidu/bbalbscesium/i/n;->b:[I
    aput v2, p2, v1
    aput v4, p2, v3
    aput v6, p2, v5
    aput p1, p2, v7
    iput v1, p0, Lcom/baidu/bbalbscesium/i/n;->f:I
    return-void
.end method

.method protected a()J
  .registers 7
    iget v0, p0, Lcom/baidu/bbalbscesium/i/n;->e:I
    const/16 v1, 16
    const/4 v2, 0
    const v3, 374761393
    const/4 v4, 2
    if-le v0, v1, :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/n;->b:[I
    aget v0, v0, v2
    const/4 v1, 1
    invoke-static { v0, v1 }, Ljava/lang/Integer;->rotateLeft(II)I
    move-result v0
    iget-object v5, p0, Lcom/baidu/bbalbscesium/i/n;->b:[I
    aget v1, v5, v1
    const/4 v5, 7
    invoke-static { v1, v5 }, Ljava/lang/Integer;->rotateLeft(II)I
    move-result v1
    add-int/2addr v0, v1
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/n;->b:[I
    aget v1, v1, v4
    const/16 v4, 12
    invoke-static { v1, v4 }, Ljava/lang/Integer;->rotateLeft(II)I
    move-result v1
    add-int/2addr v0, v1
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/n;->b:[I
    const/4 v4, 3
    aget v1, v1, v4
    const/16 v4, 18
    invoke-static { v1, v4 }, Ljava/lang/Integer;->rotateLeft(II)I
    move-result v1
    add-int/2addr v0, v1
    goto :L1
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/n;->b:[I
    aget v0, v0, v4
    add-int/2addr v0, v3
  :L1
    iget v1, p0, Lcom/baidu/bbalbscesium/i/n;->e:I
    add-int/2addr v0, v1
    iget v1, p0, Lcom/baidu/bbalbscesium/i/n;->f:I
    add-int/lit8 v1, v1, -4
  :L2
    const v4, -1028477379
    if-gt v2, v1, :L3
    iget-object v5, p0, Lcom/baidu/bbalbscesium/i/n;->c:[B
    invoke-static { v5, v2 }, Lcom/baidu/bbalbscesium/i/n;->a([BI)I
    move-result v5
    mul-int/2addr v5, v4
    add-int/2addr v0, v5
    const/16 v4, 17
    invoke-static { v0, v4 }, Ljava/lang/Integer;->rotateLeft(II)I
    move-result v0
    const v4, 668265263
    mul-int/2addr v0, v4
    add-int/lit8 v2, v2, 4
    goto :L2
  :L3
    iget v1, p0, Lcom/baidu/bbalbscesium/i/n;->f:I
    if-ge v2, v1, :L4
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/n;->c:[B
    add-int/lit8 v5, v2, 1
    aget-byte v1, v1, v2
    and-int/lit16 v1, v1, 255
    mul-int/2addr v1, v3
    add-int/2addr v0, v1
    const/16 v1, 11
    invoke-static { v0, v1 }, Ljava/lang/Integer;->rotateLeft(II)I
    move-result v0
    const v1, -1640531535
    mul-int/2addr v0, v1
    move v2, v5
    goto :L3
  :L4
    ushr-int/lit8 v1, v0, 15
    xor-int/2addr v0, v1
    const v1, -2048144777
    mul-int/2addr v0, v1
    ushr-int/lit8 v1, v0, 13
    xor-int/2addr v0, v1
    mul-int/2addr v0, v4
    ushr-int/lit8 v1, v0, 16
    xor-int/2addr v0, v1
    int-to-long v0, v0
    const-wide v2, 4294967295L
    and-long/2addr v0, v2
    return-wide v0
.end method

.method protected a(I)V
  .registers 4
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/n;->a:[B
    and-int/lit16 p1, p1, 255
    int-to-byte p1, p1
    const/4 v1, 0
    aput-byte p1, v0, v1
    const/4 p1, 1
    invoke-virtual { p0, v0, v1, p1 }, Lcom/baidu/bbalbscesium/i/n;->a([BII)V
    return-void
.end method

.method protected a([BII)V
  .registers 8
    if-gtz p3, :L0
    return-void
  :L0
    iget v0, p0, Lcom/baidu/bbalbscesium/i/n;->e:I
    add-int/2addr v0, p3
    iput v0, p0, Lcom/baidu/bbalbscesium/i/n;->e:I
    add-int v0, p2, p3
    iget v1, p0, Lcom/baidu/bbalbscesium/i/n;->f:I
    add-int v2, v1, p3
    const/16 v3, 16
    if-ge v2, v3, :L1
    iget-object v0, p0, Lcom/baidu/bbalbscesium/i/n;->c:[B
    invoke-static { p1, p2, v0, v1, p3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    iget p1, p0, Lcom/baidu/bbalbscesium/i/n;->f:I
    add-int/2addr p1, p3
    iput p1, p0, Lcom/baidu/bbalbscesium/i/n;->f:I
    return-void
  :L1
    const/4 p3, 0
    if-lez v1, :L2
    rsub-int/lit8 v2, v1, 16
    iget-object v3, p0, Lcom/baidu/bbalbscesium/i/n;->c:[B
    invoke-static { p1, p2, v3, v1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/n;->c:[B
    invoke-direct { p0, v1, p3 }, Lcom/baidu/bbalbscesium/i/n;->b([BI)V
    add-int/2addr p2, v2
  :L2
    add-int/lit8 v1, v0, -16
  :L3
    if-gt p2, v1, :L4
    invoke-direct { p0, p1, p2 }, Lcom/baidu/bbalbscesium/i/n;->b([BI)V
    add-int/lit8 p2, p2, 16
    goto :L3
  :L4
    if-ge p2, v0, :L5
    sub-int/2addr v0, p2
    iput v0, p0, Lcom/baidu/bbalbscesium/i/n;->f:I
    iget-object v1, p0, Lcom/baidu/bbalbscesium/i/n;->c:[B
    invoke-static { p1, p2, v1, p3, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L5
    return-void
.end method

.method protected c()V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/i/n;->b()V
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/bbalbscesium/i/n;->e:I
    iput v0, p0, Lcom/baidu/bbalbscesium/i/n;->f:I
    return-void
.end method
