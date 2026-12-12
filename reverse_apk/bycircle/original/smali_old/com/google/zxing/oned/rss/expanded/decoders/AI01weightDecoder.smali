.class abstract Lcom/google/zxing/oned/rss/expanded/decoders/AI01weightDecoder;
.super Lcom/google/zxing/oned/rss/expanded/decoders/AI01decoder;
.source "AI01weightDecoder.java"

.method constructor <init>(Lcom/google/zxing/common/BitArray;)V
  .registers 2
  .line 37
    invoke-direct { p0, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01decoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-void
.end method

.method protected abstract addWeightCode(Ljava/lang/StringBuilder;I)V
.end method

.method protected abstract checkWeight(I)I
.end method

.method final encodeCompressedWeight(Ljava/lang/StringBuilder;II)V
  .registers 6
  .line 41
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01weightDecoder;->getGeneralDecoder()Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    move-result-object v0
    invoke-virtual { v0, p2, p3 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result p2
  .line 42
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01weightDecoder;->addWeightCode(Ljava/lang/StringBuilder;I)V
  .line 44
    invoke-virtual { p0, p2 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01weightDecoder;->checkWeight(I)I
    move-result p2
    const p3, 100000
    const/4 v0, 0
  :L0
    const/4 v1, 5
    if-ge v0, v1, :L2
  .line 48
    div-int v1, p2, p3
    if-nez v1, :L1
    const/16 v1, 48
  .line 49
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 51
    div-int/lit8 p3, p3, 10
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 53
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    return-void
.end method
