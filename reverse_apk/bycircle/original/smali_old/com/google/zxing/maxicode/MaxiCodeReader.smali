.class public final Lcom/google/zxing/maxicode/MaxiCodeReader;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Reader;
.source "MaxiCodeReader.java"

.field private final static MATRIX_HEIGHT:I = 33

.field private final static MATRIX_WIDTH:I = 30

.field private final static NO_POINTS:[Lcom/google/zxing/ResultPoint;

.field private final decoder:Lcom/google/zxing/maxicode/decoder/Decoder;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 40
    new-array v0, v0, [Lcom/google/zxing/ResultPoint;
    sput-object v0, Lcom/google/zxing/maxicode/MaxiCodeReader;->NO_POINTS:[Lcom/google/zxing/ResultPoint;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 44
    new-instance v0, Lcom/google/zxing/maxicode/decoder/Decoder;
    invoke-direct { v0 }, Lcom/google/zxing/maxicode/decoder/Decoder;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/maxicode/MaxiCodeReader;->decoder:Lcom/google/zxing/maxicode/decoder/Decoder;
    return-void
.end method

.method private static extractPureBits(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 16
  .line 88
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getEnclosingRectangle()[I
    move-result-object v0
    if-eqz v0, :L5
    const/4 v1, 0
  .line 93
    aget v2, v0, v1
    const/4 v3, 1
  .line 94
    aget v4, v0, v3
    const/4 v5, 2
  .line 95
    aget v6, v0, v5
    const/4 v7, 3
  .line 96
    aget v0, v0, v7
  .line 99
    new-instance v7, Lcom/google/zxing/common/BitMatrix;
    const/16 v8, 30
    const/16 v9, 33
    invoke-direct { v7, v8, v9 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    move v10, v1
  :L0
    if-ge v10, v9, :L4
    mul-int v11, v10, v0
  .line 101
    div-int/lit8 v12, v0, 2
    add-int/2addr v11, v12
    div-int/2addr v11, v9
    add-int/lit8 v12, v0, -1
    invoke-static { v11, v12 }, Ljava/lang/Math;->min(II)I
    move-result v11
    add-int/2addr v11, v4
    move v12, v1
  :L1
    if-ge v12, v8, :L3
    mul-int v13, v12, v6
  .line 105
    div-int/lit8 v14, v6, 2
    add-int/2addr v13, v14
    and-int/lit8 v14, v10, 1
    mul-int/2addr v14, v6
    div-int/2addr v14, v5
    add-int/2addr v13, v14
    div-int/2addr v13, v8
    add-int/lit8 v14, v6, -1
    invoke-static { v13, v14 }, Ljava/lang/Math;->min(II)I
    move-result v13
    add-int/2addr v13, v2
  .line 108
    invoke-virtual { p0, v13, v11 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v13
    if-eqz v13, :L2
  .line 109
    invoke-virtual { v7, v12, v10 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L2
    add-int/lit8 v12, v12, 1
    goto :L1
  :L3
    add-int/lit8 v10, v10, 1
    goto :L0
  :L4
    return-object v7
  :L5
  .line 90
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
  .line 56
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/maxicode/MaxiCodeReader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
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
  .registers 7
  .line 64
    invoke-virtual { p1 }, Lcom/google/zxing/BinaryBitmap;->getBlackMatrix()Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    invoke-static { p1 }, Lcom/google/zxing/maxicode/MaxiCodeReader;->extractPureBits(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
  .line 65
    iget-object v0, p0, Lcom/google/zxing/maxicode/MaxiCodeReader;->decoder:Lcom/google/zxing/maxicode/decoder/Decoder;
    invoke-virtual { v0, p1, p2 }, Lcom/google/zxing/maxicode/decoder/Decoder;->decode(Lcom/google/zxing/common/BitMatrix;Ljava/util/Map;)Lcom/google/zxing/common/DecoderResult;
    move-result-object p1
  .line 66
    new-instance p2, Lcom/google/zxing/Result;
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getText()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getRawBytes()[B
    move-result-object v1
    sget-object v2, Lcom/google/zxing/maxicode/MaxiCodeReader;->NO_POINTS:[Lcom/google/zxing/ResultPoint;
    sget-object v3, Lcom/google/zxing/BarcodeFormat;->MAXICODE:Lcom/google/zxing/BarcodeFormat;
    invoke-direct { p2, v0, v1, v2, v3 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 67
    sget-object v0, Lcom/google/zxing/ResultMetadataType;->ERRORS_CORRECTED:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getErrorsCorrected()Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { p2, v0, v1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 68
    invoke-virtual { p1 }, Lcom/google/zxing/common/DecoderResult;->getECLevel()Ljava/lang/String;
    move-result-object p1
    if-eqz p1, :L0
  .line 70
    sget-object v0, Lcom/google/zxing/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { p2, v0, p1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L0
    return-object p2
.end method

.method public reset()V
  .registers 1
    return-void
.end method
