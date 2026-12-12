.class final Lcom/google/zxing/oned/UPCEANExtension2Support;
.super Ljava/lang/Object;
.source "UPCEANExtension2Support.java"

.field private final decodeMiddleCounters:[I

.field private final decodeRowStringBuffer:Ljava/lang/StringBuilder;

.method constructor <init>()V
  .registers 2
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 4
  .line 34
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/google/zxing/oned/UPCEANExtension2Support;->decodeMiddleCounters:[I
  .line 35
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/UPCEANExtension2Support;->decodeRowStringBuffer:Ljava/lang/StringBuilder;
    return-void
.end method

.method private decodeMiddle(Lcom/google/zxing/common/BitArray;[ILjava/lang/StringBuilder;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 15
  .line 61
    iget-object v0, p0, Lcom/google/zxing/oned/UPCEANExtension2Support;->decodeMiddleCounters:[I
    const/4 v1, 0
  .line 62
    aput v1, v0, v1
    const/4 v2, 1
  .line 63
    aput v1, v0, v2
    const/4 v3, 2
  .line 64
    aput v1, v0, v3
    const/4 v4, 3
  .line 65
    aput v1, v0, v4
  .line 66
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v4
  .line 67
    aget p2, p2, v2
    move v5, v1
    move v6, v5
  :L0
    if-ge v5, v3, :L5
    if-ge p2, v4, :L5
  .line 72
    sget-object v7, Lcom/google/zxing/oned/UPCEANReader;->L_AND_G_PATTERNS:[[I
    invoke-static { p1, v0, p2, v7 }, Lcom/google/zxing/oned/UPCEANReader;->decodeDigit(Lcom/google/zxing/common/BitArray;[II[[I)I
    move-result v7
  .line 73
    rem-int/lit8 v8, v7, 10
    add-int/lit8 v8, v8, 48
    int-to-char v8, v8
    invoke-virtual { p3, v8 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 74
    array-length v8, v0
    move v9, v1
  :L1
    if-ge v9, v8, :L2
    aget v10, v0, v9
    add-int/2addr p2, v10
    add-int/lit8 v9, v9, 1
    goto :L1
  :L2
    const/16 v8, 10
    if-lt v7, v8, :L3
    rsub-int/lit8 v7, v5, 1
    shl-int v7, v2, v7
    or-int/2addr v6, v7
  :L3
    if-eq v5, v2, :L4
  .line 82
    invoke-virtual { p1, p2 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result p2
  .line 83
    invoke-virtual { p1, p2 }, Lcom/google/zxing/common/BitArray;->getNextUnset(I)I
    move-result p2
  :L4
    add-int/lit8 v5, v5, 1
    goto :L0
  :L5
  .line 87
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->length()I
    move-result p1
    if-ne p1, v3, :L7
  .line 91
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    rem-int/lit8 p1, p1, 4
    if-ne p1, v6, :L6
    return p2
  :L6
  .line 92
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L7
  .line 88
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private static parseExtensionString(Ljava/lang/String;)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/Map<",
      "Lcom/google/zxing/ResultMetadataType;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 104
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 2
    if-eq v0, v1, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 107
    new-instance v0, Ljava/util/EnumMap;
    const-class v1, Lcom/google/zxing/ResultMetadataType;
    invoke-direct { v0, v1 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
  .line 108
    sget-object v1, Lcom/google/zxing/ResultMetadataType;->ISSUE_NUMBER:Lcom/google/zxing/ResultMetadataType;
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object p0
    invoke-interface { v0, v1, p0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-object v0
.end method

.method decodeRow(ILcom/google/zxing/common/BitArray;[I)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 12
  .line 39
    iget-object v0, p0, Lcom/google/zxing/oned/UPCEANExtension2Support;->decodeRowStringBuffer:Ljava/lang/StringBuilder;
    const/4 v1, 0
  .line 40
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 41
    invoke-direct { p0, p2, p3, v0 }, Lcom/google/zxing/oned/UPCEANExtension2Support;->decodeMiddle(Lcom/google/zxing/common/BitArray;[ILjava/lang/StringBuilder;)I
    move-result p2
  .line 43
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 44
    invoke-static { v0 }, Lcom/google/zxing/oned/UPCEANExtension2Support;->parseExtensionString(Ljava/lang/String;)Ljava/util/Map;
    move-result-object v2
  .line 46
    new-instance v3, Lcom/google/zxing/Result;
    const/4 v4, 2
    new-array v4, v4, [Lcom/google/zxing/ResultPoint;
    new-instance v5, Lcom/google/zxing/ResultPoint;
    aget v6, p3, v1
    const/4 v7, 1
    aget p3, p3, v7
    add-int/2addr v6, p3
    int-to-float p3, v6
    const/high16 v6, 16384
    div-float/2addr p3, v6
    int-to-float p1, p1
    invoke-direct { v5, p3, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v5, v4, v1
    new-instance p3, Lcom/google/zxing/ResultPoint;
    int-to-float p2, p2
    invoke-direct { p3, p2, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object p3, v4, v7
    sget-object p1, Lcom/google/zxing/BarcodeFormat;->UPC_EAN_EXTENSION:Lcom/google/zxing/BarcodeFormat;
    const/4 p2, 0
    invoke-direct { v3, v0, p2, v4, p1 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
    if-eqz v2, :L0
  .line 55
    invoke-virtual { v3, v2 }, Lcom/google/zxing/Result;->putAllMetadata(Ljava/util/Map;)V
  :L0
    return-object v3
.end method
