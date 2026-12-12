.class final Lcom/google/zxing/oned/rss/expanded/decoders/AI01393xDecoder;
.super Lcom/google/zxing/oned/rss/expanded/decoders/AI01decoder;
.source "AI01393xDecoder.java"

.field private final static FIRST_THREE_DIGITS_SIZE:I = 10

.field private final static HEADER_SIZE:I = 8

.field private final static LAST_DIGIT_SIZE:I = 2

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
  .registers 6
  .line 47
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01393xDecoder;->getInformation()Lcom/google/zxing/common/BitArray;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    const/16 v1, 48
    if-lt v0, v1, :L2
  .line 51
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/16 v2, 8
  .line 53
    invoke-virtual { p0, v0, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01393xDecoder;->encodeCompressedGtin(Ljava/lang/StringBuilder;I)V
  .line 56
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01393xDecoder;->getGeneralDecoder()Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    move-result-object v2
    const/4 v3, 2
    invoke-virtual { v2, v1, v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v2
  .line 58
    const-string v3, "(393"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 59
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const/16 v2, 41
  .line 60
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 62
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01393xDecoder;->getGeneralDecoder()Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    move-result-object v2
    const/16 v3, 50
    const/16 v4, 10
    invoke-virtual { v2, v3, v4 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v2
  .line 64
    div-int/lit8 v3, v2, 100
    if-nez v3, :L0
  .line 65
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L0
  .line 67
    div-int/lit8 v3, v2, 10
    if-nez v3, :L1
  .line 68
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 70
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  .line 72
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01393xDecoder;->getGeneralDecoder()Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    move-result-object v1
    const/16 v2, 60
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->decodeGeneralPurposeField(ILjava/lang/String;)Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    move-result-object v1
  .line 74
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;->getNewString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 76
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L2
  .line 48
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method
