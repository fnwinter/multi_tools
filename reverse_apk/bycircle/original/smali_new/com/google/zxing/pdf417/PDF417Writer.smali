.class public final Lcom/google/zxing/pdf417/PDF417Writer;
.super Ljava/lang/Object;
.implements Lcom/google/zxing/Writer;
.source "PDF417Writer.java"

.field private final static DEFAULT_ERROR_CORRECTION_LEVEL:I = 2

.field private final static WHITE_SPACE:I = 30

.method public constructor <init>()V
  .registers 1
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static bitMatrixFromBitArray([[BI)Lcom/google/zxing/common/BitMatrix;
  .registers 10
  .line 145
    new-instance v0, Lcom/google/zxing/common/BitMatrix;
    const/4 v1, 0
    aget-object v2, p0, v1
    array-length v2, v2
    mul-int/lit8 v3, p1, 2
    add-int/2addr v2, v3
    array-length v4, p0
    add-int/2addr v4, v3
    invoke-direct { v0, v2, v4 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
  .line 146
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->clear()V
  .line 147
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v2
    sub-int/2addr v2, p1
    const/4 v3, 1
    sub-int/2addr v2, v3
    move v4, v1
  :L0
    array-length v5, p0
    if-ge v4, v5, :L4
  .line 148
    aget-object v5, p0, v4
    move v6, v1
  :L1
  .line 149
    aget-object v7, p0, v1
    array-length v7, v7
    if-ge v6, v7, :L3
  .line 151
    aget-byte v7, v5, v6
    if-ne v7, v3, :L2
    add-int v7, v6, p1
  .line 152
    invoke-virtual { v0, v7, v2 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L2
    add-int/lit8 v6, v6, 1
    goto :L1
  :L3
    add-int/lit8 v4, v4, 1
    add-int/lit8 v2, v2, -1
    goto :L0
  :L4
    return-object v0
.end method

.method private static bitMatrixFromEncoder(Lcom/google/zxing/pdf417/encoder/PDF417;Ljava/lang/String;IIIIZ)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 10
  .line 111
    invoke-virtual { p0, p1, p2, p6 }, Lcom/google/zxing/pdf417/encoder/PDF417;->generateBarcodeLogic(Ljava/lang/String;IZ)V
  .line 114
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/encoder/PDF417;->getBarcodeMatrix()Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;
    move-result-object p1
    const/4 p2, 1
    const/4 p6, 4
    invoke-virtual { p1, p2, p6 }, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;->getScaledMatrix(II)[[B
    move-result-object p1
    const/4 p6, 0
    if-le p4, p3, :L0
    move v0, p2
    goto :L1
  :L0
    move v0, p6
  :L1
  .line 116
    aget-object v1, p1, p6
    array-length v1, v1
    array-length v2, p1
    if-ge v1, v2, :L2
    move v1, p2
    goto :L3
  :L2
    move v1, p6
  :L3
    if-eq v0, v1, :L4
  .line 117
    invoke-static { p1 }, Lcom/google/zxing/pdf417/PDF417Writer;->rotateArray([[B)[[B
    move-result-object p1
    move v0, p2
    goto :L5
  :L4
    move v0, p6
  :L5
  .line 121
    aget-object p6, p1, p6
    array-length p6, p6
    div-int/2addr p3, p6
  .line 122
    array-length p6, p1
    div-int/2addr p4, p6
  .line 123
    invoke-static { p3, p4 }, Ljava/lang/Math;->min(II)I
    move-result p3
    if-le p3, p2, :L7
  .line 127
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/encoder/PDF417;->getBarcodeMatrix()Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;
    move-result-object p0
    mul-int/lit8 p1, p3, 4
    invoke-virtual { p0, p3, p1 }, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;->getScaledMatrix(II)[[B
    move-result-object p0
    if-eqz v0, :L6
  .line 129
    invoke-static { p0 }, Lcom/google/zxing/pdf417/PDF417Writer;->rotateArray([[B)[[B
    move-result-object p0
  :L6
  .line 131
    invoke-static { p0, p5 }, Lcom/google/zxing/pdf417/PDF417Writer;->bitMatrixFromBitArray([[BI)Lcom/google/zxing/common/BitMatrix;
    move-result-object p0
    return-object p0
  :L7
  .line 133
    invoke-static { p1, p5 }, Lcom/google/zxing/pdf417/PDF417Writer;->bitMatrixFromBitArray([[BI)Lcom/google/zxing/common/BitMatrix;
    move-result-object p0
    return-object p0
.end method

.method private static rotateArray([[B)[[B
  .registers 9
    const/4 v0, 0
  .line 163
    aget-object v1, p0, v0
    array-length v1, v1
    array-length v2, p0
    const/4 v3, 2
    new-array v3, v3, [I
    const/4 v4, 1
    aput v2, v3, v4
    aput v1, v3, v0
    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    invoke-static { v1, v3 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [[B
    move v2, v0
  :L0
  .line 164
    array-length v3, p0
    if-ge v2, v3, :L3
  .line 167
    array-length v3, p0
    sub-int/2addr v3, v2
    sub-int/2addr v3, v4
    move v5, v0
  :L1
  .line 168
    aget-object v6, p0, v0
    array-length v6, v6
    if-ge v5, v6, :L2
  .line 169
    aget-object v6, v1, v5
    aget-object v7, p0, v2
    aget-byte v7, v7, v5
    aput-byte v7, v6, v3
    add-int/lit8 v5, v5, 1
    goto :L1
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
    return-object v1
.end method

.method public encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;II)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p3
    move v4, p4
  .line 98
    invoke-virtual/range { v0 .. v5 }, Lcom/google/zxing/pdf417/PDF417Writer;->encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    return-object p1
.end method

.method public encode(Ljava/lang/String;Lcom/google/zxing/BarcodeFormat;IILjava/util/Map;)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/google/zxing/BarcodeFormat;",
      "II",
      "Ljava/util/Map<",
      "Lcom/google/zxing/EncodeHintType;",
      "*>;)",
      "Lcom/google/zxing/common/BitMatrix;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 14
  .line 53
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->PDF_417:Lcom/google/zxing/BarcodeFormat;
    if-ne p2, v0, :L7
  .line 57
    new-instance v1, Lcom/google/zxing/pdf417/encoder/PDF417;
    invoke-direct { v1 }, Lcom/google/zxing/pdf417/encoder/PDF417;-><init>()V
    const/4 p2, 0
    const/16 v0, 30
    const/4 v2, 2
    if-eqz p5, :L6
  .line 63
    sget-object v3, Lcom/google/zxing/EncodeHintType;->PDF417_COMPACT:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L0
  .line 64
    sget-object v3, Lcom/google/zxing/EncodeHintType;->PDF417_COMPACT:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result v3
    invoke-virtual { v1, v3 }, Lcom/google/zxing/pdf417/encoder/PDF417;->setCompact(Z)V
  :L0
  .line 66
    sget-object v3, Lcom/google/zxing/EncodeHintType;->PDF417_COMPACTION:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L1
  .line 67
    sget-object v3, Lcom/google/zxing/EncodeHintType;->PDF417_COMPACTION:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lcom/google/zxing/pdf417/encoder/Compaction;->valueOf(Ljava/lang/String;)Lcom/google/zxing/pdf417/encoder/Compaction;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/google/zxing/pdf417/encoder/PDF417;->setCompaction(Lcom/google/zxing/pdf417/encoder/Compaction;)V
  :L1
  .line 69
    sget-object v3, Lcom/google/zxing/EncodeHintType;->PDF417_DIMENSIONS:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
  .line 70
    sget-object v3, Lcom/google/zxing/EncodeHintType;->PDF417_DIMENSIONS:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/zxing/pdf417/encoder/Dimensions;
  .line 71
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/encoder/Dimensions;->getMaxCols()I
    move-result v4
  .line 72
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/encoder/Dimensions;->getMinCols()I
    move-result v5
  .line 73
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/encoder/Dimensions;->getMaxRows()I
    move-result v6
  .line 74
    invoke-virtual { v3 }, Lcom/google/zxing/pdf417/encoder/Dimensions;->getMinRows()I
    move-result v3
  .line 71
    invoke-virtual { v1, v4, v5, v6, v3 }, Lcom/google/zxing/pdf417/encoder/PDF417;->setDimensions(IIII)V
  :L2
  .line 76
    sget-object v3, Lcom/google/zxing/EncodeHintType;->MARGIN:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L3
  .line 77
    sget-object v0, Lcom/google/zxing/EncodeHintType;->MARGIN:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  :L3
  .line 79
    sget-object v3, Lcom/google/zxing/EncodeHintType;->ERROR_CORRECTION:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L4
  .line 80
    sget-object v2, Lcom/google/zxing/EncodeHintType;->ERROR_CORRECTION:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
  :L4
  .line 82
    sget-object v3, Lcom/google/zxing/EncodeHintType;->CHARACTER_SET:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L5
  .line 83
    sget-object v3, Lcom/google/zxing/EncodeHintType;->CHARACTER_SET:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v3
  .line 84
    invoke-virtual { v1, v3 }, Lcom/google/zxing/pdf417/encoder/PDF417;->setEncoding(Ljava/nio/charset/Charset;)V
  :L5
  .line 86
    sget-object v3, Lcom/google/zxing/EncodeHintType;->PDF417_AUTO_ECI:Lcom/google/zxing/EncodeHintType;
    invoke-interface { p5, v3 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L6
    sget-object v3, Lcom/google/zxing/EncodeHintType;->PDF417_AUTO_ECI:Lcom/google/zxing/EncodeHintType;
  .line 87
    invoke-interface { p5, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p5
    invoke-virtual { p5 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p5
    invoke-static { p5 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result p5
    if-eqz p5, :L6
    const/4 p2, 1
  :L6
    move v7, p2
    move v4, p3
    move v5, p4
    move v6, v0
    move v3, v2
    move-object v2, p1
  .line 90
    invoke-static/range { v1 .. v7 }, Lcom/google/zxing/pdf417/PDF417Writer;->bitMatrixFromEncoder(Lcom/google/zxing/pdf417/encoder/PDF417;Ljava/lang/String;IIIIZ)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    return-object p1
  :L7
  .line 54
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string p4, "Can only encode PDF_417, but got "
    invoke-direct { p3, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
