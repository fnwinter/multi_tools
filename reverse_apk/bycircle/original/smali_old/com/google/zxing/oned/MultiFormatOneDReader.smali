.class public final Lcom/google/zxing/oned/MultiFormatOneDReader;
.super Lcom/google/zxing/oned/OneDReader;
.source "MultiFormatOneDReader.java"

.field private final static EMPTY_ONED_ARRAY:[Lcom/google/zxing/oned/OneDReader;

.field private final readers:[Lcom/google/zxing/oned/OneDReader;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 39
    new-array v0, v0, [Lcom/google/zxing/oned/OneDReader;
    sput-object v0, Lcom/google/zxing/oned/MultiFormatOneDReader;->EMPTY_ONED_ARRAY:[Lcom/google/zxing/oned/OneDReader;
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)V"
    }
  .end annotation
  .registers 6
  .line 43
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDReader;-><init>()V
    if-nez p1, :L0
    const/4 v0, 0
    goto :L1
  :L0
  .line 45
    sget-object v0, Lcom/google/zxing/DecodeHintType;->POSSIBLE_FORMATS:Lcom/google/zxing/DecodeHintType;
  .line 46
    invoke-interface { p1, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
  :L1
    if-eqz p1, :L2
  .line 47
    sget-object v1, Lcom/google/zxing/DecodeHintType;->ASSUME_CODE_39_CHECK_DIGIT:Lcom/google/zxing/DecodeHintType;
  .line 48
    invoke-interface { p1, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :L2
    const/4 v1, 1
    goto :L3
  :L2
    const/4 v1, 0
  :L3
  .line 49
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    if-eqz v0, :L12
  .line 51
    sget-object v3, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v3 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L4
    sget-object v3, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;
  .line 52
    invoke-interface { v0, v3 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L4
    sget-object v3, Lcom/google/zxing/BarcodeFormat;->EAN_8:Lcom/google/zxing/BarcodeFormat;
  .line 53
    invoke-interface { v0, v3 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L4
    sget-object v3, Lcom/google/zxing/BarcodeFormat;->UPC_E:Lcom/google/zxing/BarcodeFormat;
  .line 54
    invoke-interface { v0, v3 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L5
  :L4
  .line 55
    new-instance v3, Lcom/google/zxing/oned/MultiFormatUPCEANReader;
    invoke-direct { v3, p1 }, Lcom/google/zxing/oned/MultiFormatUPCEANReader;-><init>(Ljava/util/Map;)V
    invoke-interface { v2, v3 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L5
  .line 57
    sget-object v3, Lcom/google/zxing/BarcodeFormat;->CODE_39:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v3 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L6
  .line 58
    new-instance v3, Lcom/google/zxing/oned/Code39Reader;
    invoke-direct { v3, v1 }, Lcom/google/zxing/oned/Code39Reader;-><init>(Z)V
    invoke-interface { v2, v3 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L6
  .line 60
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_93:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L7
  .line 61
    new-instance v1, Lcom/google/zxing/oned/Code93Reader;
    invoke-direct { v1 }, Lcom/google/zxing/oned/Code93Reader;-><init>()V
    invoke-interface { v2, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L7
  .line 63
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODE_128:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L8
  .line 64
    new-instance v1, Lcom/google/zxing/oned/Code128Reader;
    invoke-direct { v1 }, Lcom/google/zxing/oned/Code128Reader;-><init>()V
    invoke-interface { v2, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L8
  .line 66
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->ITF:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L9
  .line 67
    new-instance v1, Lcom/google/zxing/oned/ITFReader;
    invoke-direct { v1 }, Lcom/google/zxing/oned/ITFReader;-><init>()V
    invoke-interface { v2, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L9
  .line 69
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->CODABAR:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L10
  .line 70
    new-instance v1, Lcom/google/zxing/oned/CodaBarReader;
    invoke-direct { v1 }, Lcom/google/zxing/oned/CodaBarReader;-><init>()V
    invoke-interface { v2, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L10
  .line 72
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->RSS_14:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L11
  .line 73
    new-instance v1, Lcom/google/zxing/oned/rss/RSS14Reader;
    invoke-direct { v1 }, Lcom/google/zxing/oned/rss/RSS14Reader;-><init>()V
    invoke-interface { v2, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L11
  .line 75
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->RSS_EXPANDED:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v0, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L12
  .line 76
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;
    invoke-direct { v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;-><init>()V
    invoke-interface { v2, v0 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L12
  .line 79
    invoke-interface { v2 }, Ljava/util/Collection;->isEmpty()Z
    move-result v0
    if-eqz v0, :L13
  .line 80
    new-instance v0, Lcom/google/zxing/oned/MultiFormatUPCEANReader;
    invoke-direct { v0, p1 }, Lcom/google/zxing/oned/MultiFormatUPCEANReader;-><init>(Ljava/util/Map;)V
    invoke-interface { v2, v0 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 81
    new-instance p1, Lcom/google/zxing/oned/Code39Reader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/Code39Reader;-><init>()V
    invoke-interface { v2, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 82
    new-instance p1, Lcom/google/zxing/oned/CodaBarReader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/CodaBarReader;-><init>()V
    invoke-interface { v2, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 83
    new-instance p1, Lcom/google/zxing/oned/Code93Reader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/Code93Reader;-><init>()V
    invoke-interface { v2, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 84
    new-instance p1, Lcom/google/zxing/oned/Code128Reader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/Code128Reader;-><init>()V
    invoke-interface { v2, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 85
    new-instance p1, Lcom/google/zxing/oned/ITFReader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/ITFReader;-><init>()V
    invoke-interface { v2, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 86
    new-instance p1, Lcom/google/zxing/oned/rss/RSS14Reader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/rss/RSS14Reader;-><init>()V
    invoke-interface { v2, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 87
    new-instance p1, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;-><init>()V
    invoke-interface { v2, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L13
  .line 89
    sget-object p1, Lcom/google/zxing/oned/MultiFormatOneDReader;->EMPTY_ONED_ARRAY:[Lcom/google/zxing/oned/OneDReader;
    invoke-interface { v2, p1 }, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Lcom/google/zxing/oned/OneDReader;
    iput-object p1, p0, Lcom/google/zxing/oned/MultiFormatOneDReader;->readers:[Lcom/google/zxing/oned/OneDReader;
    return-void
.end method

.method public decodeRow(ILcom/google/zxing/common/BitArray;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/google/zxing/common/BitArray;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catch Lcom/google/zxing/ReaderException; { :L1 .. :L2 } :L3
  .registers 8
  .line 96
    iget-object v0, p0, Lcom/google/zxing/oned/MultiFormatOneDReader;->readers:[Lcom/google/zxing/oned/OneDReader;
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
  :L1
  .line 98
    invoke-virtual { v3, p1, p2, p3 }, Lcom/google/zxing/oned/OneDReader;->decodeRow(ILcom/google/zxing/common/BitArray;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p1
  :L2
    return-object p1
  :L3
    add-int/lit8 v2, v2, 1
    goto :L0
  :L4
  .line 104
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method public reset()V
  .registers 5
  .line 109
    iget-object v0, p0, Lcom/google/zxing/oned/MultiFormatOneDReader;->readers:[Lcom/google/zxing/oned/OneDReader;
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L1
    aget-object v3, v0, v2
  .line 110
    invoke-interface { v3 }, Lcom/google/zxing/Reader;->reset()V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return-void
.end method
