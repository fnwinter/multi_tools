.class public final Lcom/google/zxing/aztec/encoder/Encoder;
.super Ljava/lang/Object;
.source "Encoder.java"

.field public final static DEFAULT_AZTEC_LAYERS:I = 0

.field public final static DEFAULT_EC_PERCENT:I = 33

.field private final static MAX_NB_BITS:I = 32

.field private final static MAX_NB_BITS_COMPACT:I = 4

.field private final static WORD_SIZE:[I

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 33
  .line 39
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/aztec/encoder/Encoder;->WORD_SIZE:[I
    return-void
  :L0
  .array-data 4
    4t 0t 0t 0t
    6t 0t 0t 0t
    6t 0t 0t 0t
    8t 0t 0t 0t
    8t 0t 0t 0t
    8t 0t 0t 0t
    8t 0t 0t 0t
    8t 0t 0t 0t
    8t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    10t 0t 0t 0t
    12t 0t 0t 0t
    12t 0t 0t 0t
    12t 0t 0t 0t
    12t 0t 0t 0t
    12t 0t 0t 0t
    12t 0t 0t 0t
    12t 0t 0t 0t
    12t 0t 0t 0t
    12t 0t 0t 0t
    12t 0t 0t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static bitsToWords(Lcom/google/zxing/common/BitArray;II)[I
  .registers 10
  .line 346
    new-array p2, p2, [I
  .line 349
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    div-int/2addr v0, p1
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L5
    move v3, v1
    move v4, v3
  :L1
    if-ge v3, p1, :L4
    mul-int v5, v2, p1
    add-int/2addr v5, v3
  .line 352
    invoke-virtual { p0, v5 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v5
    if-eqz v5, :L2
    sub-int v5, p1, v3
    const/4 v6, 1
    sub-int/2addr v5, v6
    shl-int v5, v6, v5
    goto :L3
  :L2
    move v5, v1
  :L3
    or-int/2addr v4, v5
    add-int/lit8 v3, v3, 1
    goto :L1
  :L4
  .line 354
    aput v4, p2, v2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L5
    return-object p2
.end method

.method private static drawBullsEye(Lcom/google/zxing/common/BitMatrix;II)V
  .registers 7
    const/4 v0, 0
  :L0
    if-ge v0, p2, :L3
    sub-int v1, p1, v0
    move v2, v1
  :L1
    add-int v3, p1, v0
    if-gt v2, v3, :L2
  .line 264
    invoke-virtual { p0, v2, v1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  .line 265
    invoke-virtual { p0, v2, v3 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  .line 266
    invoke-virtual { p0, v1, v2 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  .line 267
    invoke-virtual { p0, v3, v2 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    add-int/lit8 v0, v0, 2
    goto :L0
  :L3
    sub-int v0, p1, p2
  .line 270
    invoke-virtual { p0, v0, v0 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
    add-int/lit8 v1, v0, 1
  .line 271
    invoke-virtual { p0, v1, v0 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  .line 272
    invoke-virtual { p0, v0, v1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
    add-int/2addr p1, p2
  .line 273
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  .line 274
    invoke-virtual { p0, p1, v1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
    add-int/lit8 p2, p1, -1
  .line 275
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
    return-void
.end method

.method private static drawModeMessage(Lcom/google/zxing/common/BitMatrix;ZILcom/google/zxing/common/BitArray;)V
  .registers 6
  .line 293
    div-int/lit8 p2, p2, 2
    const/4 v0, 0
    if-eqz p1, :L5
  :L0
    const/4 p1, 7
    if-ge v0, p1, :L10
    add-int/lit8 p1, p2, -3
    add-int/2addr p1, v0
  .line 297
    invoke-virtual { p3, v0 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L1
    add-int/lit8 v1, p2, -5
  .line 298
    invoke-virtual { p0, p1, v1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L1
    add-int/lit8 v1, v0, 7
  .line 300
    invoke-virtual { p3, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L2
    add-int/lit8 v1, p2, 5
  .line 301
    invoke-virtual { p0, v1, p1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L2
    rsub-int/lit8 v1, v0, 20
  .line 303
    invoke-virtual { p3, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L3
    add-int/lit8 v1, p2, 5
  .line 304
    invoke-virtual { p0, p1, v1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L3
    rsub-int/lit8 v1, v0, 27
  .line 306
    invoke-virtual { p3, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L4
    add-int/lit8 v1, p2, -5
  .line 307
    invoke-virtual { p0, v1, p1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L4
    add-int/lit8 v0, v0, 1
    goto :L0
  :L5
    const/16 p1, 10
    if-ge v0, p1, :L10
    add-int/lit8 p1, p2, -5
    add-int/2addr p1, v0
  .line 312
    div-int/lit8 v1, v0, 5
    add-int/2addr p1, v1
  .line 313
    invoke-virtual { p3, v0 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L6
    add-int/lit8 v1, p2, -7
  .line 314
    invoke-virtual { p0, p1, v1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L6
    add-int/lit8 v1, v0, 10
  .line 316
    invoke-virtual { p3, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L7
    add-int/lit8 v1, p2, 7
  .line 317
    invoke-virtual { p0, v1, p1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L7
    rsub-int/lit8 v1, v0, 29
  .line 319
    invoke-virtual { p3, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L8
    add-int/lit8 v1, p2, 7
  .line 320
    invoke-virtual { p0, p1, v1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L8
    rsub-int/lit8 v1, v0, 39
  .line 322
    invoke-virtual { p3, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L9
    add-int/lit8 v1, p2, -7
  .line 323
    invoke-virtual { p0, v1, p1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L9
    add-int/lit8 v0, v0, 1
    goto :L5
  :L10
    return-void
.end method

.method public static encode(Ljava/lang/String;)Lcom/google/zxing/aztec/encoder/AztecCode;
  .registers 2
  .line 54
    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
    invoke-static { p0 }, Lcom/google/zxing/aztec/encoder/Encoder;->encode([B)Lcom/google/zxing/aztec/encoder/AztecCode;
    move-result-object p0
    return-object p0
.end method

.method public static encode(Ljava/lang/String;II)Lcom/google/zxing/aztec/encoder/AztecCode;
  .registers 4
  .line 67
    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
    const/4 v0, 0
    invoke-static { p0, p1, p2, v0 }, Lcom/google/zxing/aztec/encoder/Encoder;->encode([BIILjava/nio/charset/Charset;)Lcom/google/zxing/aztec/encoder/AztecCode;
    move-result-object p0
    return-object p0
.end method

.method public static encode(Ljava/lang/String;IILjava/nio/charset/Charset;)Lcom/google/zxing/aztec/encoder/AztecCode;
  .registers 5
    if-eqz p3, :L0
    move-object v0, p3
    goto :L1
  :L0
  .line 83
    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
  :L1
    invoke-virtual { p0, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p0
  .line 84
    invoke-static { p0, p1, p2, p3 }, Lcom/google/zxing/aztec/encoder/Encoder;->encode([BIILjava/nio/charset/Charset;)Lcom/google/zxing/aztec/encoder/AztecCode;
    move-result-object p0
    return-object p0
.end method

.method public static encode([B)Lcom/google/zxing/aztec/encoder/AztecCode;
  .registers 4
    const/4 v0, 0
    const/4 v1, 0
    const/16 v2, 33
  .line 94
    invoke-static { p0, v2, v0, v1 }, Lcom/google/zxing/aztec/encoder/Encoder;->encode([BIILjava/nio/charset/Charset;)Lcom/google/zxing/aztec/encoder/AztecCode;
    move-result-object p0
    return-object p0
.end method

.method public static encode([BII)Lcom/google/zxing/aztec/encoder/AztecCode;
  .registers 4
    const/4 v0, 0
  .line 107
    invoke-static { p0, p1, p2, v0 }, Lcom/google/zxing/aztec/encoder/Encoder;->encode([BIILjava/nio/charset/Charset;)Lcom/google/zxing/aztec/encoder/AztecCode;
    move-result-object p0
    return-object p0
.end method

.method public static encode([BIILjava/nio/charset/Charset;)Lcom/google/zxing/aztec/encoder/AztecCode;
  .registers 24
  .line 123
    new-instance v0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;
    move-object/from16 v1, p0
    move-object/from16 v2, p3
    invoke-direct { v0, v1, v2 }, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;-><init>([BLjava/nio/charset/Charset;)V
    invoke-virtual { v0 }, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->encode()Lcom/google/zxing/common/BitArray;
    move-result-object v0
  .line 126
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    mul-int v1, v1, p1
    div-int/lit8 v1, v1, 100
    const/16 v2, 11
    add-int/2addr v1, v2
  .line 127
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v3
    add-int/2addr v3, v1
    const/16 v4, 32
    const/4 v5, 4
    const/4 v7, 1
    if-eqz p2, :L6
    if-gez p2, :L0
    move v3, v7
    goto :L1
  :L0
    const/4 v3, 0
  :L1
  .line 135
    invoke-static/range { p2 .. p2 }, Ljava/lang/Math;->abs(I)I
    move-result v8
    if-eqz v3, :L2
    move v4, v5
  :L2
    if-gt v8, v4, :L5
  .line 140
    invoke-static { v8, v3 }, Lcom/google/zxing/aztec/encoder/Encoder;->totalBitsInLayer(IZ)I
    move-result v4
  .line 141
    sget-object v9, Lcom/google/zxing/aztec/encoder/Encoder;->WORD_SIZE:[I
    aget v9, v9, v8
  .line 142
    rem-int v10, v4, v9
    sub-int v10, v4, v10
  .line 143
    invoke-static { v0, v9 }, Lcom/google/zxing/aztec/encoder/Encoder;->stuffBits(Lcom/google/zxing/common/BitArray;I)Lcom/google/zxing/common/BitArray;
    move-result-object v0
  .line 144
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v11
    add-int/2addr v11, v1
    const-string v1, "Data to large for user specified layer"
    if-gt v11, v10, :L4
    if-eqz v3, :L17
  .line 147
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v10
    mul-int/lit8 v11, v9, 64
    if-gt v10, v11, :L3
    goto/16 :L17
  :L3
  .line 149
    new-instance v0, Ljava/lang/IllegalArgumentException;
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L4
  .line 145
    new-instance v0, Ljava/lang/IllegalArgumentException;
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L5
  .line 137
    new-instance v0, Ljava/lang/IllegalArgumentException;
  .line 138
    invoke-static/range { p2 .. p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    const-string v2, "Illegal value %s for layers"
    invoke-static { v2, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L6
    const/4 v8, 0
    const/4 v9, 0
    const/4 v10, 0
  :L7
    if-gt v9, v4, :L44
    const/4 v11, 3
    if-gt v9, v11, :L8
    move v11, v7
    goto :L9
  :L8
    const/4 v11, 0
  :L9
    if-eqz v11, :L10
    add-int/lit8 v12, v9, 1
    goto :L11
  :L10
    move v12, v9
  :L11
  .line 163
    invoke-static { v12, v11 }, Lcom/google/zxing/aztec/encoder/Encoder;->totalBitsInLayer(IZ)I
    move-result v13
    if-le v3, v13, :L13
  :L12
    move/from16 v18, v7
    goto/16 :L43
  :L13
    if-eqz v8, :L14
  .line 169
    sget-object v14, Lcom/google/zxing/aztec/encoder/Encoder;->WORD_SIZE:[I
    aget v14, v14, v12
    if-eq v10, v14, :L15
  :L14
  .line 170
    sget-object v8, Lcom/google/zxing/aztec/encoder/Encoder;->WORD_SIZE:[I
    aget v8, v8, v12
  .line 171
    invoke-static { v0, v8 }, Lcom/google/zxing/aztec/encoder/Encoder;->stuffBits(Lcom/google/zxing/common/BitArray;I)Lcom/google/zxing/common/BitArray;
    move-result-object v10
    move-object/from16 v19, v10
    move v10, v8
    move-object/from16 v8, v19
  :L15
  .line 173
    rem-int v14, v13, v10
    sub-int v14, v13, v14
    if-eqz v11, :L16
  .line 174
    invoke-virtual { v8 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v15
    mul-int/lit8 v2, v10, 64
    if-le v15, v2, :L16
    goto :L12
  :L16
  .line 178
    invoke-virtual { v8 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v2
    add-int/2addr v2, v1
    if-gt v2, v14, :L12
    move-object v0, v8
    move v9, v10
    move v3, v11
    move v8, v12
    move v4, v13
  :L17
  .line 183
    invoke-static { v0, v4, v9 }, Lcom/google/zxing/aztec/encoder/Encoder;->generateCheckWords(Lcom/google/zxing/common/BitArray;II)Lcom/google/zxing/common/BitArray;
    move-result-object v1
  .line 186
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    div-int/2addr v0, v9
  .line 187
    invoke-static { v3, v8, v0 }, Lcom/google/zxing/aztec/encoder/Encoder;->generateModeMessage(ZII)Lcom/google/zxing/common/BitArray;
    move-result-object v2
    if-eqz v3, :L18
    const/16 v4, 11
    goto :L19
  :L18
    const/16 v4, 14
  :L19
    mul-int/lit8 v9, v8, 4
    add-int/2addr v4, v9
  .line 191
    new-array v9, v4, [I
    const/4 v10, 2
    if-eqz v3, :L22
    const/4 v11, 0
  :L20
    if-ge v11, v4, :L21
  .line 197
    aput v11, v9, v11
    add-int/lit8 v11, v11, 1
    goto :L20
  :L21
    move v11, v4
    goto :L24
  :L22
    add-int/lit8 v11, v4, 1
  .line 200
    div-int/lit8 v12, v4, 2
    add-int/lit8 v13, v12, -1
    div-int/lit8 v13, v13, 15
    mul-int/2addr v13, v10
    add-int/2addr v11, v13
  .line 202
    div-int/lit8 v13, v11, 2
    const/4 v14, 0
  :L23
    if-ge v14, v12, :L24
  .line 204
    div-int/lit8 v15, v14, 15
    add-int/2addr v15, v14
    sub-int v16, v12, v14
    add-int/lit8 v16, v16, -1
    sub-int v17, v13, v15
    add-int/lit8 v17, v17, -1
  .line 205
    aput v17, v9, v16
    add-int v16, v12, v14
    add-int/2addr v15, v13
    add-int/2addr v15, v7
  .line 206
    aput v15, v9, v16
    add-int/lit8 v14, v14, 1
    goto :L23
  :L24
  .line 209
    new-instance v12, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v12, v11 }, Lcom/google/zxing/common/BitMatrix;-><init>(I)V
    const/4 v13, 0
    const/4 v14, 0
  :L25
    if-ge v13, v8, :L37
    sub-int v15, v8, v13
    mul-int/2addr v15, v5
    if-eqz v3, :L26
    const/16 v16, 9
    goto :L27
  :L26
    const/16 v16, 12
  :L27
    add-int v15, v15, v16
    const/4 v5, 0
  :L28
    if-ge v5, v15, :L36
    mul-int/lit8 v16, v5, 2
    const/4 v6, 0
  :L29
    if-ge v6, v10, :L35
    add-int v17, v14, v16
    move/from16 v18, v7
    add-int v7, v17, v6
  .line 217
    invoke-virtual { v1, v7 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v7
    if-eqz v7, :L30
    mul-int/lit8 v7, v13, 2
    add-int v17, v7, v6
    move/from16 p0, v10
  .line 218
    aget v10, v9, v17
    add-int/2addr v7, v5
    aget v7, v9, v7
    invoke-virtual { v12, v10, v7 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
    goto :L31
  :L30
    move/from16 p0, v10
  :L31
    mul-int/lit8 v7, v15, 2
    add-int/2addr v7, v14
    add-int v7, v7, v16
    add-int/2addr v7, v6
  .line 220
    invoke-virtual { v1, v7 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v7
    if-eqz v7, :L32
    mul-int/lit8 v7, v13, 2
    add-int v10, v7, v5
  .line 221
    aget v10, v9, v10
    add-int/lit8 v17, v4, -1
    sub-int v17, v17, v7
    sub-int v17, v17, v6
    aget v7, v9, v17
    invoke-virtual { v12, v10, v7 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L32
    mul-int/lit8 v7, v15, 4
    add-int/2addr v7, v14
    add-int v7, v7, v16
    add-int/2addr v7, v6
  .line 223
    invoke-virtual { v1, v7 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v7
    if-eqz v7, :L33
    add-int/lit8 v7, v4, -1
    mul-int/lit8 v10, v13, 2
    sub-int/2addr v7, v10
    sub-int v10, v7, v6
  .line 224
    aget v10, v9, v10
    sub-int/2addr v7, v5
    aget v7, v9, v7
    invoke-virtual { v12, v10, v7 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L33
    mul-int/lit8 v7, v15, 6
    add-int/2addr v7, v14
    add-int v7, v7, v16
    add-int/2addr v7, v6
  .line 226
    invoke-virtual { v1, v7 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v7
    if-eqz v7, :L34
    add-int/lit8 v7, v4, -1
    mul-int/lit8 v10, v13, 2
    sub-int/2addr v7, v10
    sub-int/2addr v7, v5
  .line 227
    aget v7, v9, v7
    add-int/2addr v10, v6
    aget v10, v9, v10
    invoke-virtual { v12, v7, v10 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L34
    add-int/lit8 v6, v6, 1
    move/from16 v10, p0
    move/from16 v7, v18
    goto :L29
  :L35
    move/from16 v18, v7
    move/from16 p0, v10
    add-int/lit8 v5, v5, 1
    goto/16 :L28
  :L36
    move/from16 v18, v7
    move/from16 p0, v10
    mul-int/lit8 v15, v15, 8
    add-int/2addr v14, v15
    add-int/lit8 v13, v13, 1
    const/4 v5, 4
    goto/16 :L25
  :L37
    move/from16 v18, v7
    move/from16 p0, v10
  .line 235
    invoke-static { v12, v3, v11, v2 }, Lcom/google/zxing/aztec/encoder/Encoder;->drawModeMessage(Lcom/google/zxing/common/BitMatrix;ZILcom/google/zxing/common/BitArray;)V
    if-eqz v3, :L38
  .line 239
    div-int/lit8 v1, v11, 2
    const/4 v2, 5
    invoke-static { v12, v1, v2 }, Lcom/google/zxing/aztec/encoder/Encoder;->drawBullsEye(Lcom/google/zxing/common/BitMatrix;II)V
    goto :L42
  :L38
  .line 241
    div-int/lit8 v1, v11, 2
    const/4 v2, 7
    invoke-static { v12, v1, v2 }, Lcom/google/zxing/aztec/encoder/Encoder;->drawBullsEye(Lcom/google/zxing/common/BitMatrix;II)V
    const/4 v2, 0
    const/4 v6, 0
  :L39
  .line 242
    div-int/lit8 v5, v4, 2
    add-int/lit8 v5, v5, -1
    if-ge v6, v5, :L42
    and-int/lit8 v5, v1, 1
  :L40
    if-ge v5, v11, :L41
    sub-int v7, v1, v2
  .line 244
    invoke-virtual { v12, v7, v5 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
    add-int v9, v1, v2
  .line 245
    invoke-virtual { v12, v9, v5 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  .line 246
    invoke-virtual { v12, v5, v7 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  .line 247
    invoke-virtual { v12, v5, v9 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
    add-int/lit8 v5, v5, 2
    goto :L40
  :L41
    add-int/lit8 v6, v6, 15
    add-int/lit8 v2, v2, 16
    goto :L39
  :L42
  .line 252
    new-instance v1, Lcom/google/zxing/aztec/encoder/AztecCode;
    invoke-direct { v1 }, Lcom/google/zxing/aztec/encoder/AztecCode;-><init>()V
  .line 253
    invoke-virtual { v1, v3 }, Lcom/google/zxing/aztec/encoder/AztecCode;->setCompact(Z)V
  .line 254
    invoke-virtual { v1, v11 }, Lcom/google/zxing/aztec/encoder/AztecCode;->setSize(I)V
  .line 255
    invoke-virtual { v1, v8 }, Lcom/google/zxing/aztec/encoder/AztecCode;->setLayers(I)V
  .line 256
    invoke-virtual { v1, v0 }, Lcom/google/zxing/aztec/encoder/AztecCode;->setCodeWords(I)V
  .line 257
    invoke-virtual { v1, v12 }, Lcom/google/zxing/aztec/encoder/AztecCode;->setMatrix(Lcom/google/zxing/common/BitMatrix;)V
    return-object v1
  :L43
    add-int/lit8 v9, v9, 1
    move/from16 v7, v18
    const/16 v2, 11
    const/4 v5, 4
    goto/16 :L7
  :L44
  .line 159
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "Data too large for an Aztec code"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static generateCheckWords(Lcom/google/zxing/common/BitArray;II)Lcom/google/zxing/common/BitArray;
  .registers 6
  .line 331
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    div-int/2addr v0, p2
  .line 332
    new-instance v1, Lcom/google/zxing/common/reedsolomon/ReedSolomonEncoder;
    invoke-static { p2 }, Lcom/google/zxing/aztec/encoder/Encoder;->getGF(I)Lcom/google/zxing/common/reedsolomon/GenericGF;
    move-result-object v2
    invoke-direct { v1, v2 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonEncoder;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;)V
  .line 333
    div-int v2, p1, p2
  .line 334
    invoke-static { p0, p2, v2 }, Lcom/google/zxing/aztec/encoder/Encoder;->bitsToWords(Lcom/google/zxing/common/BitArray;II)[I
    move-result-object p0
    sub-int/2addr v2, v0
  .line 335
    invoke-virtual { v1, p0, v2 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonEncoder;->encode([II)V
  .line 336
    rem-int/2addr p1, p2
  .line 337
    new-instance v0, Lcom/google/zxing/common/BitArray;
    invoke-direct { v0 }, Lcom/google/zxing/common/BitArray;-><init>()V
    const/4 v1, 0
  .line 338
    invoke-virtual { v0, v1, p1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
  .line 339
    array-length p1, p0
  :L0
    if-ge v1, p1, :L1
    aget v2, p0, v1
  .line 340
    invoke-virtual { v0, v2, p2 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-object v0
.end method

.method static generateModeMessage(ZII)Lcom/google/zxing/common/BitArray;
  .registers 5
  .line 279
    new-instance v0, Lcom/google/zxing/common/BitArray;
    invoke-direct { v0 }, Lcom/google/zxing/common/BitArray;-><init>()V
    const/4 v1, 4
    if-eqz p0, :L0
    add-int/lit8 p1, p1, -1
    const/4 p0, 2
  .line 281
    invoke-virtual { v0, p1, p0 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    add-int/lit8 p2, p2, -1
    const/4 p0, 6
  .line 282
    invoke-virtual { v0, p2, p0 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    const/16 p0, 28
  .line 283
    invoke-static { v0, p0, v1 }, Lcom/google/zxing/aztec/encoder/Encoder;->generateCheckWords(Lcom/google/zxing/common/BitArray;II)Lcom/google/zxing/common/BitArray;
    move-result-object p0
    return-object p0
  :L0
    add-int/lit8 p1, p1, -1
    const/4 p0, 5
  .line 285
    invoke-virtual { v0, p1, p0 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    add-int/lit8 p2, p2, -1
    const/16 p0, 11
  .line 286
    invoke-virtual { v0, p2, p0 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    const/16 p0, 40
  .line 287
    invoke-static { v0, p0, v1 }, Lcom/google/zxing/aztec/encoder/Encoder;->generateCheckWords(Lcom/google/zxing/common/BitArray;II)Lcom/google/zxing/common/BitArray;
    move-result-object p0
    return-object p0
.end method

.method private static getGF(I)Lcom/google/zxing/common/reedsolomon/GenericGF;
  .registers 4
    const/4 v0, 4
    if-eq p0, v0, :L4
    const/4 v0, 6
    if-eq p0, v0, :L3
    const/16 v0, 8
    if-eq p0, v0, :L2
    const/16 v0, 10
    if-eq p0, v0, :L1
    const/16 v0, 12
    if-ne p0, v0, :L0
  .line 370
    sget-object p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_DATA_12:Lcom/google/zxing/common/reedsolomon/GenericGF;
    return-object p0
  :L0
  .line 372
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unsupported word size "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 368
    sget-object p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_DATA_10:Lcom/google/zxing/common/reedsolomon/GenericGF;
    return-object p0
  :L2
  .line 366
    sget-object p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_DATA_8:Lcom/google/zxing/common/reedsolomon/GenericGF;
    return-object p0
  :L3
  .line 364
    sget-object p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_DATA_6:Lcom/google/zxing/common/reedsolomon/GenericGF;
    return-object p0
  :L4
  .line 362
    sget-object p0, Lcom/google/zxing/common/reedsolomon/GenericGF;->AZTEC_PARAM:Lcom/google/zxing/common/reedsolomon/GenericGF;
    return-object p0
.end method

.method static stuffBits(Lcom/google/zxing/common/BitArray;I)Lcom/google/zxing/common/BitArray;
  .registers 11
  .line 377
    new-instance v0, Lcom/google/zxing/common/BitArray;
    invoke-direct { v0 }, Lcom/google/zxing/common/BitArray;-><init>()V
  .line 379
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    const/4 v2, 1
    shl-int v3, v2, p1
    add-int/lit8 v3, v3, -2
    const/4 v4, 0
    move v5, v4
  :L0
    if-ge v5, v1, :L9
    move v6, v4
    move v7, v6
  :L1
    if-ge v6, p1, :L4
    add-int v8, v5, v6
    if-ge v8, v1, :L2
  .line 384
    invoke-virtual { p0, v8 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v8
    if-eqz v8, :L3
  :L2
    add-int/lit8 v8, p1, -1
    sub-int/2addr v8, v6
    shl-int v8, v2, v8
    or-int/2addr v7, v8
  :L3
    add-int/lit8 v6, v6, 1
    goto :L1
  :L4
    and-int v6, v7, v3
    if-ne v6, v3, :L6
  .line 389
    invoke-virtual { v0, v6, p1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
  :L5
    add-int/lit8 v5, v5, -1
    goto :L8
  :L6
    if-nez v6, :L7
    or-int/lit8 v6, v7, 1
  .line 392
    invoke-virtual { v0, v6, p1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    goto :L5
  :L7
  .line 395
    invoke-virtual { v0, v7, p1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
  :L8
    add-int/2addr v5, p1
    goto :L0
  :L9
    return-object v0
.end method

.method private static totalBitsInLayer(IZ)I
  .registers 3
    if-eqz p1, :L0
    const/16 p1, 88
    goto :L1
  :L0
    const/16 p1, 112
  :L1
    mul-int/lit8 v0, p0, 16
    add-int/2addr p1, v0
    mul-int/2addr p1, p0
    return p1
.end method
