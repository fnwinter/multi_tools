.class public final Lcom/google/zxing/common/HybridBinarizer;
.super Lcom/google/zxing/common/GlobalHistogramBinarizer;
.source "HybridBinarizer.java"

.field private final static BLOCK_SIZE:I = 8

.field private final static BLOCK_SIZE_MASK:I = 7

.field private final static BLOCK_SIZE_POWER:I = 3

.field private final static MINIMUM_DIMENSION:I = 40

.field private final static MIN_DYNAMIC_RANGE:I = 24

.field private matrix:Lcom/google/zxing/common/BitMatrix;

.method public constructor <init>(Lcom/google/zxing/LuminanceSource;)V
  .registers 2
  .line 53
    invoke-direct { p0, p1 }, Lcom/google/zxing/common/GlobalHistogramBinarizer;-><init>(Lcom/google/zxing/LuminanceSource;)V
    return-void
.end method

.method private static calculateBlackPoints([BIIII)[[I
  .registers 22
    move/from16 v0, p1
    move/from16 v1, p2
    const/16 v2, 8
    add-int/lit8 v3, p4, -8
    add-int/lit8 v4, p3, -8
    const/4 v5, 2
  .line 168
    new-array v6, v5, [I
    const/4 v7, 1
    aput v0, v6, v7
    const/4 v8, 0
    aput v1, v6, v8
    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    invoke-static { v9, v6 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, [[I
    move v9, v8
  :L0
    if-ge v9, v1, :L16
    shl-int/lit8 v10, v9, 3
    if-le v10, v3, :L1
    move v10, v3
  :L1
    move v11, v8
  :L2
    if-ge v11, v0, :L15
    shl-int/lit8 v12, v11, 3
    if-le v12, v4, :L3
    move v12, v4
  :L3
    mul-int v13, v10, p3
    add-int/2addr v13, v12
    const/16 v12, 255
    move v14, v8
    move v15, v14
    move/from16 v16, v15
    move v8, v12
  :L4
    if-ge v14, v2, :L12
    move/from16 v7, v16
    const/4 v5, 0
  :L5
    if-ge v5, v2, :L8
    add-int v16, v13, v5
  .line 184
    aget-byte v2, p0, v16
    and-int/2addr v2, v12
    add-int/2addr v15, v2
    if-ge v2, v8, :L6
    move v8, v2
  :L6
    if-le v2, v7, :L7
    move v7, v2
  :L7
    add-int/lit8 v5, v5, 1
    const/16 v2, 8
    goto :L5
  :L8
    sub-int v2, v7, v8
    const/16 v5, 24
    if-le v2, v5, :L11
  :L9
    add-int/lit8 v14, v14, 1
    add-int v13, v13, p3
    const/16 v2, 8
    if-ge v14, v2, :L11
    const/4 v5, 0
  :L10
    if-ge v5, v2, :L9
    add-int v16, v13, v5
  .line 199
    aget-byte v2, p0, v16
    and-int/2addr v2, v12
    add-int/2addr v15, v2
    add-int/lit8 v5, v5, 1
    const/16 v2, 8
    goto :L10
  :L11
    const/4 v2, 1
    add-int/2addr v14, v2
    add-int v13, v13, p3
    move/from16 v16, v7
    move v7, v2
    const/16 v2, 8
    goto :L4
  :L12
    move v2, v7
    shr-int/lit8 v5, v15, 6
    sub-int v7, v16, v8
    const/16 v12, 24
    if-gt v7, v12, :L13
  .line 214
    div-int/lit8 v5, v8, 2
    if-lez v9, :L13
    if-lez v11, :L13
    add-int/lit8 v7, v9, -1
  .line 224
    aget-object v7, v6, v7
    aget v12, v7, v11
    aget-object v13, v6, v9
    add-int/lit8 v14, v11, -1
    aget v13, v13, v14
    const/4 v15, 2
    mul-int/2addr v13, v15
    add-int/2addr v12, v13
    aget v7, v7, v14
    add-int/2addr v12, v7
    div-int/lit8 v7, v12, 4
    if-ge v8, v7, :L14
    move v5, v7
    goto :L14
  :L13
    const/4 v15, 2
  :L14
  .line 231
    aget-object v7, v6, v9
    aput v5, v7, v11
    add-int/lit8 v11, v11, 1
    move v7, v2
    move v5, v15
    const/16 v2, 8
    const/4 v8, 0
    goto/16 :L2
  :L15
    move v15, v5
    move v2, v7
    add-int/lit8 v9, v9, 1
    const/16 v2, 8
    const/4 v8, 0
    goto/16 :L0
  :L16
    return-object v6
.end method

.method private static calculateThresholdForBlock([BIIII[[ILcom/google/zxing/common/BitMatrix;)V
  .registers 24
    move/from16 v0, p1
    move/from16 v1, p2
    add-int/lit8 v2, p4, -8
    add-int/lit8 v9, p3, -8
    const/4 v10, 0
    move v11, v10
  :L0
    if-ge v11, v1, :L9
    shl-int/lit8 v3, v11, 3
    if-le v3, v2, :L1
    move v12, v2
    goto :L2
  :L1
    move v12, v3
  :L2
    add-int/lit8 v3, v1, -3
  .line 115
    invoke-static { v11, v3 }, Lcom/google/zxing/common/HybridBinarizer;->cap(II)I
    move-result v13
    move v14, v10
  :L3
    if-ge v14, v0, :L8
    shl-int/lit8 v3, v14, 3
    if-le v3, v9, :L4
    move v4, v9
    goto :L5
  :L4
    move v4, v3
  :L5
    add-int/lit8 v3, v0, -3
  .line 121
    invoke-static { v14, v3 }, Lcom/google/zxing/common/HybridBinarizer;->cap(II)I
    move-result v3
    const/4 v5, -2
    move v6, v10
  :L6
    const/4 v7, 2
    if-gt v5, v7, :L7
    add-int v8, v13, v5
  .line 124
    aget-object v8, p5, v8
    add-int/lit8 v15, v3, -2
  .line 125
    aget v15, v8, v15
    add-int/lit8 v16, v3, -1
    aget v16, v8, v16
    add-int v15, v15, v16
    aget v16, v8, v3
    add-int v15, v15, v16
    add-int/lit8 v16, v3, 1
    aget v16, v8, v16
    add-int v15, v15, v16
    add-int/2addr v7, v3
    aget v7, v8, v7
    add-int/2addr v15, v7
    add-int/2addr v6, v15
    add-int/lit8 v5, v5, 1
    goto :L6
  :L7
  .line 127
    div-int/lit8 v6, v6, 25
    move-object/from16 v3, p0
    move v5, v12
    move/from16 v7, p3
    move-object/from16 v8, p6
  .line 128
    invoke-static/range { v3 .. v8 }, Lcom/google/zxing/common/HybridBinarizer;->thresholdBlock([BIIIILcom/google/zxing/common/BitMatrix;)V
    add-int/lit8 v14, v14, 1
    goto :L3
  :L8
    add-int/lit8 v11, v11, 1
    goto :L0
  :L9
    return-void
.end method

.method private static cap(II)I
  .registers 3
    const/4 v0, 2
    if-ge p0, v0, :L0
    goto :L1
  :L0
  .line 134
    invoke-static { p0, p1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  :L1
    return v0
.end method

.method private static thresholdBlock([BIIIILcom/google/zxing/common/BitMatrix;)V
  .registers 13
    mul-int v0, p2, p4
    add-int/2addr v0, p1
    const/4 v1, 0
    move v2, v1
  :L0
    const/16 v3, 8
    if-ge v2, v3, :L4
    move v4, v1
  :L1
    if-ge v4, v3, :L3
    add-int v5, v0, v4
  .line 149
    aget-byte v5, p0, v5
    and-int/lit16 v5, v5, 255
    if-gt v5, p3, :L2
    add-int v5, p1, v4
    add-int v6, p2, v2
  .line 150
    invoke-virtual { p5, v5, v6 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L2
    add-int/lit8 v4, v4, 1
    goto :L1
  :L3
    add-int/lit8 v2, v2, 1
    add-int/2addr v0, p4
    goto :L0
  :L4
    return-void
.end method

.method public createBinarizer(Lcom/google/zxing/LuminanceSource;)Lcom/google/zxing/Binarizer;
  .registers 3
  .line 93
    new-instance v0, Lcom/google/zxing/common/HybridBinarizer;
    invoke-direct { v0, p1 }, Lcom/google/zxing/common/HybridBinarizer;-><init>(Lcom/google/zxing/LuminanceSource;)V
    return-object v0
.end method

.method public getBlackMatrix()Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 9
  .line 63
    iget-object v0, p0, Lcom/google/zxing/common/HybridBinarizer;->matrix:Lcom/google/zxing/common/BitMatrix;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 66
    invoke-virtual { p0 }, Lcom/google/zxing/common/HybridBinarizer;->getLuminanceSource()Lcom/google/zxing/LuminanceSource;
    move-result-object v0
  .line 67
    invoke-virtual { v0 }, Lcom/google/zxing/LuminanceSource;->getWidth()I
    move-result v4
  .line 68
    invoke-virtual { v0 }, Lcom/google/zxing/LuminanceSource;->getHeight()I
    move-result v5
    const/16 v1, 40
    if-lt v4, v1, :L3
    if-lt v5, v1, :L3
  .line 70
    invoke-virtual { v0 }, Lcom/google/zxing/LuminanceSource;->getMatrix()[B
    move-result-object v1
    shr-int/lit8 v0, v4, 3
    and-int/lit8 v2, v4, 7
    if-eqz v2, :L1
    add-int/lit8 v0, v0, 1
  :L1
    move v2, v0
    shr-int/lit8 v0, v5, 3
    and-int/lit8 v3, v5, 7
    if-eqz v3, :L2
    add-int/lit8 v0, v0, 1
  :L2
    move v3, v0
  .line 79
    invoke-static { v1, v2, v3, v4, v5 }, Lcom/google/zxing/common/HybridBinarizer;->calculateBlackPoints([BIIII)[[I
    move-result-object v6
  .line 81
    new-instance v0, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v0, v4, v5 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    move-object v7, v0
  .line 82
    invoke-static/range { v1 .. v7 }, Lcom/google/zxing/common/HybridBinarizer;->calculateThresholdForBlock([BIIII[[ILcom/google/zxing/common/BitMatrix;)V
  .line 83
    iput-object v0, p0, Lcom/google/zxing/common/HybridBinarizer;->matrix:Lcom/google/zxing/common/BitMatrix;
    goto :L4
  :L3
  .line 86
    invoke-super { p0 }, Lcom/google/zxing/common/GlobalHistogramBinarizer;->getBlackMatrix()Lcom/google/zxing/common/BitMatrix;
    move-result-object v0
    iput-object v0, p0, Lcom/google/zxing/common/HybridBinarizer;->matrix:Lcom/google/zxing/common/BitMatrix;
  :L4
  .line 88
    iget-object v0, p0, Lcom/google/zxing/common/HybridBinarizer;->matrix:Lcom/google/zxing/common/BitMatrix;
    return-object v0
.end method
