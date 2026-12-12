.class public Lcom/youth/banner/indicator/BaseIndicator;
.super Landroid/view/View;
.implements Lcom/youth/banner/indicator/Indicator;
.source "BaseIndicator.java"

.field protected config:Lcom/youth/banner/config/IndicatorConfig;

.field protected mPaint:Landroid/graphics/Paint;

.field protected offset:F

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 26
    invoke-direct { p0, p1, v0 }, Lcom/youth/banner/indicator/BaseIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 30
    invoke-direct { p0, p1, p2, v0 }, Lcom/youth/banner/indicator/BaseIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 34
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 35
    new-instance p1, Lcom/youth/banner/config/IndicatorConfig;
    invoke-direct { p1 }, Lcom/youth/banner/config/IndicatorConfig;-><init>()V
    iput-object p1, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
  .line 36
    new-instance p1, Landroid/graphics/Paint;
    invoke-direct { p1 }, Landroid/graphics/Paint;-><init>()V
    iput-object p1, p0, Lcom/youth/banner/indicator/BaseIndicator;->mPaint:Landroid/graphics/Paint;
    const/4 p2, 1
  .line 37
    invoke-virtual { p1, p2 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 38
    iget-object p1, p0, Lcom/youth/banner/indicator/BaseIndicator;->mPaint:Landroid/graphics/Paint;
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 39
    iget-object p1, p0, Lcom/youth/banner/indicator/BaseIndicator;->mPaint:Landroid/graphics/Paint;
    iget-object p2, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { p2 }, Lcom/youth/banner/config/IndicatorConfig;->getNormalColor()I
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method public getIndicatorConfig()Lcom/youth/banner/config/IndicatorConfig;
  .registers 2
  .line 70
    iget-object v0, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    return-object v0
.end method

.method public getIndicatorView()Landroid/view/View;
  .registers 4
  .line 45
    iget-object v0, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v0 }, Lcom/youth/banner/config/IndicatorConfig;->isAttachToBanner()Z
    move-result v0
    if-eqz v0, :L4
  .line 46
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v1, -2
    invoke-direct { v0, v1, v1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
  .line 48
    iget-object v1, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v1 }, Lcom/youth/banner/config/IndicatorConfig;->getGravity()I
    move-result v1
    if-eqz v1, :L2
    const/4 v2, 1
    if-eq v1, v2, :L1
    const/4 v2, 2
    if-eq v1, v2, :L0
    goto :L3
  :L0
    const v1, 8388693
  .line 56
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
    goto :L3
  :L1
    const/16 v1, 81
  .line 53
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
    goto :L3
  :L2
    const v1, 8388691
  .line 50
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  :L3
  .line 59
    iget-object v1, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v1 }, Lcom/youth/banner/config/IndicatorConfig;->getMargins()Lcom/youth/banner/config/IndicatorConfig$Margins;
    move-result-object v1
    iget v1, v1, Lcom/youth/banner/config/IndicatorConfig$Margins;->leftMargin:I
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I
  .line 60
    iget-object v1, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v1 }, Lcom/youth/banner/config/IndicatorConfig;->getMargins()Lcom/youth/banner/config/IndicatorConfig$Margins;
    move-result-object v1
    iget v1, v1, Lcom/youth/banner/config/IndicatorConfig$Margins;->rightMargin:I
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
  .line 61
    iget-object v1, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v1 }, Lcom/youth/banner/config/IndicatorConfig;->getMargins()Lcom/youth/banner/config/IndicatorConfig$Margins;
    move-result-object v1
    iget v1, v1, Lcom/youth/banner/config/IndicatorConfig$Margins;->topMargin:I
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
  .line 62
    iget-object v1, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v1 }, Lcom/youth/banner/config/IndicatorConfig;->getMargins()Lcom/youth/banner/config/IndicatorConfig$Margins;
    move-result-object v1
    iget v1, v1, Lcom/youth/banner/config/IndicatorConfig$Margins;->bottomMargin:I
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I
  .line 63
    invoke-virtual { p0, v0 }, Lcom/youth/banner/indicator/BaseIndicator;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L4
    return-object p0
.end method

.method public onPageChanged(II)V
  .registers 4
  .line 75
    iget-object v0, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v0, p1 }, Lcom/youth/banner/config/IndicatorConfig;->setIndicatorSize(I)Lcom/youth/banner/config/IndicatorConfig;
  .line 76
    iget-object p1, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { p1, p2 }, Lcom/youth/banner/config/IndicatorConfig;->setCurrentPosition(I)Lcom/youth/banner/config/IndicatorConfig;
  .line 77
    invoke-virtual { p0 }, Lcom/youth/banner/indicator/BaseIndicator;->requestLayout()V
    return-void
.end method

.method public onPageScrollStateChanged(I)V
  .registers 2
    return-void
.end method

.method public onPageScrolled(IFI)V
  .registers 4
  .line 82
    iput p2, p0, Lcom/youth/banner/indicator/BaseIndicator;->offset:F
  .line 83
    invoke-virtual { p0 }, Lcom/youth/banner/indicator/BaseIndicator;->invalidate()V
    return-void
.end method

.method public onPageSelected(I)V
  .registers 3
  .line 89
    iget-object v0, p0, Lcom/youth/banner/indicator/BaseIndicator;->config:Lcom/youth/banner/config/IndicatorConfig;
    invoke-virtual { v0, p1 }, Lcom/youth/banner/config/IndicatorConfig;->setCurrentPosition(I)Lcom/youth/banner/config/IndicatorConfig;
  .line 90
    invoke-virtual { p0 }, Lcom/youth/banner/indicator/BaseIndicator;->invalidate()V
    return-void
.end method
