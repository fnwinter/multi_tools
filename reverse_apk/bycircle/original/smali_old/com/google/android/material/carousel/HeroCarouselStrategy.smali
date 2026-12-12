.class public Lcom/google/android/material/carousel/HeroCarouselStrategy;
.super Lcom/google/android/material/carousel/CarouselStrategy;
.source "HeroCarouselStrategy.java"

.field private final static MEDIUM_COUNTS:[I

.field private final static SMALL_COUNTS:[I

.field private keylineCount:I

.method static constructor <clinit>()V
  .registers 2
    const/4 v0, 1
  .line 48
    filled-new-array { v0 }, [I
    move-result-object v1
    sput-object v1, Lcom/google/android/material/carousel/HeroCarouselStrategy;->SMALL_COUNTS:[I
    const/4 v1, 0
  .line 49
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/carousel/HeroCarouselStrategy;->MEDIUM_COUNTS:[I
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 46
    invoke-direct { p0 }, Lcom/google/android/material/carousel/CarouselStrategy;-><init>()V
    const/4 v0, 0
  .line 53
    iput v0, p0, Lcom/google/android/material/carousel/HeroCarouselStrategy;->keylineCount:I
    return-void
.end method

.method public onFirstChildMeasuredWithMargins(Lcom/google/android/material/carousel/Carousel;Landroid/view/View;)Lcom/google/android/material/carousel/KeylineState;
  .registers 24
  .line 59
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->getContainerHeight()I
    move-result v0
  .line 60
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->isHorizontal()Z
    move-result v1
    if-eqz v1, :L0
  .line 61
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->getContainerWidth()I
    move-result v0
  :L0
  .line 64
    invoke-virtual/range { p2 .. p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 65
    iget v2, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I
    iget v3, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I
    add-int/2addr v2, v3
    int-to-float v2, v2
  .line 67
    invoke-virtual/range { p2 .. p2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    mul-int/lit8 v3, v3, 2
    int-to-float v3, v3
  .line 69
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->isHorizontal()Z
    move-result v4
    if-eqz v4, :L1
  .line 70
    iget v2, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I
    iget v1, v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->rightMargin:I
    add-int/2addr v2, v1
    int-to-float v2, v2
  .line 71
    invoke-virtual/range { p2 .. p2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    mul-int/lit8 v1, v1, 2
    int-to-float v3, v1
  :L1
  .line 74
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/carousel/HeroCarouselStrategy;->getSmallItemSizeMin()F
    move-result v1
    add-float/2addr v1, v2
  .line 75
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/carousel/HeroCarouselStrategy;->getSmallItemSizeMax()F
    move-result v4
    add-float/2addr v4, v2
  .line 77
    invoke-static { v4, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v13
    add-float v4, v3, v2
    int-to-float v14, v0
  .line 79
    invoke-static { v4, v14 }, Ljava/lang/Math;->min(FF)F
    move-result v15
    const/high16 v4, 16448
    div-float/2addr v3, v4
    add-float/2addr v3, v2
    add-float v4, v1, v2
    add-float v5, v13, v2
  .line 84
    invoke-static { v3, v4, v5 }, Landroidx/core/math/MathUtils;->clamp(FFF)F
    move-result v3
    add-float v4, v15, v3
    const/high16 v5, 16384
    div-float v16, v4, v5
  .line 90
    sget-object v4, Lcom/google/android/material/carousel/HeroCarouselStrategy;->SMALL_COUNTS:[I
    mul-float/2addr v5, v1
    cmpg-float v5, v14, v5
    const/16 v17, 0
    const/4 v6, 1
    if-gez v5, :L2
  .line 92
    new-array v5, v6, [I
    aput v17, v5, v17
    move-object/from16 v18, v5
    goto :L3
  :L2
    move-object/from16 v18, v4
  :L3
  .line 97
    invoke-static { v4 }, Lcom/google/android/material/carousel/CarouselStrategyHelper;->maxValue([I)I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v4, v13
    sub-float v4, v14, v4
    div-float/2addr v4, v15
    float-to-double v4, v4
  .line 98
    invoke-static { v4, v5 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v4
    const-wide/high16 v7, 16368
    invoke-static { v7, v8, v4, v5 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v4
    double-to-int v4, v4
    div-float v5, v14, v15
    float-to-double v7, v5
  .line 99
    invoke-static { v7, v8 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v7
    double-to-int v5, v7
    sub-int/2addr v5, v4
    add-int/2addr v5, v6
  .line 100
    new-array v12, v5, [I
    move/from16 v7, v17
  :L4
    if-ge v7, v5, :L5
    add-int v8, v4, v7
  .line 102
    aput v8, v12, v7
    add-int/lit8 v7, v7, 1
    goto :L4
  :L5
  .line 105
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->getCarouselAlignment()I
    move-result v4
    if-ne v4, v6, :L6
    move/from16 v19, v6
    goto :L7
  :L6
    move/from16 v19, v17
  :L7
    if-eqz v19, :L8
  .line 113
    invoke-static/range { v18 .. v18 }, Lcom/google/android/material/carousel/HeroCarouselStrategy;->doubleCounts([I)[I
    move-result-object v4
    move-object v8, v4
    goto :L9
  :L8
    move-object/from16 v8, v18
  :L9
    if-eqz v19, :L10
  .line 117
    sget-object v4, Lcom/google/android/material/carousel/HeroCarouselStrategy;->MEDIUM_COUNTS:[I
    invoke-static { v4 }, Lcom/google/android/material/carousel/HeroCarouselStrategy;->doubleCounts([I)[I
    move-result-object v4
    goto :L11
  :L10
  .line 118
    sget-object v4, Lcom/google/android/material/carousel/HeroCarouselStrategy;->MEDIUM_COUNTS:[I
  :L11
    move-object v10, v4
    move v4, v14
    move v5, v3
    move v6, v1
    move v7, v13
    move/from16 v9, v16
    move v11, v15
    move-object/from16 v20, v12
  .line 107
    invoke-static/range { v4 .. v12 }, Lcom/google/android/material/carousel/Arrangement;->findLowestCostArrangement(FFFF[IF[IF[I)Lcom/google/android/material/carousel/Arrangement;
    move-result-object v4
  .line 122
    invoke-virtual { v4 }, Lcom/google/android/material/carousel/Arrangement;->getItemCount()I
    move-result v5
    move-object/from16 v12, p0
    iput v5, v12, Lcom/google/android/material/carousel/HeroCarouselStrategy;->keylineCount:I
  .line 125
    invoke-virtual { v4 }, Lcom/google/android/material/carousel/Arrangement;->getItemCount()I
    move-result v5
    invoke-interface/range { p1 .. p1 }, Lcom/google/android/material/carousel/Carousel;->getItemCount()I
    move-result v6
    if-le v5, v6, :L12
  .line 127
    sget-object v10, Lcom/google/android/material/carousel/HeroCarouselStrategy;->MEDIUM_COUNTS:[I
    move v4, v14
    move v5, v3
    move v6, v1
    move v7, v13
    move-object/from16 v8, v18
    move/from16 v9, v16
    move v11, v15
    move-object/from16 v12, v20
  .line 128
    invoke-static/range { v4 .. v12 }, Lcom/google/android/material/carousel/Arrangement;->findLowestCostArrangement(FFFF[IF[IF[I)Lcom/google/android/material/carousel/Arrangement;
    move-result-object v4
    move/from16 v1, v17
    goto :L13
  :L12
    move/from16 v1, v19
  :L13
  .line 141
    invoke-virtual/range { p2 .. p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v3
  .line 140
    invoke-static { v3, v2, v0, v4, v1 }, Lcom/google/android/material/carousel/CarouselStrategyHelper;->createKeylineState(Landroid/content/Context;FILcom/google/android/material/carousel/Arrangement;I)Lcom/google/android/material/carousel/KeylineState;
    move-result-object v0
    return-object v0
.end method

.method public shouldRefreshKeylineState(Lcom/google/android/material/carousel/Carousel;I)Z
  .registers 6
  .line 152
    invoke-interface { p1 }, Lcom/google/android/material/carousel/Carousel;->getCarouselAlignment()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L1
    iget v0, p0, Lcom/google/android/material/carousel/HeroCarouselStrategy;->keylineCount:I
    if-ge p2, v0, :L0
  .line 153
    invoke-interface { p1 }, Lcom/google/android/material/carousel/Carousel;->getItemCount()I
    move-result v0
    iget v2, p0, Lcom/google/android/material/carousel/HeroCarouselStrategy;->keylineCount:I
    if-ge v0, v2, :L2
  :L0
    iget v0, p0, Lcom/google/android/material/carousel/HeroCarouselStrategy;->keylineCount:I
    if-lt p2, v0, :L1
  .line 154
    invoke-interface { p1 }, Lcom/google/android/material/carousel/Carousel;->getItemCount()I
    move-result p1
    iget p2, p0, Lcom/google/android/material/carousel/HeroCarouselStrategy;->keylineCount:I
    if-ge p1, p2, :L1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    return v1
.end method
