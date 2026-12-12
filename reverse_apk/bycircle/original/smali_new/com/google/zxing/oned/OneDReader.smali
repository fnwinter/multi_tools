.class public abstract Lcom/google/zxing/oned/OneDReader;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Reader;
.source "OneDReader.java"

.method public constructor <init>()V
  .registers 1
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private doDecode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/BinaryBitmap;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L9 .. :L10 } :L29
  .catch Lcom/google/zxing/ReaderException; { :L13 .. :L14 } :L27
  .catch Lcom/google/zxing/ReaderException; { :L15 .. :L16 } :L25
  .catch Lcom/google/zxing/ReaderException; { :L17 .. :L18 } :L23
  .catch Lcom/google/zxing/ReaderException; { :L19 .. :L20 } :L24
  .catch Lcom/google/zxing/ReaderException; { :L21 .. :L22 } :L28
  .registers 24
    move-object/from16 v0, p2
  .line 105
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/BinaryBitmap;->getWidth()I
    move-result v1
  .line 106
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/BinaryBitmap;->getHeight()I
    move-result v2
  .line 107
    new-instance v3, Lcom/google/zxing/common/BitArray;
    invoke-direct { v3, v1 }, Lcom/google/zxing/common/BitArray;-><init>(I)V
    const/4 v5, 1
    if-eqz v0, :L0
  .line 109
    sget-object v6, Lcom/google/zxing/DecodeHintType;->TRY_HARDER:Lcom/google/zxing/DecodeHintType;
    invoke-interface { v0, v6 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L0
    move v6, v5
    goto :L1
  :L0
    const/4 v6, 0
  :L1
    if-eqz v6, :L2
    const/16 v7, 8
    goto :L3
  :L2
    const/4 v7, 5
  :L3
    shr-int v7, v2, v7
  .line 110
    invoke-static { v5, v7 }, Ljava/lang/Math;->max(II)I
    move-result v7
    if-eqz v6, :L4
    move v6, v2
    goto :L5
  :L4
    const/16 v6, 15
  :L5
  .line 118
    div-int/lit8 v8, v2, 2
    const/4 v9, 0
  :L6
    if-ge v9, v6, :L30
    add-int/lit8 v10, v9, 1
  .line 122
    div-int/lit8 v11, v10, 2
    and-int/lit8 v9, v9, 1
    if-nez v9, :L7
    goto :L8
  :L7
    neg-int v11, v11
  :L8
    mul-int/2addr v11, v7
    add-int/2addr v11, v8
    if-ltz v11, :L30
    if-ge v11, v2, :L30
    move-object/from16 v9, p1
  :L9
  .line 132
    invoke-virtual { v9, v11, v3 }, Lcom/google/zxing/BinaryBitmap;->getBlackRow(ILcom/google/zxing/common/BitArray;)Lcom/google/zxing/common/BitArray;
    move-result-object v3
  :L10
    const/4 v12, 0
  :L11
    const/4 v13, 2
    if-ge v12, v13, :L29
    if-ne v12, v5, :L12
  .line 141
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitArray;->reverse()V
    if-eqz v0, :L12
  .line 146
    sget-object v13, Lcom/google/zxing/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/google/zxing/DecodeHintType;
    invoke-interface { v0, v13 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v13
    if-eqz v13, :L12
  .line 147
    new-instance v13, Ljava/util/EnumMap;
    const-class v14, Lcom/google/zxing/DecodeHintType;
    invoke-direct { v13, v14 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
  .line 148
    invoke-interface { v13, v0 }, Ljava/util/Map;->putAll(Ljava/util/Map;)V
  .line 149
    sget-object v0, Lcom/google/zxing/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/google/zxing/DecodeHintType;
    invoke-interface { v13, v0 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    move-object v0, v13
  :L12
    move-object/from16 v13, p0
  :L13
  .line 155
    invoke-virtual { v13, v11, v3, v0 }, Lcom/google/zxing/oned/OneDReader;->decodeRow(ILcom/google/zxing/common/BitArray;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object v14
    if-ne v12, v5, :L26
  .line 159
    sget-object v15, Lcom/google/zxing/ResultMetadataType;->ORIENTATION:Lcom/google/zxing/ResultMetadataType;
  :L14
    const/16 v16, 180
    const/16 v17, 0
  :L15
    invoke-static/range { v16 .. v16 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v14, v15, v4 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 161
    invoke-virtual { v14 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v4
    if-eqz v4, :L26
  .line 163
    new-instance v15, Lcom/google/zxing/ResultPoint;
  :L16
    move/from16 v16, v5
    int-to-float v5, v1
  :L17
    aget-object v18, v4, v17
    invoke-virtual/range { v18 .. v18 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v18
  :L18
    sub-float v18, v5, v18
    const/high16 v19, 16256
    move-object/from16 p2, v0
    sub-float v0, v18, v19
  :L19
    aget-object v18, v4, v17
  :L20
    move/from16 v20, v1
  :L21
    invoke-virtual/range { v18 .. v18 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    invoke-direct { v15, v0, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v15, v4, v17
  .line 164
    new-instance v0, Lcom/google/zxing/ResultPoint;
    aget-object v1, v4, v16
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v1
    sub-float/2addr v5, v1
    sub-float v5, v5, v19
    aget-object v1, v4, v16
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    invoke-direct { v0, v5, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v0, v4, v16
  :L22
    goto :L26
  :L23
    move-object/from16 p2, v0
  :L24
    move/from16 v20, v1
    goto :L28
  :L25
    move-object/from16 p2, v0
    move/from16 v20, v1
    move/from16 v16, v5
    goto :L28
  :L26
    return-object v14
  :L27
    move-object/from16 p2, v0
    move/from16 v20, v1
    move/from16 v16, v5
    const/16 v17, 0
  :L28
    add-int/lit8 v12, v12, 1
    move-object/from16 v0, p2
    move/from16 v5, v16
    move/from16 v1, v20
    goto/16 :L11
  :L29
    move-object/from16 v13, p0
    move/from16 v20, v1
    move/from16 v16, v5
    const/16 v17, 0
    move v9, v10
    move/from16 v5, v16
    move/from16 v1, v20
    goto/16 :L6
  :L30
    move-object/from16 v13, p0
  .line 174
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method

.method protected static patternMatchVariance([I[IF)F
  .registers 12
  .line 252
    array-length v0, p0
    const/4 v1, 0
    move v2, v1
    move v3, v2
    move v4, v3
  :L0
    if-ge v2, v0, :L1
  .line 256
    aget v5, p0, v2
    add-int/2addr v3, v5
  .line 257
    aget v5, p1, v2
    add-int/2addr v4, v5
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    const/high16 v2, 32640
    if-ge v3, v4, :L2
    return v2
  :L2
    int-to-float v3, v3
    int-to-float v4, v4
    div-float v4, v3, v4
    mul-float/2addr p2, v4
    const/4 v5, 0
  :L3
    if-ge v1, v0, :L7
  .line 270
    aget v6, p0, v1
  .line 271
    aget v7, p1, v1
    int-to-float v7, v7
    mul-float/2addr v7, v4
    int-to-float v6, v6
    cmpl-float v8, v6, v7
    if-lez v8, :L4
    sub-float/2addr v6, v7
    goto :L5
  :L4
    sub-float v6, v7, v6
  :L5
    cmpl-float v7, v6, p2
    if-lez v7, :L6
    return v2
  :L6
    add-float/2addr v5, v6
    add-int/lit8 v1, v1, 1
    goto :L3
  :L7
    div-float/2addr v5, v3
    return v5
.end method

.method protected static recordPattern(Lcom/google/zxing/common/BitArray;I[I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 9
  .line 193
    array-length v0, p2
    const/4 v1, 0
  .line 194
    invoke-static { p2, v1, v0, v1 }, Ljava/util/Arrays;->fill([IIII)V
  .line 195
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v2
    if-ge p1, v2, :L7
  .line 199
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v3
    const/4 v4, 1
    xor-int/2addr v3, v4
  :L0
    if-ge p1, v2, :L4
  .line 203
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v5
    if-eq v5, v3, :L1
  .line 204
    aget v5, p2, v1
    add-int/2addr v5, v4
    aput v5, p2, v1
    goto :L3
  :L1
    add-int/lit8 v1, v1, 1
    if-ne v1, v0, :L2
    goto :L4
  :L2
  .line 209
    aput v4, p2, v1
    xor-int/lit8 v3, v3, 1
  :L3
    add-int/lit8 p1, p1, 1
    goto :L0
  :L4
    if-eq v1, v0, :L6
    sub-int/2addr v0, v4
    if-ne v1, v0, :L5
    if-ne p1, v2, :L5
    goto :L6
  :L5
  .line 218
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L6
    return-void
  :L7
  .line 197
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method protected static recordPatternInReverse(Lcom/google/zxing/common/BitArray;I[I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 6
  .line 225
    array-length v0, p2
  .line 226
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
  :L0
    if-lez p1, :L1
    if-ltz v0, :L1
    add-int/lit8 p1, p1, -1
  .line 228
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v2
    if-eq v2, v1, :L0
    add-int/lit8 v0, v0, -1
    xor-int/lit8 v1, v1, 1
    goto :L0
  :L1
    if-gez v0, :L2
    add-int/lit8 p1, p1, 1
  .line 236
    invoke-static { p0, p1, p2 }, Lcom/google/zxing/oned/OneDReader;->recordPattern(Lcom/google/zxing/common/BitArray;I[I)V
    return-void
  :L2
  .line 234
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method public decode(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 46
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/OneDReader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
.end method

.method public decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/BinaryBitmap;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L0 .. :L1 } :L2
  .registers 8
  :L0
  .line 54
    invoke-direct { p0, p1, p2 }, Lcom/google/zxing/oned/OneDReader;->doDecode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception v0
    if-eqz p2, :L6
  .line 56
    sget-object v1, Lcom/google/zxing/DecodeHintType;->TRY_HARDER:Lcom/google/zxing/DecodeHintType;
    invoke-interface { p2, v1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L6
  .line 57
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->isRotateSupported()Z
    move-result v1
    if-eqz v1, :L6
  .line 58
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->rotateCounterClockwise()Lcom/google/zxing/BinaryBitmap;
    move-result-object p1
  .line 59
    invoke-direct { p0, p1, p2 }, Lcom/google/zxing/oned/OneDReader;->doDecode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p2
  .line 61
    invoke-virtual { p2 }, Lcom/google/zxing/Result;->getResultMetadata()Ljava/util/Map;
    move-result-object v0
    const/16 v1, 270
    if-eqz v0, :L3
  .line 63
    sget-object v2, Lcom/google/zxing/ResultMetadataType;->ORIENTATION:Lcom/google/zxing/ResultMetadataType;
    invoke-interface { v0, v2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L3
  .line 65
    sget-object v2, Lcom/google/zxing/ResultMetadataType;->ORIENTATION:Lcom/google/zxing/ResultMetadataType;
  .line 66
    invoke-interface { v0, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    add-int/2addr v0, v1
    rem-int/lit16 v1, v0, 360
  :L3
  .line 68
    sget-object v0, Lcom/google/zxing/ResultMetadataType;->ORIENTATION:Lcom/google/zxing/ResultMetadataType;
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p2, v0, v1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 70
    invoke-virtual { p2 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v0
    if-eqz v0, :L5
  .line 72
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->getHeight()I
    move-result p1
    const/4 v1, 0
  :L4
  .line 73
    array-length v2, v0
    if-ge v1, v2, :L5
  .line 74
    new-instance v2, Lcom/google/zxing/ResultPoint;
    int-to-float v3, p1
    aget-object v4, v0, v1
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v4
    sub-float/2addr v3, v4
    const/high16 v4, 16256
    sub-float/2addr v3, v4
    aget-object v4, v0, v1
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v4
    invoke-direct { v2, v3, v4 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v2, v0, v1
    add-int/lit8 v1, v1, 1
    goto :L4
  :L5
    return-object p2
  :L6
  .line 79
    throw v0
.end method

.method public abstract decodeRow(ILcom/google/zxing/common/BitArray;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/google/zxing/common/BitArray;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/ChecksumException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
.end method

.method public reset()V
  .registers 1
    return-void
.end method
