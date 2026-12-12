.class public final Lcom/google/zxing/common/DefaultGridSampler;
.super Lcom/google/zxing/common/GridSampler;
.source "DefaultGridSampler.java"

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Lcom/google/zxing/common/GridSampler;-><init>()V
    return-void
.end method

.method public sampleGrid(Lcom/google/zxing/common/BitMatrix;IIFFFFFFFFFFFFFFFF)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 25
  .line 39
    invoke-static/range { p4 .. p19 }, Lcom/google/zxing/common/PerspectiveTransform;->quadrilateralToQuadrilateral(FFFFFFFFFFFFFFFF)Lcom/google/zxing/common/PerspectiveTransform;
    move-result-object v0
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v4, p3
  .line 43
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/google/zxing/common/DefaultGridSampler;->sampleGrid(Lcom/google/zxing/common/BitMatrix;IILcom/google/zxing/common/PerspectiveTransform;)Lcom/google/zxing/common/BitMatrix;
    move-result-object v0
    return-object v0
.end method

.method public sampleGrid(Lcom/google/zxing/common/BitMatrix;IILcom/google/zxing/common/PerspectiveTransform;)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catch Ljava/lang/ArrayIndexOutOfBoundsException; { :L4 .. :L5 } :L6
  .registers 13
    if-lez p2, :L9
    if-lez p3, :L9
  .line 54
    new-instance v0, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v0, p2, p3 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    mul-int/lit8 p2, p2, 2
  .line 55
    new-array v1, p2, [F
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, p3, :L8
    int-to-float v4, v3
    const/high16 v5, 16128
    add-float/2addr v4, v5
    move v6, v2
  :L1
    if-ge v6, p2, :L2
  .line 60
    div-int/lit8 v7, v6, 2
    int-to-float v7, v7
    add-float/2addr v7, v5
    aput v7, v1, v6
    add-int/lit8 v7, v6, 1
  .line 61
    aput v4, v1, v7
    add-int/lit8 v6, v6, 2
    goto :L1
  :L2
  .line 63
    invoke-virtual { p4, v1 }, Lcom/google/zxing/common/PerspectiveTransform;->transformPoints([F)V
  .line 66
    invoke-static { p1, v1 }, Lcom/google/zxing/common/DefaultGridSampler;->checkAndNudgePoints(Lcom/google/zxing/common/BitMatrix;[F)V
    move v4, v2
  :L3
    if-ge v4, p2, :L7
  :L4
  .line 69
    aget v5, v1, v4
    float-to-int v5, v5
    add-int/lit8 v6, v4, 1
    aget v6, v1, v6
    float-to-int v6, v6
    invoke-virtual { p1, v5, v6 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v5
    if-eqz v5, :L5
  .line 71
    div-int/lit8 v5, v4, 2
    invoke-virtual { v0, v5, v3 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L5
    add-int/lit8 v4, v4, 2
    goto :L3
  :L6
  .line 82
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L7
    add-int/lit8 v3, v3, 1
    goto :L0
  :L8
    return-object v0
  :L9
  .line 52
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method
