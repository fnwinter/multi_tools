.class public Lcom/youth/banner/transformer/AlphaPageTransformer;
.super Lcom/youth/banner/transformer/BasePageTransformer;
.source "AlphaPageTransformer.java"

.field private final static DEFAULT_MIN_ALPHA:F = 0.5F

.field private mMinAlpha:F

.method public constructor <init>()V
  .registers 2
  .line 11
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
    const/high16 v0, 16128
  .line 9
    iput v0, p0, Lcom/youth/banner/transformer/AlphaPageTransformer;->mMinAlpha:F
    return-void
.end method

.method public constructor <init>(F)V
  .registers 2
  .line 14
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
  .line 15
    iput p1, p0, Lcom/youth/banner/transformer/AlphaPageTransformer;->mMinAlpha:F
    return-void
.end method

.method public transformPage(Landroid/view/View;F)V
  .registers 6
    const v0, 1065336439
  .line 20
    invoke-virtual { p1, v0 }, Landroid/view/View;->setScaleX(F)V
    const/high16 v0, -16512
    cmpg-float v0, p2, v0
    if-gez v0, :L0
  .line 23
    iget p2, p0, Lcom/youth/banner/transformer/AlphaPageTransformer;->mMinAlpha:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setAlpha(F)V
    goto :L3
  :L0
    const/high16 v0, 16256
    cmpg-float v1, p2, v0
    if-gtz v1, :L2
    const/4 v1, 0
    cmpg-float v1, p2, v1
    if-gez v1, :L1
  .line 28
    iget v1, p0, Lcom/youth/banner/transformer/AlphaPageTransformer;->mMinAlpha:F
    sub-float v2, v0, v1
    add-float/2addr p2, v0
    mul-float/2addr v2, p2
    add-float/2addr v1, v2
  .line 29
    invoke-virtual { p1, v1 }, Landroid/view/View;->setAlpha(F)V
    goto :L3
  :L1
  .line 32
    iget v1, p0, Lcom/youth/banner/transformer/AlphaPageTransformer;->mMinAlpha:F
    sub-float v2, v0, v1
    sub-float/2addr v0, p2
    mul-float/2addr v2, v0
    add-float/2addr v1, v2
  .line 33
    invoke-virtual { p1, v1 }, Landroid/view/View;->setAlpha(F)V
    goto :L3
  :L2
  .line 36
    iget p2, p0, Lcom/youth/banner/transformer/AlphaPageTransformer;->mMinAlpha:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setAlpha(F)V
  :L3
    return-void
.end method
