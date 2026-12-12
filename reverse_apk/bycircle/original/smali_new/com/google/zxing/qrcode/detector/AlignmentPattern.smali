.class public final Lcom/google/zxing/qrcode/detector/AlignmentPattern;
.super Lcom/google/zxing/ResultPoint;
.source "AlignmentPattern.java"

.field private final estimatedModuleSize:F

.method constructor <init>(FFF)V
  .registers 4
  .line 32
    invoke-direct { p0, p1, p2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  .line 33
    iput p3, p0, Lcom/google/zxing/qrcode/detector/AlignmentPattern;->estimatedModuleSize:F
    return-void
.end method

.method aboutEquals(FFF)Z
  .registers 5
  .line 41
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/detector/AlignmentPattern;->getY()F
    move-result v0
    sub-float/2addr p2, v0
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result p2
    cmpg-float p2, p2, p1
    const/4 v0, 0
    if-gtz p2, :L2
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/detector/AlignmentPattern;->getX()F
    move-result p2
    sub-float/2addr p3, p2
    invoke-static { p3 }, Ljava/lang/Math;->abs(F)F
    move-result p2
    cmpg-float p2, p2, p1
    if-gtz p2, :L2
  .line 42
    iget p2, p0, Lcom/google/zxing/qrcode/detector/AlignmentPattern;->estimatedModuleSize:F
    sub-float/2addr p1, p2
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    const/high16 p2, 16256
    cmpg-float p2, p1, p2
    if-lez p2, :L1
  .line 43
    iget p2, p0, Lcom/google/zxing/qrcode/detector/AlignmentPattern;->estimatedModuleSize:F
    cmpg-float p1, p1, p2
    if-gtz p1, :L0
    goto :L1
  :L0
    return v0
  :L1
    const/4 p1, 1
    return p1
  :L2
    return v0
.end method

.method combineEstimate(FFF)Lcom/google/zxing/qrcode/detector/AlignmentPattern;
  .registers 6
  .line 53
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/detector/AlignmentPattern;->getX()F
    move-result v0
    add-float/2addr v0, p2
    const/high16 p2, 16384
    div-float/2addr v0, p2
  .line 54
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/detector/AlignmentPattern;->getY()F
    move-result v1
    add-float/2addr v1, p1
    div-float/2addr v1, p2
  .line 55
    iget p1, p0, Lcom/google/zxing/qrcode/detector/AlignmentPattern;->estimatedModuleSize:F
    add-float/2addr p1, p3
    div-float/2addr p1, p2
  .line 56
    new-instance p2, Lcom/google/zxing/qrcode/detector/AlignmentPattern;
    invoke-direct { p2, v0, v1, p1 }, Lcom/google/zxing/qrcode/detector/AlignmentPattern;-><init>(FFF)V
    return-object p2
.end method
