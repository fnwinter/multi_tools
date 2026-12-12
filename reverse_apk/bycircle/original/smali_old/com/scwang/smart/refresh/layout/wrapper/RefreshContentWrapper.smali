.class public Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;
.super Ljava/lang/Object;
.implements Lcom/scwang/smart/refresh/layout/api/RefreshContent;
.implements Lcom/scwang/smart/refresh/layout/listener/CoordinatorLayoutListener;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "RefreshContentWrapper.java"

.field protected mBoundaryAdapter:Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;

.field protected mContentView:Landroid/view/View;

.field protected mEnableLoadMore:Z

.field protected mEnableRefresh:Z

.field protected mFixedFooter:Landroid/view/View;

.field protected mFixedHeader:Landroid/view/View;

.field protected mLastSpinner:I

.field protected mOriginalContentView:Landroid/view/View;

.field protected mScrollableView:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;)V
  .registers 3
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 48
    iput v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mLastSpinner:I
    const/4 v0, 1
  .line 49
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mEnableRefresh:Z
  .line 50
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mEnableLoadMore:Z
  .line 51
    new-instance v0, Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
    invoke-direct { v0 }, Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;-><init>()V
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mBoundaryAdapter:Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
  .line 54
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mScrollableView:Landroid/view/View;
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mOriginalContentView:Landroid/view/View;
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    return-void
.end method

.method public canLoadMore()Z
  .registers 3
  .line 183
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mEnableLoadMore:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mBoundaryAdapter:Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;->canLoadMore(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public canRefresh()Z
  .registers 3
  .line 178
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mEnableRefresh:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mBoundaryAdapter:Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;->canRefresh(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method protected findScrollableView(Landroid/view/View;Lcom/scwang/smart/refresh/layout/api/RefreshKernel;)V
  .registers 6
  .line 60
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->isInEditMode()Z
    move-result v0
    const/4 v1, 0
  :L0
    if-eqz v1, :L1
  .line 61
    instance-of v2, v1, Landroidx/core/view/NestedScrollingParent;
    if-eqz v2, :L4
    instance-of v2, v1, Landroidx/core/view/NestedScrollingChild;
    if-nez v2, :L4
  :L1
    if-nez v1, :L2
    const/4 v2, 1
    goto :L3
  :L2
    const/4 v2, 0
  :L3
  .line 63
    invoke-virtual { p0, p1, v2 }, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->findScrollableViewInternal(Landroid/view/View;Z)Landroid/view/View;
    move-result-object p1
    if-ne p1, v1, :L6
  :L4
    if-eqz v1, :L5
  .line 73
    iput-object v1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mScrollableView:Landroid/view/View;
  :L5
    return-void
  :L6
    if-nez v0, :L7
  .line 68
    invoke-static { p1, p2, p0 }, Lcom/scwang/smart/refresh/layout/util/DesignUtil;->checkCoordinatorLayout(Landroid/view/View;Lcom/scwang/smart/refresh/layout/api/RefreshKernel;Lcom/scwang/smart/refresh/layout/listener/CoordinatorLayoutListener;)V
  :L7
    move-object v1, p1
    goto :L0
.end method

.method protected findScrollableViewByPoint(Landroid/view/View;Landroid/graphics/PointF;Landroid/view/View;)Landroid/view/View;
  .registers 9
  .line 106
    instance-of v0, p1, Landroid/view/ViewGroup;
    if-eqz v0, :L4
    if-eqz p2, :L4
  .line 107
    check-cast p1, Landroid/view/ViewGroup;
  .line 108
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
  .line 109
    new-instance v1, Landroid/graphics/PointF;
    invoke-direct { v1 }, Landroid/graphics/PointF;-><init>()V
  :L0
    if-lez v0, :L4
    add-int/lit8 v2, v0, -1
  .line 111
    invoke-virtual { p1, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 112
    iget v3, p2, Landroid/graphics/PointF;->x:F
    iget v4, p2, Landroid/graphics/PointF;->y:F
    invoke-static { p1, v2, v3, v4, v1 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->isTransformedTouchPointInView(Landroid/view/View;Landroid/view/View;FFLandroid/graphics/PointF;)Z
    move-result v3
    if-eqz v3, :L3
  .line 113
    instance-of p1, v2, Landroidx/viewpager/widget/ViewPager;
    if-nez p1, :L1
    invoke-static { v2 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->isContentView(Landroid/view/View;)Z
    move-result p1
    if-nez p1, :L2
  :L1
  .line 114
    iget p1, v1, Landroid/graphics/PointF;->x:F
    iget v0, v1, Landroid/graphics/PointF;->y:F
    invoke-virtual { p2, p1, v0 }, Landroid/graphics/PointF;->offset(FF)V
  .line 115
    invoke-virtual { p0, v2, p2, p3 }, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->findScrollableViewByPoint(Landroid/view/View;Landroid/graphics/PointF;Landroid/view/View;)Landroid/view/View;
    move-result-object v2
  .line 116
    iget p1, v1, Landroid/graphics/PointF;->x:F
    neg-float p1, p1
    iget p3, v1, Landroid/graphics/PointF;->y:F
    neg-float p3, p3
    invoke-virtual { p2, p1, p3 }, Landroid/graphics/PointF;->offset(FF)V
  :L2
    return-object v2
  :L3
    add-int/lit8 v0, v0, -1
    goto :L0
  :L4
    return-object p3
.end method

.method protected findScrollableViewInternal(Landroid/view/View;Z)Landroid/view/View;
  .registers 9
  .line 85
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
  .line 87
    move-object v1, v0
    check-cast v1, Ljava/util/List;
  .line 88
    invoke-interface { v1, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v2, 0
  :L0
  .line 89
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v3
    if-lez v3, :L4
    if-nez v2, :L4
  .line 90
    invoke-interface { v0 }, Ljava/util/Queue;->poll()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/view/View;
    if-eqz v3, :L0
    if-nez p2, :L1
    if-eq v3, p1, :L2
  :L1
  .line 92
    invoke-static { v3 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->isContentView(Landroid/view/View;)Z
    move-result v4
    if-eqz v4, :L2
    move-object v2, v3
    goto :L0
  :L2
  .line 94
    instance-of v4, v3, Landroid/view/ViewGroup;
    if-eqz v4, :L0
  .line 95
    check-cast v3, Landroid/view/ViewGroup;
    const/4 v4, 0
  :L3
  .line 96
    invoke-virtual { v3 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v5
    if-ge v4, v5, :L0
  .line 97
    invoke-virtual { v3, v4 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    invoke-interface { v1, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v4, v4, 1
    goto :L3
  :L4
    if-nez v2, :L5
    goto :L6
  :L5
    move-object p1, v2
  :L6
    return-object p1
.end method

.method public getScrollableView()Landroid/view/View;
  .registers 2
  .line 135
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mScrollableView:Landroid/view/View;
    return-object v0
.end method

.method public getView()Landroid/view/View;
  .registers 2
  .line 129
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    return-object v0
.end method

.method public moveSpinner(III)V
  .registers 9
    const/4 v0, 1
    const/4 v1, 0
    const/4 v2, 0
    const/4 v3, -1
    if-eq p2, v3, :L1
  .line 142
    iget-object v4, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mOriginalContentView:Landroid/view/View;
    invoke-virtual { v4, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    if-eqz p2, :L1
    if-lez p1, :L0
    int-to-float v4, p1
  .line 146
    invoke-virtual { p2, v4 }, Landroid/view/View;->setTranslationY(F)V
    move p2, v0
    goto :L2
  :L0
  .line 147
    invoke-virtual { p2 }, Landroid/view/View;->getTranslationY()F
    move-result v4
    cmpl-float v4, v4, v1
    if-lez v4, :L1
  .line 148
    invoke-virtual { p2, v1 }, Landroid/view/View;->setTranslationY(F)V
  :L1
    move p2, v2
  :L2
    if-eq p3, v3, :L4
  .line 153
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mOriginalContentView:Landroid/view/View;
    invoke-virtual { v3, p3 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p3
    if-eqz p3, :L4
    if-gez p1, :L3
    int-to-float p2, p1
  .line 157
    invoke-virtual { p3, p2 }, Landroid/view/View;->setTranslationY(F)V
    goto :L5
  :L3
  .line 158
    invoke-virtual { p3 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    cmpg-float v0, v0, v1
    if-gez v0, :L4
  .line 159
    invoke-virtual { p3, v1 }, Landroid/view/View;->setTranslationY(F)V
  :L4
    move v0, p2
  :L5
    if-nez v0, :L6
  .line 164
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mOriginalContentView:Landroid/view/View;
    int-to-float p3, p1
    invoke-virtual { p2, p3 }, Landroid/view/View;->setTranslationY(F)V
    goto :L7
  :L6
  .line 166
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mOriginalContentView:Landroid/view/View;
    invoke-virtual { p2, v1 }, Landroid/view/View;->setTranslationY(F)V
  :L7
  .line 168
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mFixedHeader:Landroid/view/View;
    if-eqz p2, :L8
  .line 169
    invoke-static { v2, p1 }, Ljava/lang/Math;->max(II)I
    move-result p3
    int-to-float p3, p3
    invoke-virtual { p2, p3 }, Landroid/view/View;->setTranslationY(F)V
  :L8
  .line 171
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mFixedFooter:Landroid/view/View;
    if-eqz p2, :L9
  .line 172
    invoke-static { v2, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    int-to-float p1, p1
    invoke-virtual { p2, p1 }, Landroid/view/View;->setTranslationY(F)V
  :L9
    return-void
.end method

.method public onActionDown(Landroid/view/MotionEvent;)V
  .registers 4
  .line 188
    new-instance v0, Landroid/graphics/PointF;
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    invoke-direct { v0, v1, p1 }, Landroid/graphics/PointF;-><init>(FF)V
  .line 189
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p1
    neg-int p1, p1
    int-to-float p1, p1
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v1
    neg-int v1, v1
    int-to-float v1, v1
    invoke-virtual { v0, p1, v1 }, Landroid/graphics/PointF;->offset(FF)V
  .line 190
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mScrollableView:Landroid/view/View;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    if-eq p1, v1, :L0
  .line 192
    invoke-virtual { p0, v1, v0, p1 }, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->findScrollableViewByPoint(Landroid/view/View;Landroid/graphics/PointF;Landroid/view/View;)Landroid/view/View;
    move-result-object p1
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mScrollableView:Landroid/view/View;
  :L0
  .line 194
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mScrollableView:Landroid/view/View;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    if-ne p1, v1, :L1
  .line 197
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mBoundaryAdapter:Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
    const/4 v0, 0
    iput-object v0, p1, Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;->mActionEvent:Landroid/graphics/PointF;
    goto :L2
  :L1
  .line 199
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mBoundaryAdapter:Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
    iput-object v0, p1, Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;->mActionEvent:Landroid/graphics/PointF;
  :L2
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .catchall { :L0 .. :L2 } :L3
  .registers 5
  .line 270
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L0
  .line 272
    iget v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mLastSpinner:I
    sub-int v0, p1, v0
    int-to-float v0, v0
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mScrollableView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getScaleY()F
    move-result v1
    mul-float/2addr v0, v1
  .line 273
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mScrollableView:Landroid/view/View;
    instance-of v2, v1, Landroid/widget/AbsListView;
    if-eqz v2, :L1
  .line 274
    check-cast v1, Landroid/widget/AbsListView;
    float-to-int v0, v0
    invoke-static { v1, v0 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->scrollListBy(Landroid/widget/AbsListView;I)V
    goto :L4
  :L1
    const/4 v2, 0
    float-to-int v0, v0
  .line 276
    invoke-virtual { v1, v2, v0 }, Landroid/view/View;->scrollBy(II)V
  :L2
    goto :L4
  :L3
    move-exception v0
  .line 280
    invoke-virtual { v0 }, Ljava/lang/Throwable;->printStackTrace()V
  :L4
  .line 282
    iput p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mLastSpinner:I
    return-void
.end method

.method public onCoordinatorUpdate(ZZ)V
  .registers 3
  .line 79
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mEnableRefresh:Z
  .line 80
    iput-boolean p2, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mEnableLoadMore:Z
    return-void
.end method

.method public scrollContentWhenFinished(I)Landroid/animation/ValueAnimator$AnimatorUpdateListener;
  .registers 4
  .line 259
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mScrollableView:Landroid/view/View;
    if-eqz v0, :L2
    if-eqz p1, :L2
    if-gez p1, :L0
    const/4 v1, 1
  .line 260
    invoke-virtual { v0, v1 }, Landroid/view/View;->canScrollVertically(I)Z
    move-result v0
    if-nez v0, :L1
  :L0
    if-lez p1, :L2
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mScrollableView:Landroid/view/View;
    const/4 v1, -1
    invoke-virtual { v0, v1 }, Landroid/view/View;->canScrollVertically(I)Z
    move-result v0
    if-eqz v0, :L2
  :L1
  .line 261
    iput p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mLastSpinner:I
    return-object p0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method public setEnableLoadMoreWhenContentNotFull(Z)V
  .registers 3
  .line 254
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mBoundaryAdapter:Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
    iput-boolean p1, v0, Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;->mEnableLoadMoreWhenContentNotFull:Z
    return-void
.end method

.method public setScrollBoundaryDecider(Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;)V
  .registers 3
  .line 245
    instance-of v0, p1, Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
    if-eqz v0, :L0
  .line 246
    check-cast p1, Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mBoundaryAdapter:Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
    goto :L1
  :L0
  .line 248
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mBoundaryAdapter:Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;
    iput-object p1, v0, Lcom/scwang/smart/refresh/layout/simple/SimpleBoundaryDecider;->boundary:Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;
  :L1
    return-void
.end method

.method public setUpComponent(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;Landroid/view/View;Landroid/view/View;)V
  .registers 10
  .line 206
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { p0, v0, p1 }, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->findScrollableView(Landroid/view/View;Lcom/scwang/smart/refresh/layout/api/RefreshKernel;)V
    if-nez p2, :L0
    if-eqz p3, :L2
  :L0
  .line 209
    iput-object p2, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mFixedHeader:Landroid/view/View;
  .line 210
    iput-object p3, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mFixedFooter:Landroid/view/View;
  .line 211
    new-instance v0, Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
  .line 212
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object v1
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshLayout;->getLayout()Landroid/view/ViewGroup;
    move-result-object v1
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v1
  .line 213
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object v2
    invoke-interface { v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshLayout;->getLayout()Landroid/view/ViewGroup;
    move-result-object v2
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { v2, v3 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 214
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;
    const/4 v4, -1
    invoke-direct { v3, v4, v4 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    const/4 v4, 0
    invoke-virtual { v0, v2, v4, v3 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 215
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
  .line 216
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshLayout;->getLayout()Landroid/view/ViewGroup;
    move-result-object p1
    invoke-virtual { p1, v0, v1, v2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 217
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    const/4 p1, 1
    if-eqz p2, :L1
  .line 219
    sget v1, Lcom/scwang/smart/refresh/layout/kernel/R$id;->srl_tag:I
    const-string v2, "fixed-top"
    invoke-virtual { p2, v1, v2 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
  .line 220
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 221
    invoke-virtual { p2 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    check-cast v2, Landroid/view/ViewGroup;
  .line 222
    invoke-virtual { v2, p2 }, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v3
  .line 223
    invoke-virtual { v2, p2 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 224
    invoke-static { p2 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->measureViewHeight(Landroid/view/View;)I
    move-result v4
    iput v4, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 225
    new-instance v4, Landroid/widget/Space;
    iget-object v5, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v5
    invoke-direct { v4, v5 }, Landroid/widget/Space;-><init>(Landroid/content/Context;)V
    invoke-virtual { v2, v4, v3, v1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 226
    invoke-virtual { v0, p2, p1, v1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  :L1
    if-eqz p3, :L2
  .line 229
    sget p2, Lcom/scwang/smart/refresh/layout/kernel/R$id;->srl_tag:I
    const-string v1, "fixed-bottom"
    invoke-virtual { p3, p2, v1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
  .line 230
    invoke-virtual { p3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
  .line 231
    invoke-virtual { p3 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup;
  .line 232
    invoke-virtual { v1, p3 }, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I
    move-result v2
  .line 233
    invoke-virtual { v1, p3 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  .line 234
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { v3, p2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
  .line 235
    invoke-static { p3 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->measureViewHeight(Landroid/view/View;)I
    move-result v4
    iput v4, p2, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 236
    new-instance v4, Landroid/widget/Space;
    iget-object v5, p0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;->mContentView:Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v5
    invoke-direct { v4, v5 }, Landroid/widget/Space;-><init>(Landroid/content/Context;)V
    invoke-virtual { v1, v4, v2, p2 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    const/16 p2, 80
  .line 237
    iput p2, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 238
    invoke-virtual { v0, p3, p1, v3 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  :L2
    return-void
.end method
