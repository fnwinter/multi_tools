.class public final Lcom/google/zxing/qrcode/encoder/Encoder;
.super Ljava/lang/Object;
.source "Encoder.java"

.field private final static ALPHANUMERIC_TABLE:[I

.field final static DEFAULT_BYTE_MODE_ENCODING:Ljava/nio/charset/Charset;

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 96
  .line 44
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/qrcode/encoder/Encoder;->ALPHANUMERIC_TABLE:[I
  .line 53
    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    sput-object v0, Lcom/google/zxing/qrcode/encoder/Encoder;->DEFAULT_BYTE_MODE_ENCODING:Ljava/nio/charset/Charset;
    return-void
  :L0
  .array-data 4
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    36t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    37t 0t 0t 0t
    38t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    39t 0t 0t 0t
    40t 0t 0t 0t
    -1t -1t -1t -1t
    41t 0t 0t 0t
    42t 0t 0t 0t
    43t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    4t 0t 0t 0t
    5t 0t 0t 0t
    6t 0t 0t 0t
    7t 0t 0t 0t
    8t 0t 0t 0t
    9t 0t 0t 0t
    44t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    10t 0t 0t 0t
    11t 0t 0t 0t
    12t 0t 0t 0t
    13t 0t 0t 0t
    14t 0t 0t 0t
    15t 0t 0t 0t
    16t 0t 0t 0t
    17t 0t 0t 0t
    18t 0t 0t 0t
    19t 0t 0t 0t
    20t 0t 0t 0t
    21t 0t 0t 0t
    22t 0t 0t 0t
    23t 0t 0t 0t
    24t 0t 0t 0t
    25t 0t 0t 0t
    26t 0t 0t 0t
    27t 0t 0t 0t
    28t 0t 0t 0t
    29t 0t 0t 0t
    30t 0t 0t 0t
    31t 0t 0t 0t
    32t 0t 0t 0t
    33t 0t 0t 0t
    34t 0t 0t 0t
    35t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 55
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static append8BitBytes(Ljava/lang/String;Lcom/google/zxing/common/BitArray;Ljava/nio/charset/Charset;)V
  .registers 6
  .line 608
    invoke-virtual { p0, p2 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
  .line 609
    array-length p2, p0
    const/4 v0, 0
  :L0
    if-ge v0, p2, :L1
    aget-byte v1, p0, v0
    const/16 v2, 8
  .line 610
    invoke-virtual { p1, v1, v2 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method

.method static appendAlphanumericBytes(Ljava/lang/CharSequence;Lcom/google/zxing/common/BitArray;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 7
  .line 584
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L4
  .line 587
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Lcom/google/zxing/qrcode/encoder/Encoder;->getAlphanumericCode(I)I
    move-result v2
    const/4 v3, -1
    if-eq v2, v3, :L3
    add-int/lit8 v4, v1, 1
    if-ge v4, v0, :L2
  .line 592
    invoke-interface { p0, v4 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
    invoke-static { v4 }, Lcom/google/zxing/qrcode/encoder/Encoder;->getAlphanumericCode(I)I
    move-result v4
    if-eq v4, v3, :L1
    mul-int/lit8 v2, v2, 45
    add-int/2addr v2, v4
    const/16 v3, 11
  .line 597
    invoke-virtual { p1, v2, v3 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    add-int/lit8 v1, v1, 2
    goto :L0
  :L1
  .line 594
    new-instance p0, Lcom/google/zxing/WriterException;
    invoke-direct { p0 }, Lcom/google/zxing/WriterException;-><init>()V
    throw p0
  :L2
    const/4 v1, 6
  .line 601
    invoke-virtual { p1, v2, v1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    move v1, v4
    goto :L0
  :L3
  .line 589
    new-instance p0, Lcom/google/zxing/WriterException;
    invoke-direct { p0 }, Lcom/google/zxing/WriterException;-><init>()V
    throw p0
  :L4
    return-void
.end method

.method static appendBytes(Ljava/lang/String;Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Ljava/nio/charset/Charset;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 6
  .line 541
    sget-object v0, Lcom/google/zxing/qrcode/encoder/Encoder$1;->$SwitchMap$com$google$zxing$qrcode$decoder$Mode:[I
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/Mode;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-eq v0, v1, :L1
    const/4 p3, 4
    if-ne v0, p3, :L0
  .line 552
    invoke-static { p0, p2 }, Lcom/google/zxing/qrcode/encoder/Encoder;->appendKanjiBytes(Ljava/lang/String;Lcom/google/zxing/common/BitArray;)V
    goto :L4
  :L0
  .line 555
    new-instance p0, Lcom/google/zxing/WriterException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "Invalid mode: "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
  :L1
  .line 549
    invoke-static { p0, p2, p3 }, Lcom/google/zxing/qrcode/encoder/Encoder;->append8BitBytes(Ljava/lang/String;Lcom/google/zxing/common/BitArray;Ljava/nio/charset/Charset;)V
    goto :L4
  :L2
  .line 546
    invoke-static { p0, p2 }, Lcom/google/zxing/qrcode/encoder/Encoder;->appendAlphanumericBytes(Ljava/lang/CharSequence;Lcom/google/zxing/common/BitArray;)V
    goto :L4
  :L3
  .line 543
    invoke-static { p0, p2 }, Lcom/google/zxing/qrcode/encoder/Encoder;->appendNumericBytes(Ljava/lang/CharSequence;Lcom/google/zxing/common/BitArray;)V
  :L4
    return-void
.end method

.method private static appendECI(Lcom/google/zxing/common/CharacterSetECI;Lcom/google/zxing/common/BitArray;)V
  .registers 4
  .line 643
    sget-object v0, Lcom/google/zxing/qrcode/decoder/Mode;->ECI:Lcom/google/zxing/qrcode/decoder/Mode;
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/decoder/Mode;->getBits()I
    move-result v0
    const/4 v1, 4
    invoke-virtual { p1, v0, v1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
  .line 645
    invoke-virtual { p0 }, Lcom/google/zxing/common/CharacterSetECI;->getValue()I
    move-result p0
    const/16 v0, 8
    invoke-virtual { p1, p0, v0 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    return-void
.end method

.method static appendKanjiBytes(Ljava/lang/String;Lcom/google/zxing/common/BitArray;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 8
  .line 615
    sget-object v0, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    if-eqz v0, :L8
  .line 619
    sget-object v0, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
  .line 620
    array-length v0, p0
    rem-int/lit8 v0, v0, 2
    if-nez v0, :L7
  .line 623
    array-length v0, p0
    add-int/lit8 v0, v0, -1
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L6
  .line 625
    aget-byte v2, p0, v1
    and-int/lit16 v2, v2, 255
    add-int/lit8 v3, v1, 1
  .line 626
    aget-byte v3, p0, v3
    and-int/lit16 v3, v3, 255
    shl-int/lit8 v2, v2, 8
    or-int/2addr v2, v3
    const v3, 33088
    const/4 v4, -1
    if-lt v2, v3, :L2
    const v5, 40956
    if-gt v2, v5, :L2
  :L1
    sub-int/2addr v2, v3
    goto :L4
  :L2
    const v3, 57408
    if-lt v2, v3, :L3
    const v3, 60351
    if-gt v2, v3, :L3
    const v3, 49472
    goto :L1
  :L3
    move v2, v4
  :L4
    if-eq v2, v4, :L5
    shr-int/lit8 v3, v2, 8
    mul-int/lit16 v3, v3, 192
    and-int/lit16 v2, v2, 255
    add-int/2addr v3, v2
    const/16 v2, 13
  .line 638
    invoke-virtual { p1, v3, v2 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    add-int/lit8 v1, v1, 2
    goto :L0
  :L5
  .line 635
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "Invalid byte sequence"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
  :L6
    return-void
  :L7
  .line 621
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "Kanji byte size not even"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
  :L8
  .line 617
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "SJIS Charset not supported on this platform"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static appendLengthInfo(ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 5
  .line 527
    invoke-virtual { p2, p1 }, Lcom/google/zxing/qrcode/decoder/Mode;->getCharacterCountBits(Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result p1
    const/4 p2, 1
    shl-int v0, p2, p1
    if-ge p0, v0, :L0
  .line 531
    invoke-virtual { p3, p0, p1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    return-void
  :L0
  .line 529
    new-instance p1, Lcom/google/zxing/WriterException;
    new-instance p3, Ljava/lang/StringBuilder;
    invoke-direct { p3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p3, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p3, " is bigger than "
    invoke-virtual { p0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    sub-int/2addr v0, p2
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method static appendModeInfo(Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;)V
  .registers 3
  .line 519
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Mode;->getBits()I
    move-result p0
    const/4 v0, 4
    invoke-virtual { p1, p0, v0 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    return-void
.end method

.method static appendNumericBytes(Ljava/lang/CharSequence;Lcom/google/zxing/common/BitArray;)V
  .registers 8
  .line 560
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L3
  .line 563
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    add-int/lit8 v2, v2, -48
    add-int/lit8 v3, v1, 2
    if-ge v3, v0, :L1
    add-int/lit8 v4, v1, 1
  .line 566
    invoke-interface { p0, v4 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
    add-int/lit8 v4, v4, -48
  .line 567
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v3
    add-int/lit8 v3, v3, -48
    mul-int/lit8 v2, v2, 100
    const/16 v5, 10
    mul-int/2addr v4, v5
    add-int/2addr v2, v4
    add-int/2addr v2, v3
  .line 568
    invoke-virtual { p1, v2, v5 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    add-int/lit8 v1, v1, 3
    goto :L0
  :L1
    add-int/lit8 v1, v1, 1
    if-ge v1, v0, :L2
  .line 572
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
    add-int/lit8 v1, v1, -48
    mul-int/lit8 v2, v2, 10
    add-int/2addr v2, v1
    const/4 v1, 7
  .line 573
    invoke-virtual { p1, v2, v1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    move v1, v3
    goto :L0
  :L2
    const/4 v3, 4
  .line 577
    invoke-virtual { p1, v2, v3 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    goto :L0
  :L3
    return-void
.end method

.method private static calculateBitsNeeded(Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/Version;)I
  .registers 4
  .line 229
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p1
    invoke-virtual { p0, p3 }, Lcom/google/zxing/qrcode/decoder/Mode;->getCharacterCountBits(Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result p0
    add-int/2addr p1, p0
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p0
    add-int/2addr p1, p0
    return p1
.end method

.method private static calculateMaskPenalty(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
  .registers 3
  .line 61
    invoke-static { p0 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->applyMaskPenaltyRule1(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
    move-result v0
  .line 62
    invoke-static { p0 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->applyMaskPenaltyRule2(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
    move-result v1
    add-int/2addr v0, v1
  .line 63
    invoke-static { p0 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->applyMaskPenaltyRule3(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
    move-result v1
    add-int/2addr v0, v1
  .line 64
    invoke-static { p0 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->applyMaskPenaltyRule4(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
    move-result p0
    add-int/2addr v0, p0
    return v0
.end method

.method private static chooseMaskPattern(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 8
    const v0, 2147483647
    const/4 v1, -1
    const/4 v2, 0
  :L0
    const/16 v3, 8
    if-ge v2, v3, :L2
  .line 303
    invoke-static { p0, p1, p2, v2, p3 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->buildMatrix(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Lcom/google/zxing/qrcode/decoder/Version;ILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 304
    invoke-static { p3 }, Lcom/google/zxing/qrcode/encoder/Encoder;->calculateMaskPenalty(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
    move-result v3
    if-ge v3, v0, :L1
    move v1, v2
    move v0, v3
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return v1
.end method

.method public static chooseMode(Ljava/lang/String;)Lcom/google/zxing/qrcode/decoder/Mode;
  .registers 2
    const/4 v0, 0
  .line 244
    invoke-static { p0, v0 }, Lcom/google/zxing/qrcode/encoder/Encoder;->chooseMode(Ljava/lang/String;Ljava/nio/charset/Charset;)Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object p0
    return-object p0
.end method

.method private static chooseMode(Ljava/lang/String;Ljava/nio/charset/Charset;)Lcom/google/zxing/qrcode/decoder/Mode;
  .registers 7
  .line 252
    sget-object v0, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    if-eqz v0, :L0
    sget-object v0, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
  .line 253
    invoke-virtual { v0, p1 }, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
  .line 254
    invoke-static { p0 }, Lcom/google/zxing/qrcode/encoder/Encoder;->isOnlyDoubleByteKanji(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L0
  .line 256
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->KANJI:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L0
    const/4 p1, 0
    move v0, p1
    move v1, v0
  :L1
  .line 260
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    if-ge p1, v2, :L5
  .line 261
    invoke-virtual { p0, p1 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    const/16 v3, 48
    const/4 v4, 1
    if-lt v2, v3, :L2
    const/16 v3, 57
    if-gt v2, v3, :L2
    move v1, v4
    goto :L3
  :L2
  .line 264
    invoke-static { v2 }, Lcom/google/zxing/qrcode/encoder/Encoder;->getAlphanumericCode(I)I
    move-result v0
    const/4 v2, -1
    if-eq v0, v2, :L4
    move v0, v4
  :L3
    add-int/lit8 p1, p1, 1
    goto :L1
  :L4
  .line 267
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L5
    if-eqz v0, :L6
  .line 271
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->ALPHANUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L6
    if-eqz v1, :L7
  .line 274
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->NUMERIC:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
  :L7
  .line 276
    sget-object p0, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
    return-object p0
.end method

.method private static chooseVersion(ILcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/decoder/Version;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 5
    const/4 v0, 1
  :L0
    const/16 v1, 40
    if-gt v0, v1, :L2
  .line 315
    invoke-static { v0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v1
  .line 316
    invoke-static { p0, v1, p1 }, Lcom/google/zxing/qrcode/encoder/Encoder;->willFit(ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Z
    move-result v2
    if-eqz v2, :L1
    return-object v1
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 320
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "Data too big"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static encode(Ljava/lang/String;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/encoder/QRCode;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 75
    invoke-static { p0, p1, v0 }, Lcom/google/zxing/qrcode/encoder/Encoder;->encode(Ljava/lang/String;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Ljava/util/Map;)Lcom/google/zxing/qrcode/encoder/QRCode;
    move-result-object p0
    return-object p0
.end method

.method public static encode(Ljava/lang/String;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Ljava/util/Map;)Lcom/google/zxing/qrcode/encoder/QRCode;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;)",
      "Lcom/google/zxing/qrcode/encoder/QRCode;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .catch Ljava/nio/charset/UnsupportedCharsetException; { :L6 .. :L7 } :L7
  .registers 9
    const/4 v0, 1
    const/4 v1, 0
    if-eqz p2, :L0
  .line 86
    sget-object v2, Lcom/google/zxing/EncodeHintType;->GS1_FORMAT:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p2, v2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
    sget-object v2, Lcom/google/zxing/EncodeHintType;->GS1_FORMAT:Lcom/google/zxing/EncodeHintType;
  .line 87
    invoke-interface { p2, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L0
    move v2, v0
    goto :L1
  :L0
    move v2, v1
  :L1
    if-eqz p2, :L2
  .line 88
    sget-object v3, Lcom/google/zxing/EncodeHintType;->QR_COMPACT:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p2, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
    sget-object v3, Lcom/google/zxing/EncodeHintType;->QR_COMPACT:Lcom/google/zxing/EncodeHintType;
  .line 89
    invoke-interface { p2, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L2
    move v3, v0
    goto :L3
  :L2
    move v3, v1
  :L3
  .line 92
    sget-object v4, Lcom/google/zxing/qrcode/encoder/Encoder;->DEFAULT_BYTE_MODE_ENCODING:Ljava/nio/charset/Charset;
    if-eqz p2, :L4
  .line 93
    sget-object v5, Lcom/google/zxing/EncodeHintType;->CHARACTER_SET:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p2, v5 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L4
    goto :L5
  :L4
    move v0, v1
  :L5
    if-eqz v0, :L7
  :L6
  .line 96
    sget-object v1, Lcom/google/zxing/EncodeHintType;->CHARACTER_SET:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p2, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v4
  :L7
    if-eqz v3, :L9
  .line 103
    sget-object v0, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
  .line 105
    sget-object v1, Lcom/google/zxing/qrcode/encoder/Encoder;->DEFAULT_BYTE_MODE_ENCODING:Ljava/nio/charset/Charset;
    invoke-virtual { v4, v1 }, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z
    move-result v1
    const/4 v3, 0
    if-eqz v1, :L8
    move-object v4, v3
  :L8
  .line 106
    invoke-static { p0, v3, v4, v2, p1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder;->encode(Ljava/lang/String;Lcom/google/zxing/qrcode/decoder/Version;Ljava/nio/charset/Charset;ZLcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;
    move-result-object p0
  .line 108
    new-instance v1, Lcom/google/zxing/common/BitArray;
    invoke-direct { v1 }, Lcom/google/zxing/common/BitArray;-><init>()V
  .line 109
    invoke-virtual { p0, v1 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->getBits(Lcom/google/zxing/common/BitArray;)V
  .line 110
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/MinimalEncoder$ResultList;->getVersion()Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object p0
    goto/16 :L17
  :L9
  .line 116
    invoke-static { p0, v4 }, Lcom/google/zxing/qrcode/encoder/Encoder;->chooseMode(Ljava/lang/String;Ljava/nio/charset/Charset;)Lcom/google/zxing/qrcode/decoder/Mode;
    move-result-object v1
  .line 120
    new-instance v3, Lcom/google/zxing/common/BitArray;
    invoke-direct { v3 }, Lcom/google/zxing/common/BitArray;-><init>()V
  .line 123
    sget-object v5, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
    if-ne v1, v5, :L10
    if-eqz v0, :L10
  .line 124
    invoke-static { v4 }, Lcom/google/zxing/common/CharacterSetECI;->getCharacterSetECI(Ljava/nio/charset/Charset;)Lcom/google/zxing/common/CharacterSetECI;
    move-result-object v0
    if-eqz v0, :L10
  .line 126
    invoke-static { v0, v3 }, Lcom/google/zxing/qrcode/encoder/Encoder;->appendECI(Lcom/google/zxing/common/CharacterSetECI;Lcom/google/zxing/common/BitArray;)V
  :L10
    if-eqz v2, :L11
  .line 133
    sget-object v0, Lcom/google/zxing/qrcode/decoder/Mode;->FNC1_FIRST_POSITION:Lcom/google/zxing/qrcode/decoder/Mode;
    invoke-static { v0, v3 }, Lcom/google/zxing/qrcode/encoder/Encoder;->appendModeInfo(Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;)V
  :L11
  .line 137
    invoke-static { v1, v3 }, Lcom/google/zxing/qrcode/encoder/Encoder;->appendModeInfo(Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;)V
  .line 141
    new-instance v0, Lcom/google/zxing/common/BitArray;
    invoke-direct { v0 }, Lcom/google/zxing/common/BitArray;-><init>()V
  .line 142
    invoke-static { p0, v1, v0, v4 }, Lcom/google/zxing/qrcode/encoder/Encoder;->appendBytes(Ljava/lang/String;Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Ljava/nio/charset/Charset;)V
    if-eqz p2, :L13
  .line 144
    sget-object v2, Lcom/google/zxing/EncodeHintType;->QR_VERSION:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p2, v2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L13
  .line 145
    sget-object v2, Lcom/google/zxing/EncodeHintType;->QR_VERSION:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p2, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
  .line 146
    invoke-static { v2 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v2
  .line 147
    invoke-static { v1, v3, v0, v2 }, Lcom/google/zxing/qrcode/encoder/Encoder;->calculateBitsNeeded(Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result v4
  .line 148
    invoke-static { v4, v2, p1 }, Lcom/google/zxing/qrcode/encoder/Encoder;->willFit(ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Z
    move-result v4
    if-eqz v4, :L12
    goto :L14
  :L12
  .line 149
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "Data too big for requested version"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
  :L13
  .line 152
    invoke-static { p1, v1, v3, v0 }, Lcom/google/zxing/qrcode/encoder/Encoder;->recommendVersion(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/common/BitArray;)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v2
  :L14
  .line 155
    new-instance v4, Lcom/google/zxing/common/BitArray;
    invoke-direct { v4 }, Lcom/google/zxing/common/BitArray;-><init>()V
  .line 156
    invoke-virtual { v4, v3 }, Lcom/google/zxing/common/BitArray;->appendBitArray(Lcom/google/zxing/common/BitArray;)V
  .line 158
    sget-object v3, Lcom/google/zxing/qrcode/decoder/Mode;->BYTE:Lcom/google/zxing/qrcode/decoder/Mode;
    if-ne v1, v3, :L15
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSizeInBytes()I
    move-result p0
    goto :L16
  :L15
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result p0
  :L16
  .line 159
    invoke-static { p0, v2, v1, v4 }, Lcom/google/zxing/qrcode/encoder/Encoder;->appendLengthInfo(ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;)V
  .line 161
    invoke-virtual { v4, v0 }, Lcom/google/zxing/common/BitArray;->appendBitArray(Lcom/google/zxing/common/BitArray;)V
    move-object v0, v1
    move-object p0, v2
    move-object v1, v4
  :L17
  .line 164
    invoke-virtual { p0, p1 }, Lcom/google/zxing/qrcode/decoder/Version;->getECBlocksForLevel(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move-result-object v2
  .line 165
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getTotalCodewords()I
    move-result v3
    invoke-virtual { v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;->getTotalECCodewords()I
    move-result v4
    sub-int/2addr v3, v4
  .line 168
    invoke-static { v3, v1 }, Lcom/google/zxing/qrcode/encoder/Encoder;->terminateBits(ILcom/google/zxing/common/BitArray;)V
  .line 172
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getTotalCodewords()I
    move-result v4
  .line 174
    invoke-virtual { v2 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;->getNumBlocks()I
    move-result v2
  .line 171
    invoke-static { v1, v4, v3, v2 }, Lcom/google/zxing/qrcode/encoder/Encoder;->interleaveWithECBytes(Lcom/google/zxing/common/BitArray;III)Lcom/google/zxing/common/BitArray;
    move-result-object v1
  .line 176
    new-instance v2, Lcom/google/zxing/qrcode/encoder/QRCode;
    invoke-direct { v2 }, Lcom/google/zxing/qrcode/encoder/QRCode;-><init>()V
  .line 178
    invoke-virtual { v2, p1 }, Lcom/google/zxing/qrcode/encoder/QRCode;->setECLevel(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)V
  .line 179
    invoke-virtual { v2, v0 }, Lcom/google/zxing/qrcode/encoder/QRCode;->setMode(Lcom/google/zxing/qrcode/decoder/Mode;)V
  .line 180
    invoke-virtual { v2, p0 }, Lcom/google/zxing/qrcode/encoder/QRCode;->setVersion(Lcom/google/zxing/qrcode/decoder/Version;)V
  .line 183
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getDimensionForVersion()I
    move-result v0
  .line 184
    new-instance v3, Lcom/google/zxing/qrcode/encoder/ByteMatrix;
    invoke-direct { v3, v0, v0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;-><init>(II)V
    const/4 v0, -1
    if-eqz p2, :L18
  .line 188
    sget-object v4, Lcom/google/zxing/EncodeHintType;->QR_MASK_PATTERN:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p2, v4 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L18
  .line 189
    sget-object v4, Lcom/google/zxing/EncodeHintType;->QR_MASK_PATTERN:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p2, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p2
  .line 190
    invoke-static { p2 }, Lcom/google/zxing/qrcode/encoder/QRCode;->isValidMaskPattern(I)Z
    move-result v4
    if-eqz v4, :L18
    goto :L19
  :L18
    move p2, v0
  :L19
    if-ne p2, v0, :L20
  .line 194
    invoke-static { v1, p1, p0, v3 }, Lcom/google/zxing/qrcode/encoder/Encoder;->chooseMaskPattern(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
    move-result p2
  :L20
  .line 196
    invoke-virtual { v2, p2 }, Lcom/google/zxing/qrcode/encoder/QRCode;->setMaskPattern(I)V
  .line 199
    invoke-static { v1, p1, p0, p2, v3 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->buildMatrix(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Lcom/google/zxing/qrcode/decoder/Version;ILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 200
    invoke-virtual { v2, v3 }, Lcom/google/zxing/qrcode/encoder/QRCode;->setMatrix(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
    return-object v2
.end method

.method static generateECBytes([BI)[B
  .registers 7
  .line 501
    array-length v0, p0
    add-int v1, v0, p1
  .line 502
    new-array v1, v1, [I
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v0, :L1
  .line 504
    aget-byte v4, p0, v3
    and-int/lit16 v4, v4, 255
    aput v4, v1, v3
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
  .line 506
    new-instance p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonEncoder;
    sget-object v3, Lcom/google/zxing/common/reedsolomon/GenericGF;->QR_CODE_FIELD_256:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-direct { p0, v3 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonEncoder;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;)V
    invoke-virtual { p0, v1, p1 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonEncoder;->encode([II)V
  .line 508
    new-array p0, p1, [B
  :L2
    if-ge v2, p1, :L3
    add-int v3, v0, v2
  .line 510
    aget v3, v1, v3
    int-to-byte v3, v3
    aput-byte v3, p0, v2
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
    return-object p0
.end method

.method static getAlphanumericCode(I)I
  .registers 3
  .line 237
    sget-object v0, Lcom/google/zxing/qrcode/encoder/Encoder;->ALPHANUMERIC_TABLE:[I
    array-length v1, v0
    if-ge p0, v1, :L0
  .line 238
    aget p0, v0, p0
    return p0
  :L0
    const/4 p0, -1
    return p0
.end method

.method static getNumDataBytesAndNumECBytesForBlockID(IIII[I[I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 12
    if-ge p3, p2, :L5
  .line 386
    rem-int v0, p0, p2
    sub-int v1, p2, v0
  .line 390
    div-int v2, p0, p2
    add-int/lit8 v3, v2, 1
  .line 394
    div-int/2addr p1, p2
    add-int/lit8 v4, p1, 1
    sub-int/2addr v2, p1
    sub-int/2addr v3, v4
    if-ne v2, v3, :L4
    add-int v5, v1, v0
    if-ne p2, v5, :L3
    add-int p2, p1, v2
    mul-int/2addr p2, v1
    add-int v5, v4, v3
    mul-int/2addr v5, v0
    add-int/2addr p2, v5
    if-ne p0, p2, :L2
    const/4 p0, 0
    if-ge p3, v1, :L0
  .line 420
    aput p1, p4, p0
  .line 421
    aput v2, p5, p0
    goto :L1
  :L0
  .line 423
    aput v4, p4, p0
  .line 424
    aput v3, p5, p0
  :L1
    return-void
  :L2
  .line 416
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "Total bytes mismatch"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
  :L3
  .line 408
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "RS blocks mismatch"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
  :L4
  .line 404
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "EC bytes mismatch"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
  :L5
  .line 383
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "Block ID too large"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static interleaveWithECBytes(Lcom/google/zxing/common/BitArray;III)Lcom/google/zxing/common/BitArray;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 21
    move/from16 v6, p1
    move/from16 v7, p2
    move/from16 v8, p3
  .line 438
    invoke-virtual/range { p0 .. p0 }, Lcom/google/zxing/common/BitArray;->getSizeInBytes()I
    move-result v0
    if-ne v0, v7, :L11
  .line 449
    new-instance v9, Ljava/util/ArrayList;
    invoke-direct { v9, v8 }, Ljava/util/ArrayList;-><init>(I)V
    const/4 v10, 0
    move v11, v10
    move v12, v11
    move v13, v12
    move v14, v13
  :L0
    if-ge v11, v8, :L1
    const/4 v0, 1
  .line 452
    new-array v15, v0, [I
  .line 453
    new-array v5, v0, [I
    move/from16 v0, p1
    move/from16 v1, p2
    move/from16 v2, p3
    move v3, v11
    move-object v4, v15
    move-object/from16 v16, v5
  .line 454
    invoke-static/range { v0 .. v5 }, Lcom/google/zxing/qrcode/encoder/Encoder;->getNumDataBytesAndNumECBytesForBlockID(IIII[I[I)V
  .line 458
    aget v0, v15, v10
  .line 459
    new-array v1, v0, [B
    mul-int/lit8 v2, v12, 8
    move-object/from16 v3, p0
  .line 460
    invoke-virtual { v3, v2, v1, v10, v0 }, Lcom/google/zxing/common/BitArray;->toBytes(I[BII)V
  .line 461
    aget v2, v16, v10
    invoke-static { v1, v2 }, Lcom/google/zxing/qrcode/encoder/Encoder;->generateECBytes([BI)[B
    move-result-object v2
  .line 462
    new-instance v4, Lcom/google/zxing/qrcode/encoder/BlockPair;
    invoke-direct { v4, v1, v2 }, Lcom/google/zxing/qrcode/encoder/BlockPair;-><init>([B[B)V
    invoke-interface { v9, v4 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 464
    invoke-static { v13, v0 }, Ljava/lang/Math;->max(II)I
    move-result v13
  .line 465
    array-length v0, v2
    invoke-static { v14, v0 }, Ljava/lang/Math;->max(II)I
    move-result v14
  .line 466
    aget v0, v15, v10
    add-int/2addr v12, v0
    add-int/lit8 v11, v11, 1
    goto :L0
  :L1
    if-ne v7, v12, :L10
  .line 472
    new-instance v0, Lcom/google/zxing/common/BitArray;
    invoke-direct { v0 }, Lcom/google/zxing/common/BitArray;-><init>()V
    move v1, v10
  :L2
    const/16 v2, 8
    if-ge v1, v13, :L5
  .line 476
    invoke-interface { v9 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L3
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L4
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/zxing/qrcode/encoder/BlockPair;
  .line 477
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/encoder/BlockPair;->getDataBytes()[B
    move-result-object v4
  .line 478
    array-length v5, v4
    if-ge v1, v5, :L3
  .line 479
    aget-byte v4, v4, v1
    invoke-virtual { v0, v4, v2 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    goto :L3
  :L4
    add-int/lit8 v1, v1, 1
    goto :L2
  :L5
    if-ge v10, v14, :L8
  .line 485
    invoke-interface { v9 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L7
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/zxing/qrcode/encoder/BlockPair;
  .line 486
    invoke-virtual { v3 }, Lcom/google/zxing/qrcode/encoder/BlockPair;->getErrorCorrectionBytes()[B
    move-result-object v3
  .line 487
    array-length v4, v3
    if-ge v10, v4, :L6
  .line 488
    aget-byte v3, v3, v10
    invoke-virtual { v0, v3, v2 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    goto :L6
  :L7
    add-int/lit8 v10, v10, 1
    goto :L5
  :L8
  .line 492
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSizeInBytes()I
    move-result v1
    if-ne v6, v1, :L9
    return-object v0
  :L9
  .line 493
    new-instance v1, Lcom/google/zxing/WriterException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Interleaving error: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " and "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 494
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSizeInBytes()I
    move-result v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " differ."
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw v1
  :L10
  .line 469
    new-instance v0, Lcom/google/zxing/WriterException;
    const-string v1, "Data bytes does not match offset"
    invoke-direct { v0, v1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw v0
  :L11
  .line 439
    new-instance v0, Lcom/google/zxing/WriterException;
    const-string v1, "Number of bits and data bytes does not match"
    invoke-direct { v0, v1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method static isOnlyDoubleByteKanji(Ljava/lang/String;)Z
  .registers 6
  .line 280
    sget-object v0, Lcom/google/zxing/common/StringUtils;->SHIFT_JIS_CHARSET:Ljava/nio/charset/Charset;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
  .line 281
    array-length v0, p0
  .line 282
    rem-int/lit8 v1, v0, 2
    const/4 v2, 0
    if-eqz v1, :L0
    return v2
  :L0
    move v1, v2
  :L1
    if-ge v1, v0, :L5
  .line 286
    aget-byte v3, p0, v1
    and-int/lit16 v3, v3, 255
    const/16 v4, 129
    if-lt v3, v4, :L2
    const/16 v4, 159
    if-le v3, v4, :L3
  :L2
    const/16 v4, 224
    if-lt v3, v4, :L4
    const/16 v4, 235
    if-le v3, v4, :L3
    goto :L4
  :L3
    add-int/lit8 v1, v1, 2
    goto :L1
  :L4
    return v2
  :L5
    const/4 p0, 1
    return p0
.end method

.method private static recommendVersion(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/common/BitArray;)Lcom/google/zxing/qrcode/decoder/Version;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 5
    const/4 v0, 1
  .line 217
    invoke-static { v0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v0
    invoke-static { p1, p2, p3, v0 }, Lcom/google/zxing/qrcode/encoder/Encoder;->calculateBitsNeeded(Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result v0
  .line 218
    invoke-static { v0, p0 }, Lcom/google/zxing/qrcode/encoder/Encoder;->chooseVersion(ILcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v0
  .line 221
    invoke-static { p1, p2, p3, v0 }, Lcom/google/zxing/qrcode/encoder/Encoder;->calculateBitsNeeded(Lcom/google/zxing/qrcode/decoder/Mode;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/Version;)I
    move-result p1
  .line 222
    invoke-static { p1, p0 }, Lcom/google/zxing/qrcode/encoder/Encoder;->chooseVersion(ILcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object p0
    return-object p0
.end method

.method static terminateBits(ILcom/google/zxing/common/BitArray;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 6
    mul-int/lit8 v0, p0, 8
  .line 345
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    if-gt v1, v0, :L9
    const/4 v1, 0
    move v2, v1
  :L0
    const/4 v3, 4
    if-ge v2, v3, :L1
  .line 350
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v3
    if-ge v3, v0, :L1
  .line 351
    invoke-virtual { p1, v1 }, Lcom/google/zxing/common/BitArray;->appendBit(Z)V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 355
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v2
    and-int/lit8 v2, v2, 7
    const/16 v3, 8
    if-lez v2, :L3
  :L2
    if-ge v2, v3, :L3
  .line 358
    invoke-virtual { p1, v1 }, Lcom/google/zxing/common/BitArray;->appendBit(Z)V
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
  .line 362
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSizeInBytes()I
    move-result v2
    sub-int/2addr p0, v2
  :L4
    if-ge v1, p0, :L7
    and-int/lit8 v2, v1, 1
    if-nez v2, :L5
    const/16 v2, 236
    goto :L6
  :L5
    const/16 v2, 17
  :L6
  .line 364
    invoke-virtual { p1, v2, v3 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    add-int/lit8 v1, v1, 1
    goto :L4
  :L7
  .line 366
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p0
    if-ne p0, v0, :L8
    return-void
  :L8
  .line 367
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "Bits size does not equal capacity"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
  :L9
  .line 346
    new-instance p0, Lcom/google/zxing/WriterException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "data bits cannot fit in the QR Code"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " > "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static willFit(ILcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Z
  .registers 4
  .line 330
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/Version;->getTotalCodewords()I
    move-result v0
  .line 332
    invoke-virtual { p1, p2 }, Lcom/google/zxing/qrcode/decoder/Version;->getECBlocksForLevel(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;
    move-result-object p1
  .line 333
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/Version$ECBlocks;->getTotalECCodewords()I
    move-result p1
    sub-int/2addr v0, p1
    add-int/lit8 p0, p0, 7
  .line 336
    div-int/lit8 p0, p0, 8
    if-lt v0, p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method
