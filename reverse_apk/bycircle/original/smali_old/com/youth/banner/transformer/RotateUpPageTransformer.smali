.class public Lcom/youth/banner/transformer/RotateUpPageTransformer;
.super Lcom/youth/banner/transformer/BasePageTransformer;
.source "RotateUpPageTransformer.java"

.field private final static DEFAULT_MAX_ROTATE:F = 15.0F

.field private mMaxRotate:F

.method public constructor <init>()V
  .registers 2
  .line 11
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
    const/high16 v0, 16752
  .line 9
    iput v0, p0, Lcom/youth/banner/transformer/RotateUpPageTransformer;->mMaxRotate:F
    return-void
.end method

.method public constructor <init>(F)V
  .registers 2
  .line 14
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
  .line 15
    iput p1, p0, Lcom/youth/banner/transformer/RotateUpPageTransformer;->mMaxRotate:F
    return-void
.end method

.method public transformPage(Landroid/view/View;F)V
  .registers 7
    const/high16 v0, -16512
    cmpg-float v0, p2, v0
    const/4 v1, 0
    if-gez v0, :L0
  .line 22
    iget p2, p0, Lcom/youth/banner/transformer/RotateUpPageTransformer;->mMaxRotate:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setRotation(F)V
  .line 23
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p2
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setPivotX(F)V
  .line 24
    invoke-virtual { p1, v1 }, Landroid/view/View;->setPivotY(F)V
    goto :L3
  :L0
    const/high16 v0, 16256
    cmpg-float v2, p2, v0
    if-gtz v2, :L2
    cmpg-float v2, p2, v1
    const/high16 v3, 16128
    if-gez v2, :L1
  .line 29
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
    int-to-float v0, v0
    neg-float v2, p2
    mul-float/2addr v2, v3
    add-float/2addr v2, v3
    mul-float/2addr v0, v2
    invoke-virtual { p1, v0 }, Landroid/view/View;->setPivotX(F)V
  .line 30
    invoke-virtual { p1, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 31
    iget v0, p0, Lcom/youth/banner/transformer/RotateUpPageTransformer;->mMaxRotate:F
    neg-float v0, v0
    mul-float/2addr v0, p2
    invoke-virtual { p1, v0 }, Landroid/view/View;->setRotation(F)V
    goto :L3
  :L1
  .line 33
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v2, v3
    sub-float/2addr v0, p2
    mul-float/2addr v2, v0
    invoke-virtual { p1, v2 }, Landroid/view/View;->setPivotX(F)V
  .line 34
    invoke-virtual { p1, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 35
    iget v0, p0, Lcom/youth/banner/transformer/RotateUpPageTransformer;->mMaxRotate:F
    neg-float v0, v0
    mul-float/2addr v0, p2
    invoke-virtual { p1, v0 }, Landroid/view/View;->setRotation(F)V
    goto :L3
  :L2
  .line 40
    iget p2, p0, Lcom/youth/banner/transformer/RotateUpPageTransformer;->mMaxRotate:F
    neg-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setRotation(F)V
  .line 41
    invoke-virtual { p1, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 42
    invoke-virtual { p1, v1 }, Landroid/view/View;->setPivotY(F)V
  :L3
    return-void
.end method
