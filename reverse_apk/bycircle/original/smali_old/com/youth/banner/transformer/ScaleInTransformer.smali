.class public Lcom/youth/banner/transformer/ScaleInTransformer;
.super Lcom/youth/banner/transformer/BasePageTransformer;
.source "ScaleInTransformer.java"

.field private final static DEFAULT_MIN_SCALE:F = 0.85F

.field private mMinScale:F

.method public constructor <init>()V
  .registers 2
  .line 16
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
    const v0, 1062836634
  .line 14
    iput v0, p0, Lcom/youth/banner/transformer/ScaleInTransformer;->mMinScale:F
    return-void
.end method

.method public constructor <init>(F)V
  .registers 2
  .line 19
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
  .line 20
    iput p1, p0, Lcom/youth/banner/transformer/ScaleInTransformer;->mMinScale:F
    return-void
.end method

.method public transformPage(Landroid/view/View;F)V
  .registers 8
  .line 25
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
  .line 26
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v1
  .line 28
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    invoke-virtual { p1, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 29
    div-int/lit8 v1, v0, 2
    int-to-float v1, v1
    invoke-virtual { p1, v1 }, Landroid/view/View;->setPivotX(F)V
    const/high16 v1, -16512
    cmpg-float v1, p2, v1
    if-gez v1, :L0
  .line 32
    iget p2, p0, Lcom/youth/banner/transformer/ScaleInTransformer;->mMinScale:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setScaleX(F)V
  .line 33
    iget p2, p0, Lcom/youth/banner/transformer/ScaleInTransformer;->mMinScale:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setScaleY(F)V
    int-to-float p2, v0
  .line 34
    invoke-virtual { p1, p2 }, Landroid/view/View;->setPivotX(F)V
    goto :L3
  :L0
    const/high16 v1, 16256
    cmpg-float v2, p2, v1
    const/4 v3, 0
    if-gtz v2, :L2
    cmpg-float v2, p2, v3
    const/high16 v3, 16128
    if-gez v2, :L1
    add-float v2, p2, v1
  .line 40
    iget v4, p0, Lcom/youth/banner/transformer/ScaleInTransformer;->mMinScale:F
    sub-float/2addr v1, v4
    mul-float/2addr v2, v1
    add-float/2addr v2, v4
  .line 41
    invoke-virtual { p1, v2 }, Landroid/view/View;->setScaleX(F)V
  .line 42
    invoke-virtual { p1, v2 }, Landroid/view/View;->setScaleY(F)V
    int-to-float v0, v0
    neg-float p2, p2
    mul-float/2addr p2, v3
    add-float/2addr p2, v3
    mul-float/2addr v0, p2
  .line 44
    invoke-virtual { p1, v0 }, Landroid/view/View;->setPivotX(F)V
    goto :L3
  :L1
    sub-float p2, v1, p2
  .line 48
    iget v2, p0, Lcom/youth/banner/transformer/ScaleInTransformer;->mMinScale:F
    sub-float/2addr v1, v2
    mul-float/2addr v1, p2
    add-float/2addr v1, v2
  .line 49
    invoke-virtual { p1, v1 }, Landroid/view/View;->setScaleX(F)V
  .line 50
    invoke-virtual { p1, v1 }, Landroid/view/View;->setScaleY(F)V
    int-to-float v0, v0
    mul-float/2addr p2, v3
    mul-float/2addr v0, p2
  .line 51
    invoke-virtual { p1, v0 }, Landroid/view/View;->setPivotX(F)V
    goto :L3
  :L2
  .line 56
    invoke-virtual { p1, v3 }, Landroid/view/View;->setPivotX(F)V
  .line 57
    iget p2, p0, Lcom/youth/banner/transformer/ScaleInTransformer;->mMinScale:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setScaleX(F)V
  .line 58
    iget p2, p0, Lcom/youth/banner/transformer/ScaleInTransformer;->mMinScale:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setScaleY(F)V
  :L3
    return-void
.end method
