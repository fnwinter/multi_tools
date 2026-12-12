.class public final Lcom/google/zxing/datamatrix/DataMatrixReader;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Reader;
.source "DataMatrixReader.java"

.field private final static NO_POINTS:[Lcom/google/zxing/ResultPoint;

.field private final decoder:Lcom/google/zxing/datamatrix/decoder/Decoder;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 45
    new-array v0, v0, [Lcom/google/zxing/ResultPoint;
    sput-object v0, Lcom/google/zxing/datamatrix/DataMatrixReader;->NO_POINTS:[Lcom/google/zxing/ResultPoint;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 43
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 47
    new-instance v0, Lcom/google/zxing/datamatrix/decoder/Decoder;
    invoke-direct { v0 }, Lcom/google/zxing/datamatrix/decoder/Decoder;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/datamatrix/DataMatrixReader;->decoder:Lcom/google/zxing/datamatrix/decoder/Decoder;
    return-void
.end method

.method private static extractPureBits(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 12
  .line 104
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getTopLeftOnBit()[I
    move-result-object v0
  .line 105
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getBottomRightOnBit()[I
    move-result-object v1
    if-eqz v0, :L6
    if-eqz v1, :L6
  .line 110
    invoke-static { v0, p0 }, Lcom/google/zxing/datamatrix/DataMatrixReader;->moduleSize([ILcom/google/zxing/common/BitMatrix;)I
    move-result v2
    const/4 v3, 1
  .line 112
    aget v4, v0, v3
  .line 113
    aget v5, v1, v3
    const/4 v6, 0
  .line 114
    aget v0, v0, v6
  .line 115
    aget v1, v1, v6
    sub-int/2addr v1, v0
    add-int/2addr v1, v3
  .line 117
    div-int/2addr v1, v2
    sub-int/2addr v5, v4
    add-int/2addr v5, v3
  .line 118
    div-int/2addr v5, v2
    if-lez v1, :L5
    if-lez v5, :L5
  .line 126
    div-int/lit8 v3, v2, 2
    add-int/2addr v4, v3
    add-int/2addr v0, v3
  .line 131
    new-instance v3, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v3, v1, v5 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    move v7, v6
  :L0
    if-ge v7, v5, :L4
    mul-int v8, v7, v2
    add-int/2addr v8, v4
    move v9, v6
  :L1
    if-ge v9, v1, :L3
    mul-int v10, v9, v2
    add-int/2addr v10, v0
  .line 135
    invoke-virtual { p0, v10, v8 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v10
    if-eqz v10, :L2
  .line 136
    invoke-virtual { v3, v9, v7 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L2
    add-int/lit8 v9, v9, 1
    goto :L1
  :L3
    add-int/lit8 v7, v7, 1
    goto :L0
  :L4
    return-object v3
  :L5
  .line 120
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L6
  .line 107
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private static moduleSize([ILcom/google/zxing/common/BitMatrix;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 7
  .line 144
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v0
    const/4 v1, 0
  .line 145
    aget v2, p0, v1
    const/4 v3, 1
  .line 146
    aget v3, p0, v3
  :L0
    if-ge v2, v0, :L1
  .line 147
    invoke-virtual { p1, v2, v3 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v4
    if-eqz v4, :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    if-eq v2, v0, :L3
  .line 154
    aget p0, p0, v1
    sub-int/2addr v2, p0
    if-eqz v2, :L2
    return v2
  :L2
  .line 156
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L3
  .line 151
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method public decode(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/ChecksumException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 59
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/datamatrix/DataMatrixReader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
.end method

.method public decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/BinaryBitmap;",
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
  .registers 8
    if-eqz p2, :L0
  .line 67
    sget-object v0, Lcom/google/zxing/DecodeHintType;->PURE_BARCODE:Lcom/google/zxing/DecodeHintType;
    invoke-interface { p2, v0 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L0
  .line 68
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->getBlackMatrix()Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/DataMatrixReader;->extractPureBits(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
  .line 69
    iget-object p2, p0, Lcom/google/zxing/datamatrix/DataMatrixReader;->decoder:Lcom/google/zxing/datamatrix/decoder/Decoder;
    invoke-virtual { p2, p1 }, Lcom/google/zxing/datamatrix/decoder/Decoder;->decode(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p1
  .line 70
    sget-object p2, Lcom/google/zxing/datamatrix/DataMatrixReader;->NO_POINTS:[Lcom/google/zxing/ResultPoint;
    goto :L1
  :L0
  .line 72
    new-instance p2, Lcom/google/zxing/datamatrix/detector/Detector;
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->getBlackMatrix()Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    invoke-direct { p2, p1 }, Lcom/google/zxing/datamatrix/detector/Detector;-><init>(Lcom/google/zxing/common/BitMatrix;)V
    invoke-virtual { p2 }, Lcom/google/zxing/datamatrix/detector/Detector;->detect()Lcom/google/zxing/common/DetectorResult;
    move-result-object p1
  .line 73
    iget-object p2, p0, Lcom/google/zxing/datamatrix/DataMatrixReader;->decoder:Lcom/google/zxing/datamatrix/decoder/Decoder;
    invoke-virtual { p1 }, Lcom/google/zxing/common/DetectorResult;->getBits()Lcom/google/zxing/common/BitMatrix;
    move-result-object v0
    invoke-virtual { p2, v0 }, Lcom/google/zxing/datamatrix/decoder/Decoder;->decode(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p2
  .line 74
    invoke-virtual { p1 }, Lcom/google/zxing/common/DetectorResult;->getPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object p1
    move-object v4, p2
    move-object p2, p1
    move-object p1, v4
  :L1
  .line 76
    new-instance v0, Lcom/google/zxing/Result;
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getText()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getRawBytes()[B
    move-result-object v2
    sget-object v3, Lcom/google/zxing/BarcodeFormat;->DATA_MATRIX:Lcom/google/zxing/BarcodeFormat;
    invoke-direct { v0, v1, v2, p2, v3 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 78
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getByteSegments()Ljava/util/List;
    move-result-object p2
    if-eqz p2, :L2
  .line 80
    sget-object v1, Lcom/google/zxing/ResultMetadataType;->BYTE_SEGMENTS:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v0, v1, p2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L2
  .line 82
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getECLevel()Ljava/lang/String;
    move-result-object p2
    if-eqz p2, :L3
  .line 84
    sget-object v1, Lcom/google/zxing/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v0, v1, p2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L3
  .line 86
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->ERRORS_CORRECTED:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getErrorsCorrected()Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, p2, v1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 87
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "]d"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getSymbologyModifier()I
    move-result p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p2, p1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
    return-object v0
.end method

.method public reset()V
  .registers 1
    return-void
.end method
