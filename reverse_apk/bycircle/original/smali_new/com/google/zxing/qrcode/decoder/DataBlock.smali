.class final Lcom/google/zxing/qrcode/decoder/DataBlock;
.super Ljava/lang/Object;
.source "DataBlock.java"

.field private final codewords:[B

.field private final numDataCodewords:I

.method private constructor <init>(I[B)V
  .registers 3
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 32
    iput p1, p0, Lcom/google/zxing/qrcode/decoder/DataBlock;->numDataCodewords:I
  .line 33
    iput-object p2, p0, Lcom/google/zxing/qrcode/decoder/DataBlock;->codewords:[B
    return-void
.end method

.method static getDataBlocks([BLcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)[Lcom/google/zxing/qrcode/decoder/DataBlock;
  .registers 15
  .line 51
    array-length v0, p0
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/Version;->getTotalCodewords()I
    move-result v1
    if-ne v0, v1, :L21
  .line 57
    invoke-virtual { p1, p2 }, Lcom/google/zxing/qrcode/decoder/Version;->getECBlocksForLevel(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move-result-object p1
  .line 61
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;->getECBlocks()[Lcom/google/zxing/qrcode/decoder/Version$ECB;
    move-result-object p2
  .line 62
    array-length v0, p2
    const/4 v1, 0
    move v2, v1
    move v3, v2
  :L0
    if-ge v2, v0, :L1
    aget-object v4, p2, v2
  .line 63
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;->getCount()I
    move-result v4
    add-int/2addr v3, v4
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 67
    new-array v0, v3, [Lcom/google/zxing/qrcode/decoder/DataBlock;
  .line 69
    array-length v2, p2
    move v4, v1
    move v5, v4
  :L2
    if-ge v4, v2, :L5
    aget-object v6, p2, v4
    move v7, v1
  :L3
  .line 70
    invoke-virtual { v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;->getCount()I
    move-result v8
    if-ge v7, v8, :L4
  .line 71
    invoke-virtual { v6 }, Lcom/google/zxing/qrcode/decoder/Version$ECB;->getDataCodewords()I
    move-result v8
  .line 72
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;->getECCodewordsPerBlock()I
    move-result v9
    add-int/2addr v9, v8
    add-int/lit8 v10, v5, 1
  .line 73
    new-instance v11, Lcom/google/zxing/qrcode/decoder/DataBlock;
    new-array v9, v9, [B
    invoke-direct { v11, v8, v9 }, Lcom/google/zxing/qrcode/decoder/DataBlock;-><init>(I[B)V
    aput-object v11, v0, v5
    add-int/lit8 v7, v7, 1
    move v5, v10
    goto :L3
  :L4
    add-int/lit8 v4, v4, 1
    goto :L2
  :L5
  .line 79
    aget-object p2, v0, v1
    iget-object p2, p2, Lcom/google/zxing/qrcode/decoder/DataBlock;->codewords:[B
    array-length p2, p2
    add-int/lit8 v3, v3, -1
  :L6
    if-ltz v3, :L8
  .line 82
    aget-object v2, v0, v3
    iget-object v2, v2, Lcom/google/zxing/qrcode/decoder/DataBlock;->codewords:[B
    array-length v2, v2
    if-ne v2, p2, :L7
    goto :L8
  :L7
    add-int/lit8 v3, v3, -1
    goto :L6
  :L8
    add-int/lit8 v3, v3, 1
  .line 90
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;->getECCodewordsPerBlock()I
    move-result p1
    sub-int/2addr p2, p1
    move p1, v1
    move v2, p1
  :L9
    if-ge p1, p2, :L12
    move v4, v1
  :L10
    if-ge v4, v5, :L11
  .line 96
    aget-object v6, v0, v4
    iget-object v6, v6, Lcom/google/zxing/qrcode/decoder/DataBlock;->codewords:[B
    add-int/lit8 v7, v2, 1
    aget-byte v2, p0, v2
    aput-byte v2, v6, p1
    add-int/lit8 v4, v4, 1
    move v2, v7
    goto :L10
  :L11
    add-int/lit8 p1, p1, 1
    goto :L9
  :L12
    move p1, v3
  :L13
    if-ge p1, v5, :L14
  .line 101
    aget-object v4, v0, p1
    iget-object v4, v4, Lcom/google/zxing/qrcode/decoder/DataBlock;->codewords:[B
    add-int/lit8 v6, v2, 1
    aget-byte v2, p0, v2
    aput-byte v2, v4, p2
    add-int/lit8 p1, p1, 1
    move v2, v6
    goto :L13
  :L14
  .line 104
    aget-object p1, v0, v1
    iget-object p1, p1, Lcom/google/zxing/qrcode/decoder/DataBlock;->codewords:[B
    array-length p1, p1
  :L15
    if-ge p2, p1, :L20
    move v4, v1
  :L16
    if-ge v4, v5, :L19
    if-ge v4, v3, :L17
    move v6, p2
    goto :L18
  :L17
    add-int/lit8 v6, p2, 1
  :L18
  .line 108
    aget-object v7, v0, v4
    iget-object v7, v7, Lcom/google/zxing/qrcode/decoder/DataBlock;->codewords:[B
    add-int/lit8 v8, v2, 1
    aget-byte v2, p0, v2
    aput-byte v2, v7, v6
    add-int/lit8 v4, v4, 1
    move v2, v8
    goto :L16
  :L19
    add-int/lit8 p2, p2, 1
    goto :L15
  :L20
    return-object v0
  :L21
  .line 52
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p0
.end method

.method getCodewords()[B
  .registers 2
  .line 119
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/DataBlock;->codewords:[B
    return-object v0
.end method

.method getNumDataCodewords()I
  .registers 2
  .line 115
    iget v0, p0, Lcom/google/zxing/qrcode/decoder/DataBlock;->numDataCodewords:I
    return v0
.end method
