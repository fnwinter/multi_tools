.class final Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;
.super Ljava/lang/Object;
.source "GeneralAppIdDecoder.java"

.field private final buffer:Ljava/lang/StringBuilder;

.field private final current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;

.field private final information:Lcom/google/zxing/common/BitArray;

.method constructor <init>(Lcom/google/zxing/common/BitArray;)V
  .registers 3
  .line 43
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 40
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-direct { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
  .line 41
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
  .line 44
    iput-object p1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    return-void
.end method

.method private decodeAlphanumeric(I)Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
  .registers 5
    const/4 v0, 5
  .line 386
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v1
    const/16 v2, 15
    if-ne v1, v2, :L0
  .line 388
    new-instance v1, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    add-int/2addr p1, v0
    const/16 v0, 36
    invoke-direct { v1, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;-><init>(IC)V
    return-object v1
  :L0
    if-lt v1, v0, :L1
    if-ge v1, v2, :L1
  .line 392
    new-instance v2, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    add-int/2addr p1, v0
    add-int/lit8 v1, v1, 43
    int-to-char v0, v1
    invoke-direct { v2, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;-><init>(IC)V
    return-object v2
  :L1
    const/4 v0, 6
  .line 395
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v1
    const/16 v2, 32
    if-lt v1, v2, :L2
    const/16 v2, 58
    if-ge v1, v2, :L2
  .line 398
    new-instance v2, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    add-int/2addr p1, v0
    add-int/lit8 v1, v1, 33
    int-to-char v0, v1
    invoke-direct { v2, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;-><init>(IC)V
    return-object v2
  :L2
    packed-switch v1, :L9
  .line 419
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "Decoding invalid alphanumeric value: "
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
    const/16 v1, 47
    goto :L8
  :L4
    const/16 v1, 46
    goto :L8
  :L5
    const/16 v1, 45
    goto :L8
  :L6
    const/16 v1, 44
    goto :L8
  :L7
    const/16 v1, 42
  :L8
  .line 421
    new-instance v2, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    add-int/2addr p1, v0
    invoke-direct { v2, p1, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;-><init>(IC)V
    return-object v2
  :L9
  .packed-switch 58
    :L7
    :L6
    :L5
    :L4
    :L3
  .end packed-switch
.end method

.method private decodeIsoIec646(I)Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 7
    const/4 v0, 5
  .line 275
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v1
    const/16 v2, 15
    if-ne v1, v2, :L0
  .line 277
    new-instance v1, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    add-int/2addr p1, v0
    const/16 v0, 36
    invoke-direct { v1, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;-><init>(IC)V
    return-object v1
  :L0
    const/16 v3, 43
    if-lt v1, v0, :L1
    if-ge v1, v2, :L1
  .line 281
    new-instance v2, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    add-int/2addr p1, v0
    add-int/2addr v1, v3
    int-to-char v0, v1
    invoke-direct { v2, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;-><init>(IC)V
    return-object v2
  :L1
    const/4 v0, 7
  .line 284
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v1
    const/16 v2, 64
    const/16 v4, 90
    if-lt v1, v2, :L2
    if-ge v1, v4, :L2
  .line 287
    new-instance v2, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    add-int/2addr p1, v0
    add-int/lit8 v1, v1, 1
    int-to-char v0, v1
    invoke-direct { v2, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;-><init>(IC)V
    return-object v2
  :L2
    if-lt v1, v4, :L3
    const/16 v2, 116
    if-ge v1, v2, :L3
  .line 291
    new-instance v2, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    add-int/2addr p1, v0
    add-int/2addr v1, v0
    int-to-char v0, v1
    invoke-direct { v2, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;-><init>(IC)V
    return-object v2
  :L3
    const/16 v0, 8
  .line 294
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v1
    packed-switch v1, :L25
  .line 361
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p1
    throw p1
  :L4
    const/16 v3, 32
    goto :L24
  :L5
    const/16 v3, 95
    goto :L24
  :L6
    const/16 v3, 63
    goto :L24
  :L7
    const/16 v3, 62
    goto :L24
  :L8
    const/16 v3, 61
    goto :L24
  :L9
    const/16 v3, 60
    goto :L24
  :L10
    const/16 v3, 59
    goto :L24
  :L11
    const/16 v3, 58
    goto :L24
  :L12
    const/16 v3, 47
    goto :L24
  :L13
    const/16 v3, 46
    goto :L24
  :L14
    const/16 v3, 45
    goto :L24
  :L15
    const/16 v3, 44
    goto :L24
  :L16
    const/16 v3, 42
    goto :L24
  :L17
    const/16 v3, 41
    goto :L24
  :L18
    const/16 v3, 40
    goto :L24
  :L19
    const/16 v3, 39
    goto :L24
  :L20
    const/16 v3, 38
    goto :L24
  :L21
    const/16 v3, 37
    goto :L24
  :L22
    const/16 v3, 34
    goto :L24
  :L23
    const/16 v3, 33
  :L24
  .line 363
    new-instance v1, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    add-int/2addr p1, v0
    invoke-direct { v1, p1, v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;-><init>(IC)V
    return-object v1
  :L25
  .packed-switch 232
    :L23
    :L22
    :L21
    :L20
    :L19
    :L18
    :L17
    :L16
    :L24
    :L15
    :L14
    :L13
    :L12
    :L11
    :L10
    :L9
    :L8
    :L7
    :L6
    :L5
    :L4
  .end packed-switch
.end method

.method private decodeNumeric(I)Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 5
    add-int/lit8 v0, p1, 7
  .line 88
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    if-le v0, v1, :L1
    const/4 v0, 4
  .line 89
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result p1
    const/16 v0, 10
    if-nez p1, :L0
  .line 91
    new-instance p1, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    invoke-direct { p1, v1, v0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;-><init>(III)V
    return-object p1
  :L0
  .line 93
    new-instance v1, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;
    iget-object v2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v2
    add-int/lit8 p1, p1, -1
    invoke-direct { v1, v2, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;-><init>(III)V
    return-object v1
  :L1
    const/4 v1, 7
  .line 95
    invoke-virtual { p0, p1, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result p1
    add-int/lit8 p1, p1, -8
  .line 97
    div-int/lit8 v1, p1, 11
  .line 98
    rem-int/lit8 p1, p1, 11
  .line 100
    new-instance v2, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;
    invoke-direct { v2, v0, v1, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;-><init>(III)V
    return-object v2
.end method

.method static extractNumericValueFromBitArray(Lcom/google/zxing/common/BitArray;II)I
  .registers 7
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v0, p2, :L2
    add-int v2, p1, v0
  .line 110
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v2
    if-eqz v2, :L1
    sub-int v2, p2, v0
    const/4 v3, 1
    sub-int/2addr v2, v3
    shl-int v2, v3, v2
    or-int/2addr v1, v2
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    return v1
.end method

.method private isAlphaOr646ToNumericLatch(I)Z
  .registers 5
    add-int/lit8 v0, p1, 3
  .line 444
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    const/4 v2, 0
    if-le v0, v1, :L0
    return v2
  :L0
    if-ge p1, v0, :L2
  .line 449
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1, p1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L1
    return v2
  :L1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L2
    const/4 p1, 1
    return p1
.end method

.method private isAlphaTo646ToAlphaLatch(I)Z
  .registers 6
    add-int/lit8 v0, p1, 1
  .line 425
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    const/4 v2, 0
    if-le v0, v1, :L0
    return v2
  :L0
    move v0, v2
  :L1
    const/4 v1, 5
    if-ge v0, v1, :L4
    add-int v1, v0, p1
  .line 429
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v3
    if-ge v1, v3, :L4
    const/4 v3, 2
    if-ne v0, v3, :L2
  .line 431
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    add-int/lit8 v3, p1, 2
    invoke-virtual { v1, v3 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-nez v1, :L3
    return v2
  :L2
  .line 434
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v3, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L3
    return v2
  :L3
    add-int/lit8 v0, v0, 1
    goto :L1
  :L4
    const/4 p1, 1
    return p1
.end method

.method private isNumericToAlphaNumericLatch(I)Z
  .registers 6
    add-int/lit8 v0, p1, 1
  .line 459
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    const/4 v2, 0
    if-le v0, v1, :L0
    return v2
  :L0
    move v0, v2
  :L1
    const/4 v1, 4
    if-ge v0, v1, :L3
    add-int v1, v0, p1
  .line 463
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v3
    if-ge v1, v3, :L3
  .line 464
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v3, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L2
    return v2
  :L2
    add-int/lit8 v0, v0, 1
    goto :L1
  :L3
    const/4 p1, 1
    return p1
.end method

.method private isStillAlpha(I)Z
  .registers 7
    add-int/lit8 v0, p1, 5
  .line 367
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    const/4 v2, 0
    if-le v0, v1, :L0
    return v2
  :L0
    const/4 v0, 5
  .line 372
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v1
    const/4 v3, 1
    const/16 v4, 16
    if-lt v1, v0, :L1
    if-ge v1, v4, :L1
    return v3
  :L1
    add-int/lit8 v0, p1, 6
  .line 377
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    if-le v0, v1, :L2
    return v2
  :L2
    const/4 v0, 6
  .line 381
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result p1
    if-lt p1, v4, :L3
    const/16 v0, 63
    if-ge p1, v0, :L3
    move v2, v3
  :L3
    return v2
.end method

.method private isStillIsoIec646(I)Z
  .registers 6
    add-int/lit8 v0, p1, 5
  .line 247
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    const/4 v2, 0
    if-le v0, v1, :L0
    return v2
  :L0
    const/4 v0, 5
  .line 251
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v1
    const/4 v3, 1
    if-lt v1, v0, :L1
    const/16 v0, 16
    if-ge v1, v0, :L1
    return v3
  :L1
    add-int/lit8 v0, p1, 7
  .line 256
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    if-le v0, v1, :L2
    return v2
  :L2
    const/4 v0, 7
  .line 260
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result v0
    const/16 v1, 64
    if-lt v0, v1, :L3
    const/16 v1, 116
    if-ge v0, v1, :L3
    return v3
  :L3
    add-int/lit8 v0, p1, 8
  .line 265
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    if-le v0, v1, :L4
    return v2
  :L4
    const/16 v0, 8
  .line 269
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(II)I
    move-result p1
    const/16 v0, 232
    if-lt p1, v0, :L5
    const/16 v0, 253
    if-ge p1, v0, :L5
    move v2, v3
  :L5
    return v2
.end method

.method private isStillNumeric(I)Z
  .registers 5
    add-int/lit8 v0, p1, 7
  .line 74
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    const/4 v2, 1
    if-le v0, v1, :L2
    add-int/lit8 p1, p1, 4
  .line 75
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    if-gt p1, v0, :L0
    goto :L1
  :L0
    const/4 v2, 0
  :L1
    return v2
  :L2
    move v0, p1
  :L3
    add-int/lit8 v1, p1, 3
    if-ge v0, v1, :L5
  .line 79
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1, v0 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L4
    return v2
  :L4
    add-int/lit8 v0, v0, 1
    goto :L3
  :L5
  .line 84
    iget-object p1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { p1, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result p1
    return p1
.end method

.method private parseAlphaBlock()Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
  .registers 4
  :L0
  .line 219
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->isStillAlpha(I)Z
    move-result v0
    if-eqz v0, :L2
  .line 220
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->decodeAlphanumeric(I)Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    move-result-object v0
  .line 221
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;->getNewPosition()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setPosition(I)V
  .line 223
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;->isFNC1()Z
    move-result v1
    if-eqz v1, :L1
  .line 224
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v1
    iget-object v2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;-><init>(ILjava/lang/String;)V
  .line 225
    new-instance v1, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
    const/4 v2, 1
    invoke-direct { v1, v0, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;-><init>(Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;Z)V
    return-object v1
  :L1
  .line 228
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;->getValue()C
    move-result v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L0
  :L2
  .line 231
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->isAlphaOr646ToNumericLatch(I)Z
    move-result v0
    if-eqz v0, :L3
  .line 232
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    const/4 v1, 3
    invoke-virtual { v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->incrementPosition(I)V
  .line 233
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setNumeric()V
    goto :L6
  :L3
  .line 234
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->isAlphaTo646ToAlphaLatch(I)Z
    move-result v0
    if-eqz v0, :L6
  .line 235
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    const/4 v1, 5
    add-int/2addr v0, v1
    iget-object v2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v2
    if-ge v0, v2, :L4
  .line 236
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->incrementPosition(I)V
    goto :L5
  :L4
  .line 238
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setPosition(I)V
  :L5
  .line 241
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setIsoIec646()V
  :L6
  .line 243
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
    invoke-direct { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;-><init>()V
    return-object v0
.end method

.method private parseBlocks()Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 5
  :L0
  .line 139
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
  .line 141
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->isAlpha()Z
    move-result v1
    if-eqz v1, :L1
  .line 142
    invoke-direct { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->parseAlphaBlock()Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
    move-result-object v1
  .line 143
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;->isFinished()Z
    move-result v2
    goto :L3
  :L1
  .line 144
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->isIsoIec646()Z
    move-result v1
    if-eqz v1, :L2
  .line 145
    invoke-direct { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->parseIsoIec646Block()Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
    move-result-object v1
  .line 146
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;->isFinished()Z
    move-result v2
    goto :L3
  :L2
  .line 148
    invoke-direct { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->parseNumericBlock()Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
    move-result-object v1
  .line 149
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;->isFinished()Z
    move-result v2
  :L3
  .line 152
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v3
    if-eq v0, v3, :L4
    goto :L5
  :L4
    if-nez v2, :L5
    goto :L6
  :L5
    if-eqz v2, :L0
  :L6
  .line 158
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;->getDecodedInformation()Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    move-result-object v0
    return-object v0
.end method

.method private parseIsoIec646Block()Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 4
  :L0
  .line 192
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->isStillIsoIec646(I)Z
    move-result v0
    if-eqz v0, :L2
  .line 193
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->decodeIsoIec646(I)Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;
    move-result-object v0
  .line 194
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;->getNewPosition()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setPosition(I)V
  .line 196
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;->isFNC1()Z
    move-result v1
    if-eqz v1, :L1
  .line 197
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v1
    iget-object v2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;-><init>(ILjava/lang/String;)V
  .line 198
    new-instance v1, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
    const/4 v2, 1
    invoke-direct { v1, v0, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;-><init>(Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;Z)V
    return-object v1
  :L1
  .line 200
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedChar;->getValue()C
    move-result v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L0
  :L2
  .line 203
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->isAlphaOr646ToNumericLatch(I)Z
    move-result v0
    if-eqz v0, :L3
  .line 204
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    const/4 v1, 3
    invoke-virtual { v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->incrementPosition(I)V
  .line 205
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setNumeric()V
    goto :L6
  :L3
  .line 206
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->isAlphaTo646ToAlphaLatch(I)Z
    move-result v0
    if-eqz v0, :L6
  .line 207
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    const/4 v1, 5
    add-int/2addr v0, v1
    iget-object v2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v2
    if-ge v0, v2, :L4
  .line 208
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->incrementPosition(I)V
    goto :L5
  :L4
  .line 210
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setPosition(I)V
  :L5
  .line 213
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setAlpha()V
  :L6
  .line 215
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
    invoke-direct { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;-><init>()V
    return-object v0
.end method

.method private parseNumericBlock()Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 6
  :L0
  .line 162
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->isStillNumeric(I)Z
    move-result v0
    if-eqz v0, :L5
  .line 163
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->decodeNumeric(I)Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;
    move-result-object v0
  .line 164
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->getNewPosition()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setPosition(I)V
  .line 166
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->isFirstDigitFNC1()Z
    move-result v1
    const/4 v2, 1
    if-eqz v1, :L3
  .line 168
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->isSecondDigitFNC1()Z
    move-result v1
    if-eqz v1, :L1
  .line 169
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v1
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v0, v1, v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;-><init>(ILjava/lang/String;)V
    goto :L2
  :L1
  .line 171
    new-instance v1, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v3
    iget-object v4, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->getSecondDigit()I
    move-result v0
    invoke-direct { v1, v3, v4, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;-><init>(ILjava/lang/String;I)V
    move-object v0, v1
  :L2
  .line 173
    new-instance v1, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
    invoke-direct { v1, v0, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;-><init>(Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;Z)V
    return-object v1
  :L3
  .line 175
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->getFirstDigit()I
    move-result v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  .line 177
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->isSecondDigitFNC1()Z
    move-result v1
    if-eqz v1, :L4
  .line 178
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v1
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v0, v1, v3 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;-><init>(ILjava/lang/String;)V
  .line 179
    new-instance v1, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
    invoke-direct { v1, v0, v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;-><init>(Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;Z)V
    return-object v1
  :L4
  .line 181
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedNumeric;->getSecondDigit()I
    move-result v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    goto/16 :L0
  :L5
  .line 184
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->isNumericToAlphaNumericLatch(I)Z
    move-result v0
    if-eqz v0, :L6
  .line 185
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setAlpha()V
  .line 186
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->incrementPosition(I)V
  :L6
  .line 188
    new-instance v0, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;
    invoke-direct { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/BlockParsedResult;-><init>()V
    return-object v0
.end method

.method decodeAllCodes(Ljava/lang/StringBuilder;I)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 7
    const/4 v0, 0
    move-object v1, v0
  :L0
  .line 51
    invoke-virtual { p0, p2, v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->decodeGeneralPurposeField(ILjava/lang/String;)Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    move-result-object v1
  .line 52
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;->getNewString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/google/zxing/oned/rss/expanded/decoders/FieldParser;->parseFieldsInGeneralPurpose(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L1
  .line 54
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 56
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;->isRemaining()Z
    move-result v2
    if-eqz v2, :L2
  .line 57
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;->getRemainingValue()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    goto :L3
  :L2
    move-object v2, v0
  :L3
  .line 62
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;->getNewPosition()I
    move-result v3
    if-ne p2, v3, :L4
  .line 68
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L4
  .line 65
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;->getNewPosition()I
    move-result p2
    move-object v1, v2
    goto :L0
.end method

.method decodeGeneralPurposeField(ILjava/lang/String;)Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 5
  .line 119
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->setLength(I)V
    if-eqz p2, :L0
  .line 122
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L0
  .line 125
    iget-object p2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { p2, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->setPosition(I)V
  .line 127
    invoke-direct { p0 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->parseBlocks()Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    move-result-object p1
    if-eqz p1, :L1
  .line 128
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;->isRemaining()Z
    move-result p2
    if-eqz p2, :L1
  .line 129
    new-instance p2, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result v0
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
  .line 130
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;->getRemainingValue()I
    move-result p1
    invoke-direct { p2, v0, v1, p1 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;-><init>(ILjava/lang/String;I)V
    return-object p2
  :L1
  .line 132
    new-instance p1, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;
    iget-object p2, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->current:Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;
    invoke-virtual { p2 }, Lcom/google/zxing/oned/rss/expanded/decoders/CurrentParsingState;->getPosition()I
    move-result p2
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->buffer:Ljava/lang/StringBuilder;
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, p2, v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/DecodedInformation;-><init>(ILjava/lang/String;)V
    return-object p1
.end method

.method extractNumericValueFromBitArray(II)I
  .registers 4
  .line 104
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->information:Lcom/google/zxing/common/BitArray;
    invoke-static { v0, p1, p2 }, Lcom/google/zxing/oned/rss/expanded/decoders/GeneralAppIdDecoder;->extractNumericValueFromBitArray(Lcom/google/zxing/common/BitArray;II)I
    move-result p1
    return p1
.end method
