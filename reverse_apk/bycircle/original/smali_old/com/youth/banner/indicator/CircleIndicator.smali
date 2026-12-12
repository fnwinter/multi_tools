.class public Lcom/youth/banner/indicator/CircleIndicator;
.super Lcom/youth/banner/indicator/BaseIndicator;
.source "CircleIndicator.java"

.field private mNormalRadius:I

.field private mSelectedRadius:I

.field private maxRadius:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 17
    invoke-direct { p0, p1, v0 }, Lcom/youth/banner/indicator/CircleIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 21
    invoke-direct { p0, p1, p2, v0 }, Lcom/youth/banner/indicator/CircleIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 25
    invoke-direct { p0, p1, p2, p3 }, Lcom/youth/banner/indicator/BaseIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 26
    iget-object p1, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { p1 }, Lcom/youth/banner/config/IndicatorConfig;->getNormalWidth()I
    move-result p1
    div-int/lit8 p1, p1, 2
    iput p1, p0, Lcom/youth/banner/indicator/CircleIndicator;->mNormalRadius:I
  .line 27
    iget-object p1, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { p1 }, Lcom/youth/banner/config/IndicatorConfig;->getSelectedWidth()I
    move-result p1
    div-int/lit8 p1, p1, 2
    iput p1, p0, Lcom/youth/banner/indicator/CircleIndicator;->mSelectedRadius:I
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 10
  .line 49
    invoke-super { p0, p1 }, Lcom/youth/banner/indicator/BaseIndicator;->onDraw(Landroid/graphics/Canvas;)V
  .line 50
    iget-object v0, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v0 }, Lcom/youth/banner/config/IndicatorConfig;->getIndicatorSize()I
    move-result v0
    const/4 v1, 1
    if-gt v0, v1, :L0
    return-void
  :L0
    const/4 v1, 0
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L8
  .line 56
    iget-object v3, p0, Lcom/youth/banner/indicator/CircleIndicator;->mPaint:Landroid/graphics/Paint;
    iget-object v4, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v4 }, Lcom/youth/banner/config/IndicatorConfig;->getCurrentPosition()I
    move-result v4
    if-ne v4, v2, :L2
    iget-object v4, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v4 }, Lcom/youth/banner/config/IndicatorConfig;->getSelectedColor()I
    move-result v4
    goto :L3
  :L2
    iget-object v4, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v4 }, Lcom/youth/banner/config/IndicatorConfig;->getNormalColor()I
    move-result v4
  :L3
    invoke-virtual { v3, v4 }, Landroid/graphics/Paint;->setColor(I)V
  .line 57
    iget-object v3, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v3 }, Lcom/youth/banner/config/IndicatorConfig;->getCurrentPosition()I
    move-result v3
    if-ne v3, v2, :L4
    iget-object v3, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v3 }, Lcom/youth/banner/config/IndicatorConfig;->getSelectedWidth()I
    move-result v3
    goto :L5
  :L4
    iget-object v3, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v3 }, Lcom/youth/banner/config/IndicatorConfig;->getNormalWidth()I
    move-result v3
  :L5
  .line 58
    iget-object v4, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v4 }, Lcom/youth/banner/config/IndicatorConfig;->getCurrentPosition()I
    move-result v4
    if-ne v4, v2, :L6
    iget v4, p0, Lcom/youth/banner/indicator/CircleIndicator;->mSelectedRadius:I
    goto :L7
  :L6
    iget v4, p0, Lcom/youth/banner/indicator/CircleIndicator;->mNormalRadius:I
  :L7
    int-to-float v4, v4
    add-float v5, v1, v4
  .line 59
    iget v6, p0, Lcom/youth/banner/indicator/CircleIndicator;->maxRadius:I
    int-to-float v6, v6
    iget-object v7, p0, Lcom/youth/banner/indicator/CircleIndicator;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v5, v6, v4, v7 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 60
    iget-object v4, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v4 }, Lcom/youth/banner/config/IndicatorConfig;->getIndicatorSpace()I
    move-result v4
    add-int/2addr v3, v4
    int-to-float v3, v3
    add-float/2addr v1, v3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L8
    return-void
.end method

.method protected onMeasure(II)V
  .registers 5
  .line 32
    invoke-super { p0, p1, p2 }, Lcom/youth/banner/indicator/BaseIndicator;->onMeasure(II)V
  .line 33
    iget-object p1, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { p1 }, Lcom/youth/banner/config/IndicatorConfig;->getIndicatorSize()I
    move-result p1
    const/4 p2, 1
    if-gt p1, p2, :L0
    return-void
  :L0
  .line 38
    iget-object v0, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v0 }, Lcom/youth/banner/config/IndicatorConfig;->getNormalWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    iput v0, p0, Lcom/youth/banner/indicator/CircleIndicator;->mNormalRadius:I
  .line 39
    iget-object v0, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v0 }, Lcom/youth/banner/config/IndicatorConfig;->getSelectedWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    iput v0, p0, Lcom/youth/banner/indicator/CircleIndicator;->mSelectedRadius:I
  .line 41
    iget v1, p0, Lcom/youth/banner/indicator/CircleIndicator;->mNormalRadius:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iput v0, p0, Lcom/youth/banner/indicator/CircleIndicator;->maxRadius:I
    sub-int/2addr p1, p2
  .line 43
    iget-object p2, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { p2 }, Lcom/youth/banner/config/IndicatorConfig;->getIndicatorSpace()I
    move-result p2
    mul-int/2addr p2, p1
    iget-object v0, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v0 }, Lcom/youth/banner/config/IndicatorConfig;->getSelectedWidth()I
    move-result v0
    add-int/2addr p2, v0
    iget-object v0, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v0 }, Lcom/youth/banner/config/IndicatorConfig;->getNormalWidth()I
    move-result v0
    mul-int/2addr v0, p1
    add-int/2addr p2, v0
  .line 44
    iget-object p1, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { p1 }, Lcom/youth/banner/config/IndicatorConfig;->getNormalWidth()I
    move-result p1
    iget-object v0, p0, Lcom/youth/banner/indicator/CircleIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v0 }, Lcom/youth/banner/config/IndicatorConfig;->getSelectedWidth()I
    move-result v0
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(II)I
    move-result p1
    invoke-virtual { p0, p2, p1 }, Lcom/youth/banner/indicator/CircleIndicator;->setMeasuredDimension(II)V
    return-void
.end method
