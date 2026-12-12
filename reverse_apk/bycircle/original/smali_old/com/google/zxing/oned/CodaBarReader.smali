.class public final Lcom/google/zxing/oned/CodaBarReader;
.super Lcom/google/zxing/oned/OneDReader;
.source "CodaBarReader.java"

.field final static ALPHABET:[C

.field private final static ALPHABET_STRING:Ljava/lang/String; = "0123456789-$:/.+ABCD"

.field final static CHARACTER_ENCODINGS:[I

.field private final static MAX_ACCEPTABLE:F = 2.0F

.field private final static MIN_CHARACTER_LENGTH:I = 3

.field private final static PADDING:F = 1.5F

.field private final static STARTEND_ENCODING:[C

.field private counterLength:I

.field private counters:[I

.field private final decodeRowResult:Ljava/lang/StringBuilder;

.method static constructor <clinit>()V
  .registers 1
  .line 45
    const-string v0, "0123456789-$:/.+ABCD"
    invoke-virtual { v0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/CodaBarReader;->ALPHABET:[C
    const/16 v0, 20
  .line 51
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/oned/CodaBarReader;->CHARACTER_ENCODINGS:[I
    const/4 v0, 4
  .line 62
    new-array v0, v0, [C
    fill-array-data v0, :L1
    sput-object v0, Lcom/google/zxing/oned/CodaBarReader;->STARTEND_ENCODING:[C
    return-void
  :L0
  .array-data 4
    3t 0t 0t 0t
    6t 0t 0t 0t
    9t 0t 0t 0t
    96t 0t 0t 0t
    18t 0t 0t 0t
    66t 0t 0t 0t
    33t 0t 0t 0t
    36t 0t 0t 0t
    48t 0t 0t 0t
    72t 0t 0t 0t
    12t 0t 0t 0t
    24t 0t 0t 0t
    69t 0t 0t 0t
    81t 0t 0t 0t
    84t 0t 0t 0t
    21t 0t 0t 0t
    26t 0t 0t 0t
    41t 0t 0t 0t
    11t 0t 0t 0t
    14t 0t 0t 0t
  .end array-data
  :L1
  .array-data 2
    65t 0t
    66t 0t
    67t 0t
    68t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 3
  .line 74
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDReader;-><init>()V
  .line 75
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 20
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    iput-object v0, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    const/16 v0, 80
  .line 76
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    const/4 v0, 0
  .line 77
    iput v0, p0, Lcom/google/zxing/oned/CodaBarReader;->counterLength:I
    return-void
.end method

.method static arrayContains([CC)Z
  .registers 6
    const/4 v0, 0
    if-eqz p0, :L2
  .line 281
    array-length v1, p0
    move v2, v0
  :L0
    if-ge v2, v1, :L2
    aget-char v3, p0, v2
    if-ne v3, p1, :L1
    const/4 p0, 1
    return p0
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return v0
.end method

.method private counterAppend(I)V
  .registers 5
  .line 252
    iget-object v0, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    iget v1, p0, Lcom/google/zxing/oned/CodaBarReader;->counterLength:I
    aput p1, v0, v1
    add-int/lit8 v1, v1, 1
  .line 253
    iput v1, p0, Lcom/google/zxing/oned/CodaBarReader;->counterLength:I
  .line 254
    array-length p1, v0
    if-lt v1, p1, :L0
    mul-int/lit8 p1, v1, 2
  .line 255
    new-array p1, p1, [I
    const/4 v2, 0
  .line 256
    invoke-static { v0, v2, p1, v2, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 257
    iput-object p1, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
  :L0
    return-void
.end method

.method private findStartPattern()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 6
    const/4 v0, 1
    move v1, v0
  :L0
  .line 262
    iget v2, p0, Lcom/google/zxing/oned/CodaBarReader;->counterLength:I
    if-ge v1, v2, :L5
  .line 263
    invoke-direct { p0, v1 }, Lcom/google/zxing/oned/CodaBarReader;->toNarrowWidePattern(I)I
    move-result v2
    const/4 v3, -1
    if-eq v2, v3, :L4
  .line 264
    sget-object v3, Lcom/google/zxing/oned/CodaBarReader;->STARTEND_ENCODING:[C
    sget-object v4, Lcom/google/zxing/oned/CodaBarReader;->ALPHABET:[C
    aget-char v2, v4, v2
    invoke-static { v3, v2 }, Lcom/google/zxing/oned/CodaBarReader;->arrayContains([CC)Z
    move-result v2
    if-eqz v2, :L4
    const/4 v2, 0
    move v3, v1
  :L1
    add-int/lit8 v4, v1, 7
    if-ge v3, v4, :L2
  .line 269
    iget-object v4, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    aget v4, v4, v3
    add-int/2addr v2, v4
    add-int/lit8 v3, v3, 1
    goto :L1
  :L2
    if-eq v1, v0, :L3
  .line 271
    iget-object v3, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    add-int/lit8 v4, v1, -1
    aget v3, v3, v4
    div-int/lit8 v2, v2, 2
    if-lt v3, v2, :L4
  :L3
    return v1
  :L4
    add-int/lit8 v1, v1, 2
    goto :L0
  :L5
  .line 276
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method

.method private setCounters(Lcom/google/zxing/common/BitArray;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 8
    const/4 v0, 0
  .line 229
    iput v0, p0, Lcom/google/zxing/oned/CodaBarReader;->counterLength:I
  .line 231
    invoke-virtual { p1, v0 }, Lcom/google/zxing/common/BitArray;->getNextUnset(I)I
    move-result v1
  .line 232
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v2
    if-ge v1, v2, :L4
    const/4 v3, 1
    move v4, v3
  :L0
    if-ge v1, v2, :L3
  .line 239
    invoke-virtual { p1, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v5
    if-eq v5, v4, :L1
    add-int/lit8 v0, v0, 1
    goto :L2
  :L1
  .line 242
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/CodaBarReader;->counterAppend(I)V
    xor-int/lit8 v4, v4, 1
    move v0, v3
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
  .line 248
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/CodaBarReader;->counterAppend(I)V
    return-void
  :L4
  .line 234
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private toNarrowWidePattern(I)I
  .registers 12
    add-int/lit8 v0, p1, 7
  .line 293
    iget v1, p0, Lcom/google/zxing/oned/CodaBarReader;->counterLength:I
    const/4 v2, -1
    if-lt v0, v1, :L0
    return v2
  :L0
  .line 297
    iget-object v1, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    const v3, 2147483647
    const/4 v4, 0
    move v5, p1
    move v6, v3
    move v7, v4
  :L1
    if-ge v5, v0, :L4
  .line 302
    aget v8, v1, v5
    if-ge v8, v6, :L2
    move v6, v8
  :L2
    if-le v8, v7, :L3
    move v7, v8
  :L3
    add-int/lit8 v5, v5, 2
    goto :L1
  :L4
    add-int/2addr v6, v7
  .line 310
    div-int/lit8 v6, v6, 2
    add-int/lit8 v5, p1, 1
    move v7, v4
  :L5
    if-ge v5, v0, :L8
  .line 315
    aget v8, v1, v5
    if-ge v8, v3, :L6
    move v3, v8
  :L6
    if-le v8, v7, :L7
    move v7, v8
  :L7
    add-int/lit8 v5, v5, 2
    goto :L5
  :L8
    add-int/2addr v3, v7
  .line 323
    div-int/lit8 v3, v3, 2
    const/16 v0, 128
    move v5, v4
    move v7, v5
  :L9
    const/4 v8, 7
    if-ge v5, v8, :L13
    and-int/lit8 v8, v5, 1
    if-nez v8, :L10
    move v8, v6
    goto :L11
  :L10
    move v8, v3
  :L11
    shr-int/lit8 v0, v0, 1
    add-int v9, p1, v5
  .line 330
    aget v9, v1, v9
    if-le v9, v8, :L12
    or-int/2addr v7, v0
  :L12
    add-int/lit8 v5, v5, 1
    goto :L9
  :L13
  .line 335
    sget-object p1, Lcom/google/zxing/oned/CodaBarReader;->CHARACTER_ENCODINGS:[I
    array-length v0, p1
    if-ge v4, v0, :L15
  .line 336
    aget p1, p1, v4
    if-ne p1, v7, :L14
    return v4
  :L14
    add-int/lit8 v4, v4, 1
    goto :L13
  :L15
    return v2
.end method

.method private validatePattern(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 18
    move-object/from16 v0, p0
    const/4 v1, 4
  .line 170
    new-array v2, v1, [I
    const/4 v3, 0
    aput v3, v2, v3
    const/4 v4, 1
    aput v3, v2, v4
    const/4 v5, 2
    aput v3, v2, v5
    const/4 v6, 3
    aput v3, v2, v6
  .line 171
    new-array v7, v1, [I
    aput v3, v7, v3
    aput v3, v7, v4
    aput v3, v7, v5
    aput v3, v7, v6
  .line 172
    iget-object v6, v0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->length()I
    move-result v6
    sub-int/2addr v6, v4
    move/from16 v9, p1
    move v8, v3
  :L0
    const/4 v10, 6
    if-gt v8, v6, :L3
  .line 178
    sget-object v11, Lcom/google/zxing/oned/CodaBarReader;->CHARACTER_ENCODINGS:[I
    iget-object v12, v0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { v12, v8 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v12
    aget v11, v11, v12
  :L1
    if-ltz v10, :L2
    and-int/lit8 v12, v10, 1
    and-int/lit8 v13, v11, 1
    mul-int/2addr v13, v5
    add-int/2addr v12, v13
  .line 183
    aget v13, v2, v12
    iget-object v14, v0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    add-int v15, v9, v10
    aget v14, v14, v15
    add-int/2addr v13, v14
    aput v13, v2, v12
  .line 184
    aget v13, v7, v12
    add-int/2addr v13, v4
    aput v13, v7, v12
    shr-int/2addr v11, v4
    add-int/lit8 v10, v10, -1
    goto :L1
  :L2
    add-int/lit8 v9, v9, 8
    add-int/lit8 v8, v8, 1
    goto :L0
  :L3
  .line 192
    new-array v4, v1, [F
  .line 193
    new-array v1, v1, [F
    move v8, v3
  :L4
    if-ge v8, v5, :L5
    const/4 v9, 0
  .line 198
    aput v9, v1, v8
    add-int/lit8 v9, v8, 2
  .line 199
    aget v11, v2, v8
    int-to-float v11, v11
    aget v12, v7, v8
    int-to-float v12, v12
    div-float/2addr v11, v12
    aget v12, v2, v9
    int-to-float v13, v12
    aget v14, v7, v9
    int-to-float v15, v14
    div-float/2addr v13, v15
    add-float/2addr v11, v13
    const/high16 v13, 16384
    div-float/2addr v11, v13
    aput v11, v1, v9
  .line 200
    aput v11, v4, v8
    int-to-float v11, v12
    mul-float/2addr v11, v13
    const/high16 v12, 16320
    add-float/2addr v11, v12
    int-to-float v12, v14
    div-float/2addr v11, v12
  .line 201
    aput v11, v4, v9
    add-int/lit8 v8, v8, 1
    goto :L4
  :L5
    move/from16 v2, p1
  :L6
    if-gt v3, v6, :L10
  .line 207
    sget-object v7, Lcom/google/zxing/oned/CodaBarReader;->CHARACTER_ENCODINGS:[I
    iget-object v8, v0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { v8, v3 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v8
    aget v7, v7, v8
    move v8, v10
  :L7
    if-ltz v8, :L9
    and-int/lit8 v9, v8, 1
    and-int/lit8 v11, v7, 1
    mul-int/2addr v11, v5
    add-int/2addr v9, v11
  .line 212
    iget-object v11, v0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    add-int v12, v2, v8
    aget v11, v11, v12
    int-to-float v11, v11
  .line 213
    aget v12, v1, v9
    cmpg-float v12, v11, v12
    if-ltz v12, :L8
    aget v9, v4, v9
    cmpl-float v9, v11, v9
    if-gtz v9, :L8
    shr-int/lit8 v7, v7, 1
    add-int/lit8 v8, v8, -1
    goto :L7
  :L8
  .line 214
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v1
    throw v1
  :L9
    add-int/lit8 v2, v2, 8
    add-int/lit8 v3, v3, 1
    goto :L6
  :L10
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
  .registers 14
  .line 83
    iget-object v0, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    const/4 v1, 0
    invoke-static { v0, v1 }, Ljava/util/Arrays;->fill([II)V
  .line 84
    invoke-direct { p0, p2 }, Lcom/google/zxing/oned/CodaBarReader;->setCounters(Lcom/google/zxing/common/BitArray;)V
  .line 85
    invoke-direct { p0 }, Lcom/google/zxing/oned/CodaBarReader;->findStartPattern()I
    move-result p2
  .line 88
    iget-object v0, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->setLength(I)V
    move v0, p2
  :L0
  .line 90
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/CodaBarReader;->toNarrowWidePattern(I)I
    move-result v2
    const/4 v3, -1
    if-eq v2, v3, :L19
  .line 97
    iget-object v4, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    int-to-char v5, v2
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v4, v0, 8
  .line 100
    iget-object v5, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->length()I
    move-result v5
    const/4 v6, 1
    if-le v5, v6, :L1
    sget-object v5, Lcom/google/zxing/oned/CodaBarReader;->STARTEND_ENCODING:[C
    sget-object v7, Lcom/google/zxing/oned/CodaBarReader;->ALPHABET:[C
    aget-char v2, v7, v2
  .line 101
    invoke-static { v5, v2 }, Lcom/google/zxing/oned/CodaBarReader;->arrayContains([CC)Z
    move-result v2
    if-eqz v2, :L1
    goto :L2
  :L1
  .line 104
    iget v2, p0, Lcom/google/zxing/oned/CodaBarReader;->counterLength:I
    if-lt v4, v2, :L18
  :L2
  .line 107
    iget-object v2, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    add-int/lit8 v0, v0, 7
    aget v2, v2, v0
    const/4 v5, -8
    move v7, v1
  :L3
    if-ge v5, v3, :L4
  .line 110
    iget-object v8, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    add-int v9, v4, v5
    aget v8, v8, v9
    add-int/2addr v7, v8
    add-int/lit8 v5, v5, 1
    goto :L3
  :L4
  .line 116
    iget v3, p0, Lcom/google/zxing/oned/CodaBarReader;->counterLength:I
    const/4 v5, 2
    if-ge v4, v3, :L6
    div-int/2addr v7, v5
    if-lt v2, v7, :L5
    goto :L6
  :L5
  .line 117
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L6
  .line 120
    invoke-direct { p0, p2 }, Lcom/google/zxing/oned/CodaBarReader;->validatePattern(I)V
    move v2, v1
  :L7
  .line 123
    iget-object v3, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    if-ge v2, v3, :L8
  .line 124
    iget-object v3, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    sget-object v4, Lcom/google/zxing/oned/CodaBarReader;->ALPHABET:[C
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v7
    aget-char v4, v4, v7
    invoke-virtual { v3, v2, v4 }, Ljava/lang/StringBuilder;->setCharAt(IC)V
    add-int/lit8 v2, v2, 1
    goto :L7
  :L8
  .line 127
    iget-object v2, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v2
  .line 128
    sget-object v3, Lcom/google/zxing/oned/CodaBarReader;->STARTEND_ENCODING:[C
    invoke-static { v3, v2 }, Lcom/google/zxing/oned/CodaBarReader;->arrayContains([CC)Z
    move-result v2
    if-eqz v2, :L17
  .line 131
    iget-object v2, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->length()I
    move-result v4
    sub-int/2addr v4, v6
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v2
  .line 132
    invoke-static { v3, v2 }, Lcom/google/zxing/oned/CodaBarReader;->arrayContains([CC)Z
    move-result v2
    if-eqz v2, :L16
  .line 137
    iget-object v2, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    const/4 v3, 3
    if-le v2, v3, :L15
    if-eqz p3, :L9
  .line 142
    sget-object v2, Lcom/google/zxing/DecodeHintType;->RETURN_CODABAR_START_END:Lcom/google/zxing/DecodeHintType;
    invoke-interface { p3, v2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result p3
    if-nez p3, :L10
  :L9
  .line 143
    iget-object p3, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->length()I
    move-result v2
    sub-int/2addr v2, v6
    invoke-virtual { p3, v2 }, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;
  .line 144
    iget-object p3, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
    invoke-virtual { p3, v1 }, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;
  :L10
    move p3, v1
    move v2, p3
  :L11
    if-ge p3, p2, :L12
  .line 149
    iget-object v3, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    aget v3, v3, p3
    add-int/2addr v2, v3
    add-int/lit8 p3, p3, 1
    goto :L11
  :L12
    int-to-float p3, v2
  :L13
    if-ge p2, v0, :L14
  .line 153
    iget-object v3, p0, Lcom/google/zxing/oned/CodaBarReader;->counters:[I
    aget v3, v3, p2
    add-int/2addr v2, v3
    add-int/lit8 p2, p2, 1
    goto :L13
  :L14
    int-to-float p2, v2
  .line 157
    new-instance v0, Lcom/google/zxing/Result;
    iget-object v2, p0, Lcom/google/zxing/oned/CodaBarReader;->decodeRowResult:Ljava/lang/StringBuilder;
  .line 158
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    new-array v3, v5, [Lcom/google/zxing/ResultPoint;
    new-instance v4, Lcom/google/zxing/ResultPoint;
    int-to-float p1, p1
    invoke-direct { v4, p3, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v4, v3, v1
    new-instance p3, Lcom/google/zxing/ResultPoint;
    invoke-direct { p3, p2, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object p3, v3, v6
    sget-object p1, Lcom/google/zxing/BarcodeFormat;->CODABAR:Lcom/google/zxing/BarcodeFormat;
    const/4 p2, 0
    invoke-direct { v0, v2, p2, v3, p1 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 164
    sget-object p1, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    const-string p2, "]F0"
    invoke-virtual { v0, p1, p2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
    return-object v0
  :L15
  .line 139
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L16
  .line 133
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L17
  .line 129
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L18
    move v0, v4
    goto/16 :L0
  :L19
  .line 92
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method
