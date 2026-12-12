.class public final Lcom/google/zxing/pdf417/PDF417Reader;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Reader;
.implements Lcom/google/zxing/multi/MultipleBarcodeReader;
.source "PDF417Reader.java"

.field private final static EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;

.method static constructor <clinit>()V
  .registers 1
    const/4 v0, 0
  .line 46
    new-array v0, v0, [Lcom/google/zxing/Result;
    sput-object v0, Lcom/google/zxing/pdf417/PDF417Reader;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 44
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Z)[Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/BinaryBitmap;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;Z)[",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .registers 11
  .line 86
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 87
    invoke-static { p0, p1, p2 }, Lcom/google/zxing/pdf417/detector/Detector;->detect(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Z)Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;
    move-result-object p0
  .line 88
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;->getPoints()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result p2
    if-eqz p2, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, [Lcom/google/zxing/ResultPoint;
  .line 89
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;->getBits()Lcom/google/zxing/common/BitMatrix;
    move-result-object v1
    const/4 v2, 4
    aget-object v2, p2, v2
    const/4 v3, 5
    aget-object v3, p2, v3
    const/4 v4, 6
    aget-object v4, p2, v4
    const/4 v5, 7
    aget-object v5, p2, v5
  .line 90
    invoke-static { p2 }, Lcom/google/zxing/pdf417/PDF417Reader;->getMinCodewordWidth([Lcom/google/zxing/ResultPoint;)I
    move-result v6
    invoke-static { p2 }, Lcom/google/zxing/pdf417/PDF417Reader;->getMaxCodewordWidth([Lcom/google/zxing/ResultPoint;)I
    move-result v7
  .line 89
    invoke-static/range { v1 .. v7 }, Lcom/google/zxing/pdf417/decoder/PDF417ScanningDecoder;->decode(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;II)Lcom/google/zxing/common/DecoderResult;
    move-result-object v1
  .line 91
    new-instance v2, Lcom/google/zxing/Result;
    invoke-virtual { v1 }, Lcom/google/zxing/common/DecoderResult;->getText()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1 }, Lcom/google/zxing/common/DecoderResult;->getRawBytes()[B
    move-result-object v4
    sget-object v5, Lcom/google/zxing/BarcodeFormat;->PDF_417:Lcom/google/zxing/BarcodeFormat;
    invoke-direct { v2, v3, v4, p2, v5 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 92
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->ERROR_CORRECTION_LEVEL:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v1 }, Lcom/google/zxing/common/DecoderResult;->getECLevel()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, p2, v3 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 93
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->ERRORS_CORRECTED:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v1 }, Lcom/google/zxing/common/DecoderResult;->getErrorsCorrected()Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v2, p2, v3 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 94
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->ERASURES_CORRECTED:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v1 }, Lcom/google/zxing/common/DecoderResult;->getErasures()Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v2, p2, v3 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 95
    invoke-virtual { v1 }, Lcom/google/zxing/common/DecoderResult;->getOther()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/google/zxing/pdf417/PDF417ResultMetadata;
    if-eqz p2, :L1
  .line 97
    sget-object v3, Lcom/google/zxing/ResultMetadataType;->PDF417_EXTRA_METADATA:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { v2, v3, p2 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  :L1
  .line 99
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->ORIENTATION:Lcom/google/zxing/ResultMetadataType;
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/detector/PDF417DetectorResult;->getRotation()I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v2, p2, v3 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 100
    sget-object p2, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "]L"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1 }, Lcom/google/zxing/common/DecoderResult;->getSymbologyModifier()I
    move-result v1
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, p2, v1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
  .line 101
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto/16 :L0
  :L2
  .line 103
    sget-object p0, Lcom/google/zxing/pdf417/PDF417Reader;->EMPTY_RESULT_ARRAY:[Lcom/google/zxing/Result;
    invoke-interface { v0, p0 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p0
    check-cast p0, [Lcom/google/zxing/Result;
    return-object p0
.end method

.method private static getMaxCodewordWidth([Lcom/google/zxing/ResultPoint;)I
  .registers 5
    const/4 v0, 0
  .line 121
    aget-object v0, p0, v0
    const/4 v1, 4
    aget-object v1, p0, v1
  .line 122
    invoke-static { v0, v1 }, Lcom/google/zxing/pdf417/PDF417Reader;->getMaxWidth(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v0
    const/4 v1, 6
    aget-object v1, p0, v1
    const/4 v2, 2
    aget-object v2, p0, v2
    invoke-static { v1, v2 }, Lcom/google/zxing/pdf417/PDF417Reader;->getMaxWidth(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v1
    mul-int/lit8 v1, v1, 17
    div-int/lit8 v1, v1, 18
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    const/4 v1, 1
    aget-object v1, p0, v1
    const/4 v2, 5
    aget-object v2, p0, v2
  .line 124
    invoke-static { v1, v2 }, Lcom/google/zxing/pdf417/PDF417Reader;->getMaxWidth(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v1
    const/4 v2, 7
    aget-object v2, p0, v2
    const/4 v3, 3
    aget-object p0, p0, v3
    invoke-static { v2, p0 }, Lcom/google/zxing/pdf417/PDF417Reader;->getMaxWidth(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result p0
    mul-int/lit8 p0, p0, 17
    div-int/lit8 p0, p0, 18
    invoke-static { v1, p0 }, Ljava/lang/Math;->max(II)I
    move-result p0
  .line 121
    invoke-static { v0, p0 }, Ljava/lang/Math;->max(II)I
    move-result p0
    return p0
.end method

.method private static getMaxWidth(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
  .registers 2
    if-eqz p0, :L1
    if-nez p1, :L0
    goto :L1
  :L0
  .line 110
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result p0
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result p1
    sub-float/2addr p0, p1
    invoke-static { p0 }, Ljava/lang/Math;->abs(F)F
    move-result p0
    float-to-int p0, p0
    return p0
  :L1
    const/4 p0, 0
    return p0
.end method

.method private static getMinCodewordWidth([Lcom/google/zxing/ResultPoint;)I
  .registers 5
    const/4 v0, 0
  .line 129
    aget-object v0, p0, v0
    const/4 v1, 4
    aget-object v1, p0, v1
  .line 130
    invoke-static { v0, v1 }, Lcom/google/zxing/pdf417/PDF417Reader;->getMinWidth(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v0
    const/4 v1, 6
    aget-object v1, p0, v1
    const/4 v2, 2
    aget-object v2, p0, v2
    invoke-static { v1, v2 }, Lcom/google/zxing/pdf417/PDF417Reader;->getMinWidth(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v1
    mul-int/lit8 v1, v1, 17
    div-int/lit8 v1, v1, 18
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    const/4 v1, 1
    aget-object v1, p0, v1
    const/4 v2, 5
    aget-object v2, p0, v2
  .line 132
    invoke-static { v1, v2 }, Lcom/google/zxing/pdf417/PDF417Reader;->getMinWidth(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v1
    const/4 v2, 7
    aget-object v2, p0, v2
    const/4 v3, 3
    aget-object p0, p0, v3
    invoke-static { v2, p0 }, Lcom/google/zxing/pdf417/PDF417Reader;->getMinWidth(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result p0
    mul-int/lit8 p0, p0, 17
    div-int/lit8 p0, p0, 18
    invoke-static { v1, p0 }, Ljava/lang/Math;->min(II)I
    move-result p0
  .line 129
    invoke-static { v0, p0 }, Ljava/lang/Math;->min(II)I
    move-result p0
    return p0
.end method

.method private static getMinWidth(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
  .registers 2
    if-eqz p0, :L1
    if-nez p1, :L0
    goto :L1
  :L0
  .line 117
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result p0
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result p1
    sub-float/2addr p0, p1
    invoke-static { p0 }, Ljava/lang/Math;->abs(F)F
    move-result p0
    float-to-int p0, p0
    return p0
  :L1
    const p0, 2147483647
    return p0
.end method

.method public decode(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 57
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/pdf417/PDF417Reader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)Lcom/google/zxing/Result;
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
      Lcom/google/zxing/FormatException;,
      Lcom/google/zxing/ChecksumException;
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 63
    invoke-static { p1, p2, v0 }, Lcom/google/zxing/pdf417/PDF417Reader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Z)[Lcom/google/zxing/Result;
    move-result-object p1
  .line 64
    array-length p2, p1
    if-eqz p2, :L0
    aget-object p1, p1, v0
    if-eqz p1, :L0
    return-object p1
  :L0
  .line 65
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method public decodeMultiple(Lcom/google/zxing/BinaryBitmap;)[Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 72
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/pdf417/PDF417Reader;->decodeMultiple(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;)[Lcom/google/zxing/Result;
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
  .catch Lcom/google/zxing/FormatException; { :L0 .. :L1 } :L2
  .catch Lcom/google/zxing/ChecksumException; { :L0 .. :L1 } :L2
  .registers 4
    const/4 v0, 1
  :L0
  .line 78
    invoke-static { p1, p2, v0 }, Lcom/google/zxing/pdf417/PDF417Reader;->decode(Lcom/google/zxing/BinaryBitmap;Ljava/util/Map;Z)[Lcom/google/zxing/Result;
    move-result-object p1
  :L1
    return-object p1
  :L2
  .line 80
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method public reset()V
  .registers 1
    return-void
.end method
