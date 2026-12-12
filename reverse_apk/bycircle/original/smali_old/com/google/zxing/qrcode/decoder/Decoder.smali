.class public final Lcom/google/zxing/qrcode/decoder/Decoder;
.super Ljava/lang/Object;
.source "Decoder.java"

.field private final rsDecoder:Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;

.method public constructor <init>()V
  .registers 3
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    new-instance v0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;
    sget-object v1, Lcom/google/zxing/common/reedsolomon/GenericGF;->QR_CODE_FIELD_256:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-direct { v0, v1 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;)V
    iput-object v0, p0, Lcom/google/zxing/qrcode/decoder/Decoder;->rsDecoder:Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;
    return-void
.end method

.method private correctErrors([BI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .catch Lcom/google/zxing/common/reedsolomon/ReedSolomonException; { :L1 .. :L2 } :L4
  .registers 8
  .line 175
    array-length v0, p1
  .line 177
    new-array v1, v0, [I
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v0, :L1
  .line 179
    aget-byte v4, p1, v3
    and-int/lit16 v4, v4, 255
    aput v4, v1, v3
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
  .line 183
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/Decoder;->rsDecoder:Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;
    array-length v3, p1
    sub-int/2addr v3, p2
    invoke-virtual { v0, v1, v3 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->decodeWithECCount([II)I
    move-result v0
  :L2
    if-ge v2, p2, :L3
  .line 190
    aget v3, v1, v2
    int-to-byte v3, v3
    aput-byte v3, p1, v2
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
    return v0
  :L4
  .line 185
    invoke-static { }, Lcom/google/zxing/ChecksumException;->getChecksumInstance()Lcom/google/zxing/ChecksumException;
    move-result-object p1
    throw p1
.end method

.method private decode(Lcom/google/zxing/qrcode/decoder/BitMatrixParser;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/qrcode/decoder/BitMatrixParser;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/common/DecoderResult;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .registers 16
  .line 132
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->readVersion()Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v0
  .line 133
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->readFormatInformation()Lcom/google/zxing/qrcode/decoder/FormatInformation;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;->getErrorCorrectionLevel()Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    move-result-object v1
  .line 136
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->readCodewords()[B
    move-result-object p1
  .line 138
    invoke-static { p1, v0, v1 }, Lcom/google/zxing/qrcode/decoder/DataBlock;->getDataBlocks([BLcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;)[Lcom/google/zxing/qrcode/decoder/DataBlock;
    move-result-object p1
  .line 142
    array-length v2, p1
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L0
    if-ge v4, v2, :L1
    aget-object v6, p1, v4
  .line 143
    invoke-virtual { v6 }, Lcom/google/zxing/qrcode/decoder/DataBlock;->getNumDataCodewords()I
    move-result v6
    add-int/2addr v5, v6
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
  .line 145
    new-array v2, v5, [B
  .line 150
    array-length v4, p1
    move v5, v3
    move v6, v5
    move v7, v6
  :L2
    if-ge v5, v4, :L5
    aget-object v8, p1, v5
  .line 151
    invoke-virtual { v8 }, Lcom/google/zxing/qrcode/decoder/DataBlock;->getCodewords()[B
    move-result-object v9
  .line 152
    invoke-virtual { v8 }, Lcom/google/zxing/qrcode/decoder/DataBlock;->getNumDataCodewords()I
    move-result v8
  .line 153
    invoke-direct { p0, v9, v8 }, Lcom/google/zxing/qrcode/decoder/Decoder;->correctErrors([BI)I
    move-result v10
    add-int/2addr v6, v10
    move v10, v3
  :L3
    if-ge v10, v8, :L4
    add-int/lit8 v11, v7, 1
  .line 155
    aget-byte v12, v9, v10
    aput-byte v12, v2, v7
    add-int/lit8 v10, v10, 1
    move v7, v11
    goto :L3
  :L4
    add-int/lit8 v5, v5, 1
    goto :L2
  :L5
  .line 160
    invoke-static { v2, v0, v1, p2 }, Lcom/google/zxing/qrcode/decoder/DecodedBitStreamParser;->decode([BLcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p1
  .line 161
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/google/zxing/common/DecoderResult;->setErrorsCorrected(Ljava/lang/Integer;)V
    return-object p1
.end method

.method public decode(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/ChecksumException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 64
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/qrcode/decoder/Decoder;->decode(Lcom/google/zxing/common/BitMatrix;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p1
    return-object p1
.end method

.method public decode(Lcom/google/zxing/common/BitMatrix;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitMatrix;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/common/DecoderResult;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .catch Lcom/google/zxing/FormatException; { :L0 .. :L1 } :L3
  .catch Lcom/google/zxing/ChecksumException; { :L0 .. :L1 } :L2
  .catch Lcom/google/zxing/FormatException; { :L4 .. :L5 } :L6
  .catch Lcom/google/zxing/ChecksumException; { :L4 .. :L5 } :L6
  .registers 7
  .line 80
    new-instance v0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;
    invoke-direct { v0, p1 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;-><init>(Lcom/google/zxing/common/BitMatrix;)V
    const/4 p1, 0
  :L0
  .line 84
    invoke-direct { p0, v0, p2 }, Lcom/google/zxing/qrcode/decoder/Decoder;->decode(Lcom/google/zxing/qrcode/decoder/BitMatrixParser;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception v1
    goto :L4
  :L3
    move-exception v1
    move-object v3, v1
    move-object v1, p1
    move-object p1, v3
  :L4
  .line 94
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->remask()V
    const/4 v2, 1
  .line 97
    invoke-virtual { v0, v2 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->setMirror(Z)V
  .line 100
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->readVersion()Lcom/google/zxing/qrcode/decoder/Version;
  .line 103
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->readFormatInformation()Lcom/google/zxing/qrcode/decoder/FormatInformation;
  .line 112
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->mirror()V
  .line 114
    invoke-direct { p0, v0, p2 }, Lcom/google/zxing/qrcode/decoder/Decoder;->decode(Lcom/google/zxing/qrcode/decoder/BitMatrixParser;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p2
  .line 117
    new-instance v0, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;
    invoke-direct { v0, v2 }, Lcom/google/zxing/qrcode/decoder/QRCodeDecoderMetaData;-><init>(Z)V
    invoke-virtual { p2, v0 }, Lcom/google/zxing/common/DecoderResult;->setOther(Ljava/lang/Object;)V
  :L5
    return-object p2
  :L6
    if-eqz p1, :L7
  .line 124
    throw p1
  :L7
  .line 126
    throw v1
.end method

.method public decode([[Z)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/ChecksumException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 45
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/qrcode/decoder/Decoder;->decode([[ZLjava/util/Map;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p1
    return-object p1
.end method

.method public decode([[ZLjava/util/Map;)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([[Z",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/common/DecoderResult;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/ChecksumException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 3
  .line 60
    invoke-static { p1 }, Lcom/google/zxing/common/BitMatrix;->parse([[Z)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/qrcode/decoder/Decoder;->decode(Lcom/google/zxing/common/BitMatrix;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p1
    return-object p1
.end method
