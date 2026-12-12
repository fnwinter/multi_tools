.class public abstract Landroidx/recyclerview/widget/SnapHelper;
.super Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;
.source "SnapHelper.java"

.field final static MILLISECONDS_PER_INCH:F = 100.0F

.field private mGravityScroller:Landroid/widget/Scroller;

.field mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private final mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

.method public constructor <init>()V
  .registers 2
  .line 35
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;-><init>()V
  .line 43
    new-instance v0, Landroidx/recyclerview/widget/SnapHelper$1;
    invoke-direct { v0, p0 }, Landroidx/recyclerview/widget/SnapHelper$1;-><init>(Landroidx/recyclerview/widget/SnapHelper;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
    return-void
.end method

.method private destroyCallbacks()V
  .registers 3
  .line 124
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Landroidx/recyclerview/widget/SnapHelper;->mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->removeOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V
  .line 125
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setOnFlingListener(Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;)V
    return-void
.end method

.method private setupCallbacks()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/IllegalStateException;
    }
  .end annotation
  .registers 3
  .line 113
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getOnFlingListener()Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;
    move-result-object v0
    if-nez v0, :L0
  .line 116
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Landroidx/recyclerview/widget/SnapHelper;->mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V
  .line 117
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView;->setOnFlingListener(Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;)V
    return-void
  :L0
  .line 114
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "An instance of OnFlingListener already set."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private snapFromFling(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)Z
  .registers 6
  .line 159
    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 163
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/SnapHelper;->createScroller(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;
    move-result-object v0
    if-nez v0, :L1
    return v1
  :L1
  .line 168
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/SnapHelper;->findTargetSnapPosition(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)I
    move-result p2
    const/4 p3, -1
    if-ne p2, p3, :L2
    return v1
  :L2
  .line 173
    invoke-virtual { v0, p2 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->setTargetPosition(I)V
  .line 174
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->startSmoothScroll(Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;)V
    const/4 p1, 1
    return p1
.end method

.method public attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/IllegalStateException;
    }
  .end annotation
  .registers 4
  .line 94
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-ne v0, p1, :L0
    goto :L2
  :L0
    if-eqz v0, :L1
  .line 98
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SnapHelper;->destroyCallbacks()V
  :L1
  .line 100
    iput-object p1, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-eqz p1, :L2
  .line 102
    invoke-direct { p0 }, Landroidx/recyclerview/widget/SnapHelper;->setupCallbacks()V
  .line 103
    new-instance p1, Landroid/widget/Scroller;
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    invoke-direct { p1, v0, v1 }, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V
    iput-object p1, p0, Landroidx/recyclerview/widget/SnapHelper;->mGravityScroller:Landroid/widget/Scroller;
  .line 105
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/SnapHelper;->snapToTargetExistingView()V
  :L2
    return-void
.end method

.method public abstract calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I
.end method

.method public calculateScrollDistance(II)[I
  .registers 12
  .line 140
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mGravityScroller:Landroid/widget/Scroller;
    const/high16 v7, -32768
    const v8, 2147483647
    const/4 v1, 0
    const/4 v2, 0
    const/high16 v5, -32768
    const v6, 2147483647
    move v3, p1
    move v4, p2
    invoke-virtual/range { v0 .. v8 }, Landroid/widget/Scroller;->fling(IIIIIIII)V
  .line 142
    iget-object p1, p0, Landroidx/recyclerview/widget/SnapHelper;->mGravityScroller:Landroid/widget/Scroller;
    invoke-virtual { p1 }, Landroid/widget/Scroller;->getFinalX()I
    move-result p1
  .line 143
    iget-object p2, p0, Landroidx/recyclerview/widget/SnapHelper;->mGravityScroller:Landroid/widget/Scroller;
    invoke-virtual { p2 }, Landroid/widget/Scroller;->getFinalY()I
    move-result p2
    filled-new-array { p1, p2 }, [I
    move-result-object p1
    return-object p1
.end method

.method protected createScroller(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;
  .registers 2
  .line 212
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/SnapHelper;->createSnapScroller(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/LinearSmoothScroller;
    move-result-object p1
    return-object p1
.end method

.method protected createSnapScroller(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroidx/recyclerview/widget/LinearSmoothScroller;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 228
    instance-of p1, p1, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 231
    new-instance p1, Landroidx/recyclerview/widget/SnapHelper$2;
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p1, p0, v0 }, Landroidx/recyclerview/widget/SnapHelper$2;-><init>(Landroidx/recyclerview/widget/SnapHelper;Landroid/content/Context;)V
    return-object p1
.end method

.method public abstract findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
.end method

.method public abstract findTargetSnapPosition(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)I
.end method

.method public onFling(II)Z
  .registers 7
  .line 66
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 70
    iget-object v2, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v2
    if-nez v2, :L1
    return v1
  :L1
  .line 74
    iget-object v2, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getMinFlingVelocity()I
    move-result v2
  .line 75
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    if-gt v3, v2, :L2
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    if-le v3, v2, :L3
  :L2
  .line 76
    invoke-direct { p0, v0, p1, p2 }, Landroidx/recyclerview/widget/SnapHelper;->snapFromFling(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;II)Z
    move-result p1
    if-eqz p1, :L3
    const/4 p1, 1
    return p1
  :L3
    return v1
.end method

.method snapToTargetExistingView()V
  .registers 5
  .line 184
    iget-object v0, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-nez v0, :L0
    goto :L3
  :L0
  .line 187
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v0
    if-nez v0, :L1
    goto :L3
  :L1
  .line 191
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/SnapHelper;->findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;
    move-result-object v1
    if-nez v1, :L2
    goto :L3
  :L2
  .line 195
    invoke-virtual { p0, v0, v1 }, Landroidx/recyclerview/widget/SnapHelper;->calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I
    move-result-object v0
    const/4 v1, 0
  .line 196
    aget v1, v0, v1
    const/4 v2, 1
    if-nez v1, :L4
    aget v3, v0, v2
    if-eqz v3, :L3
    goto :L4
  :L3
    return-void
  :L4
  .line 197
    iget-object v3, p0, Landroidx/recyclerview/widget/SnapHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    aget v0, v0, v2
    invoke-virtual { v3, v1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V
    return-void
.end method
