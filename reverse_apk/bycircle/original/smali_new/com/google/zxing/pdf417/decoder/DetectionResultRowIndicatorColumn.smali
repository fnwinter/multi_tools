.class final Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;
.super Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
.source "DetectionResultRowIndicatorColumn.java"

.field private final isLeft:Z

.method constructor <init>(Lcom/google/zxing/pdf417/decoder/BoundingBox;Z)V
  .registers 3
  .line 30
    invoke-direct { p0, p1 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;-><init>(Lcom/google/zxing/pdf417/decoder/BoundingBox;)V
  .line 31
    iput-boolean p2, p0, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->isLeft:Z
    return-void
.end method

.method private adjustIncompleteIndicatorColumnRowNumbers(Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;)V
  .registers 12
  .line 129
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getBoundingBox()Lcom/google/zxing/pdf417/decoder/BoundingBox;
    move-result-object v0
  .line 130
    iget-boolean v1, p0, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->isLeft:Z
    if-eqz v1, :L0
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getTopLeft()Lcom/google/zxing/ResultPoint;
    move-result-object v1
    goto :L1
  :L0
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getTopRight()Lcom/google/zxing/ResultPoint;
    move-result-object v1
  :L1
  .line 131
    iget-boolean v2, p0, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->isLeft:Z
    if-eqz v2, :L2
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getBottomLeft()Lcom/google/zxing/ResultPoint;
    move-result-object v0
    goto :L3
  :L2
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getBottomRight()Lcom/google/zxing/ResultPoint;
    move-result-object v0
  :L3
  .line 132
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { p0, v1 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->imageRowToCodewordIndex(I)I
    move-result v1
  .line 133
    invoke-virtual { v0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->imageRowToCodewordIndex(I)I
    move-result v0
  .line 135
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v2
    const/4 v3, 1
    const/4 v4, -1
    const/4 v5, 0
    move v6, v3
  :L4
    if-ge v1, v0, :L11
  .line 140
    aget-object v7, v2, v1
    if-nez v7, :L5
    goto :L10
  :L5
  .line 145
    invoke-virtual { v7 }, Lcom/google/zxing/pdf417/decoder/Codeword;->setRowNumberAsRowIndicatorColumn()V
  .line 147
    invoke-virtual { v7 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v8
    sub-int/2addr v8, v4
    if-nez v8, :L6
    add-int/lit8 v5, v5, 1
    goto :L10
  :L6
    if-ne v8, v3, :L8
  .line 154
    invoke-static { v6, v5 }, Ljava/lang/Math;->max(II)I
    move-result v6
  .line 156
    invoke-virtual { v7 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v4
  :L7
    move v5, v3
    goto :L10
  :L8
  .line 157
    invoke-virtual { v7 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v8
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getRowCount()I
    move-result v9
    if-lt v8, v9, :L9
    const/4 v7, 0
  .line 158
    aput-object v7, v2, v1
    goto :L10
  :L9
  .line 160
    invoke-virtual { v7 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v4
    goto :L7
  :L10
    add-int/lit8 v1, v1, 1
    goto :L4
  :L11
    return-void
.end method

.method private removeIncorrectCodewords([Lcom/google/zxing/pdf417/decoder/Codeword;Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;)V
  .registers 8
    const/4 v0, 0
  :L0
  .line 217
    array-length v1, p1
    if-ge v0, v1, :L9
  .line 218
    aget-object v1, p1, v0
    if-nez v1, :L1
    goto :L8
  :L1
  .line 222
    invoke-virtual { v1 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getValue()I
    move-result v2
    rem-int/lit8 v2, v2, 30
  .line 223
    invoke-virtual { v1 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v1
  .line 224
    invoke-virtual { p2 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getRowCount()I
    move-result v3
    const/4 v4, 0
    if-le v1, v3, :L2
  .line 225
    aput-object v4, p1, v0
    goto :L8
  :L2
  .line 228
    iget-boolean v3, p0, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->isLeft:Z
    if-nez v3, :L3
    add-int/lit8 v1, v1, 2
  :L3
  .line 231
    rem-int/lit8 v1, v1, 3
    const/4 v3, 1
    if-eqz v1, :L7
    if-eq v1, v3, :L5
    const/4 v3, 2
    if-eq v1, v3, :L4
    goto :L8
  :L4
    add-int/lit8 v2, v2, 1
  .line 244
    invoke-virtual { p2 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getColumnCount()I
    move-result v1
    if-eq v2, v1, :L8
  .line 245
    aput-object v4, p1, v0
    goto :L8
  :L5
  .line 238
    div-int/lit8 v1, v2, 3
    invoke-virtual { p2 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getErrorCorrectionLevel()I
    move-result v3
    if-ne v1, v3, :L6
    rem-int/lit8 v2, v2, 3
  .line 239
    invoke-virtual { p2 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getRowCountLowerPart()I
    move-result v1
    if-eq v2, v1, :L8
  :L6
  .line 240
    aput-object v4, p1, v0
    goto :L8
  :L7
    mul-int/lit8 v2, v2, 3
    add-int/2addr v2, v3
  .line 233
    invoke-virtual { p2 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getRowCountUpperPart()I
    move-result v1
    if-eq v2, v1, :L8
  .line 234
    aput-object v4, p1, v0
  :L8
    add-int/lit8 v0, v0, 1
    goto :L0
  :L9
    return-void
.end method

.method private setRowNumbers()V
  .registers 5
  .line 35
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v0
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L2
    aget-object v3, v0, v2
    if-eqz v3, :L1
  .line 37
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/decoder/Codeword;->setRowNumberAsRowIndicatorColumn()V
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return-void
.end method

.method adjustCompleteIndicatorColumnRowNumbers(Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;)V
  .registers 15
  .line 47
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v0
  .line 48
    invoke-direct { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->setRowNumbers()V
  .line 49
    invoke-direct { p0, v0, p1 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->removeIncorrectCodewords([Lcom/google/zxing/pdf417/decoder/Codeword;Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;)V
  .line 50
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getBoundingBox()Lcom/google/zxing/pdf417/decoder/BoundingBox;
    move-result-object v1
  .line 51
    iget-boolean v2, p0, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->isLeft:Z
    if-eqz v2, :L0
    invoke-virtual { v1 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getTopLeft()Lcom/google/zxing/ResultPoint;
    move-result-object v2
    goto :L1
  :L0
    invoke-virtual { v1 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getTopRight()Lcom/google/zxing/ResultPoint;
    move-result-object v2
  :L1
  .line 52
    iget-boolean v3, p0, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->isLeft:Z
    if-eqz v3, :L2
    invoke-virtual { v1 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getBottomLeft()Lcom/google/zxing/ResultPoint;
    move-result-object v1
    goto :L3
  :L2
    invoke-virtual { v1 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getBottomRight()Lcom/google/zxing/ResultPoint;
    move-result-object v1
  :L3
  .line 53
    invoke-virtual { v2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v2
    float-to-int v2, v2
    invoke-virtual { p0, v2 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->imageRowToCodewordIndex(I)I
    move-result v2
  .line 54
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { p0, v1 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->imageRowToCodewordIndex(I)I
    move-result v1
    const/4 v3, 0
    const/4 v4, 1
    const/4 v5, -1
    move v6, v3
    move v7, v4
  :L4
    if-ge v2, v1, :L20
  .line 62
    aget-object v8, v0, v2
    if-nez v8, :L5
    goto :L19
  :L5
  .line 67
    invoke-virtual { v8 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v9
    sub-int/2addr v9, v5
    if-nez v9, :L6
    add-int/lit8 v6, v6, 1
    goto :L19
  :L6
    if-ne v9, v4, :L8
  .line 74
    invoke-static { v7, v6 }, Ljava/lang/Math;->max(II)I
    move-result v7
  .line 76
    invoke-virtual { v8 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v5
  :L7
    move v6, v4
    goto :L19
  :L8
    const/4 v10, 0
    if-ltz v9, :L18
  .line 78
    invoke-virtual { v8 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v11
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getRowCount()I
    move-result v12
    if-ge v11, v12, :L18
    if-le v9, v2, :L9
    goto :L18
  :L9
    const/4 v11, 2
    if-le v7, v11, :L10
    add-int/lit8 v11, v7, -2
    mul-int/2addr v9, v11
  :L10
    if-lt v9, v2, :L11
    move v11, v4
    goto :L12
  :L11
    move v11, v3
  :L12
    move v12, v4
  :L13
    if-gt v12, v9, :L16
    if-nez v11, :L16
    sub-int v11, v2, v12
  .line 92
    aget-object v11, v0, v11
    if-eqz v11, :L14
    move v11, v4
    goto :L15
  :L14
    move v11, v3
  :L15
    add-int/lit8 v12, v12, 1
    goto :L13
  :L16
    if-eqz v11, :L17
  .line 95
    aput-object v10, v0, v2
    goto :L19
  :L17
  .line 97
    invoke-virtual { v8 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v5
    goto :L7
  :L18
  .line 80
    aput-object v10, v0, v2
  :L19
    add-int/lit8 v2, v2, 1
    goto :L4
  :L20
    return-void
.end method

.method getBarcodeMetadata()Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
  .registers 14
  .line 168
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v0
  .line 169
    new-instance v1, Lcom/google/zxing/pdf417/decoder/BarcodeValue;
    invoke-direct { v1 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;-><init>()V
  .line 170
    new-instance v2, Lcom/google/zxing/pdf417/decoder/BarcodeValue;
    invoke-direct { v2 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;-><init>()V
  .line 171
    new-instance v3, Lcom/google/zxing/pdf417/decoder/BarcodeValue;
    invoke-direct { v3 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;-><init>()V
  .line 172
    new-instance v4, Lcom/google/zxing/pdf417/decoder/BarcodeValue;
    invoke-direct { v4 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;-><init>()V
  .line 173
    array-length v5, v0
    const/4 v6, 0
    move v7, v6
  :L0
    const/4 v8, 1
    const/4 v9, 3
    if-ge v7, v5, :L7
    aget-object v10, v0, v7
    if-nez v10, :L1
    goto :L6
  :L1
  .line 177
    invoke-virtual { v10 }, Lcom/google/zxing/pdf417/decoder/Codeword;->setRowNumberAsRowIndicatorColumn()V
  .line 178
    invoke-virtual { v10 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getValue()I
    move-result v11
    rem-int/lit8 v11, v11, 30
  .line 179
    invoke-virtual { v10 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v10
  .line 180
    iget-boolean v12, p0, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->isLeft:Z
    if-nez v12, :L2
    add-int/lit8 v10, v10, 2
  :L2
  .line 183
    rem-int/2addr v10, v9
    if-eqz v10, :L5
    if-eq v10, v8, :L4
    const/4 v8, 2
    if-eq v10, v8, :L3
    goto :L6
  :L3
    add-int/lit8 v11, v11, 1
  .line 192
    invoke-virtual { v1, v11 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->setValue(I)V
    goto :L6
  :L4
  .line 188
    div-int/lit8 v8, v11, 3
    invoke-virtual { v4, v8 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->setValue(I)V
  .line 189
    rem-int/lit8 v11, v11, 3
    invoke-virtual { v3, v11 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->setValue(I)V
    goto :L6
  :L5
    mul-int/lit8 v11, v11, 3
    add-int/2addr v11, v8
  .line 185
    invoke-virtual { v2, v11 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->setValue(I)V
  :L6
    add-int/lit8 v7, v7, 1
    goto :L0
  :L7
  .line 197
    invoke-virtual { v1 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v5
    array-length v5, v5
    if-eqz v5, :L9
  .line 198
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v5
    array-length v5, v5
    if-eqz v5, :L9
  .line 199
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v5
    array-length v5, v5
    if-eqz v5, :L9
  .line 200
    invoke-virtual { v4 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v5
    array-length v5, v5
    if-eqz v5, :L9
  .line 201
    invoke-virtual { v1 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v5
    aget v5, v5, v6
    if-lt v5, v8, :L9
  .line 202
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v5
    aget v5, v5, v6
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v7
    aget v7, v7, v6
    add-int/2addr v5, v7
    if-lt v5, v9, :L9
  .line 204
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v5
    aget v5, v5, v6
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v7
    aget v7, v7, v6
    add-int/2addr v5, v7
    const/16 v7, 90
    if-le v5, v7, :L8
    goto :L9
  :L8
  .line 208
    new-instance v5, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
    invoke-virtual { v1 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v1
    aget v1, v1, v6
  .line 209
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v2
    aget v2, v2, v6
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v3
    aget v3, v3, v6
    invoke-virtual { v4 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v4
    aget v4, v4, v6
    invoke-direct { v5, v1, v2, v3, v4 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;-><init>(IIII)V
  .line 210
    invoke-direct { p0, v0, v5 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->removeIncorrectCodewords([Lcom/google/zxing/pdf417/decoder/Codeword;Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;)V
    return-object v5
  :L9
    const/4 v0, 0
    return-object v0
.end method

.method getRowHeights()[I
  .registers 8
  .line 106
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getBarcodeMetadata()Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 110
    invoke-direct { p0, v0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->adjustIncompleteIndicatorColumnRowNumbers(Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;)V
  .line 111
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getRowCount()I
    move-result v0
    new-array v1, v0, [I
  .line 112
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v2
    array-length v3, v2
    const/4 v4, 0
  :L1
    if-ge v4, v3, :L4
    aget-object v5, v2, v4
    if-eqz v5, :L3
  .line 114
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v5
    if-lt v5, v0, :L2
    goto :L3
  :L2
  .line 119
    aget v6, v1, v5
    add-int/lit8 v6, v6, 1
    aput v6, v1, v5
  :L3
    add-int/lit8 v4, v4, 1
    goto :L1
  :L4
    return-object v1
.end method

.method isLeft()Z
  .registers 2
  .line 253
    iget-boolean v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->isLeft:Z
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 258
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "IsLeft: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-boolean v1, p0, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->isLeft:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 10
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-super { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
