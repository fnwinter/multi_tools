.class public Lcom/google/android/material/carousel/CarouselSnapHelper;
.super Landroidx/recyclerview/widget/SnapHelper;
.source "CarouselSnapHelper.java"

.field private final static HORIZONTAL_SNAP_SPEED:F = 100.0F

.field private final static VERTICAL_SNAP_SPEED:F = 50.0F

.field private final disableFling:Z

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.method public constructor <init>()V
  .registers 2
    const/4 v0, 1
  .line 45
    invoke-direct { p0, v0 }, Lcom/google/android/material/carousel/CarouselSnapHelper;-><init>(Z)V
    return-void
.end method

.method public constructor <init>(Z)V
  .registers 2
  .line 48
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SnapHelper;-><init>()V
  .line 49
    iput-boolean p1, p0, Lcom/google/android/material/carousel/CarouselSnapHelper;->disableFling:Z
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/carousel/CarouselSnapHelper;)Landroidx/recyclerview/widget/RecyclerView;
  .registers 1
  .line 35
    iget-object p0, p0, Lcom/google/android/material/carousel/CarouselSnapHelper;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    return-object p0
.end method

.method static synthetic access$100(Lcom/google/android/material/carousel/CarouselSnapHelper;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;Z)[I
  .registers 4
  .line 35
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/android/material/carousel/CarouselSnapHelper;->calculateDistanceToSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;Z)[I
    move-result-object p0
    return-object p0
.end method

.method private calculateDistanceToSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;Z)[I
  .registers 6
  .line 69
    instance-of v0, p1, Lcom/google/android/material/carousel/CarouselLayoutManager;
    const/4 v1, 0
    if-nez v0, :L0
  .line 70
    filled-new-array { v1, v1 }, [I
    move-result-object p1
    return-object p1
  :L0
  .line 73
    move-object v0, p1
    check-cast v0, Lcom/google/android/material/carousel/CarouselLayoutManager;
  .line 74
    invoke-direct { p0, p2, v0, p3 }, Lcom/google/android/material/carousel/CarouselSnapHelper;->distanceToFirstFocalKeyline(Landroid/view/View;Lcom/google/android/material/carousel/CarouselLayoutManager;Z)I
    move-result p2
  .line 75
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result p3
    if-eqz p3, :L1
  .line 76
    filled-new-array { p2, v1 }, [I
    move-result-object p1
    return-object p1
  :L1
  .line 79
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result p1
    if-eqz p1, :L2
  .line 80
    filled-new-array { v1, p2 }, [I
    move-result-object p1
    return-object p1
  :L2
  .line 82
    filled-new-array { v1, v1 }, [I
    move-result-object p1
    return-object p1
.end method

.method private distanceToFirstFocalKeyline(Landroid/view/View;Lcom/google/android/material/carousel/CarouselLayoutManager;Z)I
  .registers 4
  .line 88
    invoke-virtual { p2, p1 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->getPosition(Landroid/view/View;)I
    move-result p1
  .line 87
    invoke-virtual { p2, p1, p3 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->getOffsetToScrollToPositionForSnap(IZ)I
    move-result p1
    return p1
.end method

.method private findViewNearestFirstKeyline(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
  .registers 10
  .line 106
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L3
  .line 107
    instance-of v2, p1, Lcom/google/android/material/carousel/CarouselLayoutManager;
    if-nez v2, :L0
    goto :L3
  :L0
  .line 113
    move-object v2, p1
    check-cast v2, Lcom/google/android/material/carousel/CarouselLayoutManager;
    const/4 v3, 0
    const v4, 2147483647
    move v5, v3
  :L1
    if-ge v5, v0, :L3
  .line 115
    invoke-virtual { p1, v5 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v6
  .line 116
    invoke-virtual { p1, v6 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I
    move-result v7
  .line 118
    invoke-virtual { v2, v7, v3 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->getOffsetToScrollToPositionForSnap(IZ)I
    move-result v7
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v7
    if-ge v7, v4, :L2
    move-object v1, v6
    move v4, v7
  :L2
    add-int/lit8 v5, v5, 1
    goto :L1
  :L3
    return-object v1
.end method

.method private isForwardFling(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)Z
  .registers 6
  .line 197
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result p1
    const/4 v0, 1
    const/4 v1, 0
    if-eqz p1, :L2
    if-lez p2, :L0
    goto :L1
  :L0
    move v0, v1
  :L1
    return v0
  :L2
    if-lez p3, :L3
    goto :L4
  :L3
    move v0, v1
  :L4
    return v0
.end method

.method private isReverseLayout(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Z
  .registers 6
  .line 208
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getItemCount()I
    move-result v0
  .line 209
    instance-of v1, p1, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
    const/4 v2, 0
    if-eqz v1, :L1
  .line 210
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
    const/4 v1, 1
    sub-int/2addr v0, v1
  .line 212
    invoke-interface { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;->computeScrollVectorForPosition(I)Landroid/graphics/PointF;
    move-result-object p1
    if-eqz p1, :L1
  .line 214
    iget v0, p1, Landroid/graphics/PointF;->x:F
    const/4 v3, 0
    cmpg-float v0, v0, v3
    if-ltz v0, :L0
    iget p1, p1, Landroid/graphics/PointF;->y:F
    cmpg-float p1, p1, v3
    if-gez p1, :L1
  :L0
    move v2, v1
  :L1
    return v2
.end method

.method public attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 2
  .line 54
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/SnapHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 55
    iput-object p1, p0, Lcom/google/android/material/carousel/CarouselSnapHelper;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I
  .registers 4
    const/4 v0, 0
  .line 62
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/carousel/CarouselSnapHelper;->calculateDistanceToSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;Z)[I
    move-result-object p1
    return-object p1
.end method

.method protected createScroller(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;
  .registers 4
  .line 231
    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
    if-eqz v0, :L0
  .line 232
    new-instance v0, Lcom/google/android/material/carousel/CarouselSnapHelper$1;
    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselSnapHelper;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, p0, v1, p1 }, Lcom/google/android/material/carousel/CarouselSnapHelper$1;-><init>(Lcom/google/android/material/carousel/CarouselSnapHelper;Landroid/content/Context;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
  .registers 2
  .line 94
    invoke-direct { p0, p1 }, Lcom/google/android/material/carousel/CarouselSnapHelper;->findViewNearestFirstKeyline(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method public findTargetSnapPosition(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)I
  .registers 15
  .line 131
    iget-boolean v0, p0, Lcom/google/android/material/carousel/CarouselSnapHelper;->disableFling:Z
    const/4 v1, -1
    if-nez v0, :L0
    return v1
  :L0
  .line 135
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getItemCount()I
    move-result v0
    if-nez v0, :L1
    return v1
  :L1
  .line 148
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildCount()I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
    const/high16 v5, -32768
    const v6, 2147483647
    move v8, v3
    move v7, v6
    move v6, v5
    move-object v5, v4
  :L2
    if-ge v8, v2, :L6
  .line 150
    invoke-virtual { p1, v8 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v9
    if-nez v9, :L3
    goto :L5
  :L3
  .line 154
    move-object v10, p1
    check-cast v10, Lcom/google/android/material/carousel/CarouselLayoutManager;
  .line 155
    invoke-direct { p0, v9, v10, v3 }, Lcom/google/android/material/carousel/CarouselSnapHelper;->distanceToFirstFocalKeyline(Landroid/view/View;Lcom/google/android/material/carousel/CarouselLayoutManager;Z)I
    move-result v10
    if-gtz v10, :L4
    if-le v10, v6, :L4
    move-object v5, v9
    move v6, v10
  :L4
    if-ltz v10, :L5
    if-ge v10, v7, :L5
    move-object v4, v9
    move v7, v10
  :L5
    add-int/lit8 v8, v8, 1
    goto :L2
  :L6
  .line 171
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/android/material/carousel/CarouselSnapHelper;->isForwardFling(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)Z
    move-result p2
    if-eqz p2, :L7
    if-eqz v4, :L7
  .line 173
    invoke-virtual { p1, v4 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I
    move-result p1
    return p1
  :L7
    if-nez p2, :L8
    if-eqz v5, :L8
  .line 175
    invoke-virtual { p1, v5 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I
    move-result p1
    return p1
  :L8
    if-eqz p2, :L9
    move-object v4, v5
  :L9
    if-nez v4, :L10
    return v1
  :L10
  .line 185
    invoke-virtual { p1, v4 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I
    move-result p3
  .line 187
    invoke-direct { p0, p1 }, Lcom/google/android/material/carousel/CarouselSnapHelper;->isReverseLayout(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Z
    move-result p1
    if-ne p1, p2, :L11
    move p1, v1
    goto :L12
  :L11
    const/4 p1, 1
  :L12
    add-int/2addr p3, p1
    if-ltz p3, :L14
    if-lt p3, v0, :L13
    goto :L14
  :L13
    return p3
  :L14
    return v1
.end method
