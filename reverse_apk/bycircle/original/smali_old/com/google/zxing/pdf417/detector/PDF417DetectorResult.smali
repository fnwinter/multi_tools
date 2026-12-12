.class public final Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;
.super Ljava/lang/Object;
.source "PDF417DetectorResult.java"

.field private final bits:Lcom/google/zxing/common/BitMatrix;

.field private final points:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "[",
      "Lcom/google/zxing/ResultPoint;",
      ">;"
    }
  .end annotation
.end field

.field private final rotation:I

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitMatrix;",
      "Ljava/util/List<",
      "[",
      "Lcom/google/zxing/ResultPoint;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 40
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;-><init>(Lcom/google/zxing/common/BitMatrix;Ljava/util/List;I)V
    return-void
.end method

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;Ljava/util/List;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitMatrix;",
      "Ljava/util/List<",
      "[",
      "Lcom/google/zxing/ResultPoint;",
      ">;I)V"
    }
  .end annotation
  .registers 4
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    iput-object p1, p0, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;->bits:Lcom/google/zxing/common/BitMatrix;
  .line 35
    iput-object p2, p0, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;->points:Ljava/util/List;
  .line 36
    iput p3, p0, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;->rotation:I
    return-void
.end method

.method public getBits()Lcom/google/zxing/common/BitMatrix;
  .registers 2
  .line 44
    iget-object v0, p0, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;->bits:Lcom/google/zxing/common/BitMatrix;
    return-object v0
.end method

.method public getPoints()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "[",
      "Lcom/google/zxing/ResultPoint;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 48
    iget-object v0, p0, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;->points:Ljava/util/List;
    return-object v0
.end method

.method public getRotation()I
  .registers 2
  .line 52
    iget v0, p0, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;->rotation:I
    return v0
.end method
