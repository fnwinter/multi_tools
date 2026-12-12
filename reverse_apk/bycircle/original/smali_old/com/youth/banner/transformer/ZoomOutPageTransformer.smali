.class public Lcom/youth/banner/transformer/ZoomOutPageTransformer;
.super Lcom/youth/banner/transformer/BasePageTransformer;
.source "ZoomOutPageTransformer.java"

.field private final static DEFAULT_MIN_ALPHA:F = 0.5F

.field private final static DEFAULT_MIN_SCALE:F = 0.85F

.field private mMinAlpha:F

.field private mMinScale:F

.method public constructor <init>()V
  .registers 2
  .line 14
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
    const v0, 1062836634
  .line 11
    iput v0, p0, Lcom/youth/banner/transformer/ZoomOutPageTransformer;->mMinScale:F
    const/high16 v0, 16128
  .line 12
    iput v0, p0, Lcom/youth/banner/transformer/ZoomOutPageTransformer;->mMinAlpha:F
    return-void
.end method

.method public constructor <init>(FF)V
  .registers 3
  .line 17
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
  .line 18
    iput p1, p0, Lcom/youth/banner/transformer/ZoomOutPageTransformer;->mMinScale:F
  .line 19
    iput p2, p0, Lcom/youth/banner/transformer/ZoomOutPageTransformer;->mMinAlpha:F
    return-void
.end method

.method public transformPage(Landroid/view/View;F)V
  .registers 10
  .line 23
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
  .line 24
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v1
    const/high16 v2, -16512
    cmpg-float v2, p2, v2
    const/4 v3, 0
    if-gez v2, :L0
  .line 28
    invoke-virtual { p1, v3 }, Landroid/view/View;->setAlpha(F)V
    goto :L4
  :L0
    const/high16 v2, 16256
    cmpg-float v4, p2, v2
    if-gtz v4, :L3
  .line 32
    iget v4, p0, Lcom/youth/banner/transformer/ZoomOutPageTransformer;->mMinScale:F
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    sub-float v5, v2, v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v4
    int-to-float v1, v1
    sub-float v5, v2, v4
    mul-float/2addr v1, v5
    const/high16 v6, 16384
    div-float/2addr v1, v6
    int-to-float v0, v0
    mul-float/2addr v0, v5
    div-float/2addr v0, v6
    cmpg-float p2, p2, v3
    if-gez p2, :L1
    div-float/2addr v1, v6
    sub-float/2addr v0, v1
  .line 36
    invoke-virtual { p1, v0 }, Landroid/view/View;->setTranslationX(F)V
    goto :L2
  :L1
    neg-float p2, v0
    div-float/2addr v1, v6
    add-float/2addr p2, v1
  .line 38
    invoke-virtual { p1, p2 }, Landroid/view/View;->setTranslationX(F)V
  :L2
  .line 42
    invoke-virtual { p1, v4 }, Landroid/view/View;->setScaleX(F)V
  .line 43
    invoke-virtual { p1, v4 }, Landroid/view/View;->setScaleY(F)V
  .line 46
    iget p2, p0, Lcom/youth/banner/transformer/ZoomOutPageTransformer;->mMinAlpha:F
    iget v0, p0, Lcom/youth/banner/transformer/ZoomOutPageTransformer;->mMinScale:F
    sub-float/2addr v4, v0
    sub-float v0, v2, v0
    div-float/2addr v4, v0
    sub-float/2addr v2, p2
    mul-float/2addr v4, v2
    add-float/2addr p2, v4
    invoke-virtual { p1, p2 }, Landroid/view/View;->setAlpha(F)V
    goto :L4
  :L3
  .line 52
    invoke-virtual { p1, v3 }, Landroid/view/View;->setAlpha(F)V
  :L4
    return-void
.end method
