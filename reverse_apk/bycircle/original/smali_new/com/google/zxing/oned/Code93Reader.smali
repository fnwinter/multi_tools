.class public final Lcom/google/zxing/oned/Code93Reader;
.super Lcom/google/zxing/oned/OneDReader;
.source "Code93Reader.java"

.field private final static ALPHABET:[C

.field final static ALPHABET_STRING:Ljava/lang/String; = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*"

.field final static ASTERISK_ENCODING:I

.field final static CHARACTER_ENCODINGS:[I

.field private final counters:[I

.field private final decodeRowResult:Ljava/lang/StringBuilder;

.method static constructor <clinit>()V
  .registers 2
  .line 42
    const-string v0, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*"
    invoke-virtual { v0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/Code93Reader;->ALPHABET:[C
    const/16 v0, 48
  .line 48
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/oned/Code93Reader;->CHARACTER_ENCODINGS:[I
    const/16 v1, 47
  .line 56
    aget v0, v0, v1
    sput v0, Lcom/google/zxing/oned/Code93Reader;->ASTERISK_ENCODING:I
    return-void
  :L0
  .array-data 4
    20t 1t 0t 0t
    72t 1t 0t 0t
    68t 1t 0t 0t
    66t 1t 0t 0t
    40t 1t 0t 0t
    36t 1t 0t 0t
    34t 1t 0t 0t
    80t 1t 0t 0t
    18t 1t 0t 0t
    10t 1t 0t 0t
    -88t 1t 0t 0t
    -92t 1t 0t 0t
    -94t 1t 0t 0t
    -108t 1t 0t 0t
    -110t 1t 0t 0t
    -118t 1t 0t 0t
    104t 1t 0t 0t
    100t 1t 0t 0t
    98t 1t 0t 0t
    52t 1t 0t 0t
    26t 1t 0t 0t
    88t 1t 0t 0t
    76t 1t 0t 0t
    70t 1t 0t 0t
    44t 1t 0t 0t
    22t 1t 0t 0t
    -76t 1t 0t 0t
    -78t 1t 0t 0t
    -84t 1t 0t 0t
    -90t 1t 0t 0t
    -106t 1t 0t 0t
    -102t 1t 0t 0t
    108t 1t 0t 0t
    102t 1t 0t 0t
    54t 1t 0t 0t
    58t 1t 0t 0t
    46t 1t 0t 0t
    -44t 1t 0t 0t
    -46t 1t 0t 0t
    -54t 1t 0t 0t
    110t 1t 0t 0t
    118t 1t 0t 0t
    -82t 1t 0t 0t
    38t 1t 0t 0t
    -38t 1t 0t 0t
    -42t 1t 0t 0t
    50t 1t 0t 0t
    94t 1t 0t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 3
  .line 61
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDReader;-><init>()V
  .line 62
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 20
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    iput-object v0, p0, Lcom/google/zxing/oned/Code93Reader;->decodeRowResult:Ljava/lang/StringBuilder;
    const/4 v0, 6
  .line 63
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/google/zxing/oned/Code93Reader;->counters:[I
    return-void
.end method

.method private static checkChecksums(Ljava/lang/CharSequence;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .registers 4
  .line 279
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    add-int/lit8 v1, v0, -2
    const/16 v2, 20
  .line 280
    invoke-static { p0, v1, v2 }, Lcom/google/zxing/oned/Code93Reader;->checkOneChecksum(Ljava/lang/CharSequence;II)V
    add-int/lit8 v0, v0, -1
    const/16 v1, 15
  .line 281
    invoke-static { p0, v0, v1 }, Lcom/google/zxing/oned/Code93Reader;->checkOneChecksum(Ljava/lang/CharSequence;II)V
    return-void
.end method

.method private static checkOneChecksum(Ljava/lang/CharSequence;II)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .registers 9
    add-int/lit8 v0, p1, -1
    const/4 v1, 1
    const/4 v2, 0
    move v3, v1
  :L0
    if-ltz v0, :L2
  .line 289
    const-string v4, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%abcd*"
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v5
    invoke-virtual { v4, v5 }, Ljava/lang/String;->indexOf(I)I
    move-result v4
    mul-int/2addr v4, v3
    add-int/2addr v2, v4
    add-int/2addr v3, v1
    if-le v3, p2, :L1
    move v3, v1
  :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
  .line 294
    invoke-interface { p0, p1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result p0
    sget-object p1, Lcom/google/zxing/oned/Code93Reader;->ALPHABET:[C
    rem-int/lit8 v2, v2, 47
    aget-char p1, p1, v2
    if-ne p0, p1, :L3
    return-void
  :L3
  .line 295
    invoke-static { }, Lcom/google/zxing/ChecksumException;->getChecksumInstance()Lcom/google/zxing/ChecksumException;
    move-result-object p0
    throw p0
.end method

.method private static decodeExtended(Ljava/lang/CharSequence;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 10
  .line 201
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
  .line 202
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v0, :L23
  .line 204
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
    const/16 v5, 97
    if-lt v4, v5, :L21
    const/16 v5, 100
    if-gt v4, v5, :L21
    add-int/lit8 v5, v0, -1
    if-ge v3, v5, :L20
    add-int/lit8 v3, v3, 1
  .line 209
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v5
    const/16 v6, 79
    const/16 v7, 90
    const/16 v8, 65
    packed-switch v4, :L24
  :L1
    move v4, v2
    goto/16 :L19
  :L2
    if-lt v5, v8, :L3
    if-gt v5, v7, :L3
    add-int/lit8 v5, v5, 32
    goto/16 :L17
  :L3
  .line 217
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L4
    if-lt v5, v8, :L5
    if-gt v5, v6, :L5
    add-int/lit8 v5, v5, -32
    goto :L17
  :L5
    if-ne v5, v7, :L6
    const/16 v4, 58
    goto :L19
  :L6
  .line 264
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L7
    if-lt v5, v8, :L8
    const/16 v4, 69
    if-gt v5, v4, :L8
    add-int/lit8 v5, v5, -38
    goto :L17
  :L8
    const/16 v4, 70
    if-lt v5, v4, :L9
    const/16 v4, 74
    if-gt v5, v4, :L9
    add-int/lit8 v5, v5, -11
    goto :L17
  :L9
    const/16 v4, 75
    if-lt v5, v4, :L10
    if-gt v5, v6, :L10
    add-int/lit8 v5, v5, 16
    goto :L17
  :L10
    const/16 v4, 80
    if-lt v5, v4, :L11
    const/16 v4, 84
    if-gt v5, v4, :L11
    add-int/lit8 v5, v5, 43
    goto :L17
  :L11
    const/16 v4, 85
    if-ne v5, v4, :L12
    goto :L1
  :L12
    const/16 v4, 86
    if-ne v5, v4, :L13
    const/16 v4, 64
    goto :L19
  :L13
    const/16 v4, 87
    if-ne v5, v4, :L14
    const/16 v4, 96
    goto :L19
  :L14
    const/16 v4, 88
    if-lt v5, v4, :L15
    if-gt v5, v7, :L15
    const/16 v4, 127
    goto :L19
  :L15
  .line 254
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L16
    if-lt v5, v8, :L18
    if-gt v5, v7, :L18
    add-int/lit8 v5, v5, -64
  :L17
    int-to-char v4, v5
    goto :L19
  :L18
  .line 225
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L19
  .line 268
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L22
  :L20
  .line 207
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L21
  .line 272
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L22
    add-int/lit8 v3, v3, 1
    goto/16 :L0
  :L23
  .line 275
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L24
  .packed-switch 97
    :L16
    :L7
    :L4
    :L2
  .end packed-switch
.end method

.method private findAsteriskPattern(Lcom/google/zxing/common/BitArray;)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 13
  .line 135
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    const/4 v1, 0
  .line 136
    invoke-virtual { p1, v1 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result v2
  .line 138
    iget-object v3, p0, Lcom/google/zxing/oned/Code93Reader;->counters:[I
    invoke-static { v3, v1 }, Ljava/util/Arrays;->fill([II)V
  .line 139
    iget-object v3, p0, Lcom/google/zxing/oned/Code93Reader;->counters:[I
  .line 142
    array-length v4, v3
    move v6, v1
    move v7, v6
    move v5, v2
  :L0
    if-ge v2, v0, :L6
  .line 146
    invoke-virtual { p1, v2 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v8
    const/4 v9, 1
    if-eq v8, v6, :L1
  .line 147
    aget v8, v3, v7
    add-int/2addr v8, v9
    aput v8, v3, v7
    goto :L5
  :L1
    add-int/lit8 v8, v4, -1
    if-ne v7, v8, :L3
  .line 150
    invoke-static { v3 }, Lcom/google/zxing/oned/Code93Reader;->toPattern([I)I
    move-result v8
    sget v10, Lcom/google/zxing/oned/Code93Reader;->ASTERISK_ENCODING:I
    if-ne v8, v10, :L2
  .line 151
    filled-new-array { v5, v2 }, [I
    move-result-object p1
    return-object p1
  :L2
  .line 153
    aget v8, v3, v1
    aget v10, v3, v9
    add-int/2addr v8, v10
    add-int/2addr v5, v8
    add-int/lit8 v8, v7, -1
    const/4 v10, 2
  .line 154
    invoke-static { v3, v10, v3, v1, v8 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 155
    aput v1, v3, v8
  .line 156
    aput v1, v3, v7
    add-int/lit8 v7, v7, -1
    goto :L4
  :L3
    add-int/lit8 v7, v7, 1
  :L4
  .line 161
    aput v9, v3, v7
    xor-int/lit8 v6, v6, 1
  :L5
    add-int/lit8 v2, v2, 1
    goto :L0
  :L6
  .line 165
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private static patternToChar(I)C
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  :L0
  .line 192
    sget-object v1, Lcom/google/zxing/oned/Code93Reader;->CHARACTER_ENCODINGS:[I
    array-length v2, v1
    if-ge v0, v2, :L2
  .line 193
    aget v1, v1, v0
    if-ne v1, p0, :L1
  .line 194
    sget-object p0, Lcom/google/zxing/oned/Code93Reader;->ALPHABET:[C
    aget-char p0, p0, v0
    return p0
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 197
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private static toPattern([I)I
  .registers 9
  .line 170
    array-length v0, p0
    const/4 v1, 0
    move v2, v1
    move v3, v2
  :L0
    if-ge v2, v0, :L1
    aget v4, p0, v2
    add-int/2addr v3, v4
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 174
    array-length v0, p0
    move v2, v1
    move v4, v2
  :L2
    if-ge v2, v0, :L8
  .line 176
    aget v5, p0, v2
    int-to-float v5, v5
    const/high16 v6, 16656
    mul-float/2addr v5, v6
    int-to-float v6, v3
    div-float/2addr v5, v6
    invoke-static { v5 }, Ljava/lang/Math;->round(F)I
    move-result v5
    const/4 v6, 1
    if-lt v5, v6, :L7
    const/4 v7, 4
    if-le v5, v7, :L3
    goto :L7
  :L3
    and-int/lit8 v7, v2, 1
    if-nez v7, :L5
    move v7, v1
  :L4
    if-ge v7, v5, :L6
    shl-int/lit8 v4, v4, 1
    or-int/2addr v4, v6
    add-int/lit8 v7, v7, 1
    goto :L4
  :L5
    shl-int/2addr v4, v5
  :L6
    add-int/lit8 v2, v2, 1
    goto :L2
  :L7
    const/4 p0, -1
    return p0
  :L8
    return v4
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
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/ChecksumException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 15
  .line 70
    invoke-direct { p0, p2 }, Lcom/google/zxing/oned/Code93Reader;->findAsteriskPattern(Lcom/google/zxing/common/BitArray;)[I
    move-result-object p3
    const/4 v0, 1
  .line 72
    aget v1, p3, v0
    invoke-virtual { p2, v1 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result v1
  .line 73
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v2
  .line 75
    iget-object v3, p0, Lcom/google/zxing/oned/Code93Reader;->counters:[I
    const/4 v4, 0
  .line 76
    invoke-static { v3, v4 }, Ljava/util/Arrays;->fill([II)V
  .line 77
    iget-object v5, p0, Lcom/google/zxing/oned/Code93Reader;->decodeRowResult:Ljava/lang/StringBuilder;
  .line 78
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->setLength(I)V
  :L0
  .line 83
    invoke-static { p2, v1, v3 }, Lcom/google/zxing/oned/Code93Reader;->recordPattern(Lcom/google/zxing/common/BitArray;I[I)V
  .line 84
    invoke-static { v3 }, Lcom/google/zxing/oned/Code93Reader;->toPattern([I)I
    move-result v6
    if-ltz v6, :L8
  .line 88
    invoke-static { v6 }, Lcom/google/zxing/oned/Code93Reader;->patternToChar(I)C
    move-result v6
  .line 89
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 91
    array-length v7, v3
    move v9, v1
    move v8, v4
  :L1
    if-ge v8, v7, :L2
    aget v10, v3, v8
    add-int/2addr v9, v10
    add-int/lit8 v8, v8, 1
    goto :L1
  :L2
  .line 95
    invoke-virtual { p2, v9 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result v7
    const/16 v8, 42
    if-ne v6, v8, :L7
  .line 97
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->length()I
    move-result v6
    sub-int/2addr v6, v0
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;
  .line 100
    array-length v6, v3
    move v8, v4
    move v9, v8
  :L3
    if-ge v8, v6, :L4
    aget v10, v3, v8
    add-int/2addr v9, v10
    add-int/lit8 v8, v8, 1
    goto :L3
  :L4
    if-eq v7, v2, :L6
  .line 105
    invoke-virtual { p2, v7 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result p2
    if-eqz p2, :L6
  .line 109
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
    const/4 v2, 2
    if-lt p2, v2, :L5
  .line 114
    invoke-static { v5 }, Lcom/google/zxing/oned/Code93Reader;->checkChecksums(Ljava/lang/CharSequence;)V
  .line 116
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
    sub-int/2addr p2, v2
    invoke-virtual { v5, p2 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 118
    invoke-static { v5 }, Lcom/google/zxing/oned/Code93Reader;->decodeExtended(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p2
  .line 120
    aget v3, p3, v0
    aget p3, p3, v4
    add-int/2addr v3, p3
    int-to-float p3, v3
    const/high16 v3, 16384
    div-float/2addr p3, v3
    int-to-float v1, v1
    int-to-float v5, v9
    div-float/2addr v5, v3
    add-float/2addr v1, v5
  .line 123
    new-instance v3, Lcom/google/zxing/Result;
    new-array v2, v2, [Lcom/google/zxing/ResultPoint;
    new-instance v5, Lcom/google/zxing/ResultPoint;
    int-to-float p1, p1
    invoke-direct { v5, p3, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v5, v2, v4
    new-instance p3, Lcom/google/zxing/ResultPoint;
    invoke-direct { p3, v1, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object p3, v2, v0
    sget-object p1, Lcom/google/zxing/BarcodeFormat;->CODE_93:Lcom/google/zxing/BarcodeFormat;
    const/4 p3, 0
    invoke-direct { v3, p2, p3, v2, p1 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 130
    sget-object p1, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    const-string p2, "]G0"
    invoke-virtual { v3, p1, p2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
    return-object v3
  :L5
  .line 111
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L6
  .line 106
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L7
    move v1, v7
    goto/16 :L0
  :L8
  .line 86
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method
