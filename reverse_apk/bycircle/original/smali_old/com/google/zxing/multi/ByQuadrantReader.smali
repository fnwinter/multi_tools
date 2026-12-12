.class public final Lcom/google/zxing/multi/ByQuadrantReader;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Reader;
.source "ByQuadrantReader.java"

.field private final delegate:Lcom/google/zxing/Reader;

.method public constructor <init>(Lcom/google/zxing/Reader;)V
  .registers 2
  .line 43
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 44
    iput-object p1, p0, Lcom/google/zxing/multi/ByQuadrantReader;->delegate:Lcom/google/zxing/Reader;
    return-void
.end method

.method private static makeAbsolute([Lcom/google/zxing/ResultPoint;II)V
  .registers 8
    if-eqz p0, :L2
    const/4 v0, 0
  :L0
  .line 108
    array-length v1, p0
    if-ge v0, v1, :L2
  .line 109
    aget-object v1, p0, v0
    if-eqz v1, :L1
  .line 111
    new-instance v2, Lcom/google/zxing/ResultPoint;
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v3
    int-to-float v4, p1
    add-float/2addr v3, v4
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    int-to-float v4, p2
    add-float/2addr v1, v4
    invoke-direct { v2, v3, v1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v2, p0, v0
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    return-void
.end method

.method public decode(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/ChecksumException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 50
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/multi/ByQuadrantReader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
.end method

.method public decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/BinaryBitmap;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/ChecksumException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L0 .. :L1 } :L2
  .catch Lcom/google/zxing/NotFoundException; { :L2 .. :L3 } :L4
  .catch Lcom/google/zxing/NotFoundException; { :L4 .. :L5 } :L6
  .catch Lcom/google/zxing/NotFoundException; { :L6 .. :L7 } :L8
  .registers 8
  .line 57
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->getWidth()I
    move-result v0
  .line 58
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->getHeight()I
    move-result v1
  .line 59
    div-int/lit8 v0, v0, 2
  .line 60
    div-int/lit8 v1, v1, 2
    const/4 v2, 0
  :L0
  .line 64
    iget-object v3, p0, Lcom/google/zxing/multi/ByQuadrantReader;->delegate:Lcom/google/zxing/Reader;
    invoke-virtual { p1, v2, v2, v0, v1 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v4
    invoke-interface { v3, v4, p2 }, Lcom/google/zxing/Reader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p1
  :L1
    return-object p1
  :L2
  .line 70
    iget-object v3, p0, Lcom/google/zxing/multi/ByQuadrantReader;->delegate:Lcom/google/zxing/Reader;
    invoke-virtual { p1, v0, v2, v0, v1 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v4
    invoke-interface { v3, v4, p2 }, Lcom/google/zxing/Reader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object v3
  .line 71
    invoke-virtual { v3 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v4
    invoke-static { v4, v0, v2 }, Lcom/google/zxing/multi/ByQuadrantReader;->makeAbsolute([Lcom/google/zxing/ResultPoint;II)V
  :L3
    return-object v3
  :L4
  .line 78
    iget-object v3, p0, Lcom/google/zxing/multi/ByQuadrantReader;->delegate:Lcom/google/zxing/Reader;
    invoke-virtual { p1, v2, v1, v0, v1 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v4
    invoke-interface { v3, v4, p2 }, Lcom/google/zxing/Reader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object v3
  .line 79
    invoke-virtual { v3 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v4
    invoke-static { v4, v2, v1 }, Lcom/google/zxing/multi/ByQuadrantReader;->makeAbsolute([Lcom/google/zxing/ResultPoint;II)V
  :L5
    return-object v3
  :L6
  .line 86
    iget-object v2, p0, Lcom/google/zxing/multi/ByQuadrantReader;->delegate:Lcom/google/zxing/Reader;
    invoke-virtual { p1, v0, v1, v0, v1 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object v3
    invoke-interface { v2, v3, p2 }, Lcom/google/zxing/Reader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object v2
  .line 87
    invoke-virtual { v2 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v3
    invoke-static { v3, v0, v1 }, Lcom/google/zxing/multi/ByQuadrantReader;->makeAbsolute([Lcom/google/zxing/ResultPoint;II)V
  :L7
    return-object v2
  :L8
  .line 93
    div-int/lit8 v2, v0, 2
  .line 94
    div-int/lit8 v3, v1, 2
  .line 95
    invoke-virtual { p1, v2, v3, v0, v1 }, Lcom/google/zxing/BinaryBitmap;->crop(IIII)Lcom/google/zxing/BinaryBitmap;
    move-result-object p1
  .line 96
    iget-object v0, p0, Lcom/google/zxing/multi/ByQuadrantReader;->delegate:Lcom/google/zxing/Reader;
    invoke-interface { v0, p1, p2 }, Lcom/google/zxing/Reader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p1
  .line 97
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object p2
    invoke-static { p2, v2, v3 }, Lcom/google/zxing/multi/ByQuadrantReader;->makeAbsolute([Lcom/google/zxing/ResultPoint;II)V
    return-object p1
.end method

.method public reset()V
  .registers 2
  .line 103
    iget-object v0, p0, Lcom/google/zxing/multi/ByQuadrantReader;->delegate:Lcom/google/zxing/Reader;
    invoke-interface { v0 }, Lcom/google/zxing/Reader;->reset()V
    return-void
.end method
