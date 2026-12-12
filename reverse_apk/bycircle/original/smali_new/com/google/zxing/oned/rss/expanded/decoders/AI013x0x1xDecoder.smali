.class final Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;
.super Lcom/google/zxing/oned/rss/expanded/decoders/AI01weightDecoder;
.source "AI013x0x1xDecoder.java"

.field private final static DATE_SIZE:I = 16

.field private final static HEADER_SIZE:I = 8

.field private final static WEIGHT_SIZE:I = 20

.field private final dateCode:Ljava/lang/String;

.field private final firstAIdigits:Ljava/lang/String;

.method constructor <init>(Lcom/google/zxing/common/BitArray;Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 46
    invoke-direct { p0, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01weightDecoder;-><init>(Lcom/google/zxing/common/BitArray;)V
  .line 47
    iput-object p3, p0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;->dateCode:Ljava/lang/String;
  .line 48
    iput-object p2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;->firstAIdigits:Ljava/lang/String;
    return-void
.end method

.method private encodeCompressedDate(Ljava/lang/StringBuilder;I)V
  .registers 7
  .line 67
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;->getGeneralDecoder()Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    move-result-object v0
    const/16 v1, 16
    invoke-virtual { v0, p2, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result p2
    const v0, 38400
    if-ne p2, v0, :L0
    return-void
  :L0
    const/16 v0, 40
  .line 72
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 73
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;->dateCode:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/16 v0, 41
  .line 74
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 76
    rem-int/lit8 v0, p2, 32
  .line 77
    div-int/lit8 p2, p2, 32
  .line 78
    rem-int/lit8 v1, p2, 12
    add-int/lit8 v1, v1, 1
  .line 79
    div-int/lit8 p2, p2, 12
  .line 82
    div-int/lit8 v2, p2, 10
    const/16 v3, 48
    if-nez v2, :L1
  .line 83
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 85
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  .line 86
    div-int/lit8 p2, v1, 10
    if-nez p2, :L2
  .line 87
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L2
  .line 89
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  .line 90
    div-int/lit8 p2, v0, 10
    if-nez p2, :L3
  .line 91
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L3
  .line 93
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    return-void
.end method

.method protected addWeightCode(Ljava/lang/StringBuilder;I)V
  .registers 4
    const/16 v0, 40
  .line 98
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 99
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;->firstAIdigits:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const v0, 100000
  .line 100
    div-int/2addr p2, v0
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const/16 p2, 41
  .line 101
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return-void
.end method

.method protected checkWeight(I)I
  .registers 3
    const v0, 100000
  .line 106
    rem-int/2addr p1, v0
    return p1
.end method

.method public parseInformation()Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 4
  .line 53
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;->getInformation()Lcom/google/zxing/common/BitArray;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    const/16 v1, 84
    if-ne v0, v1, :L0
  .line 57
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/16 v1, 8
  .line 59
    invoke-virtual { p0, v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;->encodeCompressedGtin(Ljava/lang/StringBuilder;I)V
    const/16 v1, 48
    const/16 v2, 20
  .line 60
    invoke-virtual { p0, v0, v1, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;->encodeCompressedWeight(Ljava/lang/StringBuilder;II)V
    const/16 v1, 68
  .line 61
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;->encodeCompressedDate(Ljava/lang/StringBuilder;I)V
  .line 63
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
  .line 54
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method
