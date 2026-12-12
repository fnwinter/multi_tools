.class final Lcom/google/zxing/datamatrix/decoder/DataBlock;
.super Ljava/lang/Object;
.source "DataBlock.java"

.field private final codewords:[B

.field private final numDataCodewords:I

.method private constructor <init>(I[B)V
  .registers 3
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 32
    iput p1, p0, Lcom/google/zxing/datamatrix/decoder/DataBlock;->numDataCodewords:I
  .line 33
    iput-object p2, p0, Lcom/google/zxing/datamatrix/decoder/DataBlock;->codewords:[B
    return-void
.end method

.method static getDataBlocks([BLcom/google/zxing/datamatrix/decoder/Version;)[Lcom/google/zxing/datamatrix/decoder/DataBlock;
  .registers 15
  .line 49
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/decoder/Version;->getECBlocks()Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;
    move-result-object v0
  .line 53
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;->getECBlocks()[Lcom/google/zxing/datamatrix/decoder/Version$ECB;
    move-result-object v1
  .line 54
    array-length v2, v1
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L0
    if-ge v4, v2, :L1
    aget-object v6, v1, v4
  .line 55
    invoke-virtual { v6 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;->getCount()I
    move-result v6
    add-int/2addr v5, v6
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
  .line 59
    new-array v2, v5, [Lcom/google/zxing/datamatrix/decoder/DataBlock;
  .line 61
    array-length v4, v1
    move v5, v3
    move v6, v5
  :L2
    if-ge v5, v4, :L5
    aget-object v7, v1, v5
    move v8, v3
  :L3
  .line 62
    invoke-virtual { v7 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;->getCount()I
    move-result v9
    if-ge v8, v9, :L4
  .line 63
    invoke-virtual { v7 }, Lcom/google/zxing/datamatrix/decoder/Version$ECB;->getDataCodewords()I
    move-result v9
  .line 64
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;->getECCodewords()I
    move-result v10
    add-int/2addr v10, v9
    add-int/lit8 v11, v6, 1
  .line 65
    new-instance v12, Lcom/google/zxing/datamatrix/decoder/DataBlock;
    new-array v10, v10, [B
    invoke-direct { v12, v9, v10 }, Lcom/google/zxing/datamatrix/decoder/DataBlock;-><init>(I[B)V
    aput-object v12, v2, v6
    add-int/lit8 v8, v8, 1
    move v6, v11
    goto :L3
  :L4
    add-int/lit8 v5, v5, 1
    goto :L2
  :L5
  .line 72
    aget-object v1, v2, v3
    iget-object v1, v1, Lcom/google/zxing/datamatrix/decoder/DataBlock;->codewords:[B
    array-length v1, v1
  .line 75
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/decoder/Version$ECBlocks;->getECCodewords()I
    move-result v0
    sub-int/2addr v1, v0
    add-int/lit8 v0, v1, -1
    move v4, v3
    move v5, v4
  :L6
    if-ge v4, v0, :L9
    move v7, v3
  :L7
    if-ge v7, v6, :L8
  .line 82
    aget-object v8, v2, v7
    iget-object v8, v8, Lcom/google/zxing/datamatrix/decoder/DataBlock;->codewords:[B
    add-int/lit8 v9, v5, 1
    aget-byte v5, p0, v5
    aput-byte v5, v8, v4
    add-int/lit8 v7, v7, 1
    move v5, v9
    goto :L7
  :L8
    add-int/lit8 v4, v4, 1
    goto :L6
  :L9
  .line 87
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/decoder/Version;->getVersionNumber()I
    move-result p1
    const/16 v4, 24
    if-ne p1, v4, :L10
    const/4 p1, 1
    goto :L11
  :L10
    move p1, v3
  :L11
    if-eqz p1, :L12
    const/16 v4, 8
    goto :L13
  :L12
    move v4, v6
  :L13
    move v7, v3
  :L14
    if-ge v7, v4, :L15
  .line 90
    aget-object v8, v2, v7
    iget-object v8, v8, Lcom/google/zxing/datamatrix/decoder/DataBlock;->codewords:[B
    add-int/lit8 v9, v5, 1
    aget-byte v5, p0, v5
    aput-byte v5, v8, v0
    add-int/lit8 v7, v7, 1
    move v5, v9
    goto :L14
  :L15
  .line 94
    aget-object v0, v2, v3
    iget-object v0, v0, Lcom/google/zxing/datamatrix/decoder/DataBlock;->codewords:[B
    array-length v0, v0
  :L16
    if-ge v1, v0, :L23
    move v4, v3
  :L17
    if-ge v4, v6, :L22
    if-eqz p1, :L18
    add-int/lit8 v7, v4, 8
  .line 97
    rem-int/2addr v7, v6
    goto :L19
  :L18
    move v7, v4
  :L19
    if-eqz p1, :L20
    const/4 v8, 7
    if-le v7, v8, :L20
    add-int/lit8 v8, v1, -1
    goto :L21
  :L20
    move v8, v1
  :L21
  .line 99
    aget-object v7, v2, v7
    iget-object v7, v7, Lcom/google/zxing/datamatrix/decoder/DataBlock;->codewords:[B
    add-int/lit8 v9, v5, 1
    aget-byte v5, p0, v5
    aput-byte v5, v7, v8
    add-int/lit8 v4, v4, 1
    move v5, v9
    goto :L17
  :L22
    add-int/lit8 v1, v1, 1
    goto :L16
  :L23
  .line 103
    array-length p0, p0
    if-ne v5, p0, :L24
    return-object v2
  :L24
  .line 104
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p0
.end method

.method getCodewords()[B
  .registers 2
  .line 115
    iget-object v0, p0, Lcom/google/zxing/datamatrix/decoder/DataBlock;->codewords:[B
    return-object v0
.end method

.method getNumDataCodewords()I
  .registers 2
  .line 111
    iget v0, p0, Lcom/google/zxing/datamatrix/decoder/DataBlock;->numDataCodewords:I
    return v0
.end method
