.class final Lcom/google/zxing/aztec/detector/Detector$Point;
.super Ljava/lang/Object;
.source "Detector.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/aztec/detector/Detector;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "Point"
.end annotation

.field private final x:I

.field private final y:I

.method constructor <init>(II)V
  .registers 3
  .line 594
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 595
    iput p1, p0, Lcom/google/zxing/aztec/detector/Detector$Point;->x:I
  .line 596
    iput p2, p0, Lcom/google/zxing/aztec/detector/Detector$Point;->y:I
    return-void
.end method

.method getX()I
  .registers 2
  .line 600
    iget v0, p0, Lcom/google/zxing/aztec/detector/Detector$Point;->x:I
    return v0
.end method

.method getY()I
  .registers 2
  .line 604
    iget v0, p0, Lcom/google/zxing/aztec/detector/Detector$Point;->y:I
    return v0
.end method

.method toResultPoint()Lcom/google/zxing/ResultPoint;
  .registers 4
  .line 591
    new-instance v0, Lcom/google/zxing/ResultPoint;
    iget v1, p0, Lcom/google/zxing/aztec/detector/Detector$Point;->x:I
    int-to-float v1, v1
    iget v2, p0, Lcom/google/zxing/aztec/detector/Detector$Point;->y:I
    int-to-float v2, v2
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 609
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "<"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/google/zxing/aztec/detector/Detector$Point;->x:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 32
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/google/zxing/aztec/detector/Detector$Point;->y:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 62
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
