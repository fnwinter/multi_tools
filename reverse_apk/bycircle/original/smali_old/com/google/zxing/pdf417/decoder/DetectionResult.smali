.class final Lcom/google/zxing/pdf417/decoder/DetectionResult;
.super Ljava/lang/Object;
.source "DetectionResult.java"

.field private final static ADJUST_ROW_NUMBER_SKIP:I = 2

.field private final barcodeColumnCount:I

.field private final barcodeMetadata:Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;

.field private boundingBox:Lcom/google/zxing/pdf417/decoder/BoundingBox;

.field private final detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;

.method constructor <init>(Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;Lcom/google/zxing/pdf417/decoder/BoundingBox;)V
  .registers 3
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    iput-object p1, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeMetadata:Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
  .line 37
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getColumnCount()I
    move-result p1
    iput p1, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
  .line 38
    iput-object p2, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->boundingBox:Lcom/google/zxing/pdf417/decoder/BoundingBox;
    add-int/lit8 p1, p1, 2
  .line 39
    new-array p1, p1, [Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    iput-object p1, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    return-void
.end method

.method private adjustIndicatorColumnRowNumbers(Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;)V
  .registers 3
    if-eqz p1, :L0
  .line 56
    check-cast p1, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeMetadata:Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
  .line 57
    invoke-virtual { p1, v0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->adjustCompleteIndicatorColumnRowNumbers(Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;)V
  :L0
    return-void
.end method

.method private static adjustRowNumber(Lcom/google/zxing/pdf417/decoder/Codeword;Lcom/google/zxing/pdf417/decoder/Codeword;)Z
  .registers 5
    const/4 v0, 0
    if-nez p1, :L0
    return v0
  :L0
  .line 237
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/Codeword;->hasValidRowNumber()Z
    move-result v1
    if-eqz v1, :L1
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getBucket()I
    move-result v1
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getBucket()I
    move-result v2
    if-ne v1, v2, :L1
  .line 238
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/zxing/pdf417/decoder/Codeword;->setRowNumber(I)V
    const/4 p0, 1
    return p0
  :L1
    return v0
.end method

.method private static adjustRowNumberIfValid(IILcom/google/zxing/pdf417/decoder/Codeword;)I
  .registers 4
    if-nez p2, :L0
    return p1
  :L0
  .line 179
    invoke-virtual { p2 }, Lcom/google/zxing/pdf417/decoder/Codeword;->hasValidRowNumber()Z
    move-result v0
    if-nez v0, :L2
  .line 180
    invoke-virtual { p2, p0 }, Lcom/google/zxing/pdf417/decoder/Codeword;->isValidRowNumber(I)Z
    move-result v0
    if-eqz v0, :L1
  .line 181
    invoke-virtual { p2, p0 }, Lcom/google/zxing/pdf417/decoder/Codeword;->setRowNumber(I)V
    const/4 p1, 0
    goto :L2
  :L1
    add-int/lit8 p1, p1, 1
  :L2
    return p1
.end method

.method private adjustRowNumbers()I
  .registers 8
  .line 69
    invoke-direct { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustRowNumbersByRow()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
    const/4 v2, 1
    move v3, v2
  :L1
  .line 73
    iget v4, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    add-int/2addr v4, v2
    if-ge v3, v4, :L6
  .line 74
    iget-object v4, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    aget-object v4, v4, v3
    invoke-virtual { v4 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v4
    move v5, v1
  :L2
  .line 75
    array-length v6, v4
    if-ge v5, v6, :L5
  .line 76
    aget-object v6, v4, v5
    if-nez v6, :L3
    goto :L4
  :L3
  .line 79
    invoke-virtual { v6 }, Lcom/google/zxing/pdf417/decoder/Codeword;->hasValidRowNumber()Z
    move-result v6
    if-nez v6, :L4
  .line 80
    invoke-direct { p0, v3, v5, v4 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustRowNumbers(II[Lcom/google/zxing/pdf417/decoder/Codeword;)V
  :L4
    add-int/lit8 v5, v5, 1
    goto :L2
  :L5
    add-int/lit8 v3, v3, 1
    goto :L1
  :L6
    return v0
.end method

.method private adjustRowNumbers(II[Lcom/google/zxing/pdf417/decoder/Codeword;)V
  .registers 14
  .line 191
    aget-object v0, p3, p2
  .line 192
    iget-object v1, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    add-int/lit8 v2, p1, -1
    aget-object v1, v1, v2
    invoke-virtual { v1 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v1
  .line 194
    iget-object v2, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    const/4 v3, 1
    add-int/2addr p1, v3
    aget-object p1, v2, p1
    if-eqz p1, :L0
  .line 195
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object p1
    goto :L1
  :L0
    move-object p1, v1
  :L1
    const/16 v2, 14
  .line 198
    new-array v4, v2, [Lcom/google/zxing/pdf417/decoder/Codeword;
  .line 200
    aget-object v5, v1, p2
    const/4 v6, 2
    aput-object v5, v4, v6
    const/4 v5, 3
  .line 201
    aget-object v7, p1, p2
    aput-object v7, v4, v5
    const/4 v5, 0
    if-lez p2, :L2
    add-int/lit8 v7, p2, -1
  .line 204
    aget-object v8, p3, v7
    aput-object v8, v4, v5
    const/4 v8, 4
  .line 205
    aget-object v9, v1, v7
    aput-object v9, v4, v8
    const/4 v8, 5
  .line 206
    aget-object v7, p1, v7
    aput-object v7, v4, v8
  :L2
    if-le p2, v3, :L3
    add-int/lit8 v7, p2, -2
  .line 209
    aget-object v8, p3, v7
    const/16 v9, 8
    aput-object v8, v4, v9
    const/16 v8, 10
  .line 210
    aget-object v9, v1, v7
    aput-object v9, v4, v8
    const/16 v8, 11
  .line 211
    aget-object v7, p1, v7
    aput-object v7, v4, v8
  :L3
  .line 213
    array-length v7, p3
    sub-int/2addr v7, v3
    if-ge p2, v7, :L4
    add-int/lit8 v7, p2, 1
  .line 214
    aget-object v8, p3, v7
    aput-object v8, v4, v3
    const/4 v3, 6
  .line 215
    aget-object v8, v1, v7
    aput-object v8, v4, v3
    const/4 v3, 7
  .line 216
    aget-object v7, p1, v7
    aput-object v7, v4, v3
  :L4
  .line 218
    array-length v3, p3
    sub-int/2addr v3, v6
    if-ge p2, v3, :L5
    add-int/2addr p2, v6
  .line 219
    aget-object p3, p3, p2
    const/16 v3, 9
    aput-object p3, v4, v3
    const/16 p3, 12
  .line 220
    aget-object v1, v1, p2
    aput-object v1, v4, p3
    const/16 p3, 13
  .line 221
    aget-object p1, p1, p2
    aput-object p1, v4, p3
  :L5
    if-ge v5, v2, :L7
  .line 223
    aget-object p1, v4, v5
  .line 224
    invoke-static { v0, p1 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustRowNumber(Lcom/google/zxing/pdf417/decoder/Codeword;Lcom/google/zxing/pdf417/decoder/Codeword;)Z
    move-result p1
    if-eqz p1, :L6
    return-void
  :L6
    add-int/lit8 v5, v5, 1
    goto :L5
  :L7
    return-void
.end method

.method private adjustRowNumbersByRow()I
  .registers 3
  .line 88
    invoke-direct { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustRowNumbersFromBothRI()V
  .line 93
    invoke-direct { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustRowNumbersFromLRI()I
    move-result v0
  .line 94
    invoke-direct { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustRowNumbersFromRRI()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method private adjustRowNumbersFromBothRI()V
  .registers 8
  .line 98
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    const/4 v1, 0
    aget-object v2, v0, v1
    if-eqz v2, :L6
    iget v3, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    const/4 v4, 1
    add-int/2addr v3, v4
    aget-object v0, v0, v3
    if-nez v0, :L0
    goto :L6
  :L0
  .line 101
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v0
  .line 102
    iget-object v2, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    iget v3, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    add-int/2addr v3, v4
    aget-object v2, v2, v3
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v2
  :L1
  .line 103
    array-length v3, v0
    if-ge v1, v3, :L6
  .line 104
    aget-object v3, v0, v1
    if-eqz v3, :L5
    aget-object v5, v2, v1
    if-eqz v5, :L5
  .line 106
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v3
    aget-object v5, v2, v1
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v5
    if-ne v3, v5, :L5
    move v3, v4
  :L2
  .line 107
    iget v5, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    if-gt v3, v5, :L5
  .line 108
    iget-object v5, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    aget-object v5, v5, v3
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v5
    aget-object v5, v5, v1
    if-nez v5, :L3
    goto :L4
  :L3
  .line 112
    aget-object v6, v0, v1
    invoke-virtual { v6 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v6
    invoke-virtual { v5, v6 }, Lcom/google/zxing/pdf417/decoder/Codeword;->setRowNumber(I)V
  .line 113
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/Codeword;->hasValidRowNumber()Z
    move-result v5
    if-nez v5, :L4
  .line 114
    iget-object v5, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    aget-object v5, v5, v3
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v5
    const/4 v6, 0
    aput-object v6, v5, v1
  :L4
    add-int/lit8 v3, v3, 1
    goto :L2
  :L5
    add-int/lit8 v1, v1, 1
    goto :L1
  :L6
    return-void
.end method

.method private adjustRowNumbersFromLRI()I
  .registers 10
  .line 149
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    const/4 v1, 0
    aget-object v0, v0, v1
    if-nez v0, :L0
    return v1
  :L0
  .line 153
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v0
    move v2, v1
    move v3, v2
  :L1
  .line 154
    array-length v4, v0
    if-ge v2, v4, :L6
  .line 155
    aget-object v4, v0, v2
    if-nez v4, :L2
    goto :L5
  :L2
  .line 158
    invoke-virtual { v4 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v4
    const/4 v5, 1
    move v7, v1
    move v6, v5
  :L3
  .line 161
    iget v8, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    add-int/2addr v8, v5
    if-ge v6, v8, :L5
    const/4 v8, 2
    if-ge v7, v8, :L5
  .line 163
    iget-object v8, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    aget-object v8, v8, v6
    invoke-virtual { v8 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v8
    aget-object v8, v8, v2
    if-eqz v8, :L4
  .line 165
    invoke-static { v4, v7, v8 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustRowNumberIfValid(IILcom/google/zxing/pdf417/decoder/Codeword;)I
    move-result v7
  .line 166
    invoke-virtual { v8 }, Lcom/google/zxing/pdf417/decoder/Codeword;->hasValidRowNumber()Z
    move-result v8
    if-nez v8, :L4
    add-int/lit8 v3, v3, 1
  :L4
    add-int/lit8 v6, v6, 1
    goto :L3
  :L5
    add-int/lit8 v2, v2, 1
    goto :L1
  :L6
    return v3
.end method

.method private adjustRowNumbersFromRRI()I
  .registers 9
  .line 122
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    iget v1, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    add-int/lit8 v2, v1, 1
    aget-object v2, v0, v2
    const/4 v3, 0
    if-nez v2, :L0
    return v3
  :L0
    add-int/lit8 v1, v1, 1
  .line 126
    aget-object v0, v0, v1
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v0
    move v1, v3
    move v2, v1
  :L1
  .line 127
    array-length v4, v0
    if-ge v1, v4, :L6
  .line 128
    aget-object v4, v0, v1
    if-nez v4, :L2
    goto :L5
  :L2
  .line 131
    invoke-virtual { v4 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v4
  .line 133
    iget v5, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    add-int/lit8 v5, v5, 1
    move v6, v3
  :L3
    if-lez v5, :L5
    const/4 v7, 2
    if-ge v6, v7, :L5
  .line 136
    iget-object v7, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    aget-object v7, v7, v5
    invoke-virtual { v7 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v7
    aget-object v7, v7, v1
    if-eqz v7, :L4
  .line 138
    invoke-static { v4, v6, v7 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustRowNumberIfValid(IILcom/google/zxing/pdf417/decoder/Codeword;)I
    move-result v6
  .line 139
    invoke-virtual { v7 }, Lcom/google/zxing/pdf417/decoder/Codeword;->hasValidRowNumber()Z
    move-result v7
    if-nez v7, :L4
    add-int/lit8 v2, v2, 1
  :L4
    add-int/lit8 v5, v5, -1
    goto :L3
  :L5
    add-int/lit8 v1, v1, 1
    goto :L1
  :L6
    return v2
.end method

.method getBarcodeColumnCount()I
  .registers 2
  .line 245
    iget v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    return v0
.end method

.method getBarcodeECLevel()I
  .registers 2
  .line 253
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeMetadata:Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getErrorCorrectionLevel()I
    move-result v0
    return v0
.end method

.method getBarcodeRowCount()I
  .registers 2
  .line 249
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeMetadata:Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getRowCount()I
    move-result v0
    return v0
.end method

.method getBoundingBox()Lcom/google/zxing/pdf417/decoder/BoundingBox;
  .registers 2
  .line 261
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->boundingBox:Lcom/google/zxing/pdf417/decoder/BoundingBox;
    return-object v0
.end method

.method getDetectionResultColumn(I)Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
  .registers 3
  .line 269
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    aget-object p1, v0, p1
    return-object p1
.end method

.method getDetectionResultColumns()[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
  .registers 3
  .line 43
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-direct { p0, v0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustIndicatorColumnRowNumbers(Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;)V
  .line 44
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    iget v1, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    add-int/lit8 v1, v1, 1
    aget-object v0, v0, v1
    invoke-direct { p0, v0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustIndicatorColumnRowNumbers(Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;)V
    const/16 v0, 928
  :L0
  .line 49
    invoke-direct { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->adjustRowNumbers()I
    move-result v1
    if-lez v1, :L2
    if-lt v1, v0, :L1
    goto :L2
  :L1
    move v0, v1
    goto :L0
  :L2
  .line 51
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    return-object v0
.end method

.method setBoundingBox(Lcom/google/zxing/pdf417/decoder/BoundingBox;)V
  .registers 2
  .line 257
    iput-object p1, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->boundingBox:Lcom/google/zxing/pdf417/decoder/BoundingBox;
    return-void
.end method

.method setDetectionResultColumn(ILcom/google/zxing/pdf417/decoder/DetectionResultColumn;)V
  .registers 4
  .line 265
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    aput-object p2, v0, p1
    return-void
.end method

.method public toString()Ljava/lang/String;
  .catchall { :L1 .. :L3 } :L11
  .catchall { :L4 .. :L10 } :L11
  .catchall { :L12 .. :L13 } :L13
  .catchall { :L14 .. :L15 } :L16
  .registers 9
  .line 274
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    const/4 v1, 0
    aget-object v2, v0, v1
    if-nez v2, :L0
  .line 276
    iget v2, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    add-int/lit8 v2, v2, 1
    aget-object v2, v0, v2
  :L0
  .line 278
    new-instance v0, Ljava/util/Formatter;
    invoke-direct { v0 }, Ljava/util/Formatter;-><init>()V
    move v3, v1
  :L1
  .line 279
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v4
    array-length v4, v4
    if-ge v3, v4, :L9
  .line 280
    const-string v4, "CW %3d:"
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v0, v4, v5 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    move v4, v1
  :L2
  .line 281
    iget v5, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->barcodeColumnCount:I
    add-int/lit8 v5, v5, 2
    if-ge v4, v5, :L8
  .line 282
    iget-object v5, p0, Lcom/google/zxing/pdf417/decoder/DetectionResult;->detectionResultColumns:[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    aget-object v5, v5, v4
  :L3
    const-string v6, "    |   "
    if-nez v5, :L5
  :L4
  .line 283
    new-array v5, v1, [Ljava/lang/Object;
    invoke-virtual { v0, v6, v5 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    goto :L7
  :L5
  .line 286
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v5
    aget-object v5, v5, v3
    if-nez v5, :L6
  .line 288
    new-array v5, v1, [Ljava/lang/Object;
    invoke-virtual { v0, v6, v5 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    goto :L7
  :L6
  .line 291
    const-string v6, " %3d|%3d"
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v7
    invoke-static { v7 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getValue()I
    move-result v5
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    filled-new-array { v7, v5 }, [Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v0, v6, v5 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
  :L7
    add-int/lit8 v4, v4, 1
    goto :L2
  :L8
  .line 293
    const-string v4, "%n"
    new-array v5, v1, [Ljava/lang/Object;
    invoke-virtual { v0, v4, v5 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    add-int/lit8 v3, v3, 1
    goto :L1
  :L9
  .line 295
    invoke-virtual { v0 }, Ljava/util/Formatter;->toString()Ljava/lang/String;
    move-result-object v1
  :L10
  .line 296
    invoke-virtual { v0 }, Ljava/util/Formatter;->close()V
    return-object v1
  :L11
    move-exception v1
  :L12
  .line 278
    throw v1
  :L13
    move-exception v2
  :L14
  .line 296
    invoke-virtual { v0 }, Ljava/util/Formatter;->close()V
  :L15
    goto :L17
  :L16
    move-exception v0
    invoke-virtual { v1, v0 }, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
  :L17
    throw v2
.end method
