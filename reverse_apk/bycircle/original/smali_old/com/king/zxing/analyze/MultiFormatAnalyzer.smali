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
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L17
  .catchall { :L0 .. :L1 } :L16
  .catch Ljava/lang/Exception; { :L2 .. :L9 } :L10
  .catchall { :L2 .. :L9 } :L16
  .catch Ljava/lang/Exception; { :L14 .. :L15 } :L18
  .catchall { :L14 .. :L15 } :L16
  .registers 26
    move-object/from16 v1, p0
    move-object/from16 v0, p1
    move/from16 v11, p2
    move/from16 v12, p3
  :L0
  .line 52
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v14
  .line 53
    iget-object v2, v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mReader:Lcom/google/zxing/MultiFormatReader;
    iget-object v3, v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mHints:Ljava/util/Map;
    invoke-virtual { v2, v3 }, Lcom/google/zxing/MultiFormatReader;->setHints(Ljava/util/Map;)V
  .line 54
    new-instance v10, Lcom/google/zxing/PlanarYUVLuminanceSource;
    const/16 v16, 0
    move-object v2, v10
    move-object/from16 v3, p1
    move/from16 v4, p2
    move/from16 v5, p3
    move/from16 v6, p4
    move/from16 v7, p5
    move/from16 v8, p6
    move/from16 v9, p7
    move-object v13, v10
    move/from16 v10, v16
    invoke-direct/range { v2 .. v10 }, Lcom/google/zxing/PlanarYUVLuminanceSource;-><init>([BIIIIIIZ)V
  .line 55
    iget-boolean v2, v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->isMultiDecode:Z
    invoke-direct { v1, v13, v2 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->decodeInternal(Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    move-result-object v16
  :L1
    const/4 v10, 0
    if-nez v16, :L11
  :L2
  .line 57
    iget-object v2, v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    if-eqz v2, :L11
  .line 58
    iget-object v2, v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    invoke-virtual { v2 }, Lcom/king/zxing/DecodeConfig;->isSupportVerticalCode()Z
    move-result v2
    if-eqz v2, :L7
  .line 59
    array-length v2, v0
    new-array v3, v2, [B
    move v2, v10
  :L3
    if-ge v2, v12, :L6
    move v4, v10
  :L4
    if-ge v4, v11, :L5
    mul-int v5, v4, v12
    add-int/2addr v5, v12
    sub-int/2addr v5, v2
    add-int/lit8 v5, v5, -1
    mul-int v6, v2, v11
    add-int/2addr v6, v4
  .line 62
    aget-byte v6, v0, v6
    aput-byte v6, v3, v5
    add-int/lit8 v4, v4, 1
    goto :L4
  :L5
    add-int/lit8 v2, v2, 1
    goto :L3
  :L6
  .line 65
    new-instance v0, Lcom/google/zxing/PlanarYUVLuminanceSource;
    const/16 v17, 0
    move-object v2, v0
    move/from16 v4, p3
    move/from16 v5, p2
    move/from16 v6, p5
    move/from16 v7, p4
    move/from16 v8, p7
    move/from16 v9, p6
    move v11, v10
    move/from16 v10, v17
    invoke-direct/range { v2 .. v10 }, Lcom/google/zxing/PlanarYUVLuminanceSource;-><init>([BIIIIIIZ)V
    iget-object v2, v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    invoke-virtual { v2 }, Lcom/king/zxing/DecodeConfig;->isSupportVerticalCodeMultiDecode()Z
    move-result v2
    invoke-direct { v1, v0, v2 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->decodeInternal(Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    move-result-object v0
    move-object/from16 v16, v0
    goto :L8
  :L7
    move v11, v10
  :L8
    if-nez v16, :L12
  .line 68
    iget-object v0, v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    invoke-virtual { v0 }, Lcom/king/zxing/DecodeConfig;->isSupportLuminanceInvert()Z
    move-result v0
    if-eqz v0, :L12
  .line 69
    invoke-virtual { v13 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->invert()Lcom/google/zxing/LuminanceSource;
    move-result-object v0
    iget-object v2, v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    invoke-virtual { v2 }, Lcom/king/zxing/DecodeConfig;->isSupportLuminanceInvertMultiDecode()Z
    move-result v2
    invoke-direct { v1, v0, v2 }, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->decodeInternal(Lcom/google/zxing/LuminanceSource;Z)Lcom/google/zxing/Result;
    move-result-object v0
  :L9
    move-object v13, v0
    goto :L13
  :L10
    move-object/from16 v13, v16
    goto :L18
  :L11
    move v11, v10
  :L12
    move-object/from16 v13, v16
  :L13
    if-eqz v13, :L18
  :L14
  .line 73
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
  .line 74
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "Found barcode in "
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sub-long/2addr v2, v14
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " ms"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    new-array v2, v11, [Ljava/lang/Object;
    invoke-static { v0, v2 }, Lcom/king/logx/LogX;->d(Ljava/lang/String;[Ljava/lang/Object;)V
  :L15
    goto :L18
  :L16
    move-exception v0
  .line 79
    iget-object v2, v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mReader:Lcom/google/zxing/MultiFormatReader;
    invoke-virtual { v2 }, Lcom/google/zxing/MultiFormatReader;->reset()V
  .line 80
    throw v0
  :L17
    const/4 v13, 0
  :L18
  .line 79
    iget-object v0, v1, Lcom/king/zxing/analyze/MultiFormatAnalyzer;->mReader:Lcom/google/zxing/MultiFormatReader;
    invoke-virtual { v0 }, Lcom/google/zxing/MultiFormatReader;->reset()V
    return-object v13
.end method
