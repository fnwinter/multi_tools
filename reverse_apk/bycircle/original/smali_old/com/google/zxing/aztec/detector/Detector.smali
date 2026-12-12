.class public final Lcom/google/zxing/aztec/detector/Detector;
.super Ljava/lang/Object;
.source "Detector.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;,
    Lcom/google/zxing/aztec/detector/Detector$Point;
  }
.end annotation

.field private final static EXPECTED_CORNER_BITS:[I

.field private compact:Z

.field private final image:Lcom/google/zxing/common/BitMatrix;

.field private nbCenterLayers:I

.field private nbDataBlocks:I

.field private nbLayers:I

.field private shift:I

.method static constructor <clinit>()V
  .registers 4
    const/16 v0, 2107
    const/16 v1, 1799
    const/16 v2, 3808
    const/16 v3, 476
  .line 39
    filled-new-array { v2, v3, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/aztec/detector/Detector;->EXPECTED_CORNER_BITS:[I
    return-void
.end method

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;)V
  .registers 2
  .line 54
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 55
    iput-object p1, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    return-void
.end method

.method private static distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
  .registers 4
  .line 576
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p0
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v1
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
    invoke-static { v0, p0, v1, p1 }, Lcom/google/zxing/common/detector/MathUtils;->distance(FFFF)F
    move-result p0
    return p0
.end method

.method private static distance(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)F
  .registers 4
  .line 572
    invoke-virtual { p0 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result p0
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v1
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result p1
    invoke-static { v0, p0, v1, p1 }, Lcom/google/zxing/common/detector/MathUtils;->distance(IIII)F
    move-result p0
    return p0
.end method

.method private static expandSquare([Lcom/google/zxing/ResultPoint;II)[Lcom/google/zxing/ResultPoint;
  .registers 13
    int-to-float p2, p2
    int-to-float p1, p1
    const/high16 v0, 16384
    mul-float/2addr p1, v0
    div-float/2addr p2, p1
    const/4 p1, 0
  .line 543
    aget-object v1, p0, p1
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v1
    const/4 v2, 2
    aget-object v3, p0, v2
    invoke-virtual { v3 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v3
    sub-float/2addr v1, v3
  .line 544
    aget-object v3, p0, p1
    invoke-virtual { v3 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v3
    aget-object v4, p0, v2
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v4
    sub-float/2addr v3, v4
  .line 545
    aget-object v4, p0, p1
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v4
    aget-object v5, p0, v2
    invoke-virtual { v5 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v5
    add-float/2addr v4, v5
    div-float/2addr v4, v0
  .line 546
    aget-object v5, p0, p1
    invoke-virtual { v5 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v5
    aget-object v6, p0, v2
    invoke-virtual { v6 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v6
    add-float/2addr v5, v6
    div-float/2addr v5, v0
  .line 548
    new-instance v6, Lcom/google/zxing/ResultPoint;
    mul-float/2addr v1, p2
    add-float v7, v4, v1
    mul-float/2addr v3, p2
    add-float v8, v5, v3
    invoke-direct { v6, v7, v8 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  .line 549
    new-instance v7, Lcom/google/zxing/ResultPoint;
    sub-float/2addr v4, v1
    sub-float/2addr v5, v3
    invoke-direct { v7, v4, v5 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    const/4 v1, 1
  .line 551
    aget-object v3, p0, v1
    invoke-virtual { v3 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v3
    const/4 v4, 3
    aget-object v5, p0, v4
    invoke-virtual { v5 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v5
    sub-float/2addr v3, v5
  .line 552
    aget-object v5, p0, v1
    invoke-virtual { v5 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v5
    aget-object v8, p0, v4
    invoke-virtual { v8 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v8
    sub-float/2addr v5, v8
  .line 553
    aget-object v8, p0, v1
    invoke-virtual { v8 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v8
    aget-object v9, p0, v4
    invoke-virtual { v9 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v9
    add-float/2addr v8, v9
    div-float/2addr v8, v0
  .line 554
    aget-object v9, p0, v1
    invoke-virtual { v9 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v9
    aget-object p0, p0, v4
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p0
    add-float/2addr v9, p0
    div-float/2addr v9, v0
  .line 555
    new-instance p0, Lcom/google/zxing/ResultPoint;
    mul-float/2addr v3, p2
    add-float v0, v8, v3
    mul-float/2addr p2, v5
    add-float v5, v9, p2
    invoke-direct { p0, v0, v5 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  .line 556
    new-instance v0, Lcom/google/zxing/ResultPoint;
    sub-float/2addr v8, v3
    sub-float/2addr v9, p2
    invoke-direct { v0, v8, v9 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    const/4 p2, 4
  .line 558
    new-array p2, p2, [Lcom/google/zxing/ResultPoint;
    aput-object v6, p2, p1
    aput-object p0, p2, v1
    aput-object v7, p2, v2
    aput-object v0, p2, v4
    return-object p2
.end method

.method private extractParameters([Lcom/google/zxing/ResultPoint;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 10
    const/4 v0, 0
  .line 108
    aget-object v1, p1, v0
    invoke-direct { p0, v1 }, Lcom/google/zxing/aztec/detector/Detector;->isValid(Lcom/google/zxing/ResultPoint;)Z
    move-result v1
    if-eqz v1, :L6
    const/4 v1, 1
    aget-object v2, p1, v1
    invoke-direct { p0, v2 }, Lcom/google/zxing/aztec/detector/Detector;->isValid(Lcom/google/zxing/ResultPoint;)Z
    move-result v2
    if-eqz v2, :L6
    const/4 v2, 2
    aget-object v3, p1, v2
  .line 109
    invoke-direct { p0, v3 }, Lcom/google/zxing/aztec/detector/Detector;->isValid(Lcom/google/zxing/ResultPoint;)Z
    move-result v3
    if-eqz v3, :L6
    const/4 v3, 3
    aget-object v4, p1, v3
    invoke-direct { p0, v4 }, Lcom/google/zxing/aztec/detector/Detector;->isValid(Lcom/google/zxing/ResultPoint;)Z
    move-result v4
    if-eqz v4, :L6
  .line 112
    iget v4, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    mul-int/2addr v4, v2
  .line 114
    aget-object v5, p1, v0
    aget-object v6, p1, v1
  .line 115
    invoke-direct { p0, v5, v6, v4 }, Lcom/google/zxing/aztec/detector/Detector;->sampleLine(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)I
    move-result v5
    aget-object v6, p1, v1
    aget-object v7, p1, v2
  .line 116
    invoke-direct { p0, v6, v7, v4 }, Lcom/google/zxing/aztec/detector/Detector;->sampleLine(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)I
    move-result v6
    aget-object v2, p1, v2
    aget-object v7, p1, v3
  .line 117
    invoke-direct { p0, v2, v7, v4 }, Lcom/google/zxing/aztec/detector/Detector;->sampleLine(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)I
    move-result v2
    aget-object v3, p1, v3
    aget-object p1, p1, v0
  .line 118
    invoke-direct { p0, v3, p1, v4 }, Lcom/google/zxing/aztec/detector/Detector;->sampleLine(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)I
    move-result p1
    filled-new-array { v5, v6, v2, p1 }, [I
    move-result-object p1
  .line 125
    invoke-static { p1, v4 }, Lcom/google/zxing/aztec/detector/Detector;->getRotation([II)I
    move-result v2
    iput v2, p0, Lcom/google/zxing/aztec/detector/Detector;->shift:I
    const-wide/16 v2, 0
  :L0
    const/4 v4, 4
    if-ge v0, v4, :L3
  .line 130
    iget v5, p0, Lcom/google/zxing/aztec/detector/Detector;->shift:I
    add-int/2addr v5, v0
    rem-int/2addr v5, v4
    aget v4, p1, v5
  .line 131
    iget-boolean v5, p0, Lcom/google/zxing/aztec/detector/Detector;->compact:Z
    if-eqz v5, :L1
    const/4 v5, 7
    shl-long/2addr v2, v5
    shr-int/lit8 v4, v4, 1
    and-int/lit8 v4, v4, 127
    int-to-long v4, v4
    goto :L2
  :L1
    const/16 v5, 10
    shl-long/2addr v2, v5
    shr-int/lit8 v5, v4, 2
    and-int/lit16 v5, v5, 992
    shr-int/lit8 v4, v4, 1
    and-int/lit8 v4, v4, 31
    add-int/2addr v5, v4
    int-to-long v4, v5
  :L2
    add-long/2addr v2, v4
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 144
    iget-boolean p1, p0, Lcom/google/zxing/aztec/detector/Detector;->compact:Z
    invoke-static { v2, v3, p1 }, Lcom/google/zxing/aztec/detector/Detector;->getCorrectedParameterData(JZ)Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;
    move-result-object p1
  .line 145
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;->getData()I
    move-result v0
  .line 147
    iget-boolean v2, p0, Lcom/google/zxing/aztec/detector/Detector;->compact:Z
    if-eqz v2, :L4
    shr-int/lit8 v2, v0, 6
    add-int/2addr v2, v1
  .line 149
    iput v2, p0, Lcom/google/zxing/aztec/detector/Detector;->nbLayers:I
    and-int/lit8 v0, v0, 63
    add-int/2addr v0, v1
  .line 150
    iput v0, p0, Lcom/google/zxing/aztec/detector/Detector;->nbDataBlocks:I
    goto :L5
  :L4
    shr-int/lit8 v2, v0, 11
    add-int/2addr v2, v1
  .line 153
    iput v2, p0, Lcom/google/zxing/aztec/detector/Detector;->nbLayers:I
    and-int/lit16 v0, v0, 2047
    add-int/2addr v0, v1
  .line 154
    iput v0, p0, Lcom/google/zxing/aztec/detector/Detector;->nbDataBlocks:I
  :L5
  .line 157
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;->getErrorsCorrected()I
    move-result p1
    return p1
  :L6
  .line 110
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private getBullsEyeCorners(Lcom/google/zxing/aztec/detector/Detector$Point;)[Lcom/google/zxing/ResultPoint;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 16
    const/4 v0, 1
  .line 253
    iput v0, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    move-object v1, p1
    move-object v2, v1
    move-object v3, v2
    move v4, v0
  :L0
    iget v5, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    const/16 v6, 9
    const/4 v7, 2
    if-ge v5, v6, :L2
    const/4 v5, -1
  .line 254
    invoke-direct { p0, p1, v4, v0, v5 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v6
  .line 255
    invoke-direct { p0, v1, v4, v0, v0 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v8
  .line 256
    invoke-direct { p0, v2, v4, v5, v0 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v9
  .line 257
    invoke-direct { p0, v3, v4, v5, v5 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v5
  .line 263
    iget v10, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    if-le v10, v7, :L1
  .line 264
    invoke-static { v5, v6 }, Lcom/google/zxing/aztec/detector/Detector;->distance(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)F
    move-result v10
    iget v11, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    int-to-float v11, v11
    mul-float/2addr v10, v11
    invoke-static { v3, p1 }, Lcom/google/zxing/aztec/detector/Detector;->distance(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)F
    move-result v11
    iget v12, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    add-int/2addr v12, v7
    int-to-float v12, v12
    mul-float/2addr v11, v12
    div-float/2addr v10, v11
    float-to-double v10, v10
    const-wide/high16 v12, 16360
    cmpg-double v12, v10, v12
    if-ltz v12, :L2
    const-wide/high16 v12, 16372
    cmpl-double v10, v10, v12
    if-gtz v10, :L2
  .line 265
    invoke-direct { p0, v6, v8, v9, v5 }, Lcom/google/zxing/aztec/detector/Detector;->isWhiteOrBlackRectangle(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)Z
    move-result v10
    if-nez v10, :L1
    goto :L2
  :L1
    xor-int/lit8 v4, v4, 1
  .line 253
    iget p1, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    add-int/2addr p1, v0
    iput p1, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    move-object v3, v5
    move-object p1, v6
    move-object v1, v8
    move-object v2, v9
    goto :L0
  :L2
  .line 278
    iget v4, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    const/4 v5, 5
    if-eq v4, v5, :L4
    const/4 v6, 7
    if-ne v4, v6, :L3
    goto :L4
  :L3
  .line 279
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L4
    const/4 v6, 0
    if-ne v4, v5, :L5
    move v4, v0
    goto :L6
  :L5
    move v4, v6
  :L6
  .line 282
    iput-boolean v4, p0, Lcom/google/zxing/aztec/detector/Detector;->compact:Z
  .line 286
    new-instance v4, Lcom/google/zxing/ResultPoint;
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v5
    int-to-float v5, v5
    const/high16 v8, 16128
    add-float/2addr v5, v8
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result p1
    int-to-float p1, p1
    sub-float/2addr p1, v8
    invoke-direct { v4, v5, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  .line 287
    new-instance p1, Lcom/google/zxing/ResultPoint;
    invoke-virtual { v1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v5
    int-to-float v5, v5
    add-float/2addr v5, v8
    invoke-virtual { v1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result v1
    int-to-float v1, v1
    add-float/2addr v1, v8
    invoke-direct { p1, v5, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  .line 288
    new-instance v1, Lcom/google/zxing/ResultPoint;
    invoke-virtual { v2 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v5
    int-to-float v5, v5
    sub-float/2addr v5, v8
    invoke-virtual { v2 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v2, v8
    invoke-direct { v1, v5, v2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  .line 289
    new-instance v2, Lcom/google/zxing/ResultPoint;
    invoke-virtual { v3 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v5
    int-to-float v5, v5
    sub-float/2addr v5, v8
    invoke-virtual { v3 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result v3
    int-to-float v3, v3
    sub-float/2addr v3, v8
    invoke-direct { v2, v5, v3 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    const/4 v3, 4
  .line 293
    new-array v3, v3, [Lcom/google/zxing/ResultPoint;
    aput-object v4, v3, v6
    aput-object p1, v3, v0
    aput-object v1, v3, v7
    const/4 p1, 3
    aput-object v2, v3, p1
    iget v0, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    mul-int/lit8 v1, v0, 2
    sub-int/2addr v1, p1
    mul-int/2addr v0, v7
    invoke-static { v3, v1, v0 }, Lcom/google/zxing/aztec/detector/Detector;->expandSquare([Lcom/google/zxing/ResultPoint;II)[Lcom/google/zxing/ResultPoint;
    move-result-object p1
    return-object p1
.end method

.method private getColor(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)I
  .registers 14
  .line 474
    invoke-static { p1, p2 }, Lcom/google/zxing/aztec/detector/Detector;->distance(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)F
    move-result v0
    const/4 v1, 0
    cmpl-float v1, v0, v1
    const/4 v2, 0
    if-nez v1, :L0
    return v2
  :L0
  .line 478
    invoke-virtual { p2 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v1
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v3
    sub-int/2addr v1, v3
    int-to-float v1, v1
    div-float/2addr v1, v0
  .line 479
    invoke-virtual { p2 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result p2
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result v3
    sub-int/2addr p2, v3
    int-to-float p2, p2
    div-float/2addr p2, v0
  .line 482
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v3
    int-to-float v3, v3
  .line 483
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result v4
    int-to-float v4, v4
  .line 485
    iget-object v5, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v6
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result p1
    invoke-virtual { v5, v6, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result p1
    float-to-double v5, v0
  .line 487
    invoke-static { v5, v6 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v5
    double-to-int v5, v5
    move v6, v2
    move v7, v6
  :L1
    if-ge v6, v5, :L3
  .line 489
    iget-object v8, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-static { v3 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v9
    invoke-static { v4 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v10
    invoke-virtual { v8, v9, v10 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v8
    if-eq v8, p1, :L2
    add-int/lit8 v7, v7, 1
  :L2
    add-float/2addr v3, v1
    add-float/2addr v4, p2
    add-int/lit8 v6, v6, 1
    goto :L1
  :L3
    int-to-float p2, v7
    div-float/2addr p2, v0
    const v0, 1036831949
    cmpl-float v1, p2, v0
    if-lez v1, :L4
    const v1, 1063675494
    cmpg-float v1, p2, v1
    if-gez v1, :L4
    return v2
  :L4
    cmpg-float p2, p2, v0
    const/4 v0, 1
    if-gtz p2, :L5
    move v2, v0
  :L5
    if-ne v2, p1, :L6
    goto :L7
  :L6
    const/4 v0, -1
  :L7
    return v0
.end method

.method private static getCorrectedParameterData(JZ)Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catch Lcom/google/zxing/common/reedsolomon/ReedSolomonException; { :L3 .. :L4 } :L7
  .registers 8
    const/4 v0, 4
    if-eqz p2, :L0
    const/4 p2, 7
    const/4 v1, 2
    goto :L1
  :L0
    const/16 p2, 10
    move v1, v0
  :L1
    sub-int v2, p2, v1
  .line 213
    new-array v3, p2, [I
    add-int/lit8 p2, p2, -1
  :L2
    if-ltz p2, :L3
    long-to-int v4, p0
    and-int/lit8 v4, v4, 15
  .line 215
    aput v4, v3, p2
    shr-long/2addr p0, v0
    add-int/lit8 p2, p2, -1
    goto :L2
  :L3
  .line 221
    new-instance p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;
    sget-object p1, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_PARAM:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-direct { p0, p1 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;)V
  .line 222
    invoke-virtual { p0, v3, v2 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->decodeWithECCount([II)I
    move-result p0
  :L4
    const/4 p1, 0
    move p2, p1
  :L5
    if-ge p1, v1, :L6
    shl-int/lit8 p2, p2, 4
  .line 230
    aget v0, v3, p1
    add-int/2addr p2, v0
    add-int/lit8 p1, p1, 1
    goto :L5
  :L6
  .line 232
    new-instance p1, Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;
    invoke-direct { p1, p2, p0 }, Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;-><init>(II)V
    return-object p1
  :L7
  .line 224
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private getDimension()I
  .registers 3
  .line 580
    iget-boolean v0, p0, Lcom/google/zxing/aztec/detector/Detector;->compact:Z
    if-eqz v0, :L0
  .line 581
    iget v0, p0, Lcom/google/zxing/aztec/detector/Detector;->nbLayers:I
    mul-int/lit8 v0, v0, 4
    add-int/lit8 v0, v0, 11
    return v0
  :L0
  .line 583
    iget v0, p0, Lcom/google/zxing/aztec/detector/Detector;->nbLayers:I
    mul-int/lit8 v1, v0, 4
    mul-int/lit8 v0, v0, 2
    add-int/lit8 v0, v0, 6
    div-int/lit8 v0, v0, 15
    mul-int/lit8 v0, v0, 2
    add-int/2addr v1, v0
    add-int/lit8 v1, v1, 15
    return v1
.end method

.method private getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
  .registers 7
  .line 509
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v0
    add-int/2addr v0, p3
  .line 510
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result p1
  :L0
    add-int/2addr p1, p4
  .line 512
    invoke-direct { p0, v0, p1 }, Lcom/google/zxing/aztec/detector/Detector;->isValid(II)Z
    move-result v1
    if-eqz v1, :L1
    iget-object v1, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1, v0, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v1
    if-ne v1, p2, :L1
    add-int/2addr v0, p3
    goto :L0
  :L1
    sub-int/2addr v0, p3
    sub-int/2addr p1, p4
  :L2
  .line 520
    invoke-direct { p0, v0, p1 }, Lcom/google/zxing/aztec/detector/Detector;->isValid(II)Z
    move-result v1
    if-eqz v1, :L3
    iget-object v1, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1, v0, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v1
    if-ne v1, p2, :L3
    add-int/2addr v0, p3
    goto :L2
  :L3
    sub-int/2addr v0, p3
  :L4
  .line 525
    invoke-direct { p0, v0, p1 }, Lcom/google/zxing/aztec/detector/Detector;->isValid(II)Z
    move-result p3
    if-eqz p3, :L5
    iget-object p3, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p3, v0, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result p3
    if-ne p3, p2, :L5
    add-int/2addr p1, p4
    goto :L4
  :L5
    sub-int/2addr p1, p4
  .line 530
    new-instance p2, Lcom/google/zxing/aztec/detector/Detector$Point;
    invoke-direct { p2, v0, p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
    return-object p2
.end method

.method private getMatrixCenter()Lcom/google/zxing/aztec/detector/Detector$Point;
  .catch Lcom/google/zxing/NotFoundException; { :L0 .. :L1 } :L2
  .catch Lcom/google/zxing/NotFoundException; { :L4 .. :L5 } :L6
  .registers 13
    const/4 v0, 3
    const/4 v1, 2
    const/4 v2, -1
    const/4 v3, 1
    const/4 v4, 0
  :L0
  .line 313
    new-instance v5, Lcom/google/zxing/common/detector/WhiteRectangleDetector;
    iget-object v6, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v5, v6 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;-><init>(Lcom/google/zxing/common/BitMatrix;)V
    invoke-virtual { v5 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->detect()[Lcom/google/zxing/ResultPoint;
    move-result-object v5
  .line 314
    aget-object v6, v5, v4
  .line 315
    aget-object v7, v5, v3
  .line 316
    aget-object v8, v5, v1
  .line 317
    aget-object v5, v5, v0
  :L1
    goto :L3
  :L2
  .line 323
    iget-object v5, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v5 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v5
    div-int/2addr v5, v1
  .line 324
    iget-object v6, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v6 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v6
    div-int/2addr v6, v1
  .line 325
    new-instance v7, Lcom/google/zxing/aztec/detector/Detector$Point;
    add-int/lit8 v8, v5, 7
    add-int/lit8 v9, v6, -7
    invoke-direct { v7, v8, v9 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
    invoke-direct { p0, v7, v4, v3, v2 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/google/zxing/aztec/detector/Detector$Point;->toResultPoint()Lcom/google/zxing/ResultPoint;
    move-result-object v7
  .line 326
    new-instance v10, Lcom/google/zxing/aztec/detector/Detector$Point;
    add-int/lit8 v6, v6, 7
    invoke-direct { v10, v8, v6 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
    invoke-direct { p0, v10, v4, v3, v3 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v8
    invoke-virtual { v8 }, Lcom/google/zxing/aztec/detector/Detector$Point;->toResultPoint()Lcom/google/zxing/ResultPoint;
    move-result-object v8
  .line 327
    new-instance v10, Lcom/google/zxing/aztec/detector/Detector$Point;
    add-int/lit8 v5, v5, -7
    invoke-direct { v10, v5, v6 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
    invoke-direct { p0, v10, v4, v2, v3 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v6
    invoke-virtual { v6 }, Lcom/google/zxing/aztec/detector/Detector$Point;->toResultPoint()Lcom/google/zxing/ResultPoint;
    move-result-object v6
  .line 328
    new-instance v10, Lcom/google/zxing/aztec/detector/Detector$Point;
    invoke-direct { v10, v5, v9 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
    invoke-direct { p0, v10, v4, v2, v2 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v5
    invoke-virtual { v5 }, Lcom/google/zxing/aztec/detector/Detector$Point;->toResultPoint()Lcom/google/zxing/ResultPoint;
    move-result-object v5
    move-object v11, v8
    move-object v8, v6
    move-object v6, v7
    move-object v7, v11
  :L3
  .line 333
    invoke-virtual { v6 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v9
    invoke-virtual { v5 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v10
    add-float/2addr v9, v10
    invoke-virtual { v7 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v10
    add-float/2addr v9, v10
    invoke-virtual { v8 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v10
    add-float/2addr v9, v10
    const/high16 v10, 16512
    div-float/2addr v9, v10
    invoke-static { v9 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v9
  .line 334
    invoke-virtual { v6 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v6
    invoke-virtual { v5 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v5
    add-float/2addr v6, v5
    invoke-virtual { v7 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v5
    add-float/2addr v6, v5
    invoke-virtual { v8 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v5
    add-float/2addr v6, v5
    div-float/2addr v6, v10
    invoke-static { v6 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v5
  :L4
  .line 340
    new-instance v6, Lcom/google/zxing/common/detector/WhiteRectangleDetector;
    iget-object v7, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    const/16 v8, 15
    invoke-direct { v6, v7, v8, v9, v5 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;-><init>(Lcom/google/zxing/common/BitMatrix;III)V
    invoke-virtual { v6 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->detect()[Lcom/google/zxing/ResultPoint;
    move-result-object v6
  .line 341
    aget-object v7, v6, v4
  .line 342
    aget-object v8, v6, v3
  .line 343
    aget-object v1, v6, v1
  .line 344
    aget-object v0, v6, v0
  :L5
    goto :L7
  :L6
  .line 348
    new-instance v0, Lcom/google/zxing/aztec/detector/Detector$Point;
    add-int/lit8 v1, v9, 7
    add-int/lit8 v6, v5, -7
    invoke-direct { v0, v1, v6 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
    invoke-direct { p0, v0, v4, v3, v2 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/zxing/aztec/detector/Detector$Point;->toResultPoint()Lcom/google/zxing/ResultPoint;
    move-result-object v7
  .line 349
    new-instance v0, Lcom/google/zxing/aztec/detector/Detector$Point;
    add-int/lit8 v5, v5, 7
    invoke-direct { v0, v1, v5 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
    invoke-direct { p0, v0, v4, v3, v3 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/zxing/aztec/detector/Detector$Point;->toResultPoint()Lcom/google/zxing/ResultPoint;
    move-result-object v8
  .line 350
    new-instance v0, Lcom/google/zxing/aztec/detector/Detector$Point;
    add-int/lit8 v9, v9, -7
    invoke-direct { v0, v9, v5 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
    invoke-direct { p0, v0, v4, v2, v3 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/zxing/aztec/detector/Detector$Point;->toResultPoint()Lcom/google/zxing/ResultPoint;
    move-result-object v1
  .line 351
    new-instance v0, Lcom/google/zxing/aztec/detector/Detector$Point;
    invoke-direct { v0, v9, v6 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
    invoke-direct { p0, v0, v4, v2, v2 }, Lcom/google/zxing/aztec/detector/Detector;->getFirstDifferent(Lcom/google/zxing/aztec/detector/Detector$Point;ZII)Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/zxing/aztec/detector/Detector$Point;->toResultPoint()Lcom/google/zxing/ResultPoint;
    move-result-object v0
  :L7
  .line 355
    invoke-virtual { v7 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v2
    invoke-virtual { v0 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v3
    add-float/2addr v2, v3
    invoke-virtual { v8 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v3
    add-float/2addr v2, v3
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v3
    add-float/2addr v2, v3
    div-float/2addr v2, v10
    invoke-static { v2 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v2
  .line 356
    invoke-virtual { v7 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v3
    invoke-virtual { v0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    add-float/2addr v3, v0
    invoke-virtual { v8 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    add-float/2addr v3, v0
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    add-float/2addr v3, v0
    div-float/2addr v3, v10
    invoke-static { v3 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v0
  .line 358
    new-instance v1, Lcom/google/zxing/aztec/detector/Detector$Point;
    invoke-direct { v1, v2, v0 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
    return-object v1
.end method

.method private getMatrixCornerPoints([Lcom/google/zxing/ResultPoint;)[Lcom/google/zxing/ResultPoint;
  .registers 4
  .line 368
    iget v0, p0, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    mul-int/lit8 v0, v0, 2
    invoke-direct { p0 }, Lcom/google/zxing/aztec/detector/Detector;->getDimension()I
    move-result v1
    invoke-static { p1, v0, v1 }, Lcom/google/zxing/aztec/detector/Detector;->expandSquare([Lcom/google/zxing/ResultPoint;II)[Lcom/google/zxing/ResultPoint;
    move-result-object p1
    return-object p1
.end method

.method private static getRotation([II)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 8
  .line 171
    array-length v0, p0
    const/4 v1, 0
    move v2, v1
    move v3, v2
  :L0
    const/4 v4, 2
    if-ge v2, v0, :L1
    aget v5, p0, v2
    add-int/lit8 v4, p1, -2
    shr-int v4, v5, v4
    shl-int/lit8 v4, v4, 1
    and-int/lit8 v5, v5, 1
    add-int/2addr v4, v5
    shl-int/lit8 v3, v3, 3
    add-int/2addr v3, v4
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    and-int/lit8 p0, v3, 1
    shl-int/lit8 p0, p0, 11
    shr-int/lit8 p1, v3, 1
    add-int/2addr p0, p1
  :L2
    const/4 p1, 4
    if-ge v1, p1, :L4
  .line 184
    sget-object p1, Lcom/google/zxing/aztec/detector/Detector;->EXPECTED_CORNER_BITS:[I
    aget p1, p1, v1
    xor-int/2addr p1, p0
    invoke-static { p1 }, Ljava/lang/Integer;->bitCount(I)I
    move-result p1
    if-gt p1, v4, :L3
    return v1
  :L3
    add-int/lit8 v1, v1, 1
    goto :L2
  :L4
  .line 188
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private isValid(II)Z
  .registers 4
    if-ltz p1, :L0
  .line 562
    iget-object v0, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v0
    if-ge p1, v0, :L0
    if-ltz p2, :L0
    iget-object p1, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result p1
    if-ge p2, p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private isValid(Lcom/google/zxing/ResultPoint;)Z
  .registers 3
  .line 566
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v0
  .line 567
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
    invoke-static { p1 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result p1
  .line 568
    invoke-direct { p0, v0, p1 }, Lcom/google/zxing/aztec/detector/Detector;->isValid(II)Z
    move-result p1
    return p1
.end method

.method private isWhiteOrBlackRectangle(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)Z
  .registers 10
  .line 437
    new-instance v0, Lcom/google/zxing/aztec/detector/Detector$Point;
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v1
    add-int/lit8 v1, v1, -3
    const/4 v2, 0
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    iget-object v3, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v3
    const/4 v4, 1
    sub-int/2addr v3, v4
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result p1
    add-int/lit8 p1, p1, 3
    invoke-static { v3, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    invoke-direct { v0, v1, p1 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
  .line 438
    new-instance p1, Lcom/google/zxing/aztec/detector/Detector$Point;
    invoke-virtual { p2 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v1
    add-int/lit8 v1, v1, -3
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    invoke-virtual { p2 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result p2
    add-int/lit8 p2, p2, -3
    invoke-static { v2, p2 }, Ljava/lang/Math;->max(II)I
    move-result p2
    invoke-direct { p1, v1, p2 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
  .line 439
    new-instance p2, Lcom/google/zxing/aztec/detector/Detector$Point;
    iget-object v1, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v1
    sub-int/2addr v1, v4
    invoke-virtual { p3 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v3
    add-int/lit8 v3, v3, 3
    invoke-static { v1, v3 }, Ljava/lang/Math;->min(II)I
    move-result v1
    iget-object v3, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
  .line 440
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v3
    sub-int/2addr v3, v4
    invoke-virtual { p3 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result p3
    add-int/lit8 p3, p3, -3
    invoke-static { v3, p3 }, Ljava/lang/Math;->min(II)I
    move-result p3
    invoke-static { v2, p3 }, Ljava/lang/Math;->max(II)I
    move-result p3
    invoke-direct { p2, v1, p3 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
  .line 441
    new-instance p3, Lcom/google/zxing/aztec/detector/Detector$Point;
    iget-object v1, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v1
    sub-int/2addr v1, v4
    invoke-virtual { p4 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getX()I
    move-result v3
    add-int/lit8 v3, v3, 3
    invoke-static { v1, v3 }, Ljava/lang/Math;->min(II)I
    move-result v1
    iget-object v3, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
  .line 442
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v3
    sub-int/2addr v3, v4
    invoke-virtual { p4 }, Lcom/google/zxing/aztec/detector/Detector$Point;->getY()I
    move-result p4
    add-int/lit8 p4, p4, 3
    invoke-static { v3, p4 }, Ljava/lang/Math;->min(II)I
    move-result p4
    invoke-direct { p3, v1, p4 }, Lcom/google/zxing/aztec/detector/Detector$Point;-><init>(II)V
  .line 444
    invoke-direct { p0, p3, v0 }, Lcom/google/zxing/aztec/detector/Detector;->getColor(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)I
    move-result p4
    if-nez p4, :L0
    return v2
  :L0
  .line 450
    invoke-direct { p0, v0, p1 }, Lcom/google/zxing/aztec/detector/Detector;->getColor(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)I
    move-result v0
    if-eq v0, p4, :L1
    return v2
  :L1
  .line 456
    invoke-direct { p0, p1, p2 }, Lcom/google/zxing/aztec/detector/Detector;->getColor(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)I
    move-result p1
    if-eq p1, p4, :L2
    return v2
  :L2
  .line 462
    invoke-direct { p0, p2, p3 }, Lcom/google/zxing/aztec/detector/Detector;->getColor(Lcom/google/zxing/aztec/detector/Detector$Point;Lcom/google/zxing/aztec/detector/Detector$Point;)I
    move-result p1
    if-ne p1, p4, :L3
    move v2, v4
  :L3
    return v2
.end method

.method private sampleGrid(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 26
    move-object/from16 v1, p1
  .line 382
    invoke-static { }, Lcom/google/zxing/common/GridSampler;->getInstance()Lcom/google/zxing/common/GridSampler;
    move-result-object v0
  .line 383
    invoke-direct/range { p0 .. p0 }, Lcom/google/zxing/aztec/detector/Detector;->getDimension()I
    move-result v4
    move v3, v4
    move v2, v4
    int-to-float v4, v4
    const/high16 v5, 16384
    div-float v6, v4, v5
    move-object/from16 v15, p0
  .line 385
    iget v8, v15, Lcom/google/zxing/aztec/detector/Detector;->nbCenterLayers:I
    int-to-float v4, v8
    sub-float v5, v6, v4
    move v7, v5
    move v4, v5
    move v10, v5
    int-to-float v8, v8
    add-float/2addr v6, v8
    move v8, v6
    move v9, v6
    move v11, v6
  .line 395
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v12
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v13
  .line 396
    invoke-virtual/range { p3 .. p3 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v14
    invoke-virtual/range { p3 .. p3 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v16
    move/from16 v15, v16
  .line 397
    invoke-virtual/range { p4 .. p4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v16
    invoke-virtual/range { p4 .. p4 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v17
  .line 398
    invoke-virtual/range { p5 .. p5 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v18
    invoke-virtual/range { p5 .. p5 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v19
  .line 388
    invoke-virtual/range { v0 .. v19 }, Lcom/google/zxing/common/GridSampler;->sampleGrid(Lcom/google/zxing/common/BitMatrix;IIFFFFFFFFFFFFFFFF)Lcom/google/zxing/common/BitMatrix;
    move-result-object v0
    return-object v0
.end method

.method private sampleLine(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)I
  .registers 11
  .line 412
    invoke-static { p1, p2 }, Lcom/google/zxing/aztec/detector/Detector;->distance(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)F
    move-result v0
    int-to-float v1, p3
    div-float v1, v0, v1
  .line 414
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v2
  .line 415
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v3
  .line 416
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v4
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v5
    sub-float/2addr v4, v5
    mul-float/2addr v4, v1
    div-float/2addr v4, v0
  .line 417
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p2
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
    sub-float/2addr p2, p1
    mul-float/2addr v1, p2
    div-float/2addr v1, v0
    const/4 p1, 0
    move p2, p1
  :L0
    if-ge p1, p3, :L2
  .line 419
    iget-object v0, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    int-to-float v5, p1
    mul-float v6, v5, v4
    add-float/2addr v6, v2
    invoke-static { v6 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v6
    mul-float/2addr v5, v1
    add-float/2addr v5, v3
    invoke-static { v5 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v5
    invoke-virtual { v0, v6, v5 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v0
    if-eqz v0, :L1
    sub-int v0, p3, p1
    const/4 v5, 1
    sub-int/2addr v0, v5
    shl-int v0, v5, v0
    or-int/2addr p2, v0
  :L1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L2
    return p2
.end method

.method public detect()Lcom/google/zxing/aztec/AztecDetectorResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 2
    const/4 v0, 0
  .line 59
    invoke-virtual { p0, v0 }, Lcom/google/zxing/aztec/detector/Detector;->detect(Z)Lcom/google/zxing/aztec/AztecDetectorResult;
    move-result-object v0
    return-object v0
.end method

.method public detect(Z)Lcom/google/zxing/aztec/AztecDetectorResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 13
  .line 72
    invoke-direct { p0 }, Lcom/google/zxing/aztec/detector/Detector;->getMatrixCenter()Lcom/google/zxing/aztec/detector/Detector$Point;
    move-result-object v0
  .line 76
    invoke-direct { p0, v0 }, Lcom/google/zxing/aztec/detector/Detector;->getBullsEyeCorners(Lcom/google/zxing/aztec/detector/Detector$Point;)[Lcom/google/zxing/ResultPoint;
    move-result-object v0
    if-eqz p1, :L0
    const/4 p1, 0
  .line 79
    aget-object v1, v0, p1
    const/4 v2, 2
  .line 80
    aget-object v3, v0, v2
    aput-object v3, v0, p1
  .line 81
    aput-object v1, v0, v2
  :L0
  .line 85
    invoke-direct { p0, v0 }, Lcom/google/zxing/aztec/detector/Detector;->extractParameters([Lcom/google/zxing/ResultPoint;)I
    move-result v10
  .line 88
    iget-object v2, p0, Lcom/google/zxing/aztec/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    iget p1, p0, Lcom/google/zxing/aztec/detector/Detector;->shift:I
    rem-int/lit8 v1, p1, 4
    aget-object v3, v0, v1
    add-int/lit8 v1, p1, 1
    rem-int/lit8 v1, v1, 4
    aget-object v4, v0, v1
    add-int/lit8 v1, p1, 2
    rem-int/lit8 v1, v1, 4
    aget-object v5, v0, v1
    add-int/lit8 p1, p1, 3
    rem-int/lit8 p1, p1, 4
    aget-object v6, v0, p1
    move-object v1, p0
    invoke-direct/range { v1 .. v6 }, Lcom/google/zxing/aztec/detector/Detector;->sampleGrid(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)Lcom/google/zxing/common/BitMatrix;
    move-result-object v5
  .line 95
    invoke-direct { p0, v0 }, Lcom/google/zxing/aztec/detector/Detector;->getMatrixCornerPoints([Lcom/google/zxing/ResultPoint;)[Lcom/google/zxing/ResultPoint;
    move-result-object v6
  .line 97
    new-instance p1, Lcom/google/zxing/aztec/AztecDetectorResult;
    iget-boolean v7, p0, Lcom/google/zxing/aztec/detector/Detector;->compact:Z
    iget v8, p0, Lcom/google/zxing/aztec/detector/Detector;->nbDataBlocks:I
    iget v9, p0, Lcom/google/zxing/aztec/detector/Detector;->nbLayers:I
    move-object v4, p1
    invoke-direct/range { v4 .. v10 }, Lcom/google/zxing/aztec/AztecDetectorResult;-><init>(Lcom/google/zxing/common/BitMatrix;[Lcom/google/zxing/ResultPoint;ZIII)V
    return-object p1
.end method
