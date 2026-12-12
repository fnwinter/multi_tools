.class public final Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;
.super Lcom/google/zxing/qrcode/detector/FinderPatternFinder;
.source "MultiFinderPatternFinder.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder$ModuleSizeComparator;
  }
.end annotation

.field private final static DIFF_MODSIZE_CUTOFF:F = 0.5F

.field private final static DIFF_MODSIZE_CUTOFF_PERCENT:F = 0.05F

.field private final static EMPTY_FP_2D_ARRAY:[[Lcom/google/zxing/qrcode/detector/FinderPattern;

.field private final static EMPTY_FP_ARRAY:[Lcom/google/zxing/qrcode/detector/FinderPattern;

.field private final static EMPTY_RESULT_ARRAY:[Lcom/google/zxing/qrcode/detector/FinderPatternInfo;

.field private final static MAX_MODULE_COUNT_PER_EDGE:F = 180.0F

.field private final static MIN_MODULE_COUNT_PER_EDGE:F = 9.0F

.method static constructor <clinit>()V
  .registers 2
    const/4 v0, 0
  .line 51
    new-array v1, v0, [Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
    sput-object v1, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
  .line 52
    new-array v1, v0, [Lcom/google/zxing/qrcode/detector/FinderPattern;
    sput-object v1, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_FP_ARRAY:[Lcom/google/zxing/qrcode/detector/FinderPattern;
  .line 53
    new-array v0, v0, [[Lcom/google/zxing/qrcode/detector/FinderPattern;
    sput-object v0, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_FP_2D_ARRAY:[[Lcom/google/zxing/qrcode/detector/FinderPattern;
    return-void
.end method

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPointCallback;)V
  .registers 3
  .line 90
    invoke-direct { p0, p1, p2 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;-><init>(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPointCallback;)V
    return-void
.end method

.method private selectMultipleBestPatterns()[[Lcom/google/zxing/qrcode/detector/FinderPattern;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 21
  .line 100
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 101
    invoke-virtual/range { p0 .. p0 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->getPossibleCenters()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    const/4 v3, 2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/zxing/qrcode/detector/FinderPattern;
  .line 102
    invoke-virtual { v2 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getCount()I
    move-result v4
    if-lt v4, v3, :L0
  .line 103
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 106
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 3
    if-lt v1, v2, :L22
    const/4 v4, 0
    const/4 v5, 1
    if-ne v1, v2, :L2
  .line 117
    new-array v1, v5, [[Lcom/google/zxing/qrcode/detector/FinderPattern;
    sget-object v2, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_FP_ARRAY:[Lcom/google/zxing/qrcode/detector/FinderPattern;
    invoke-interface { v0, v2 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/google/zxing/qrcode/detector/FinderPattern;
    aput-object v0, v1, v4
    return-object v1
  :L2
  .line 121
    new-instance v6, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder$ModuleSizeComparator;
    const/4 v7, 0
    invoke-direct { v6, v7 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder$ModuleSizeComparator;-><init>(Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder$1;)V
    invoke-static { v0, v6 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 138
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
    move v7, v4
  :L3
    add-int/lit8 v8, v1, -2
    if-ge v7, v8, :L20
  .line 141
    invoke-interface { v0, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Lcom/google/zxing/qrcode/detector/FinderPattern;
    if-nez v8, :L5
  :L4
    move-object/from16 v19, v0
    move v2, v1
    move v15, v3
    goto/16 :L19
  :L5
    add-int/lit8 v9, v7, 1
  :L6
    add-int/lit8 v10, v1, -1
    if-ge v9, v10, :L4
  .line 147
    invoke-interface { v0, v9 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Lcom/google/zxing/qrcode/detector/FinderPattern;
    if-nez v10, :L8
  :L7
    move-object/from16 v19, v0
    move v2, v1
    move v15, v3
    goto/16 :L18
  :L8
  .line 153
    invoke-virtual { v8 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v11
    invoke-virtual { v10 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v12
    sub-float/2addr v11, v12
  .line 154
    invoke-virtual { v8 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v12
    invoke-virtual { v10 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v13
    invoke-static { v12, v13 }, Ljava/lang/Math;->min(FF)F
    move-result v12
    div-float/2addr v11, v12
  .line 155
    invoke-virtual { v8 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v12
    invoke-virtual { v10 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v13
    sub-float/2addr v12, v13
    invoke-static { v12 }, Ljava/lang/Math;->abs(F)F
    move-result v12
    const/high16 v13, 16128
    cmpl-float v12, v12, v13
    const v14, 1028443341
    if-lez v12, :L9
    cmpl-float v11, v11, v14
    if-ltz v11, :L9
    goto :L4
  :L9
    add-int/lit8 v11, v9, 1
  :L10
    if-ge v11, v1, :L7
  .line 163
    invoke-interface { v0, v11 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v12
    check-cast v12, Lcom/google/zxing/qrcode/detector/FinderPattern;
    if-nez v12, :L11
    move-object/from16 v19, v0
    move v2, v1
    move v15, v3
    goto/16 :L17
  :L11
  .line 169
    invoke-virtual { v10 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v15
    invoke-virtual { v12 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v16
    sub-float v15, v15, v16
  .line 170
    invoke-virtual { v10 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v3
    invoke-virtual { v12 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v5
    invoke-static { v3, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    div-float/2addr v15, v3
  .line 171
    invoke-virtual { v10 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v3
    invoke-virtual { v12 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v5
    sub-float/2addr v3, v5
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    cmpl-float v3, v3, v13
    if-lez v3, :L12
    cmpl-float v3, v15, v14
    if-ltz v3, :L12
    move-object/from16 v19, v0
    move v2, v1
    const/4 v15, 2
    goto/16 :L18
  :L12
  .line 178
    new-array v3, v2, [Lcom/google/zxing/qrcode/detector/FinderPattern;
    aput-object v8, v3, v4
    const/4 v5, 1
    aput-object v10, v3, v5
    const/4 v15, 2
    aput-object v12, v3, v15
  .line 179
    invoke-static { v3 }, Lcom/google/zxing/ResultPoint;->orderBestPatterns([Lcom/google/zxing/ResultPoint;)V
  .line 182
    new-instance v12, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
    invoke-direct { v12, v3 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;-><init>([Lcom/google/zxing/qrcode/detector/FinderPattern;)V
  .line 183
    invoke-virtual { v12 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;->getTopLeft()Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object v2
    invoke-virtual { v12 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;->getBottomLeft()Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object v4
    invoke-static { v2, v4 }, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
    move-result v2
  .line 184
    invoke-virtual { v12 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;->getTopRight()Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object v4
    invoke-virtual { v12 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;->getBottomLeft()Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object v5
    invoke-static { v4, v5 }, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
    move-result v4
  .line 185
    invoke-virtual { v12 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;->getTopLeft()Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object v5
    invoke-virtual { v12 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;->getTopRight()Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object v12
    invoke-static { v5, v12 }, Lcom/google/zxing/ResultPoint;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
    move-result v5
    add-float v12, v2, v5
  .line 188
    invoke-virtual { v8 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v17
    const/high16 v18, 16384
    mul-float v17, v17, v18
    div-float v12, v12, v17
    const/high16 v17, 17204
    cmpl-float v17, v12, v17
    if-gtz v17, :L16
    const/high16 v17, 16656
    cmpg-float v12, v12, v17
    if-gez v12, :L13
    goto :L16
  :L13
    sub-float v12, v2, v5
  .line 195
    invoke-static { v2, v5 }, Ljava/lang/Math;->min(FF)F
    move-result v17
    div-float v12, v12, v17
    invoke-static { v12 }, Ljava/lang/Math;->abs(F)F
    move-result v12
    const v17, 1036831949
    cmpl-float v12, v12, v17
    if-ltz v12, :L14
    goto :L16
  :L14
    float-to-double v13, v2
    mul-double/2addr v13, v13
    move-object/from16 v19, v0
    move v2, v1
    float-to-double v0, v5
    mul-double/2addr v0, v0
    add-double/2addr v13, v0
  .line 201
    invoke-static { v13, v14 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    double-to-float v0, v0
    sub-float v1, v4, v0
  .line 203
    invoke-static { v4, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    div-float/2addr v1, v0
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpl-float v0, v0, v17
    if-ltz v0, :L15
    goto :L17
  :L15
  .line 210
    invoke-interface { v6, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L17
  :L16
    move-object/from16 v19, v0
    move v2, v1
  :L17
    add-int/lit8 v11, v11, 1
    move v1, v2
    move v3, v15
    move-object/from16 v0, v19
    const/4 v2, 3
    const/4 v4, 0
    const/4 v5, 1
    const/high16 v13, 16128
    const v14, 1028443341
    goto/16 :L10
  :L18
    add-int/lit8 v9, v9, 1
    move v1, v2
    move v3, v15
    move-object/from16 v0, v19
    const/4 v2, 3
    const/4 v4, 0
    const/4 v5, 1
    goto/16 :L6
  :L19
    add-int/lit8 v7, v7, 1
    move v1, v2
    move v3, v15
    move-object/from16 v0, v19
    const/4 v2, 3
    const/4 v4, 0
    const/4 v5, 1
    goto/16 :L3
  :L20
  .line 215
    invoke-interface { v6 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L21
  .line 216
    sget-object v0, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_FP_2D_ARRAY:[[Lcom/google/zxing/qrcode/detector/FinderPattern;
    invoke-interface { v6, v0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[Lcom/google/zxing/qrcode/detector/FinderPattern;
    return-object v0
  :L21
  .line 220
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L22
  .line 110
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method

.method public findMulti(Ljava/util/Map;)[Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)[",
      "Lcom/google/zxing/qrcode/detector/FinderPatternInfo;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 13
    const/4 v0, 0
    const/4 v1, 1
    if-eqz p1, :L0
  .line 224
    sget-object v2, Lcom/google/zxing/DecodeHintType;->TRY_HARDER:Lcom/google/zxing/DecodeHintType;
    invoke-interface { p1, v2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    move p1, v1
    goto :L1
  :L0
    move p1, v0
  :L1
  .line 225
    invoke-virtual { p0 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->getImage()Lcom/google/zxing/common/BitMatrix;
    move-result-object v2
  .line 226
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v3
  .line 227
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v4
    mul-int/lit8 v5, v3, 3
  .line 235
    div-int/lit16 v5, v5, 388
    const/4 v6, 3
    if-lt v5, v6, :L2
    if-eqz p1, :L3
  :L2
    move v5, v6
  :L3
    const/4 p1, 5
  .line 240
    new-array p1, p1, [I
    add-int/lit8 v7, v5, -1
  :L4
    if-ge v7, v3, :L14
  .line 243
    invoke-static { p1 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->doClearCounts([I)V
    move v8, v0
    move v9, v8
  :L5
    if-ge v8, v4, :L12
  .line 246
    invoke-virtual { v2, v8, v7 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v10
    if-eqz v10, :L7
    and-int/lit8 v10, v9, 1
    if-ne v10, v1, :L6
    add-int/lit8 v9, v9, 1
  :L6
  .line 251
    aget v10, p1, v9
    add-int/2addr v10, v1
    aput v10, p1, v9
    goto :L11
  :L7
    and-int/lit8 v10, v9, 1
    if-nez v10, :L10
    const/4 v10, 4
    if-ne v9, v10, :L9
  .line 255
    invoke-static { p1 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->foundPatternCross([I)Z
    move-result v9
    if-eqz v9, :L8
    invoke-virtual { p0, p1, v7, v8 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->handlePossibleCenter([III)Z
    move-result v9
    if-eqz v9, :L8
  .line 258
    invoke-static { p1 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->doClearCounts([I)V
    move v9, v0
    goto :L11
  :L8
  .line 260
    invoke-static { p1 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->doShiftCounts2([I)V
    move v9, v6
    goto :L11
  :L9
    add-int/lit8 v9, v9, 1
  .line 264
    aget v10, p1, v9
    add-int/2addr v10, v1
    aput v10, p1, v9
    goto :L11
  :L10
  .line 267
    aget v10, p1, v9
    add-int/2addr v10, v1
    aput v10, p1, v9
  :L11
    add-int/lit8 v8, v8, 1
    goto :L5
  :L12
  .line 272
    invoke-static { p1 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->foundPatternCross([I)Z
    move-result v8
    if-eqz v8, :L13
  .line 273
    invoke-virtual { p0, p1, v7, v4 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->handlePossibleCenter([III)Z
  :L13
    add-int/2addr v7, v5
    goto :L4
  :L14
  .line 276
    invoke-direct { p0 }, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->selectMultipleBestPatterns()[[Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object p1
  .line 277
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 278
    array-length v2, p1
  :L15
    if-ge v0, v2, :L16
    aget-object v3, p1, v0
  .line 279
    invoke-static { v3 }, Lcom/google/zxing/ResultPoint;->orderBestPatterns([Lcom/google/zxing/ResultPoint;)V
  .line 280
    new-instance v4, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
    invoke-direct { v4, v3 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;-><init>([Lcom/google/zxing/qrcode/detector/FinderPattern;)V
    invoke-interface { v1, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L15
  :L16
  .line 283
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :L17
  .line 284
    sget-object p1, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
    return-object p1
  :L17
  .line 286
    sget-object p1, Lcom/google/zxing/multi/qrcode/detector/MultiFinderPatternFinder;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
    invoke-interface { v1, p1 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
    return-object p1
.end method
