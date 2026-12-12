.class public abstract Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;
.super Ljava/lang/Object;
.source "AbstractExpandedDecoder.java"

.field private final generalDecoder:Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;

.field private final information:Lcom/google/zxing/common/BitArray;

.method constructor <init>(Lcom/google/zxing/common/BitArray;)V
  .registers 3
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    iput-object p1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;->information:Lcom/google/zxing/common/BitArray;
  .line 44
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    invoke-direct { v0, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    iput-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;->generalDecoder:Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    return-void
.end method

.method public static createDecoder(Lcom/google/zxing/common/BitArray;)Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;
  .registers 8
    const/4 v0, 1
  .line 58
    invoke-virtual { p0, v0 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L0
  .line 59
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI01AndOtherAIs;
    invoke-direct { v0, p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01AndOtherAIs;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-object v0
  :L0
    const/4 v1, 2
  .line 61
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-nez v1, :L1
  .line 62
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AnyAIDecoder;
    invoke-direct { v0, p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AnyAIDecoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-object v0
  :L1
    const/4 v1, 4
  .line 65
    invoke-static { p0, v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(Lcom/google/zxing/common/BitArray;II)I
    move-result v2
    if-eq v2, v1, :L13
    const/4 v1, 5
    if-eq v2, v1, :L12
  .line 72
    invoke-static { p0, v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(Lcom/google/zxing/common/BitArray;II)I
    move-result v1
    const/16 v2, 12
    if-eq v1, v2, :L11
    const/16 v2, 13
    if-eq v1, v2, :L10
    const/4 v1, 7
  .line 78
    invoke-static { p0, v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(Lcom/google/zxing/common/BitArray;II)I
    move-result v0
  .line 79
    const-string v1, "17"
    const-string v2, "15"
    const-string v3, "13"
    const-string v4, "11"
    const-string v5, "320"
    const-string v6, "310"
    packed-switch v0, :L14
  .line 90
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string/jumbo v2, "unknown decoder: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
  .line 87
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;
    invoke-direct { v0, p0, v5, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;-><init>(Lcom/google/zxing/common/BitArray;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L3
  .line 86
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;
    invoke-direct { v0, p0, v6, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;-><init>(Lcom/google/zxing/common/BitArray;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L4
  .line 85
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;
    invoke-direct { v0, p0, v5, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;-><init>(Lcom/google/zxing/common/BitArray;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L5
  .line 84
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;
    invoke-direct { v0, p0, v6, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;-><init>(Lcom/google/zxing/common/BitArray;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L6
  .line 83
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;
    invoke-direct { v0, p0, v5, v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;-><init>(Lcom/google/zxing/common/BitArray;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L7
  .line 82
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;
    invoke-direct { v0, p0, v6, v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;-><init>(Lcom/google/zxing/common/BitArray;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L8
  .line 81
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;
    invoke-direct { v0, p0, v5, v4 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;-><init>(Lcom/google/zxing/common/BitArray;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L9
  .line 80
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;
    invoke-direct { v0, p0, v6, v4 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013x0x1xDecoder;-><init>(Lcom/google/zxing/common/BitArray;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
  :L10
  .line 75
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI01393xDecoder;
    invoke-direct { v0, p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01393xDecoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-object v0
  :L11
  .line 74
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI01392xDecoder;
    invoke-direct { v0, p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01392xDecoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-object v0
  :L12
  .line 69
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI01320xDecoder;
    invoke-direct { v0, p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI01320xDecoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-object v0
  :L13
  .line 68
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/AI013103decoder;
    invoke-direct { v0, p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AI013103decoder;-><init>(Lcom/google/zxing/common/BitArray;)V
    return-object v0
  :L14
  .packed-switch 56
    :L9
    :L8
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
  .end packed-switch
.end method

.method protected final getGeneralDecoder()Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
  .registers 2
  .line 52
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;->generalDecoder:Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
    return-object v0
.end method

.method protected final getInformation()Lcom/google/zxing/common/BitArray;
  .registers 2
  .line 48
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;->information:Lcom/google/zxing/common/BitArray;
    return-object v0
.end method

.method public abstract parseInformation()Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
.end method
