.class public final Lcom/google/zxing/oned/ITFReader;
.super Lcom/google/zxing/oned/OneDReader;
.source "ITFReader.java"

.field private final static DEFAULT_ALLOWED_LENGTHS:[I

.field private final static END_PATTERN_REVERSED:[[I

.field private final static MAX_AVG_VARIANCE:F = 0.38F

.field private final static MAX_INDIVIDUAL_VARIANCE:F = 0.5F

.field private final static N:I = 1

.field private final static PATTERNS:[[I

.field private final static START_PATTERN:[I

.field private final static W:I = 3

.field private final static w:I = 2

.field private narrowLineWidth:I

.method static constructor <clinit>()V
  .registers 24
    const/16 v0, 12
    const/16 v1, 14
    const/4 v2, 6
    const/16 v3, 8
    const/16 v4, 10
  .line 56
    filled-new-array { v2, v3, v4, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/ITFReader;->DEFAULT_ALLOWED_LENGTHS:[I
    const/4 v0, 1
  .line 67
    filled-new-array { v0, v0, v0, v0 }, [I
    move-result-object v1
    sput-object v1, Lcom/google/zxing/oned/ITFReader;->START_PATTERN:[I
    const/4 v1, 2
  .line 68
    filled-new-array { v0, v0, v1 }, [I
    move-result-object v2
    const/4 v3, 3
    filled-new-array { v0, v0, v3 }, [I
    move-result-object v4
    filled-new-array { v2, v4 }, [[I
    move-result-object v2
    sput-object v2, Lcom/google/zxing/oned/ITFReader;->END_PATTERN_REVERSED:[[I
  .line 78
    filled-new-array { v0, v0, v1, v1, v0 }, [I
    move-result-object v4
    filled-new-array { v1, v0, v0, v0, v1 }, [I
    move-result-object v5
    filled-new-array { v0, v1, v0, v0, v1 }, [I
    move-result-object v6
    filled-new-array { v1, v1, v0, v0, v0 }, [I
    move-result-object v7
    filled-new-array { v0, v0, v1, v0, v1 }, [I
    move-result-object v8
    filled-new-array { v1, v0, v1, v0, v0 }, [I
    move-result-object v9
    filled-new-array { v0, v1, v1, v0, v0 }, [I
    move-result-object v10
    filled-new-array { v0, v0, v0, v1, v1 }, [I
    move-result-object v11
    filled-new-array { v1, v0, v0, v1, v0 }, [I
    move-result-object v12
    filled-new-array { v0, v1, v0, v1, v0 }, [I
    move-result-object v13
    filled-new-array { v0, v0, v3, v3, v0 }, [I
    move-result-object v14
    filled-new-array { v3, v0, v0, v0, v3 }, [I
    move-result-object v15
    filled-new-array { v0, v3, v0, v0, v3 }, [I
    move-result-object v16
    filled-new-array { v3, v3, v0, v0, v0 }, [I
    move-result-object v17
    filled-new-array { v0, v0, v3, v0, v3 }, [I
    move-result-object v18
    filled-new-array { v3, v0, v3, v0, v0 }, [I
    move-result-object v19
    filled-new-array { v0, v3, v3, v0, v0 }, [I
    move-result-object v20
    filled-new-array { v0, v0, v0, v3, v3 }, [I
    move-result-object v21
    filled-new-array { v3, v0, v0, v3, v0 }, [I
    move-result-object v22
    filled-new-array { v0, v3, v0, v3, v0 }, [I
    move-result-object v23
    filled-new-array/range { v4 .. v23 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/ITFReader;->PATTERNS:[[I
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 46
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDReader;-><init>()V
    const/4 v0, -1
  .line 59
    iput v0, p0, Lcom/google/zxing/oned/ITFReader;->narrowLineWidth:I
    return-void
.end method

.method private static decodeDigit([I)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 8
  .line 360
    sget-object v0, Lcom/google/zxing/oned/ITFReader;->PATTERNS:[[I
    array-length v0, v0
    const v1, 1052938076
    const/4 v2, -1
    const/4 v3, 0
    move v4, v2
  :L0
    if-ge v3, v0, :L3
  .line 362
    sget-object v5, Lcom/google/zxing/oned/ITFReader;->PATTERNS:[[I
    aget-object v5, v5, v3
    const/high16 v6, 16128
  .line 363
    invoke-static { p0, v5, v6 }, Lcom/google/zxing/oned/ITFReader;->patternMatchVariance([I[IF)F
    move-result v5
    cmpg-float v6, v5, v1
    if-gez v6, :L1
    move v4, v3
    move v1, v5
    goto :L2
  :L1
    cmpl-float v5, v5, v1
    if-nez v5, :L2
    move v4, v2
  :L2
    add-int/lit8 v3, v3, 1
    goto :L0
  :L3
    if-ltz v4, :L4
  .line 373
    rem-int/lit8 v4, v4, 10
    return v4
  :L4
  .line 375
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private decodeEnd(Lcom/google/zxing/common/BitArray;)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L7
  .catch Lcom/google/zxing/NotFoundException; { :L2 .. :L3 } :L4
  .catchall { :L2 .. :L3 } :L7
  .catchall { :L4 .. :L6 } :L7
  .registers 8
  .line 278
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->reverse()V
  :L0
  .line 280
    invoke-static { p1 }, Lcom/google/zxing/oned/ITFReader;->skipWhiteSpace(Lcom/google/zxing/common/BitArray;)I
    move-result v0
  :L1
    const/4 v1, 1
    const/4 v2, 0
  :L2
  .line 283
    sget-object v3, Lcom/google/zxing/oned/ITFReader;->END_PATTERN_REVERSED:[[I
    aget-object v3, v3, v2
    invoke-static { p1, v0, v3 }, Lcom/google/zxing/oned/ITFReader;->findGuardPattern(Lcom/google/zxing/common/BitArray;I[I)[I
    move-result-object v0
  :L3
    goto :L5
  :L4
  .line 285
    sget-object v3, Lcom/google/zxing/oned/ITFReader;->END_PATTERN_REVERSED:[[I
    aget-object v3, v3, v1
    invoke-static { p1, v0, v3 }, Lcom/google/zxing/oned/ITFReader;->findGuardPattern(Lcom/google/zxing/common/BitArray;I[I)[I
    move-result-object v0
  :L5
  .line 291
    aget v3, v0, v2
    invoke-direct { p0, p1, v3 }, Lcom/google/zxing/oned/ITFReader;->validateQuietZone(Lcom/google/zxing/common/BitArray;I)V
  .line 296
    aget v3, v0, v2
  .line 297
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v4
    aget v5, v0, v1
    sub-int/2addr v4, v5
    aput v4, v0, v2
  .line 298
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v2
    sub-int/2addr v2, v3
    aput v2, v0, v1
  :L6
  .line 303
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->reverse()V
    return-object v0
  :L7
    move-exception v0
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->reverse()V
  .line 304
    throw v0
.end method

.method private static decodeMiddle(Lcom/google/zxing/common/BitArray;IILjava/lang/StringBuilder;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 13
    const/16 v0, 10
  .line 169
    new-array v1, v0, [I
    const/4 v2, 5
  .line 170
    new-array v3, v2, [I
  .line 171
    new-array v4, v2, [I
  :L0
    if-ge p1, p2, :L4
  .line 176
    invoke-static { p0, p1, v1 }, Lcom/google/zxing/oned/ITFReader;->recordPattern(Lcom/google/zxing/common/BitArray;I[I)V
    const/4 v5, 0
    move v6, v5
  :L1
    if-ge v6, v2, :L2
    mul-int/lit8 v7, v6, 2
  .line 180
    aget v8, v1, v7
    aput v8, v3, v6
    add-int/lit8 v7, v7, 1
  .line 181
    aget v7, v1, v7
    aput v7, v4, v6
    add-int/lit8 v6, v6, 1
    goto :L1
  :L2
  .line 184
    invoke-static { v3 }, Lcom/google/zxing/oned/ITFReader;->decodeDigit([I)I
    move-result v6
    add-int/lit8 v6, v6, 48
    int-to-char v6, v6
  .line 185
    invoke-virtual { p3, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 186
    invoke-static { v4 }, Lcom/google/zxing/oned/ITFReader;->decodeDigit([I)I
    move-result v6
    add-int/lit8 v6, v6, 48
    int-to-char v6, v6
  .line 187
    invoke-virtual { p3, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L3
    if-ge v5, v0, :L0
  .line 189
    aget v6, v1, v5
    add-int/2addr p1, v6
    add-int/lit8 v5, v5, 1
    goto :L3
  :L4
    return-void
.end method

.method private decodeStart(Lcom/google/zxing/common/BitArray;)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 5
  .line 203
    invoke-static { p1 }, Lcom/google/zxing/oned/ITFReader;->skipWhiteSpace(Lcom/google/zxing/common/BitArray;)I
    move-result v0
  .line 204
    sget-object v1, Lcom/google/zxing/oned/ITFReader;->START_PATTERN:[I
    invoke-static { p1, v0, v1 }, Lcom/google/zxing/oned/ITFReader;->findGuardPattern(Lcom/google/zxing/common/BitArray;I[I)[I
    move-result-object v0
    const/4 v1, 1
  .line 209
    aget v1, v0, v1
    const/4 v2, 0
    aget v2, v0, v2
    sub-int/2addr v1, v2
    div-int/lit8 v1, v1, 4
    iput v1, p0, Lcom/google/zxing/oned/ITFReader;->narrowLineWidth:I
  .line 211
    invoke-direct { p0, p1, v2 }, Lcom/google/zxing/oned/ITFReader;->validateQuietZone(Lcom/google/zxing/common/BitArray;I)V
    return-object v0
.end method

.method private static findGuardPattern(Lcom/google/zxing/common/BitArray;I[I)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 13
  .line 319
    array-length v0, p2
  .line 320
    new-array v1, v0, [I
  .line 321
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v2
    const/4 v3, 0
    move v4, p1
    move v5, v3
    move v6, v5
  :L0
    if-ge p1, v2, :L6
  .line 327
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v7
    const/4 v8, 1
    if-eq v7, v5, :L1
  .line 328
    aget v7, v1, v6
    add-int/2addr v7, v8
    aput v7, v1, v6
    goto :L5
  :L1
    add-int/lit8 v7, v0, -1
    if-ne v6, v7, :L3
    const/high16 v7, 16128
  .line 331
    invoke-static { v1, p2, v7 }, Lcom/google/zxing/oned/ITFReader;->patternMatchVariance([I[IF)F
    move-result v7
    const v9, 1052938076
    cmpg-float v7, v7, v9
    if-gez v7, :L2
  .line 332
    filled-new-array { v4, p1 }, [I
    move-result-object p0
    return-object p0
  :L2
  .line 334
    aget v7, v1, v3
    aget v9, v1, v8
    add-int/2addr v7, v9
    add-int/2addr v4, v7
    add-int/lit8 v7, v6, -1
    const/4 v9, 2
  .line 335
    invoke-static { v1, v9, v1, v3, v7 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 336
    aput v3, v1, v7
  .line 337
    aput v3, v1, v6
    add-int/lit8 v6, v6, -1
    goto :L4
  :L3
    add-int/lit8 v6, v6, 1
  :L4
  .line 342
    aput v8, v1, v6
    xor-int/lit8 v5, v5, 1
  :L5
    add-int/lit8 p1, p1, 1
    goto :L0
  :L6
  .line 346
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private static skipWhiteSpace(Lcom/google/zxing/common/BitArray;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 3
  .line 258
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    const/4 v1, 0
  .line 259
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result p0
    if-eq p0, v0, :L0
    return p0
  :L0
  .line 261
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private validateQuietZone(Lcom/google/zxing/common/BitArray;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 5
  .line 233
    iget v0, p0, Lcom/google/zxing/oned/ITFReader;->narrowLineWidth:I
    mul-int/lit8 v0, v0, 10
  .line 236
    invoke-static { v0, p2 }, Ljava/lang/Math;->min(II)I
    move-result v0
    add-int/lit8 p2, p2, -1
  :L0
    if-lez v0, :L2
    if-ltz p2, :L2
  .line 239
    invoke-virtual { p1, p2 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
    if-eqz v1, :L1
    goto :L2
  :L1
    add-int/lit8 v0, v0, -1
    add-int/lit8 p2, p2, -1
    goto :L0
  :L2
    if-nez v0, :L3
    return-void
  :L3
  .line 246
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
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
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 14
  .line 106
    invoke-direct { p0, p2 }, Lcom/google/zxing/oned/ITFReader;->decodeStart(Lcom/google/zxing/common/BitArray;)[I
    move-result-object v0
  .line 107
    invoke-direct { p0, p2 }, Lcom/google/zxing/oned/ITFReader;->decodeEnd(Lcom/google/zxing/common/BitArray;)[I
    move-result-object v1
  .line 109
    new-instance v2, Ljava/lang/StringBuilder;
    const/16 v3, 20
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v3, 1
  .line 110
    aget v4, v0, v3
    const/4 v5, 0
    aget v6, v1, v5
    invoke-static { p2, v4, v6, v2 }, Lcom/google/zxing/oned/ITFReader;->decodeMiddle(Lcom/google/zxing/common/BitArray;IILjava/lang/StringBuilder;)V
  .line 111
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    const/4 v2, 0
    if-eqz p3, :L0
  .line 115
    sget-object v4, Lcom/google/zxing/DecodeHintType;->ALLOWED_LENGTHS:Lcom/google/zxing/DecodeHintType;
    invoke-interface { p3, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, [I
    check-cast p3, [I
    goto :L1
  :L0
    move-object p3, v2
  :L1
    if-nez p3, :L2
  .line 119
    sget-object p3, Lcom/google/zxing/oned/ITFReader;->DEFAULT_ALLOWED_LENGTHS:[I
  :L2
  .line 124
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result v4
  .line 127
    array-length v6, p3
    move v7, v5
    move v8, v7
  :L3
    if-ge v7, v6, :L6
    aget v9, p3, v7
    if-ne v4, v9, :L4
    move p3, v3
    goto :L7
  :L4
    if-le v9, v8, :L5
    move v8, v9
  :L5
    add-int/lit8 v7, v7, 1
    goto :L3
  :L6
    move p3, v5
  :L7
    if-nez p3, :L8
    if-le v4, v8, :L8
    move p3, v3
  :L8
    if-eqz p3, :L9
  .line 143
    new-instance p3, Lcom/google/zxing/Result;
    const/4 v4, 2
    new-array v4, v4, [Lcom/google/zxing/ResultPoint;
    new-instance v6, Lcom/google/zxing/ResultPoint;
    aget v0, v0, v3
    int-to-float v0, v0
    int-to-float p1, p1
    invoke-direct { v6, v0, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v6, v4, v5
    new-instance v0, Lcom/google/zxing/ResultPoint;
    aget v1, v1, v5
    int-to-float v1, v1
    invoke-direct { v0, v1, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v0, v4, v3
    sget-object p1, Lcom/google/zxing/BarcodeFormat;->ITF:Lcom/google/zxing/BarcodeFormat;
    invoke-direct { p3, p2, v2, v4, p1 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 149
    sget-object p1, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    const-string p2, "]I0"
    invoke-virtual { p3, p1, p2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
    return-object p3
  :L9
  .line 140
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p1
    throw p1
.end method
