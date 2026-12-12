.class final Lcom/google/zxing/qrcode/decoder/BitMatrixParser;
.super Ljava/lang/Object;
.source "BitMatrixParser.java"

.field private final bitMatrix:Lcom/google/zxing/common/BitMatrix;

.field private mirror:Z

.field private parsedFormatInfo:Lcom/google/zxing/qrcode/decoder/FormatInformation;

.field private parsedVersion:Lcom/google/zxing/qrcode/decoder/Version;

.method constructor <init>(Lcom/google/zxing/common/BitMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 4
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v0
    const/16 v1, 21
    if-lt v0, v1, :L0
    and-int/lit8 v0, v0, 3
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 41
    iput-object p1, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    return-void
  :L0
  .line 39
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p1
    throw p1
.end method

.method private copyBit(III)I
  .registers 5
  .line 141
    iget-boolean v0, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->mirror:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v0, p2, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result p1
    goto :L1
  :L0
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v0, p1, p2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result p1
  :L1
    if-eqz p1, :L2
    shl-int/lit8 p1, p3, 1
    or-int/lit8 p1, p1, 1
    goto :L3
  :L2
    shl-int/lit8 p1, p3, 1
  :L3
    return p1
.end method

.method mirror()V
  .registers 6
    const/4 v0, 0
  :L0
  .line 235
    iget-object v1, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v1
    if-ge v0, v1, :L4
    add-int/lit8 v1, v0, 1
    move v2, v1
  :L1
  .line 236
    iget-object v3, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v3
    if-ge v2, v3, :L3
  .line 237
    iget-object v3, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v3, v0, v2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v3
    iget-object v4, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v4, v2, v0 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v4
    if-eq v3, v4, :L2
  .line 238
    iget-object v3, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v3, v2, v0 }, Lcom/google/zxing/common/BitMatrix;->flip(II)V
  .line 239
    iget-object v3, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v3, v0, v2 }, Lcom/google/zxing/common/BitMatrix;->flip(II)V
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
    move v0, v1
    goto :L0
  :L4
    return-void
.end method

.method readCodewords()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 18
    move-object/from16 v0, p0
  .line 155
    invoke-virtual/range { p0 .. p0 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->readFormatInformation()Lcom/google/zxing/qrcode/decoder/FormatInformation;
    move-result-object v1
  .line 156
    invoke-virtual/range { p0 .. p0 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->readVersion()Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v2
  .line 160
    invoke-static { }, Lcom/google/zxing/qrcode/decoder/DataMask;->values()[Lcom/google/zxing/qrcode/decoder/DataMask;
    move-result-object v3
    invoke-virtual { v1 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;->getDataMask()B
    move-result v1
    aget-object v1, v3, v1
  .line 161
    iget-object v3, v0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v3
  .line 162
    iget-object v4, v0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1, v4, v3 }, Lcom/google/zxing/qrcode/decoder/DataMask;->unmaskBitMatrix(Lcom/google/zxing/common/BitMatrix;I)V
  .line 164
    invoke-virtual { v2 }, Lcom/google/zxing/qrcode/decoder/Version;->buildFunctionPattern()Lcom/google/zxing/common/BitMatrix;
    move-result-object v1
  .line 167
    invoke-virtual { v2 }, Lcom/google/zxing/qrcode/decoder/Version;->getTotalCodewords()I
    move-result v4
    new-array v4, v4, [B
    add-int/lit8 v5, v3, -1
    const/4 v6, 1
    move v8, v5
    const/4 v9, 0
    const/4 v10, 0
    const/4 v11, 0
  :L0
    if-lez v8, :L10
    const/4 v12, 6
    if-ne v8, v12, :L1
    add-int/lit8 v8, v8, -1
  :L1
    const/4 v12, 0
  :L2
    if-ge v12, v3, :L9
    if-eqz v6, :L3
    sub-int v13, v5, v12
    goto :L4
  :L3
    move v13, v12
  :L4
    const/4 v14, 0
  :L5
    const/4 v15, 2
    if-ge v14, v15, :L8
    sub-int v15, v8, v14
  .line 183
    invoke-virtual { v1, v15, v13 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v16
    if-nez v16, :L7
    add-int/lit8 v10, v10, 1
    shl-int/lit8 v11, v11, 1
  .line 187
    iget-object v7, v0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v7, v15, v13 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v7
    if-eqz v7, :L6
    or-int/lit8 v7, v11, 1
    move v11, v7
  :L6
    const/16 v7, 8
    if-ne v10, v7, :L7
    add-int/lit8 v7, v9, 1
    int-to-byte v10, v11
  .line 192
    aput-byte v10, v4, v9
    move v9, v7
    const/4 v10, 0
    const/4 v11, 0
  :L7
    add-int/lit8 v14, v14, 1
    goto :L5
  :L8
    add-int/lit8 v12, v12, 1
    goto :L2
  :L9
    xor-int/lit8 v6, v6, 1
    add-int/lit8 v8, v8, -2
    goto :L0
  :L10
  .line 201
    invoke-virtual { v2 }, Lcom/google/zxing/qrcode/decoder/Version;->getTotalCodewords()I
    move-result v1
    if-ne v9, v1, :L11
    return-object v4
  :L11
  .line 202
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object v1
    throw v1
.end method

.method readFormatInformation()Lcom/google/zxing/qrcode/decoder/FormatInformation;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 7
  .line 53
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->parsedFormatInfo:Lcom/google/zxing/qrcode/decoder/FormatInformation;
    if-eqz v0, :L0
    return-object v0
  :L0
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L1
    const/4 v3, 6
    const/16 v4, 8
    if-ge v1, v3, :L2
  .line 60
    invoke-direct { p0, v1, v4, v2 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->copyBit(III)I
    move-result v2
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    const/4 v1, 7
  .line 63
    invoke-direct { p0, v1, v4, v2 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->copyBit(III)I
    move-result v2
  .line 64
    invoke-direct { p0, v4, v4, v2 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->copyBit(III)I
    move-result v2
  .line 65
    invoke-direct { p0, v4, v1, v2 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->copyBit(III)I
    move-result v1
    const/4 v2, 5
  :L3
    if-ltz v2, :L4
  .line 68
    invoke-direct { p0, v4, v2, v1 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->copyBit(III)I
    move-result v1
    add-int/lit8 v2, v2, -1
    goto :L3
  :L4
  .line 72
    iget-object v2, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v2
    add-int/lit8 v3, v2, -7
    add-int/lit8 v5, v2, -1
  :L5
    if-lt v5, v3, :L6
  .line 76
    invoke-direct { p0, v4, v5, v0 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->copyBit(III)I
    move-result v0
    add-int/lit8 v5, v5, -1
    goto :L5
  :L6
    add-int/lit8 v3, v2, -8
  :L7
    if-ge v3, v2, :L8
  .line 79
    invoke-direct { p0, v3, v4, v0 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->copyBit(III)I
    move-result v0
    add-int/lit8 v3, v3, 1
    goto :L7
  :L8
  .line 82
    invoke-static { v1, v0 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;->decodeFormatInformation(II)Lcom/google/zxing/qrcode/decoder/FormatInformation;
    move-result-object v0
    iput-object v0, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->parsedFormatInfo:Lcom/google/zxing/qrcode/decoder/FormatInformation;
    if-eqz v0, :L9
    return-object v0
  :L9
  .line 86
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object v0
    throw v0
.end method

.method readVersion()Lcom/google/zxing/qrcode/decoder/Version;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 8
  .line 98
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->parsedVersion:Lcom/google/zxing/qrcode/decoder/Version;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 102
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v0
    add-int/lit8 v1, v0, -17
  .line 104
    div-int/lit8 v1, v1, 4
    const/4 v2, 6
    if-gt v1, v2, :L1
  .line 106
    invoke-static { v1 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionForNumber(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v0
    return-object v0
  :L1
    add-int/lit8 v1, v0, -11
    const/4 v2, 5
    const/4 v3, 0
    move v4, v2
    move v5, v3
  :L2
    if-ltz v4, :L5
    add-int/lit8 v6, v0, -9
  :L3
    if-lt v6, v1, :L4
  .line 114
    invoke-direct { p0, v6, v4, v5 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->copyBit(III)I
    move-result v5
    add-int/lit8 v6, v6, -1
    goto :L3
  :L4
    add-int/lit8 v4, v4, -1
    goto :L2
  :L5
  .line 118
    invoke-static { v5 }, Lcom/google/zxing/qrcode/decoder/Version;->decodeVersionInformation(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v4
    if-eqz v4, :L6
  .line 119
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/decoder/Version;->getDimensionForVersion()I
    move-result v5
    if-ne v5, v0, :L6
  .line 120
    iput-object v4, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->parsedVersion:Lcom/google/zxing/qrcode/decoder/Version;
    return-object v4
  :L6
    if-ltz v2, :L9
    add-int/lit8 v4, v0, -9
  :L7
    if-lt v4, v1, :L8
  .line 128
    invoke-direct { p0, v2, v4, v3 }, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->copyBit(III)I
    move-result v3
    add-int/lit8 v4, v4, -1
    goto :L7
  :L8
    add-int/lit8 v2, v2, -1
    goto :L6
  :L9
  .line 132
    invoke-static { v3 }, Lcom/google/zxing/qrcode/decoder/Version;->decodeVersionInformation(I)Lcom/google/zxing/qrcode/decoder/Version;
    move-result-object v1
    if-eqz v1, :L10
  .line 133
    invoke-virtual { v1 }, Lcom/google/zxing/qrcode/decoder/Version;->getDimensionForVersion()I
    move-result v2
    if-ne v2, v0, :L10
  .line 134
    iput-object v1, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->parsedVersion:Lcom/google/zxing/qrcode/decoder/Version;
    return-object v1
  :L10
  .line 137
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object v0
    throw v0
.end method

.method remask()V
  .registers 4
  .line 211
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->parsedFormatInfo:Lcom/google/zxing/qrcode/decoder/FormatInformation;
    if-nez v0, :L0
    return-void
  :L0
  .line 214
    invoke-static { }, Lcom/google/zxing/qrcode/decoder/DataMask;->values()[Lcom/google/zxing/qrcode/decoder/DataMask;
    move-result-object v0
    iget-object v1, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->parsedFormatInfo:Lcom/google/zxing/qrcode/decoder/FormatInformation;
    invoke-virtual { v1 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;->getDataMask()B
    move-result v1
    aget-object v0, v0, v1
  .line 215
    iget-object v1, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v1
  .line 216
    iget-object v2, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v0, v2, v1 }, Lcom/google/zxing/qrcode/decoder/DataMask;->unmaskBitMatrix(Lcom/google/zxing/common/BitMatrix;I)V
    return-void
.end method

.method setMirror(Z)V
  .registers 3
    const/4 v0, 0
  .line 228
    iput-object v0, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->parsedVersion:Lcom/google/zxing/qrcode/decoder/Version;
  .line 229
    iput-object v0, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->parsedFormatInfo:Lcom/google/zxing/qrcode/decoder/FormatInformation;
  .line 230
    iput-boolean p1, p0, Lcom/google/zxing/qrcode/decoder/BitMatrixParser;->mirror:Z
    return-void
.end method
