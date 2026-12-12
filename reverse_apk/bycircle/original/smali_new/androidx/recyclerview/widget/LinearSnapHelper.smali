.class public Landroidx/recyclerview/widget/LinearSnapHelper;
.super Landroidx/recyclerview/widget/SnapHelper;
.source "LinearSnapHelper.java"

.field private final static INVALID_DISTANCE:F = 1.0F

.field private mHorizontalHelper:Landroidx/recyclerview/widget/OrientationHelper;

.field private mVerticalHelper:Landroidx/recyclerview/widget/OrientationHelper;

.method public constructor <init>()V
  .registers 1
  .line 33
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SnapHelper;-><init>()V
    return-void
.end method

.method private computeDistancePerChild(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;)F
  .registers 13
  .line 226
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildCount()I
    move-result v0
    const/high16 v1, 16256
    if-nez v0, :L0
    return v1
  :L0
    const/4 v2, 0
    const v3, 2147483647
    const/high16 v4, -32768
    const/4 v5, 0
    move v6, v5
    move v5, v4
    move v4, v3
    move-object v3, v2
  :L1
    if-ge v6, v0, :L5
  .line 232
    invoke-virtual { p1, v6 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v7
  .line 233
    invoke-virtual { p1, v7 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I
    move-result v8
    const/4 v9, -1
    if-ne v8, v9, :L2
    goto :L4
  :L2
    if-ge v8, v4, :L3
    move-object v2, v7
    move v4, v8
  :L3
    if-le v8, v5, :L4
    move-object v3, v7
    move v5, v8
  :L4
    add-int/lit8 v6, v6, 1
    goto :L1
  :L5
    if-eqz v2, :L8
    if-nez v3, :L6
    goto :L8
  :L6
  .line 249
    invoke-virtual { p2, v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result p1
  .line 250
    invoke-virtual { p2, v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v0
  .line 249
    invoke-static { p1, v0 }, Ljava/lang/Math;->min(II)I
    move-result p1
  .line 251
    invoke-virtual { p2, v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v0
  .line 252
    invoke-virtual { p2, v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result p2
  .line 251
    invoke-static { v0, p2 }, Ljava/lang/Math;->max(II)I
    move-result p2
    sub-int/2addr p2, p1
    if-nez p2, :L7
    return v1
  :L7
    int-to-float p1, p2
    mul-float/2addr p1, v1
    sub-int/2addr v5, v4
    add-int/lit8 v5, v5, 1
    int-to-float p2, v5
    div-float/2addr p1, p2
    return p1
  :L8
    return v1
.end method

.method private distanceToCenter(Landroid/view/View;Landroidx/recyclerview/widget/OrientationHelper;)I
  .registers 4
  .line 142
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v0
  .line 143
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result p1
    div-int/lit8 p1, p1, 2
    add-int/2addr v0, p1
  .line 144
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result p1
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result p2
    div-int/lit8 p2, p2, 2
    add-int/2addr p1, p2
    sub-int/2addr v0, p1
    return v0
.end method

.method private estimateNextPositionDiffForFling(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;II)I
  .registers 7
  .line 161
    invoke-virtual { p0, p3, p4 }, Landroidx/recyclerview/widget/LinearSnapHelper;->calculateScrollDistance(II)[I
    move-result-object p3
  .line 162
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/LinearSnapHelper;->computeDistancePerChild(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;)F
    move-result p1
    const/4 p2, 0
    cmpg-float p2, p1, p2
    const/4 p4, 0
    if-gtz p2, :L0
    return p4
  :L0
  .line 167
    aget p2, p3, p4
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    const/4 v0, 1
    aget v1, p3, v0
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    if-le p2, v1, :L1
    aget p2, p3, p4
    goto :L2
  :L1
    aget p2, p3, v0
  :L2
    int-to-float p2, p2
    div-float/2addr p2, p1
  .line 168
    invoke-static { p2 }, Ljava/lang/Math;->round(F)I
    move-result p1
    return p1
.end method

.method private findCenterView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;)Landroid/view/View;
  .registers 11
  .line 183
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 189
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
  .line 193
    invoke-virtual { p1, v4 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  .line 194
    invoke-virtual { p2, v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v6
  .line 195
    invoke-virtual { p2, v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v7
    div-int/lit8 v7, v7, 2
    add-int/2addr v6, v7
    sub-int/2addr v6, v2
  .line 196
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
  .line 271
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearSnapHelper;->mHorizontalHelper:Landroidx/recyclerview/widget/OrientationHelper;
    if-eqz v0, :L0
    iget-object v0, v0, Landroidx/recyclerview/widget/OrientationHelper;->mLayoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eq v0, p1, :L1
  :L0
  .line 272
    invoke-static { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->createHorizontalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object p1
    iput-object p1, p0, Landroidx/recyclerview/widget/LinearSnapHelper;->mHorizontalHelper:Landroidx/recyclerview/widget/OrientationHelper;
  :L1
  .line 274
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearSnapHelper;->mHorizontalHelper:Landroidx/recyclerview/widget/OrientationHelper;
    return-object p1
.end method

.method private getVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
  .registers 3
  .line 262
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearSnapHelper;->mVerticalHelper:Landroidx/recyclerview/widget/OrientationHelper;
    if-eqz v0, :L0
    iget-object v0, v0, Landroidx/recyclerview/widget/OrientationHelper;->mLayoutManager:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eq v0, p1, :L1
  :L0
  .line 263
    invoke-static { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->createVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object p1
    iput-object p1, p0, Landroidx/recyclerview/widget/LinearSnapHelper;->mVerticalHelper:Landroidx/recyclerview/widget/OrientationHelper;
  :L1
  .line 265
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearSnapHelper;->mVerticalHelper:Landroidx/recyclerview/widget/OrientationHelper;
    return-object p1
.end method

.method public calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I
  .registers 7
    const/4 v0, 2
  .line 46
    new-array v0, v0, [I
  .line 47
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L0
  .line 49
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearSnapHelper;->getHorizontalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v1
  .line 48
    invoke-direct { p0, p2, v1 }, Landroidx/recyclerview/widget/LinearSnapHelper;->distanceToCenter(Landroid/view/View;Landroidx/recyclerview/widget/OrientationHelper;)I
    move-result v1
    aput v1, v0, v2
    goto :L1
  :L0
  .line 51
    aput v2, v0, v2
  :L1
  .line 54
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v1
    const/4 v3, 1
    if-eqz v1, :L2
  .line 56
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearSnapHelper;->getVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object p1
  .line 55
    invoke-direct { p0, p2, p1 }, Landroidx/recyclerview/widget/LinearSnapHelper;->distanceToCenter(Landroid/view/View;Landroidx/recyclerview/widget/OrientationHelper;)I
    move-result p1
    aput p1, v0, v3
    return-object v0
  :L2
  .line 58
    aput v2, v0, v3
    return-object v0
.end method

.method public findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
  .registers 3
  .line 133
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v0
    if-eqz v0, :L0
  .line 134
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearSnapHelper;->getVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v0
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/LinearSnapHelper;->findCenterView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L0
  .line 135
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
    if-eqz v0, :L1
  .line 136
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearSnapHelper;->getHorizontalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v0
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/LinearSnapHelper;->findCenterView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method public findTargetSnapPosition(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)I
  .registers 12
  .line 66
    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
    const/4 v1, -1
    if-nez v0, :L0
    return v1
  :L0
  .line 70
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getItemCount()I
    move-result v0
    if-nez v0, :L1
    return v1
  :L1
  .line 75
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearSnapHelper;->findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
    move-result-object v2
    if-nez v2, :L2
    return v1
  :L2
  .line 80
    invoke-virtual { p1, v2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I
    move-result v2
    if-ne v2, v1, :L3
    return v1
  :L3
  .line 85
    move-object v3, p1
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
    add-int/lit8 v4, v0, -1
  .line 90
    invoke-interface { v3, v4 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;->computeScrollVectorForPosition(I)Landroid/graphics/PointF;
    move-result-object v3
    if-nez v3, :L4
    return v1
  :L4
  .line 97
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v5
    const/4 v6, 0
    const/4 v7, 0
    if-eqz v5, :L5
  .line 99
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearSnapHelper;->getHorizontalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v5
  .line 98
    invoke-direct { p0, p1, v5, p2, v7 }, Landroidx/recyclerview/widget/LinearSnapHelper;->estimateNextPositionDiffForFling(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;II)I
    move-result p2
  .line 100
    iget v5, v3, Landroid/graphics/PointF;->x:F
    cmpg-float v5, v5, v6
    if-gez v5, :L6
    neg-int p2, p2
    goto :L6
  :L5
    move p2, v7
  :L6
  .line 106
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v5
    if-eqz v5, :L7
  .line 108
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearSnapHelper;->getVerticalHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v5
  .line 107
    invoke-direct { p0, p1, v5, v7, p3 }, Landroidx/recyclerview/widget/LinearSnapHelper;->estimateNextPositionDiffForFling(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroidx/recyclerview/widget/OrientationHelper;II)I
    move-result p3
  .line 109
    iget v3, v3, Landroid/graphics/PointF;->y:F
    cmpg-float v3, v3, v6
    if-gez v3, :L8
    neg-int p3, p3
    goto :L8
  :L7
    move p3, v7
  :L8
  .line 116
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result p1
    if-eqz p1, :L9
    move p2, p3
  :L9
    if-nez p2, :L10
    return v1
  :L10
    add-int/2addr v2, p2
    if-gez v2, :L11
    goto :L12
  :L11
    move v7, v2
  :L12
    if-lt v7, v0, :L13
    return v4
  :L13
    return v7
.end method
