.class public Lcom/google/zxing/qrcode/QRCodeReader;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Reader;
.source "QRCodeReader.java"

.field private final static NO_POINTS:[Lcom/google/zxing/ResultPoint;

.field private final decoder:Lcom/google/zxing/qrcode/decoder/Decoder;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 46
    new-array v0, v0, [Lcom/google/zxing/ResultPoint;
    sput-object v0, Lcom/google/zxing/qrcode/QRCodeReader;->NO_POINTS:[Lcom/google/zxing/ResultPoint;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 48
    new-instance v0, Lcom/google/zxing/qrcode/decoder/Decoder;
    invoke-direct { v0 }, Lcom/google/zxing/qrcode/decoder/Decoder;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/qrcode/QRCodeReader;->decoder:Lcom/google/zxing/qrcode/decoder/Decoder;
    return-void
.end method

.method private static extractPureBits(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 12
  .line 120
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getTopLeftOnBit()[I
    move-result-object v0
  .line 121
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getBottomRightOnBit()[I
    move-result-object v1
    if-eqz v0, :L14
    if-eqz v1, :L14
  .line 126
    invoke-static { v0, p0 }, Lcom/google/zxing/qrcode/QRCodeReader;->moduleSize([ILcom/google/zxing/common/BitMatrix;)F
    move-result v2
    const/4 v3, 1
  .line 128
    aget v4, v0, v3
  .line 129
    aget v5, v1, v3
    const/4 v6, 0
  .line 130
    aget v0, v0, v6
  .line 131
    aget v1, v1, v6
    if-ge v0, v1, :L13
    if-ge v4, v5, :L13
    sub-int v7, v5, v4
    sub-int v8, v1, v0
    if-eq v7, v8, :L1
    add-int v1, v0, v7
  .line 142
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v8
    if-ge v1, v8, :L0
    goto :L1
  :L0
  .line 144
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L1
    sub-int v8, v1, v0
    add-int/2addr v8, v3
    int-to-float v8, v8
    div-float/2addr v8, v2
  .line 148
    invoke-static { v8 }, Ljava/lang/Math;->round(F)I
    move-result v8
    add-int/2addr v7, v3
    int-to-float v3, v7
    div-float/2addr v3, v2
  .line 149
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    if-lez v8, :L12
    if-lez v3, :L12
    if-ne v3, v8, :L11
    const/high16 v7, 16384
    div-float v7, v2, v7
    float-to-int v7, v7
    add-int/2addr v4, v7
    add-int/2addr v0, v7
    add-int/lit8 v9, v8, -1
    int-to-float v9, v9
    mul-float/2addr v9, v2
    float-to-int v9, v9
    add-int/2addr v9, v0
    sub-int/2addr v9, v1
    if-lez v9, :L3
    if-gt v9, v7, :L2
    sub-int/2addr v0, v9
    goto :L3
  :L2
  .line 172
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L3
    add-int/lit8 v1, v3, -1
    int-to-float v1, v1
    mul-float/2addr v1, v2
    float-to-int v1, v1
    add-int/2addr v1, v4
    sub-int/2addr v1, v5
    if-lez v1, :L5
    if-gt v1, v7, :L4
    sub-int/2addr v4, v1
    goto :L5
  :L4
  .line 181
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L5
  .line 187
    new-instance v1, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v1, v8, v3 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    move v5, v6
  :L6
    if-ge v5, v3, :L10
    int-to-float v7, v5
    mul-float/2addr v7, v2
    float-to-int v7, v7
    add-int/2addr v7, v4
    move v9, v6
  :L7
    if-ge v9, v8, :L9
    int-to-float v10, v9
    mul-float/2addr v10, v2
    float-to-int v10, v10
    add-int/2addr v10, v0
  .line 191
    invoke-virtual { p0, v10, v7 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v10
    if-eqz v10, :L8
  .line 192
    invoke-virtual { v1, v9, v5 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L8
    add-int/lit8 v9, v9, 1
    goto :L7
  :L9
    add-int/lit8 v5, v5, 1
    goto :L6
  :L10
    return-object v1
  :L11
  .line 155
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L12
  .line 151
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L13
  .line 135
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L14
  .line 123
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method private static moduleSize([ILcom/google/zxing/common/BitMatrix;)F
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 10
  .line 200
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v0
  .line 201
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v1
    const/4 v2, 0
  .line 202
    aget v3, p0, v2
    const/4 v4, 1
  .line 203
    aget v5, p0, v4
    move v6, v2
  :L0
    if-ge v3, v1, :L3
    if-ge v5, v0, :L3
  .line 207
    invoke-virtual { p1, v3, v5 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v7
    if-eq v4, v7, :L2
    add-int/lit8 v6, v6, 1
    const/4 v7, 5
    if-ne v6, v7, :L1
    goto :L3
  :L1
    xor-int/lit8 v4, v4, 1
  :L2
    add-int/lit8 v3, v3, 1
    add-int/lit8 v5, v5, 1
    goto :L0
  :L3
    if-eq v3, v1, :L4
    if-eq v5, v0, :L4
  .line 219
    aget p0, p0, v2
    sub-int/2addr v3, p0
    int-to-float p0, v3
    const/high16 p1, 16608
    div-float/2addr p0, p1
    return p0
  :L4
  .line 217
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
  .line 64
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/qrcode/QRCodeReader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
.end method

.method public final decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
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
  .line 72
    sget-object v0, Lcom/google/zxing/DecodeHintType;->PURE_BARCODE:Lcom/google/zxing/DecodeHintType;
    invoke-interface { p2, v0 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 73
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->getBlackMatrix()Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    invoke-static { p1 }, Lcom/google/zxing/qrcode/QRCodeReader;->extractPureBits(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
  .line 74
    iget-object v0, p0, Lcom/google/zxing/qrcode/QRCodeReader;->decoder:Lcom/google/zxing/qrcode/decoder/Decoder;
    invoke-virtual { v0, p1, p2 }, Lcom/google/zxing/qrcode/decoder/Decoder;->decode(Lcom/google/zxing/common/BitMatrix;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p1
  .line 75
    sget-object p2, Lcom/google/zxing/qrcode/QRCodeReader;->NO_POINTS:[Lcom/google/zxing/ResultPoint;
    goto :L1
  :L0
  .line 77
    new-instance v0, Lcom/google/zxing/qrcode/detector/Detector;
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->getBlackMatrix()Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/zxing/qrcode/detector/Detector;-><init>(Lcom/google/zxing/common/BitMatrix;)V
    invoke-virtual { v0, p2 }, Lcom/google/zxing/qrcode/detector/Detector;->detect(Ljava/util/Map;)Lcom/google/zxing/common/DetectorResult;
    move-result-object p1
  .line 78
    iget-object v0, p0, Lcom/google/zxing/qrcode/QRCodeReader;->decoder:Lcom/google/zxing/qrcode/decoder/Decoder;
    invoke-virtual { p1 }, Lcom/google/zxing/common/DetectorResult;->getBits()Lcom/google/zxing/common/BitMatrix;
    move-result-object v1
    invoke-virtual { v0, v1, p2 }, Lcom/google/zxing/qrcode/decoder/Decoder;->decode(Lcom/google/zxing/common/BitMatrix;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p2
  .line 79
    invoke-virtual { p1 }, Lcom/google/zxing/common/DetectorResult;->getPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object p1
    move-object v4, p2
    move-object p2, p1
    move-object p1, v4
  :L1
  .line 83
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getOther()Ljava/lang/Object;
    move-result-object v0
    instance-of v0, v0, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;
    if-eqz v0, :L2
  .line 84
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getOther()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;
    invoke-virtual { v0, p2 }, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;->applyMirroredCorrection([Lcom/google/zxing/ResultPoint;)V
  :L2
  .line 87
    new-instance v0, Lcom/google/zxing/Result;
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getText()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getRawBytes()[B
    move-result-object v2
    sget-object v3, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;
    invoke-direct { v0, v1, v2, p2, v3 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 88
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getByteSegments()Ljava/util/List;
    move-result-object p2
    if-eqz p2, :L3
  .line 90
    sget-object v1, Lcom/google/zxing/ResultMetadataType;->BYTE_SEGMENTS:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v0, v1, p2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L3
  .line 92
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getECLevel()Ljava/lang/String;
    move-result-object p2
    if-eqz p2, :L4
  .line 94
    sget-object v1, Lcom/google/zxing/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v0, v1, p2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L4
  .line 96
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->hasStructuredAppend()Z
    move-result p2
    if-eqz p2, :L5
  .line 97
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->STRUCTURED_APPEND_SEQUENCE:Lcom/google/zxing/ResultMetadataType;
  .line 98
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getStructuredAppendSequenceNumber()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
  .line 97
    invoke-virtual { v0, p2, v1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 99
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->STRUCTURED_APPEND_PARITY:Lcom/google/zxing/ResultMetadataType;
  .line 100
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getStructuredAppendParity()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
  .line 99
    invoke-virtual { v0, p2, v1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L5
  .line 102
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->ERRORS_CORRECTED:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getErrorsCorrected()Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, p2, v1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 103
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "]Q"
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

.method protected final getDecoder()Lcom/google/zxing/qrcode/decoder/Decoder;
  .registers 2
  .line 51
    iget-object v0, p0, Lcom/google/zxing/qrcode/QRCodeReader;->decoder:Lcom/google/zxing/qrcode/decoder/Decoder;
    return-object v0
.end method

.method public reset()V
  .registers 1
    return-void
.end method
