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
  .registers 26
    move-object/from16 v0, p1
    move/from16 v5, p4
    move/from16 v6, p5
    move/from16 v8, p6
    const/4 v1, 4
    if-le v8, v1, :L0
    goto/16 :L18
  :L0
    move-object/from16 v1, p0
  :L1
  .line 86
    iget-object v2, v1, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->delegate:Lcom/google/zxing/Reader;
    move-object/from16 v3, p2
    invoke-interface { v2, v0, v3 }, Lcom/google/zxing/Reader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object v2
  :L2
  .line 91
    invoke-interface/range { p3 .. p3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L3
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v7
    if-eqz v7, :L4
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/google/zxing/Result;
  .line 92
    invoke-virtual { v7 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v2 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v7, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L3
    move-object/from16 v7, p3
    goto :L5
  :L4
  .line 98
    invoke-static { v2, v5, v6 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->translateResultPoints(Lcom/google/zxing/Result;II)Lcom/google/zxing/Result;
    move-result-object v4
    move-object/from16 v7, p3
    invoke-interface { v7, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L5
  .line 100
    invoke-virtual { v2 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v2
    if-eqz v2, :L18
  .line 101
    array-length v4, v2
    if-nez v4, :L6
    goto/16 :L18
  :L6
  .line 104
    invoke-virtual { v0 }, Lcom/google/zxing/BinaryBitmap;->getWidth()I
    move-result v9
  .line 105
    invoke-virtual { v0 }, Lcom/google/zxing/BinaryBitmap;->getHeight()I
    move-result v10
    int-to-float v4, v9
    int-to-float v11, v10
  .line 110
    array-length v12, v2
    const/4 v13, 0
    move v15, v13
    const/4 v14, 0
  :L7
    if-ge v14, v12, :L13
    aget-object v16, v2, v14
    if-nez v16, :L8
    goto :L12
  :L8
  .line 114
    invoke-virtual/range { v16 .. v16 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v17
  .line 115
    invoke-virtual/range { v16 .. v16 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v16
    cmpg-float v18, v17, v4
    if-gez v18, :L9
    move/from16 v4, v17
  :L9
    cmpg-float v18, v16, v11
    if-gez v18, :L10
    move/from16 v11, v16
  :L10
    cmpl-float v18, v17, v13
    if-lez v18, :L11
    move/from16 v13, v17
  :L11
    cmpl-float v17, v16, v15
    if-lez v17, :L12
    move/from16 v15, v16
  :L12
    add-int/lit8 v14, v14, 1
    goto :L7
  :L13
    const/high16 v12, 17096
    cmpl-float v2, v4, v12
    if-lez v2, :L14
    float-to-int v2, v4
    const/4 v14, 0
  .line 132
    invoke-virtual { v0, v14, v14, v2, v10 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v2
    add-int/lit8 v7, v8, 1
    move-object/from16 v4, p3
    invoke-direct/range { v1 .. v7 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
    goto :L15
  :L14
    const/4 v14, 0
  :L15
    cmpl-float v1, v11, v12
    if-lez v1, :L16
    float-to-int v1, v11
  .line 139
    invoke-virtual { v0, v14, v14, v9, v1 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v2
    add-int/lit8 v7, v8, 1
    move-object/from16 v1, p0
    move-object/from16 v3, p2
    move-object/from16 v4, p3
    move/from16 v5, p4
    move/from16 v6, p5
    invoke-direct/range { v1 .. v7 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
  :L16
    add-int/lit8 v1, v9, -100
    int-to-float v1, v1
    cmpg-float v1, v13, v1
    if-gez v1, :L17
    float-to-int v1, v13
    sub-int v2, v9, v1
    const/4 v14, 0
  .line 146
    invoke-virtual { v0, v1, v14, v2, v10 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v2
    add-int v5, p4, v1
    add-int/lit8 v7, v8, 1
    move-object/from16 v1, p0
    move-object/from16 v3, p2
    move-object/from16 v4, p3
    move/from16 v6, p5
    invoke-direct/range { v1 .. v7 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
  :L17
    add-int/lit8 v1, v10, -100
    int-to-float v1, v1
    cmpg-float v1, v15, v1
    if-gez v1, :L18
    float-to-int v1, v15
    sub-int/2addr v10, v1
    const/4 v14, 0
  .line 153
    invoke-virtual { v0, v14, v1, v9, v10 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v0
    add-int v5, p5, v1
    add-int/lit8 v6, v8, 1
    move-object/from16 v2, p2
    move-object/from16 v3, p3
    move/from16 v4, p4
    move-object v1, v0
    move-object/from16 v0, p0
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
    new-instance v2, Lcom/google/zxing/Result;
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
    invoke-direct/range { v2 .. v9 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[BI[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;J)V
  .line 178
    invoke-virtual { p0 }, Lcom/google/zxing/Result;->getResultMetadata()Ljava/util/Map;
    move-result-object p0
    invoke-virtual { v2, p0 }, Lcom/google/zxing/Result;->putAllMetadata(Ljava/util/Map;)V
    return-object v2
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
  .registers 10
  .line 66
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
    const/4 v5, 0
    const/4 v6, 0
    const/4 v4, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
  .line 67
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->doDecodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Ljava/util/List;III)V
  .line 68
    invoke-interface { v3 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-nez p1, :L0
  .line 71
    sget-object p1, Lcom/google/zxing/multi/GenericMultipleBarcodeReader;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;
    invoke-interface { v3, p1 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Lcom/google/zxing/Result;
    return-object p1
  :L0
  .line 69
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method
