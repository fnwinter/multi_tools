.class public Lcom/youth/banner/transformer/DepthPageTransformer;
.super Lcom/youth/banner/transformer/BasePageTransformer;
.source "DepthPageTransformer.java"

.field private final static DEFAULT_MIN_SCALE:F = 0.75F

.field private mMinScale:F

.method public constructor <init>()V
  .registers 2
  .line 11
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
    const/high16 v0, 16192
  .line 9
    iput v0, p0, Lcom/youth/banner/transformer/DepthPageTransformer;->mMinScale:F
    return-void
.end method

.method public constructor <init>(F)V
  .registers 2
  .line 14
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
  .line 15
    iput p1, p0, Lcom/youth/banner/transformer/DepthPageTransformer;->mMinScale:F
    return-void
.end method

.method public transformPage(Landroid/view/View;F)V
  .registers 7
  .line 19
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
    const/high16 v1, -16512
    cmpg-float v1, p2, v1
    const/4 v2, 0
    if-gez v1, :L0
  .line 23
    invoke-virtual { p1, v2 }, Landroid/view/View;->setAlpha(F)V
    goto :L3
  :L0
    cmpg-float v1, p2, v2
    const/high16 v3, 16256
    if-gtz v1, :L1
  .line 27
    invoke-virtual { p1, v3 }, Landroid/view/View;->setAlpha(F)V
  .line 28
    invoke-virtual { p1, v2 }, Landroid/view/View;->setTranslationX(F)V
  .line 29
    invoke-virtual { p1, v3 }, Landroid/view/View;->setScaleX(F)V
  .line 30
    invoke-virtual { p1, v3 }, Landroid/view/View;->setScaleY(F)V
    goto :L3
  :L1
    cmpg-float v1, p2, v3
    if-gtz v1, :L2
    const/4 v1, 0
  .line 34
    invoke-virtual { p1, v1 }, Landroid/view/View;->setVisibility(I)V
    sub-float v1, v3, p2
  .line 36
    invoke-virtual { p1, v1 }, Landroid/view/View;->setAlpha(F)V
    int-to-float v0, v0
    neg-float v1, p2
    mul-float/2addr v0, v1
  .line 39
    invoke-virtual { p1, v0 }, Landroid/view/View;->setTranslationX(F)V
  .line 42
    iget v0, p0, Lcom/youth/banner/transformer/DepthPageTransformer;->mMinScale:F
    sub-float v1, v3, v0
  .line 43
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    sub-float v2, v3, v2
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
  .line 44
    invoke-virtual { p1, v0 }, Landroid/view/View;->setScaleX(F)V
  .line 45
    invoke-virtual { p1, v0 }, Landroid/view/View;->setScaleY(F)V
    cmpl-float p2, p2, v3
    if-nez p2, :L3
    const/4 p2, 4
  .line 48
    invoke-virtual { p1, p2 }, Landroid/view/View;->setVisibility(I)V
    goto :L3
  :L2
  .line 53
    invoke-virtual { p1, v2 }, Landroid/view/View;->setAlpha(F)V
  :L3
    return-void
.end method
