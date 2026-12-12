.class abstract Lcom/google/zxing/oned/rss/expanded/decoders/AI01decoder;
.super Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;
.source "AI01decoder.java"

.field final static GTIN_SIZE:I = 40

.method constructor <init>(Lcom/google/zxing/common/BitArray;)V
  .registers 2
  .line 40
    invoke-direct { p0, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-void
.end method

.method private static appendCheckDigit(Ljava/lang/StringBuilder;I)V
  .registers 7
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
    const/16 v3, 13
    if-ge v1, v3, :L2
    add-int v3, v1, p1
  .line 69
    invoke-virtual { p0, v3 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v3
    add-int/lit8 v3, v3, -48
    and-int/lit8 v4, v1, 1
    if-nez v4, :L1
    mul-int/lit8 v3, v3, 3
  :L1
    add-int/2addr v2, v3
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/16 p1, 10
  .line 73
    rem-int/2addr v2, p1
    rsub-int/lit8 v1, v2, 10
    if-ne v1, p1, :L3
    goto :L4
  :L3
    move v0, v1
  :L4
  .line 78
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    return-void
.end method

.method final encodeCompressedGtin(Ljava/lang/StringBuilder;I)V
  .registers 5
  .line 44
    const-string v0, "(01)"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 45
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    const/16 v1, 57
  .line 46
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 48
    invoke-virtual { p0, p1, p2, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01decoder;->encodeCompressedGtinWithoutAI(Ljava/lang/StringBuilder;II)V
    return-void
.end method

.method final encodeCompressedGtinWithoutAI(Ljava/lang/StringBuilder;II)V
  .registers 8
    const/4 v0, 0
  :L0
    const/4 v1, 4
    if-ge v0, v1, :L3
  .line 53
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01decoder;->getGeneralDecoder()Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    move-result-object v1
    mul-int/lit8 v2, v0, 10
    add-int/2addr v2, p2
    const/16 v3, 10
    invoke-virtual { v1, v2, v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v1
  .line 54
    div-int/lit8 v2, v1, 100
    const/16 v3, 48
    if-nez v2, :L1
  .line 55
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 57
    div-int/lit8 v2, v1, 10
    if-nez v2, :L2
  .line 58
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L2
  .line 60
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 63
    invoke-static { p1, p3 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01decoder;->appendCheckDigit(Ljava/lang/StringBuilder;I)V
    return-void
.end method
