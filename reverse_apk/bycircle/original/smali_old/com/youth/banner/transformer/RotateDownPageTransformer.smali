.class public Lcom/youth/banner/transformer/RotateDownPageTransformer;
.super Lcom/youth/banner/transformer/BasePageTransformer;
.source "RotateDownPageTransformer.java"

.field private final static DEFAULT_MAX_ROTATE:F = 15.0F

.field private mMaxRotate:F

.method public constructor <init>()V
  .registers 2
  .line 11
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
    const/high16 v0, 16752
  .line 9
    iput v0, p0, Lcom/youth/banner/transformer/RotateDownPageTransformer;->mMaxRotate:F
    return-void
.end method

.method public constructor <init>(F)V
  .registers 2
  .line 14
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
  .line 15
    iput p1, p0, Lcom/youth/banner/transformer/RotateDownPageTransformer;->mMaxRotate:F
    return-void
.end method

.method public transformPage(Landroid/view/View;F)V
  .registers 6
    const/high16 v0, -16512
    cmpg-float v1, p2, v0
    if-gez v1, :L0
  .line 23
    iget p2, p0, Lcom/youth/banner/transformer/RotateDownPageTransformer;->mMaxRotate:F
    mul-float/2addr p2, v0
    invoke-virtual { p1, p2 }, Landroid/view/View;->setRotation(F)V
  .line 24
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p2
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setPivotX(F)V
  .line 25
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result p2
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setPivotY(F)V
    goto :L3
  :L0
    const/high16 v0, 16256
    cmpg-float v1, p2, v0
    if-gtz v1, :L2
    const/4 v1, 0
    cmpg-float v1, p2, v1
    const/high16 v2, 16128
    if-gez v1, :L1
  .line 29
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
    int-to-float v0, v0
    neg-float v1, p2
    mul-float/2addr v1, v2
    add-float/2addr v1, v2
    mul-float/2addr v0, v1
    invoke-virtual { p1, v0 }, Landroid/view/View;->setPivotX(F)V
  .line 30
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setPivotY(F)V
  .line 31
    iget v0, p0, Lcom/youth/banner/transformer/RotateDownPageTransformer;->mMaxRotate:F
    mul-float/2addr v0, p2
    invoke-virtual { p1, v0 }, Landroid/view/View;->setRotation(F)V
    goto :L3
  :L1
  .line 33
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v1, v2
    sub-float/2addr v0, p2
    mul-float/2addr v1, v0
    invoke-virtual { p1, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 34
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setPivotY(F)V
  .line 35
    iget v0, p0, Lcom/youth/banner/transformer/RotateDownPageTransformer;->mMaxRotate:F
    mul-float/2addr v0, p2
    invoke-virtual { p1, v0 }, Landroid/view/View;->setRotation(F)V
    goto :L3
  :L2
  .line 40
    iget p2, p0, Lcom/youth/banner/transformer/RotateDownPageTransformer;->mMaxRotate:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setRotation(F)V
  .line 41
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    const/4 p2, 0
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setPivotX(F)V
  .line 42
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result p2
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setPivotY(F)V
  :L3
    return-void
.end method
