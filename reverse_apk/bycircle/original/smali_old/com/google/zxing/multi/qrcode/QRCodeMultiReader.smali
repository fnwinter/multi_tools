.class public final Lcom/google/zxing/multi/qrcode/QRCodeMultiReader;
.super Lcom/google/zxing/qrcode/QRCodeReader;
.implements Lcom/google/zxing/multi/MultipleBarcodeReader;
.source "QRCodeMultiReader.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/multi/qrcode/QRCodeMultiReader$SAComparator;
  }
.end annotation

.field private final static EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;

.field private final static NO_POINTS:[Lcom/google/zxing/ResultPoint;

.method static constructor <clinit>()V
  .registers 2
    const/4 v0, 0
  .line 50
    new-array v1, v0, [Lcom/google/zxing/Result;
    sput-object v1, Lcom/google/zxing/multi/qrcode/QRCodeMultiReader;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;
  .line 51
    new-array v0, v0, [Lcom/google/zxing/ResultPoint;
    sput-object v0, Lcom/google/zxing/multi/qrcode/QRCodeMultiReader;->NO_POINTS:[Lcom/google/zxing/ResultPoint;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 48
    invoke-direct { p0 }, Lcom/google/zxing/qrcode/QRCodeReader;-><init>()V
    return-void
.end method

.method static processStructuredAppend(Ljava/util/List;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/zxing/Result;",
      ">;)",
      "Ljava/util/List<",
      "Lcom/google/zxing/Result;",
      ">;"
    }
  .end annotation
  .registers 9
  .line 100
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 101
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 102
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/zxing/Result;
  .line 103
    invoke-virtual { v3 }, Lcom/google/zxing/Result;->getResultMetadata()Ljava/util/Map;
    move-result-object v4
    sget-object v5, Lcom/google/zxing/ResultMetadataType;->STRUCTURED_APPEND_SEQUENCE:Lcom/google/zxing/ResultMetadataType;
    invoke-interface { v4, v5 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L1
  .line 104
    invoke-interface { v1, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 106
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L2
  .line 109
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L3
    return-object p0
  :L3
  .line 114
    new-instance p0, Lcom/google/zxing/multi/qrcode/QRCodeMultiReader$SAComparator;
    const/4 v2, 0
    invoke-direct { p0, v2 }, Lcom/google/zxing/multi/qrcode/QRCodeMultiReader$SAComparator;-><init>(Lcom/google/zxing/multi/qrcode/QRCodeMultiReader$1;)V
    invoke-static { v1, p0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 115
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 116
    new-instance v2, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v2 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 117
    new-instance v3, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v3 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 118
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/zxing/Result;
  .line 119
    invoke-virtual { v4 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { p0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 120
    invoke-virtual { v4 }, Lcom/google/zxing/Result;->getRawBytes()[B
    move-result-object v5
  .line 121
    array-length v6, v5
    const/4 v7, 0
    invoke-virtual { v2, v5, v7, v6 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
  .line 124
    invoke-virtual { v4 }, Lcom/google/zxing/Result;->getResultMetadata()Ljava/util/Map;
    move-result-object v4
    sget-object v5, Lcom/google/zxing/ResultMetadataType;->BYTE_SEGMENTS:Lcom/google/zxing/ResultMetadataType;
    invoke-interface { v4, v5 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Iterable;
    if-eqz v4, :L4
  .line 126
    invoke-interface { v4 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L5
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L4
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, [B
  .line 127
    array-length v6, v5
    invoke-virtual { v3, v5, v7, v6 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :L5
  :L6
  .line 132
    new-instance v1, Lcom/google/zxing/Result;
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v2 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v2
    sget-object v4, Lcom/google/zxing/multi/qrcode/QRCodeMultiReader;->NO_POINTS:[Lcom/google/zxing/ResultPoint;
    sget-object v5, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;
    invoke-direct { v1, p0, v2, v4, v5 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 133
    invoke-virtual { v3 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result p0
    if-lez p0, :L7
  .line 134
    sget-object p0, Lcom/google/zxing/ResultMetadataType;->BYTE_SEGMENTS:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v3 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v2
    invoke-static { v2 }, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object v2
    invoke-virtual { v1, p0, v2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L7
  .line 136
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object v0
.end method

.method public decodeMultiple(Lcom/google/zxing/BinaryBitmap;)[Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 55
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/multi/qrcode/QRCodeMultiReader;->decodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)[Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
.end method

.method public decodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)[Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/BinaryBitmap;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)[",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catch Lcom/google/zxing/ReaderException; { :L1 .. :L6 } :L6
  .registers 12
  .line 60
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 61
    new-instance v1, Lcom/google/zxing/multi/qrcode/detector/MultiDetector;
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->getBlackMatrix()Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    invoke-direct { v1, p1 }, Lcom/google/zxing/multi/qrcode/detector/MultiDetector;-><init>(Lcom/google/zxing/common/BitMatrix;)V
    invoke-virtual { v1, p2 }, Lcom/google/zxing/multi/qrcode/detector/MultiDetector;->detectMulti(Ljava/util/Map;)[Lcom/google/zxing/common/DetectorResult;
    move-result-object p1
  .line 62
    array-length v1, p1
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L7
    aget-object v3, p1, v2
  :L1
  .line 64
    invoke-virtual { p0 }, Lcom/google/zxing/multi/qrcode/QRCodeMultiReader;->getDecoder()Lcom/google/zxing/qrcode/decoder/Decoder;
    move-result-object v4
    invoke-virtual { v3 }, Lcom/google/zxing/common/DetectorResult;->getBits()Lcom/google/zxing/common/BitMatrix;
    move-result-object v5
    invoke-virtual { v4, v5, p2 }, Lcom/google/zxing/qrcode/decoder/Decoder;->decode(Lcom/google/zxing/common/BitMatrix;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
    move-result-object v4
  .line 65
    invoke-virtual { v3 }, Lcom/google/zxing/common/DetectorResult;->getPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v3
  .line 67
    invoke-virtual { v4 }, Lcom/google/zxing/common/DecoderResult;->getOther()Ljava/lang/Object;
    move-result-object v5
    instance-of v5, v5, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;
    if-eqz v5, :L2
  .line 68
    invoke-virtual { v4 }, Lcom/google/zxing/common/DecoderResult;->getOther()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;
    invoke-virtual { v5, v3 }, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;->applyMirroredCorrection([Lcom/google/zxing/ResultPoint;)V
  :L2
  .line 70
    new-instance v5, Lcom/google/zxing/Result;
    invoke-virtual { v4 }, Lcom/google/zxing/common/DecoderResult;->getText()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v4 }, Lcom/google/zxing/common/DecoderResult;->getRawBytes()[B
    move-result-object v7
    sget-object v8, Lcom/google/zxing/BarcodeFormat;->QR_CODE:Lcom/google/zxing/BarcodeFormat;
    invoke-direct { v5, v6, v7, v3, v8 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 72
    invoke-virtual { v4 }, Lcom/google/zxing/common/DecoderResult;->getByteSegments()Ljava/util/List;
    move-result-object v3
    if-eqz v3, :L3
  .line 74
    sget-object v6, Lcom/google/zxing/ResultMetadataType;->BYTE_SEGMENTS:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v5, v6, v3 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L3
  .line 76
    invoke-virtual { v4 }, Lcom/google/zxing/common/DecoderResult;->getECLevel()Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :L4
  .line 78
    sget-object v6, Lcom/google/zxing/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v5, v6, v3 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L4
  .line 80
    invoke-virtual { v4 }, Lcom/google/zxing/common/DecoderResult;->hasStructuredAppend()Z
    move-result v3
    if-eqz v3, :L5
  .line 81
    sget-object v3, Lcom/google/zxing/ResultMetadataType;->STRUCTURED_APPEND_SEQUENCE:Lcom/google/zxing/ResultMetadataType;
  .line 82
    invoke-virtual { v4 }, Lcom/google/zxing/common/DecoderResult;->getStructuredAppendSequenceNumber()I
    move-result v6
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
  .line 81
    invoke-virtual { v5, v3, v6 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 83
    sget-object v3, Lcom/google/zxing/ResultMetadataType;->STRUCTURED_APPEND_PARITY:Lcom/google/zxing/ResultMetadataType;
  .line 84
    invoke-virtual { v4 }, Lcom/google/zxing/common/DecoderResult;->getStructuredAppendParity()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
  .line 83
    invoke-virtual { v5, v3, v4 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L5
  .line 86
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L6
    add-int/lit8 v2, v2, 1
    goto :L0
  :L7
  .line 91
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :L8
  .line 92
    sget-object p1, Lcom/google/zxing/multi/qrcode/QRCodeMultiReader;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;
    return-object p1
  :L8
  .line 94
    invoke-static { v0 }, Lcom/google/zxing/multi/qrcode/QRCodeMultiReader;->processStructuredAppend(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
  .line 95
    sget-object p2, Lcom/google/zxing/multi/qrcode/QRCodeMultiReader;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;
    invoke-interface { p1, p2 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Lcom/google/zxing/Result;
    return-object p1
.end method
