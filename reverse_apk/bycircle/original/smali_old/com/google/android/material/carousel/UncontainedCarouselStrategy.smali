.class public final Lcom/google/android/material/carousel/UncontainedCarouselStrategy;
.super Lcom/google/android/material/carousel/CarouselStrategy;
.source "UncontainedCarouselStrategy.java"

.field private final static MEDIUM_LARGE_ITEM_PERCENTAGE_THRESHOLD:F = 0.85F

.method public constructor <init>()V
  .registers 1
  .line 44
    invoke-direct { p0 }, Lcom/google/android/material/carousel/CarouselStrategy;-><init>()V
    return-void
.end method

.method private calculateMediumChildSize(FFF)F
  .registers 6
    const/high16 v0, 16320
    mul-float/2addr v0, p3
  .line 126
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(FF)F
    move-result p1
    const v0, 1062836634
    mul-float/2addr v0, p2
    cmpl-float v1, p1, v0
    if-lez v1, :L0
    const p1, 1067030938
    mul-float/2addr p3, p1
  .line 137
    invoke-static { v0, p3 }, Ljava/lang/Math;->max(FF)F
    move-result p1
  :L0
  .line 141
    invoke-static { p2, p1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    return p1
.end method

.method private createCenterAlignedKeylineState(IFFIFFF)Lcom/google/android/material/carousel/KeylineState;
  .registers 23
    move/from16 v0, p2
    move/from16 v3, p3
    move/from16 v6, p5
    move/from16 v1, p6
  .line 153
    invoke-static { v1, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v7
  .line 155
    invoke-static { v7, v3, v0 }, Lcom/google/android/material/carousel/UncontainedCarouselStrategy;->getChildMaskPercentage(FFF)F
    move-result v8
  .line 156
    invoke-static { v6, v3, v0 }, Lcom/google/android/material/carousel/UncontainedCarouselStrategy;->getChildMaskPercentage(FFF)F
    move-result v9
    const/4 v0, 0
    add-float v0, p7, v0
    const/high16 v1, 16384
    div-float v10, v6, v1
    sub-float/2addr v0, v10
    add-float v2, v0, v10
    sub-float v4, v0, v10
    div-float v11, v7, v1
    sub-float/2addr v4, v11
    div-float v1, v3, v1
    add-float/2addr v1, v2
    move/from16 v5, p4
    int-to-float v12, v5
    mul-float/2addr v12, v3
    add-float/2addr v12, v2
  .line 168
    new-instance v2, Lcom/google/android/material/carousel/KeylineState$Builder;
    move/from16 v13, p1
    invoke-direct { v2, v3, v13 }, Lcom/google/android/material/carousel/KeylineState$Builder;-><init>(FI)V
  .line 170
    invoke-virtual { v2, v4, v8, v7 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addAnchorKeyline(FFF)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object v2
    const/4 v13, 0
  .line 171
    invoke-virtual { v2, v0, v9, v6, v13 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeyline(FFFZ)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object v0
    const/4 v14, 1
    const/4 v2, 0
    move/from16 v4, p4
    move v5, v14
  .line 172
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeylineRange(FFFIZ)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object v0
    add-float/2addr v10, v12
    add-float/2addr v12, v6
  .line 176
    invoke-virtual { v0, v10, v9, v6, v13 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeyline(FFFZ)Lcom/google/android/material/carousel/KeylineState$Builder;
    add-float/2addr v12, v11
  .line 180
    invoke-virtual { v0, v12, v8, v7 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addAnchorKeyline(FFF)Lcom/google/android/material/carousel/KeylineState$Builder;
  .line 181
    invoke-virtual { v0 }, Lcom/google/android/material/carousel/KeylineState$Builder;->build()Lcom/google/android/material/carousel/KeylineState;
    move-result-object v0
    return-object v0
.end method

.method private createLeftAlignedKeylineState(Landroid/content/Context;FIFIFIF)Lcom/google/android/material/carousel/KeylineState;
  .registers 23
    move/from16 v0, p2
    move/from16 v3, p4
    move/from16 v6, p6
    move/from16 v1, p8
  .line 193
    invoke-static { v1, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v7
    const/high16 v1, 16128
    mul-float/2addr v1, v6
  .line 197
    invoke-static { v7, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
  .line 198
    invoke-static { v1, v3, v0 }, Lcom/google/android/material/carousel/UncontainedCarouselStrategy;->getChildMaskPercentage(FFF)F
    move-result v2
  .line 200
    invoke-static { v7, v3, v0 }, Lcom/google/android/material/carousel/UncontainedCarouselStrategy;->getChildMaskPercentage(FFF)F
    move-result v8
  .line 202
    invoke-static { v6, v3, v0 }, Lcom/google/android/material/carousel/UncontainedCarouselStrategy;->getChildMaskPercentage(FFF)F
    move-result v9
    const/high16 v10, 16384
    div-float v0, v1, v10
    const/4 v4, 0
    sub-float v0, v4, v0
    div-float v5, v3, v10
    move/from16 v11, p5
    int-to-float v12, v11
    mul-float/2addr v12, v3
    add-float/2addr v12, v4
  .line 213
    new-instance v4, Lcom/google/android/material/carousel/KeylineState$Builder;
    move/from16 v13, p3
    invoke-direct { v4, v3, v13 }, Lcom/google/android/material/carousel/KeylineState$Builder;-><init>(FI)V
  .line 215
    invoke-virtual { v4, v0, v2, v1 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addAnchorKeyline(FFF)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object v0
    const/4 v13, 1
    const/4 v2, 0
    move v1, v5
    move/from16 v4, p5
    move v5, v13
  .line 216
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeylineRange(FFFIZ)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object v0
    if-lez p7, :L0
    div-float v1, v6, v10
    add-float/2addr v1, v12
    add-float/2addr v12, v6
    const/4 v2, 0
  .line 226
    invoke-virtual { v0, v1, v9, v6, v2 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeyline(FFFZ)Lcom/google/android/material/carousel/KeylineState$Builder;
  :L0
  .line 229
    invoke-static { p1 }, Lcom/google/android/material/carousel/CarouselStrategyHelper;->getExtraSmallSize(Landroid/content/Context;)F
    move-result v1
    div-float/2addr v1, v10
    add-float/2addr v12, v1
  .line 230
    invoke-virtual { v0, v12, v8, v7 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addAnchorKeyline(FFF)Lcom/google/android/material/carousel/KeylineState$Builder;
  .line 231
    invoke-virtual { v0 }, Lcom/google/android/material/carousel/KeylineState$Builder;->build()Lcom/google/android/material/carousel/KeylineState;
    move-result-object v0
    return-object v0
.end method

.method getStrategyType()Lcom/google/android/material/carousel/CarouselStrategy$StrategyType;
  .registers 2
  .line 236
    sget-object v0, Lcom/google/android/material/carousel/CarouselStrategy$StrategyType;->UNCONTAINED:Lcom/google/android/material/carousel/CarouselStrategy$StrategyType;
    return-object v0
.end method

.method public onFirstChildMeasuredWithMargins(Lcom/google/android/material/carousel/Carousel;Landroid/view/View;)Lcom/google/android/material/carousel/KeylineState;
  .registers 13
  .line 53
    invoke-interface { p1 }, Lcom/google/android/material/carousel/Carousel;->isHorizontal()Z
    move-result v0
    if-eqz v0, :L0
    invoke-interface { p1 }, Lcom/google/android/material/carousel/Carousel;->getContainerWidth()I
    move-result v0
    goto :L1
  :L0
    invoke-interface { p1 }, Lcom/google/android/material/carousel/Carousel;->getContainerHeight()I
    move-result v0
  :L1
    move v4, v0
  .line 55
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 56
    iget v1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I
    iget v2, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I
    add-int/2addr v1, v2
    int-to-float v1, v1
  .line 57
    invoke-virtual { p2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    int-to-float v2, v2
  .line 59
    invoke-interface { p1 }, Lcom/google/android/material/carousel/Carousel;->isHorizontal()Z
    move-result v3
    if-eqz v3, :L2
  .line 60
    iget v1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I
    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->rightMargin:I
    add-int/2addr v1, v0
    int-to-float v0, v1
  .line 61
    invoke-virtual { p2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    int-to-float v2, v1
    move v3, v0
    goto :L3
  :L2
    move v3, v1
  :L3
    add-float v5, v2, v3
  .line 65
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/android/material/carousel/CarouselStrategyHelper;->getExtraSmallSize(Landroid/content/Context;)F
    move-result v0
    add-float/2addr v0, v3
  .line 66
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/google/android/material/carousel/CarouselStrategyHelper;->getExtraSmallSize(Landroid/content/Context;)F
    move-result v1
    add-float v9, v1, v3
    int-to-float v1, v4
    div-float v2, v1, v5
    float-to-double v6, v2
  .line 69
    invoke-static { v6, v7 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v6
    double-to-int v2, v6
    const/4 v6, 1
    invoke-static { v6, v2 }, Ljava/lang/Math;->max(II)I
    move-result v7
    int-to-float v2, v7
    mul-float/2addr v2, v5
    sub-float/2addr v1, v2
  .line 71
    invoke-interface { p1 }, Lcom/google/android/material/carousel/Carousel;->getCarouselAlignment()I
    move-result p1
    if-ne p1, v6, :L4
    const/high16 p1, 16384
    div-float v8, v1, p1
  .line 75
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/UncontainedCarouselStrategy;->getSmallItemSizeMin()F
    move-result p1
    add-float/2addr p1, v3
    const/high16 p2, 16448
    mul-float/2addr p2, v8
  .line 79
    invoke-static { p2, v5 }, Ljava/lang/Math;->min(FF)F
    move-result p2
  .line 82
    invoke-static { p2, p1 }, Ljava/lang/Math;->max(FF)F
    move-result v6
    move-object v1, p0
    move v2, v4
    move v4, v5
    move v5, v7
    move v7, v9
  .line 86
    invoke-direct/range { v1 .. v8 }, Lcom/google/android/material/carousel/UncontainedCarouselStrategy;->createCenterAlignedKeylineState(IFFIFFF)Lcom/google/android/material/carousel/KeylineState;
    move-result-object p1
    return-object p1
  :L4
    const/4 p1, 0
    cmpl-float p1, v1, p1
    if-lez p1, :L5
    move v8, v6
    goto :L6
  :L5
    const/4 p1, 0
    move v8, p1
  :L6
  .line 103
    invoke-direct { p0, v0, v5, v1 }, Lcom/google/android/material/carousel/UncontainedCarouselStrategy;->calculateMediumChildSize(FFF)F
    move-result p1
  .line 106
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    move-object v1, p0
    move v6, v7
    move v7, p1
  .line 105
    invoke-direct/range { v1 .. v9 }, Lcom/google/android/material/carousel/UncontainedCarouselStrategy;->createLeftAlignedKeylineState(Landroid/content/Context;FIFIFIF)Lcom/google/android/material/carousel/KeylineState;
    move-result-object p1
    return-object p1
.end method
