.class final Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;
.super Ljava/lang/Object;
.source "PDF417HighLevelEncoder.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;
  }
.end annotation

.field final static synthetic $assertionsDisabled:Z = false

.field private final static BYTE_COMPACTION:I = 1

.field private final static DEFAULT_ENCODING:Ljava/nio/charset/Charset;

.field private final static ECI_CHARSET:I = 927

.field private final static ECI_GENERAL_PURPOSE:I = 926

.field private final static ECI_USER_DEFINED:I = 925

.field private final static LATCH_TO_BYTE:I = 924

.field private final static LATCH_TO_BYTE_PADDED:I = 901

.field private final static LATCH_TO_NUMERIC:I = 902

.field private final static LATCH_TO_TEXT:I = 900

.field private final static MIXED:[B

.field private final static NUMERIC_COMPACTION:I = 2

.field private final static PUNCTUATION:[B

.field private final static SHIFT_TO_BYTE:I = 913

.field private final static SUBMODE_ALPHA:I = 0

.field private final static SUBMODE_LOWER:I = 1

.field private final static SUBMODE_MIXED:I = 2

.field private final static SUBMODE_PUNCTUATION:I = 3

.field private final static TEXT_COMPACTION:I

.field private final static TEXT_MIXED_RAW:[B

.field private final static TEXT_PUNCTUATION_RAW:[B

.method static constructor <clinit>()V
  .registers 6
    const/16 v0, 30
  .line 118
    new-array v1, v0, [B
    fill-array-data v1, :L6
    sput-object v1, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->TEXT_MIXED_RAW:[B
  .line 125
    new-array v0, v0, [B
    fill-array-data v0, :L7
    sput-object v0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->TEXT_PUNCTUATION_RAW:[B
    const/16 v0, 128
  .line 129
    new-array v1, v0, [B
    sput-object v1, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->MIXED:[B
  .line 130
    new-array v0, v0, [B
    sput-object v0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->PUNCTUATION:[B
  .line 132
    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    sput-object v0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->DEFAULT_ENCODING:Ljava/nio/charset/Charset;
    const/4 v0, -1
  .line 139
    invoke-static { v1, v0 }, Ljava/util/Arrays;->fill([BB)V
    const/4 v1, 0
    move v2, v1
  :L0
  .line 140
    sget-object v3, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->TEXT_MIXED_RAW:[B
    array-length v4, v3
    if-ge v2, v4, :L2
  .line 141
    aget-byte v3, v3, v2
    if-lez v3, :L1
  .line 143
    sget-object v4, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->MIXED:[B
    int-to-byte v5, v2
    aput-byte v5, v4, v3
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 146
    sget-object v2, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->PUNCTUATION:[B
    invoke-static { v2, v0 }, Ljava/util/Arrays;->fill([BB)V
  :L3
  .line 147
    sget-object v0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->TEXT_PUNCTUATION_RAW:[B
    array-length v2, v0
    if-ge v1, v2, :L5
  .line 148
    aget-byte v0, v0, v1
    if-lez v0, :L4
  .line 150
    sget-object v2, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->PUNCTUATION:[B
    int-to-byte v3, v1
    aput-byte v3, v2, v0
  :L4
    add-int/lit8 v1, v1, 1
    goto :L3
  :L5
    return-void
  :L6
  .array-data 1
    48t
    49t
    50t
    51t
    52t
    53t
    54t
    55t
    56t
    57t
    38t
    13t
    9t
    44t
    58t
    35t
    45t
    46t
    36t
    47t
    43t
    37t
    42t
    61t
    94t
    0t
    32t
    0t
    0t
    0t
  .end array-data
  :L7
  .array-data 1
    59t
    60t
    62t
    64t
    91t
    92t
    93t
    95t
    96t
    126t
    33t
    13t
    9t
    44t
    58t
    10t
    45t
    46t
    36t
    47t
    34t
    124t
    42t
    40t
    41t
    63t
    123t
    125t
    39t
    0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 134
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static determineConsecutiveBinaryCount(Lcom/google/zxing/common/ECIInput;ILjava/nio/charset/Charset;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 9
    if-nez p2, :L0
    const/4 p2, 0
    goto :L1
  :L0
  .line 631
    invoke-virtual { p2 }, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;
    move-result-object p2
  :L1
  .line 632
    invoke-interface { p0 }, Lcom/google/zxing/common/ECIInput;->length()I
    move-result v0
    move v1, p1
  :L2
    if-ge v1, v0, :L8
    const/4 v2, 0
    move v3, v1
  :L3
    const/16 v4, 13
    if-ge v2, v4, :L4
  .line 638
    invoke-interface { p0, v3 }, Lcom/google/zxing/common/ECIInput;->isECI(I)Z
    move-result v5
    if-nez v5, :L4
    invoke-interface { p0, v3 }, Lcom/google/zxing/common/ECIInput;->charAt(I)C
    move-result v3
    invoke-static { v3 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isDigit(C)Z
    move-result v3
    if-eqz v3, :L4
    add-int/lit8 v2, v2, 1
    add-int v3, v1, v2
    if-lt v3, v0, :L3
  :L4
    if-lt v2, v4, :L5
    sub-int/2addr v1, p1
    return v1
  :L5
    if-eqz p2, :L7
  .line 650
    invoke-interface { p0, v1 }, Lcom/google/zxing/common/ECIInput;->charAt(I)C
    move-result v2
    invoke-virtual { p2, v2 }, Ljava/nio/charset/CharsetEncoder;->canEncode(C)Z
    move-result v2
    if-eqz v2, :L6
    goto :L7
  :L6
  .line 652
    invoke-interface { p0, v1 }, Lcom/google/zxing/common/ECIInput;->charAt(I)C
    move-result p0
  .line 653
    new-instance p1, Lcom/google/zxing/WriterException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "Non-encodable character detected: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, " (Unicode: "
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    const/16 p2, 41
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p1
  :L7
    add-int/lit8 v1, v1, 1
    goto :L2
  :L8
    sub-int/2addr v1, p1
    return v1
.end method

.method private static determineConsecutiveDigitCount(Lcom/google/zxing/common/ECIInput;I)I
  .registers 5
  .line 577
    invoke-interface { p0 }, Lcom/google/zxing/common/ECIInput;->length()I
    move-result v0
    const/4 v1, 0
    if-ge p1, v0, :L1
  :L0
    if-ge p1, v0, :L1
  .line 580
    invoke-interface { p0, p1 }, Lcom/google/zxing/common/ECIInput;->isECI(I)Z
    move-result v2
    if-nez v2, :L1
    invoke-interface { p0, p1 }, Lcom/google/zxing/common/ECIInput;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isDigit(C)Z
    move-result v2
    if-eqz v2, :L1
    add-int/lit8 v1, v1, 1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L1
    return v1
.end method

.method private static determineConsecutiveTextCount(Lcom/google/zxing/common/ECIInput;I)I
  .registers 7
  .line 596
    invoke-interface { p0 }, Lcom/google/zxing/common/ECIInput;->length()I
    move-result v0
    move v1, p1
  :L0
    if-ge v1, v0, :L6
    const/4 v2, 0
  :L1
    const/16 v3, 13
    if-ge v2, v3, :L2
    if-ge v1, v0, :L2
  .line 600
    invoke-interface { p0, v1 }, Lcom/google/zxing/common/ECIInput;->isECI(I)Z
    move-result v4
    if-nez v4, :L2
    invoke-interface { p0, v1 }, Lcom/google/zxing/common/ECIInput;->charAt(I)C
    move-result v4
    invoke-static { v4 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isDigit(C)Z
    move-result v4
    if-eqz v4, :L2
    add-int/lit8 v2, v2, 1
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    if-lt v2, v3, :L3
    sub-int/2addr v1, p1
    sub-int/2addr v1, v2
    return v1
  :L3
    if-lez v2, :L4
    goto :L0
  :L4
  .line 613
    invoke-interface { p0, v1 }, Lcom/google/zxing/common/ECIInput;->isECI(I)Z
    move-result v2
    if-nez v2, :L6
    invoke-interface { p0, v1 }, Lcom/google/zxing/common/ECIInput;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isText(C)Z
    move-result v2
    if-nez v2, :L5
    goto :L6
  :L5
    add-int/lit8 v1, v1, 1
    goto :L0
  :L6
    sub-int/2addr v1, p1
    return v1
.end method

.method private static encodeBinary([BIIILjava/lang/StringBuilder;)V
  .registers 15
    const/4 v0, 1
    if-ne p2, v0, :L0
    if-nez p3, :L0
    const/16 p3, 913
  .line 484
    invoke-virtual { p4, p3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L2
  :L0
  .line 486
    rem-int/lit8 p3, p2, 6
    if-nez p3, :L1
    const/16 p3, 924
  .line 487
    invoke-virtual { p4, p3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L2
  :L1
    const/16 p3, 901
  .line 489
    invoke-virtual { p4, p3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L2
    const/4 p3, 6
    if-lt p2, p3, :L9
    const/4 v0, 5
  .line 496
    new-array v1, v0, [C
    move v2, p1
  :L3
    add-int v3, p1, p2
    sub-int/2addr v3, v2
    if-lt v3, p3, :L10
    const/4 v3, 0
    const-wide/16 v4, 0
    move v6, v3
  :L4
    if-ge v6, p3, :L5
    const/16 v7, 8
    shl-long/2addr v4, v7
    add-int v7, v2, v6
  .line 501
    aget-byte v7, p0, v7
    and-int/lit16 v7, v7, 255
    int-to-long v7, v7
    add-long/2addr v4, v7
    add-int/lit8 v6, v6, 1
    goto :L4
  :L5
    if-ge v3, v0, :L6
    const-wide/16 v6, 900
  .line 504
    rem-long v8, v4, v6
    long-to-int v8, v8
    int-to-char v8, v8
    aput-char v8, v1, v3
  .line 505
    div-long/2addr v4, v6
    add-int/lit8 v3, v3, 1
    goto :L5
  :L6
    const/4 v3, 4
  :L7
    if-ltz v3, :L8
  .line 508
    aget-char v4, v1, v3
    invoke-virtual { p4, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, -1
    goto :L7
  :L8
    add-int/lit8 v2, v2, 6
    goto :L3
  :L9
    move v2, p1
  :L10
    add-int p3, p1, p2
    if-ge v2, p3, :L11
  .line 515
    aget-byte p3, p0, v2
    and-int/lit16 p3, p3, 255
    int-to-char p3, p3
  .line 516
    invoke-virtual { p4, p3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L10
  :L11
    return-void
.end method

.method static encodeHighLevel(Ljava/lang/String;Lcom/google/zxing/pdf417/encoder/Compaction;Ljava/nio/charset/Charset;Z)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 16
  .line 174
    invoke-virtual { p0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L31
    const/4 v0, 0
    if-nez p2, :L2
    if-nez p3, :L2
    move v1, v0
  :L0
  .line 179
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    if-ge v1, v2, :L2
  .line 180
    invoke-virtual { p0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    const/16 v3, 255
    if-gt v2, v3, :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 181
    new-instance p1, Lcom/google/zxing/WriterException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "Non-encodable character detected: "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, " (Unicode: "
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 182
    invoke-virtual { p0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result p0
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p2, "). Consider specifying EncodeHintType.PDF417_AUTO_ECI and/or EncodeTypeHint.CHARACTER_SET."
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 188
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v2, 0
    if-eqz p3, :L3
  .line 192
    new-instance v3, Lcom/google/zxing/common/MinimalECIInput;
    const/4 v4, -1
    invoke-direct { v3, p0, p2, v4 }, Lcom/google/zxing/common/MinimalECIInput;-><init>(Ljava/lang/String;Ljava/nio/charset/Charset;I)V
    goto :L5
  :L3
  .line 194
    new-instance v3, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;
    invoke-direct { v3, p0, v2 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$NoECIInput;-><init>(Ljava/lang/String;Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$1;)V
    if-nez p2, :L4
  .line 196
    sget-object p2, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->DEFAULT_ENCODING:Ljava/nio/charset/Charset;
    goto :L5
  :L4
  .line 197
    sget-object p0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->DEFAULT_ENCODING:Ljava/nio/charset/Charset;
    invoke-virtual { p0, p2 }, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L5
  .line 198
    invoke-static { p2 }, Lcom/google/zxing/common/CharacterSetECI;->getCharacterSetECI(Ljava/nio/charset/Charset;)Lcom/google/zxing/common/CharacterSetECI;
    move-result-object p0
    if-eqz p0, :L5
  .line 200
    invoke-virtual { p0 }, Lcom/google/zxing/common/CharacterSetECI;->getValue()I
    move-result p0
    invoke-static { p0, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodingECI(ILjava/lang/StringBuilder;)V
  :L5
  .line 205
    invoke-interface { v3 }, Lcom/google/zxing/common/ECIInput;->length()I
    move-result p0
  .line 210
    sget-object v4, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder$1;->$SwitchMap$com$google$zxing$pdf417$encoder$Compaction:[I
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/encoder/Compaction;->ordinal()I
    move-result p1
    aget p1, v4, p1
    const/4 v4, 1
    if-eq p1, v4, :L29
    const/4 v5, 2
    if-eq p1, v5, :L27
    const/4 v6, 3
    const/16 v7, 902
    if-eq p1, v6, :L26
    move p1, v0
    move v6, p1
    move v8, v6
  :L6
    if-ge p1, p0, :L30
  :L7
    if-ge p1, p0, :L8
  .line 229
    invoke-interface { v3, p1 }, Lcom/google/zxing/common/ECIInput;->isECI(I)Z
    move-result v9
    if-eqz v9, :L8
  .line 230
    invoke-interface { v3, p1 }, Lcom/google/zxing/common/ECIInput;->getECIValue(I)I
    move-result v9
    invoke-static { v9, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodingECI(ILjava/lang/StringBuilder;)V
    add-int/lit8 p1, p1, 1
    goto :L7
  :L8
    if-lt p1, p0, :L9
    goto/16 :L30
  :L9
  .line 236
    invoke-static { v3, p1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->determineConsecutiveDigitCount(Lcom/google/zxing/common/ECIInput;I)I
    move-result v9
    const/16 v10, 13
    if-lt v9, v10, :L10
  .line 238
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 241
    invoke-static { v3, p1, v9, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeNumeric(Lcom/google/zxing/common/ECIInput;IILjava/lang/StringBuilder;)V
    add-int/2addr p1, v9
    move v6, v0
    move v8, v5
    goto :L6
  :L10
  .line 244
    invoke-static { v3, p1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->determineConsecutiveTextCount(Lcom/google/zxing/common/ECIInput;I)I
    move-result v10
    const/4 v11, 5
    if-ge v10, v11, :L24
    if-ne v9, p0, :L11
    goto :L24
  :L11
    if-eqz p3, :L12
    move-object v9, v2
    goto :L13
  :L12
    move-object v9, p2
  :L13
  .line 254
    invoke-static { v3, p1, v9 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->determineConsecutiveBinaryCount(Lcom/google/zxing/common/ECIInput;ILjava/nio/charset/Charset;)I
    move-result v9
    if-nez v9, :L14
    move v9, v4
  :L14
    if-eqz p3, :L15
    move-object v10, v2
    goto :L16
  :L15
    add-int v10, p1, v9
  .line 258
    invoke-interface { v3, p1, v10 }, Lcom/google/zxing/common/ECIInput;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object v10
    invoke-virtual { v10 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v10
    invoke-virtual { v10, p2 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v10
  :L16
    if-nez v10, :L17
    if-eq v9, v4, :L18
  :L17
    if-eqz v10, :L20
  .line 259
    array-length v11, v10
    if-ne v11, v4, :L20
  :L18
    if-nez v8, :L20
    if-eqz p3, :L19
  .line 263
    invoke-static { v3, p1, v4, v0, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeMultiECIBinary(Lcom/google/zxing/common/ECIInput;IIILjava/lang/StringBuilder;)V
    goto :L23
  :L19
  .line 265
    invoke-static { v10, v0, v4, v0, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeBinary([BIIILjava/lang/StringBuilder;)V
    goto :L23
  :L20
    if-eqz p3, :L21
    add-int v6, p1, v9
  .line 270
    invoke-static { v3, p1, v6, v8, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeMultiECIBinary(Lcom/google/zxing/common/ECIInput;IIILjava/lang/StringBuilder;)V
    goto :L22
  :L21
  .line 272
    array-length v6, v10
    invoke-static { v10, v0, v6, v8, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeBinary([BIIILjava/lang/StringBuilder;)V
  :L22
    move v6, v0
    move v8, v4
  :L23
    add-int/2addr p1, v9
    goto :L6
  :L24
    if-eqz v8, :L25
    const/16 v6, 900
  .line 247
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move v6, v0
    move v8, v6
  :L25
  .line 251
    invoke-static { v3, p1, v10, v1, v6 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeText(Lcom/google/zxing/common/ECIInput;IILjava/lang/StringBuilder;I)I
    move-result v6
    add-int/2addr p1, v10
    goto/16 :L6
  :L26
  .line 223
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 224
    invoke-static { v3, v0, p0, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeNumeric(Lcom/google/zxing/common/ECIInput;IILjava/lang/StringBuilder;)V
    goto :L30
  :L27
    if-eqz p3, :L28
  .line 216
    invoke-interface { v3 }, Lcom/google/zxing/common/ECIInput;->length()I
    move-result p0
    invoke-static { v3, v0, p0, v0, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeMultiECIBinary(Lcom/google/zxing/common/ECIInput;IIILjava/lang/StringBuilder;)V
    goto :L30
  :L28
  .line 218
    invoke-virtual { v3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
  .line 219
    array-length p1, p0
    invoke-static { p0, v0, p1, v4, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeBinary([BIIILjava/lang/StringBuilder;)V
    goto :L30
  :L29
  .line 212
    invoke-static { v3, v0, p0, v1, v0 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeText(Lcom/google/zxing/common/ECIInput;IILjava/lang/StringBuilder;I)I
  :L30
  .line 284
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L31
  .line 175
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "Empty message not allowed"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static encodeMultiECIBinary(Lcom/google/zxing/common/ECIInput;IIILjava/lang/StringBuilder;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 10
    add-int/2addr p2, p1
  .line 431
    invoke-interface { p0 }, Lcom/google/zxing/common/ECIInput;->length()I
    move-result v0
    invoke-static { p2, v0 }, Ljava/lang/Math;->min(II)I
    move-result p2
    move v0, p1
  :L0
    if-ge v0, p2, :L1
  .line 435
    invoke-interface { p0, v0 }, Lcom/google/zxing/common/ECIInput;->isECI(I)Z
    move-result v1
    if-eqz v1, :L1
  .line 436
    invoke-interface { p0, v0 }, Lcom/google/zxing/common/ECIInput;->getECIValue(I)I
    move-result v1
    invoke-static { v1, p4 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodingECI(ILjava/lang/StringBuilder;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    move v1, v0
  :L2
    if-ge v1, p2, :L3
  .line 441
    invoke-interface { p0, v1 }, Lcom/google/zxing/common/ECIInput;->isECI(I)Z
    move-result v2
    if-nez v2, :L3
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
    sub-int v2, v1, v0
    if-gtz v2, :L4
    return-void
  :L4
  .line 451
    invoke-static { p0, v0, v1 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->subBytes(Lcom/google/zxing/common/ECIInput;II)[B
    move-result-object v3
    if-ne v0, p1, :L5
    move v0, p3
    goto :L6
  :L5
    const/4 v0, 1
  :L6
    const/4 v4, 0
    invoke-static { v3, v4, v2, v0, p4 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeBinary([BIIILjava/lang/StringBuilder;)V
    move v0, v1
    goto :L0
.end method

.method private static encodeNumeric(Lcom/google/zxing/common/ECIInput;IILjava/lang/StringBuilder;)V
  .registers 13
  .line 522
    new-instance v0, Ljava/lang/StringBuilder;
    div-int/lit8 v1, p2, 3
    add-int/lit8 v1, v1, 1
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    const-wide/16 v1, 900
  .line 523
    invoke-static { v1, v2 }, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;
    move-result-object v1
    const-wide/16 v2, 0
  .line 524
    invoke-static { v2, v3 }, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;
    move-result-object v2
    const/4 v3, 0
    move v4, v3
  :L0
    if-ge v4, p2, :L4
  .line 526
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->setLength(I)V
    const/16 v5, 44
    sub-int v6, p2, v4
  .line 527
    invoke-static { v5, v6 }, Ljava/lang/Math;->min(II)I
    move-result v5
  .line 528
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "1"
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    add-int v7, p1, v4
    add-int v8, v7, v5
    invoke-interface { p0, v7, v8 }, Lcom/google/zxing/common/ECIInput;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object v7
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
  .line 529
    new-instance v7, Ljava/math/BigInteger;
    invoke-direct { v7, v6 }, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V
  :L1
  .line 531
    invoke-virtual { v7, v1 }, Ljava/math/BigInteger;->mod(Ljava/math/BigInteger;)Ljava/math/BigInteger;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/math/BigInteger;->intValue()I
    move-result v6
    int-to-char v6, v6
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 532
    invoke-virtual { v7, v1 }, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;
    move-result-object v7
  .line 533
    invoke-virtual { v7, v2 }, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L1
  .line 536
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v6
    add-int/lit8 v6, v6, -1
  :L2
    if-ltz v6, :L3
  .line 537
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v7
    invoke-virtual { p3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v6, v6, -1
    goto :L2
  :L3
    add-int/2addr v4, v5
    goto :L0
  :L4
    return-void
.end method

.method private static encodeText(Lcom/google/zxing/common/ECIInput;IILjava/lang/StringBuilder;I)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 21
    move-object/from16 v0, p0
    move/from16 v1, p2
    move-object/from16 v2, p3
  .line 303
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v4, 0
    move/from16 v5, p4
    move v6, v4
  :L0
    add-int v7, p1, v6
  .line 307
    invoke-interface { v0, v7 }, Lcom/google/zxing/common/ECIInput;->isECI(I)Z
    move-result v8
    if-eqz v8, :L1
  .line 308
    invoke-interface { v0, v7 }, Lcom/google/zxing/common/ECIInput;->getECIValue(I)I
    move-result v7
    invoke-static { v7, v2 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodingECI(ILjava/lang/StringBuilder;)V
    add-int/lit8 v6, v6, 1
    goto :L0
  :L1
  .line 311
    invoke-interface { v0, v7 }, Lcom/google/zxing/common/ECIInput;->charAt(I)C
    move-result v8
    const/16 v9, 26
    const/16 v10, 32
    const/16 v11, 28
    const/16 v12, 27
    const/16 v13, 29
    const/4 v14, 2
    const/4 v15, 1
    if-eqz v5, :L14
    if-eq v5, v15, :L9
    if-eq v5, v14, :L4
  .line 386
    invoke-static { v8 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isPunctuation(C)Z
    move-result v7
    if-eqz v7, :L2
  .line 387
    sget-object v7, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->PUNCTUATION:[B
    aget-byte v7, v7, v8
    int-to-char v7, v7
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L21
  :L2
  .line 390
    invoke-virtual { v3, v13 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L3
    move v5, v4
    goto :L0
  :L4
  .line 361
    invoke-static { v8 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isMixed(C)Z
    move-result v9
    if-eqz v9, :L5
  .line 362
    sget-object v7, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->MIXED:[B
    aget-byte v7, v7, v8
    int-to-char v7, v7
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L21
  :L5
  .line 364
    invoke-static { v8 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isAlphaUpper(C)Z
    move-result v9
    if-eqz v9, :L6
  .line 366
    invoke-virtual { v3, v11 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L3
  :L6
  .line 368
    invoke-static { v8 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isAlphaLower(C)Z
    move-result v9
    if-eqz v9, :L7
  .line 370
    invoke-virtual { v3, v12 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L17
  :L7
    add-int/lit8 v7, v7, 1
    if-ge v7, v1, :L8
  .line 374
    invoke-interface { v0, v7 }, Lcom/google/zxing/common/ECIInput;->isECI(I)Z
    move-result v9
    if-nez v9, :L8
  .line 375
    invoke-interface { v0, v7 }, Lcom/google/zxing/common/ECIInput;->charAt(I)C
    move-result v7
    invoke-static { v7 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isPunctuation(C)Z
    move-result v7
    if-eqz v7, :L8
    const/16 v5, 25
  .line 377
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    const/4 v5, 3
    goto :L0
  :L8
  .line 380
    invoke-virtual { v3, v13 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 381
    sget-object v7, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->PUNCTUATION:[B
    aget-byte v7, v7, v8
    int-to-char v7, v7
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L21
  :L9
  .line 337
    invoke-static { v8 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isAlphaLower(C)Z
    move-result v7
    if-eqz v7, :L11
    if-ne v8, v10, :L10
  .line 339
    invoke-virtual { v3, v9 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L21
  :L10
    add-int/lit8 v8, v8, -97
    int-to-char v7, v8
  .line 341
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L21
  :L11
  .line 344
    invoke-static { v8 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isAlphaUpper(C)Z
    move-result v7
    if-eqz v7, :L12
  .line 345
    invoke-virtual { v3, v12 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v8, v8, -65
    int-to-char v7, v8
  .line 346
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L21
  :L12
  .line 349
    invoke-static { v8 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isMixed(C)Z
    move-result v7
    if-eqz v7, :L13
  .line 351
    invoke-virtual { v3, v11 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L19
  :L13
  .line 354
    invoke-virtual { v3, v13 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 355
    sget-object v7, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->PUNCTUATION:[B
    aget-byte v7, v7, v8
    int-to-char v7, v7
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L21
  :L14
  .line 314
    invoke-static { v8 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isAlphaUpper(C)Z
    move-result v7
    if-eqz v7, :L16
    if-ne v8, v10, :L15
  .line 316
    invoke-virtual { v3, v9 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L21
  :L15
    add-int/lit8 v8, v8, -65
    int-to-char v7, v8
  .line 318
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L21
  :L16
  .line 321
    invoke-static { v8 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isAlphaLower(C)Z
    move-result v7
    if-eqz v7, :L18
  .line 323
    invoke-virtual { v3, v12 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L17
    move v5, v15
    goto/16 :L0
  :L18
  .line 325
    invoke-static { v8 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->isMixed(C)Z
    move-result v7
    if-eqz v7, :L20
  .line 327
    invoke-virtual { v3, v11 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L19
    move v5, v14
    goto/16 :L0
  :L20
  .line 330
    invoke-virtual { v3, v13 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 331
    sget-object v7, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->PUNCTUATION:[B
    aget-byte v7, v7, v8
    int-to-char v7, v7
    invoke-virtual { v3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L21
    add-int/lit8 v6, v6, 1
    if-lt v6, v1, :L0
  .line 401
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    move v1, v4
  :L22
    if-ge v4, v0, :L25
  .line 403
    rem-int/lit8 v6, v4, 2
    if-eqz v6, :L23
    mul-int/lit8 v1, v1, 30
  .line 405
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v6
    add-int/2addr v1, v6
    int-to-char v1, v1
  .line 406
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L24
  :L23
  .line 408
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v1
  :L24
    add-int/lit8 v4, v4, 1
    goto :L22
  :L25
  .line 411
    rem-int/2addr v0, v14
    if-eqz v0, :L26
    mul-int/lit8 v1, v1, 30
    add-int/2addr v1, v13
    int-to-char v0, v1
  .line 412
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L26
    return v5
.end method

.method private static encodingECI(ILjava/lang/StringBuilder;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 4
    const/16 v0, 900
    if-ltz p0, :L0
    if-ge p0, v0, :L0
    const/16 v0, 927
  .line 662
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    int-to-char p0, p0
  .line 663
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L2
  :L0
    const v1, 810900
    if-ge p0, v1, :L1
    const/16 v1, 926
  .line 665
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 666
    div-int/lit16 v1, p0, 900
    add-int/lit8 v1, v1, -1
    int-to-char v1, v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 667
    rem-int/2addr p0, v0
    int-to-char p0, p0
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L2
  :L1
    const v0, 811800
    if-ge p0, v0, :L3
    const/16 v0, 925
  .line 669
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    sub-int/2addr v1, p0
    int-to-char p0, v1
  .line 670
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L2
    return-void
  :L3
  .line 672
    new-instance p1, Lcom/google/zxing/WriterException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "ECI number not in valid range from 0..811799, but was "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private static isAlphaLower(C)Z
  .registers 2
    const/16 v0, 32
    if-eq p0, v0, :L1
    const/16 v0, 97
    if-lt p0, v0, :L0
    const/16 v0, 122
    if-gt p0, v0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method private static isAlphaUpper(C)Z
  .registers 2
    const/16 v0, 32
    if-eq p0, v0, :L1
    const/16 v0, 65
    if-lt p0, v0, :L0
    const/16 v0, 90
    if-gt p0, v0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method private static isDigit(C)Z
  .registers 2
    const/16 v0, 48
    if-lt p0, v0, :L0
    const/16 v0, 57
    if-gt p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private static isMixed(C)Z
  .registers 2
  .line 557
    sget-object v0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->MIXED:[B
    aget-byte p0, v0, p0
    const/4 v0, -1
    if-eq p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private static isPunctuation(C)Z
  .registers 2
  .line 561
    sget-object v0, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->PUNCTUATION:[B
    aget-byte p0, v0, p0
    const/4 v0, -1
    if-eq p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private static isText(C)Z
  .registers 2
    const/16 v0, 9
    if-eq p0, v0, :L1
    const/16 v0, 10
    if-eq p0, v0, :L1
    const/16 v0, 13
    if-eq p0, v0, :L1
    const/16 v0, 32
    if-lt p0, v0, :L0
    const/16 v0, 126
    if-gt p0, v0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method static subBytes(Lcom/google/zxing/common/ECIInput;II)[B
  .registers 7
    sub-int v0, p2, p1
  .line 460
    new-array v0, v0, [B
    move v1, p1
  :L0
    if-ge v1, p2, :L1
    sub-int v2, v1, p1
  .line 462
    invoke-interface { p0, v1 }, Lcom/google/zxing/common/ECIInput;->charAt(I)C
    move-result v3
    and-int/lit16 v3, v3, 255
    int-to-byte v3, v3
    aput-byte v3, v0, v2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-object v0
.end method
