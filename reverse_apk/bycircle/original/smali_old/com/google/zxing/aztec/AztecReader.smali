.class public final Lcom/google/zxing/aztec/AztecReader;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Reader;
.source "AztecReader.java"

.method public constructor <init>()V
  .registers 1
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public decode(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 52
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/aztec/AztecReader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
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
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L0 .. :L1 } :L11
  .catch Lcom/google/zxing/FormatException; { :L0 .. :L1 } :L8
  .catch Lcom/google/zxing/NotFoundException; { :L1 .. :L2 } :L7
  .catch Lcom/google/zxing/FormatException; { :L1 .. :L2 } :L6
  .catch Lcom/google/zxing/NotFoundException; { :L2 .. :L3 } :L5
  .catch Lcom/google/zxing/FormatException; { :L2 .. :L3 } :L4
  .catch Lcom/google/zxing/NotFoundException; { :L15 .. :L16 } :L18
  .catch Lcom/google/zxing/FormatException; { :L15 .. :L16 } :L17
  .registers 13
  .line 61
    new-instance v0, Lcom/google/zxing/aztec/detector/Detector;
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->getBlackMatrix()Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/zxing/aztec/detector/Detector;-><init>(Lcom/google/zxing/common/BitMatrix;)V
    const/4 p1, 0
    const/4 v1, 0
  :L0
  .line 66
    invoke-virtual { v0, v1 }, Lcom/google/zxing/aztec/detector/Detector;->detect(Z)Lcom/google/zxing/aztec/AztecDetectorResult;
    move-result-object v2
  .line 67
    invoke-virtual { v2 }, Lcom/google/zxing/aztec/AztecDetectorResult;->getPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v3
  :L1
  .line 68
    invoke-virtual { v2 }, Lcom/google/zxing/aztec/AztecDetectorResult;->getErrorsCorrected()I
    move-result v4
  :L2
  .line 69
    new-instance v5, Lcom/google/zxing/aztec/decoder/Decoder;
    invoke-direct { v5 }, Lcom/google/zxing/aztec/decoder/Decoder;-><init>()V
    invoke-virtual { v5, v2 }, Lcom/google/zxing/aztec/decoder/Decoder;->decode(Lcom/google/zxing/aztec/AztecDetectorResult;)Lcom/google/zxing/common/DecoderResult;
    move-result-object v2
  :L3
    move v5, v4
    move-object v4, v3
    move-object v3, p1
    move-object p1, v2
    move-object v2, v3
    goto :L14
  :L4
    move-exception v2
    goto :L10
  :L5
    move-exception v2
    goto :L13
  :L6
    move-exception v2
    goto :L9
  :L7
    move-exception v2
    goto :L12
  :L8
    move-exception v2
    move-object v3, p1
  :L9
    move v4, v1
  :L10
    move v5, v4
    move-object v4, v3
    move-object v3, v2
    move-object v2, p1
    goto :L14
  :L11
    move-exception v2
    move-object v3, p1
  :L12
    move v4, v1
  :L13
    move v5, v4
    move-object v4, v3
    move-object v3, p1
  :L14
    if-nez p1, :L22
    const/4 p1, 1
  :L15
  .line 77
    invoke-virtual { v0, p1 }, Lcom/google/zxing/aztec/detector/Detector;->detect(Z)Lcom/google/zxing/aztec/AztecDetectorResult;
    move-result-object p1
  .line 78
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/AztecDetectorResult;->getPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v4
  .line 79
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/AztecDetectorResult;->getErrorsCorrected()I
    move-result v5
  .line 80
    new-instance v0, Lcom/google/zxing/aztec/decoder/Decoder;
    invoke-direct { v0 }, Lcom/google/zxing/aztec/decoder/Decoder;-><init>()V
    invoke-virtual { v0, p1 }, Lcom/google/zxing/aztec/decoder/Decoder;->decode(Lcom/google/zxing/aztec/AztecDetectorResult;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p1
  :L16
    goto :L22
  :L17
    move-exception p1
    goto :L19
  :L18
    move-exception p1
  :L19
    if-nez v2, :L21
    if-eqz v3, :L20
  .line 86
    throw v3
  :L20
  .line 88
    throw p1
  :L21
  .line 83
    throw v2
  :L22
    move-object v6, v4
    move v0, v5
    if-eqz p2, :L24
  .line 93
    sget-object v2, Lcom/google/zxing/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/google/zxing/DecodeHintType;
    invoke-interface { p2, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/google/zxing/ResultPointCallback;
    if-eqz p2, :L24
  .line 95
    array-length v2, v6
  :L23
    if-ge v1, v2, :L24
    aget-object v3, v6, v1
  .line 96
    invoke-interface { p2, v3 }, Lcom/google/zxing/ResultPointCallback;->foundPossibleResultPoint(Lcom/google/zxing/ResultPoint;)V
    add-int/lit8 v1, v1, 1
    goto :L23
  :L24
  .line 101
    new-instance p2, Lcom/google/zxing/Result;
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getText()Ljava/lang/String;
    move-result-object v3
  .line 102
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getRawBytes()[B
    move-result-object v4
  .line 103
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getNumBits()I
    move-result v5
    sget-object v7, Lcom/google/zxing/BarcodeFormat;->AZTEC:Lcom/google/zxing/BarcodeFormat;
  .line 106
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v8
    move-object v2, p2
    invoke-direct/range { v2 .. v9 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[BI[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;J)V
  .line 108
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getByteSegments()Ljava/util/List;
    move-result-object v1
    if-eqz v1, :L25
  .line 110
    sget-object v2, Lcom/google/zxing/ResultMetadataType;->BYTE_SEGMENTS:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { p2, v2, v1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L25
  .line 112
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getECLevel()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L26
  .line 114
    sget-object v2, Lcom/google/zxing/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { p2, v2, v1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L26
  .line 116
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getErrorsCorrected()Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    add-int/2addr v0, v1
  .line 117
    sget-object v1, Lcom/google/zxing/ResultMetadataType;->ERRORS_CORRECTED:Lcom/google/zxing/ResultMetadataType;
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { p2, v1, v0 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 118
    sget-object v0, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "]z"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getSymbologyModifier()I
    move-result p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, v0, p1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
    return-object p2
.end method

.method public reset()V
  .registers 1
    return-void
.end method
