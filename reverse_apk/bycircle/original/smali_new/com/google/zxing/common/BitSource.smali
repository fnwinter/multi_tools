.class public final Lcom/google/zxing/common/BitSource;
.super Ljava/lang/Object;
.source "BitSource.java"

.field private bitOffset:I

.field private byteOffset:I

.field private final bytes:[B

.method public constructor <init>([B)V
  .registers 2
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 39
    iput-object p1, p0, Lcom/google/zxing/common/BitSource;->bytes:[B
    return-void
.end method

.method public available()I
  .registers 3
  .line 108
    iget-object v0, p0, Lcom/google/zxing/common/BitSource;->bytes:[B
    array-length v0, v0
    iget v1, p0, Lcom/google/zxing/common/BitSource;->byteOffset:I
    sub-int/2addr v0, v1
    mul-int/lit8 v0, v0, 8
    iget v1, p0, Lcom/google/zxing/common/BitSource;->bitOffset:I
    sub-int/2addr v0, v1
    return v0
.end method

.method public getBitOffset()I
  .registers 2
  .line 46
    iget v0, p0, Lcom/google/zxing/common/BitSource;->bitOffset:I
    return v0
.end method

.method public getByteOffset()I
  .registers 2
  .line 53
    iget v0, p0, Lcom/google/zxing/common/BitSource;->byteOffset:I
    return v0
.end method

.method public readBits(I)I
  .registers 11
    const/4 v0, 1
    if-lt p1, v0, :L5
    const/16 v1, 32
    if-gt p1, v1, :L5
  .line 63
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v1
    if-gt p1, v1, :L5
  .line 70
    iget v1, p0, Lcom/google/zxing/common/BitSource;->bitOffset:I
    const/4 v2, 0
    const/16 v3, 255
    const/16 v4, 8
    if-lez v1, :L1
    rsub-int/lit8 v1, v1, 8
  .line 72
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(II)I
    move-result v5
    sub-int/2addr v1, v5
    rsub-int/lit8 v6, v5, 8
    shr-int v6, v3, v6
    shl-int/2addr v6, v1
  .line 75
    iget-object v7, p0, Lcom/google/zxing/common/BitSource;->bytes:[B
    iget v8, p0, Lcom/google/zxing/common/BitSource;->byteOffset:I
    aget-byte v7, v7, v8
    and-int/2addr v6, v7
    shr-int v1, v6, v1
    sub-int/2addr p1, v5
  .line 77
    iget v6, p0, Lcom/google/zxing/common/BitSource;->bitOffset:I
    add-int/2addr v6, v5
    iput v6, p0, Lcom/google/zxing/common/BitSource;->bitOffset:I
    if-ne v6, v4, :L0
  .line 79
    iput v2, p0, Lcom/google/zxing/common/BitSource;->bitOffset:I
    add-int/2addr v8, v0
  .line 80
    iput v8, p0, Lcom/google/zxing/common/BitSource;->byteOffset:I
  :L0
    move v2, v1
  :L1
    if-lez p1, :L4
  :L2
    if-lt p1, v4, :L3
    shl-int/lit8 v1, v2, 8
  .line 87
    iget-object v2, p0, Lcom/google/zxing/common/BitSource;->bytes:[B
    iget v5, p0, Lcom/google/zxing/common/BitSource;->byteOffset:I
    aget-byte v2, v2, v5
    and-int/2addr v2, v3
    or-int/2addr v2, v1
    add-int/2addr v5, v0
  .line 88
    iput v5, p0, Lcom/google/zxing/common/BitSource;->byteOffset:I
    add-int/lit8 p1, p1, -8
    goto :L2
  :L3
    if-lez p1, :L4
    rsub-int/lit8 v0, p1, 8
    shr-int v1, v3, v0
    shl-int/2addr v1, v0
    shl-int/2addr v2, p1
  .line 96
    iget-object v3, p0, Lcom/google/zxing/common/BitSource;->bytes:[B
    iget v4, p0, Lcom/google/zxing/common/BitSource;->byteOffset:I
    aget-byte v3, v3, v4
    and-int/2addr v1, v3
    shr-int v0, v1, v0
    or-int/2addr v0, v2
  .line 97
    iget v1, p0, Lcom/google/zxing/common/BitSource;->bitOffset:I
    add-int/2addr v1, p1
    iput v1, p0, Lcom/google/zxing/common/BitSource;->bitOffset:I
    return v0
  :L4
    return v2
  :L5
  .line 64
    new-instance v0, Ljava/lang/IllegalArgumentException;
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
