.class final Lcom/google/zxing/oned/rss/expanded/decoders/AI01320xDecoder;
.super Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0xDecoder;
.source "AI01320xDecoder.java"

.method constructor <init>(Lcom/google/zxing/common/BitArray;)V
  .registers 2
  .line 37
    invoke-direct { p0, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0xDecoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-void
.end method

.method protected addWeightCode(Ljava/lang/StringBuilder;I)V
  .registers 4
    const/16 v0, 10000
    if-ge p2, v0, :L0
  .line 43
    const-string p2, "(3202)"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L1
  :L0
  .line 45
    const-string p2, "(3203)"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
    return-void
.end method

.method protected checkWeight(I)I
  .registers 3
    const/16 v0, 10000
    if-ge p1, v0, :L0
    return p1
  :L0
    sub-int/2addr p1, v0
    return p1
.end method
