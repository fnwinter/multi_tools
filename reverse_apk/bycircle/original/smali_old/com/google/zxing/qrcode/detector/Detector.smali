.class public Lcom/google/zxing/qrcode/detector/Detector;
.super Ljava/lang/Object;
.source "Detector.java"

.field private final image:Lcom/google/zxing/common/BitMatrix;

.field private resultPointCallback:Lcom/google/zxing/ResultPointCallback;

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;)V
  .registers 2
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 45
    iput-object p1, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    return-void
.end method

.method private calculateModuleSizeOneWay(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
  .registers 7
  .line 242
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    float-to-int v0, v0
  .line 243
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    float-to-int v1, v1
  .line 244
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v2
    float-to-int v2, v2
  .line 245
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v3
    float-to-int v3, v3
  .line 242
    invoke-direct { p0, v0, v1, v2, v3 }, Lcom/google/zxing/qrcode/detector/Detector;->sizeOfBlackWhiteBlackRunBothWays(IIII)F
    move-result v0
  .line 246
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v1
    float-to-int v1, v1
  .line 247
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p2
    float-to-int p2, p2
  .line 248
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v2
    float-to-int v2, v2
  .line 249
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
    float-to-int p1, p1
  .line 246
    invoke-direct { p0, v1, p2, v2, p1 }, Lcom/google/zxing/qrcode/detector/Detector;->sizeOfBlackWhiteBlackRunBothWays(IIII)F
    move-result p1
  .line 250
    invoke-static { v0 }, Ljava/lang/Float;->isNaN(F)Z
    move-result p2
    const/high16 v1, 16608
    if-eqz p2, :L0
    div-float/2addr p1, v1
    return p1
  :L0
  .line 253
    invoke-static { p1 }, Ljava/lang/Float;->isNaN(F)Z
    move-result p2
    if-eqz p2, :L1
    div-float/2addr v0, v1
    return v0
  :L1
    add-float/2addr v0, p1
    const/high16 p1, 16736
    div-float/2addr v0, p1
    return v0
.end method

.method private static computeDimension(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;F)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 4
  .line 202
    invoke-static { p0, p1 }, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
    move-result p1
    div-float/2addr p1, p3
    invoke-static { p1 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result p1
  .line 203
    invoke-static { p0, p2 }, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
    move-result p0
    div-float/2addr p0, p3
    invoke-static { p0 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result p0
    add-int/2addr p1, p0
    const/4 p0, 2
  .line 204
    div-int/2addr p1, p0
    add-int/lit8 p2, p1, 7
    and-int/lit8 p3, p2, 3
    if-eqz p3, :L2
    if-eq p3, p0, :L1
    const/4 p0, 3
    if-eq p3, p0, :L0
    goto :L3
  :L0
  .line 214
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L1
    add-int/lit8 p2, p1, 6
    goto :L3
  :L2
    add-int/lit8 p2, p1, 8
  :L3
    return p2
.end method

.method private static createTransform(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/common/PerspectiveTransform;
  .registers 23
    move/from16 v0, p4
    int-to-float v0, v0
    const/high16 v1, 16480
    sub-float v9, v0, v1
    if-eqz p3, :L0
  .line 155
    invoke-virtual/range { p3 .. p3 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
  .line 156
    invoke-virtual/range { p3 .. p3 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    const/high16 v2, 16448
    sub-float v2, v9, v2
    move v14, v0
    move v15, v1
    move v7, v2
    goto :L1
  :L0
  .line 161
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    invoke-virtual/range { p0 .. p0 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v1
    sub-float/2addr v0, v1
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v1
    add-float/2addr v0, v1
  .line 162
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    invoke-virtual/range { p0 .. p0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v2
    sub-float/2addr v1, v2
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v2
    add-float/2addr v1, v2
    move v14, v0
    move v15, v1
    move v7, v9
  :L1
  .line 176
    invoke-virtual/range { p0 .. p0 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v10
  .line 177
    invoke-virtual/range { p0 .. p0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v11
  .line 178
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v12
  .line 179
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v13
  .line 182
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v16
  .line 183
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v17
    const/high16 v2, 16480
    const/high16 v3, 16480
    const/high16 v5, 16480
    const/high16 v8, 16480
    move v4, v9
    move v6, v7
  .line 167
    invoke-static/range { v2 .. v17 }, Lcom/google/zxing/common/PerspectiveTransform;->quadrilateralToQuadrilateral(FFFFFFFFFFFFFFFF)Lcom/google/zxing/common/PerspectiveTransform;
    move-result-object v0
    return-object v0
.end method

.method private static sampleGrid(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/common/PerspectiveTransform;I)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 4
  .line 190
    invoke-static { }, Lcom/google/zxing/common/GridSampler;->getInstance()Lcom/google/zxing/common/GridSampler;
    move-result-object v0
  .line 191
    invoke-virtual { v0, p0, p2, p2, p1 }, Lcom/google/zxing/common/GridSampler;->sampleGrid(Lcom/google/zxing/common/BitMatrix;IILcom/google/zxing/common/PerspectiveTransform;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p0
    return-object p0
.end method

.method private sizeOfBlackWhiteBlackRun(IIII)F
  .registers 22
    sub-int v0, p4, p2
  .line 309
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    sub-int v1, p3, p1
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    const/4 v3, 1
    if-le v0, v1, :L0
    move v0, v3
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-eqz v0, :L2
    move/from16 v4, p1
    move/from16 v1, p2
    move/from16 v6, p3
    move/from16 v5, p4
    goto :L3
  :L2
    move/from16 v1, p1
    move/from16 v4, p2
    move/from16 v5, p3
    move/from16 v6, p4
  :L3
    sub-int v7, v5, v1
  .line 319
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v7
    sub-int v8, v6, v4
  .line 320
    invoke-static { v8 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    neg-int v9, v7
    const/4 v10, 2
  .line 321
    div-int/2addr v9, v10
    const/4 v11, -1
    if-ge v1, v5, :L4
    move v12, v3
    goto :L5
  :L4
    move v12, v11
  :L5
    if-ge v4, v6, :L6
    move v11, v3
  :L6
    add-int/2addr v5, v12
    move v13, v1
    move v14, v4
    const/4 v15, 0
  :L7
    if-eq v13, v5, :L18
    if-eqz v0, :L8
    move v2, v14
    goto :L9
  :L8
    move v2, v13
  :L9
    if-eqz v0, :L10
    move v10, v13
    goto :L11
  :L10
    move v10, v14
  :L11
    if-ne v15, v3, :L12
    move/from16 v16, v0
    move v0, v3
    move/from16 p2, v5
    move-object/from16 v3, p0
    goto :L13
  :L12
    move-object/from16 v3, p0
    move/from16 v16, v0
    move/from16 p2, v5
    const/4 v0, 0
  :L13
  .line 336
    iget-object v5, v3, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v5, v2, v10 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v2
    if-ne v0, v2, :L15
    const/4 v0, 2
    if-ne v15, v0, :L14
  .line 338
    invoke-static { v13, v14, v1, v4 }, Lcom/google/zxing/common/detector/MathUtils;->distance(IIII)F
    move-result v0
    return v0
  :L14
    add-int/lit8 v15, v15, 1
  :L15
    add-int/2addr v9, v8
    if-lez v9, :L17
    if-ne v14, v6, :L16
    const/4 v0, 2
    goto :L19
  :L16
    add-int/2addr v14, v11
    sub-int/2addr v9, v7
  :L17
    add-int/2addr v13, v12
    move/from16 v5, p2
    move/from16 v0, v16
    const/4 v3, 1
    const/4 v10, 2
    goto :L7
  :L18
    move-object/from16 v3, p0
    move/from16 p2, v5
    move v0, v10
  :L19
    if-ne v15, v0, :L20
    move/from16 v5, p2
  .line 356
    invoke-static { v5, v6, v1, v4 }, Lcom/google/zxing/common/detector/MathUtils;->distance(IIII)F
    move-result v0
    return v0
  :L20
    const/high16 v0, 32704
    return v0
.end method

.method private sizeOfBlackWhiteBlackRunBothWays(IIII)F
  .registers 10
  .line 268
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/google/zxing/qrcode/detector/Detector;->sizeOfBlackWhiteBlackRun(IIII)F
    move-result v0
    sub-int/2addr p3, p1
    sub-int p3, p1, p3
    const/4 v1, 0
    const/high16 v2, 16256
    if-gez p3, :L0
    int-to-float v3, p1
    sub-int p3, p1, p3
    int-to-float p3, p3
    div-float/2addr v3, p3
    move p3, v1
    goto :L2
  :L0
  .line 276
    iget-object v3, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v3
    if-lt p3, v3, :L1
  .line 277
    iget-object v3, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v3
    add-int/lit8 v3, v3, -1
    sub-int/2addr v3, p1
    int-to-float v3, v3
    sub-int/2addr p3, p1
    int-to-float p3, p3
    div-float/2addr v3, p3
  .line 278
    iget-object p3, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p3 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result p3
    add-int/lit8 p3, p3, -1
    goto :L2
  :L1
    move v3, v2
  :L2
    int-to-float v4, p2
    sub-int/2addr p4, p2
    int-to-float p4, p4
    mul-float/2addr p4, v3
    sub-float p4, v4, p4
    float-to-int p4, p4
    if-gez p4, :L3
    sub-int p4, p2, p4
    int-to-float p4, p4
    div-float/2addr v4, p4
    goto :L5
  :L3
  .line 286
    iget-object v1, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v1
    if-lt p4, v1, :L4
  .line 287
    iget-object v1, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v1
    add-int/lit8 v1, v1, -1
    sub-int/2addr v1, p2
    int-to-float v1, v1
    sub-int/2addr p4, p2
    int-to-float p4, p4
    div-float v4, v1, p4
  .line 288
    iget-object p4, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p4 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result p4
    add-int/lit8 v1, p4, -1
    goto :L5
  :L4
    move v1, p4
    move v4, v2
  :L5
    int-to-float p4, p1
    sub-int/2addr p3, p1
    int-to-float p3, p3
    mul-float/2addr p3, v4
    add-float/2addr p4, p3
    float-to-int p3, p4
  .line 292
    invoke-direct { p0, p1, p2, p3, v1 }, Lcom/google/zxing/qrcode/detector/Detector;->sizeOfBlackWhiteBlackRun(IIII)F
    move-result p1
    add-float/2addr v0, p1
    sub-float/2addr v0, v2
    return v0
.end method

.method protected final calculateModuleSize(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
  .registers 4
  .line 232
    invoke-direct { p0, p1, p2 }, Lcom/google/zxing/qrcode/detector/Detector;->calculateModuleSizeOneWay(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
    move-result p2
  .line 233
    invoke-direct { p0, p1, p3 }, Lcom/google/zxing/qrcode/detector/Detector;->calculateModuleSizeOneWay(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
    move-result p1
    add-float/2addr p2, p1
    const/high16 p1, 16384
    div-float/2addr p2, p1
    return p2
.end method

.method public detect()Lcom/google/zxing/common/DetectorResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 2
    const/4 v0, 0
  .line 64
    invoke-virtual { p0, v0 }, Lcom/google/zxing/qrcode/detector/Detector;->detect(Ljava/util/Map;)Lcom/google/zxing/common/DetectorResult;
    move-result-object v0
    return-object v0
.end method

.method public final detect(Ljava/util/Map;)Lcom/google/zxing/common/DetectorResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/common/DetectorResult;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 5
    if-nez p1, :L0
    const/4 v0, 0
    goto :L1
  :L0
  .line 77
    sget-object v0, Lcom/google/zxing/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/google/zxing/DecodeHintType;
  .line 78
    invoke-interface { p1, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/zxing/ResultPointCallback;
  :L1
    iput-object v0, p0, Lcom/google/zxing/qrcode/detector/Detector;->resultPointCallback:Lcom/google/zxing/ResultPointCallback;
  .line 80
    new-instance v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;
    iget-object v1, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    iget-object v2, p0, Lcom/google/zxing/qrcode/detector/Detector;->resultPointCallback:Lcom/google/zxing/ResultPointCallback;
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;-><init>(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPointCallback;)V
  .line 81
    invoke-virtual { v0, p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->find(Ljava/util/Map;)Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
    move-result-object p1
  .line 83
    invoke-virtual { p0, p1 }, Lcom/google/zxing/qrcode/detector/Detector;->processFinderPatternInfo(Lcom/google/zxing/qrcode/detector/FinderPatternInfo;)Lcom/google/zxing/common/DetectorResult;
    move-result-object p1
    return-object p1
.end method

.method protected final findAlignmentInRegion(FIIF)Lcom/google/zxing/qrcode/detector/AlignmentPattern;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 15
    mul-float/2addr p4, p1
    float-to-int p4, p4
    sub-int v0, p2, p4
    const/4 v1, 0
  .line 381
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v4
  .line 382
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v0
    add-int/lit8 v0, v0, -1
    add-int/2addr p2, p4
    invoke-static { v0, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    sub-int v6, p2, v4
    int-to-float p2, v6
    const/high16 v0, 16448
    mul-float/2addr v0, p1
    cmpg-float p2, p2, v0
    if-ltz p2, :L1
    sub-int p2, p3, p4
  .line 387
    invoke-static { v1, p2 }, Ljava/lang/Math;->max(II)I
    move-result v5
  .line 388
    iget-object p2, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result p2
    add-int/lit8 p2, p2, -1
    add-int/2addr p3, p4
    invoke-static { p2, p3 }, Ljava/lang/Math;->min(II)I
    move-result p2
    sub-int v7, p2, v5
    int-to-float p2, v7
    cmpg-float p2, p2, v0
    if-ltz p2, :L0
  .line 393
    new-instance p2, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;
    iget-object v3, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    iget-object v9, p0, Lcom/google/zxing/qrcode/detector/Detector;->resultPointCallback:Lcom/google/zxing/ResultPointCallback;
    move-object v2, p2
    move v8, p1
    invoke-direct/range { v2 .. v9 }, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;-><init>(Lcom/google/zxing/common/BitMatrix;IIIIFLcom/google/zxing/ResultPointCallback;)V
  .line 402
    invoke-virtual { p2 }, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->find()Lcom/google/zxing/qrcode/detector/AlignmentPattern;
    move-result-object p1
    return-object p1
  :L0
  .line 390
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L1
  .line 384
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method protected final getImage()Lcom/google/zxing/common/BitMatrix;
  .registers 2
  .line 49
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    return-object v0
.end method

.method protected final getResultPointCallback()Lcom/google/zxing/ResultPointCallback;
  .registers 2
  .line 53
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/Detector;->resultPointCallback:Lcom/google/zxing/ResultPointCallback;
    return-object v0
.end method

.method protected final processFinderPatternInfo(Lcom/google/zxing/qrcode/detector/FinderPatternInfo;)Lcom/google/zxing/common/DetectorResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L1 .. :L2 } :L3
  .registers 12
  .line 89
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;->getTopLeft()Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object v0
  .line 90
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;->getTopRight()Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object v1
  .line 91
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;->getBottomLeft()Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object p1
  .line 93
    invoke-virtual { p0, v0, v1, p1 }, Lcom/google/zxing/qrcode/detector/Detector;->calculateModuleSize(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
    move-result v2
    const/high16 v3, 16256
    cmpg-float v4, v2, v3
    if-ltz v4, :L8
  .line 97
    invoke-static { v0, v1, p1, v2 }, Lcom/google/zxing/qrcode/detector/Detector;->computeDimension(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;F)I
    move-result v4
  .line 98
    invoke-static { v4 }, Lcom/google/zxing/qrcode/decoder/Version;->getProvisionalVersionForDimension(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v5
  .line 99
    invoke-virtual { v5 }, Lcom/google/zxing/qrcode/decoder/Version;->getDimensionForVersion()I
    move-result v6
    add-int/lit8 v6, v6, -7
  .line 103
    invoke-virtual { v5 }, Lcom/google/zxing/qrcode/decoder/Version;->getAlignmentPatternCenters()[I
    move-result-object v5
    array-length v5, v5
    const/4 v7, 4
    if-lez v5, :L4
  .line 106
    invoke-virtual { v1 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getX()F
    move-result v5
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getX()F
    move-result v8
    sub-float/2addr v5, v8
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getX()F
    move-result v8
    add-float/2addr v5, v8
  .line 107
    invoke-virtual { v1 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getY()F
    move-result v8
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getY()F
    move-result v9
    sub-float/2addr v8, v9
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getY()F
    move-result v9
    add-float/2addr v8, v9
    const/high16 v9, 16448
    int-to-float v6, v6
    div-float/2addr v9, v6
    sub-float/2addr v3, v9
  .line 112
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getX()F
    move-result v6
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getX()F
    move-result v9
    sub-float/2addr v5, v9
    mul-float/2addr v5, v3
    add-float/2addr v6, v5
    float-to-int v5, v6
  .line 113
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getY()F
    move-result v6
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getY()F
    move-result v9
    sub-float/2addr v8, v9
    mul-float/2addr v3, v8
    add-float/2addr v6, v3
    float-to-int v3, v6
    move v6, v7
  :L0
    const/16 v8, 16
    if-gt v6, v8, :L4
    int-to-float v8, v6
  :L1
  .line 118
    invoke-virtual { p0, v2, v5, v3, v8 }, Lcom/google/zxing/qrcode/detector/Detector;->findAlignmentInRegion(FIIF)Lcom/google/zxing/qrcode/detector/AlignmentPattern;
    move-result-object v2
  :L2
    goto :L5
  :L3
    shl-int/lit8 v6, v6, 1
    goto :L0
  :L4
    const/4 v2, 0
  :L5
  .line 131
    invoke-static { v0, v1, p1, v2, v4 }, Lcom/google/zxing/qrcode/detector/Detector;->createTransform(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/common/PerspectiveTransform;
    move-result-object v3
  .line 133
    iget-object v5, p0, Lcom/google/zxing/qrcode/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-static { v5, v3, v4 }, Lcom/google/zxing/qrcode/detector/Detector;->sampleGrid(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/common/PerspectiveTransform;I)Lcom/google/zxing/common/BitMatrix;
    move-result-object v3
    const/4 v4, 3
    const/4 v5, 2
    const/4 v6, 0
    const/4 v8, 1
    if-nez v2, :L6
  .line 137
    new-array v2, v4, [Lcom/google/zxing/ResultPoint;
    aput-object p1, v2, v6
    aput-object v0, v2, v8
    aput-object v1, v2, v5
    goto :L7
  :L6
  .line 139
    new-array v7, v7, [Lcom/google/zxing/ResultPoint;
    aput-object p1, v7, v6
    aput-object v0, v7, v8
    aput-object v1, v7, v5
    aput-object v2, v7, v4
    move-object v2, v7
  :L7
  .line 141
    new-instance p1, Lcom/google/zxing/common/DetectorResult;
    invoke-direct { p1, v3, v2 }, Lcom/google/zxing/common/DetectorResult;-><init>(Lcom/google/zxing/common/BitMatrix;[Lcom/google/zxing/ResultPoint;)V
    return-object p1
  :L8
  .line 95
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method
