.class final Lcom/google/zxing/oned/UPCEANExtension5Support;
.super Ljava/lang/Object;
.source "UPCEANExtension5Support.java"

.field private final static CHECK_DIGIT_ENCODINGS:[I

.field private final decodeMiddleCounters:[I

.field private final decodeRowStringBuffer:Ljava/lang/StringBuilder;

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 10
  .line 34
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/oned/UPCEANExtension5Support;->CHECK_DIGIT_ENCODINGS:[I
    return-void
  :L0
  .array-data 4
    24t 0t 0t 0t
    20t 0t 0t 0t
    18t 0t 0t 0t
    17t 0t 0t 0t
    12t 0t 0t 0t
    6t 0t 0t 0t
    3t 0t 0t 0t
    10t 0t 0t 0t
    9t 0t 0t 0t
    5t 0t 0t 0t
  .end array-data
.end method

.method constructor <init>()V
  .registers 2
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 4
  .line 38
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/google/zxing/oned/UPCEANExtension5Support;->decodeMiddleCounters:[I
  .line 39
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/UPCEANExtension5Support;->decodeRowStringBuffer:Ljava/lang/StringBuilder;
    return-void
.end method

.method private decodeMiddle(Lcom/google/zxing/common/BitArray;[ILjava/lang/StringBuilder;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 14
  .line 65
    iget-object v0, p0, Lcom/google/zxing/oned/UPCEANExtension5Support;->decodeMiddleCounters:[I
    const/4 v1, 0
  .line 66
    aput v1, v0, v1
    const/4 v2, 1
  .line 67
    aput v1, v0, v2
    const/4 v3, 2
  .line 68
    aput v1, v0, v3
    const/4 v3, 3
  .line 69
    aput v1, v0, v3
  .line 70
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v3
  .line 71
    aget p2, p2, v2
    move v4, v1
    move v5, v4
  :L0
    const/4 v6, 5
    if-ge v4, v6, :L5
    if-ge p2, v3, :L5
  .line 76
    sget-object v6, Lcom/google/zxing/oned/UPCEANReader;->L_AND_G_PATTERNS:[[I
    invoke-static { p1, v0, p2, v6 }, Lcom/google/zxing/oned/UPCEANReader;->decodeDigit(Lcom/google/zxing/common/BitArray;[II[[I)I
    move-result v6
  .line 77
    rem-int/lit8 v7, v6, 10
    add-int/lit8 v7, v7, 48
    int-to-char v7, v7
    invoke-virtual { p3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 78
    array-length v7, v0
    move v8, v1
  :L1
    if-ge v8, v7, :L2
    aget v9, v0, v8
    add-int/2addr p2, v9
    add-int/lit8 v8, v8, 1
    goto :L1
  :L2
    const/16 v7, 10
    if-lt v6, v7, :L3
    rsub-int/lit8 v6, v4, 4
    shl-int v6, v2, v6
    or-int/2addr v5, v6
  :L3
    const/4 v6, 4
    if-eq v4, v6, :L4
  .line 86
    invoke-virtual { p1, p2 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result p2
  .line 87
    invoke-virtual { p1, p2 }, Lcom/google/zxing/common/BitArray;->getNextUnset(I)I
    move-result p2
  :L4
    add-int/lit8 v4, v4, 1
    goto :L0
  :L5
  .line 91
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->length()I
    move-result p1
    if-ne p1, v6, :L7
  .line 95
    invoke-static { v5 }, Lcom/google/zxing/oned/UPCEANExtension5Support;->determineCheckDigit(I)I
    move-result p1
  .line 96
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-static { p3 }, Lcom/google/zxing/oned/UPCEANExtension5Support;->extensionChecksum(Ljava/lang/CharSequence;)I
    move-result p3
    if-ne p3, p1, :L6
    return p2
  :L6
  .line 97
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L7
  .line 92
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private static determineCheckDigit(I)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  :L0
    const/16 v1, 10
    if-ge v0, v1, :L2
  .line 120
    sget-object v1, Lcom/google/zxing/oned/UPCEANExtension5Support;->CHECK_DIGIT_ENCODINGS:[I
    aget v1, v1, v0
    if-ne p0, v1, :L1
    return v0
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 124
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private static extensionChecksum(Ljava/lang/CharSequence;)I
  .registers 5
  .line 104
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    add-int/lit8 v1, v0, -2
    const/4 v2, 0
  :L0
    if-ltz v1, :L1
  .line 107
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v3
    add-int/lit8 v3, v3, -48
    add-int/2addr v2, v3
    add-int/lit8 v1, v1, -2
    goto :L0
  :L1
    mul-int/lit8 v2, v2, 3
    add-int/lit8 v0, v0, -1
  :L2
    if-ltz v0, :L3
  .line 111
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
    add-int/lit8 v1, v1, -48
    add-int/2addr v2, v1
    add-int/lit8 v0, v0, -2
    goto :L2
  :L3
    mul-int/lit8 v2, v2, 3
  .line 114
    rem-int/lit8 v2, v2, 10
    return v2
.end method

.method private static parseExtension5String(Ljava/lang/String;)Ljava/lang/String;
  .registers 6
    const/4 v0, 0
  .line 147
    invoke-virtual { p0, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v1
    const/16 v2, 48
    const/4 v3, 1
    if-eq v1, v2, :L12
    const/16 v2, 53
    if-eq v1, v2, :L11
    const/16 v2, 57
    const-string v4, ""
    if-eq v1, v2, :L0
    goto :L13
  :L0
  .line 156
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/4 v2, -1
    sparse-switch v1, :L16
  :L1
    move v0, v2
    goto :L7
  :L2
    const-string v0, "99991"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    goto :L1
  :L3
    const/4 v0, 2
    goto :L7
  :L4
    const-string v0, "99990"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
    goto :L1
  :L5
    move v0, v3
    goto :L7
  :L6
    const-string v1, "90000"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L7
    goto :L1
  :L7
    packed-switch v0, :L17
    goto :L13
  :L8
  .line 162
    const-string p0, "0.00"
    return-object p0
  :L9
  .line 164
    const-string p0, "Used"
    return-object p0
  :L10
    const/4 p0, 0
    return-object p0
  :L11
  .line 153
    const-string v4, "$"
    goto :L13
  :L12
  .line 150
    const-string/jumbo v4, "\u00a3"
  :L13
  .line 173
    invoke-virtual { p0, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
  .line 174
    div-int/lit8 v0, p0, 100
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v0
  .line 175
    rem-int/lit8 p0, p0, 100
    const/16 v1, 10
    if-ge p0, v1, :L14
  .line 176
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "0"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L15
  :L14
    invoke-static { p0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p0
  :L15
  .line 177
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 46
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L16
  .sparse-switch
    54118329 -> :L6
    54395376 -> :L4
    54395377 -> :L2
  .end sparse-switch
  :L17
  .packed-switch 0
    :L10
    :L9
    :L8
  .end packed-switch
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
  .registers 4
  .line 133
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 5
    const/4 v2, 0
    if-eq v0, v1, :L0
    return-object v2
  :L0
  .line 136
    invoke-static { p0 }, Lcom/google/zxing/oned/UPCEANExtension5Support;->parseExtension5String(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    if-nez p0, :L1
    return-object v2
  :L1
  .line 140
    new-instance v0, Ljava/util/EnumMap;
    const-class v1, Lcom/google/zxing/ResultMetadataType;
    invoke-direct { v0, v1 }, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V
  .line 141
    sget-object v1, Lcom/google/zxing/ResultMetadataType;->SUGGESTED_PRICE:Lcom/google/zxing/ResultMetadataType;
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
  .line 43
    iget-object v0, p0, Lcom/google/zxing/oned/UPCEANExtension5Support;->decodeRowStringBuffer:Ljava/lang/StringBuilder;
    const/4 v1, 0
  .line 44
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 45
    invoke-direct { p0, p2, p3, v0 }, Lcom/google/zxing/oned/UPCEANExtension5Support;->decodeMiddle(Lcom/google/zxing/common/BitArray;[ILjava/lang/StringBuilder;)I
    move-result p2
  .line 47
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 48
    invoke-static { v0 }, Lcom/google/zxing/oned/UPCEANExtension5Support;->parseExtensionString(Ljava/lang/String;)Ljava/util/Map;
    move-result-object v2
  .line 50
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
  .line 59
    invoke-virtual { v3, v2 }, Lcom/google/zxing/Result;->putAllMetadata(Ljava/util/Map;)V
  :L0
    return-object v3
.end method
