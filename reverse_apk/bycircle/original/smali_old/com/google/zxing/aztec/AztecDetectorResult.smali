.class public final Lcom/google/zxing/aztec/AztecDetectorResult;
.super Lcom/google/zxing/common/DetectorResult;
.source "AztecDetectorResult.java"

.field private final compact:Z

.field private final errorsCorrected:I

.field private final nbDatablocks:I

.field private final nbLayers:I

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;[Lcom/google/zxing/ResultPoint;ZII)V
  .registers 13
    const/4 v6, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p3
    move v4, p4
    move v5, p5
  .line 41
    invoke-direct/range { v0 .. v6 }, Lcom/google/zxing/aztec/AztecDetectorResult;-><init>(Lcom/google/zxing/common/BitMatrix;[Lcom/google/zxing/ResultPoint;ZIII)V
    return-void
.end method

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;[Lcom/google/zxing/ResultPoint;ZIII)V
  .registers 7
  .line 50
    invoke-direct { p0, p1, p2 }, Lcom/google/zxing/common/DetectorResult;-><init>(Lcom/google/zxing/common/BitMatrix;[Lcom/google/zxing/ResultPoint;)V
  .line 51
    iput-boolean p3, p0, Lcom/google/zxing/aztec/AztecDetectorResult;->compact:Z
  .line 52
    iput p4, p0, Lcom/google/zxing/aztec/AztecDetectorResult;->nbDatablocks:I
  .line 53
    iput p5, p0, Lcom/google/zxing/aztec/AztecDetectorResult;->nbLayers:I
  .line 54
    iput p6, p0, Lcom/google/zxing/aztec/AztecDetectorResult;->errorsCorrected:I
    return-void
.end method

.method public getErrorsCorrected()I
  .registers 2
  .line 70
    iget v0, p0, Lcom/google/zxing/aztec/AztecDetectorResult;->errorsCorrected:I
    return v0
.end method

.method public getNbDatablocks()I
  .registers 2
  .line 62
    iget v0, p0, Lcom/google/zxing/aztec/AztecDetectorResult;->nbDatablocks:I
    return v0
.end method

.method public getNbLayers()I
  .registers 2
  .line 58
    iget v0, p0, Lcom/google/zxing/aztec/AztecDetectorResult;->nbLayers:I
    return v0
.end method

.method public isCompact()Z
  .registers 2
  .line 66
    iget-boolean v0, p0, Lcom/google/zxing/aztec/AztecDetectorResult;->compact:Z
    return v0
.end method
