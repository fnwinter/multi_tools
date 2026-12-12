.class public final Lcom/google/zxing/qrcode/encoder/ByteMatrix;
.super Ljava/lang/Object;
.source "ByteMatrix.java"

.field private final bytes:[[B

.field private final height:I

.field private final width:I

.method public constructor <init>(II)V
  .registers 5
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 2
  .line 34
    new-array v0, v0, [I
    const/4 v1, 1
    aput p1, v0, v1
    const/4 v1, 0
    aput p2, v0, v1
    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    invoke-static { v1, v0 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[B
    iput-object v0, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->bytes:[[B
  .line 35
    iput p1, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->width:I
  .line 36
    iput p2, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->height:I
    return-void
.end method

.method public clear(B)V
  .registers 6
  .line 71
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->bytes:[[B
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L1
    aget-object v3, v0, v2
  .line 72
    invoke-static { v3, p1 }, Ljava/util/Arrays;->fill([BB)V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return-void
.end method

.method public get(II)B
  .registers 4
  .line 48
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->bytes:[[B
    aget-object p2, v0, p2
    aget-byte p1, p2, p1
    return p1
.end method

.method public getArray()[[B
  .registers 2
  .line 55
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->bytes:[[B
    return-object v0
.end method

.method public getHeight()I
  .registers 2
  .line 40
    iget v0, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->height:I
    return v0
.end method

.method public getWidth()I
  .registers 2
  .line 44
    iget v0, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->width:I
    return v0
.end method

.method public set(IIB)V
  .registers 5
  .line 59
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->bytes:[[B
    aget-object p2, v0, p2
    aput-byte p3, p2, p1
    return-void
.end method

.method public set(III)V
  .registers 5
  .line 63
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->bytes:[[B
    aget-object p2, v0, p2
    int-to-byte p3, p3
    aput-byte p3, p2, p1
    return-void
.end method

.method public set(IIZ)V
  .registers 5
  .line 67
    iget-object v0, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->bytes:[[B
    aget-object p2, v0, p2
    int-to-byte p3, p3
    aput-byte p3, p2, p1
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 8
  .line 78
    new-instance v0, Ljava/lang/StringBuilder;
    iget v1, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->width:I
    mul-int/lit8 v1, v1, 2
    iget v2, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->height:I
    mul-int/2addr v1, v2
    add-int/lit8 v1, v1, 2
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v1, 0
    move v2, v1
  :L0
  .line 79
    iget v3, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->height:I
    if-ge v2, v3, :L6
  .line 80
    iget-object v3, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->bytes:[[B
    aget-object v3, v3, v2
    move v4, v1
  :L1
  .line 81
    iget v5, p0, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->width:I
    if-ge v4, v5, :L5
  .line 82
    aget-byte v5, v3, v4
    if-eqz v5, :L3
    const/4 v6, 1
    if-eq v5, v6, :L2
  .line 90
    const-string v5, "  "
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L4
  :L2
  .line 87
    const-string v5, " 1"
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L4
  :L3
  .line 84
    const-string v5, " 0"
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
    add-int/lit8 v4, v4, 1
    goto :L1
  :L5
    const/16 v3, 10
  .line 94
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L6
  .line 96
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
