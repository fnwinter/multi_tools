.class public Lcom/king/zxing/analyze/MultiFormatAnalyzer;
.super Lcom/king/zxing/analyze/AreaRectAnalyzer;
.source "MultiFormatAnalyzer.java"

.field mReader:Lcom/google/zxing/MultiFormatReader;

.method public constructor <init>()V
  .registers 3
    const/4 v0, 0
  .line 31
    move-object v1, v0
    check-cast v1, Lcom/king/zxing/DecodeConfig;
    invoke-direct { p0, v0 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;-><init>(Lcom/king/zxing/DecodeConfig;)V
    return-void
.end method

.method public constructor <init>(Lcom/king/zxing/DecodeConfig;)V
  .registers 2
  .line 39
    invoke-direct { p0, p1 }, Lcom/king/zxing/analyze/AreaRectAnalyzer;-><init>(Lcom/king/zxing/DecodeConfig;)V
  .line 40
    invoke-direct { p0 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->initReader()V
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 35
    new-instance v0, Lcom/king/zxing/DecodeConfig;
    invoke-direct { v0 }, Lcom/king/zxing/DecodeConfig;-><init>()V
    invoke-virtual { v0, p1 }, Lcom/king/zxing/DecodeConfig;->setHints(Ljava/util/Map;)Lcom/king/zxing/DecodeConfig;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;-><init>(Lcom/king/zxing/DecodeConfig;)V
    return-void
.end method

.method private decodeInternal(Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L6
  .registers 6
  :L0
  .line 90
    iget-object v0, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mReader:Lcom/google/zxing/MultiFormatReader;
    new-instance v1, Lcom/google/zxing/BinaryBitmap;
    new-instance v2, Lcom/google/zxing/common/HybridBinarizer;
    invoke-direct { v2, p1 }, Lcom/google/zxing/common/HybridBinarizer;-><init>(Lcom/google/zxing/LuminanceSource;)V
    invoke-direct { v1, v2 }, Lcom/google/zxing/BinaryBitmap;-><init>(Lcom/google/zxing/Binarizer;)V
    invoke-virtual { v0, v1 }, Lcom/google/zxing/MultiFormatReader;->decodeWithState(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;
    move-result-object v0
  :L1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    if-eqz p2, :L6
    if-nez v0, :L6
  :L4
  .line 96
    iget-object p2, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mReader:Lcom/google/zxing/MultiFormatReader;
    new-instance v1, Lcom/google/zxing/BinaryBitmap;
    new-instance v2, Lcom/google/zxing/common/GlobalHistogramBinarizer;
    invoke-direct { v2, p1 }, Lcom/google/zxing/common/GlobalHistogramBinarizer;-><init>(Lcom/google/zxing/LuminanceSource;)V
    invoke-direct { v1, v2 }, Lcom/google/zxing/BinaryBitmap;-><init>(Lcom/google/zxing/Binarizer;)V
    invoke-virtual { p2, v1 }, Lcom/google/zxing/MultiFormatReader;->decodeWithState(Lcom/google/zxing/BinaryBitmap;)Lcom/google/zxing/Result;
    move-result-object p1
  :L5
    move-object v0, p1
  :L6
    return-object v0
.end method

.method private initReader()V
  .registers 2
  .line 44
    new-instance v0, Lcom/google/zxing/MultiFormatReader;
    invoke-direct { v0 }, Lcom/google/zxing/MultiFormatReader;-><init>()V
    iput-object v0, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mReader:Lcom/google/zxing/MultiFormatReader;
    return-void
.end method

.method public analyze([BIIIIII)Lcom/google/zxing/Result;
  .catch Ljava/lang/Exception; { :L0 .. :L7 } :L9
  .catchall { :L0 .. :L7 } :L8
  .registers 22
    const/4 v9, 0
  :L0
  .line 52
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v10
  .line 53
    iget-object v0, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mReader:Lcom/google/zxing/MultiFormatReader;
    iget-object v1, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mHints:Ljava/util/Map;
    invoke-virtual { v0, v1 }, Lcom/google/zxing/MultiFormatReader;->setHints(Ljava/util/Map;)V
  .line 54
    new-instance v0, Lcom/google/zxing/PlanarYUVLuminanceSource;
    const/4 v8, 0
    move-object v1, p1
    move/from16 v2, p2
    move/from16 v3, p3
    move/from16 v4, p4
    move/from16 v5, p5
    move/from16 v6, p6
    move/from16 v7, p7
    invoke-direct/range { v0 .. v8 }, Lcom/google/zxing/PlanarYUVLuminanceSource;-><init>([BIIIIIIZ)V
    move-object v12, v0
  .line 55
    iget-boolean v0, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->isMultiDecode:Z
    invoke-direct { p0, v12, v0 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->decodeInternal(Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    move-result-object v9
    const/4 v13, 0
    if-nez v9, :L6
  .line 57
    iget-object v0, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    if-eqz v0, :L6
  .line 58
    iget-object v0, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    invoke-virtual { v0 }, Lcom/king/zxing/DecodeConfig;->isSupportVerticalCode()Z
    move-result v0
    if-eqz v0, :L5
  .line 59
    array-length v0, p1
    new-array v0, v0, [B
    move v4, v13
  :L1
    if-ge v4, v3, :L4
    move v5, v13
  :L2
    if-ge v5, v2, :L3
    mul-int v6, v5, v3
    add-int/2addr v6, v3
    sub-int/2addr v6, v4
    add-int/lit8 v6, v6, -1
    mul-int v7, v4, v2
    add-int/2addr v7, v5
  .line 62
    aget-byte v7, p1, v7
    aput-byte v7, v0, v6
    add-int/lit8 v5, v5, 1
    goto :L2
  :L3
    add-int/lit8 v4, v4, 1
    goto :L1
  :L4
  .line 65
    new-instance p1, Lcom/google/zxing/PlanarYUVLuminanceSource;
    const/4 v8, 0
    move v1, v3
    move v3, v2
    move v2, v1
    move/from16 v5, p4
    move/from16 v4, p5
    move/from16 v7, p6
    move/from16 v6, p7
    move-object v1, v0
    move-object v0, p1
    invoke-direct/range { v0 .. v8 }, Lcom/google/zxing/PlanarYUVLuminanceSource;-><init>([BIIIIIIZ)V
    iget-object p1, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    invoke-virtual { p1 }, Lcom/king/zxing/DecodeConfig;->isSupportVerticalCodeMultiDecode()Z
    move-result p1
    invoke-direct { p0, v0, p1 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->decodeInternal(Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    move-result-object p1
    move-object v9, p1
  :L5
    if-nez v9, :L6
  .line 68
    iget-object p1, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    invoke-virtual { p1 }, Lcom/king/zxing/DecodeConfig;->isSupportLuminanceInvert()Z
    move-result p1
    if-eqz p1, :L6
  .line 69
    invoke-virtual { v12 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->invert()Lcom/google/zxing/LuminanceSource;
    move-result-object p1
    iget-object v0, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    invoke-virtual { v0 }, Lcom/king/zxing/DecodeConfig;->isSupportLuminanceInvertMultiDecode()Z
    move-result v0
    invoke-direct { p0, p1, v0 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->decodeInternal(Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    move-result-object p1
    move-object v9, p1
  :L6
    if-eqz v9, :L7
  .line 73
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
  .line 74
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "Found barcode in "
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    sub-long/2addr v0, v10
    invoke-virtual { p1, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " ms"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    new-array v0, v13, [Ljava/lang/Object;
    invoke-static { p1, v0 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
  :L7
  .line 79
    iget-object p1, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mReader:Lcom/google/zxing/MultiFormatReader;
    invoke-virtual { p1 }, Lcom/google/zxing/MultiFormatReader;->reset()V
    return-object v9
  :L8
    move-exception v0
    move-object p1, v0
    iget-object v0, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mReader:Lcom/google/zxing/MultiFormatReader;
    invoke-virtual { v0 }, Lcom/google/zxing/MultiFormatReader;->reset()V
  .line 80
    throw p1
  :L9
  .line 79
    iget-object p1, p0, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mReader:Lcom/google/zxing/MultiFormatReader;
    invoke-virtual { p1 }, Lcom/google/zxing/MultiFormatReader;->reset()V
    return-object v9
.end method
