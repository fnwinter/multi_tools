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
    goto :L19
  :L18
    const/4 p1, 0
  :L19
    return-object p1
.end method

.method private findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 25
    move/from16 v0, p1
    move/from16 v1, p5
    const/4 v2, 0
    move/from16 v9, p8
    move v11, v0
    move v10, v1
  :L0
    if-ge v10, v9, :L12
    move/from16 v12, p7
    if-lt v10, v12, :L12
    move/from16 v13, p4
    if-ge v11, v13, :L12
    move/from16 v14, p3
    if-lt v11, v14, :L12
    if-nez p2, :L1
    const/4 v8, 1
    move-object v3, p0
    move v4, v10
    move/from16 v5, p9
    move/from16 v6, p3
    move/from16 v7, p4
  .line 118
    invoke-direct/range { v3 .. v8 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->blackWhiteRange(IIIIZ)[I
    move-result-object v3
    goto :L2
  :L1
    const/4 v8, 0
    move-object v3, p0
    move v4, v11
    move/from16 v5, p9
    move/from16 v6, p7
    move/from16 v7, p8
  .line 121
    invoke-direct/range { v3 .. v8 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->blackWhiteRange(IIIIZ)[I
    move-result-object v3
  :L2
    if-nez v3, :L11
    if-eqz v2, :L10
    const/4 v3, 1
    const/4 v4, 0
    if-nez p2, :L6
    sub-int v10, v10, p6
  .line 130
    aget v1, v2, v4
    if-ge v1, v0, :L5
  .line 131
    aget v1, v2, v3
    if-le v1, v0, :L4
  .line 133
    new-instance v0, Lcom/google/zxing/ResultPoint;
    if-lez p6, :L3
    move v3, v4
  :L3
    aget v1, v2, v3
    int-to-float v1, v1
    int-to-float v2, v10
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object v0
  :L4
  .line 135
    new-instance v0, Lcom/google/zxing/ResultPoint;
    aget v1, v2, v4
    int-to-float v1, v1
    int-to-float v2, v10
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object v0
  :L5
  .line 137
    new-instance v0, Lcom/google/zxing/ResultPoint;
    aget v1, v2, v3
    int-to-float v1, v1
    int-to-float v2, v10
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object v0
  :L6
    sub-int v11, v11, p2
  .line 141
    aget v0, v2, v4
    if-ge v0, v1, :L9
  .line 142
    aget v0, v2, v3
    if-le v0, v1, :L8
  .line 143
    new-instance v0, Lcom/google/zxing/ResultPoint;
    int-to-float v1, v11
    if-gez p2, :L7
    move v3, v4
  :L7
    aget v2, v2, v3
    int-to-float v2, v2
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object v0
  :L8
  .line 145
    new-instance v0, Lcom/google/zxing/ResultPoint;
    int-to-float v1, v11
    aget v2, v2, v4
    int-to-float v2, v2
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object v0
  :L9
  .line 147
    new-instance v0, Lcom/google/zxing/ResultPoint;
    int-to-float v1, v11
    aget v2, v2, v3
    int-to-float v2, v2
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object v0
  :L10
  .line 125
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L11
    add-int v10, v10, p6
    add-int v11, v11, p2
    move-object v2, v3
    goto/16 :L0
  :L12
  .line 153
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method

.method public detect()[Lcom/google/zxing/ResultPoint;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 25
    move-object/from16 v10, p0
  .line 53
    iget-object v0, v10, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v11
  .line 54
    iget-object v0, v10, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v12
  .line 55
    div-int/lit8 v13, v11, 2
  .line 56
    div-int/lit8 v14, v12, 2
  .line 57
    div-int/lit16 v0, v11, 256
    const/4 v15, 1
    invoke-static { v15, v0 }, Ljava/lang/Math;->max(II)I
    move-result v9
  .line 58
    div-int/lit16 v0, v12, 256
    invoke-static { v15, v0 }, Ljava/lang/Math;->max(II)I
    move-result v8
    neg-int v7, v9
  .line 64
    div-int/lit8 v16, v14, 2
    const/4 v2, 0
    const/16 v17, 0
    const/16 v18, 0
    move-object/from16 v0, p0
    move v1, v14
    move/from16 v3, v17
    move v4, v12
    move v5, v13
    move v6, v7
    move/from16 v19, v7
    move/from16 v7, v18
    move/from16 v20, v8
    move v8, v11
    move/from16 v18, v9
    move/from16 v9, v16
    invoke-direct/range { v0 .. v9 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
    move-result-object v0
  .line 66
    invoke-virtual { v0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    float-to-int v0, v0
    add-int/lit8 v21, v0, -1
    move/from16 v9, v20
    neg-int v2, v9
  .line 67
    div-int/lit8 v20, v13, 2
    const/4 v6, 0
    move-object/from16 v0, p0
    move/from16 v7, v21
    move/from16 v17, v9
    move/from16 v9, v20
    invoke-direct/range { v0 .. v9 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
    move-result-object v22
  .line 69
    invoke-virtual/range { v22 .. v22 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    float-to-int v0, v0
    add-int/lit8 v23, v0, -1
    move-object/from16 v0, p0
    move/from16 v2, v17
    move/from16 v3, v23
  .line 70
    invoke-direct/range { v0 .. v9 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
    move-result-object v12
  .line 72
    invoke-virtual { v12 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    float-to-int v0, v0
    add-int/lit8 v17, v0, 1
    const/4 v2, 0
    move-object/from16 v0, p0
    move/from16 v4, v17
    move/from16 v6, v18
    move/from16 v9, v16
  .line 73
    invoke-direct/range { v0 .. v9 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
    move-result-object v11
  .line 75
    invoke-virtual { v11 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    float-to-int v0, v0
    add-int/lit8 v8, v0, 1
  .line 78
    div-int/lit8 v9, v14, 4
    move-object/from16 v0, p0
    move/from16 v6, v19
    invoke-direct/range { v0 .. v9 }, Lcom/google/zxing/common/detector/MonochromeRectangleDetector;->findCornerFromCenter(IIIIIIIII)Lcom/google/zxing/ResultPoint;
    move-result-object v0
    const/4 v1, 4
  .line 81
    new-array v1, v1, [Lcom/google/zxing/ResultPoint;
    aput-object v0, v1, v2
    aput-object v22, v1, v15
    const/4 v0, 2
    aput-object v12, v1, v0
    const/4 v0, 3
    aput-object v11, v1, v0
    return-object v1
.end method
