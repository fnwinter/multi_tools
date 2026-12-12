.class public Landroidx/recyclerview/widget/PagerSnapHelper;
.super Landroidx/recyclerview/widget/SnapHelper;
.source "PagerSnapHelper.java"

.field private final static MAX_SCROLL_ON_FLING_DURATION:I = 100

.field private mHorizontalHelper:Landroidx/recyclerview/widget/OrientationHelper;

.field private mVerticalHelper:Landroidx/recyclerview/widget/OrientationHelper;

.method public constructor <init>()V
  .registers 1
  .line 39
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SnapHelper;-><init>()V
    return-void
.end method

.method private distanceToCenter(Landroid/view/View;Landroidx/recyclerview/widget/OrientationHelper;)I
  .registers 4
  .line 204
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v0
  .line 205
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result p1
    div-int/lit8 p1, p1, 2
    add-int/2addr v0, p1
  .line 206
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result p1
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result p2
    div-int/lit8 p2, p2, 2
    add-int/2addr p1, p2
    sub-int/2addr v0, p1
    return v0
.end method

.method private findCenterView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;)Landroid/view/View;
  .registers 11
  .line 222
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 228
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v2
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result v3
    div-int/lit8 v3, v3, 2
    add-int/2addr v2, v3
    const v3, 2147483647
    const/4 v4, 0
  :L1
    if-ge v4, v0, :L3
  .line 232
    invoke-virtual { p1, v4 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  .line 233
    invoke-virtual { p2, v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v6
  .line 234
    invoke-virtual { p2, v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v7
    div-int/lit8 v7, v7, 2
    add-int/2addr v6, v7
    sub-int/2addr v6, v2
  .line 235
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v6
    if-ge v6, v3, :L2
    move-object v1, v5
    move v3, v6
  :L2
    add-int/lit8 v4, v4, 1
    goto :L1
  :L3
    return-object v1
.end method

.method private getHorizontalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
  .registers 3
  .line 268
    iget-object v0, p0, Landroidx/recyclerview/widget/PagerSnapHelper;->mHorizontalHelper:Landroidx/recyclerview/widget/OrientationHelper;
    if-eqz v0, :L0
    iget-object v0, v0, Landroidx/recyclerview/widget/OrientationHelper;->mLayoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eq v0, p1, :L1
  :L0
  .line 269
    invoke-static { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->createHorizontalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object p1
    iput-object p1, p0, Landroidx/recyclerview/widget/PagerSnapHelper;->mHorizontalHelper:Landroidx/recyclerview/widget/OrientationHelper;
  :L1
  .line 271
    iget-object p1, p0, Landroidx/recyclerview/widget/PagerSnapHelper;->mHorizontalHelper:Landroidx/recyclerview/widget/OrientationHelper;
    return-object p1
.end method

.method private getOrientationHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
  .registers 3
  .line 248
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v0
    if-eqz v0, :L0
  .line 249
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->getVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object p1
    return-object p1
  :L0
  .line 250
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
    if-eqz v0, :L1
  .line 251
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->getHorizontalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object p1
    return-object p1
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method private getVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
  .registers 3
  .line 259
    iget-object v0, p0, Landroidx/recyclerview/widget/PagerSnapHelper;->mVerticalHelper:Landroidx/recyclerview/widget/OrientationHelper;
    if-eqz v0, :L0
    iget-object v0, v0, Landroidx/recyclerview/widget/OrientationHelper;->mLayoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eq v0, p1, :L1
  :L0
  .line 260
    invoke-static { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->createVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object p1
    iput-object p1, p0, Landroidx/recyclerview/widget/PagerSnapHelper;->mVerticalHelper:Landroidx/recyclerview/widget/OrientationHelper;
  :L1
  .line 262
    iget-object p1, p0, Landroidx/recyclerview/widget/PagerSnapHelper;->mVerticalHelper:Landroidx/recyclerview/widget/OrientationHelper;
    return-object p1
.end method

.method private isForwardFling(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)Z
  .registers 6
  .line 150
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result p1
    const/4 v0, 1
    const/4 v1, 0
    if-eqz p1, :L1
    if-lez p2, :L0
    return v0
  :L0
    return v1
  :L1
    if-lez p3, :L2
    return v0
  :L2
    return v1
.end method

.method private isReverseLayout(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Z
  .registers 6
  .line 158
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getItemCount()I
    move-result v0
  .line 159
    instance-of v1, p1, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
    const/4 v2, 0
    if-eqz v1, :L2
  .line 160
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
    const/4 v1, 1
    sub-int/2addr v0, v1
  .line 162
    invoke-interface { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;->computeScrollVectorForPosition(I)Landroid/graphics/PointF;
    move-result-object p1
    if-eqz p1, :L2
  .line 164
    iget v0, p1, Landroid/graphics/PointF;->x:F
    const/4 v3, 0
    cmpg-float v0, v0, v3
    if-ltz v0, :L1
    iget p1, p1, Landroid/graphics/PointF;->y:F
    cmpg-float p1, p1, v3
    if-gez p1, :L0
    goto :L1
  :L0
    return v2
  :L1
    return v1
  :L2
    return v2
.end method

.method public calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I
  .registers 7
    const/4 v0, 2
  .line 52
    new-array v0, v0, [I
  .line 53
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L0
  .line 55
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->getHorizontalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v1
  .line 54
    invoke-direct { p0, p2, v1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->distanceToCenter(Landroid/view/View;Landroidx/recyclerview/widget/OrientationHelper;)I
    move-result v1
    aput v1, v0, v2
    goto :L1
  :L0
  .line 57
    aput v2, v0, v2
  :L1
  .line 60
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v1
    const/4 v3, 1
    if-eqz v1, :L2
  .line 62
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->getVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object p1
  .line 61
    invoke-direct { p0, p2, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->distanceToCenter(Landroid/view/View;Landroidx/recyclerview/widget/OrientationHelper;)I
    move-result p1
    aput p1, v0, v3
    return-object v0
  :L2
  .line 64
    aput v2, v0, v3
    return-object v0
.end method

.method protected createScroller(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;
  .registers 3
  .line 174
    instance-of p1, p1, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 177
    new-instance p1, Landroidx/recyclerview/widget/PagerSnapHelper$1;
    iget-object v0, p0, Landroidx/recyclerview/widget/PagerSnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p1, p0, v0 }, Landroidx/recyclerview/widget/PagerSnapHelper$1;-><init>(Landroidx/recyclerview/widget/PagerSnapHelper;Landroid/content/Context;)V
    return-object p1
.end method

.method public findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
  .registers 3
  .line 73
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v0
    if-eqz v0, :L0
  .line 74
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->getVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v0
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/PagerSnapHelper;->findCenterView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L0
  .line 75
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
    if-eqz v0, :L1
  .line 76
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->getHorizontalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v0
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/PagerSnapHelper;->findCenterView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method public findTargetSnapPosition(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)I
  .registers 15
  .line 85
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getItemCount()I
    move-result v0
    const/4 v1, -1
    if-nez v0, :L0
    return v1
  :L0
  .line 90
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->getOrientationHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v2
    if-nez v2, :L1
    return v1
  :L1
  .line 102
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildCount()I
    move-result v3
    const/4 v4, 0
    const/high16 v5, -32768
    const v6, 2147483647
    const/4 v7, 0
    move v8, v7
    move v7, v6
    move v6, v5
    move-object v5, v4
  :L2
    if-ge v8, v3, :L6
  .line 104
    invoke-virtual { p1, v8 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v9
    if-nez v9, :L3
    goto :L5
  :L3
  .line 108
    invoke-direct { p0, v9, v2 }, Landroidx/recyclerview/widget/PagerSnapHelper;->distanceToCenter(Landroid/view/View;Landroidx/recyclerview/widget/OrientationHelper;)I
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
  .line 123
    invoke-direct { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/PagerSnapHelper;->isForwardFling(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)Z
    move-result p2
    if-eqz p2, :L7
    if-eqz v4, :L7
  .line 125
    invoke-virtual { p1, v4 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I
    move-result p1
    return p1
  :L7
    if-nez p2, :L8
    if-eqz v5, :L8
  .line 127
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
  .line 138
    invoke-virtual { p1, v4 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I
    move-result p3
  .line 140
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/PagerSnapHelper;->isReverseLayout(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Z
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
