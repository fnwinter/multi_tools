.class public final Lcom/google/zxing/common/detector/WhiteRectangleDetector;
.super Ljava/lang/Object;
.source "WhiteRectangleDetector.java"

.field private final static CORR:I = 1

.field private final static INIT_SIZE:I = 10

.field private final downInit:I

.field private final height:I

.field private final image:Lcom/google/zxing/common/BitMatrix;

.field private final leftInit:I

.field private final rightInit:I

.field private final upInit:I

.field private final width:I

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 5
  .line 47
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    const/16 v2, 10
    invoke-direct { p0, p1, v2, v0, v1 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;-><init>(Lcom/google/zxing/common/BitMatrix;III)V
    return-void
.end method

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;III)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 8
  .line 57
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 58
    iput-object p1, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
  .line 59
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v0
    iput v0, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->height:I
  .line 60
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result p1
    iput p1, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->width:I
  .line 61
    div-int/lit8 p2, p2, 2
    sub-int v1, p3, p2
  .line 62
    iput v1, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->leftInit:I
    add-int/2addr p3, p2
  .line 63
    iput p3, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->rightInit:I
    sub-int v2, p4, p2
  .line 64
    iput v2, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->upInit:I
    add-int/2addr p4, p2
  .line 65
    iput p4, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->downInit:I
    if-ltz v2, :L0
    if-ltz v1, :L0
    if-ge p4, v0, :L0
    if-ge p3, p1, :L0
    return-void
  :L0
  .line 67
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private centerEdges(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)[Lcom/google/zxing/ResultPoint;
  .registers 16
  .line 273
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
  .line 274
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
  .line 275
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v1
  .line 276
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p2
  .line 277
    invoke-virtual { p3 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v2
  .line 278
    invoke-virtual { p3 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p3
  .line 279
    invoke-virtual { p4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v3
  .line 280
    invoke-virtual { p4 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p4
  .line 282
    iget v4, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->width:I
    int-to-float v4, v4
    const/high16 v5, 16384
    div-float/2addr v4, v5
    cmpg-float v4, v0, v4
    const/4 v5, 3
    const/4 v6, 2
    const/4 v7, 1
    const/4 v8, 0
    const/4 v9, 4
    const/high16 v10, 16256
    if-gez v4, :L0
  .line 283
    new-array v4, v9, [Lcom/google/zxing/ResultPoint;
    new-instance v9, Lcom/google/zxing/ResultPoint;
    sub-float/2addr v3, v10
    add-float/2addr p4, v10
    invoke-direct { v9, v3, p4 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v9, v4, v8
    new-instance p4, Lcom/google/zxing/ResultPoint;
    add-float/2addr v1, v10
    add-float/2addr p2, v10
    invoke-direct { p4, v1, p2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object p4, v4, v7
    new-instance p2, Lcom/google/zxing/ResultPoint;
    sub-float/2addr v2, v10
    sub-float/2addr p3, v10
    invoke-direct { p2, v2, p3 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object p2, v4, v6
    new-instance p2, Lcom/google/zxing/ResultPoint;
    add-float/2addr v0, v10
    sub-float/2addr p1, v10
    invoke-direct { p2, v0, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object p2, v4, v5
    return-object v4
  :L0
  .line 289
    new-array v4, v9, [Lcom/google/zxing/ResultPoint;
    new-instance v9, Lcom/google/zxing/ResultPoint;
    add-float/2addr v3, v10
    add-float/2addr p4, v10
    invoke-direct { v9, v3, p4 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v9, v4, v8
    new-instance p4, Lcom/google/zxing/ResultPoint;
    add-float/2addr v1, v10
    sub-float/2addr p2, v10
    invoke-direct { p4, v1, p2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object p4, v4, v7
    new-instance p2, Lcom/google/zxing/ResultPoint;
    sub-float/2addr v2, v10
    add-float/2addr p3, v10
    invoke-direct { p2, v2, p3 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object p2, v4, v6
    new-instance p2, Lcom/google/zxing/ResultPoint;
    sub-float/2addr v0, v10
    sub-float/2addr p1, v10
    invoke-direct { p2, v0, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object p2, v4, v5
    return-object v4
.end method

.method private containsBlackPoint(IIIZ)Z
  .registers 6
    const/4 v0, 1
    if-eqz p4, :L2
  :L0
    if-gt p1, p2, :L4
  .line 310
    iget-object p4, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p4, p1, p3 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result p4
    if-eqz p4, :L1
    return v0
  :L1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L2
    if-gt p1, p2, :L4
  .line 316
    iget-object p4, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p4, p3, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result p4
    if-eqz p4, :L3
    return v0
  :L3
    add-int/lit8 p1, p1, 1
    goto :L2
  :L4
    const/4 p1, 0
    return p1
.end method

.method private getBlackPointOnSegment(FFFF)Lcom/google/zxing/ResultPoint;
  .registers 10
  .line 236
    invoke-static { p1, p2, p3, p4 }, Lcom/google/zxing/common/detector/MathUtils;->distance(FFFF)F
    move-result v0
    invoke-static { v0 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v0
    sub-float/2addr p3, p1
    int-to-float v1, v0
    div-float/2addr p3, v1
    sub-float/2addr p4, p2
    div-float/2addr p4, v1
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
    int-to-float v2, v1
    mul-float v3, v2, p3
    add-float/2addr v3, p1
  .line 241
    invoke-static { v3 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v3
    mul-float/2addr v2, p4
    add-float/2addr v2, p2
  .line 242
    invoke-static { v2 }, Lcom/google/zxing/common/detector/MathUtils;->round(F)I
    move-result v2
  .line 243
    iget-object v4, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v4, v3, v2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v4
    if-eqz v4, :L1
  .line 244
    new-instance p1, Lcom/google/zxing/ResultPoint;
    int-to-float p2, v3
    int-to-float p3, v2
    invoke-direct { p1, p2, p3 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object p1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method public detect()[Lcom/google/zxing/ResultPoint;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 14
  .line 87
    iget v0, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->leftInit:I
  .line 88
    iget v1, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->rightInit:I
  .line 89
    iget v2, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->upInit:I
  .line 90
    iget v3, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->downInit:I
    const/4 v4, 0
    const/4 v5, 1
    move v7, v4
    move v8, v7
    move v9, v8
    move v10, v9
    move v6, v5
  :L0
    if-eqz v6, :L21
    move v11, v4
    move v6, v5
  :L1
    if-nez v6, :L2
    if-nez v7, :L4
  :L2
  .line 107
    iget v6, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->width:I
    if-ge v1, v6, :L4
  .line 108
    invoke-direct { p0, v2, v3, v1, v4 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->containsBlackPoint(IIIZ)Z
    move-result v6
    if-eqz v6, :L3
    add-int/lit8 v1, v1, 1
    move v7, v5
    move v11, v7
    goto :L1
  :L3
    if-nez v7, :L1
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
  .line 118
    iget v6, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->width:I
    if-lt v1, v6, :L6
  :L5
    move v4, v5
    goto/16 :L21
  :L6
    move v6, v5
  :L7
    if-nez v6, :L8
    if-nez v8, :L10
  :L8
  .line 127
    iget v6, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->height:I
    if-ge v3, v6, :L10
  .line 128
    invoke-direct { p0, v0, v1, v3, v5 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->containsBlackPoint(IIIZ)Z
    move-result v6
    if-eqz v6, :L9
    add-int/lit8 v3, v3, 1
    move v8, v5
    move v11, v8
    goto :L7
  :L9
    if-nez v8, :L7
    add-int/lit8 v3, v3, 1
    goto :L7
  :L10
  .line 138
    iget v6, p0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->height:I
    if-lt v3, v6, :L11
    goto :L5
  :L11
    move v6, v5
  :L12
    if-nez v6, :L13
    if-nez v9, :L15
  :L13
    if-ltz v0, :L15
  .line 148
    invoke-direct { p0, v2, v3, v0, v4 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->containsBlackPoint(IIIZ)Z
    move-result v6
    if-eqz v6, :L14
    add-int/lit8 v0, v0, -1
    move v9, v5
    move v11, v9
    goto :L12
  :L14
    if-nez v9, :L12
    add-int/lit8 v0, v0, -1
    goto :L12
  :L15
    if-gez v0, :L16
    goto :L5
  :L16
    move v6, v11
    move v11, v5
  :L17
    if-nez v11, :L18
    if-nez v10, :L20
  :L18
    if-ltz v2, :L20
  .line 168
    invoke-direct { p0, v0, v1, v2, v5 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->containsBlackPoint(IIIZ)Z
    move-result v11
    if-eqz v11, :L19
    add-int/lit8 v2, v2, -1
    move v6, v5
    move v10, v6
    goto :L17
  :L19
    if-nez v10, :L17
    add-int/lit8 v2, v2, -1
    goto :L17
  :L20
    if-gez v2, :L0
    goto :L5
  :L21
    if-nez v4, :L34
    sub-int v4, v1, v0
    const/4 v6, 0
    move v8, v5
    move-object v7, v6
  :L22
    if-nez v7, :L23
    if-ge v8, v4, :L23
    int-to-float v7, v0
    sub-int v9, v3, v8
    int-to-float v9, v9
    add-int v10, v0, v8
    int-to-float v10, v10
    int-to-float v11, v3
  .line 191
    invoke-direct { p0, v7, v9, v10, v11 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->getBlackPointOnSegment(FFFF)Lcom/google/zxing/ResultPoint;
    move-result-object v7
    add-int/lit8 v8, v8, 1
    goto :L22
  :L23
    if-eqz v7, :L33
    move v9, v5
    move-object v8, v6
  :L24
    if-nez v8, :L25
    if-ge v9, v4, :L25
    int-to-float v8, v0
    add-int v10, v2, v9
    int-to-float v10, v10
    add-int v11, v0, v9
    int-to-float v11, v11
    int-to-float v12, v2
  .line 201
    invoke-direct { p0, v8, v10, v11, v12 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->getBlackPointOnSegment(FFFF)Lcom/google/zxing/ResultPoint;
    move-result-object v8
    add-int/lit8 v9, v9, 1
    goto :L24
  :L25
    if-eqz v8, :L32
    move v9, v5
    move-object v0, v6
  :L26
    if-nez v0, :L27
    if-ge v9, v4, :L27
    int-to-float v0, v1
    add-int v10, v2, v9
    int-to-float v10, v10
    sub-int v11, v1, v9
    int-to-float v11, v11
    int-to-float v12, v2
  .line 211
    invoke-direct { p0, v0, v10, v11, v12 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->getBlackPointOnSegment(FFFF)Lcom/google/zxing/ResultPoint;
    move-result-object v0
    add-int/lit8 v9, v9, 1
    goto :L26
  :L27
    if-eqz v0, :L31
  :L28
    if-nez v6, :L29
    if-ge v5, v4, :L29
    int-to-float v2, v1
    sub-int v6, v3, v5
    int-to-float v6, v6
    sub-int v9, v1, v5
    int-to-float v9, v9
    int-to-float v10, v3
  .line 221
    invoke-direct { p0, v2, v6, v9, v10 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->getBlackPointOnSegment(FFFF)Lcom/google/zxing/ResultPoint;
    move-result-object v6
    add-int/lit8 v5, v5, 1
    goto :L28
  :L29
    if-eqz v6, :L30
  .line 228
    invoke-direct { p0, v6, v7, v0, v8 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->centerEdges(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)[Lcom/google/zxing/ResultPoint;
    move-result-object v0
    return-object v0
  :L30
  .line 225
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L31
  .line 215
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L32
  .line 205
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L33
  .line 195
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L34
  .line 231
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method
