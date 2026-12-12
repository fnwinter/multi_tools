.class public final Lcom/google/zxing/oned/MultiFormatUPCEANReader;
.super Lcom/google/zxing/oned/OneDReader;
.source "MultiFormatUPCEANReader.java"

.field private final static EMPTY_READER_ARRAY:[Lcom/google/zxing/oned/UPCEANReader;

.field private final readers:[Lcom/google/zxing/oned/UPCEANReader;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 40
    new-array v0, v0, [Lcom/google/zxing/oned/UPCEANReader;
    sput-object v0, Lcom/google/zxing/oned/MultiFormatUPCEANReader;->EMPTY_READER_ARRAY:[Lcom/google/zxing/oned/UPCEANReader;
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
  .registers 4
  .line 44
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDReader;-><init>()V
    if-nez p1, :L0
    const/4 p1, 0
    goto :L1
  :L0
  .line 46
    sget-object v0, Lcom/google/zxing/DecodeHintType;->POSSIBLE_FORMATS:Lcom/google/zxing/DecodeHintType;
  .line 47
    invoke-interface { p1, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/util/Collection;
  :L1
  .line 48
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    if-eqz p1, :L5
  .line 50
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { p1, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  .line 51
    new-instance v1, Lcom/google/zxing/oned/EAN13Reader;
    invoke-direct { v1 }, Lcom/google/zxing/oned/EAN13Reader;-><init>()V
    invoke-interface { v0, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    goto :L3
  :L2
  .line 52
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { p1, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 53
    new-instance v1, Lcom/google/zxing/oned/UPCAReader;
    invoke-direct { v1 }, Lcom/google/zxing/oned/UPCAReader;-><init>()V
    invoke-interface { v0, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L3
  .line 55
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->EAN_8:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { p1, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L4
  .line 56
    new-instance v1, Lcom/google/zxing/oned/EAN8Reader;
    invoke-direct { v1 }, Lcom/google/zxing/oned/EAN8Reader;-><init>()V
    invoke-interface { v0, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L4
  .line 58
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_E:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { p1, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L5
  .line 59
    new-instance p1, Lcom/google/zxing/oned/UPCEReader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/UPCEReader;-><init>()V
    invoke-interface { v0, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L5
  .line 62
    invoke-interface { v0 }, Ljava/util/Collection;->isEmpty()Z
    move-result p1
    if-eqz p1, :L6
  .line 63
    new-instance p1, Lcom/google/zxing/oned/EAN13Reader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/EAN13Reader;-><init>()V
    invoke-interface { v0, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 65
    new-instance p1, Lcom/google/zxing/oned/EAN8Reader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/EAN8Reader;-><init>()V
    invoke-interface { v0, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 66
    new-instance p1, Lcom/google/zxing/oned/UPCEReader;
    invoke-direct { p1 }, Lcom/google/zxing/oned/UPCEReader;-><init>()V
    invoke-interface { v0, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L6
  .line 68
    sget-object p1, Lcom/google/zxing/oned/MultiFormatUPCEANReader;->EMPTY_READER_ARRAY:[Lcom/google/zxing/oned/UPCEANReader;
    invoke-interface { v0, p1 }, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Lcom/google/zxing/oned/UPCEANReader;
    iput-object p1, p0, Lcom/google/zxing/oned/MultiFormatUPCEANReader;->readers:[Lcom/google/zxing/oned/UPCEANReader;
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
  .catch Lcom/google/zxing/ReaderException; { :L1 .. :L9 } :L11
  .registers 15
  .line 76
    invoke-static { p2 }, Lcom/google/zxing/oned/UPCEANReader;->findStartGuardPattern(Lcom/google/zxing/common/BitArray;)[I
    move-result-object v0
  .line 77
    iget-object v1, p0, Lcom/google/zxing/oned/MultiFormatUPCEANReader;->readers:[Lcom/google/zxing/oned/UPCEANReader;
    array-length v2, v1
    const/4 v3, 0
    move v4, v3
  :L0
    if-ge v4, v2, :L12
    aget-object v5, v1, v4
  :L1
  .line 79
    invoke-virtual { v5, p1, p2, v0, p3 }, Lcom/google/zxing/oned/UPCEANReader;->decodeRow(ILcom/google/zxing/common/BitArray;[ILjava/util/Map;)Lcom/google/zxing/Result;
    move-result-object v5
  .line 93
    invoke-virtual { v5 }, Lcom/google/zxing/Result;->getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;
    move-result-object v6
    sget-object v7, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    const/4 v8, 1
    if-ne v6, v7, :L2
  .line 94
    invoke-virtual { v5 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v6, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    const/16 v7, 48
    if-ne v6, v7, :L2
    move v6, v8
    goto :L3
  :L2
    move v6, v3
  :L3
    if-nez p3, :L4
    const/4 v7, 0
    goto :L5
  :L4
  .line 96
    sget-object v7, Lcom/google/zxing/DecodeHintType;->POSSIBLE_FORMATS:Lcom/google/zxing/DecodeHintType;
  .line 97
    invoke-interface { p3, v7 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/util/Collection;
  :L5
    if-eqz v7, :L7
  .line 98
    sget-object v9, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;
    invoke-interface { v7, v9 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L6
    goto :L7
  :L6
    move v7, v3
    goto :L8
  :L7
    move v7, v8
  :L8
    if-eqz v6, :L10
    if-eqz v7, :L10
  .line 102
    new-instance v6, Lcom/google/zxing/Result;
    invoke-virtual { v5 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v7, v8 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v7
  .line 103
    invoke-virtual { v5 }, Lcom/google/zxing/Result;->getRawBytes()[B
    move-result-object v8
  .line 104
    invoke-virtual { v5 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v9
    sget-object v10, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;
    invoke-direct { v6, v7, v8, v9, v10 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 106
    invoke-virtual { v5 }, Lcom/google/zxing/Result;->getResultMetadata()Ljava/util/Map;
    move-result-object v5
    invoke-virtual { v6, v5 }, Lcom/google/zxing/Result;->putAllMetadata(Ljava/util/Map;)V
  :L9
    return-object v6
  :L10
    return-object v5
  :L11
    add-int/lit8 v4, v4, 1
    goto :L0
  :L12
  .line 115
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method public reset()V
  .registers 5
  .line 120
    iget-object v0, p0, Lcom/google/zxing/oned/MultiFormatUPCEANReader;->readers:[Lcom/google/zxing/oned/UPCEANReader;
    array-length v1, v0
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L1
    aget-object v3, v0, v2
  .line 121
    invoke-interface { v3 }, Lcom/google/zxing/Reader;->reset()V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return-void
.end method
