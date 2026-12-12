.class public final Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;
.super Ljava/lang/Object;
.source "PDF417ScanningDecoder.java"

.field private final static CODEWORD_SKEW_SIZE:I = 2

.field private final static MAX_EC_CODEWORDS:I = 512

.field private final static MAX_ERRORS:I = 3

.field private final static errorCorrection:Lcom/google/zxing/pdf417/decoder/ec/ErrorCorrection;

.method static constructor <clinit>()V
  .registers 1
  .line 43
    new-instance v0, Lcom/google/zxing/pdf417/decoder/ec/ErrorCorrection;
    invoke-direct { v0 }, Lcom/google/zxing/pdf417/decoder/ec/ErrorCorrection;-><init>()V
    sput-object v0, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->errorCorrection:Lcom/google/zxing/pdf417/decoder/ec/ErrorCorrection;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 45
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static adjustBoundingBox(Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;)Lcom/google/zxing/pdf417/decoder/BoundingBox;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 9
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 148
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getRowHeights()[I
    move-result-object v1
    if-nez v1, :L1
    return-object v0
  :L1
  .line 152
    invoke-static { v1 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->getMax([I)I
    move-result v0
  .line 154
    array-length v2, v1
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L2
    if-ge v4, v2, :L4
    aget v6, v1, v4
    sub-int v7, v0, v6
    add-int/2addr v5, v7
    if-lez v6, :L3
    goto :L4
  :L3
    add-int/lit8 v4, v4, 1
    goto :L2
  :L4
  .line 160
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v2
    move v4, v3
  :L5
    if-lez v5, :L6
  .line 161
    aget-object v6, v2, v4
    if-nez v6, :L6
    add-int/lit8 v5, v5, -1
    add-int/lit8 v4, v4, 1
    goto :L5
  :L6
  .line 165
    array-length v4, v1
    add-int/lit8 v4, v4, -1
  :L7
    if-ltz v4, :L9
  .line 166
    aget v6, v1, v4
    sub-int v7, v0, v6
    add-int/2addr v3, v7
    if-lez v6, :L8
    goto :L9
  :L8
    add-int/lit8 v4, v4, -1
    goto :L7
  :L9
  .line 171
    array-length v0, v2
    add-int/lit8 v0, v0, -1
  :L10
    if-lez v3, :L11
    aget-object v1, v2, v0
    if-nez v1, :L11
    add-int/lit8 v3, v3, -1
    add-int/lit8 v0, v0, -1
    goto :L10
  :L11
  .line 174
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getBoundingBox()Lcom/google/zxing/pdf417/decoder/BoundingBox;
    move-result-object v0
  .line 175
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->isLeft()Z
    move-result p0
  .line 174
    invoke-virtual { v0, v5, v3, p0 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->addMissingRows(IIZ)Lcom/google/zxing/pdf417/decoder/BoundingBox;
    move-result-object p0
    return-object p0
.end method

.method private static adjustCodewordCount(Lcom/google/zxing/pdf417/decoder/DetectionResult;[[Lcom/google/zxing/pdf417/decoder/BarcodeValue;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 7
    const/4 v0, 0
  .line 237
    aget-object p1, p1, v0
    const/4 v1, 1
    aget-object p1, p1, v1
  .line 238
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v2
  .line 239
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeColumnCount()I
    move-result v3
  .line 240
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeRowCount()I
    move-result v4
    mul-int/2addr v3, v4
  .line 241
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeECLevel()I
    move-result p0
    invoke-static { p0 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->getNumberOfECCodeWords(I)I
    move-result p0
    sub-int/2addr v3, p0
  .line 242
    array-length p0, v2
    const/16 v4, 928
    if-nez p0, :L1
    if-lt v3, v1, :L0
    if-gt v3, v4, :L0
  .line 246
    invoke-virtual { p1, v3 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->setValue(I)V
    goto :L2
  :L0
  .line 244
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L1
  .line 247
    aget p0, v2, v0
    if-eq p0, v3, :L2
    if-lt v3, v1, :L2
    if-gt v3, v4, :L2
  .line 251
    invoke-virtual { p1, v3 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->setValue(I)V
  :L2
    return-void
.end method

.method private static adjustCodewordStartColumn(Lcom/google/zxing/common/BitMatrix;IIZII)I
  .registers 11
    if-eqz p3, :L0
    const/4 v0, -1
    goto :L1
  :L0
    const/4 v0, 1
  :L1
    const/4 v1, 0
    move v2, p4
  :L2
    const/4 v3, 2
    if-ge v1, v3, :L8
  :L3
    if-eqz p3, :L4
    if-lt v2, p1, :L7
    goto :L5
  :L4
    if-ge v2, p2, :L7
  :L5
  .line 509
    invoke-virtual { p0, v2, p5 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v4
    if-ne p3, v4, :L7
    sub-int v4, p4, v2
  .line 510
    invoke-static { v4 }, Ljava/lang/Math;->abs(I)I
    move-result v4
    if-le v4, v3, :L6
    return p4
  :L6
    add-int/2addr v2, v0
    goto :L3
  :L7
    neg-int v0, v0
    xor-int/lit8 p3, p3, 1
    add-int/lit8 v1, v1, 1
    goto :L2
  :L8
    return v2
.end method

.method private static checkCodewordSkew(III)Z
  .registers 3
    add-int/lit8 p1, p1, -2
    if-gt p1, p0, :L0
    add-int/lit8 p2, p2, 2
    if-gt p0, p2, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private static correctErrors([I[II)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .registers 5
    if-eqz p1, :L0
  .line 553
    array-length v0, p1
    div-int/lit8 v1, p2, 2
    add-int/lit8 v1, v1, 3
    if-gt v0, v1, :L1
  :L0
    if-ltz p2, :L1
    const/16 v0, 512
    if-gt p2, v0, :L1
  .line 560
    sget-object v0, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->errorCorrection:Lcom/google/zxing/pdf417/decoder/ec/ErrorCorrection;
    invoke-virtual { v0, p0, p2, p1 }, Lcom/google/zxing/pdf417/decoder/ec/ErrorCorrection;->decode([II[I)I
    move-result p0
    return p0
  :L1
  .line 558
    invoke-static { }, Lcom/google/zxing/ChecksumException;->getChecksumInstance()Lcom/google/zxing/ChecksumException;
    move-result-object p0
    throw p0
.end method

.method private static createBarcodeMatrix(Lcom/google/zxing/pdf417/decoder/DetectionResult;)[[Lcom/google/zxing/pdf417/decoder/BarcodeValue;
  .registers 12
  .line 336
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeRowCount()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeColumnCount()I
    move-result v1
    const/4 v2, 2
    add-int/2addr v1, v2
    new-array v2, v2, [I
    const/4 v3, 1
    aput v1, v2, v3
    const/4 v1, 0
    aput v0, v2, v1
    const-class v0, Lcom/google/zxing/pdf417/decoder/BarcodeValue;
    invoke-static { v0, v2 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[Lcom/google/zxing/pdf417/decoder/BarcodeValue;
    move v2, v1
  :L0
  .line 337
    array-length v3, v0
    if-ge v2, v3, :L3
    move v3, v1
  :L1
  .line 338
    aget-object v4, v0, v2
    array-length v5, v4
    if-ge v3, v5, :L2
  .line 339
    new-instance v5, Lcom/google/zxing/pdf417/decoder/BarcodeValue;
    invoke-direct { v5 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;-><init>()V
    aput-object v5, v4, v3
    add-int/lit8 v3, v3, 1
    goto :L1
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 344
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getDetectionResultColumns()[Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    move-result-object p0
    array-length v2, p0
    move v3, v1
    move v4, v3
  :L4
    if-ge v3, v2, :L9
    aget-object v5, p0, v3
    if-eqz v5, :L8
  .line 346
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v5
    array-length v6, v5
    move v7, v1
  :L5
    if-ge v7, v6, :L8
    aget-object v8, v5, v7
    if-eqz v8, :L7
  .line 348
    invoke-virtual { v8 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getRowNumber()I
    move-result v9
    if-ltz v9, :L7
  .line 350
    array-length v10, v0
    if-lt v9, v10, :L6
    goto :L7
  :L6
  .line 354
    aget-object v9, v0, v9
    aget-object v9, v9, v4
    invoke-virtual { v8 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getValue()I
    move-result v8
    invoke-virtual { v9, v8 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->setValue(I)V
  :L7
    add-int/lit8 v7, v7, 1
    goto :L5
  :L8
    add-int/lit8 v4, v4, 1
    add-int/lit8 v3, v3, 1
    goto :L4
  :L9
    return-object v0
.end method

.method private static createDecoderResult(Lcom/google/zxing/pdf417/decoder/DetectionResult;)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/ChecksumException;,
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 13
  .line 257
    invoke-static { p0 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->createBarcodeMatrix(Lcom/google/zxing/pdf417/decoder/DetectionResult;)[[Lcom/google/zxing/pdf417/decoder/BarcodeValue;
    move-result-object v0
  .line 258
    invoke-static { p0, v0 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->adjustCodewordCount(Lcom/google/zxing/pdf417/decoder/DetectionResult;[[Lcom/google/zxing/pdf417/decoder/BarcodeValue;)V
  .line 259
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 260
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeRowCount()I
    move-result v2
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeColumnCount()I
    move-result v3
    mul-int/2addr v2, v3
    new-array v2, v2, [I
  .line 261
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  .line 262
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
    const/4 v5, 0
    move v6, v5
  :L0
  .line 263
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeRowCount()I
    move-result v7
    if-ge v6, v7, :L6
    move v7, v5
  :L1
  .line 264
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeColumnCount()I
    move-result v8
    if-ge v7, v8, :L5
  .line 265
    aget-object v8, v0, v6
    add-int/lit8 v9, v7, 1
    aget-object v8, v8, v9
    invoke-virtual { v8 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v8
  .line 266
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeColumnCount()I
    move-result v10
    mul-int/2addr v10, v6
    add-int/2addr v10, v7
  .line 267
    array-length v7, v8
    if-nez v7, :L2
  .line 268
    invoke-static { v10 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    invoke-interface { v1, v7 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    goto :L4
  :L2
  .line 269
    array-length v7, v8
    const/4 v11, 1
    if-ne v7, v11, :L3
  .line 270
    aget v7, v8, v5
    aput v7, v2, v10
    goto :L4
  :L3
  .line 272
    invoke-static { v10 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
    invoke-interface { v4, v7 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 273
    invoke-interface { v3, v8 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L4
    move v7, v9
    goto :L1
  :L5
    add-int/lit8 v6, v6, 1
    goto :L0
  :L6
  .line 277
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v0
    new-array v6, v0, [[I
  :L7
    if-ge v5, v0, :L8
  .line 279
    invoke-interface { v3, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, [I
    aput-object v7, v6, v5
    add-int/lit8 v5, v5, 1
    goto :L7
  :L8
  .line 281
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeECLevel()I
    move-result p0
  .line 282
    invoke-static { v1 }, Lcom/google/zxing/pdf417/PDF417Common;->toIntArray(Ljava/util/Collection;)[I
    move-result-object v0
    invoke-static { v4 }, Lcom/google/zxing/pdf417/PDF417Common;->toIntArray(Ljava/util/Collection;)[I
    move-result-object v1
  .line 281
    invoke-static { p0, v2, v0, v1, v6 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->createDecoderResultFromAmbiguousValues(I[I[I[I[[I)Lcom/google/zxing/common/DecoderResult;
    move-result-object p0
    return-object p0
.end method

.method private static createDecoderResultFromAmbiguousValues(I[I[I[I[[I)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .catch Lcom/google/zxing/ChecksumException; { :L2 .. :L3 } :L4
  .registers 13
  .line 304
    array-length v0, p3
    new-array v1, v0, [I
    const/16 v2, 100
  :L0
    add-int/lit8 v3, v2, -1
    if-lez v2, :L10
    const/4 v2, 0
    move v4, v2
  :L1
    if-ge v4, v0, :L2
  .line 309
    aget v5, p3, v4
    aget-object v6, p4, v4
    aget v7, v1, v4
    aget v6, v6, v7
    aput v6, p1, v5
    add-int/lit8 v4, v4, 1
    goto :L1
  :L2
  .line 312
    invoke-static { p1, p0, p2 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->decodeCodewords([II[I)Lcom/google/zxing/common/DecoderResult;
    move-result-object p0
  :L3
    return-object p0
  :L4
    if-eqz v0, :L9
    move v4, v2
  :L5
    if-ge v4, v0, :L8
  .line 320
    aget v5, v1, v4
    aget-object v6, p4, v4
    array-length v6, v6
    add-int/lit8 v6, v6, -1
    if-ge v5, v6, :L6
    add-int/lit8 v5, v5, 1
  .line 321
    aput v5, v1, v4
    goto :L8
  :L6
  .line 324
    aput v2, v1, v4
    add-int/lit8 v5, v0, -1
    if-eq v4, v5, :L7
    add-int/lit8 v4, v4, 1
    goto :L5
  :L7
  .line 326
    invoke-static { }, Lcom/google/zxing/ChecksumException;->getChecksumInstance()Lcom/google/zxing/ChecksumException;
    move-result-object p0
    throw p0
  :L8
    move v2, v3
    goto :L0
  :L9
  .line 317
    invoke-static { }, Lcom/google/zxing/ChecksumException;->getChecksumInstance()Lcom/google/zxing/ChecksumException;
    move-result-object p0
    throw p0
  :L10
  .line 331
    invoke-static { }, Lcom/google/zxing/ChecksumException;->getChecksumInstance()Lcom/google/zxing/ChecksumException;
    move-result-object p0
    throw p0
.end method

.method public static decode(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;II)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .registers 28
  .line 60
    new-instance v6, Lcom/google/zxing/pdf417/decoder/BoundingBox;
    move-object v0, v6
    move-object/from16 v1, p0
    move-object/from16 v2, p1
    move-object/from16 v3, p2
    move-object/from16 v4, p3
    move-object/from16 v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;-><init>(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)V
    const/4 v0, 0
    const/4 v1, 1
    move-object v2, v0
    move v10, v1
  :L0
    move-object v9, v6
    if-eqz p1, :L1
    const/4 v6, 1
    move-object/from16 v3, p0
    move-object v4, v9
    move-object/from16 v5, p1
    move/from16 v7, p5
    move/from16 v8, p6
  .line 66
    invoke-static/range { v3 .. v8 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->getRowIndicatorColumn(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/pdf417/decoder/BoundingBox;Lcom/google/zxing/ResultPoint;ZII)Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;
    move-result-object v0
  :L1
    if-eqz p3, :L2
    const/4 v6, 0
    move-object/from16 v3, p0
    move-object v4, v9
    move-object/from16 v5, p3
    move/from16 v7, p5
    move/from16 v8, p6
  .line 70
    invoke-static/range { v3 .. v8 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->getRowIndicatorColumn(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/pdf417/decoder/BoundingBox;Lcom/google/zxing/ResultPoint;ZII)Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;
    move-result-object v2
  :L2
  .line 73
    invoke-static { v0, v2 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->merge(Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;)Lcom/google/zxing/pdf417/decoder/DetectionResult;
    move-result-object v3
    if-eqz v3, :L26
  .line 77
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBoundingBox()Lcom/google/zxing/pdf417/decoder/BoundingBox;
    move-result-object v6
    const/4 v4, 0
    if-eqz v10, :L4
    if-eqz v6, :L4
  .line 79
    invoke-virtual { v6 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMinY()I
    move-result v5
    invoke-virtual { v9 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMinY()I
    move-result v7
    if-lt v5, v7, :L3
    invoke-virtual { v6 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMaxY()I
    move-result v5
    invoke-virtual { v9 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMaxY()I
    move-result v7
    if-le v5, v7, :L4
  :L3
    move v10, v4
    goto :L0
  :L4
  .line 85
    invoke-virtual { v3, v9 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->setBoundingBox(Lcom/google/zxing/pdf417/decoder/BoundingBox;)V
  .line 86
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeColumnCount()I
    move-result v5
    add-int/2addr v5, v1
  .line 87
    invoke-virtual { v3, v4, v0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->setDetectionResultColumn(ILcom/google/zxing/pdf417/decoder/DetectionResultColumn;)V
  .line 88
    invoke-virtual { v3, v5, v2 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->setDetectionResultColumn(ILcom/google/zxing/pdf417/decoder/DetectionResultColumn;)V
    if-eqz v0, :L5
    move v0, v1
    goto :L6
  :L5
    move v0, v4
  :L6
    move/from16 v2, p5
    move/from16 v6, p6
    move v7, v1
  :L7
    if-gt v7, v5, :L25
    if-eqz v0, :L8
    move v8, v7
    goto :L9
  :L8
    sub-int v8, v5, v7
  :L9
  .line 93
    invoke-virtual { v3, v8 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getDetectionResultColumn(I)Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    move-result-object v10
    if-eqz v10, :L10
    goto/16 :L24
  :L10
    if-eqz v8, :L13
    if-ne v8, v5, :L11
    goto :L13
  :L11
  .line 101
    new-instance v10, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    invoke-direct { v10, v9 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;-><init>(Lcom/google/zxing/pdf417/decoder/BoundingBox;)V
  :L12
    move-object v15, v10
    goto :L16
  :L13
  .line 99
    new-instance v10, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;
    if-nez v8, :L14
    move v11, v1
    goto :L15
  :L14
    move v11, v4
  :L15
    invoke-direct { v10, v9, v11 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;-><init>(Lcom/google/zxing/pdf417/decoder/BoundingBox;Z)V
    goto :L12
  :L16
  .line 103
    invoke-virtual { v3, v8, v15 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->setDetectionResultColumn(ILcom/google/zxing/pdf417/decoder/DetectionResultColumn;)V
  .line 107
    invoke-virtual { v9 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMinY()I
    move-result v10
    const/4 v14, -1
    move v13, v10
    move v12, v14
  :L17
    invoke-virtual { v9 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMaxY()I
    move-result v10
    if-gt v13, v10, :L24
  .line 108
    invoke-static { v3, v8, v13, v0 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->getStartColumn(Lcom/google/zxing/pdf417/decoder/DetectionResult;IIZ)I
    move-result v10
    if-ltz v10, :L19
  .line 109
    invoke-virtual { v9 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMaxX()I
    move-result v11
    if-le v10, v11, :L18
    goto :L19
  :L18
    move/from16 v18, v10
    goto :L21
  :L19
    if-ne v12, v14, :L20
    move/from16 v19, v12
    move v11, v13
    move/from16 v20, v14
    move-object v1, v15
    goto :L22
  :L20
    move/from16 v18, v12
  :L21
  .line 115
    invoke-virtual { v9 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMinX()I
    move-result v11
    invoke-virtual { v9 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMaxX()I
    move-result v16
    move-object/from16 v10, p0
    move/from16 v19, v12
    move/from16 v12, v16
    move/from16 p1, v13
    move v13, v0
    move/from16 v20, v14
    move/from16 v14, v18
    move-object v1, v15
    move/from16 v15, p1
    move/from16 v16, v2
    move/from16 v17, v6
    invoke-static/range { v10 .. v17 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->detectCodeword(Lcom/google/zxing/common/BitMatrix;IIZIIII)Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v10
    move/from16 v11, p1
    if-eqz v10, :L22
  .line 118
    invoke-virtual { v1, v11, v10 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->setCodeword(ILcom/google/zxing/pdf417/decoder/Codeword;)V
  .line 120
    invoke-virtual { v10 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getWidth()I
    move-result v12
    invoke-static { v2, v12 }, Ljava/lang/Math;->min(II)I
    move-result v2
  .line 121
    invoke-virtual { v10 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getWidth()I
    move-result v10
    invoke-static { v6, v10 }, Ljava/lang/Math;->max(II)I
    move-result v6
    move/from16 v12, v18
    goto :L23
  :L22
    move/from16 v12, v19
  :L23
    add-int/lit8 v13, v11, 1
    move-object v15, v1
    move/from16 v14, v20
    const/4 v1, 1
    goto :L17
  :L24
    add-int/lit8 v7, v7, 1
    const/4 v1, 1
    goto/16 :L7
  :L25
  .line 125
    invoke-static { v3 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->createDecoderResult(Lcom/google/zxing/pdf417/decoder/DetectionResult;)Lcom/google/zxing/common/DecoderResult;
    move-result-object v0
    return-object v0
  :L26
  .line 75
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method

.method private static decodeCodewords([II[I)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .registers 5
  .line 528
    array-length v0, p0
    if-eqz v0, :L0
    add-int/lit8 v0, p1, 1
    const/4 v1, 1
    shl-int v0, v1, v0
  .line 533
    invoke-static { p0, p2, v0 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->correctErrors([I[II)I
    move-result v1
  .line 534
    invoke-static { p0, v0 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->verifyCodewordCount([II)V
  .line 537
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1 }, Lcom/google/zxing/pdf417/decoder/DecodedBitStreamParser;->decode([ILjava/lang/String;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p0
  .line 538
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/DecoderResult;->setErrorsCorrected(Ljava/lang/Integer;)V
  .line 539
    array-length p1, p2
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/DecoderResult;->setErasures(Ljava/lang/Integer;)V
    return-object p0
  :L0
  .line 529
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method private static detectCodeword(Lcom/google/zxing/common/BitMatrix;IIZIIII)Lcom/google/zxing/pdf417/decoder/Codeword;
  .registers 15
  .line 415
    invoke-static/range { p0 .. p5 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->adjustCodewordStartColumn(Lcom/google/zxing/common/BitMatrix;IIZII)I
    move-result p4
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    move v5, p5
  .line 420
    invoke-static/range { v0 .. v5 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->getModuleBitCount(Lcom/google/zxing/common/BitMatrix;IIZII)[I
    move-result-object p0
    const/4 p1, 0
    if-nez p0, :L0
    return-object p1
  :L0
  .line 425
    invoke-static { p0 }, Lcom/google/zxing/common/detector/MathUtils;->sum([I)I
    move-result p2
    if-eqz p3, :L1
    add-int p3, p4, p2
    goto :L4
  :L1
    const/4 p3, 0
  :L2
  .line 429
    array-length p5, p0
    div-int/lit8 p5, p5, 2
    if-ge p3, p5, :L3
  .line 430
    aget p5, p0, p3
  .line 431
    array-length v0, p0
    add-int/lit8 v0, v0, -1
    sub-int/2addr v0, p3
    aget v0, p0, v0
    aput v0, p0, p3
  .line 432
    array-length v0, p0
    add-int/lit8 v0, v0, -1
    sub-int/2addr v0, p3
    aput p5, p0, v0
    add-int/lit8 p3, p3, 1
    goto :L2
  :L3
    sub-int p3, p4, p2
    move v6, p4
    move p4, p3
    move p3, v6
  :L4
  .line 451
    invoke-static { p2, p6, p7 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->checkCodewordSkew(III)Z
    move-result p2
    if-nez p2, :L5
    return-object p1
  :L5
  .line 457
    invoke-static { p0 }, Lcom/google/zxing/pdf417/decoder/PDF417CodewordDecoder;->getDecodedValue([I)I
    move-result p0
  .line 458
    invoke-static { p0 }, Lcom/google/zxing/pdf417/PDF417Common;->getCodeword(I)I
    move-result p2
    const/4 p5, -1
    if-ne p2, p5, :L6
    return-object p1
  :L6
  .line 462
    new-instance p1, Lcom/google/zxing/pdf417/decoder/Codeword;
    invoke-static { p0 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->getCodewordBucketNumber(I)I
    move-result p0
    invoke-direct { p1, p4, p3, p0, p2 }, Lcom/google/zxing/pdf417/decoder/Codeword;-><init>(IIII)V
    return-object p1
.end method

.method private static getBarcodeMetadata(Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;)Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
  .registers 5
    const/4 v0, 0
    if-eqz p0, :L3
  .line 190
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getBarcodeMetadata()Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
    move-result-object p0
    if-nez p0, :L0
    goto :L3
  :L0
    if-eqz p1, :L2
  .line 195
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getBarcodeMetadata()Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
    move-result-object p1
    if-nez p1, :L1
    goto :L2
  :L1
  .line 199
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getColumnCount()I
    move-result v1
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getColumnCount()I
    move-result v2
    if-eq v1, v2, :L2
  .line 200
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getErrorCorrectionLevel()I
    move-result v1
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getErrorCorrectionLevel()I
    move-result v2
    if-eq v1, v2, :L2
  .line 201
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getRowCount()I
    move-result v1
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;->getRowCount()I
    move-result p1
    if-eq v1, p1, :L2
    return-object v0
  :L2
    return-object p0
  :L3
    if-nez p1, :L4
    goto :L5
  :L4
  .line 191
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->getBarcodeMetadata()Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
    move-result-object v0
  :L5
    return-object v0
.end method

.method private static getBitCountForCodeword(I)[I
  .registers 5
    const/16 v0, 8
  .line 590
    new-array v0, v0, [I
    const/4 v1, 0
    const/4 v2, 7
  :L0
    and-int/lit8 v3, p0, 1
    if-eq v3, v1, :L2
    add-int/lit8 v2, v2, -1
    if-gez v2, :L1
    return-object v0
  :L1
    move v1, v3
  :L2
  .line 601
    aget v3, v0, v2
    add-int/lit8 v3, v3, 1
    aput v3, v0, v2
    shr-int/lit8 p0, p0, 1
    goto :L0
.end method

.method private static getCodewordBucketNumber(I)I
  .registers 1
  .line 608
    invoke-static { p0 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->getBitCountForCodeword(I)[I
    move-result-object p0
    invoke-static { p0 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->getCodewordBucketNumber([I)I
    move-result p0
    return p0
.end method

.method private static getCodewordBucketNumber([I)I
  .registers 3
    const/4 v0, 0
  .line 612
    aget v0, p0, v0
    const/4 v1, 2
    aget v1, p0, v1
    sub-int/2addr v0, v1
    const/4 v1, 4
    aget v1, p0, v1
    add-int/2addr v0, v1
    const/4 v1, 6
    aget p0, p0, v1
    sub-int/2addr v0, p0
    add-int/lit8 v0, v0, 9
    rem-int/lit8 v0, v0, 9
    return v0
.end method

.method private static getMax([I)I
  .registers 5
  .line 180
    array-length v0, p0
    const/4 v1, -1
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L1
    aget v3, p0, v2
  .line 181
    invoke-static { v1, v3 }, Ljava/lang/Math;->max(II)I
    move-result v1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return v1
.end method

.method private static getModuleBitCount(Lcom/google/zxing/common/BitMatrix;IIZII)[I
  .registers 13
    const/16 v0, 8
  .line 472
    new-array v1, v0, [I
    const/4 v2, 1
    if-eqz p3, :L0
    move v3, v2
    goto :L1
  :L0
    const/4 v3, -1
  :L1
    const/4 v4, 0
    move v5, p3
  :L2
    if-eqz p3, :L3
    if-ge p4, p2, :L6
    goto :L4
  :L3
    if-lt p4, p1, :L6
  :L4
    if-ge v4, v0, :L6
  .line 478
    invoke-virtual { p0, p4, p5 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v6
    if-ne v6, v5, :L5
  .line 479
    aget v6, v1, v4
    add-int/2addr v6, v2
    aput v6, v1, v4
    add-int/2addr p4, v3
    goto :L2
  :L5
    add-int/lit8 v4, v4, 1
    xor-int/lit8 v5, v5, 1
    goto :L2
  :L6
    if-eq v4, v0, :L9
    if-eqz p3, :L7
    move p1, p2
  :L7
    if-ne p4, p1, :L8
    const/4 p0, 7
    if-ne v4, p0, :L8
    goto :L9
  :L8
    const/4 p0, 0
    return-object p0
  :L9
    return-object v1
.end method

.method private static getNumberOfECCodeWords(I)I
  .registers 2
    const/4 v0, 2
    shl-int p0, v0, p0
    return p0
.end method

.method private static getRowIndicatorColumn(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/pdf417/decoder/BoundingBox;Lcom/google/zxing/ResultPoint;ZII)Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;
  .registers 21
    move/from16 v8, p3
  .line 213
    new-instance v9, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;
    move-object/from16 v10, p1
    invoke-direct { v9, v10, v8 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;-><init>(Lcom/google/zxing/pdf417/decoder/BoundingBox;Z)V
    const/4 v0, 0
    move v11, v0
  :L0
    const/4 v0, 2
    if-ge v11, v0, :L8
    if-nez v11, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, -1
  :L2
    move v12, v0
  .line 217
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    float-to-int v0, v0
  .line 218
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    float-to-int v1, v1
    move v13, v0
    move v14, v1
  :L3
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMaxY()I
    move-result v0
    if-gt v14, v0, :L7
  .line 219
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMinY()I
    move-result v0
    if-lt v14, v0, :L7
    const/4 v1, 0
  .line 220
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v2
    move-object v0, p0
    move/from16 v3, p3
    move v4, v13
    move v5, v14
    move/from16 v6, p4
    move/from16 v7, p5
    invoke-static/range { v0 .. v7 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->detectCodeword(Lcom/google/zxing/common/BitMatrix;IIZIIII)Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v0
    if-eqz v0, :L6
  .line 223
    invoke-virtual { v9, v14, v0 }, Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;->setCodeword(ILcom/google/zxing/pdf417/decoder/Codeword;)V
    if-eqz v8, :L4
  .line 225
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getStartX()I
    move-result v0
    goto :L5
  :L4
  .line 227
    invoke-virtual { v0 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getEndX()I
    move-result v0
  :L5
    move v13, v0
  :L6
    add-int/2addr v14, v12
    goto :L3
  :L7
    add-int/lit8 v11, v11, 1
    goto :L0
  :L8
    return-object v9
.end method

.method private static getStartColumn(Lcom/google/zxing/pdf417/decoder/DetectionResult;IIZ)I
  .registers 10
    if-eqz p3, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, -1
  :L1
    sub-int v1, p1, v0
  .line 374
    invoke-static { p0, v1 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->isValidBarcodeColumn(Lcom/google/zxing/pdf417/decoder/DetectionResult;I)Z
    move-result v2
    if-eqz v2, :L2
  .line 375
    invoke-virtual { p0, v1 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getDetectionResultColumn(I)Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    move-result-object v2
    invoke-virtual { v2, p2 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodeword(I)Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v2
    goto :L3
  :L2
    const/4 v2, 0
  :L3
    if-eqz v2, :L6
    if-eqz p3, :L4
  .line 378
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getEndX()I
    move-result p0
    goto :L5
  :L4
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getStartX()I
    move-result p0
  :L5
    return p0
  :L6
  .line 380
    invoke-virtual { p0, p1 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getDetectionResultColumn(I)Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    move-result-object v2
    invoke-virtual { v2, p2 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewordNearby(I)Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v2
    if-eqz v2, :L9
    if-eqz p3, :L7
  .line 382
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getStartX()I
    move-result p0
    goto :L8
  :L7
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getEndX()I
    move-result p0
  :L8
    return p0
  :L9
  .line 384
    invoke-static { p0, v1 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->isValidBarcodeColumn(Lcom/google/zxing/pdf417/decoder/DetectionResult;I)Z
    move-result v3
    if-eqz v3, :L10
  .line 385
    invoke-virtual { p0, v1 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getDetectionResultColumn(I)Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    move-result-object v1
    invoke-virtual { v1, p2 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewordNearby(I)Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v2
  :L10
    if-eqz v2, :L13
    if-eqz p3, :L11
  .line 388
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getEndX()I
    move-result p0
    goto :L12
  :L11
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getStartX()I
    move-result p0
  :L12
    return p0
  :L13
    const/4 p2, 0
    move v1, p2
  :L14
    sub-int/2addr p1, v0
  .line 392
    invoke-static { p0, p1 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->isValidBarcodeColumn(Lcom/google/zxing/pdf417/decoder/DetectionResult;I)Z
    move-result v2
    if-eqz v2, :L20
  .line 394
    invoke-virtual { p0, p1 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getDetectionResultColumn(I)Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/zxing/pdf417/decoder/DetectionResultColumn;->getCodewords()[Lcom/google/zxing/pdf417/decoder/Codeword;
    move-result-object v2
    array-length v3, v2
    move v4, p2
  :L15
    if-ge v4, v3, :L19
    aget-object v5, v2, v4
    if-eqz v5, :L18
    if-eqz p3, :L16
  .line 396
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getEndX()I
    move-result p0
    goto :L17
  :L16
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getStartX()I
    move-result p0
  :L17
    mul-int/2addr v0, v1
  .line 399
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getEndX()I
    move-result p1
    invoke-virtual { v5 }, Lcom/google/zxing/pdf417/decoder/Codeword;->getStartX()I
    move-result p2
    sub-int/2addr p1, p2
    mul-int/2addr v0, p1
    add-int/2addr p0, v0
    return p0
  :L18
    add-int/lit8 v4, v4, 1
    goto :L15
  :L19
    add-int/lit8 v1, v1, 1
    goto :L14
  :L20
  .line 404
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBoundingBox()Lcom/google/zxing/pdf417/decoder/BoundingBox;
    move-result-object p0
    if-eqz p3, :L21
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMinX()I
    move-result p0
    goto :L22
  :L21
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->getMaxX()I
    move-result p0
  :L22
    return p0
.end method

.method private static isValidBarcodeColumn(Lcom/google/zxing/pdf417/decoder/DetectionResult;I)Z
  .registers 3
    if-ltz p1, :L0
  .line 365
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;->getBarcodeColumnCount()I
    move-result p0
    const/4 v0, 1
    add-int/2addr p0, v0
    if-gt p1, p0, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private static merge(Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;)Lcom/google/zxing/pdf417/decoder/DetectionResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    if-nez p1, :L0
    return-object v0
  :L0
  .line 134
    invoke-static { p0, p1 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->getBarcodeMetadata(Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;)Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;
    move-result-object v1
    if-nez v1, :L1
    return-object v0
  :L1
  .line 138
    invoke-static { p0 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->adjustBoundingBox(Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;)Lcom/google/zxing/pdf417/decoder/BoundingBox;
    move-result-object p0
  .line 139
    invoke-static { p1 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->adjustBoundingBox(Lcom/google/zxing/pdf417/decoder/DetectionResultRowIndicatorColumn;)Lcom/google/zxing/pdf417/decoder/BoundingBox;
    move-result-object p1
  .line 138
    invoke-static { p0, p1 }, Lcom/google/zxing/pdf417/decoder/BoundingBox;->merge(Lcom/google/zxing/pdf417/decoder/BoundingBox;Lcom/google/zxing/pdf417/decoder/BoundingBox;)Lcom/google/zxing/pdf417/decoder/BoundingBox;
    move-result-object p0
  .line 140
    new-instance p1, Lcom/google/zxing/pdf417/decoder/DetectionResult;
    invoke-direct { p1, v1, p0 }, Lcom/google/zxing/pdf417/decoder/DetectionResult;-><init>(Lcom/google/zxing/pdf417/decoder/BarcodeMetadata;Lcom/google/zxing/pdf417/decoder/BoundingBox;)V
    return-object p1
.end method

.method public static toString([[Lcom/google/zxing/pdf417/decoder/BarcodeValue;)Ljava/lang/String;
  .catchall { :L0 .. :L6 } :L7
  .catchall { :L8 .. :L9 } :L9
  .catchall { :L10 .. :L11 } :L12
  .registers 9
  .line 616
    new-instance v0, Ljava/util/Formatter;
    invoke-direct { v0 }, Ljava/util/Formatter;-><init>()V
    const/4 v1, 0
    move v2, v1
  :L0
  .line 617
    array-length v3, p0
    if-ge v2, v3, :L5
  .line 618
    const-string v3, "Row %2d: "
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v0, v3, v4 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    move v3, v1
  :L1
  .line 619
    aget-object v4, p0, v2
    array-length v5, v4
    if-ge v3, v5, :L4
  .line 620
    aget-object v4, v4, v3
  .line 621
    invoke-virtual { v4 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v5
    array-length v5, v5
    if-nez v5, :L2
  .line 622
    const-string v4, "        "
    const/4 v5, 0
    move-object v6, v5
    check-cast v6, [Ljava/lang/Object;
    invoke-virtual { v0, v4, v5 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    goto :L3
  :L2
  .line 624
    const-string v5, "%4d(%2d)"
    invoke-virtual { v4 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v6
    aget v6, v6, v1
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
  .line 625
    invoke-virtual { v4 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getValue()[I
    move-result-object v7
    aget v7, v7, v1
    invoke-virtual { v4, v7 }, Lcom/google/zxing/pdf417/decoder/BarcodeValue;->getConfidence(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array { v6, v4 }, [Ljava/lang/Object;
    move-result-object v4
  .line 624
    invoke-virtual { v0, v5, v4 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
  :L3
    add-int/lit8 v3, v3, 1
    goto :L1
  :L4
  .line 628
    const-string v3, "%n"
    new-array v4, v1, [Ljava/lang/Object;
    invoke-virtual { v0, v3, v4 }, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L5
  .line 630
    invoke-virtual { v0 }, Ljava/util/Formatter;->toString()Ljava/lang/String;
    move-result-object p0
  :L6
  .line 631
    invoke-virtual { v0 }, Ljava/util/Formatter;->close()V
    return-object p0
  :L7
    move-exception p0
  :L8
  .line 616
    throw p0
  :L9
    move-exception v1
  :L10
  .line 631
    invoke-virtual { v0 }, Ljava/util/Formatter;->close()V
  :L11
    goto :L13
  :L12
    move-exception v0
    invoke-virtual { p0, v0 }, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
  :L13
    throw v1
.end method

.method private static verifyCodewordCount([II)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 5
  .line 567
    array-length v0, p0
    const/4 v1, 4
    if-lt v0, v1, :L3
    const/4 v0, 0
  .line 575
    aget v1, p0, v0
  .line 576
    array-length v2, p0
    if-gt v1, v2, :L2
    if-nez v1, :L1
  .line 581
    array-length v1, p0
    if-ge p1, v1, :L0
  .line 582
    array-length v1, p0
    sub-int/2addr v1, p1
    aput v1, p0, v0
    goto :L1
  :L0
  .line 584
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L1
    return-void
  :L2
  .line 577
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L3
  .line 570
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method
