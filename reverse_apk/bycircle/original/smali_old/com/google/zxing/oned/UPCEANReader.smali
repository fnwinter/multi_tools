.class public abstract Lcom/google/zxing/oned/UPCEANReader;
.super Lcom/google/zxing/oned/OneDReader;
.source "UPCEANReader.java"

.field final static END_PATTERN:[I

.field final static L_AND_G_PATTERNS:[[I

.field final static L_PATTERNS:[[I

.field private final static MAX_AVG_VARIANCE:F = 0.48F

.field private final static MAX_INDIVIDUAL_VARIANCE:F = 0.7F

.field final static MIDDLE_PATTERN:[I

.field final static START_END_PATTERN:[I

.field private final decodeRowStringBuffer:Ljava/lang/StringBuilder;

.field private final eanManSupport:Lcom/google/zxing/oned/EANManufacturerOrgSupport;

.field private final extensionReader:Lcom/google/zxing/oned/UPCEANExtensionSupport;

.method static constructor <clinit>()V
  .registers 13
    const/4 v0, 1
  .line 53
    filled-new-array { v0, v0, v0 }, [I
    move-result-object v1
    sput-object v1, Lcom/google/zxing/oned/UPCEANReader;->START_END_PATTERN:[I
  .line 58
    filled-new-array { v0, v0, v0, v0, v0 }, [I
    move-result-object v1
    sput-object v1, Lcom/google/zxing/oned/UPCEANReader;->MIDDLE_PATTERN:[I
    const/4 v1, 6
  .line 62
    new-array v1, v1, [I
    fill-array-data v1, :L4
    sput-object v1, Lcom/google/zxing/oned/UPCEANReader;->END_PATTERN:[I
    const/4 v1, 3
    const/4 v2, 2
  .line 66
    filled-new-array { v1, v2, v0, v0 }, [I
    move-result-object v3
    filled-new-array { v2, v2, v2, v0 }, [I
    move-result-object v4
    filled-new-array { v2, v0, v2, v2 }, [I
    move-result-object v5
    const/4 v6, 4
    filled-new-array { v0, v6, v0, v0 }, [I
    move-result-object v7
    filled-new-array { v0, v0, v1, v2 }, [I
    move-result-object v8
    filled-new-array { v0, v2, v1, v0 }, [I
    move-result-object v9
    filled-new-array { v0, v0, v0, v6 }, [I
    move-result-object v10
    filled-new-array { v0, v1, v0, v2 }, [I
    move-result-object v11
    filled-new-array { v0, v2, v0, v1 }, [I
    move-result-object v12
    filled-new-array { v1, v0, v0, v2 }, [I
    move-result-object v1
    move-object v6, v7
    move-object v7, v8
    move-object v8, v9
    move-object v9, v10
    move-object v10, v11
    move-object v11, v12
    move-object v12, v1
    filled-new-array/range { v3 .. v12 }, [[I
    move-result-object v1
    sput-object v1, Lcom/google/zxing/oned/UPCEANReader;->L_PATTERNS:[[I
    const/16 v2, 20
  .line 85
    new-array v3, v2, [[I
    sput-object v3, Lcom/google/zxing/oned/UPCEANReader;->L_AND_G_PATTERNS:[[I
    const/4 v4, 0
    const/16 v5, 10
  .line 86
    invoke-static { v1, v4, v3, v4, v5 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L0
    if-ge v5, v2, :L3
  .line 88
    sget-object v1, Lcom/google/zxing/oned/UPCEANReader;->L_PATTERNS:[[I
    add-int/lit8 v3, v5, -10
    aget-object v1, v1, v3
  .line 89
    array-length v3, v1
    new-array v3, v3, [I
    move v6, v4
  :L1
  .line 90
    array-length v7, v1
    if-ge v6, v7, :L2
  .line 91
    array-length v7, v1
    sub-int/2addr v7, v6
    sub-int/2addr v7, v0
    aget v7, v1, v7
    aput v7, v3, v6
    add-int/lit8 v6, v6, 1
    goto :L1
  :L2
  .line 93
    sget-object v1, Lcom/google/zxing/oned/UPCEANReader;->L_AND_G_PATTERNS:[[I
    aput-object v3, v1, v5
    add-int/lit8 v5, v5, 1
    goto :L0
  :L3
    return-void
  :L4
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
.end method

.method protected constructor <init>()V
  .registers 3
  .line 101
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDReader;-><init>()V
  .line 102
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 20
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    iput-object v0, p0, Lcom/google/zxing/oned/UPCEANReader;->decodeRowStringBuffer:Ljava/lang/StringBuilder;
  .line 103
    new-instance v0, Lcom/google/zxing/oned/UPCEANExtensionSupport;
    invoke-direct { v0 }, Lcom/google/zxing/oned/UPCEANExtensionSupport;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/UPCEANReader;->extensionReader:Lcom/google/zxing/oned/UPCEANExtensionSupport;
  .line 104
    new-instance v0, Lcom/google/zxing/oned/EANManufacturerOrgSupport;
    invoke-direct { v0 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/UPCEANReader;->eanManSupport:Lcom/google/zxing/oned/EANManufacturerOrgSupport;
    return-void
.end method

.method static checkStandardUPCEANChecksum(Ljava/lang/CharSequence;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 6
  .line 270
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
    const/4 v2, 1
    sub-int/2addr v0, v2
  .line 274
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v3
    const/16 v4, 10
    invoke-static { v3, v4 }, Ljava/lang/Character;->digit(CI)I
    move-result v3
  .line 275
    invoke-interface { p0, v1, v0 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/zxing/oned/UPCEANReader;->getStandardUPCEANChecksum(Ljava/lang/CharSequence;)I
    move-result p0
    if-ne p0, v3, :L1
    move v1, v2
  :L1
    return v1
.end method

.method static decodeDigit(Lcom/google/zxing/common/BitArray;[II[[I)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 8
  .line 369
    invoke-static { p0, p2, p1 }, Lcom/google/zxing/oned/UPCEANReader;->recordPattern(Lcom/google/zxing/common/BitArray;I[I)V
  .line 372
    array-length p0, p3
    const p2, 1056293519
    const/4 v0, -1
    const/4 v1, 0
  :L0
    if-ge v1, p0, :L2
  .line 374
    aget-object v2, p3, v1
    const v3, 1060320051
  .line 375
    invoke-static { p1, v2, v3 }, Lcom/google/zxing/oned/UPCEANReader;->patternMatchVariance([I[IF)F
    move-result v2
    cmpg-float v3, v2, p2
    if-gez v3, :L1
    move v0, v1
    move p2, v2
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    if-ltz v0, :L3
    return v0
  :L3
  .line 384
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method static findGuardPattern(Lcom/google/zxing/common/BitArray;IZ[I)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 5
  .line 307
    array-length v0, p3
    new-array v0, v0, [I
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/google/zxing/oned/UPCEANReader;->findGuardPattern(Lcom/google/zxing/common/BitArray;IZ[I[I)[I
    move-result-object p0
    return-object p0
.end method

.method private static findGuardPattern(Lcom/google/zxing/common/BitArray;IZ[I[I)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 13
  .line 326
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    if-eqz p2, :L0
  .line 327
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->getNextUnset(I)I
    move-result p1
    goto :L1
  :L0
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result p1
  :L1
  .line 330
    array-length v1, p3
    const/4 v2, 0
    move v3, p2
    move v4, v2
    move p2, p1
  :L2
    if-ge p1, v0, :L8
  .line 333
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v5
    const/4 v6, 1
    if-eq v5, v3, :L3
  .line 334
    aget v5, p4, v4
    add-int/2addr v5, v6
    aput v5, p4, v4
    goto :L7
  :L3
    add-int/lit8 v5, v1, -1
    if-ne v4, v5, :L5
    const v5, 1060320051
  .line 337
    invoke-static { p4, p3, v5 }, Lcom/google/zxing/oned/UPCEANReader;->patternMatchVariance([I[IF)F
    move-result v5
    const v7, 1056293519
    cmpg-float v5, v5, v7
    if-gez v5, :L4
  .line 338
    filled-new-array { p2, p1 }, [I
    move-result-object p0
    return-object p0
  :L4
  .line 340
    aget v5, p4, v2
    aget v7, p4, v6
    add-int/2addr v5, v7
    add-int/2addr p2, v5
    add-int/lit8 v5, v4, -1
    const/4 v7, 2
  .line 341
    invoke-static { p4, v7, p4, v2, v5 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 342
    aput v2, p4, v5
  .line 343
    aput v2, p4, v4
    add-int/lit8 v4, v4, -1
    goto :L6
  :L5
    add-int/lit8 v4, v4, 1
  :L6
  .line 348
    aput v6, p4, v4
    xor-int/lit8 v3, v3, 1
  :L7
    add-int/lit8 p1, p1, 1
    goto :L2
  :L8
  .line 352
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method static findStartGuardPattern(Lcom/google/zxing/common/BitArray;)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 8
  .line 111
    sget-object v0, Lcom/google/zxing/oned/UPCEANReader;->START_END_PATTERN:[I
    array-length v0, v0
    new-array v0, v0, [I
    const/4 v1, 0
    const/4 v2, 0
    move v3, v1
    move v4, v3
  :L0
    if-nez v3, :L2
  .line 113
    sget-object v2, Lcom/google/zxing/oned/UPCEANReader;->START_END_PATTERN:[I
    array-length v5, v2
    invoke-static { v0, v1, v5, v1 }, Ljava/util/Arrays;->fill([IIII)V
  .line 114
    invoke-static { p0, v4, v1, v2, v0 }, Lcom/google/zxing/oned/UPCEANReader;->findGuardPattern(Lcom/google/zxing/common/BitArray;IZ[I[I)[I
    move-result-object v2
  .line 115
    aget v4, v2, v1
    const/4 v5, 1
  .line 116
    aget v5, v2, v5
    sub-int v6, v5, v4
    sub-int v6, v4, v6
    if-ltz v6, :L1
  .line 122
    invoke-virtual { p0, v6, v4, v1 }, Lcom/google/zxing/common/BitArray;->isRange(IIZ)Z
    move-result v3
  :L1
    move v4, v5
    goto :L0
  :L2
    return-object v2
.end method

.method static getStandardUPCEANChecksum(Ljava/lang/CharSequence;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 6
  .line 279
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    add-int/lit8 v1, v0, -1
    const/4 v2, 0
  :L0
    const/16 v3, 9
    if-ltz v1, :L2
  .line 282
    invoke-interface { p0, v1 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
    add-int/lit8 v4, v4, -48
    if-ltz v4, :L1
    if-gt v4, v3, :L1
    add-int/2addr v2, v4
    add-int/lit8 v1, v1, -2
    goto :L0
  :L1
  .line 284
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L2
    mul-int/lit8 v2, v2, 3
    add-int/lit8 v0, v0, -2
  :L3
    if-ltz v0, :L5
  .line 290
    invoke-interface { p0, v0 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v1
    add-int/lit8 v1, v1, -48
    if-ltz v1, :L4
    if-gt v1, v3, :L4
    add-int/2addr v2, v1
    add-int/lit8 v0, v0, -2
    goto :L3
  :L4
  .line 292
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L5
    rsub-int p0, v2, 1000
  .line 296
    rem-int/lit8 p0, p0, 10
    return p0
.end method

.method checkChecksum(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 2
  .line 258
    invoke-static { p1 }, Lcom/google/zxing/oned/UPCEANReader;->checkStandardUPCEANChecksum(Ljava/lang/CharSequence;)Z
    move-result p1
    return p1
.end method

.method decodeEnd(Lcom/google/zxing/common/BitArray;I)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 5
    const/4 v0, 0
  .line 300
    sget-object v1, Lcom/google/zxing/oned/UPCEANReader;->START_END_PATTERN:[I
    invoke-static { p1, p2, v0, v1 }, Lcom/google/zxing/oned/UPCEANReader;->findGuardPattern(Lcom/google/zxing/common/BitArray;IZ[I)[I
    move-result-object p1
    return-object p1
.end method

.method protected abstract decodeMiddle(Lcom/google/zxing/common/BitArray;[ILjava/lang/StringBuilder;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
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
  .registers 5
  .line 131
    invoke-static { p2 }, Lcom/google/zxing/oned/UPCEANReader;->findStartGuardPattern(Lcom/google/zxing/common/BitArray;)[I
    move-result-object v0
    invoke-virtual { p0, p1, p2, v0, p3 }, Lcom/google/zxing/oned/UPCEANReader;->decodeRow(ILcom/google/zxing/common/BitArray;[ILjava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
.end method

.method public decodeRow(ILcom/google/zxing/common/BitArray;[ILjava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/google/zxing/common/BitArray;",
      "[I",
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
  .catch Lcom/google/zxing/ReaderException; { :L5 .. :L6 } :L7
  .registers 16
    const/4 v0, 0
    if-nez p4, :L0
    move-object v1, v0
    goto :L1
  :L0
  .line 154
    sget-object v1, Lcom/google/zxing/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/google/zxing/DecodeHintType;
  .line 155
    invoke-interface { p4, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/ResultPointCallback;
  :L1
    const/high16 v2, 16384
    const/4 v3, 1
    const/4 v4, 0
    if-eqz v1, :L2
  .line 159
    new-instance v5, Lcom/google/zxing/ResultPoint;
    aget v6, p3, v4
    aget v7, p3, v3
    add-int/2addr v6, v7
    int-to-float v6, v6
    div-float/2addr v6, v2
    int-to-float v7, p1
    invoke-direct { v5, v6, v7 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    invoke-interface { v1, v5 }, Lcom/google/zxing/ResultPointCallback;->foundPossibleResultPoint(Lcom/google/zxing/ResultPoint;)V
  :L2
  .line 164
    iget-object v5, p0, Lcom/google/zxing/oned/UPCEANReader;->decodeRowStringBuffer:Ljava/lang/StringBuilder;
  .line 165
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 166
    invoke-virtual { p0, p2, p3, v5 }, Lcom/google/zxing/oned/UPCEANReader;->decodeMiddle(Lcom/google/zxing/common/BitArray;[ILjava/lang/StringBuilder;)I
    move-result v6
    if-eqz v1, :L3
  .line 169
    new-instance v7, Lcom/google/zxing/ResultPoint;
    int-to-float v8, v6
    int-to-float v9, p1
    invoke-direct { v7, v8, v9 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    invoke-interface { v1, v7 }, Lcom/google/zxing/ResultPointCallback;->foundPossibleResultPoint(Lcom/google/zxing/ResultPoint;)V
  :L3
  .line 174
    invoke-virtual { p0, p2, v6 }, Lcom/google/zxing/oned/UPCEANReader;->decodeEnd(Lcom/google/zxing/common/BitArray;I)[I
    move-result-object v6
    if-eqz v1, :L4
  .line 177
    new-instance v7, Lcom/google/zxing/ResultPoint;
    aget v8, v6, v4
    aget v9, v6, v3
    add-int/2addr v8, v9
    int-to-float v8, v8
    div-float/2addr v8, v2
    int-to-float v9, p1
    invoke-direct { v7, v8, v9 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    invoke-interface { v1, v7 }, Lcom/google/zxing/ResultPointCallback;->foundPossibleResultPoint(Lcom/google/zxing/ResultPoint;)V
  :L4
  .line 185
    aget v1, v6, v3
  .line 186
    aget v7, v6, v4
    sub-int v7, v1, v7
    add-int/2addr v7, v1
  .line 187
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v8
    if-ge v7, v8, :L20
    invoke-virtual { p2, v1, v7, v4 }, Lcom/google/zxing/common/BitArray;->isRange(IIZ)Z
    move-result v1
    if-eqz v1, :L20
  .line 191
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 193
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v5
    const/16 v7, 8
    if-lt v5, v7, :L19
  .line 196
    invoke-virtual { p0, v1 }, Lcom/google/zxing/oned/UPCEANReader;->checkChecksum(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L18
  .line 200
    aget v5, p3, v3
    aget p3, p3, v4
    add-int/2addr v5, p3
    int-to-float p3, v5
    div-float/2addr p3, v2
  .line 201
    aget v5, v6, v3
    aget v7, v6, v4
    add-int/2addr v5, v7
    int-to-float v5, v5
    div-float/2addr v5, v2
  .line 202
    invoke-virtual { p0 }, Lcom/google/zxing/oned/UPCEANReader;->getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;
    move-result-object v2
  .line 203
    new-instance v7, Lcom/google/zxing/Result;
    const/4 v8, 2
    new-array v8, v8, [Lcom/google/zxing/ResultPoint;
    new-instance v9, Lcom/google/zxing/ResultPoint;
    int-to-float v10, p1
    invoke-direct { v9, p3, v10 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object v9, v8, v4
    new-instance p3, Lcom/google/zxing/ResultPoint;
    invoke-direct { p3, v5, v10 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    aput-object p3, v8, v3
    invoke-direct { v7, v1, v0, v8, v2 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  :L5
  .line 213
    iget-object p3, p0, Lcom/google/zxing/oned/UPCEANReader;->extensionReader:Lcom/google/zxing/oned/UPCEANExtensionSupport;
    aget v3, v6, v3
    invoke-virtual { p3, p1, p2, v3 }, Lcom/google/zxing/oned/UPCEANExtensionSupport;->decodeRow(ILcom/google/zxing/common/BitArray;I)Lcom/google/zxing/Result;
    move-result-object p1
  .line 214
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->UPC_EAN_EXTENSION:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { v7, p2, p3 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 215
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getResultMetadata()Ljava/util/Map;
    move-result-object p2
    invoke-virtual { v7, p2 }, Lcom/google/zxing/Result;->putAllMetadata(Ljava/util/Map;)V
  .line 216
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object p2
    invoke-virtual { v7, p2 }, Lcom/google/zxing/Result;->addResultPoints([Lcom/google/zxing/ResultPoint;)V
  .line 217
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
  :L6
    goto :L8
  :L7
    move p1, v4
  :L8
    if-nez p4, :L9
    goto :L10
  :L9
  .line 222
    sget-object p2, Lcom/google/zxing/DecodeHintType;->ALLOWED_EAN_EXTENSIONS:Lcom/google/zxing/DecodeHintType;
  .line 223
    invoke-interface { p4, p2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, [I
    move-object v0, p2
    check-cast v0, [I
  :L10
    if-eqz v0, :L14
  .line 226
    array-length p2, v0
    move p3, v4
  :L11
    if-ge p3, p2, :L13
    aget p4, v0, p3
    if-ne p1, p4, :L12
    goto :L14
  :L12
    add-int/lit8 p3, p3, 1
    goto :L11
  :L13
  .line 233
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L14
  .line 237
    sget-object p1, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    if-eq v2, p1, :L15
    sget-object p1, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;
    if-ne v2, p1, :L16
  :L15
  .line 238
    iget-object p1, p0, Lcom/google/zxing/oned/UPCEANReader;->eanManSupport:Lcom/google/zxing/oned/EANManufacturerOrgSupport;
    invoke-virtual { p1, v1 }, Lcom/google/zxing/oned/EANManufacturerOrgSupport;->lookupCountryIdentifier(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    if-eqz p1, :L16
  .line 240
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->POSSIBLE_COUNTRY:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v7, p2, p1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L16
  .line 243
    sget-object p1, Lcom/google/zxing/BarcodeFormat;->EAN_8:Lcom/google/zxing/BarcodeFormat;
    if-ne v2, p1, :L17
    const/4 v4, 4
  :L17
  .line 247
    sget-object p1, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "]E"
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v7, p1, p2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
    return-object v7
  :L18
  .line 197
    invoke-static { }, Lcom/google/zxing/ChecksumException;->getChecksumInstance()Lcom/google/zxing/ChecksumException;
    move-result-object p1
    throw p1
  :L19
  .line 194
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p1
    throw p1
  :L20
  .line 188
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method abstract getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;
.end method
