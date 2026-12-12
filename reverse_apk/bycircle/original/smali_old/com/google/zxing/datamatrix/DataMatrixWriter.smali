.class public final Lcom/google/zxing/datamatrix/DataMatrixWriter;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Writer;
.source "DataMatrixWriter.java"

.method public constructor <init>()V
  .registers 1
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static convertByteMatrixToBitMatrix(Lcom/google/zxing/qrcode/encoder/ByteMatrix;II)Lcom/google/zxing/common/BitMatrix;
  .registers 13
  .line 186
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v0
  .line 187
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v1
  .line 188
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 189
    invoke-static { p2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 191
    div-int v4, v2, v0
    div-int v5, v3, v1
    invoke-static { v4, v5 }, Ljava/lang/Math;->min(II)I
    move-result v4
    mul-int v5, v0, v4
    sub-int/2addr v2, v5
  .line 193
    div-int/lit8 v2, v2, 2
    mul-int v5, v1, v4
    sub-int/2addr v3, v5
  .line 194
    div-int/lit8 v3, v3, 2
    const/4 v5, 0
    if-lt p2, v1, :L1
    if-ge p1, v0, :L0
    goto :L1
  :L0
  .line 204
    new-instance v6, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v6, p1, p2 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    goto :L2
  :L1
  .line 202
    new-instance v6, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v6, v0, v1 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    move v2, v5
    move v3, v2
  :L2
  .line 207
    invoke-virtual { v6 }, Lcom/google/zxing/common/BitMatrix;->clear()V
    move p1, v5
  :L3
    if-ge p1, v1, :L7
    move v7, v2
    move p2, v5
  :L4
    if-ge p2, v0, :L6
  .line 211
    invoke-virtual { p0, p2, p1 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->get(II)B
    move-result v8
    const/4 v9, 1
    if-ne v8, v9, :L5
  .line 212
    invoke-virtual { v6, v7, v3, v4, v4 }, Lcom/google/zxing/common/BitMatrix;->setRegion(IIII)V
  :L5
    add-int/lit8 p2, p2, 1
    add-int/2addr v7, v4
    goto :L4
  :L6
    add-int/lit8 p1, p1, 1
    add-int/2addr v3, v4
    goto :L3
  :L7
    return-object v6
.end method

.method private static encodeLowLevel(Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;Lcom/google/zxing/datamatrix/encoder/SymbolInfo;II)Lcom/google/zxing/common/BitMatrix;
  .registers 16
  .line 129
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolDataWidth()I
    move-result v0
  .line 130
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolDataHeight()I
    move-result v1
  .line 132
    new-instance v2, Lcom/google/zxing/qrcode/encoder/ByteMatrix;
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolWidth()I
    move-result v3
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolHeight()I
    move-result v4
    invoke-direct { v2, v3, v4 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;-><init>(II)V
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L0
    if-ge v4, v1, :L17
  .line 139
    iget v6, p1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixHeight:I
    rem-int v6, v4, v6
    const/4 v7, 1
    if-nez v6, :L5
    move v6, v3
    move v8, v6
  :L1
  .line 141
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolWidth()I
    move-result v9
    if-ge v6, v9, :L4
  .line 142
    rem-int/lit8 v9, v6, 2
    if-nez v9, :L2
    move v9, v7
    goto :L3
  :L2
    move v9, v3
  :L3
    invoke-virtual { v2, v8, v5, v9 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(IIZ)V
    add-int/2addr v8, v7
    add-int/lit8 v6, v6, 1
    goto :L1
  :L4
    add-int/lit8 v5, v5, 1
  :L5
    move v6, v3
    move v8, v6
  :L6
    if-ge v6, v0, :L12
  .line 150
    iget v9, p1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixWidth:I
    rem-int v9, v6, v9
    if-nez v9, :L7
  .line 151
    invoke-virtual { v2, v8, v5, v7 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(IIZ)V
    add-int/lit8 v8, v8, 1
  :L7
  .line 154
    invoke-virtual { p0, v6, v4 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->getBit(II)Z
    move-result v9
    invoke-virtual { v2, v8, v5, v9 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(IIZ)V
    add-int/lit8 v9, v8, 1
  .line 157
    iget v10, p1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixWidth:I
    rem-int v10, v6, v10
    iget v11, p1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixWidth:I
    sub-int/2addr v11, v7
    if-ne v10, v11, :L10
  .line 158
    rem-int/lit8 v10, v4, 2
    if-nez v10, :L8
    move v10, v7
    goto :L9
  :L8
    move v10, v3
  :L9
    invoke-virtual { v2, v9, v5, v10 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(IIZ)V
    add-int/lit8 v8, v8, 2
    goto :L11
  :L10
    move v8, v9
  :L11
    add-int/lit8 v6, v6, 1
    goto :L6
  :L12
    add-int/lit8 v6, v5, 1
  .line 164
    iget v8, p1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixHeight:I
    rem-int v8, v4, v8
    iget v9, p1, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->matrixHeight:I
    sub-int/2addr v9, v7
    if-ne v8, v9, :L15
    move v8, v3
    move v9, v8
  :L13
  .line 166
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolWidth()I
    move-result v10
    if-ge v8, v10, :L14
  .line 167
    invoke-virtual { v2, v9, v6, v7 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(IIZ)V
    add-int/2addr v9, v7
    add-int/lit8 v8, v8, 1
    goto :L13
  :L14
    add-int/lit8 v5, v5, 2
    goto :L16
  :L15
    move v5, v6
  :L16
    add-int/lit8 v4, v4, 1
    goto :L0
  :L17
  .line 174
    invoke-static { v2, p2, p3 }, Lcom/google/zxing/datamatrix/DataMatrixWriter;->convertByteMatrixToBitMatrix(Lcom/google/zxing/qrcode/encoder/ByteMatrix;II)Lcom/google/zxing/common/BitMatrix;
    move-result-object p0
    return-object p0
.end method

.method public encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;II)Lcom/google/zxing/common/BitMatrix;
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p3
    move v4, p4
  .line 45
    invoke-virtual/range { v0 .. v5 }, Lcom/google/zxing/datamatrix/DataMatrixWriter;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    return-object p1
.end method

.method public encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/google/zxing/BarcodeFormat;",
      "II",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;)",
      "Lcom/google/zxing/common/BitMatrix;"
    }
  .end annotation
  .registers 12
  .line 51
    invoke-virtual { p1 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L15
  .line 55
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->DATA_MATRIX:Lcom/google/zxing/BarcodeFormat;
    if-ne p2, v0, :L14
    if-ltz p3, :L13
    if-ltz p4, :L13
  .line 64
    sget-object p2, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->FORCE_NONE:Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    const/4 v0, 0
    if-eqz p5, :L4
  .line 68
    sget-object v1, Lcom/google/zxing/EncodeHintType;->DATA_MATRIX_SHAPE:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    if-eqz v1, :L0
    move-object p2, v1
  :L0
  .line 73
    sget-object v1, Lcom/google/zxing/EncodeHintType;->MIN_SIZE:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/Dimension;
    if-eqz v1, :L1
    goto :L2
  :L1
    move-object v1, v0
  :L2
  .line 78
    sget-object v2, Lcom/google/zxing/EncodeHintType;->MAX_SIZE:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/zxing/Dimension;
    if-eqz v2, :L3
    goto :L5
  :L3
    move-object v2, v0
    goto :L5
  :L4
    move-object v1, v0
    move-object v2, v1
  :L5
    const/4 v3, 0
    const/4 v4, 1
    if-eqz p5, :L10
  .line 88
    sget-object v5, Lcom/google/zxing/EncodeHintType;->DATA_MATRIX_COMPACT:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v5 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L10
    sget-object v5, Lcom/google/zxing/EncodeHintType;->DATA_MATRIX_COMPACT:Lcom/google/zxing/EncodeHintType;
  .line 89
    invoke-interface { p5, v5 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L10
  .line 92
    sget-object v5, Lcom/google/zxing/EncodeHintType;->GS1_FORMAT:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v5 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L6
    sget-object v5, Lcom/google/zxing/EncodeHintType;->GS1_FORMAT:Lcom/google/zxing/EncodeHintType;
  .line 93
    invoke-interface { p5, v5 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L6
    move v3, v4
  :L6
  .line 96
    sget-object v5, Lcom/google/zxing/EncodeHintType;->CHARACTER_SET:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v5 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L7
  .line 98
    sget-object v0, Lcom/google/zxing/EncodeHintType;->CHARACTER_SET:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p5
    invoke-virtual { p5 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p5
    invoke-static { p5 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
  :L7
    if-eqz v3, :L8
    const/16 p5, 29
    goto :L9
  :L8
    const/4 p5, -1
  :L9
  .line 100
    invoke-static { p1, v0, p5, p2 }, Lcom/google/zxing/datamatrix/encoder/MinimalEncoder;->encodeHighLevel(Ljava/lang/String;Ljava/nio/charset/Charset;ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;)Ljava/lang/String;
    move-result-object p1
    goto :L12
  :L10
    if-eqz p5, :L11
  .line 102
    sget-object v0, Lcom/google/zxing/EncodeHintType;->FORCE_C40:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v0 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L11
    sget-object v0, Lcom/google/zxing/EncodeHintType;->FORCE_C40:Lcom/google/zxing/EncodeHintType;
  .line 103
    invoke-interface { p5, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p5
    invoke-virtual { p5 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p5
    invoke-static { p5 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result p5
    if-eqz p5, :L11
    move v3, v4
  :L11
  .line 104
    invoke-static { p1, p2, v1, v2, v3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->encodeHighLevel(Ljava/lang/String;Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Lcom/google/zxing/Dimension;Lcom/google/zxing/Dimension;Z)Ljava/lang/String;
    move-result-object p1
  :L12
  .line 107
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p5
    invoke-static { p5, p2, v1, v2, v4 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->lookup(ILcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Lcom/google/zxing/Dimension;Lcom/google/zxing/Dimension;Z)Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object p2
  .line 110
    invoke-static { p1, p2 }, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->encodeECC200(Ljava/lang/String;Lcom/google/zxing/datamatrix/encoder/SymbolInfo;)Ljava/lang/String;
    move-result-object p1
  .line 113
    new-instance p5, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;
  .line 114
    invoke-virtual { p2 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolDataWidth()I
    move-result v0
    invoke-virtual { p2 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getSymbolDataHeight()I
    move-result v1
    invoke-direct { p5, p1, v0, v1 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;-><init>(Ljava/lang/CharSequence;II)V
  .line 115
    invoke-virtual { p5 }, Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;->place()V
  .line 118
    invoke-static { p5, p2, p3, p4 }, Lcom/google/zxing/datamatrix/DataMatrixWriter;->encodeLowLevel(Lcom/google/zxing/datamatrix/encoder/DefaultPlacement;Lcom/google/zxing/datamatrix/encoder/SymbolInfo;II)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    return-object p1
  :L13
  .line 60
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p5, "Requested dimensions can't be negative: "
    invoke-direct { p2, p5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const/16 p3, 120
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L14
  .line 56
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string p4, "Can only encode DATA_MATRIX, but got "
    invoke-direct { p3, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L15
  .line 52
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Found empty contents"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
