.class public Lcom/youth/banner/transformer/RotateYTransformer;
.super Lcom/youth/banner/transformer/BasePageTransformer;
.source "RotateYTransformer.java"

.field private final static DEFAULT_MAX_ROTATE:F = 35.0F

.field private mMaxRotate:F

.method public constructor <init>()V
  .registers 2
  .line 11
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
    const/high16 v0, 16908
  .line 9
    iput v0, p0, Lcom/youth/banner/transformer/RotateYTransformer;->mMaxRotate:F
    return-void
.end method

.method public constructor <init>(F)V
  .registers 2
  .line 14
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
  .line 15
    iput p1, p0, Lcom/youth/banner/transformer/RotateYTransformer;->mMaxRotate:F
    return-void
.end method

.method public transformPage(Landroid/view/View;F)V
  .registers 7
  .line 20
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setPivotY(F)V
    const/high16 v0, -16512
    cmpg-float v1, p2, v0
    if-gez v1, :L0
  .line 24
    iget p2, p0, Lcom/youth/banner/transformer/RotateYTransformer;->mMaxRotate:F
    mul-float/2addr p2, v0
    invoke-virtual { p1, p2 }, Landroid/view/View;->setRotationY(F)V
  .line 25
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p2
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setPivotX(F)V
    goto :L3
  :L0
    const/high16 v0, 16256
    cmpg-float v1, p2, v0
    const/4 v2, 0
    if-gtz v1, :L2
  .line 28
    iget v1, p0, Lcom/youth/banner/transformer/RotateYTransformer;->mMaxRotate:F
    mul-float/2addr v1, p2
    invoke-virtual { p1, v1 }, Landroid/view/View;->setRotationY(F)V
    cmpg-float v1, p2, v2
    const/high16 v3, 16128
    if-gez v1, :L1
  .line 32
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
    int-to-float v0, v0
    neg-float p2, p2
    mul-float/2addr p2, v3
    add-float/2addr p2, v3
    mul-float/2addr v0, p2
    invoke-virtual { p1, v0 }, Landroid/view/View;->setPivotX(F)V
  .line 33
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p2
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setPivotX(F)V
    goto :L3
  :L1
  .line 35
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v1
    int-to-float v1, v1
    mul-float/2addr v1, v3
    sub-float/2addr v0, p2
    mul-float/2addr v1, v0
    invoke-virtual { p1, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 36
    invoke-virtual { p1, v2 }, Landroid/view/View;->setPivotX(F)V
    goto :L3
  :L2
  .line 43
    iget p2, p0, Lcom/youth/banner/transformer/RotateYTransformer;->mMaxRotate:F
    mul-float/2addr p2, v0
    invoke-virtual { p1, p2 }, Landroid/view/View;->setRotationY(F)V
  .line 44
    invoke-virtual { p1, v2 }, Landroid/view/View;->setPivotX(F)V
  :L3
    return-void
.end method
