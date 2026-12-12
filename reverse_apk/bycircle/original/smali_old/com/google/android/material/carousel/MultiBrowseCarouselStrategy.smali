.class public final Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;
.super Lcom/google/android/material/carousel/CarouselStrategy;
.source "MultiBrowseCarouselStrategy.java"

.field private final static MEDIUM_COUNTS:[I

.field private final static SMALL_COUNTS:[I

.field private keylineCount:I

.method static constructor <clinit>()V
  .registers 2
    const/4 v0, 1
  .line 51
    filled-new-array { v0 }, [I
    move-result-object v1
    sput-object v1, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->SMALL_COUNTS:[I
    const/4 v1, 0
  .line 52
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->MEDIUM_COUNTS:[I
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 49
    invoke-direct { p0 }, Lcom/google/android/material/carousel/CarouselStrategy;-><init>()V
    const/4 v0, 0
  .line 56
    iput v0, p0, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->keylineCount:I
    return-void
.end method

.method ensureArrangementFitsItemCount(Lcom/google/android/material/carousel/Arrangement;I)Z
  .registers 6
  .line 174
    invoke-virtual { p1 }, Lcom/google/android/material/carousel/Arrangement;->getItemCount()I
    move-result v0
    sub-int/2addr v0, p2
    const/4 p2, 1
    if-lez v0, :L1
  .line 175
    iget v1, p1, Lcom/google/android/material/carousel/Arrangement;->smallCount:I
    if-gtz v1, :L0
    iget v1, p1, Lcom/google/android/material/carousel/Arrangement;->mediumCount:I
    if-le v1, p2, :L1
  :L0
    move v1, p2
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    if-lez v0, :L5
  .line 179
    iget v2, p1, Lcom/google/android/material/carousel/Arrangement;->smallCount:I
    if-lez v2, :L3
  .line 180
    iget v2, p1, Lcom/google/android/material/carousel/Arrangement;->smallCount:I
    sub-int/2addr v2, p2
    iput v2, p1, Lcom/google/android/material/carousel/Arrangement;->smallCount:I
    goto :L4
  :L3
  .line 181
    iget v2, p1, Lcom/google/android/material/carousel/Arrangement;->mediumCount:I
    if-le v2, p2, :L4
  .line 183
    iget v2, p1, Lcom/google/android/material/carousel/Arrangement;->mediumCount:I
    sub-int/2addr v2, p2
    iput v2, p1, Lcom/google/android/material/carousel/Arrangement;->mediumCount:I
  :L4
    add-int/lit8 v0, v0, -1
    goto :L2
  :L5
    return v1
.end method

.method public onFirstChildMeasuredWithMargins(Lcom/google/android/material/carousel/Carousel;Landroid/view/View;)Lcom/google/android/material/carousel/KeylineState;
  .registers 24
    move-object/from16 v0, p0
  .line 62
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->getContainerHeight()I
    move-result v1
  .line 63
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->isHorizontal()Z
    move-result v2
    if-eqz v2, :L0
  .line 64
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->getContainerWidth()I
    move-result v1
  :L0
  .line 67
    invoke-virtual/range { p2 .. p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 68
    iget v3, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I
    iget v4, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I
    add-int/2addr v3, v4
    int-to-float v3, v3
  .line 69
    invoke-virtual/range { p2 .. p2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    int-to-float v4, v4
  .line 71
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->isHorizontal()Z
    move-result v5
    if-eqz v5, :L1
  .line 72
    iget v3, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I
    iget v2, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->rightMargin:I
    add-int/2addr v3, v2
    int-to-float v3, v3
  .line 73
    invoke-virtual/range { p2 .. p2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    int-to-float v4, v2
  :L1
  .line 76
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->getSmallItemSizeMin()F
    move-result v2
    add-float/2addr v2, v3
  .line 77
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->getSmallItemSizeMax()F
    move-result v5
    add-float/2addr v5, v3
  .line 78
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v14
    add-float v5, v4, v3
    int-to-float v15, v1
  .line 80
    invoke-static { v5, v15 }, Ljava/lang/Math;->min(FF)F
    move-result v16
    const/high16 v5, 16448
    div-float/2addr v4, v5
    add-float/2addr v4, v3
    add-float v5, v2, v3
    add-float v6, v14, v3
  .line 86
    invoke-static { v4, v5, v6 }, Landroidx/core/math/MathUtils;->clamp(FFF)F
    move-result v4
    add-float v5, v16, v4
    const/high16 v6, 16384
    div-float v17, v5, v6
  .line 97
    sget-object v5, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->SMALL_COUNTS:[I
    mul-float v18, v2, v6
    cmpg-float v6, v15, v18
    const/4 v7, 0
    const/4 v13, 1
    if-gtz v6, :L2
  .line 102
    new-array v5, v13, [I
    aput v7, v5, v7
  :L2
  .line 105
    sget-object v6, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->MEDIUM_COUNTS:[I
  .line 106
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->getCarouselAlignment()I
    move-result v8
    if-ne v8, v13, :L3
  .line 107
    invoke-static { v5 }, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->doubleCounts([I)[I
    move-result-object v5
  .line 108
    invoke-static { v6 }, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->doubleCounts([I)[I
    move-result-object v6
  :L3
    move-object v9, v5
    move-object v11, v6
  .line 115
    invoke-static { v11 }, Lcom/google/android/material/carousel/CarouselStrategyHelper;->maxValue([I)I
    move-result v5
    int-to-float v5, v5
    mul-float v5, v5, v17
    sub-float v5, v15, v5
  .line 116
    invoke-static { v9 }, Lcom/google/android/material/carousel/CarouselStrategyHelper;->maxValue([I)I
    move-result v6
    int-to-float v6, v6
    mul-float/2addr v6, v14
    sub-float/2addr v5, v6
    div-float v5, v5, v16
    float-to-double v5, v5
  .line 117
    invoke-static { v5, v6 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v5
    const-wide/high16 v7, 16368
    invoke-static { v7, v8, v5, v6 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v5
    double-to-int v5, v5
    div-float v6, v15, v16
    float-to-double v6, v6
  .line 118
    invoke-static { v6, v7 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v6
    double-to-int v6, v6
    sub-int v5, v6, v5
    add-int/2addr v5, v13
  .line 119
    new-array v12, v5, [I
    const/4 v7, 0
  :L4
    if-ge v7, v5, :L5
    sub-int v8, v6, v7
  .line 121
    aput v8, v12, v7
    add-int/lit8 v7, v7, 1
    goto :L4
  :L5
    move v5, v15
    move v6, v4
    move v7, v2
    move v8, v14
    move/from16 v10, v17
    move-object/from16 v19, v12
    move/from16 v12, v16
    move/from16 v20, v1
    move v1, v13
    move-object/from16 v13, v19
  .line 124
    invoke-static/range { v5 .. v13 }, Lcom/google/android/material/carousel/Arrangement;->findLowestCostArrangement(FFFF[IF[IF[I)Lcom/google/android/material/carousel/Arrangement;
    move-result-object v5
  .line 135
    invoke-virtual { v5 }, Lcom/google/android/material/carousel/Arrangement;->getItemCount()I
    move-result v6
    iput v6, v0, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->keylineCount:I
  .line 138
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->getItemCount()I
    move-result v6
    invoke-virtual { v0, v5, v6 }, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->ensureArrangementFitsItemCount(Lcom/google/android/material/carousel/Arrangement;I)Z
    move-result v13
  .line 142
    iget v6, v5, Lcom/google/android/material/carousel/Arrangement;->mediumCount:I
    if-nez v6, :L6
    iget v6, v5, Lcom/google/android/material/carousel/Arrangement;->smallCount:I
    if-nez v6, :L6
    cmpl-float v6, v15, v18
    if-lez v6, :L6
  .line 145
    iput v1, v5, Lcom/google/android/material/carousel/Arrangement;->smallCount:I
    move v13, v1
  :L6
    if-eqz v13, :L7
  .line 152
    iget v1, v5, Lcom/google/android/material/carousel/Arrangement;->smallCount:I
    filled-new-array { v1 }, [I
    move-result-object v9
    iget v1, v5, Lcom/google/android/material/carousel/Arrangement;->mediumCount:I
    filled-new-array { v1 }, [I
    move-result-object v11
    iget v1, v5, Lcom/google/android/material/carousel/Arrangement;->largeCount:I
    filled-new-array { v1 }, [I
    move-result-object v13
    move v5, v15
    move v6, v4
    move v7, v2
    move v8, v14
    move/from16 v10, v17
    move/from16 v12, v16
  .line 153
    invoke-static/range { v5 .. v13 }, Lcom/google/android/material/carousel/Arrangement;->findLowestCostArrangement(FFFF[IF[IF[I)Lcom/google/android/material/carousel/Arrangement;
    move-result-object v5
  :L7
  .line 166
    invoke-virtual/range { p2 .. p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
  .line 170
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->getCarouselAlignment()I
    move-result v2
    move/from16 v4, v20
  .line 165
    invoke-static { v1, v3, v4, v5, v2 }, Lcom/google/android/material/carousel/CarouselStrategyHelper;->createKeylineState(Landroid/content/Context;FILcom/google/android/material/carousel/Arrangement;I)Lcom/google/android/material/carousel/KeylineState;
    move-result-object v1
    return-object v1
.end method

.method public shouldRefreshKeylineState(Lcom/google/android/material/carousel/Carousel;I)Z
  .registers 5
  .line 195
    iget v0, p0, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->keylineCount:I
    if-ge p2, v0, :L0
    invoke-interface { p1 }, Lcom/google/android/material/carousel/Carousel;->getItemCount()I
    move-result v0
    iget v1, p0, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->keylineCount:I
    if-ge v0, v1, :L1
  :L0
    iget v0, p0, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->keylineCount:I
    if-lt p2, v0, :L2
  .line 196
    invoke-interface { p1 }, Lcom/google/android/material/carousel/Carousel;->getItemCount()I
    move-result p1
    iget p2, p0, Lcom/google/android/material/carousel/MultiBrowseCarouselStrategy;->keylineCount:I
    if-ge p1, p2, :L2
  :L1
    const/4 p1, 1
    goto :L3
  :L2
    const/4 p1, 0
  :L3
    return p1
.end method
