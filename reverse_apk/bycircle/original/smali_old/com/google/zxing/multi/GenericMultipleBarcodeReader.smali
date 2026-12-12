.class public final Lcom/google/zxing/multi/GenericMultipleBarcodeReader;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/multi/MultipleBarcodeReader;
.source "GenericMultipleBarcodeReader.java"

.field final static EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;

.field private final static MAX_DEPTH:I = 4

.field private final static MIN_DIMENSION_TO_RECUR:I = 100

.field private final delegate:Lcom/google/zxing/Reader;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 50
    new-array v0, v0, [Lcom/google/zxing/Result;
    sput-object v0, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;
    return-void
.end method

.method public constructor <init>(Lcom/google/zxing/Reader;)V
  .registers 2
  .line 54
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 55
    iput-object p1, p0, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->delegate:Lcom/google/zxing/Reader;
    return-void
.end method

.method private doDecodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/BinaryBitmap;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;",
      "Ljava/util/List<",
      "Lcom/google/zxing/Result;",
      ">;III)V"
    }
  .end annotation
  .catch Lcom/google/zxing/ReaderException; { :L1 .. :L2 } :L18
  .registers 27
    move-object/from16 v0, p1
    move/from16 v8, p4
    move/from16 v9, p5
    move/from16 v10, p6
    const/4 v1, 4
    if-le v10, v1, :L0
    return-void
  :L0
    move-object/from16 v11, p0
  :L1
  .line 86
    iget-object v1, v11, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->delegate:Lcom/google/zxing/Reader;
    move-object/from16 v12, p2
    invoke-interface { v1, v0, v12 }, Lcom/google/zxing/Reader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object v1
  :L2
  .line 91
    invoke-interface/range { p3 .. p3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L4
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/zxing/Result;
  .line 92
    invoke-virtual { v3 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L3
    move-object/from16 v13, p3
    goto :L5
  :L4
  .line 98
    invoke-static { v1, v8, v9 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->translateResultPoints(Lcom/google/zxing/Result;II)Lcom/google/zxing/Result;
    move-result-object v2
    move-object/from16 v13, p3
    invoke-interface { v13, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L5
  .line 100
    invoke-virtual { v1 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v1
    if-eqz v1, :L18
  .line 101
    array-length v2, v1
    if-nez v2, :L6
    goto/16 :L18
  :L6
  .line 104
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/BinaryBitmap;->getWidth()I
    move-result v14
  .line 105
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/BinaryBitmap;->getHeight()I
    move-result v15
    int-to-float v2, v14
    int-to-float v3, v15
  .line 110
    array-length v4, v1
    const/4 v5, 0
    move v6, v3
    move v3, v5
    const/4 v7, 0
  :L7
    if-ge v7, v4, :L13
    aget-object v17, v1, v7
    if-nez v17, :L8
    goto :L12
  :L8
  .line 114
    invoke-virtual/range { v17 .. v17 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v18
  .line 115
    invoke-virtual/range { v17 .. v17 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v17
    cmpg-float v19, v18, v2
    if-gez v19, :L9
    move/from16 v2, v18
  :L9
    cmpg-float v19, v17, v6
    if-gez v19, :L10
    move/from16 v6, v17
  :L10
    cmpl-float v19, v18, v5
    if-lez v19, :L11
    move/from16 v5, v18
  :L11
    cmpl-float v18, v17, v3
    if-lez v18, :L12
    move/from16 v3, v17
  :L12
    add-int/lit8 v7, v7, 1
    goto :L7
  :L13
    const/high16 v17, 17096
    cmpl-float v1, v2, v17
    if-lez v1, :L14
    float-to-int v1, v2
    const/4 v7, 0
  .line 132
    invoke-virtual { v0, v7, v7, v1, v15 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v2
    add-int/lit8 v16, v10, 1
    move-object/from16 v1, p0
    move v4, v3
    move-object/from16 v3, p2
    move v11, v4
    move-object/from16 v4, p3
    move v12, v5
    move/from16 v5, p4
    move v13, v6
    move/from16 v6, p5
    move v9, v7
    move/from16 v7, v16
    invoke-direct/range { v1 .. v7 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
    goto :L15
  :L14
    move v11, v3
    move v12, v5
    move v13, v6
    const/4 v9, 0
  :L15
    cmpl-float v1, v13, v17
    if-lez v1, :L16
    float-to-int v1, v13
  .line 139
    invoke-virtual { v0, v9, v9, v14, v1 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v2
    add-int/lit8 v7, v10, 1
    move-object/from16 v1, p0
    move-object/from16 v3, p2
    move-object/from16 v4, p3
    move/from16 v5, p4
    move/from16 v6, p5
    invoke-direct/range { v1 .. v7 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
  :L16
    add-int/lit8 v1, v14, -100
    int-to-float v1, v1
    cmpg-float v1, v12, v1
    if-gez v1, :L17
    float-to-int v1, v12
    sub-int v2, v14, v1
  .line 146
    invoke-virtual { v0, v1, v9, v2, v15 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v2
    add-int v5, v8, v1
    add-int/lit8 v7, v10, 1
    move-object/from16 v1, p0
    move-object/from16 v3, p2
    move-object/from16 v4, p3
    move/from16 v6, p5
    invoke-direct/range { v1 .. v7 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
  :L17
    add-int/lit8 v1, v15, -100
    int-to-float v1, v1
    cmpg-float v1, v11, v1
    if-gez v1, :L18
    float-to-int v1, v11
    sub-int/2addr v15, v1
  .line 153
    invoke-virtual { v0, v9, v1, v14, v15 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v2
    add-int v5, p5, v1
    add-int/lit8 v6, v10, 1
    move-object/from16 v0, p0
    move-object v1, v2
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move/from16 v4, p4
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
  :L18
    return-void
.end method

.method private static translateResultPoints(Lcom/google/zxing/Result;II)Lcom/google/zxing/Result;
  .registers 13
  .line 161
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v0
    if-nez v0, :L0
    return-object p0
  :L0
  .line 165
    array-length v1, v0
    new-array v6, v1, [Lcom/google/zxing/ResultPoint;
    const/4 v1, 0
  :L1
  .line 166
    array-length v2, v0
    if-ge v1, v2, :L3
  .line 167
    aget-object v2, v0, v1
    if-eqz v2, :L2
  .line 169
    new-instance v3, Lcom/google/zxing/ResultPoint;
    invoke-virtual { v2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v4
    int-to-float v5, p1
    add-float/2addr v4, v5
    invoke-virtual { v2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v2
    int-to-float v5, p2
    add-float/2addr v2, v5
    invoke-direct { v3, v4, v2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v3, v6, v1
  :L2
    add-int/lit8 v1, v1, 1
    goto :L1
  :L3
  .line 172
    new-instance p1, Lcom/google/zxing/Result;
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object v3
  .line 173
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getRawBytes()[B
    move-result-object v4
  .line 174
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getNumBits()I
    move-result v5
  .line 176
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;
    move-result-object v7
  .line 177
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getTimestamp()J
    move-result-wide v8
    move-object v2, p1
    invoke-direct/range { v2 .. v9 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[BI[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;J)V
  .line 178
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getResultMetadata()Ljava/util/Map;
    move-result-object p0
    invoke-virtual { p1, p0 }, Lcom/google/zxing/Result;->putAllMetadata(Ljava/util/Map;)V
    return-object p1
.end method

.method public decodeMultiple(Lcom/google/zxing/BinaryBitmap;)[Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 60
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->decodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)[Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
.end method

.method public decodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)[Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/BinaryBitmap;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)[",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 11
  .line 66
    new-instance v7, Ljava/util/ArrayList;
    invoke-direct { v7 }, Ljava/util/ArrayList;-><init>()V
    const/4 v5, 0
    const/4 v6, 0
    const/4 v4, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, v7
  .line 67
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
  .line 68
    invoke-interface { v7 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-nez p1, :L0
  .line 71
    sget-object p1, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;
    invoke-interface { v7, p1 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Lcom/google/zxing/Result;
    return-object p1
  :L0
  .line 69
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method
