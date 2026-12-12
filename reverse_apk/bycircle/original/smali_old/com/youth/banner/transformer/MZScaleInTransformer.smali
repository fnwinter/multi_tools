.class public Lcom/youth/banner/transformer/MZScaleInTransformer;
.super Lcom/youth/banner/transformer/BasePageTransformer;
.source "MZScaleInTransformer.java"

.field private final static DEFAULT_MIN_SCALE:F = 0.85F

.field private mMinScale:F

.method public constructor <init>()V
  .registers 2
  .line 17
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
    const v0, 1062836634
  .line 15
    iput v0, p0, Lcom/youth/banner/transformer/MZScaleInTransformer;->mMinScale:F
    return-void
.end method

.method public constructor <init>(F)V
  .registers 2
  .line 20
    invoke-direct { p0 }, Lcom/youth/banner/transformer/BasePageTransformer;-><init>()V
  .line 21
    iput p1, p0, Lcom/youth/banner/transformer/MZScaleInTransformer;->mMinScale:F
    return-void
.end method

.method private requireViewPager(Landroid/view/View;)Landroidx/viewpager2/widget/ViewPager2;
  .registers 3
  .line 63
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p1
  .line 64
    invoke-interface { p1 }, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 66
    instance-of p1, p1, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz p1, :L0
    instance-of p1, v0, Landroidx/viewpager2/widget/ViewPager2;
    if-eqz p1, :L0
  .line 67
    check-cast v0, Landroidx/viewpager2/widget/ViewPager2;
    return-object v0
  :L0
  .line 70
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "Expected the page view to be managed by a ViewPager2 instance."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public transformPage(Landroid/view/View;F)V
  .registers 11
  .line 26
    invoke-direct { p0, p1 }, Lcom/youth/banner/transformer/MZScaleInTransformer;->requireViewPager(Landroid/view/View;)Landroidx/viewpager2/widget/ViewPager2;
    move-result-object v0
  .line 27
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->getPaddingLeft()I
    move-result v1
    int-to-float v1, v1
  .line 28
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->getPaddingRight()I
    move-result v2
    int-to-float v2, v2
  .line 29
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ViewPager2;->getMeasuredWidth()I
    move-result v0
    int-to-float v0, v0
    sub-float/2addr v0, v1
    sub-float/2addr v0, v2
    div-float/2addr v1, v0
    sub-float/2addr p2, v1
  .line 33
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
    int-to-float v0, v0
  .line 35
    iget v1, p0, Lcom/youth/banner/transformer/MZScaleInTransformer;->mMinScale:F
    const/high16 v2, 16256
    sub-float v3, v2, v1
    mul-float/2addr v3, v0
    const/high16 v0, 16384
    div-float/2addr v3, v0
    const/high16 v0, -16512
    cmpg-float v0, p2, v0
    if-gtz v0, :L0
  .line 37
    invoke-virtual { p1, v3 }, Landroid/view/View;->setTranslationX(F)V
  .line 38
    iget p2, p0, Lcom/youth/banner/transformer/MZScaleInTransformer;->mMinScale:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setScaleX(F)V
  .line 39
    iget p2, p0, Lcom/youth/banner/transformer/MZScaleInTransformer;->mMinScale:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setScaleY(F)V
    goto :L6
  :L0
    float-to-double v4, p2
    const-wide/high16 v6, 16368
    cmpg-double v0, v4, v6
    if-gtz v0, :L5
    sub-float v0, v2, v1
  .line 41
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    sub-float/2addr v2, v1
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    mul-float/2addr v0, v1
    neg-float v1, v3
    mul-float/2addr v1, p2
    const-wide/high16 v2, -16416
    cmpg-double v2, v4, v2
    const/high16 v3, 16128
    if-gtz v2, :L1
  .line 44
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result p2
    sub-float/2addr p2, v3
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result p2
    div-float/2addr p2, v3
    add-float/2addr v1, p2
    invoke-virtual { p1, v1 }, Landroid/view/View;->setTranslationX(F)V
    goto :L4
  :L1
    const/4 v2, 0
    cmpg-float v2, p2, v2
    if-gtz v2, :L2
  .line 46
    invoke-virtual { p1, v1 }, Landroid/view/View;->setTranslationX(F)V
    goto :L4
  :L2
    const-wide/high16 v6, 16352
    cmpl-double v2, v4, v6
    if-ltz v2, :L3
  .line 48
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result p2
    sub-float/2addr p2, v3
    invoke-static { p2 }, Ljava/lang/Math;->abs(F)F
    move-result p2
    div-float/2addr p2, v3
    sub-float/2addr v1, p2
    invoke-virtual { p1, v1 }, Landroid/view/View;->setTranslationX(F)V
    goto :L4
  :L3
  .line 50
    invoke-virtual { p1, v1 }, Landroid/view/View;->setTranslationX(F)V
  :L4
  .line 52
    iget p2, p0, Lcom/youth/banner/transformer/MZScaleInTransformer;->mMinScale:F
    add-float/2addr p2, v0
    invoke-virtual { p1, p2 }, Landroid/view/View;->setScaleX(F)V
  .line 53
    iget p2, p0, Lcom/youth/banner/transformer/MZScaleInTransformer;->mMinScale:F
    add-float/2addr v0, p2
    invoke-virtual { p1, v0 }, Landroid/view/View;->setScaleY(F)V
    goto :L6
  :L5
  .line 55
    invoke-virtual { p1, v1 }, Landroid/view/View;->setScaleX(F)V
  .line 56
    iget p2, p0, Lcom/youth/banner/transformer/MZScaleInTransformer;->mMinScale:F
    invoke-virtual { p1, p2 }, Landroid/view/View;->setScaleY(F)V
    neg-float p2, v3
  .line 57
    invoke-virtual { p1, p2 }, Landroid/view/View;->setTranslationX(F)V
  :L6
    return-void
.end method
