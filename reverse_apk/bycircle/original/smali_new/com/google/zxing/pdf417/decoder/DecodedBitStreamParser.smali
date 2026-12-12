.class final Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;
.super Ljava/lang/Object;
.source "DecodedBitStreamParser.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  }
.end annotation

.field private final static AL:I = 28

.field private final static AS:I = 27

.field private final static BEGIN_MACRO_PDF417_CONTROL_BLOCK:I = 928

.field private final static BEGIN_MACRO_PDF417_OPTIONAL_FIELD:I = 923

.field private final static BYTE_COMPACTION_MODE_LATCH:I = 901

.field private final static BYTE_COMPACTION_MODE_LATCH_6:I = 924

.field private final static ECI_CHARSET:I = 927

.field private final static ECI_GENERAL_PURPOSE:I = 926

.field private final static ECI_USER_DEFINED:I = 925

.field private final static EXP900:[Ljava/math/BigInteger;

.field private final static LL:I = 27

.field private final static MACRO_PDF417_OPTIONAL_FIELD_ADDRESSEE:I = 4

.field private final static MACRO_PDF417_OPTIONAL_FIELD_CHECKSUM:I = 6

.field private final static MACRO_PDF417_OPTIONAL_FIELD_FILE_NAME:I = 0

.field private final static MACRO_PDF417_OPTIONAL_FIELD_FILE_SIZE:I = 5

.field private final static MACRO_PDF417_OPTIONAL_FIELD_SEGMENT_COUNT:I = 1

.field private final static MACRO_PDF417_OPTIONAL_FIELD_SENDER:I = 3

.field private final static MACRO_PDF417_OPTIONAL_FIELD_TIME_STAMP:I = 2

.field private final static MACRO_PDF417_TERMINATOR:I = 922

.field private final static MAX_NUMERIC_CODEWORDS:I = 15

.field private final static MIXED_CHARS:[C

.field private final static ML:I = 28

.field private final static MODE_SHIFT_TO_BYTE_COMPACTION_MODE:I = 913

.field private final static NUMBER_OF_SEQUENCE_CODEWORDS:I = 2

.field private final static NUMERIC_COMPACTION_MODE_LATCH:I = 902

.field private final static PAL:I = 29

.field private final static PL:I = 25

.field private final static PS:I = 29

.field private final static PUNCT_CHARS:[C

.field private final static TEXT_COMPACTION_MODE_LATCH:I = 900

.method static constructor <clinit>()V
  .registers 4
  .line 73
    const-string v0, ";<>@[\\]_`~!\r\t,:\n-.$/\"|*()?{}'"
  .line 74
    invoke-virtual { v0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v0
    sput-object v0, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->PUNCT_CHARS:[C
  .line 76
    const-string v0, "0123456789&\r\t,:#-.$/+%*=^"
  .line 77
    invoke-virtual { v0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v0
    sput-object v0, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->MIXED_CHARS:[C
    const/16 v0, 16
  .line 86
    new-array v0, v0, [Ljava/math/BigInteger;
    sput-object v0, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->EXP900:[Ljava/math/BigInteger;
    const/4 v1, 0
  .line 87
    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;
    aput-object v2, v0, v1
    const-wide/16 v1, 900
  .line 88
    invoke-static { v1, v2 }, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;
    move-result-object v1
    const/4 v2, 1
  .line 89
    aput-object v1, v0, v2
    const/4 v0, 2
  :L0
  .line 90
    sget-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->EXP900:[Ljava/math/BigInteger;
    array-length v3, v2
    if-ge v0, v3, :L1
    add-int/lit8 v3, v0, -1
  .line 91
    aget-object v3, v2, v3
    invoke-virtual { v3, v1 }, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;
    move-result-object v3
    aput-object v3, v2, v0
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 97
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static byteCompaction(I[IILcom/google/zxing/common/ECIStringBuilder;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 15
    const/4 v0, 0
    move v1, v0
  :L0
  .line 572
    aget v2, p1, v0
    if-ge p2, v2, :L15
    if-nez v1, :L15
  :L1
  .line 574
    aget v2, p1, v0
    const/16 v3, 927
    if-ge p2, v2, :L2
    aget v4, p1, p2
    if-ne v4, v3, :L2
    add-int/lit8 v2, p2, 1
  .line 575
    aget v2, p1, v2
    invoke-virtual { p3, v2 }, Lcom/google/zxing/common/ECIStringBuilder;->appendECI(I)V
    add-int/lit8 p2, p2, 2
    goto :L1
  :L2
    const/4 v4, 1
    if-ge p2, v2, :L14
  .line 579
    aget v2, p1, p2
    const/16 v5, 900
    if-lt v2, v5, :L3
    goto/16 :L14
  :L3
    const-wide/16 v6, 0
    move v2, v0
  :L4
    const-wide/16 v8, 900
    mul-long/2addr v6, v8
    add-int/lit8 v8, p2, 1
  .line 586
    aget p2, p1, p2
    int-to-long v9, p2
    add-long/2addr v6, v9
    add-int/2addr v2, v4
    const/4 p2, 5
    if-ge v2, p2, :L6
  .line 588
    aget v9, p1, v0
    if-ge v8, v9, :L6
    aget v9, p1, v8
    if-lt v9, v5, :L5
    goto :L6
  :L5
    move p2, v8
    goto :L4
  :L6
    if-ne v2, p2, :L9
    const/16 p2, 924
    if-eq p0, p2, :L7
  .line 591
    aget p2, p1, v0
    if-ge v8, p2, :L9
    aget p2, p1, v8
    if-ge p2, v5, :L9
  :L7
    move p2, v0
  :L8
    const/4 v2, 6
    if-ge p2, v2, :L13
    rsub-int/lit8 v2, p2, 5
    mul-int/lit8 v2, v2, 8
    shr-long v2, v6, v2
    long-to-int v2, v2
    int-to-byte v2, v2
  .line 595
    invoke-virtual { p3, v2 }, Lcom/google/zxing/common/ECIStringBuilder;->append(B)V
    add-int/lit8 p2, p2, 1
    goto :L8
  :L9
    sub-int/2addr v8, v2
  :L10
  .line 599
    aget p2, p1, v0
    if-ge v8, p2, :L13
    if-nez v1, :L13
    add-int/lit8 p2, v8, 1
  .line 600
    aget v2, p1, v8
    if-ge v2, v5, :L11
    int-to-byte v2, v2
  .line 602
    invoke-virtual { p3, v2 }, Lcom/google/zxing/common/ECIStringBuilder;->append(B)V
    move v8, p2
    goto :L10
  :L11
    if-ne v2, v3, :L12
    add-int/lit8 v8, v8, 2
  .line 604
    aget p2, p1, p2
    invoke-virtual { p3, p2 }, Lcom/google/zxing/common/ECIStringBuilder;->appendECI(I)V
    goto :L10
  :L12
    move v1, v4
    goto :L10
  :L13
    move p2, v8
    goto/16 :L0
  :L14
    move v1, v4
    goto/16 :L0
  :L15
    return p2
.end method

.method static decode([ILjava/lang/String;)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 8
  .line 101
    new-instance v0, Lcom/google/zxing/common/ECIStringBuilder;
    array-length v1, p0
    mul-int/lit8 v1, v1, 2
    invoke-direct { v0, v1 }, Lcom/google/zxing/common/ECIStringBuilder;-><init>(I)V
    const/4 v1, 1
  .line 102
    invoke-static { p0, v1, v0 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->textCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result v1
  .line 103
    new-instance v2, Lcom/google/zxing/pdf417/PDF417ResultMetadata;
    invoke-direct { v2 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;-><init>()V
  :L0
    const/4 v3, 0
  .line 104
    aget v3, p0, v3
    if-ge v1, v3, :L10
    add-int/lit8 v3, v1, 1
  .line 105
    aget v4, p0, v1
    const/16 v5, 913
    if-eq v4, v5, :L9
    packed-switch v4, :L13
    packed-switch v4, :L14
  .line 143
    invoke-static { p0, v1, v0 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->textCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result v1
    goto :L0
  :L1
  .line 132
    invoke-static { p0, v3, v2 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->decodeMacroBlock([IILcom/google/zxing/pdf417/PDF417ResultMetadata;)I
    move-result v1
    goto :L0
  :L2
    add-int/lit8 v1, v1, 2
  .line 121
    aget v3, p0, v3
    invoke-virtual { v0, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->appendECI(I)V
    goto :L0
  :L3
    add-int/lit8 v1, v1, 3
    goto :L0
  :L4
    add-int/lit8 v1, v1, 2
    goto :L0
  :L5
  .line 137
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L6
  .line 118
    invoke-static { p0, v3, v0 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->numericCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result v1
    goto :L0
  :L7
  .line 112
    invoke-static { v4, p0, v3, v0 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->byteCompaction(I[IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result v1
    goto :L0
  :L8
  .line 108
    invoke-static { p0, v3, v0 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->textCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result v1
    goto :L0
  :L9
    add-int/lit8 v1, v1, 2
  .line 115
    aget v3, p0, v3
    int-to-char v3, v3
    invoke-virtual { v0, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L0
  :L10
  .line 147
    invoke-virtual { v0 }, Lcom/google/zxing/common/ECIStringBuilder;->isEmpty()Z
    move-result p0
    if-eqz p0, :L12
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->getFileId()Ljava/lang/String;
    move-result-object p0
    if-eqz p0, :L11
    goto :L12
  :L11
  .line 148
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L12
  .line 150
    new-instance p0, Lcom/google/zxing/common/DecoderResult;
    invoke-virtual { v0 }, Lcom/google/zxing/common/ECIStringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
    invoke-direct { p0, v1, v0, v1, p1 }, Lcom/google/zxing/common/DecoderResult;-><init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;)V
  .line 151
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/DecoderResult;->setOther(Ljava/lang/Object;)V
    return-object p0
  :L13
  .packed-switch 900
    :L8
    :L7
    :L6
  .end packed-switch
  :L14
  .packed-switch 922
    :L5
    :L5
    :L7
    :L4
    :L3
    :L2
    :L1
  .end packed-switch
.end method

.method private static decodeBase900toBase10([II)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 8
  .line 708
    sget-object v0, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;
    const/4 v1, 0
    move v2, v1
  :L0
    const/4 v3, 1
    if-ge v2, p1, :L1
  .line 710
    sget-object v4, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->EXP900:[Ljava/math/BigInteger;
    sub-int v5, p1, v2
    sub-int/2addr v5, v3
    aget-object v3, v4, v5
    aget v4, p0, v2
    int-to-long v4, v4
    invoke-static { v4, v5 }, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;
    move-result-object v4
    invoke-virtual { v3, v4 }, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;
    move-result-object v0
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 712
    invoke-virtual { v0 }, Ljava/math/BigInteger;->toString()Ljava/lang/String;
    move-result-object p0
  .line 713
    invoke-virtual { p0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result p1
    const/16 v0, 49
    if-ne p1, v0, :L2
  .line 716
    invoke-virtual { p0, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .line 714
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method static decodeMacroBlock([IILcom/google/zxing/pdf417/PDF417ResultMetadata;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L2 .. :L3 } :L33
  .catch Ljava/lang/NumberFormatException; { :L9 .. :L10 } :L11
  .catch Ljava/lang/NumberFormatException; { :L13 .. :L14 } :L15
  .catch Ljava/lang/NumberFormatException; { :L19 .. :L20 } :L21
  .catch Ljava/lang/NumberFormatException; { :L23 .. :L24 } :L25
  .registers 10
    add-int/lit8 v0, p1, 2
    const/4 v1, 0
  .line 158
    aget v2, p0, v1
    if-gt v0, v2, :L34
    const/4 v0, 2
  .line 162
    new-array v2, v0, [I
    move v3, v1
  :L0
    if-ge v3, v0, :L1
  .line 164
    aget v4, p0, p1
    aput v4, v2, v3
    add-int/lit8 v3, v3, 1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L1
  .line 166
    invoke-static { v2, v0 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->decodeBase900toBase10([II)Ljava/lang/String;
    move-result-object v0
  .line 167
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :L2
  .line 168
    invoke-virtual { p2, v1 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setSegmentIndex(I)V
    goto :L3
  :L2
  .line 171
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p2, v0 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setSegmentIndex(I)V
  :L3
  .line 181
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  :L4
  .line 182
    aget v2, p0, v1
    const/16 v3, 922
    const/16 v4, 923
    if-ge p1, v2, :L5
    array-length v2, p0
    if-ge p1, v2, :L5
    aget v2, p0, p1
    if-eq v2, v3, :L5
    if-eq v2, v4, :L5
  .line 186
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v2 }, [Ljava/lang/Object;
    move-result-object v2
    const-string v3, "%03d"
    invoke-static { v3, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 p1, p1, 1
    goto :L4
  :L5
  .line 189
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-eqz v2, :L32
  .line 193
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setFileId(Ljava/lang/String;)V
  .line 196
    aget v0, p0, p1
    const/4 v2, -1
    if-ne v0, v4, :L6
    add-int/lit8 v0, p1, 1
    goto :L7
  :L6
    move v0, v2
  :L7
  .line 200
    aget v5, p0, v1
    if-ge p1, v5, :L29
  .line 201
    aget v5, p0, p1
    if-eq v5, v3, :L28
    if-ne v5, v4, :L27
    add-int/lit8 v5, p1, 1
  .line 204
    aget v5, p0, v5
    packed-switch v5, :L35
  .line 257
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L8
  .line 239
    new-instance v5, Lcom/google/zxing/common/ECIStringBuilder;
    invoke-direct { v5 }, Lcom/google/zxing/common/ECIStringBuilder;-><init>()V
    add-int/lit8 p1, p1, 2
  .line 240
    invoke-static { p0, p1, v5 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->numericCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result p1
  :L9
  .line 242
    invoke-virtual { v5 }, Lcom/google/zxing/common/ECIStringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v5
    invoke-virtual { p2, v5 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setChecksum(I)V
  :L10
    goto :L7
  :L11
  .line 244
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L12
  .line 248
    new-instance v5, Lcom/google/zxing/common/ECIStringBuilder;
    invoke-direct { v5 }, Lcom/google/zxing/common/ECIStringBuilder;-><init>()V
    add-int/lit8 p1, p1, 2
  .line 249
    invoke-static { p0, p1, v5 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->numericCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result p1
  :L13
  .line 251
    invoke-virtual { v5 }, Lcom/google/zxing/common/ECIStringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v5
    invoke-virtual { p2, v5, v6 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setFileSize(J)V
  :L14
    goto :L7
  :L15
  .line 253
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L16
  .line 216
    new-instance v5, Lcom/google/zxing/common/ECIStringBuilder;
    invoke-direct { v5 }, Lcom/google/zxing/common/ECIStringBuilder;-><init>()V
    add-int/lit8 p1, p1, 2
  .line 217
    invoke-static { p0, p1, v5 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->textCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result p1
  .line 218
    invoke-virtual { v5 }, Lcom/google/zxing/common/ECIStringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { p2, v5 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setAddressee(Ljava/lang/String;)V
    goto :L7
  :L17
  .line 211
    new-instance v5, Lcom/google/zxing/common/ECIStringBuilder;
    invoke-direct { v5 }, Lcom/google/zxing/common/ECIStringBuilder;-><init>()V
    add-int/lit8 p1, p1, 2
  .line 212
    invoke-static { p0, p1, v5 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->textCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result p1
  .line 213
    invoke-virtual { v5 }, Lcom/google/zxing/common/ECIStringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { p2, v5 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setSender(Ljava/lang/String;)V
    goto :L7
  :L18
  .line 230
    new-instance v5, Lcom/google/zxing/common/ECIStringBuilder;
    invoke-direct { v5 }, Lcom/google/zxing/common/ECIStringBuilder;-><init>()V
    add-int/lit8 p1, p1, 2
  .line 231
    invoke-static { p0, p1, v5 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->numericCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result p1
  :L19
  .line 233
    invoke-virtual { v5 }, Lcom/google/zxing/common/ECIStringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v5
    invoke-virtual { p2, v5, v6 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setTimestamp(J)V
  :L20
    goto/16 :L7
  :L21
  .line 235
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L22
  .line 221
    new-instance v5, Lcom/google/zxing/common/ECIStringBuilder;
    invoke-direct { v5 }, Lcom/google/zxing/common/ECIStringBuilder;-><init>()V
    add-int/lit8 p1, p1, 2
  .line 222
    invoke-static { p0, p1, v5 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->numericCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result p1
  :L23
  .line 224
    invoke-virtual { v5 }, Lcom/google/zxing/common/ECIStringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v5 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v5
    invoke-virtual { p2, v5 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setSegmentCount(I)V
  :L24
    goto/16 :L7
  :L25
  .line 226
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L26
  .line 206
    new-instance v5, Lcom/google/zxing/common/ECIStringBuilder;
    invoke-direct { v5 }, Lcom/google/zxing/common/ECIStringBuilder;-><init>()V
    add-int/lit8 p1, p1, 2
  .line 207
    invoke-static { p0, p1, v5 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->textCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
    move-result p1
  .line 208
    invoke-virtual { v5 }, Lcom/google/zxing/common/ECIStringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { p2, v5 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setFileName(Ljava/lang/String;)V
    goto/16 :L7
  :L27
  .line 265
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L28
    add-int/lit8 p1, p1, 1
    const/4 v5, 1
  .line 262
    invoke-virtual { p2, v5 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setLastSegment(Z)V
    goto/16 :L7
  :L29
    if-eq v0, v2, :L31
    sub-int v1, p1, v0
  .line 272
    invoke-virtual { p2 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->isLastSegment()Z
    move-result v2
    if-eqz v2, :L30
    add-int/lit8 v1, v1, -1
  :L30
    if-lez v1, :L31
    add-int/2addr v1, v0
  .line 277
    invoke-static { p0, v0, v1 }, Ljava/util/Arrays;->copyOfRange([III)[I
    move-result-object p0
    invoke-virtual { p2, p0 }, Lcom/google/zxing/pdf417/PDF417ResultMetadata;->setOptionalData([I)V
  :L31
    return p1
  :L32
  .line 191
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L33
  .line 174
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L34
  .line 160
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L35
  .packed-switch 0
    :L26
    :L22
    :L18
    :L17
    :L16
    :L12
    :L8
  .end packed-switch
.end method

.method private static decodeTextCompaction([I[IILcom/google/zxing/common/ECIStringBuilder;Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;)Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  .registers 20
    move-object/from16 v0, p3
    const/4 v1, 0
    move/from16 v5, p2
    move-object/from16 v2, p4
    move-object v3, v2
    move-object v4, v3
    move v6, v1
  :L0
    if-ge v6, v5, :L45
  .line 386
    aget v7, p0, v6
  .line 388
    sget-object v8, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$1;->$SwitchMap$com$google$zxing$pdf417$decoder$DecodedBitStreamParser$Mode:[I
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ordinal()I
    move-result v9
    aget v8, v8, v9
    const/16 v9, 32
    const/16 v10, 29
    const/16 v11, 26
    const/16 v12, 913
    const/16 v13, 900
    packed-switch v8, :L46
  :L1
    move-object v7, v4
    move-object v4, v3
    move v3, v1
    goto/16 :L43
  :L2
    if-ge v7, v10, :L3
  .line 530
    sget-object v3, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->PUNCT_CHARS:[C
    aget-char v3, v3, v7
    goto :L8
  :L3
    if-eq v7, v10, :L6
    if-eq v7, v13, :L6
    if-eq v7, v12, :L4
    goto :L5
  :L4
  .line 540
    aget v3, p1, v6
    int-to-char v3, v3
    invoke-virtual { v0, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L5
    move v3, v1
    goto :L8
  :L6
  .line 535
    sget-object v3, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ALPHA:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    goto :L1
  :L7
    if-ge v7, v11, :L9
    add-int/lit8 v7, v7, 65
    int-to-char v3, v7
  :L8
    move-object v7, v4
    goto/16 :L43
  :L9
    if-eq v7, v11, :L10
    if-eq v7, v13, :L11
    move v9, v1
  :L10
    move-object v3, v4
    goto/16 :L42
  :L11
  .line 520
    sget-object v3, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ALPHA:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    goto/16 :L40
  :L12
    if-ge v7, v10, :L13
  .line 494
    sget-object v8, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->PUNCT_CHARS:[C
    aget-char v7, v8, v7
    goto/16 :L33
  :L13
    if-eq v7, v10, :L15
    if-eq v7, v13, :L15
    if-eq v7, v12, :L14
    goto :L1
  :L14
  .line 503
    aget v7, p1, v6
    int-to-char v7, v7
    invoke-virtual { v0, v7 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L1
  :L15
  .line 499
    sget-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ALPHA:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    move-object v3, v2
    goto :L1
  :L16
    const/16 v8, 25
    if-ge v7, v8, :L17
  .line 460
    sget-object v8, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->MIXED_CHARS:[C
    aget-char v7, v8, v7
    goto :L33
  :L17
    if-eq v7, v13, :L22
    if-eq v7, v12, :L21
    packed-switch v7, :L47
    goto/16 :L40
  :L18
  .line 482
    sget-object v4, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->PUNCT_SHIFT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    move-object v9, v4
    move-object v4, v3
    move-object v3, v9
    goto/16 :L40
  :L19
  .line 471
    sget-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->LOWER:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    goto/16 :L38
  :L20
  .line 464
    sget-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->PUNCT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    goto/16 :L38
  :L21
  .line 485
    aget v7, p1, v6
    int-to-char v7, v7
    invoke-virtual { v0, v7 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto/16 :L40
  :L22
  .line 476
    sget-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ALPHA:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    goto :L38
  :L23
    if-ge v7, v11, :L24
    add-int/lit8 v7, v7, 97
    goto :L32
  :L24
    if-eq v7, v13, :L30
    if-eq v7, v12, :L29
    packed-switch v7, :L48
    goto :L40
  :L25
  .line 444
    sget-object v4, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->PUNCT_SHIFT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    goto :L28
  :L26
  .line 438
    sget-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->MIXED:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    goto :L38
  :L27
  .line 435
    sget-object v4, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ALPHA_SHIFT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  :L28
    move-object v9, v4
    move-object v4, v3
    move-object v3, v9
    goto :L40
  :L29
  .line 447
    aget v7, p1, v6
    int-to-char v7, v7
    invoke-virtual { v0, v7 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L40
  :L30
  .line 450
    sget-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ALPHA:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    goto :L38
  :L31
    if-ge v7, v11, :L34
    add-int/lit8 v7, v7, 65
  :L32
    int-to-char v7, v7
  :L33
    move-object v14, v4
    move-object v4, v3
    move v3, v7
    move-object v7, v14
    goto :L43
  :L34
    if-eq v7, v13, :L41
    if-eq v7, v12, :L39
    packed-switch v7, :L49
    goto :L40
  :L35
  .line 410
    sget-object v4, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->PUNCT_SHIFT:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    move-object v9, v4
    move-object v4, v3
    move-object v3, v9
    goto :L40
  :L36
  .line 404
    sget-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->MIXED:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    goto :L38
  :L37
  .line 400
    sget-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->LOWER:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
  :L38
    move v9, v1
    move-object v3, v2
    goto :L42
  :L39
  .line 413
    aget v7, p1, v6
    int-to-char v7, v7
    invoke-virtual { v0, v7 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L40
    move v9, v1
    goto :L42
  :L41
  .line 416
    sget-object v2, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ALPHA:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    goto :L38
  :L42
    move-object v7, v4
    move-object v4, v3
    move v3, v9
  :L43
    if-eqz v3, :L44
  .line 548
    invoke-virtual { v0, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L44
    add-int/lit8 v6, v6, 1
    move-object v3, v4
    move-object v4, v7
    goto/16 :L0
  :L45
    return-object v2
  :L46
  .packed-switch 1
    :L31
    :L23
    :L16
    :L12
    :L7
    :L2
  .end packed-switch
  :L47
  .packed-switch 25
    :L20
    :L42
    :L19
    :L22
    :L18
  .end packed-switch
  :L48
  .packed-switch 26
    :L42
    :L27
    :L26
    :L25
  .end packed-switch
  :L49
  .packed-switch 26
    :L42
    :L37
    :L36
    :L35
  .end packed-switch
.end method

.method private static numericCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 11
    const/16 v0, 15
  .line 628
    new-array v0, v0, [I
    const/4 v1, 0
    move v2, v1
    move v3, v2
  :L0
  .line 630
    aget v4, p0, v1
    if-ge p1, v4, :L7
    if-nez v2, :L7
    add-int/lit8 v5, p1, 1
  .line 631
    aget v6, p0, p1
    const/4 v7, 1
    if-ne v5, v4, :L1
    move v2, v7
  :L1
    const/16 v4, 900
    if-ge v6, v4, :L2
  .line 636
    aput v6, v0, v3
    add-int/lit8 v3, v3, 1
    goto :L3
  :L2
    if-eq v6, v4, :L4
    const/16 v4, 901
    if-eq v6, v4, :L4
    const/16 v4, 927
    if-eq v6, v4, :L4
    const/16 v4, 928
    if-eq v6, v4, :L4
    packed-switch v6, :L8
  :L3
    move p1, v5
    goto :L5
  :L4
    move v2, v7
  :L5
  .line 652
    rem-int/lit8 v4, v3, 15
    if-eqz v4, :L6
    const/16 v4, 902
    if-eq v6, v4, :L6
    if-eqz v2, :L0
  :L6
    if-lez v3, :L0
  .line 657
    invoke-static { v0, v3 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->decodeBase900toBase10([II)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p2, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(Ljava/lang/String;)V
    move v3, v1
    goto :L0
  :L7
    return p1
  :L8
  .packed-switch 922
    :L4
    :L4
    :L4
  .end packed-switch
.end method

.method private static textCompaction([IILcom/google/zxing/common/ECIStringBuilder;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 13
    const/4 v0, 0
  .line 297
    aget v1, p0, v0
    sub-int v2, v1, p1
    mul-int/lit8 v2, v2, 2
    new-array v2, v2, [I
    sub-int/2addr v1, p1
    mul-int/lit8 v1, v1, 2
  .line 299
    new-array v1, v1, [I
  .line 303
    sget-object v3, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;->ALPHA:Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    move v4, v0
    move v5, v4
  :L0
  .line 304
    aget v6, p0, v0
    if-ge p1, v6, :L8
    if-nez v4, :L8
    add-int/lit8 v6, p1, 1
  .line 305
    aget v7, p0, p1
    const/16 v8, 900
    if-ge v7, v8, :L1
  .line 307
    div-int/lit8 p1, v7, 30
    aput p1, v2, v5
    add-int/lit8 p1, v5, 1
  .line 308
    rem-int/lit8 v7, v7, 30
    aput v7, v2, p1
    add-int/lit8 v5, v5, 2
    goto :L2
  :L1
    const/16 v9, 913
    if-eq v7, v9, :L7
    const/16 v9, 927
    if-eq v7, v9, :L5
    const/16 v9, 928
    if-eq v7, v9, :L4
    packed-switch v7, :L9
    packed-switch v7, :L10
  :L2
    move p1, v6
    goto :L0
  :L3
    add-int/lit8 p1, v5, 1
  .line 314
    aput v8, v2, v5
    move v5, p1
    goto :L2
  :L4
    const/4 v4, 1
    goto :L0
  :L5
  .line 338
    invoke-static { v2, v1, v5, p2, v3 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->decodeTextCompaction([I[IILcom/google/zxing/common/ECIStringBuilder;Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;)Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    move-result-object v1
    add-int/lit8 p1, p1, 2
  .line 339
    aget v2, p0, v6
    invoke-virtual { p2, v2 }, Lcom/google/zxing/common/ECIStringBuilder;->appendECI(I)V
  .line 340
    aget v2, p0, v0
    if-gt p1, v2, :L6
    sub-int v3, v2, p1
    mul-int/lit8 v3, v3, 2
  .line 343
    new-array v3, v3, [I
    sub-int/2addr v2, p1
    mul-int/lit8 v2, v2, 2
  .line 344
    new-array v2, v2, [I
    move-object v5, v3
    move-object v3, v1
    move-object v1, v2
    move-object v2, v5
    move v5, v0
    goto :L0
  :L6
  .line 341
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L7
  .line 332
    aput v9, v2, v5
    add-int/lit8 p1, p1, 2
  .line 333
    aget v6, p0, v6
  .line 334
    aput v6, v1, v5
    add-int/lit8 v5, v5, 1
    goto :L0
  :L8
  .line 350
    invoke-static { v2, v1, v5, p2, v3 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->decodeTextCompaction([I[IILcom/google/zxing/common/ECIStringBuilder;Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;)Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser$Mode;
    return p1
  :L9
  .packed-switch 900
    :L3
    :L4
    :L4
  .end packed-switch
  :L10
  .packed-switch 922
    :L4
    :L4
    :L4
  .end packed-switch
.end method
