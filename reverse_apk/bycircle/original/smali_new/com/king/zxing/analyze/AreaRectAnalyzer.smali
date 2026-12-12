.class public abstract Lcom/king/zxing/analyze/AreaRectAnalyzer;
.super Lcom/king/zxing/analyze/ImageAnalyzer;
.source "AreaRectAnalyzer.java"

.field isMultiDecode:Z

.field private mAreaRectHorizontalOffset:I

.field private mAreaRectRatio:F

.field private mAreaRectVerticalOffset:I

.field mDecodeConfig:Lcom/king/zxing/DecodeConfig;

.field mHints:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/king/zxing/DecodeConfig;)V
  .registers 3
  .line 30
    invoke-direct { p0 }, Lcom/king/zxing/analyze/ImageAnalyzer;-><init>()V
    const/4 v0, 1
  .line 25
    iput-boolean v0, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->isMultiDecode:Z
    const v0, 1061997773
  .line 26
    iput v0, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mAreaRectRatio:F
    const/4 v0, 0
  .line 27
    iput v0, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mAreaRectHorizontalOffset:I
  .line 28
    iput v0, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mAreaRectVerticalOffset:I
  .line 31
    iput-object p1, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    if-eqz p1, :L0
  .line 33
    invoke-virtual { p1 }, Lcom/king/zxing/DecodeConfig;->getHints()Ljava/util/Map;
    move-result-object v0
    iput-object v0, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mHints:Ljava/util/Map;
  .line 34
    invoke-virtual { p1 }, Lcom/king/zxing/DecodeConfig;->isMultiDecode()Z
    move-result v0
    iput-boolean v0, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->isMultiDecode:Z
  .line 35
    invoke-virtual { p1 }, Lcom/king/zxing/DecodeConfig;->getAreaRectRatio()F
    move-result v0
    iput v0, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mAreaRectRatio:F
  .line 36
    invoke-virtual { p1 }, Lcom/king/zxing/DecodeConfig;->getAreaRectHorizontalOffset()I
    move-result v0
    iput v0, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mAreaRectHorizontalOffset:I
  .line 37
    invoke-virtual { p1 }, Lcom/king/zxing/DecodeConfig;->getAreaRectVerticalOffset()I
    move-result p1
    iput p1, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mAreaRectVerticalOffset:I
    return-void
  :L0
  .line 39
    sget-object p1, Lcom/king/zxing/DecodeFormatManager;->DEFAULT_HINTS:Ljava/util/Map;
    iput-object p1, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mHints:Ljava/util/Map;
    return-void
.end method

.method public analyze([BII)Lcom/google/zxing/Result;
  .registers 13
  .line 47
    iget-object v0, p0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    if-eqz v0, :L1
  .line 48
    invoke-virtual { v0 }, Lcom/king/zxing/DecodeConfig;->isFullAreaScan()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v5, 0
    const/4 v6, 0
    move v7, p2
    move v8, p3
    move-object v1, p0
    move-object v2, p1
    move v3, p2
    move v4, p3
  .line 50
    invoke-virtual/range { v1 .. v8 }, Lcom/king/zxing/analyze/AreaRectAnalyzer;->analyze([BIIIIII)Lcom/google/zxing/Result;
    move-result-object p1
    move-object v0, v1
    return-object p1
  :L0
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move v3, p3
  .line 53
    iget-object p1, v0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mDecodeConfig:Lcom/king/zxing/DecodeConfig;
    invoke-virtual { p1 }, Lcom/king/zxing/DecodeConfig;->getAnalyzeAreaRect()Landroid/graphics/Rect;
    move-result-object p1
    if-eqz p1, :L2
  .line 55
    iget v4, p1, Landroid/graphics/Rect;->left:I
    iget v5, p1, Landroid/graphics/Rect;->top:I
    invoke-virtual { p1 }, Landroid/graphics/Rect;->width()I
    move-result v6
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v7
    invoke-virtual/range { v0 .. v7 }, Lcom/king/zxing/analyze/AreaRectAnalyzer;->analyze([BIIIIII)Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
  :L1
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move v3, p3
  :L2
  .line 60
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result p1
    int-to-float p1, p1
    iget p2, v0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mAreaRectRatio:F
    mul-float/2addr p1, p2
    float-to-int v6, p1
    sub-int p2, v2, v6
  .line 61
    div-int/lit8 p2, p2, 2
    iget p1, v0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mAreaRectHorizontalOffset:I
    add-int v4, p2, p1
    sub-int p3, v3, v6
  .line 62
    div-int/lit8 p3, p3, 2
    iget p1, v0, Lcom/king/zxing/analyze/AreaRectAnalyzer;->mAreaRectVerticalOffset:I
    add-int v5, p3, p1
    move v7, v6
  .line 64
    invoke-virtual/range { v0 .. v7 }, Lcom/king/zxing/analyze/AreaRectAnalyzer;->analyze([BIIIIII)Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
.end method

.method public abstract analyze([BIIIIII)Lcom/google/zxing/Result;
.end method
