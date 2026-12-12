.class public final Lcom/google/zxing/oned/Code39Reader;
.super Lcom/google/zxing/oned/OneDReader;
.source "Code39Reader.java"

.field final static ALPHABET_STRING:Ljava/lang/String; = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%"

.field final static ASTERISK_ENCODING:I = 148

.field final static CHARACTER_ENCODINGS:[I

.field private final counters:[I

.field private final decodeRowResult:Ljava/lang/StringBuilder;

.field private final extendedMode:Z

.field private final usingCheckDigit:Z

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 43
  .line 47
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/oned/Code39Reader;->CHARACTER_ENCODINGS:[I
    return-void
  :L0
  .array-data 4
    52t 0t 0t 0t
    33t 1t 0t 0t
    97t 0t 0t 0t
    96t 1t 0t 0t
    49t 0t 0t 0t
    48t 1t 0t 0t
    112t 0t 0t 0t
    37t 0t 0t 0t
    36t 1t 0t 0t
    100t 0t 0t 0t
    9t 1t 0t 0t
    73t 0t 0t 0t
    72t 1t 0t 0t
    25t 0t 0t 0t
    24t 1t 0t 0t
    88t 0t 0t 0t
    13t 0t 0t 0t
    12t 1t 0t 0t
    76t 0t 0t 0t
    28t 0t 0t 0t
    3t 1t 0t 0t
    67t 0t 0t 0t
    66t 1t 0t 0t
    19t 0t 0t 0t
    18t 1t 0t 0t
    82t 0t 0t 0t
    7t 0t 0t 0t
    6t 1t 0t 0t
    70t 0t 0t 0t
    22t 0t 0t 0t
    -127t 1t 0t 0t
    -63t 0t 0t 0t
    -64t 1t 0t 0t
    -111t 0t 0t 0t
    -112t 1t 0t 0t
    -48t 0t 0t 0t
    -123t 0t 0t 0t
    -124t 1t 0t 0t
    -60t 0t 0t 0t
    -88t 0t 0t 0t
    -94t 0t 0t 0t
    -118t 0t 0t 0t
    42t 0t 0t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 67
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/Code39Reader;-><init>(Z)V
    return-void
.end method

.method public constructor <init>(Z)V
  .registers 3
    const/4 v0, 0
  .line 78
    invoke-direct { p0, p1, v0 }, Lcom/google/zxing/oned/Code39Reader;-><init>(ZZ)V
    return-void
.end method

.method public constructor <init>(ZZ)V
  .registers 3
  .line 91
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDReader;-><init>()V
  .line 92
    iput-boolean p1, p0, Lcom/google/zxing/oned/Code39Reader;->usingCheckDigit:Z
  .line 93
    iput-boolean p2, p0, Lcom/google/zxing/oned/Code39Reader;->extendedMode:Z
  .line 94
    new-instance p1, Ljava/lang/StringBuilder;
    const/16 p2, 20
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(I)V
    iput-object p1, p0, Lcom/google/zxing/oned/Code39Reader;->decodeRowResult:Ljava/lang/StringBuilder;
    const/16 p1, 9
  .line 95
    new-array p1, p1, [I
    iput-object p1, p0, Lcom/google/zxing/oned/Code39Reader;->counters:[I
    return-void
.end method

.method private static decodeExtended(Ljava/lang/CharSequence;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 13
  .line 273
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
  .line 274
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v0, :L24
  .line 276
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
    const/16 v5, 47
    const/16 v6, 37
    const/16 v7, 36
    const/16 v8, 43
    if-eq v4, v8, :L2
    if-eq v4, v7, :L2
    if-eq v4, v6, :L2
    if-ne v4, v5, :L1
    goto :L2
  :L1
  .line 334
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto/16 :L22
  :L2
    add-int/lit8 v3, v3, 1
  .line 278
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v9
    const/16 v10, 90
    const/16 v11, 65
    if-eq v4, v7, :L19
    const/16 v7, 79
    if-eq v4, v6, :L9
    if-eq v4, v8, :L7
    if-eq v4, v5, :L4
  :L3
    move v4, v2
    goto/16 :L21
  :L4
    if-lt v9, v11, :L5
    if-gt v9, v7, :L5
    add-int/lit8 v9, v9, -32
    goto/16 :L20
  :L5
    if-ne v9, v10, :L6
    const/16 v4, 58
    goto/16 :L21
  :L6
  .line 326
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L7
    if-lt v9, v11, :L8
    if-gt v9, v10, :L8
    add-int/lit8 v9, v9, 32
    goto :L20
  :L8
  .line 286
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L9
    if-lt v9, v11, :L10
    const/16 v4, 69
    if-gt v9, v4, :L10
    add-int/lit8 v9, v9, -38
    goto :L20
  :L10
    const/16 v4, 70
    if-lt v9, v4, :L11
    const/16 v4, 74
    if-gt v9, v4, :L11
    add-int/lit8 v9, v9, -11
    goto :L20
  :L11
    const/16 v4, 75
    if-lt v9, v4, :L12
    if-gt v9, v7, :L12
    add-int/lit8 v9, v9, 16
    goto :L20
  :L12
    const/16 v4, 80
    if-lt v9, v4, :L13
    const/16 v4, 84
    if-gt v9, v4, :L13
    add-int/lit8 v9, v9, 43
    goto :L20
  :L13
    const/16 v4, 85
    if-ne v9, v4, :L14
    goto :L3
  :L14
    const/16 v4, 86
    if-ne v9, v4, :L15
    const/16 v4, 64
    goto :L21
  :L15
    const/16 v4, 87
    if-ne v9, v4, :L16
    const/16 v4, 96
    goto :L21
  :L16
    const/16 v4, 88
    if-eq v9, v4, :L18
    const/16 v4, 89
    if-eq v9, v4, :L18
    if-ne v9, v10, :L17
    goto :L18
  :L17
  .line 316
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L18
    const/16 v4, 127
    goto :L21
  :L19
    if-lt v9, v11, :L23
    if-gt v9, v10, :L23
    add-int/lit8 v9, v9, -64
  :L20
    int-to-char v4, v9
  :L21
  .line 330
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L22
    add-int/lit8 v3, v3, 1
    goto/16 :L0
  :L23
  .line 294
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L24
  .line 337
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static findAsteriskPattern(Lcom/google/zxing/common/BitArray;[I)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 13
  .line 182
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    const/4 v1, 0
  .line 183
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result v2
  .line 188
    array-length v3, p1
    move v5, v1
    move v6, v5
    move v4, v2
  :L0
    if-ge v2, v0, :L6
  .line 191
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v7
    const/4 v8, 1
    if-eq v7, v5, :L1
  .line 192
    aget v7, p1, v6
    add-int/2addr v7, v8
    aput v7, p1, v6
    goto :L5
  :L1
    add-int/lit8 v7, v3, -1
    if-ne v6, v7, :L3
  .line 196
    invoke-static { p1 }, Lcom/google/zxing/oned/Code39Reader;->toNarrowWidePattern([I)I
    move-result v7
    const/16 v9, 148
    const/4 v10, 2
    if-ne v7, v9, :L2
    sub-int v7, v2, v4
    div-int/2addr v7, v10
    sub-int v7, v4, v7
  .line 197
    invoke-static { v1, v7 }, Ljava/lang/Math;->max(II)I
    move-result v7
    invoke-virtual { p0, v7, v4, v1 }, Lcom/google/zxing/common/BitArray;->isRange(IIZ)Z
    move-result v7
    if-eqz v7, :L2
  .line 198
    filled-new-array { v4, v2 }, [I
    move-result-object p0
    return-object p0
  :L2
  .line 200
    aget v7, p1, v1
    aget v9, p1, v8
    add-int/2addr v7, v9
    add-int/2addr v4, v7
    add-int/lit8 v7, v6, -1
  .line 201
    invoke-static { p1, v10, p1, v1, v7 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 202
    aput v1, p1, v7
  .line 203
    aput v1, p1, v6
    add-int/lit8 v6, v6, -1
    goto :L4
  :L3
    add-int/lit8 v6, v6, 1
  :L4
  .line 208
    aput v8, p1, v6
    xor-int/lit8 v5, v5, 1
  :L5
    add-int/lit8 v2, v2, 1
    goto :L0
  :L6
  .line 212
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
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
  .line 261
    sget-object v1, Lcom/google/zxing/oned/Code39Reader;->CHARACTER_ENCODINGS:[I
    array-length v2, v1
    if-ge v0, v2, :L2
  .line 262
    aget v1, v1, v0
    if-ne v1, p0, :L1
  .line 263
    const-string p0, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%"
    invoke-virtual { p0, v0 }, Ljava/lang/String;->charAt(I)C
    move-result p0
    return p0
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    const/16 v0, 148
    if-ne p0, v0, :L3
    const/16 p0, 42
    return p0
  :L3
  .line 269
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private static toNarrowWidePattern([I)I
  .registers 11
  .line 218
    array-length v0, p0
    const/4 v1, 0
    move v2, v1
  :L0
  .line 223
    array-length v3, p0
    const v4, 2147483647
    move v5, v1
  :L1
    if-ge v5, v3, :L3
    aget v6, p0, v5
    if-ge v6, v4, :L2
    if-le v6, v2, :L2
    move v4, v6
  :L2
    add-int/lit8 v5, v5, 1
    goto :L1
  :L3
    move v2, v1
    move v3, v2
    move v5, v3
    move v6, v5
  :L4
    if-ge v2, v0, :L6
  .line 233
    aget v7, p0, v2
    if-le v7, v4, :L5
    add-int/lit8 v8, v0, -1
    sub-int/2addr v8, v2
    const/4 v9, 1
    shl-int v8, v9, v8
    or-int/2addr v5, v8
    add-int/lit8 v3, v3, 1
    add-int/2addr v6, v7
  :L5
    add-int/lit8 v2, v2, 1
    goto :L4
  :L6
    const/4 v2, 3
    const/4 v7, -1
    if-ne v3, v2, :L10
  :L7
    if-ge v1, v0, :L9
    if-lez v3, :L9
  .line 245
    aget v2, p0, v1
    if-le v2, v4, :L8
    add-int/lit8 v3, v3, -1
    mul-int/lit8 v2, v2, 2
    if-lt v2, v6, :L8
    return v7
  :L8
    add-int/lit8 v1, v1, 1
    goto :L7
  :L9
    return v5
  :L10
    if-gt v3, v2, :L11
    return v7
  :L11
    move v2, v4
    goto :L0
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
  .line 102
    iget-object p3, p0, Lcom/google/zxing/oned/Code39Reader;->counters:[I
    const/4 v0, 0
  .line 103
    invoke-static { p3, v0 }, Ljava/util/Arrays;->fill([II)V
  .line 104
    iget-object v1, p0, Lcom/google/zxing/oned/Code39Reader;->decodeRowResult:Ljava/lang/StringBuilder;
  .line 105
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 107
    invoke-static { p2, p3 }, Lcom/google/zxing/oned/Code39Reader;->findAsteriskPattern(Lcom/google/zxing/common/BitArray;[I)[I
    move-result-object v2
    const/4 v3, 1
  .line 109
    aget v4, v2, v3
    invoke-virtual { p2, v4 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result v4
  .line 110
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v5
  :L0
  .line 115
    invoke-static { p2, v4, p3 }, Lcom/google/zxing/oned/Code39Reader;->recordPattern(Lcom/google/zxing/common/BitArray;I[I)V
  .line 116
    invoke-static { p3 }, Lcom/google/zxing/oned/Code39Reader;->toNarrowWidePattern([I)I
    move-result v6
    if-ltz v6, :L15
  .line 120
    invoke-static { v6 }, Lcom/google/zxing/oned/Code39Reader;->patternToChar(I)C
    move-result v6
  .line 121
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 123
    array-length v7, p3
    move v8, v0
    move v9, v4
  :L1
    if-ge v8, v7, :L2
    aget v10, p3, v8
    add-int/2addr v9, v10
    add-int/lit8 v8, v8, 1
    goto :L1
  :L2
  .line 127
    invoke-virtual { p2, v9 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result v7
    const/16 v8, 42
    if-ne v6, v8, :L14
  .line 129
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
    sub-int/2addr p2, v3
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 133
    array-length p2, p3
    move v6, v0
    move v8, v6
  :L3
    if-ge v6, p2, :L4
    aget v9, p3, v6
    add-int/2addr v8, v9
    add-int/lit8 v6, v6, 1
    goto :L3
  :L4
    sub-int p2, v7, v4
    sub-int/2addr p2, v8
    const/4 p3, 2
    if-eq v7, v5, :L6
    mul-int/2addr p2, p3
    if-lt p2, v8, :L5
    goto :L6
  :L5
  .line 140
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L6
  .line 143
    iget-boolean p2, p0, Lcom/google/zxing/oned/Code39Reader;->usingCheckDigit:Z
    if-eqz p2, :L10
  .line 144
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
    sub-int/2addr p2, v3
    move v5, v0
    move v6, v5
  :L7
  .line 146
    const-string v7, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-. $/+%"
    if-ge v5, p2, :L8
  .line 147
    iget-object v9, p0, Lcom/google/zxing/oned/Code39Reader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { v9, v5 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v9
    invoke-virtual { v7, v9 }, Ljava/lang/String;->indexOf(I)I
    move-result v7
    add-int/2addr v6, v7
    add-int/lit8 v5, v5, 1
    goto :L7
  :L8
  .line 149
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v5
    rem-int/lit8 v6, v6, 43
    invoke-virtual { v7, v6 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    if-ne v5, v6, :L9
  .line 152
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->setLength(I)V
    goto :L10
  :L9
  .line 150
    invoke-static { }, Lcom/google/zxing/ChecksumException;->getChecksumInstance()Lcom/google/zxing/ChecksumException;
    move-result-object p1
    throw p1
  :L10
  .line 155
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
    if-eqz p2, :L13
  .line 161
    iget-boolean p2, p0, Lcom/google/zxing/oned/Code39Reader;->extendedMode:Z
    if-eqz p2, :L11
  .line 162
    invoke-static { v1 }, Lcom/google/zxing/oned/Code39Reader;->decodeExtended(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p2
    goto :L12
  :L11
  .line 164
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  :L12
  .line 167
    aget v1, v2, v3
    aget v2, v2, v0
    add-int/2addr v1, v2
    int-to-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    int-to-float v4, v4
    int-to-float v5, v8
    div-float/2addr v5, v2
    add-float/2addr v4, v5
  .line 170
    new-instance v2, Lcom/google/zxing/Result;
    new-array p3, p3, [Lcom/google/zxing/ResultPoint;
    new-instance v5, Lcom/google/zxing/ResultPoint;
    int-to-float p1, p1
    invoke-direct { v5, v1, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v5, p3, v0
    new-instance v0, Lcom/google/zxing/ResultPoint;
    invoke-direct { v0, v4, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v0, p3, v3
    sget-object p1, Lcom/google/zxing/BarcodeFormat;->CODE_39:Lcom/google/zxing/BarcodeFormat;
    const/4 v0, 0
    invoke-direct { v2, p2, v0, p3, p1 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 177
    sget-object p1, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    const-string p2, "]A0"
    invoke-virtual { v2, p1, p2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
    return-object v2
  :L13
  .line 157
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L14
    move v4, v7
    goto/16 :L0
  :L15
  .line 118
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method
