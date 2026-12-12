.class public final Lcom/google/zxing/maxicode/decoder/Decoder;
.super Ljava/lang/Object;
.source "Decoder.java"

.field private final static ALL:I = 0

.field private final static EVEN:I = 1

.field private final static ODD:I = 2

.field private final rsDecoder:Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;

.method public constructor <init>()V
  .registers 3
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 45
    new-instance v0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;
    sget-object v1, Lcom/google/zxing/common/reedsolomon/GenericGF;->MAXICODE_FIELD_64:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-direct { v0, v1 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;)V
    iput-object v0, p0, Lcom/google/zxing/maxicode/decoder/Decoder;->rsDecoder:Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;
    return-void
.end method

.method private correctErrors([BIIII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .catch Lcom/google/zxing/common/reedsolomon/ReedSolomonException; { :L5 .. :L6 } :L10
  .registers 13
    add-int v0, p3, p4
    if-nez p5, :L0
    const/4 v1, 1
    goto :L1
  :L0
    const/4 v1, 2
  :L1
  .line 96
    div-int v2, v0, v1
    new-array v2, v2, [I
    const/4 v3, 0
    move v4, v3
  :L2
    if-ge v4, v0, :L5
    if-eqz p5, :L3
  .line 98
    rem-int/lit8 v5, v4, 2
    add-int/lit8 v6, p5, -1
    if-ne v5, v6, :L4
  :L3
  .line 99
    div-int v5, v4, v1
    add-int v6, v4, p2
    aget-byte v6, p1, v6
    and-int/lit16 v6, v6, 255
    aput v6, v2, v5
  :L4
    add-int/lit8 v4, v4, 1
    goto :L2
  :L5
  .line 104
    iget-object v0, p0, Lcom/google/zxing/maxicode/decoder/Decoder;->rsDecoder:Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;
    div-int/2addr p4, v1
    invoke-virtual { v0, v2, p4 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->decodeWithECCount([II)I
    move-result p4
  :L6
    if-ge v3, p3, :L9
    if-eqz p5, :L7
  .line 111
    rem-int/lit8 v0, v3, 2
    add-int/lit8 v4, p5, -1
    if-ne v0, v4, :L8
  :L7
    add-int v0, v3, p2
  .line 112
    div-int v4, v3, v1
    aget v4, v2, v4
    int-to-byte v4, v4
    aput-byte v4, p1, v0
  :L8
    add-int/lit8 v3, v3, 1
    goto :L6
  :L9
    return p4
  :L10
  .line 106
    invoke-static { }, Lcom/google/zxing/ChecksumException;->getChecksumInstance()Lcom/google/zxing/ChecksumException;
    move-result-object p1
    throw p1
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
  .line 49
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/maxicode/decoder/Decoder;->decode(Lcom/google/zxing/common/BitMatrix;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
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
  .registers 11
  .line 54
    new-instance p2, Lcom/google/zxing/maxicode/decoder/BitMatrixParser;
    invoke-direct { p2, p1 }, Lcom/google/zxing/maxicode/decoder/BitMatrixParser;-><init>(Lcom/google/zxing/common/BitMatrix;)V
  .line 55
    invoke-virtual { p2 }, Lcom/google/zxing/maxicode/decoder/BitMatrixParser;->readCodewords()[B
    move-result-object p1
    const/16 v4, 10
    const/4 v5, 0
    const/4 v2, 0
    const/16 v3, 10
    move-object v0, p0
    move-object v1, p1
  .line 57
    invoke-direct/range { v0 .. v5 }, Lcom/google/zxing/maxicode/decoder/Decoder;->correctErrors([BIIII)I
    move-result p2
    const/4 v6, 0
  .line 58
    aget-byte v0, p1, v6
    and-int/lit8 v7, v0, 15
    const/4 v0, 2
    if-eq v7, v0, :L1
    const/4 v0, 3
    if-eq v7, v0, :L1
    const/4 v0, 4
    if-eq v7, v0, :L1
    const/4 v0, 5
    if-ne v7, v0, :L0
    const/16 v4, 56
    const/4 v5, 1
    const/16 v2, 20
    const/16 v3, 68
    move-object v0, p0
    move-object v1, p1
  .line 69
    invoke-direct/range { v0 .. v5 }, Lcom/google/zxing/maxicode/decoder/Decoder;->correctErrors([BIIII)I
    move-result v0
    add-int/2addr p2, v0
    const/4 v5, 2
    move-object v0, p0
  .line 70
    invoke-direct/range { v0 .. v5 }, Lcom/google/zxing/maxicode/decoder/Decoder;->correctErrors([BIIII)I
    move-result v0
    add-int/2addr p2, v0
    const/16 v0, 78
  .line 71
    new-array v0, v0, [B
    goto :L2
  :L0
  .line 74
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p1
    throw p1
  :L1
    const/16 v4, 40
    const/4 v5, 1
    const/16 v2, 20
    const/16 v3, 84
    move-object v0, p0
    move-object v1, p1
  .line 64
    invoke-direct/range { v0 .. v5 }, Lcom/google/zxing/maxicode/decoder/Decoder;->correctErrors([BIIII)I
    move-result v0
    add-int/2addr p2, v0
    const/4 v5, 2
    move-object v0, p0
  .line 65
    invoke-direct/range { v0 .. v5 }, Lcom/google/zxing/maxicode/decoder/Decoder;->correctErrors([BIIII)I
    move-result v0
    add-int/2addr p2, v0
    const/16 v0, 94
  .line 66
    new-array v0, v0, [B
  :L2
    const/16 v1, 10
  .line 77
    invoke-static { p1, v6, v0, v6, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 78
    array-length v2, v0
    sub-int/2addr v2, v1
    const/16 v3, 20
    invoke-static { p1, v3, v0, v1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 80
    invoke-static { v0, v7 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->decode([BI)Lcom/google/zxing/common/DecoderResult;
    move-result-object p1
  .line 81
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/google/zxing/common/DecoderResult;->setErrorsCorrected(Ljava/lang/Integer;)V
    return-object p1
.end method
