.class final Lcom/google/zxing/pdf417/decoder/BoundingBox;
.super Ljava/lang/Object;
.source "BoundingBox.java"

.field private final bottomLeft:Lcom/google/zxing/ResultPoint;

.field private final bottomRight:Lcom/google/zxing/ResultPoint;

.field private final image:Lcom/google/zxing/common/BitMatrix;

.field private final maxX:I

.field private final maxY:I

.field private final minX:I

.field private final minY:I

.field private final topLeft:Lcom/google/zxing/ResultPoint;

.field private final topRight:Lcom/google/zxing/ResultPoint;

.method constructor <init>(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 9
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    const/4 v1, 1
    if-eqz p2, :L1
    if-nez p3, :L0
    goto :L1
  :L0
    move v2, v0
    goto :L2
  :L1
    move v2, v1
  :L2
    if-eqz p4, :L3
    if-nez p5, :L4
  :L3
    move v0, v1
  :L4
    if-eqz v2, :L6
    if-nez v0, :L5
    goto :L6
  :L5
  .line 46
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L6
    if-eqz v2, :L7
  .line 49
    new-instance p2, Lcom/google/zxing/ResultPoint;
    invoke-virtual { p4 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p3
    const/4 v0, 0
    invoke-direct { p2, v0, p3 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  .line 50
    new-instance p3, Lcom/google/zxing/ResultPoint;
    invoke-virtual { p5 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    invoke-direct { p3, v0, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    goto :L8
  :L7
    if-eqz v0, :L8
  .line 52
    new-instance p4, Lcom/google/zxing/ResultPoint;
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result p5
    sub-int/2addr p5, v1
    int-to-float p5, p5
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    invoke-direct { p4, p5, v0 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  .line 53
    new-instance p5, Lcom/google/zxing/ResultPoint;
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v0
    sub-int/2addr v0, v1
    int-to-float v0, v0
    invoke-virtual { p3 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    invoke-direct { p5, v0, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  :L8
  .line 55
    iput-object p1, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->image:Lcom/google/zxing/common/BitMatrix;
  .line 56
    iput-object p2, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topLeft:Lcom/google/zxing/ResultPoint;
  .line 57
    iput-object p3, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomLeft:Lcom/google/zxing/ResultPoint;
  .line 58
    iput-object p4, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topRight:Lcom/google/zxing/ResultPoint;
  .line 59
    iput-object p5, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomRight:Lcom/google/zxing/ResultPoint;
  .line 60
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result p1
    invoke-virtual { p3 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    invoke-static { p1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    float-to-int p1, p1
    iput p1, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->minX:I
  .line 61
    invoke-virtual { p4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result p1
    invoke-virtual { p5 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result p1
    float-to-int p1, p1
    iput p1, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->maxX:I
  .line 62
    invoke-virtual { p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
    invoke-virtual { p4 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p2
    invoke-static { p1, p2 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    float-to-int p1, p1
    iput p1, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->minY:I
  .line 63
    invoke-virtual { p3 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
    invoke-virtual { p5 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p2
    invoke-static { p1, p2 }, Ljava/lang/Math;->max(FF)F
    move-result p1
    float-to-int p1, p1
    iput p1, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->maxY:I
    return-void
.end method

.method constructor <init>(Lcom/google/zxing/pdf417/decoder/BoundingBox;)V
  .registers 3
  .line 66
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 67
    iget-object v0, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->image:Lcom/google/zxing/common/BitMatrix;
    iput-object v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->image:Lcom/google/zxing/common/BitMatrix;
  .line 68
    iget-object v0, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topLeft:Lcom/google/zxing/ResultPoint;
    iput-object v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topLeft:Lcom/google/zxing/ResultPoint;
  .line 69
    iget-object v0, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomLeft:Lcom/google/zxing/ResultPoint;
    iput-object v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomLeft:Lcom/google/zxing/ResultPoint;
  .line 70
    iget-object v0, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topRight:Lcom/google/zxing/ResultPoint;
    iput-object v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topRight:Lcom/google/zxing/ResultPoint;
  .line 71
    iget-object v0, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomRight:Lcom/google/zxing/ResultPoint;
    iput-object v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomRight:Lcom/google/zxing/ResultPoint;
  .line 72
    iget v0, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->minX:I
    iput v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->minX:I
  .line 73
    iget v0, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->maxX:I
    iput v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->maxX:I
  .line 74
    iget v0, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->minY:I
    iput v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->minY:I
  .line 75
    iget p1, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->maxY:I
    iput p1, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->maxY:I
    return-void
.end method

.method static merge(Lcom/google/zxing/pdf417/decoder/BoundingBox;Lcom/google/zxing/pdf417/decoder/BoundingBox;)Lcom/google/zxing/pdf417/decoder/BoundingBox;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 9
    if-nez p0, :L0
    return-object p1
  :L0
    if-nez p1, :L1
    return-object p0
  :L1
  .line 85
    new-instance v6, Lcom/google/zxing/pdf417/decoder/BoundingBox;
    iget-object v1, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->image:Lcom/google/zxing/common/BitMatrix;
    iget-object v2, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topLeft:Lcom/google/zxing/ResultPoint;
    iget-object v3, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomLeft:Lcom/google/zxing/ResultPoint;
    iget-object v4, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topRight:Lcom/google/zxing/ResultPoint;
    iget-object v5, p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomRight:Lcom/google/zxing/ResultPoint;
    move-object v0, v6
    invoke-direct/range { v0 .. v5 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;-><init>(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)V
    return-object v6
.end method

.method addMissingRows(IIZ)Lcom/google/zxing/pdf417/decoder/BoundingBox;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 16
  .line 89
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topLeft:Lcom/google/zxing/ResultPoint;
  .line 90
    iget-object v1, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomLeft:Lcom/google/zxing/ResultPoint;
  .line 91
    iget-object v2, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topRight:Lcom/google/zxing/ResultPoint;
  .line 92
    iget-object v3, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomRight:Lcom/google/zxing/ResultPoint;
    if-lez p1, :L4
    if-eqz p3, :L0
    move-object v4, v0
    goto :L1
  :L0
    move-object v4, v2
  :L1
  .line 96
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v5
    float-to-int v5, v5
    sub-int/2addr v5, p1
    if-gez v5, :L2
    const/4 v5, 0
  :L2
  .line 100
    new-instance p1, Lcom/google/zxing/ResultPoint;
    invoke-virtual { v4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v4
    int-to-float v5, v5
    invoke-direct { p1, v4, v5 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    if-eqz p3, :L3
    move-object v8, p1
    goto :L5
  :L3
    move-object v10, p1
    move-object v8, v0
    goto :L6
  :L4
    move-object v8, v0
  :L5
    move-object v10, v2
  :L6
    if-lez p2, :L11
    if-eqz p3, :L7
  .line 109
    iget-object p1, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomLeft:Lcom/google/zxing/ResultPoint;
    goto :L8
  :L7
    iget-object p1, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomRight:Lcom/google/zxing/ResultPoint;
  :L8
  .line 110
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    float-to-int v0, v0
    add-int/2addr v0, p2
  .line 111
    iget-object p2, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result p2
    if-lt v0, p2, :L9
  .line 112
    iget-object p2, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result p2
    add-int/lit8 v0, p2, -1
  :L9
  .line 114
    new-instance p2, Lcom/google/zxing/ResultPoint;
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result p1
    int-to-float v0, v0
    invoke-direct { p2, p1, v0 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    if-eqz p3, :L10
    move-object v9, p2
    goto :L12
  :L10
    move-object v11, p2
    move-object v9, v1
    goto :L13
  :L11
    move-object v9, v1
  :L12
    move-object v11, v3
  :L13
  .line 122
    new-instance p1, Lcom/google/zxing/pdf417/decoder/BoundingBox;
    iget-object v7, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->image:Lcom/google/zxing/common/BitMatrix;
    move-object v6, p1
    invoke-direct/range { v6 .. v11 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;-><init>(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)V
    return-object p1
.end method

.method getBottomLeft()Lcom/google/zxing/ResultPoint;
  .registers 2
  .line 150
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomLeft:Lcom/google/zxing/ResultPoint;
    return-object v0
.end method

.method getBottomRight()Lcom/google/zxing/ResultPoint;
  .registers 2
  .line 154
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->bottomRight:Lcom/google/zxing/ResultPoint;
    return-object v0
.end method

.method getMaxX()I
  .registers 2
  .line 130
    iget v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->maxX:I
    return v0
.end method

.method getMaxY()I
  .registers 2
  .line 138
    iget v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->maxY:I
    return v0
.end method

.method getMinX()I
  .registers 2
  .line 126
    iget v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->minX:I
    return v0
.end method

.method getMinY()I
  .registers 2
  .line 134
    iget v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->minY:I
    return v0
.end method

.method getTopLeft()Lcom/google/zxing/ResultPoint;
  .registers 2
  .line 142
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topLeft:Lcom/google/zxing/ResultPoint;
    return-object v0
.end method

.method getTopRight()Lcom/google/zxing/ResultPoint;
  .registers 2
  .line 146
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/BoundingBox;->topRight:Lcom/google/zxing/ResultPoint;
    return-object v0
.end method
