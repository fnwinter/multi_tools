.class final Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;
.super Ljava/lang/Object;
.source "BitMatrixParser.java"

.field private final mappingBitMatrix:Lcom/google/zxing/common/BitMatrix;

.field private final readMappingMatrix:Lcom/google/zxing/common/BitMatrix;

.field private final version:Lcom/google/zxing/datamatrix/decoder/Version;

.method constructor <init>(Lcom/google/zxing/common/BitMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 4
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v0
    const/16 v1, 8
    if-lt v0, v1, :L0
    const/16 v1, 144
    if-gt v0, v1, :L0
    and-int/lit8 v0, v0, 1
    if-nez v0, :L0
  .line 41
    invoke-static { p1 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readVersion(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/datamatrix/decoder/Version;
    move-result-object v0
    iput-object v0, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->version:Lcom/google/zxing/datamatrix/decoder/Version;
  .line 42
    invoke-direct { p0, p1 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->extractDataRegion(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/BitMatrix;
    move-result-object p1
    iput-object p1, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->mappingBitMatrix:Lcom/google/zxing/common/BitMatrix;
  .line 43
    new-instance v0, Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v1
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result p1
    invoke-direct { v0, v1, p1 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    iput-object v0, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readMappingMatrix:Lcom/google/zxing/common/BitMatrix;
    return-void
  :L0
  .line 38
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p1
    throw p1
.end method

.method private extractDataRegion(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/common/BitMatrix;
  .registers 18
    move-object/from16 v0, p0
  .line 406
    iget-object v1, v0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->version:Lcom/google/zxing/datamatrix/decoder/Version;
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/decoder/Version;->getSymbolSizeRows()I
    move-result v1
  .line 407
    iget-object v2, v0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->version:Lcom/google/zxing/datamatrix/decoder/Version;
    invoke-virtual { v2 }, Lcom/google/zxing/datamatrix/decoder/Version;->getSymbolSizeColumns()I
    move-result v2
  .line 409
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v3
    if-ne v3, v1, :L9
  .line 413
    iget-object v3, v0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->version:Lcom/google/zxing/datamatrix/decoder/Version;
    invoke-virtual { v3 }, Lcom/google/zxing/datamatrix/decoder/Version;->getDataRegionSizeRows()I
    move-result v3
  .line 414
    iget-object v4, v0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->version:Lcom/google/zxing/datamatrix/decoder/Version;
    invoke-virtual { v4 }, Lcom/google/zxing/datamatrix/decoder/Version;->getDataRegionSizeColumns()I
    move-result v4
  .line 416
    div-int/2addr v1, v3
  .line 417
    div-int/2addr v2, v4
    mul-int v5, v1, v3
    mul-int v6, v2, v4
  .line 422
    new-instance v7, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v7, v6, v5 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    const/4 v6, 0
  :L0
    if-ge v6, v1, :L8
    mul-int v8, v6, v3
    const/4 v9, 0
  :L1
    if-ge v9, v2, :L7
    mul-int v10, v9, v4
    const/4 v11, 0
  :L2
    if-ge v11, v3, :L6
    add-int/lit8 v12, v3, 2
    mul-int/2addr v12, v6
    add-int/lit8 v12, v12, 1
    add-int/2addr v12, v11
    add-int v13, v8, v11
    const/4 v14, 0
  :L3
    if-ge v14, v4, :L5
    add-int/lit8 v15, v4, 2
    mul-int/2addr v15, v9
    add-int/lit8 v15, v15, 1
    add-int/2addr v15, v14
    move-object/from16 v5, p1
  .line 432
    invoke-virtual { v5, v15, v12 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v15
    if-eqz v15, :L4
    add-int v15, v10, v14
  .line 434
    invoke-virtual { v7, v15, v13 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L4
    add-int/lit8 v14, v14, 1
    goto :L3
  :L5
    move-object/from16 v5, p1
    add-int/lit8 v11, v11, 1
    goto :L2
  :L6
    move-object/from16 v5, p1
    add-int/lit8 v9, v9, 1
    goto :L1
  :L7
    move-object/from16 v5, p1
    add-int/lit8 v6, v6, 1
    goto :L0
  :L8
    return-object v7
  :L9
  .line 410
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "Dimension of bitMatrix must match the version size"
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method private readCorner1(II)I
  .registers 8
    add-int/lit8 v0, p1, -1
    const/4 v1, 0
  .line 229
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v2
    const/4 v3, 1
    shl-int/2addr v2, v3
  .line 233
    invoke-direct { p0, v0, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v4
    if-eqz v4, :L0
    or-int/lit8 v2, v2, 1
  :L0
    shl-int/2addr v2, v3
    const/4 v4, 2
  .line 237
    invoke-direct { p0, v0, v4, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v0
    if-eqz v0, :L1
    or-int/lit8 v2, v2, 1
  :L1
    shl-int/lit8 v0, v2, 1
    add-int/lit8 v2, p2, -2
  .line 241
    invoke-direct { p0, v1, v2, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v2
    if-eqz v2, :L2
    or-int/lit8 v0, v0, 1
  :L2
    shl-int/2addr v0, v3
    add-int/lit8 v2, p2, -1
  .line 245
    invoke-direct { p0, v1, v2, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L3
    or-int/lit8 v0, v0, 1
  :L3
    shl-int/2addr v0, v3
  .line 249
    invoke-direct { p0, v3, v2, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L4
    or-int/lit8 v0, v0, 1
  :L4
    shl-int/2addr v0, v3
  .line 253
    invoke-direct { p0, v4, v2, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L5
    or-int/lit8 v0, v0, 1
  :L5
    shl-int/2addr v0, v3
    const/4 v1, 3
  .line 257
    invoke-direct { p0, v1, v2, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result p1
    if-eqz p1, :L6
    or-int/lit8 p1, v0, 1
    return p1
  :L6
    return v0
.end method

.method private readCorner2(II)I
  .registers 7
    add-int/lit8 v0, p1, -3
    const/4 v1, 0
  .line 274
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v0
    const/4 v2, 1
    shl-int/2addr v0, v2
    add-int/lit8 v3, p1, -2
  .line 278
    invoke-direct { p0, v3, v1, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v3
    if-eqz v3, :L0
    or-int/lit8 v0, v0, 1
  :L0
    shl-int/2addr v0, v2
    add-int/lit8 v3, p1, -1
  .line 282
    invoke-direct { p0, v3, v1, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v3
    if-eqz v3, :L1
    or-int/lit8 v0, v0, 1
  :L1
    shl-int/2addr v0, v2
    add-int/lit8 v3, p2, -4
  .line 286
    invoke-direct { p0, v1, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v3
    if-eqz v3, :L2
    or-int/lit8 v0, v0, 1
  :L2
    shl-int/2addr v0, v2
    add-int/lit8 v3, p2, -3
  .line 290
    invoke-direct { p0, v1, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v3
    if-eqz v3, :L3
    or-int/lit8 v0, v0, 1
  :L3
    shl-int/2addr v0, v2
    add-int/lit8 v3, p2, -2
  .line 294
    invoke-direct { p0, v1, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v3
    if-eqz v3, :L4
    or-int/lit8 v0, v0, 1
  :L4
    shl-int/2addr v0, v2
    add-int/lit8 v3, p2, -1
  .line 298
    invoke-direct { p0, v1, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L5
    or-int/lit8 v0, v0, 1
  :L5
    shl-int/2addr v0, v2
  .line 302
    invoke-direct { p0, v2, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result p1
    if-eqz p1, :L6
    or-int/lit8 p1, v0, 1
    return p1
  :L6
    return v0
.end method

.method private readCorner3(II)I
  .registers 10
    add-int/lit8 v0, p1, -1
    const/4 v1, 0
  .line 319
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v2
    const/4 v3, 1
    shl-int/2addr v2, v3
    add-int/lit8 v4, p2, -1
  .line 323
    invoke-direct { p0, v0, v4, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v0
    if-eqz v0, :L0
    or-int/lit8 v2, v2, 1
  :L0
    shl-int/lit8 v0, v2, 1
    add-int/lit8 v2, p2, -3
  .line 327
    invoke-direct { p0, v1, v2, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v5
    if-eqz v5, :L1
    or-int/lit8 v0, v0, 1
  :L1
    shl-int/2addr v0, v3
    add-int/lit8 v5, p2, -2
  .line 331
    invoke-direct { p0, v1, v5, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v6
    if-eqz v6, :L2
    or-int/lit8 v0, v0, 1
  :L2
    shl-int/2addr v0, v3
  .line 335
    invoke-direct { p0, v1, v4, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L3
    or-int/lit8 v0, v0, 1
  :L3
    shl-int/2addr v0, v3
  .line 339
    invoke-direct { p0, v3, v2, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L4
    or-int/lit8 v0, v0, 1
  :L4
    shl-int/2addr v0, v3
  .line 343
    invoke-direct { p0, v3, v5, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L5
    or-int/lit8 v0, v0, 1
  :L5
    shl-int/2addr v0, v3
  .line 347
    invoke-direct { p0, v3, v4, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result p1
    if-eqz p1, :L6
    or-int/lit8 p1, v0, 1
    return p1
  :L6
    return v0
.end method

.method private readCorner4(II)I
  .registers 7
    add-int/lit8 v0, p1, -3
    const/4 v1, 0
  .line 364
    invoke-direct { p0, v0, v1, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v0
    const/4 v2, 1
    shl-int/2addr v0, v2
    add-int/lit8 v3, p1, -2
  .line 368
    invoke-direct { p0, v3, v1, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v3
    if-eqz v3, :L0
    or-int/lit8 v0, v0, 1
  :L0
    shl-int/2addr v0, v2
    add-int/lit8 v3, p1, -1
  .line 372
    invoke-direct { p0, v3, v1, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v3
    if-eqz v3, :L1
    or-int/lit8 v0, v0, 1
  :L1
    shl-int/2addr v0, v2
    add-int/lit8 v3, p2, -2
  .line 376
    invoke-direct { p0, v1, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v3
    if-eqz v3, :L2
    or-int/lit8 v0, v0, 1
  :L2
    shl-int/2addr v0, v2
    add-int/lit8 v3, p2, -1
  .line 380
    invoke-direct { p0, v1, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L3
    or-int/lit8 v0, v0, 1
  :L3
    shl-int/2addr v0, v2
  .line 384
    invoke-direct { p0, v2, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L4
    or-int/lit8 v0, v0, 1
  :L4
    shl-int/2addr v0, v2
    const/4 v1, 2
  .line 388
    invoke-direct { p0, v1, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L5
    or-int/lit8 v0, v0, 1
  :L5
    shl-int/2addr v0, v2
    const/4 v1, 3
  .line 392
    invoke-direct { p0, v1, v3, p1, p2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result p1
    if-eqz p1, :L6
    or-int/lit8 p1, v0, 1
    return p1
  :L6
    return v0
.end method

.method private readModule(IIII)Z
  .registers 6
    if-gez p1, :L0
    add-int/2addr p1, p3
    add-int/lit8 v0, p3, 4
    and-int/lit8 v0, v0, 7
    rsub-int/lit8 v0, v0, 4
    add-int/2addr p2, v0
  :L0
    if-gez p2, :L1
    add-int/2addr p2, p4
    add-int/lit8 p4, p4, 4
    and-int/lit8 p4, p4, 7
    rsub-int/lit8 p4, p4, 4
    add-int/2addr p1, p4
  :L1
    if-lt p1, p3, :L2
    sub-int/2addr p1, p3
  :L2
  .line 167
    iget-object p3, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readMappingMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p3, p2, p1 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  .line 168
    iget-object p3, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->mappingBitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { p3, p2, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result p1
    return p1
.end method

.method private readUtah(IIII)I
  .registers 10
    add-int/lit8 v0, p1, -2
    add-int/lit8 v1, p2, -2
  .line 184
    invoke-direct { p0, v0, v1, p3, p4 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v2
    shl-int/lit8 v2, v2, 1
    add-int/lit8 v3, p2, -1
  .line 188
    invoke-direct { p0, v0, v3, p3, p4 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v0
    if-eqz v0, :L0
    or-int/lit8 v2, v2, 1
  :L0
    shl-int/lit8 v0, v2, 1
    add-int/lit8 v2, p1, -1
  .line 192
    invoke-direct { p0, v2, v1, p3, p4 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v4
    if-eqz v4, :L1
    or-int/lit8 v0, v0, 1
  :L1
    shl-int/lit8 v0, v0, 1
  .line 196
    invoke-direct { p0, v2, v3, p3, p4 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v4
    if-eqz v4, :L2
    or-int/lit8 v0, v0, 1
  :L2
    shl-int/lit8 v0, v0, 1
  .line 200
    invoke-direct { p0, v2, p2, p3, p4 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v2
    if-eqz v2, :L3
    or-int/lit8 v0, v0, 1
  :L3
    shl-int/lit8 v0, v0, 1
  .line 204
    invoke-direct { p0, p1, v1, p3, p4 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L4
    or-int/lit8 v0, v0, 1
  :L4
    shl-int/lit8 v0, v0, 1
  .line 208
    invoke-direct { p0, p1, v3, p3, p4 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result v1
    if-eqz v1, :L5
    or-int/lit8 v0, v0, 1
  :L5
    shl-int/lit8 v0, v0, 1
  .line 212
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readModule(IIII)Z
    move-result p1
    if-eqz p1, :L6
    or-int/lit8 p1, v0, 1
    return p1
  :L6
    return v0
.end method

.method private static readVersion(Lcom/google/zxing/common/BitMatrix;)Lcom/google/zxing/datamatrix/decoder/Version;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 2
  .line 62
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v0
  .line 63
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result p0
  .line 64
    invoke-static { v0, p0 }, Lcom/google/zxing/datamatrix/decoder/Version;->getVersionForDimensions(II)Lcom/google/zxing/datamatrix/decoder/Version;
    move-result-object p0
    return-object p0
.end method

.method getVersion()Lcom/google/zxing/datamatrix/decoder/Version;
  .registers 2
  .line 47
    iget-object v0, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->version:Lcom/google/zxing/datamatrix/decoder/Version;
    return-object v0
.end method

.method readCodewords()[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 15
  .line 77
    iget-object v0, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->version:Lcom/google/zxing/datamatrix/decoder/Version;
    invoke-virtual { v0 }, Lcom/google/zxing/datamatrix/decoder/Version;->getTotalCodewords()I
    move-result v0
    new-array v0, v0, [B
  .line 83
    iget-object v1, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->mappingBitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v1
  .line 84
    iget-object v2, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->mappingBitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v2
    const/4 v3, 0
    const/4 v4, 4
    move v5, v3
    move v6, v5
    move v7, v6
    move v8, v7
    move v9, v8
    move v10, v4
  :L0
    const/4 v11, 1
    if-ne v10, v1, :L1
    if-nez v3, :L1
    if-nez v5, :L1
    add-int/lit8 v5, v6, 1
  .line 95
    invoke-direct { p0, v1, v2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readCorner1(II)I
    move-result v12
    int-to-byte v12, v12
    aput-byte v12, v0, v6
    add-int/lit8 v10, v10, -2
    add-int/lit8 v3, v3, 2
    move v6, v5
    move v5, v11
    goto/16 :L12
  :L1
    add-int/lit8 v12, v1, -2
    if-ne v10, v12, :L2
    if-nez v3, :L2
    and-int/lit8 v13, v2, 3
    if-eqz v13, :L2
    if-nez v7, :L2
    add-int/lit8 v7, v6, 1
  .line 100
    invoke-direct { p0, v1, v2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readCorner2(II)I
    move-result v12
    int-to-byte v12, v12
    aput-byte v12, v0, v6
    add-int/lit8 v10, v10, -2
    add-int/lit8 v3, v3, 2
    move v6, v7
    move v7, v11
    goto/16 :L12
  :L2
    add-int/lit8 v13, v1, 4
    if-ne v10, v13, :L3
    const/4 v13, 2
    if-ne v3, v13, :L3
    and-int/lit8 v13, v2, 7
    if-nez v13, :L3
    if-nez v8, :L3
    add-int/lit8 v8, v6, 1
  .line 105
    invoke-direct { p0, v1, v2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readCorner3(II)I
    move-result v12
    int-to-byte v12, v12
    aput-byte v12, v0, v6
    add-int/lit8 v10, v10, -2
    add-int/lit8 v3, v3, 2
    move v6, v8
    move v8, v11
    goto/16 :L12
  :L3
    if-ne v10, v12, :L4
    if-nez v3, :L4
    and-int/lit8 v12, v2, 7
    if-ne v12, v4, :L4
    if-nez v9, :L4
    add-int/lit8 v9, v6, 1
  .line 110
    invoke-direct { p0, v1, v2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readCorner4(II)I
    move-result v12
    int-to-byte v12, v12
    aput-byte v12, v0, v6
    add-int/lit8 v10, v10, -2
    add-int/lit8 v3, v3, 2
    move v6, v9
    move v9, v11
    goto :L12
  :L4
    if-ge v10, v1, :L5
    if-ltz v3, :L5
  .line 117
    iget-object v11, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readMappingMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v11, v3, v10 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v11
    if-nez v11, :L5
    add-int/lit8 v11, v6, 1
  .line 118
    invoke-direct { p0, v10, v3, v1, v2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readUtah(IIII)I
    move-result v12
    int-to-byte v12, v12
    aput-byte v12, v0, v6
    move v6, v11
  :L5
    add-int/lit8 v11, v10, -2
    add-int/lit8 v12, v3, 2
    if-ltz v11, :L7
    if-lt v12, v2, :L6
    goto :L7
  :L6
    move v10, v11
    move v3, v12
    goto :L4
  :L7
    add-int/lit8 v10, v10, -1
    add-int/lit8 v3, v3, 5
  :L8
    if-ltz v10, :L9
    if-ge v3, v2, :L9
  .line 128
    iget-object v11, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readMappingMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v11, v3, v10 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v11
    if-nez v11, :L9
    add-int/lit8 v11, v6, 1
  .line 129
    invoke-direct { p0, v10, v3, v1, v2 }, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->readUtah(IIII)I
    move-result v12
    int-to-byte v12, v12
    aput-byte v12, v0, v6
    move v6, v11
  :L9
    add-int/lit8 v11, v10, 2
    add-int/lit8 v12, v3, -2
    if-ge v11, v1, :L11
    if-gez v12, :L10
    goto :L11
  :L10
    move v10, v11
    move v3, v12
    goto :L8
  :L11
    add-int/lit8 v10, v10, 5
    add-int/lit8 v3, v3, -1
  :L12
    if-lt v10, v1, :L0
    if-lt v3, v2, :L0
  .line 139
    iget-object v1, p0, Lcom/google/zxing/datamatrix/decoder/BitMatrixParser;->version:Lcom/google/zxing/datamatrix/decoder/Version;
    invoke-virtual { v1 }, Lcom/google/zxing/datamatrix/decoder/Version;->getTotalCodewords()I
    move-result v1
    if-ne v6, v1, :L13
    return-object v0
  :L13
  .line 140
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object v0
    throw v0
.end method
