.class final Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;
.super Ljava/lang/Object;
.source "Detector.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/zxing/aztec/detector/Detector;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = "CorrectedParameter"
.end annotation

.field private final data:I

.field private final errorsCorrected:I

.method constructor <init>(II)V
  .registers 3
  .line 617
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 618
    iput p1, p0, Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;->data:I
  .line 619
    iput p2, p0, Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;->errorsCorrected:I
    return-void
.end method

.method getData()I
  .registers 2
  .line 623
    iget v0, p0, Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;->data:I
    return v0
.end method

.method getErrorsCorrected()I
  .registers 2
  .line 627
    iget v0, p0, Lcom/google/zxing/aztec/detector/Detector$CorrectedParameter;->errorsCorrected:I
    return v0
.end method
