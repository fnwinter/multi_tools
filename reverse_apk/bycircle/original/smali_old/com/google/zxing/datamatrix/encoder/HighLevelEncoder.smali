.class public final Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;
.super Ljava/lang/Object;
.source "HighLevelEncoder.java"

.field final static ASCII_ENCODATION:I = 0

.field final static BASE256_ENCODATION:I = 5

.field final static C40_ENCODATION:I = 1

.field final static C40_UNLATCH:C = '\u00fe'

.field final static EDIFACT_ENCODATION:I = 4

.field final static LATCH_TO_ANSIX12:C = '\u00ee'

.field final static LATCH_TO_BASE256:C = '\u00e7'

.field final static LATCH_TO_C40:C = '\u00e6'

.field final static LATCH_TO_EDIFACT:C = '\u00f0'

.field final static LATCH_TO_TEXT:C = '\u00ef'

.field private final static MACRO_05:C = '\u00ec'

.field final static MACRO_05_HEADER:Ljava/lang/String; = "[)>\u001e05\u001d"

.field private final static MACRO_06:C = '\u00ed'

.field final static MACRO_06_HEADER:Ljava/lang/String; = "[)>\u001e06\u001d"

.field final static MACRO_TRAILER:Ljava/lang/String; = "\u001e\u0004"

.field private final static PAD:C = '\u0081'

.field final static TEXT_ENCODATION:I = 2

.field final static UPPER_SHIFT:C = '\u00eb'

.field final static X12_ENCODATION:I = 3

.field final static X12_UNLATCH:C = '\u00fe'

.method private constructor <init>()V
  .registers 1
  .line 111
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static determineConsecutiveDigitCount(Ljava/lang/CharSequence;I)I
  .registers 5
  .line 470
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    move v1, p1
  :L0
    if-ge v1, v0, :L1
  .line 472
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v2
    if-eqz v2, :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    sub-int/2addr v1, p1
    return v1
.end method

.method public static encodeHighLevel(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 128
    sget-object v0, Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;->FORCE_NONE:Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;
    const/4 v1, 0
    const/4 v2, 0
    invoke-static { p0, v0, v1, v1, v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->encodeHighLevel(Ljava/lang/String;Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Lcom/google/zxing/Dimension;Lcom/google/zxing/Dimension;Z)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static encodeHighLevel(Ljava/lang/String;Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Lcom/google/zxing/Dimension;Lcom/google/zxing/Dimension;)Ljava/lang/String;
  .registers 5
    const/4 v0, 0
  .line 146
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->encodeHighLevel(Ljava/lang/String;Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Lcom/google/zxing/Dimension;Lcom/google/zxing/Dimension;Z)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static encodeHighLevel(Ljava/lang/String;Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;Lcom/google/zxing/Dimension;Lcom/google/zxing/Dimension;Z)Ljava/lang/String;
  .registers 13
  .line 166
    new-instance v0, Lcom/google/zxing/datamatrix/encoder/C40Encoder;
    invoke-direct { v0 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;-><init>()V
    const/4 v1, 6
  .line 167
    new-array v1, v1, [Lcom/google/zxing/datamatrix/encoder/Encoder;
    new-instance v2, Lcom/google/zxing/datamatrix/encoder/ASCIIEncoder;
    invoke-direct { v2 }, Lcom/google/zxing/datamatrix/encoder/ASCIIEncoder;-><init>()V
    const/4 v3, 0
    aput-object v2, v1, v3
    const/4 v2, 1
    aput-object v0, v1, v2
    new-instance v4, Lcom/google/zxing/datamatrix/encoder/TextEncoder;
    invoke-direct { v4 }, Lcom/google/zxing/datamatrix/encoder/TextEncoder;-><init>()V
    const/4 v5, 2
    aput-object v4, v1, v5
    new-instance v4, Lcom/google/zxing/datamatrix/encoder/X12Encoder;
    invoke-direct { v4 }, Lcom/google/zxing/datamatrix/encoder/X12Encoder;-><init>()V
    const/4 v6, 3
    aput-object v4, v1, v6
    new-instance v4, Lcom/google/zxing/datamatrix/encoder/EdifactEncoder;
    invoke-direct { v4 }, Lcom/google/zxing/datamatrix/encoder/EdifactEncoder;-><init>()V
    const/4 v6, 4
    aput-object v4, v1, v6
    new-instance v4, Lcom/google/zxing/datamatrix/encoder/Base256Encoder;
    invoke-direct { v4 }, Lcom/google/zxing/datamatrix/encoder/Base256Encoder;-><init>()V
    const/4 v7, 5
    aput-object v4, v1, v7
  .line 172
    new-instance v4, Lcom/google/zxing/datamatrix/encoder/EncoderContext;
    invoke-direct { v4, p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;-><init>(Ljava/lang/String;)V
  .line 173
    invoke-virtual { v4, p1 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->setSymbolShape(Lcom/google/zxing/datamatrix/encoder/SymbolShapeHint;)V
  .line 174
    invoke-virtual { v4, p2, p3 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->setSizeConstraints(Lcom/google/zxing/Dimension;Lcom/google/zxing/Dimension;)V
  .line 176
    const-string p1, "[)>\u001e05\u001d"
    invoke-virtual { p0, p1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p2
    const-string p3, "\u001e\u0004"
    if-eqz p2, :L0
    invoke-virtual { p0, p3 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result p2
    if-eqz p2, :L0
    const/16 p0, 236
  .line 177
    invoke-virtual { v4, p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  .line 178
    invoke-virtual { v4, v5 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->setSkipAtEnd(I)V
  .line 179
    iget p0, v4, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
    add-int/2addr p0, p1
    iput p0, v4, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    goto :L1
  :L0
  .line 180
    const-string p1, "[)>\u001e06\u001d"
    invoke-virtual { p0, p1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p2
    if-eqz p2, :L1
    invoke-virtual { p0, p3 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L1
    const/16 p0, 237
  .line 181
    invoke-virtual { v4, p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  .line 182
    invoke-virtual { v4, v5 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->setSkipAtEnd(I)V
  .line 183
    iget p0, v4, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
    add-int/2addr p0, p1
    iput p0, v4, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->pos:I
  :L1
    if-eqz p4, :L2
  .line 189
    invoke-virtual { v0, v4 }, Lcom/google/zxing/datamatrix/encoder/C40Encoder;->encodeMaximal(Lcom/google/zxing/datamatrix/encoder/EncoderContext;)V
  .line 190
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getNewEncoding()I
    move-result v3
  .line 191
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->resetEncoderSignal()V
  :L2
  .line 194
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->hasMoreCharacters()Z
    move-result p0
    if-eqz p0, :L3
  .line 195
    aget-object p0, v1, v3
    invoke-interface { p0, v4 }, Lcom/google/zxing/datamatrix/encoder/Encoder;->encode(Lcom/google/zxing/datamatrix/encoder/EncoderContext;)V
  .line 196
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getNewEncoding()I
    move-result p0
    if-ltz p0, :L2
  .line 197
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getNewEncoding()I
    move-result v3
  .line 198
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->resetEncoderSignal()V
    goto :L2
  :L3
  .line 201
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewordCount()I
    move-result p0
  .line 202
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->updateSymbolInfo()V
  .line 203
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getSymbolInfo()Lcom/google/zxing/datamatrix/encoder/SymbolInfo;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result p1
    if-ge p0, p1, :L4
    if-eqz v3, :L4
    if-eq v3, v7, :L4
    if-eq v3, v6, :L4
    const/16 p0, 254
  .line 208
    invoke-virtual { v4, p0 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->writeCodeword(C)V
  :L4
  .line 211
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewords()Ljava/lang/StringBuilder;
    move-result-object p0
  .line 212
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
    if-ge p2, p1, :L5
    const/16 p2, 129
  .line 213
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L5
  .line 215
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
    if-ge p2, p1, :L6
  .line 216
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->length()I
    move-result p2
    add-int/2addr p2, v2
    invoke-static { p2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->randomize253State(I)C
    move-result p2
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L5
  :L6
  .line 219
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/encoder/EncoderContext;->getCodewords()Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static findMinimums([F[II[B)I
  .registers 8
    const/4 v0, 0
    move v1, v0
  :L0
    const/4 v2, 6
    if-ge v1, v2, :L3
  .line 408
    aget v2, p0, v1
    float-to-double v2, v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v2
    double-to-int v2, v2
    aput v2, p1, v1
    if-le p2, v2, :L1
  .line 411
    invoke-static { p3, v0 }, Ljava/util/Arrays;->fill([BB)V
    move p2, v2
  :L1
    if-ne p2, v2, :L2
  .line 414
    aget-byte v2, p3, v1
    add-int/lit8 v2, v2, 1
    int-to-byte v2, v2
    aput-byte v2, p3, v1
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    return p2
.end method

.method private static getMinimumCount([B)I
  .registers 4
    const/4 v0, 0
    move v1, v0
  :L0
    const/4 v2, 6
    if-ge v0, v2, :L1
  .line 423
    aget-byte v2, p0, v0
    add-int/2addr v1, v2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return v1
.end method

.method static illegalCharacter(C)V
  .registers 6
  .line 479
    invoke-static { p0 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v0
  .line 480
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v2
    rsub-int/lit8 v2, v2, 4
    const-string v3, "0000"
    const/4 v4, 0
    invoke-virtual { v3, v4, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 481
    new-instance v1, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Illegal character: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v2, " (0x"
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const/16 v0, 41
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v1, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method static isDigit(C)Z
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

.method static isExtendedASCII(C)Z
  .registers 2
    const/16 v0, 128
    if-lt p0, v0, :L0
    const/16 v0, 255
    if-gt p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method static isNativeC40(C)Z
  .registers 2
    const/16 v0, 32
    if-eq p0, v0, :L2
    const/16 v0, 48
    if-lt p0, v0, :L0
    const/16 v0, 57
    if-le p0, v0, :L2
  :L0
    const/16 v0, 65
    if-lt p0, v0, :L1
    const/16 v0, 90
    if-gt p0, v0, :L1
    goto :L2
  :L1
    const/4 p0, 0
    goto :L3
  :L2
    const/4 p0, 1
  :L3
    return p0
.end method

.method static isNativeEDIFACT(C)Z
  .registers 2
    const/16 v0, 32
    if-lt p0, v0, :L0
    const/16 v0, 94
    if-gt p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method static isNativeText(C)Z
  .registers 2
    const/16 v0, 32
    if-eq p0, v0, :L2
    const/16 v0, 48
    if-lt p0, v0, :L0
    const/16 v0, 57
    if-le p0, v0, :L2
  :L0
    const/16 v0, 97
    if-lt p0, v0, :L1
    const/16 v0, 122
    if-gt p0, v0, :L1
    goto :L2
  :L1
    const/4 p0, 0
    goto :L3
  :L2
    const/4 p0, 1
  :L3
    return p0
.end method

.method static isNativeX12(C)Z
  .registers 2
  .line 445
    invoke-static { p0 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isX12TermSep(C)Z
    move-result v0
    if-nez v0, :L2
    const/16 v0, 32
    if-eq p0, v0, :L2
    const/16 v0, 48
    if-lt p0, v0, :L0
    const/16 v0, 57
    if-le p0, v0, :L2
  :L0
    const/16 v0, 65
    if-lt p0, v0, :L1
    const/16 v0, 90
    if-gt p0, v0, :L1
    goto :L2
  :L1
    const/4 p0, 0
    goto :L3
  :L2
    const/4 p0, 1
  :L3
    return p0
.end method

.method private static isSpecialB256(C)Z
  .registers 1
    const/4 p0, 0
    return p0
.end method

.method private static isX12TermSep(C)Z
  .registers 2
    const/16 v0, 13
    if-eq p0, v0, :L1
    const/16 v0, 42
    if-eq p0, v0, :L1
    const/16 v0, 62
    if-ne p0, v0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method static lookAheadTest(Ljava/lang/CharSequence;II)I
  .registers 6
  .line 223
    invoke-static { p0, p1, p2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->lookAheadTestIntern(Ljava/lang/CharSequence;II)I
    move-result v0
    const/4 v1, 0
    const/4 v2, 3
    if-ne p2, v2, :L2
    if-ne v0, v2, :L2
    add-int/lit8 p2, p1, 3
  .line 225
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    invoke-static { p2, v2 }, Ljava/lang/Math;->min(II)I
    move-result p2
  :L0
    if-ge p1, p2, :L5
  .line 227
    invoke-interface { p0, p1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeX12(C)Z
    move-result v2
    if-nez v2, :L1
    return v1
  :L1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L2
    const/4 v2, 4
    if-ne p2, v2, :L5
    if-ne v0, v2, :L5
    add-int/lit8 p2, p1, 4
  .line 232
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    invoke-static { p2, v2 }, Ljava/lang/Math;->min(II)I
    move-result p2
  :L3
    if-ge p1, p2, :L5
  .line 234
    invoke-interface { p0, p1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
    invoke-static { v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeEDIFACT(C)Z
    move-result v2
    if-nez v2, :L4
    return v1
  :L4
    add-int/lit8 p1, p1, 1
    goto :L3
  :L5
    return v0
.end method

.method static lookAheadTestIntern(Ljava/lang/CharSequence;II)I
  .registers 21
    move-object/from16 v0, p0
    move/from16 v1, p1
  .line 243
    invoke-interface/range { p0 .. p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    if-lt v1, v2, :L0
    return p2
  :L0
    const/4 v2, 0
    const/4 v3, 6
    const/high16 v4, 16384
    const/high16 v5, 16256
    const/4 v6, 5
    const/4 v7, 2
    const/4 v8, 4
    const/4 v9, 3
    const/4 v10, 0
    const/4 v11, 1
    if-nez p2, :L1
  .line 249
    new-array v12, v3, [F
    aput v2, v12, v10
    aput v5, v12, v11
    aput v5, v12, v7
    aput v5, v12, v9
    aput v5, v12, v8
    const/high16 v2, 16288
    aput v2, v12, v6
    goto :L2
  :L1
  .line 251
    new-array v12, v3, [F
    aput v5, v12, v10
    aput v4, v12, v11
    aput v4, v12, v7
    aput v4, v12, v9
    aput v4, v12, v8
    const/high16 v13, 16400
    aput v13, v12, v6
  .line 252
    aput v2, v12, p2
  :L2
  .line 256
    new-array v2, v3, [B
  .line 257
    new-array v3, v3, [I
    move v13, v10
  :L3
    add-int v14, v1, v13
  .line 260
    invoke-interface/range { p0 .. p0 }, Ljava/lang/CharSequence;->length()I
    move-result v15
    const v5, 2147483647
    if-ne v14, v15, :L9
  .line 261
    invoke-static { v2, v10 }, Ljava/util/Arrays;->fill([BB)V
  .line 262
    invoke-static { v3, v10 }, Ljava/util/Arrays;->fill([II)V
  .line 263
    invoke-static { v12, v3, v5, v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->findMinimums([F[II[B)I
    move-result v0
  .line 264
    invoke-static { v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->getMinimumCount([B)I
    move-result v1
  .line 266
    aget v3, v3, v10
    if-ne v3, v0, :L4
    return v10
  :L4
    if-ne v1, v11, :L8
  .line 270
    aget-byte v0, v2, v6
    if-lez v0, :L5
    return v6
  :L5
  .line 273
    aget-byte v0, v2, v8
    if-lez v0, :L6
    return v8
  :L6
  .line 276
    aget-byte v0, v2, v7
    if-lez v0, :L7
    return v7
  :L7
  .line 279
    aget-byte v0, v2, v9
    if-lez v0, :L8
    return v9
  :L8
    return v11
  :L9
  .line 286
    invoke-interface { v0, v14 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v14
    add-int/lit8 v13, v13, 1
  .line 290
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isDigit(C)Z
    move-result v15
    if-eqz v15, :L10
  .line 291
    aget v15, v12, v10
    const/high16 v16, 16128
    add-float v15, v15, v16
    aput v15, v12, v10
    goto :L12
  :L10
  .line 292
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isExtendedASCII(C)Z
    move-result v15
    if-eqz v15, :L11
  .line 293
    aget v15, v12, v10
    float-to-double v5, v15
    invoke-static { v5, v6 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v5
    double-to-float v5, v5
    aput v5, v12, v10
    add-float/2addr v5, v4
  .line 294
    aput v5, v12, v10
    goto :L12
  :L11
  .line 296
    aget v5, v12, v10
    float-to-double v5, v5
    invoke-static { v5, v6 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v5
    double-to-float v5, v5
    aput v5, v12, v10
    const/high16 v6, 16256
    add-float/2addr v5, v6
  .line 297
    aput v5, v12, v10
  :L12
  .line 301
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeC40(C)Z
    move-result v5
    const v6, 1076538027
    const v15, 1068149419
    const v17, 1059760811
    if-eqz v5, :L13
  .line 302
    aget v5, v12, v11
    add-float v5, v5, v17
    aput v5, v12, v11
    goto :L15
  :L13
  .line 303
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isExtendedASCII(C)Z
    move-result v5
    if-eqz v5, :L14
  .line 304
    aget v5, v12, v11
    add-float/2addr v5, v6
    aput v5, v12, v11
    goto :L15
  :L14
  .line 306
    aget v5, v12, v11
    add-float/2addr v5, v15
    aput v5, v12, v11
  :L15
  .line 310
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeText(C)Z
    move-result v5
    if-eqz v5, :L16
  .line 311
    aget v5, v12, v7
    add-float v5, v5, v17
    aput v5, v12, v7
    goto :L18
  :L16
  .line 312
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isExtendedASCII(C)Z
    move-result v5
    if-eqz v5, :L17
  .line 313
    aget v5, v12, v7
    add-float/2addr v5, v6
    aput v5, v12, v7
    goto :L18
  :L17
  .line 315
    aget v5, v12, v7
    add-float/2addr v5, v15
    aput v5, v12, v7
  :L18
  .line 319
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeX12(C)Z
    move-result v5
    if-eqz v5, :L19
  .line 320
    aget v5, v12, v9
    add-float v5, v5, v17
    aput v5, v12, v9
    goto :L21
  :L19
  .line 321
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isExtendedASCII(C)Z
    move-result v5
    if-eqz v5, :L20
  .line 322
    aget v5, v12, v9
    const v6, 1082829483
    add-float/2addr v5, v6
    aput v5, v12, v9
    goto :L21
  :L20
  .line 324
    aget v5, v12, v9
    const v6, 1079334229
    add-float/2addr v5, v6
    aput v5, v12, v9
  :L21
  .line 328
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeEDIFACT(C)Z
    move-result v5
    if-eqz v5, :L22
  .line 329
    aget v5, v12, v8
    const/high16 v6, 16192
    add-float/2addr v5, v6
    aput v5, v12, v8
    goto :L24
  :L22
  .line 330
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isExtendedASCII(C)Z
    move-result v5
    if-eqz v5, :L23
  .line 331
    aget v5, v12, v8
    const/high16 v6, 16520
    add-float/2addr v5, v6
    aput v5, v12, v8
    goto :L24
  :L23
  .line 333
    aget v5, v12, v8
    const/high16 v6, 16464
    add-float/2addr v5, v6
    aput v5, v12, v8
  :L24
  .line 337
    invoke-static { v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isSpecialB256(C)Z
    move-result v5
    if-eqz v5, :L25
    const/4 v5, 5
  .line 338
    aget v6, v12, v5
    const/high16 v14, 16512
    add-float/2addr v6, v14
    aput v6, v12, v5
    const/high16 v14, 16256
    goto :L26
  :L25
    const/4 v5, 5
  .line 340
    aget v6, v12, v5
    const/high16 v14, 16256
    add-float/2addr v6, v14
    aput v6, v12, v5
  :L26
    if-lt v13, v8, :L41
  .line 345
    invoke-static { v2, v10 }, Ljava/util/Arrays;->fill([BB)V
  .line 346
    invoke-static { v3, v10 }, Ljava/util/Arrays;->fill([II)V
    const v6, 2147483647
  .line 347
    invoke-static { v12, v3, v6, v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->findMinimums([F[II[B)I
  .line 349
    aget v6, v3, v10
    aget v15, v3, v5
    aget v4, v3, v11
    aget v14, v3, v7
    aget v7, v3, v9
    aget v9, v3, v8
    invoke-static { v15, v4, v14, v7, v9 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->min(IIIII)I
    move-result v4
    if-ge v6, v4, :L27
    return v10
  :L27
  .line 354
    aget v4, v3, v5
    aget v5, v3, v10
    if-lt v4, v5, :L40
    add-int/lit8 v4, v4, 1
    aget v5, v3, v11
    const/4 v6, 2
    aget v7, v3, v6
    const/4 v9, 3
    aget v14, v3, v9
    aget v15, v3, v8
  .line 355
    invoke-static { v5, v7, v14, v15 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->min(IIII)I
    move-result v5
    if-ge v4, v5, :L28
    goto/16 :L40
  :L28
  .line 359
    aget v4, v3, v8
    add-int/2addr v4, v11
    const/4 v5, 5
    aget v7, v3, v5
    aget v14, v3, v11
    aget v15, v3, v6
    aget v5, v3, v9
    aget v9, v3, v10
    invoke-static { v7, v14, v15, v5, v9 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->min(IIIII)I
    move-result v5
    if-ge v4, v5, :L29
    return v8
  :L29
  .line 364
    aget v4, v3, v6
    add-int/2addr v4, v11
    const/4 v5, 5
    aget v7, v3, v5
    aget v9, v3, v11
    aget v14, v3, v8
    const/4 v15, 3
    aget v8, v3, v15
    aget v5, v3, v10
    invoke-static { v7, v9, v14, v8, v5 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->min(IIIII)I
    move-result v5
    if-ge v4, v5, :L30
    return v6
  :L30
  .line 369
    aget v4, v3, v15
    add-int/2addr v4, v11
    const/4 v5, 5
    aget v7, v3, v5
    aget v8, v3, v11
    const/4 v9, 4
    aget v14, v3, v9
    aget v9, v3, v6
    aget v6, v3, v10
    invoke-static { v7, v8, v14, v9, v6 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->min(IIIII)I
    move-result v6
    if-ge v4, v6, :L31
    return v15
  :L31
  .line 374
    aget v4, v3, v11
    add-int/2addr v4, v11
    aget v6, v3, v10
    aget v7, v3, v5
    const/4 v5, 4
    aget v8, v3, v5
    const/4 v9, 2
    aget v14, v3, v9
    invoke-static { v6, v7, v8, v14 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->min(IIII)I
    move-result v6
    if-ge v4, v6, :L38
  .line 376
    aget v4, v3, v11
    aget v6, v3, v15
    if-ge v4, v6, :L32
    return v11
  :L32
    if-ne v4, v6, :L37
    add-int/2addr v1, v13
    add-int/2addr v1, v11
  :L33
  .line 381
    invoke-interface/range { p0 .. p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    if-ge v1, v2, :L36
  .line 382
    invoke-interface { v0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
  .line 383
    invoke-static { v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isX12TermSep(C)Z
    move-result v3
    if-eqz v3, :L34
    const/4 v4, 3
    return v4
  :L34
    const/4 v4, 3
  .line 386
    invoke-static { v2 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->isNativeX12(C)Z
    move-result v2
    if-nez v2, :L35
    goto :L36
  :L35
    add-int/lit8 v1, v1, 1
    goto :L33
  :L36
    return v11
  :L37
    const/4 v4, 3
    goto :L39
  :L38
    move v4, v15
  :L39
    const/4 v6, 5
    goto :L42
  :L40
    const/4 v6, 5
    return v6
  :L41
    move v6, v5
    move v5, v8
    move v4, v9
    move v9, v7
  :L42
    move v8, v5
    move v7, v9
    const/high16 v5, 16256
    move v9, v4
    const/high16 v4, 16384
    goto/16 :L3
.end method

.method private static min(IIII)I
  .registers 4
  .line 403
    invoke-static { p2, p3 }, Ljava/lang/Math;->min(II)I
    move-result p2
    invoke-static { p1, p2 }, Ljava/lang/Math;->min(II)I
    move-result p1
    invoke-static { p0, p1 }, Ljava/lang/Math;->min(II)I
    move-result p0
    return p0
.end method

.method private static min(IIIII)I
  .registers 5
  .line 399
    invoke-static { p0, p1, p2, p3 }, Lcom/google/zxing/datamatrix/encoder/HighLevelEncoder;->min(IIII)I
    move-result p0
    invoke-static { p0, p4 }, Ljava/lang/Math;->min(II)I
    move-result p0
    return p0
.end method

.method private static randomize253State(I)C
  .registers 3
    mul-int/lit16 p0, p0, 149
  .line 115
    rem-int/lit16 p0, p0, 253
    add-int/lit16 v0, p0, 130
    const/16 v1, 254
    if-gt v0, v1, :L0
    goto :L1
  :L0
    add-int/lit8 v0, p0, -124
  :L1
    int-to-char p0, v0
    return p0
.end method
