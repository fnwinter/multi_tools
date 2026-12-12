.class public final Lcom/google/zxing/common/detector/MonochromeRectangleDetector;
.super Ljava/lang/Object;
.source "MonochromeRectangleDetector.java"

.annotation runtime Ljava/lang/Deprecated;
.end annotation

.field private final static MAX_MODULES:I = 32

.field private final image:Lcom/google/zxing/common/BitMatrix;

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;)V
  .registers 2
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 39
    iput-object p1, p0, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    return-void
.end method

.method private blackWhiteRange(IIIIZ)[I
  .registers 11
    add-int v0, p3, p4
    const/4 v1, 2
  .line 172
    div-int/2addr v0, v1
    move v2, v0
  :L0
    if-lt v2, p3, :L8
  .line 177
    iget-object v3, p0, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    if-eqz p5, :L1
    invoke-virtual { v3, v2, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v3
    if-eqz v3, :L3
    goto :L2
  :L1
    invoke-virtual { v3, p1, v2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v3
    if-eqz v3, :L3
  :L2
    add-int/lit8 v2, v2, -1
    goto :L0
  :L3
    move v3, v2
  :L4
    add-int/lit8 v3, v3, -1
    if-lt v3, p3, :L6
  .line 183
    iget-object v4, p0, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    if-eqz p5, :L5
    invoke-virtual { v4, v3, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v4
    if-eqz v4, :L4
    goto :L6
  :L5
  .line 184
    invoke-virtual { v4, p1, v3 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v4
    if-eqz v4, :L4
  :L6
    sub-int v4, v2, v3
    if-lt v3, p3, :L8
    if-le v4, p2, :L7
    goto :L8
  :L7
    move v2, v3
    goto :L0
  :L8
    const/4 p3, 1
    add-int/2addr v2, p3
  :L9
    if-ge v0, p4, :L17
  .line 197
    iget-object v3, p0, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    if-eqz p5, :L10
    invoke-virtual { v3, v0, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v3
    if-eqz v3, :L12
    goto :L11
  :L10
    invoke-virtual { v3, p1, v0 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v3
    if-eqz v3, :L12
  :L11
    add-int/lit8 v0, v0, 1
    goto :L9
  :L12
    move v3, v0
  :L13
    add-int/2addr v3, p3
    if-ge v3, p4, :L15
  .line 203
    iget-object v4, p0, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    if-eqz p5, :L14
    invoke-virtual { v4, v3, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v4
    if-eqz v4, :L13
    goto :L15
  :L14
  .line 204
    invoke-virtual { v4, p1, v3 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v4
    if-eqz v4, :L13
  :L15
    sub-int v4, v3, v0
    if-ge v3, p4, :L17
    if-le v4, p2, :L16
    goto :L17
  :L16
    move v0, v3
    goto :L9
  :L17
    add-int/lit8 v0, v0, -1
    if-le v0, v2, :L18
  .line 214
    new-array p1, v1, [I
    const/4 p2, 0
    aput v2, p1, p2
    aput v0, p1, p3
    return-object p1
  :L18
    const/4 p1, 0
    return-object p1
.end method

.method private findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 23
    move/from16 v0, p5
    const/4 v1, 0
    move v3, p1
    move v8, v0
  :L0
    move/from16 v6, p8
    if-ge v8, v6, :L12
    move/from16 v5, p7
    if-lt v8, v5, :L12
    move/from16 v11, p4
    if-ge v3, v11, :L12
    move/from16 v10, p3
    if-lt v3, v10, :L12
    if-nez p2, :L1
    const/4 v12, 1
    move-object v7, p0
    move/from16 v9, p9
  .line 118
    invoke-direct/range { v7 .. v12 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->blackWhiteRange(IIIIZ)[I
    move-result-object v2
    move-object v7, v2
    goto :L2
  :L1
    const/4 v7, 0
    move-object v2, p0
    move/from16 v4, p9
  .line 121
    invoke-direct/range { v2 .. v7 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->blackWhiteRange(IIIIZ)[I
    move-result-object v7
  :L2
    if-nez v7, :L11
    if-eqz v1, :L10
    const/4 v2, 1
    const/4 v4, 0
    if-nez p2, :L6
    sub-int v8, v8, p6
  .line 130
    aget v0, v1, v4
    if-ge v0, p1, :L5
  .line 131
    aget v0, v1, v2
    if-le v0, p1, :L4
  .line 133
    new-instance p1, Lcom/google/zxing/ResultPoint;
    if-lez p6, :L3
    move v2, v4
  :L3
    aget v0, v1, v2
    int-to-float v0, v0
    int-to-float v1, v8
    invoke-direct { p1, v0, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object p1
  :L4
  .line 135
    new-instance p1, Lcom/google/zxing/ResultPoint;
    aget v0, v1, v4
    int-to-float v0, v0
    int-to-float v1, v8
    invoke-direct { p1, v0, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object p1
  :L5
  .line 137
    new-instance p1, Lcom/google/zxing/ResultPoint;
    aget v0, v1, v2
    int-to-float v0, v0
    int-to-float v1, v8
    invoke-direct { p1, v0, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object p1
  :L6
    sub-int/2addr v3, p2
  .line 141
    aget p1, v1, v4
    if-ge p1, v0, :L9
  .line 142
    aget p1, v1, v2
    if-le p1, v0, :L8
  .line 143
    new-instance p1, Lcom/google/zxing/ResultPoint;
    int-to-float v0, v3
    if-gez p2, :L7
    move v2, v4
  :L7
    aget v1, v1, v2
    int-to-float v1, v1
    invoke-direct { p1, v0, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object p1
  :L8
  .line 145
    new-instance p1, Lcom/google/zxing/ResultPoint;
    int-to-float v0, v3
    aget v1, v1, v4
    int-to-float v1, v1
    invoke-direct { p1, v0, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object p1
  :L9
  .line 147
    new-instance p1, Lcom/google/zxing/ResultPoint;
    int-to-float v0, v3
    aget v1, v1, v2
    int-to-float v1, v1
    invoke-direct { p1, v0, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object p1
  :L10
  .line 125
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L11
    add-int v8, v8, p6
    add-int/2addr v3, p2
    move-object v1, v7
    goto/16 :L0
  :L12
  .line 153
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method public detect()[Lcom/google/zxing/ResultPoint;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 17
    move-object/from16 v0, p0
  .line 53
    iget-object v1, v0, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v8
  .line 54
    iget-object v1, v0, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v4
  .line 55
    div-int/lit8 v5, v8, 2
  .line 56
    div-int/lit8 v1, v4, 2
  .line 57
    div-int/lit16 v2, v8, 256
    const/4 v10, 1
    invoke-static { v10, v2 }, Ljava/lang/Math;->max(II)I
    move-result v11
  .line 58
    div-int/lit16 v2, v4, 256
    invoke-static { v10, v2 }, Ljava/lang/Math;->max(II)I
    move-result v12
    neg-int v6, v11
  .line 64
    div-int/lit8 v9, v1, 2
    const/4 v2, 0
    const/4 v3, 0
    const/4 v7, 0
    invoke-direct/range { v0 .. v9 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
    move-result-object v2
    move v13, v6
    move v14, v9
  .line 66
    invoke-virtual { v2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    float-to-int v0, v0
    add-int/lit8 v7, v0, -1
    neg-int v2, v12
  .line 67
    div-int/lit8 v9, v5, 2
    const/4 v6, 0
    move-object/from16 v0, p0
    invoke-direct/range { v0 .. v9 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
    move-result-object v15
  .line 69
    invoke-virtual { v15 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    float-to-int v0, v0
    add-int/lit8 v3, v0, -1
    move-object/from16 v0, p0
    move v2, v12
  .line 70
    invoke-direct/range { v0 .. v9 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
    move-result-object v12
  .line 72
    invoke-virtual { v12 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    float-to-int v0, v0
    add-int/lit8 v4, v0, 1
    const/4 v2, 0
    move-object/from16 v0, p0
    move v6, v11
    move v9, v14
  .line 73
    invoke-direct/range { v0 .. v9 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
    move-result-object v11
  .line 75
    invoke-virtual { v11 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    float-to-int v0, v0
    add-int/lit8 v8, v0, 1
  .line 78
    div-int/lit8 v9, v1, 4
    move-object/from16 v0, p0
    move v6, v13
    invoke-direct/range { v0 .. v9 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
    move-result-object v1
    const/4 v0, 4
  .line 81
    new-array v0, v0, [Lcom/google/zxing/ResultPoint;
    aput-object v1, v0, v2
    aput-object v15, v0, v10
    const/4 v1, 2
    aput-object v12, v0, v1
    const/4 v1, 3
    aput-object v11, v0, v1
    return-object v0
.end method
