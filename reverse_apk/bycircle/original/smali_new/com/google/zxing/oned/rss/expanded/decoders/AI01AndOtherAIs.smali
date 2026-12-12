.class final Lcom/google/zxing/oned/rss/expanded/decoders/AI01AndOtherAIs;
.super Lcom/google/zxing/oned/rss/expanded/decoders/AI01decoder;
.source "AI01AndOtherAIs.java"

.field private final static HEADER_SIZE:I = 4

.method constructor <init>(Lcom/google/zxing/common/BitArray;)V
  .registers 2
  .line 42
    invoke-direct { p0, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01decoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-void
.end method

.method public parseInformation()Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 5
  .line 47
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 49
    const-string v1, "(01)"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 50
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v1
  .line 51
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01AndOtherAIs;->getGeneralDecoder()Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    move-result-object v2
    const/4 v3, 4
    invoke-virtual { v2, v3, v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v2
  .line 52
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const/16 v2, 8
  .line 54
    invoke-virtual { p0, v0, v2, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01AndOtherAIs;->encodeCompressedGtinWithoutAI(Ljava/lang/StringBuilder;II)V
  .line 56
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01AndOtherAIs;->getGeneralDecoder()Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    move-result-object v1
    const/16 v2, 48
    invoke-virtual { v1, v0, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->decodeAllCodes(Ljava/lang/StringBuilder;I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
