.class abstract Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0xDecoder;
.super Lcom/google/zxing/oned/rss/expanded/decoders/AI01weightDecoder;
.source "AI013x0xDecoder.java"

.field private final static HEADER_SIZE:I = 5

.field private final static WEIGHT_SIZE:I = 15

.method constructor <init>(Lcom/google/zxing/common/BitArray;)V
  .registers 2
  .line 41
    invoke-direct { p0, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01weightDecoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-void
.end method

.method public parseInformation()Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 4
  .line 46
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0xDecoder;->getInformation()Lcom/google/zxing/common/BitArray;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    const/16 v1, 60
    if-ne v0, v1, :L0
  .line 50
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v1, 5
  .line 52
    invoke-virtual { p0, v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0xDecoder;->encodeCompressedGtin(Ljava/lang/StringBuilder;I)V
    const/16 v1, 45
    const/16 v2, 15
  .line 53
    invoke-virtual { p0, v0, v1, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0xDecoder;->encodeCompressedWeight(Ljava/lang/StringBuilder;II)V
  .line 55
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
  .line 47
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method
