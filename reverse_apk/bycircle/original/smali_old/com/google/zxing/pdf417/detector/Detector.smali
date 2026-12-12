.class public final Lcom/google/zxing/pdf417/detector/Detector;
.super Ljava/lang/Object;
.source "Detector.java"

.field private final static BARCODE_MIN_HEIGHT:I = 10

.field private final static INDEXES_START_PATTERN:[I

.field private final static INDEXES_STOP_PATTERN:[I

.field private final static MAX_AVG_VARIANCE:F = 0.42F

.field private final static MAX_INDIVIDUAL_VARIANCE:F = 0.8F

.field private final static MAX_PATTERN_DRIFT:I = 5

.field private final static MAX_PIXEL_DRIFT:I = 3

.field private final static MAX_STOP_PATTERN_HEIGHT_VARIANCE:F = 0.5F

.field private final static ROTATIONS:[I

.field private final static ROW_STEP:I = 5

.field private final static SKIPPED_ROW_COUNT_MAX:I = 25

.field private final static START_PATTERN:[I

.field private final static STOP_PATTERN:[I

.method static constructor <clinit>()V
  .registers 5
    const/4 v0, 1
    const/4 v1, 5
    const/4 v2, 0
    const/4 v3, 4
  .line 40
    filled-new-array { v2, v3, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/pdf417/detector/Detector;->INDEXES_START_PATTERN:[I
    const/4 v0, 7
    const/4 v1, 3
    const/4 v3, 6
    const/4 v4, 2
  .line 41
    filled-new-array { v3, v4, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/pdf417/detector/Detector;->INDEXES_STOP_PATTERN:[I
    const/16 v0, 8
  .line 48
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/pdf417/detector/Detector;->START_PATTERN:[I
    const/16 v0, 9
  .line 50
    new-array v0, v0, [I
    fill-array-data v0, :L1
    sput-object v0, Lcom/google/zxing/pdf417/detector/Detector;->STOP_PATTERN:[I
    const/16 v0, 270
    const/16 v1, 90
    const/16 v3, 180
  .line 61
    filled-new-array { v2, v3, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/pdf417/detector/Detector;->ROTATIONS:[I
    return-void
  :L0
  .array-data 4
    8t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L1
  .array-data 4
    7t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 63
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static applyRotation(Lcom/google/zxing/common/BitMatrix;I)Lcom/google/zxing/common/BitMatrix;
  .registers 3
  .line 100
    rem-int/lit16 v0, p1, 360
    if-nez v0, :L0
    return-object p0
  :L0
  .line 104
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->clone()Lcom/google/zxing/common/BitMatrix;
    move-result-object p0
  .line 105
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitMatrix;->rotate(I)V
    return-object p0
.end method

.method private static copyToResult([Lcom/google/zxing/ResultPoint;[Lcom/google/zxing/ResultPoint;[I)V
  .registers 6
    const/4 v0, 0
  :L0
  .line 201
    array-length v1, p2
    if-ge v0, v1, :L1
  .line 202
    aget v1, p2, v0
    aget-object v2, p1, v0
    aput-object v2, p0, v1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method

.method public static detect(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Z)Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/BinaryBitmap;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;Z)",
      "Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 10
  .line 82
    invoke-virtual { p0 }, Lcom/google/zxing/BinaryBitmap;->getBlackMatrix()Lcom/google/zxing/common/BitMatrix;
    move-result-object p0
  .line 83
    sget-object p1, Lcom/google/zxing/pdf417/detector/Detector;->ROTATIONS:[I
    array-length v0, p1
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
    aget v3, p1, v2
  .line 84
    invoke-static { p0, v3 }, Lcom/google/zxing/pdf417/detector/Detector;->applyRotation(Lcom/google/zxing/common/BitMatrix;I)Lcom/google/zxing/common/BitMatrix;
    move-result-object v4
  .line 85
    invoke-static { p2, v4 }, Lcom/google/zxing/pdf417/detector/Detector;->detect(ZLcom/google/zxing/common/BitMatrix;)Ljava/util/List;
    move-result-object v5
  .line 86
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v6
    if-nez v6, :L1
  .line 87
    new-instance p0, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;
    invoke-direct { p0, v4, v5, v3 }, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;-><init>(Lcom/google/zxing/common/BitMatrix;Ljava/util/List;I)V
    return-object p0
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 90
    new-instance p1, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;
    new-instance p2, Ljava/util/ArrayList;
    invoke-direct { p2 }, Ljava/util/ArrayList;-><init>()V
    invoke-direct { p1, p0, p2, v1 }, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;-><init>(Lcom/google/zxing/common/BitMatrix;Ljava/util/List;I)V
    return-object p1
.end method

.method private static detect(ZLcom/google/zxing/common/BitMatrix;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z",
      "Lcom/google/zxing/common/BitMatrix;",
      ")",
      "Ljava/util/List<",
      "[",
      "Lcom/google/zxing/ResultPoint;",
      ">;"
    }
  .end annotation
  .registers 10
  .line 117
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const/4 v1, 0
    move v2, v1
    move v3, v2
  :L0
    move v4, v3
  :L1
  .line 121
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v5
    if-ge v2, v5, :L10
  .line 122
    invoke-static { p1, v2, v3 }, Lcom/google/zxing/pdf417/detector/Detector;->findVertices(Lcom/google/zxing/common/BitMatrix;II)[Lcom/google/zxing/ResultPoint;
    move-result-object v3
  .line 124
    aget-object v5, v3, v1
    const/4 v6, 1
    if-nez v5, :L6
    const/4 v5, 3
    aget-object v7, v3, v5
    if-nez v7, :L6
    if-nez v4, :L2
    goto :L10
  :L2
  .line 133
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L5
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, [Lcom/google/zxing/ResultPoint;
  .line 134
    aget-object v7, v4, v6
    if-eqz v7, :L4
    int-to-float v2, v2
  .line 135
    invoke-virtual { v7 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v7
    invoke-static { v2, v7 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    float-to-int v2, v2
  :L4
  .line 137
    aget-object v4, v4, v5
    if-eqz v4, :L3
  .line 138
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v4
    float-to-int v4, v4
    invoke-static { v2, v4 }, Ljava/lang/Math;->max(II)I
    move-result v2
    goto :L3
  :L5
    add-int/lit8 v2, v2, 5
    move v3, v1
    goto :L0
  :L6
  .line 145
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    if-nez p0, :L7
    goto :L10
  :L7
    const/4 v2, 2
  .line 151
    aget-object v4, v3, v2
    if-eqz v4, :L8
  .line 152
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v4
    float-to-int v4, v4
  .line 153
    aget-object v2, v3, v2
    invoke-virtual { v2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v2
    goto :L9
  :L8
    const/4 v2, 4
  .line 155
    aget-object v4, v3, v2
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v4
    float-to-int v4, v4
  .line 156
    aget-object v2, v3, v2
    invoke-virtual { v2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v2
  :L9
    float-to-int v2, v2
    move v3, v4
    move v4, v6
    goto :L1
  :L10
    return-object v0
.end method

.method private static findGuardPattern(Lcom/google/zxing/common/BitMatrix;III[I[I)[I
  .registers 14
  .line 284
    array-length v0, p5
    const/4 v1, 0
    invoke-static { p5, v1, v0, v1 }, Ljava/util/Arrays;->fill([IIII)V
    move v0, v1
  :L0
  .line 289
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v2
    if-eqz v2, :L1
    if-lez p1, :L1
    add-int/lit8 v2, v0, 1
    const/4 v3, 3
    if-ge v0, v3, :L1
    add-int/lit8 p1, p1, -1
    move v0, v2
    goto :L0
  :L1
  .line 294
    array-length v0, p4
    move v2, p1
    move v3, v1
    move v4, v3
  :L2
    const v5, 1054280253
    const/4 v6, 1
    if-ge p1, p3, :L8
  .line 296
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v7
    if-eq v7, v4, :L3
  .line 298
    aget v5, p5, v3
    add-int/2addr v5, v6
    aput v5, p5, v3
    goto :L7
  :L3
    add-int/lit8 v7, v0, -1
    if-ne v3, v7, :L5
  .line 301
    invoke-static { p5, p4 }, Lcom/google/zxing/pdf417/detector/Detector;->patternMatchVariance([I[I)F
    move-result v7
    cmpg-float v5, v7, v5
    if-gez v5, :L4
  .line 302
    filled-new-array { v2, p1 }, [I
    move-result-object p0
    return-object p0
  :L4
  .line 304
    aget v5, p5, v1
    aget v7, p5, v6
    add-int/2addr v5, v7
    add-int/2addr v2, v5
    add-int/lit8 v5, v3, -1
    const/4 v7, 2
  .line 305
    invoke-static { p5, v7, p5, v1, v5 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 306
    aput v1, p5, v5
  .line 307
    aput v1, p5, v3
    add-int/lit8 v3, v3, -1
    goto :L6
  :L5
    add-int/lit8 v3, v3, 1
  :L6
  .line 312
    aput v6, p5, v3
    xor-int/lit8 v4, v4, 1
  :L7
    add-int/lit8 p1, p1, 1
    goto :L2
  :L8
    sub-int/2addr v0, v6
    if-ne v3, v0, :L9
  .line 317
    invoke-static { p5, p4 }, Lcom/google/zxing/pdf417/detector/Detector;->patternMatchVariance([I[I)F
    move-result p0
    cmpg-float p0, p0, v5
    if-gez p0, :L9
    sub-int/2addr p1, v6
  .line 318
    filled-new-array { v2, p1 }, [I
    move-result-object p0
    return-object p0
  :L9
    const/4 p0, 0
    return-object p0
.end method

.method private static findRowsWithPattern(Lcom/google/zxing/common/BitMatrix;IIIII[I)[Lcom/google/zxing/ResultPoint;
  .registers 23
    move/from16 v0, p1
    const/4 v1, 4
  .line 213
    new-array v1, v1, [Lcom/google/zxing/ResultPoint;
    move-object/from16 v8, p6
  .line 215
    array-length v2, v8
    new-array v9, v2, [I
    move/from16 v10, p3
  :L0
    const/4 v11, 1
    const/4 v12, 0
    if-ge v10, v0, :L4
    move-object/from16 v2, p0
    move/from16 v3, p4
    move v4, v10
    move/from16 v5, p2
    move-object/from16 v6, p6
    move-object v7, v9
  .line 217
    invoke-static/range { v2 .. v7 }, Lcom/google/zxing/pdf417/detector/Detector;->findGuardPattern(Lcom/google/zxing/common/BitMatrix;III[I[I)[I
    move-result-object v2
    if-eqz v2, :L3
    move v13, v10
    move-object v10, v2
  :L1
    if-lez v13, :L2
    add-int/lit8 v14, v13, -1
    move-object/from16 v2, p0
    move/from16 v3, p4
    move v4, v14
    move/from16 v5, p2
    move-object/from16 v6, p6
    move-object v7, v9
  .line 220
    invoke-static/range { v2 .. v7 }, Lcom/google/zxing/pdf417/detector/Detector;->findGuardPattern(Lcom/google/zxing/common/BitMatrix;III[I[I)[I
    move-result-object v2
    if-eqz v2, :L2
    move-object v10, v2
    move v13, v14
    goto :L1
  :L2
  .line 228
    new-instance v2, Lcom/google/zxing/ResultPoint;
    aget v3, v10, v12
    int-to-float v3, v3
    int-to-float v4, v13
    invoke-direct { v2, v3, v4 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v2, v1, v12
  .line 229
    new-instance v2, Lcom/google/zxing/ResultPoint;
    aget v3, v10, v11
    int-to-float v3, v3
    invoke-direct { v2, v3, v4 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v2, v1, v11
    move v2, v11
    move v10, v13
    goto :L5
  :L3
    add-int/lit8 v10, v10, 5
    goto :L0
  :L4
    move v2, v12
  :L5
    add-int/lit8 v3, v10, 1
    if-eqz v2, :L12
    const/4 v13, 2
  .line 238
    new-array v2, v13, [I
    aget-object v4, v1, v12
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v4
    float-to-int v4, v4
    aput v4, v2, v12
    aget-object v4, v1, v11
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v4
    float-to-int v4, v4
    aput v4, v2, v11
    move-object v14, v2
    move v15, v3
    move v7, v12
  :L6
    if-ge v15, v0, :L10
  .line 240
    aget v3, v14, v12
    move-object/from16 v2, p0
    move v4, v15
    move/from16 v5, p2
    move-object/from16 v6, p6
    move v13, v7
    move-object v7, v9
    invoke-static/range { v2 .. v7 }, Lcom/google/zxing/pdf417/detector/Detector;->findGuardPattern(Lcom/google/zxing/common/BitMatrix;III[I[I)[I
    move-result-object v2
    if-eqz v2, :L7
  .line 245
    aget v3, v14, v12
    aget v4, v2, v12
    sub-int/2addr v3, v4
  .line 246
    invoke-static { v3 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    const/4 v4, 5
    if-ge v3, v4, :L7
    aget v3, v14, v11
    aget v5, v2, v11
    sub-int/2addr v3, v5
  .line 247
    invoke-static { v3 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    if-ge v3, v4, :L7
    move-object v14, v2
    move v7, v12
    goto :L9
  :L7
    const/16 v2, 25
    if-le v13, v2, :L8
    goto :L11
  :L8
    add-int/lit8 v7, v13, 1
  :L9
    add-int/lit8 v15, v15, 1
    const/4 v13, 2
    goto :L6
  :L10
    move v13, v7
  :L11
    add-int/lit8 v7, v13, 1
    sub-int v3, v15, v7
  .line 259
    new-instance v0, Lcom/google/zxing/ResultPoint;
    aget v2, v14, v12
    int-to-float v2, v2
    int-to-float v4, v3
    invoke-direct { v0, v2, v4 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    const/4 v2, 2
    aput-object v0, v1, v2
  .line 260
    new-instance v0, Lcom/google/zxing/ResultPoint;
    aget v2, v14, v11
    int-to-float v2, v2
    invoke-direct { v0, v2, v4 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    const/4 v2, 3
    aput-object v0, v1, v2
  :L12
    sub-int/2addr v3, v10
    move/from16 v0, p5
    if-ge v3, v0, :L13
    const/4 v0, 0
  .line 263
    invoke-static { v1, v0 }, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V
  :L13
    return-object v1
.end method

.method private static findVertices(Lcom/google/zxing/common/BitMatrix;II)[Lcom/google/zxing/ResultPoint;
  .registers 14
  .line 178
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v7
  .line 179
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v8
    const/16 v0, 8
  .line 181
    new-array v9, v0, [Lcom/google/zxing/ResultPoint;
  .line 183
    sget-object v6, Lcom/google/zxing/pdf417/detector/Detector;->START_PATTERN:[I
    const/16 v10, 10
    move-object v0, p0
    move v1, v7
    move v2, v8
    move v3, p1
    move v4, p2
    move v5, v10
    invoke-static/range { v0 .. v6 }, Lcom/google/zxing/pdf417/detector/Detector;->findRowsWithPattern(Lcom/google/zxing/common/BitMatrix;IIIII[I)[Lcom/google/zxing/ResultPoint;
    move-result-object v0
    sget-object v1, Lcom/google/zxing/pdf417/detector/Detector;->INDEXES_START_PATTERN:[I
    invoke-static { v9, v0, v1 }, Lcom/google/zxing/pdf417/detector/Detector;->copyToResult([Lcom/google/zxing/ResultPoint;[Lcom/google/zxing/ResultPoint;[I)V
    const/4 v0, 4
  .line 186
    aget-object v1, v9, v0
    if-eqz v1, :L0
  .line 187
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result p1
    float-to-int p2, p1
  .line 188
    aget-object p1, v9, v0
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
    float-to-int p1, p1
    const/4 v0, 5
  .line 189
    aget-object v0, v9, v0
    if-eqz v0, :L0
  .line 190
    invoke-virtual { v0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    float-to-int v0, v0
    sub-int/2addr v0, p1
    int-to-float v0, v0
    const/high16 v1, 16128
    mul-float/2addr v0, v1
    const/high16 v1, 16672
  .line 192
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    float-to-int v0, v0
    move v3, p1
    move v4, p2
    move v5, v0
    goto :L1
  :L0
    move v3, p1
    move v4, p2
    move v5, v10
  :L1
  .line 195
    sget-object v6, Lcom/google/zxing/pdf417/detector/Detector;->STOP_PATTERN:[I
    move-object v0, p0
    move v1, v7
    move v2, v8
    invoke-static/range { v0 .. v6 }, Lcom/google/zxing/pdf417/detector/Detector;->findRowsWithPattern(Lcom/google/zxing/common/BitMatrix;IIIII[I)[Lcom/google/zxing/ResultPoint;
    move-result-object p0
    sget-object p1, Lcom/google/zxing/pdf417/detector/Detector;->INDEXES_STOP_PATTERN:[I
    invoke-static { v9, p0, p1 }, Lcom/google/zxing/pdf417/detector/Detector;->copyToResult([Lcom/google/zxing/ResultPoint;[Lcom/google/zxing/ResultPoint;[I)V
    return-object v9
.end method

.method private static patternMatchVariance([I[I)F
  .registers 12
  .line 334
    array-length v0, p0
    const/4 v1, 0
    move v2, v1
    move v3, v2
    move v4, v3
  :L0
    if-ge v2, v0, :L1
  .line 338
    aget v5, p0, v2
    add-int/2addr v3, v5
  .line 339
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
    const v5, 1061997773
    mul-float/2addr v5, v4
    const/4 v6, 0
  :L3
    if-ge v1, v0, :L7
  .line 354
    aget v7, p0, v1
  .line 355
    aget v8, p1, v1
    int-to-float v8, v8
    mul-float/2addr v8, v4
    int-to-float v7, v7
    cmpl-float v9, v7, v8
    if-lez v9, :L4
    sub-float/2addr v7, v8
    goto :L5
  :L4
    sub-float v7, v8, v7
  :L5
    cmpl-float v8, v7, v5
    if-lez v8, :L6
    return v2
  :L6
    add-float/2addr v6, v7
    add-int/lit8 v1, v1, 1
    goto :L3
  :L7
    div-float/2addr v6, v3
    return v6
.end method
