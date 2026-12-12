.class final Lcom/google/zxing/aztec/encoder/BinaryShiftToken;
.super Lcom/google/zxing/aztec/encoder/Token;
.source "BinaryShiftToken.java"

.field private final binaryShiftByteCount:I

.field private final binaryShiftStart:I

.method constructor <init>(Lcom/google/zxing/aztec/encoder/Token;II)V
  .registers 4
  .line 29
    invoke-direct { p0, p1 }, Lcom/google/zxing/aztec/encoder/Token;-><init>(Lcom/google/zxing/aztec/encoder/Token;)V
  .line 30
    iput p2, p0, Lcom/google/zxing/aztec/encoder/BinaryShiftToken;->binaryShiftStart:I
  .line 31
    iput p3, p0, Lcom/google/zxing/aztec/encoder/BinaryShiftToken;->binaryShiftByteCount:I
    return-void
.end method

.method public appendTo(Lcom/google/zxing/common/BitArray;[B)V
  .registers 8
  .line 36
    iget v0, p0, Lcom/google/zxing/aztec/encoder/BinaryShiftToken;->binaryShiftByteCount:I
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L5
    const/16 v2, 62
    const/16 v3, 31
    if-eqz v1, :L1
    if-ne v1, v3, :L4
    if-gt v0, v2, :L4
  :L1
    const/4 v4, 5
  .line 41
    invoke-virtual { p1, v3, v4 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    if-le v0, v2, :L2
    add-int/lit8 v2, v0, -31
    const/16 v3, 16
  .line 43
    invoke-virtual { p1, v2, v3 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    goto :L4
  :L2
    if-nez v1, :L3
  .line 46
    invoke-static { v0, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    invoke-virtual { p1, v2, v4 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    goto :L4
  :L3
    add-int/lit8 v2, v0, -31
  .line 49
    invoke-virtual { p1, v2, v4 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
  :L4
  .line 52
    iget v2, p0, Lcom/google/zxing/aztec/encoder/BinaryShiftToken;->binaryShiftStart:I
    add-int/2addr v2, v1
    aget-byte v2, p2, v2
    const/16 v3, 8
    invoke-virtual { p1, v2, v3 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L5
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 4
  .line 58
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "<"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/google/zxing/aztec/encoder/BinaryShiftToken;->binaryShiftStart:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "::"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/zxing/aztec/encoder/BinaryShiftToken;->binaryShiftStart:I
    iget v2, p0, Lcom/google/zxing/aztec/encoder/BinaryShiftToken;->binaryShiftByteCount:I
    add-int/2addr v1, v2
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 62
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
