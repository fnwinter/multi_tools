.class final Landroidx/viewpager2/widget/ScrollEventAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "ScrollEventAdapter.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
  }
.end annotation

.field private final static NO_POSITION:I = -1

.field private final static STATE_IDLE:I = 0

.field private final static STATE_IN_PROGRESS_FAKE_DRAG:I = 4

.field private final static STATE_IN_PROGRESS_IMMEDIATE_SCROLL:I = 3

.field private final static STATE_IN_PROGRESS_MANUAL_DRAG:I = 1

.field private final static STATE_IN_PROGRESS_SMOOTH_SCROLL:I = 2

.field private mAdapterState:I

.field private mCallback:Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;

.field private mDataSetChangeHappened:Z

.field private mDispatchSelected:Z

.field private mDragStartPosition:I

.field private mFakeDragging:Z

.field private final mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;

.field private final mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private mScrollHappened:Z

.field private mScrollState:I

.field private mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;

.field private mTarget:I

.field private final mViewPager:Landroidx/viewpager2/widget/ViewPager2;

.method constructor <init>(Landroidx/viewpager2/widget/ViewPager2;)V
  .registers 2
  .line 77
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V
  .line 78
    iput-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;
  .line 79
    iget-object p1, p1, Landroidx/viewpager2/widget/ViewPager2;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    iput-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 81
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;
    iput-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
  .line 82
    new-instance p1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    invoke-direct { p1 }, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;-><init>()V
    iput-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
  .line 83
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->resetState()V
    return-void
.end method

.method private dispatchScrolled(IFI)V
  .registers 5
  .line 437
    iget-object v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mCallback:Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
    if-eqz v0, :L0
  .line 438
    invoke-virtual { v0, p1, p2, p3 }, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageScrolled(IFI)V
  :L0
    return-void
.end method

.method private dispatchSelected(I)V
  .registers 3
  .line 431
    iget-object v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mCallback:Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
    if-eqz v0, :L0
  .line 432
    invoke-virtual { v0, p1 }, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageSelected(I)V
  :L0
    return-void
.end method

.method private dispatchStateChanged(I)V
  .registers 4
  .line 416
    iget v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mAdapterState:I
    const/4 v1, 3
    if-ne v0, v1, :L0
    iget v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollState:I
    if-nez v0, :L0
    return-void
  :L0
  .line 420
    iget v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollState:I
    if-ne v0, p1, :L1
    return-void
  :L1
  .line 424
    iput p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollState:I
  .line 425
    iget-object v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mCallback:Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
    if-eqz v0, :L2
  .line 426
    invoke-virtual { v0, p1 }, Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;->onPageScrollStateChanged(I)V
  :L2
    return-void
.end method

.method private getPosition()I
  .registers 2
  .line 443
    iget-object v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I
    move-result v0
    return v0
.end method

.method private isInAnyDraggingState()Z
  .registers 4
  .line 392
    iget v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mAdapterState:I
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v2, 4
    if-ne v0, v2, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method private resetState()V
  .registers 3
    const/4 v0, 0
  .line 87
    iput v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mAdapterState:I
  .line 88
    iput v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollState:I
  .line 89
    iget-object v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    invoke-virtual { v1 }, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->reset()V
    const/4 v1, -1
  .line 90
    iput v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDragStartPosition:I
  .line 91
    iput v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mTarget:I
  .line 92
    iput-boolean v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDispatchSelected:Z
  .line 93
    iput-boolean v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollHappened:Z
  .line 94
    iput-boolean v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mFakeDragging:Z
  .line 95
    iput-boolean v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDataSetChangeHappened:Z
    return-void
.end method

.method private startDrag(Z)V
  .registers 4
  .line 287
    iput-boolean p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mFakeDragging:Z
    const/4 v0, 1
    if-eqz p1, :L0
    const/4 p1, 4
    goto :L1
  :L0
    move p1, v0
  :L1
  .line 288
    iput p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mAdapterState:I
  .line 289
    iget p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mTarget:I
    const/4 v1, -1
    if-eq p1, v1, :L2
  .line 292
    iput p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDragStartPosition:I
  .line 294
    iput v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mTarget:I
    goto :L3
  :L2
  .line 295
    iget p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDragStartPosition:I
    if-ne p1, v1, :L3
  .line 297
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->getPosition()I
    move-result p1
    iput p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDragStartPosition:I
  :L3
  .line 299
    invoke-direct { p0, v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchStateChanged(I)V
    return-void
.end method

.method private updateScrollEventValues()V
  .registers 9
  .line 224
    iget-object v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
  .line 226
    iget-object v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I
    move-result v1
    iput v1, v0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
  .line 227
    iget v1, v0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    const/4 v2, -1
    if-ne v1, v2, :L0
  .line 228
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->reset()V
    return-void
  :L0
  .line 231
    iget-object v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    iget v2, v0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    invoke-virtual { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object v1
    if-nez v1, :L1
  .line 233
    invoke-virtual { v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->reset()V
    return-void
  :L1
  .line 237
    iget-object v2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getLeftDecorationWidth(Landroid/view/View;)I
    move-result v2
  .line 238
    iget-object v3, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v3, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getRightDecorationWidth(Landroid/view/View;)I
    move-result v3
  .line 239
    iget-object v4, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v4, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getTopDecorationHeight(Landroid/view/View;)I
    move-result v4
  .line 240
    iget-object v5, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v5, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getBottomDecorationHeight(Landroid/view/View;)I
    move-result v5
  .line 242
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v6
  .line 243
    instance-of v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v7, :L2
  .line 244
    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 245
    iget v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr v2, v7
  .line 246
    iget v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v3, v7
  .line 247
    iget v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v4, v7
  .line 248
    iget v6, v6, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v5, v6
  :L2
  .line 251
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v6
    add-int/2addr v6, v4
    add-int/2addr v6, v5
  .line 252
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v5
    add-int/2addr v5, v2
    add-int/2addr v5, v3
  .line 254
    iget-object v3, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getOrientation()I
    move-result v3
    if-nez v3, :L4
  .line 258
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v1
    sub-int/2addr v1, v2
    iget-object v2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingLeft()I
    move-result v2
    sub-int/2addr v1, v2
  .line 259
    iget-object v2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { v2 }, Landroidx/viewpager2/widget/ViewPager2;->isRtl()Z
    move-result v2
    if-eqz v2, :L3
    neg-int v1, v1
  :L3
    move v6, v5
    goto :L5
  :L4
  .line 264
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v1
    sub-int/2addr v1, v4
    iget-object v2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result v2
    sub-int/2addr v1, v2
  :L5
    neg-int v1, v1
  .line 267
    iput v1, v0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
  .line 268
    iget v1, v0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
    if-gez v1, :L7
  .line 271
    new-instance v1, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;
    iget-object v2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mLayoutManager:Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-direct { v1, v2 }, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;-><init>(Landroidx/recyclerview/widget/LinearLayoutManager;)V
    invoke-virtual { v1 }, Landroidx/viewpager2/widget/AnimateLayoutChangeDetector;->mayHaveInterferingAnimations()Z
    move-result v1
    if-eqz v1, :L6
  .line 272
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Page(s) contain a ViewGroup with a LayoutTransition (or animateLayoutChanges=\"true\"), which interferes with the scrolling animation. Make sure to call getLayoutTransition().setAnimateParentHierarchy(false) on all ViewGroups with a LayoutTransition before an animation is started."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L6
  .line 280
    new-instance v1, Ljava/lang/IllegalStateException;
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;
    iget v0, v0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
  .line 281
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
  .line 280
    const-string v3, "Page can only be offset by a positive amount, not by %d"
    invoke-static { v2, v3, v0 }, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L7
    if-nez v6, :L8
    const/4 v1, 0
    goto :L9
  :L8
  .line 283
    iget v1, v0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
    int-to-float v1, v1
    int-to-float v2, v6
    div-float/2addr v1, v2
  :L9
    iput v1, v0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffset:F
    return-void
.end method

.method getRelativeScrollPosition()D
  .registers 5
  .line 407
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->updateScrollEventValues()V
  .line 408
    iget-object v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget v0, v0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    int-to-double v0, v0
    iget-object v2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget v2, v2, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffset:F
    float-to-double v2, v2
    add-double/2addr v0, v2
    return-wide v0
.end method

.method getScrollState()I
  .registers 2
  .line 360
    iget v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollState:I
    return v0
.end method

.method isDragging()Z
  .registers 3
  .line 375
    iget v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollState:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method isFakeDragging()Z
  .registers 2
  .line 383
    iget-boolean v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mFakeDragging:Z
    return v0
.end method

.method isIdle()Z
  .registers 2
  .line 367
    iget v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollState:I
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method notifyBeginFakeDrag()V
  .registers 2
    const/4 v0, 4
  .line 328
    iput v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mAdapterState:I
    const/4 v0, 1
  .line 329
    invoke-direct { p0, v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->startDrag(Z)V
    return-void
.end method

.method notifyDataSetChangeHappened()V
  .registers 2
    const/4 v0, 1
  .line 303
    iput-boolean v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDataSetChangeHappened:Z
    return-void
.end method

.method notifyEndFakeDrag()V
  .registers 4
  .line 336
    invoke-virtual { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->isDragging()Z
    move-result v0
    if-eqz v0, :L0
    iget-boolean v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mFakeDragging:Z
    if-nez v0, :L0
    return-void
  :L0
    const/4 v0, 0
  .line 340
    iput-boolean v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mFakeDragging:Z
  .line 341
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->updateScrollEventValues()V
  .line 342
    iget-object v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget v1, v1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
    if-nez v1, :L2
  .line 344
    iget-object v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget v1, v1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    iget v2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDragStartPosition:I
    if-eq v1, v2, :L1
  .line 345
    iget-object v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget v1, v1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    invoke-direct { p0, v1 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchSelected(I)V
  :L1
  .line 347
    invoke-direct { p0, v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchStateChanged(I)V
  .line 348
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->resetState()V
    goto :L3
  :L2
    const/4 v0, 2
  .line 351
    invoke-direct { p0, v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchStateChanged(I)V
  :L3
    return-void
.end method

.method notifyProgrammaticScroll(IZ)V
  .registers 5
    const/4 v0, 2
    if-eqz p2, :L0
    move p2, v0
    goto :L1
  :L0
    const/4 p2, 3
  :L1
  .line 310
    iput p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mAdapterState:I
    const/4 p2, 0
  .line 315
    iput-boolean p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mFakeDragging:Z
  .line 316
    iget v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mTarget:I
    if-eq v1, p1, :L2
    const/4 p2, 1
  :L2
  .line 317
    iput p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mTarget:I
  .line 318
    invoke-direct { p0, v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchStateChanged(I)V
    if-eqz p2, :L3
  .line 320
    invoke-direct { p0, p1 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchSelected(I)V
  :L3
    return-void
.end method

.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
  .registers 7
  .line 105
    iget p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mAdapterState:I
    const/4 v0, 0
    const/4 v1, 1
    if-ne p1, v1, :L0
    iget p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollState:I
    if-eq p1, v1, :L1
  :L0
    if-ne p2, v1, :L1
  .line 108
    invoke-direct { p0, v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->startDrag(Z)V
    return-void
  :L1
  .line 114
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->isInAnyDraggingState()Z
    move-result p1
    const/4 v2, 2
    if-eqz p1, :L3
    if-ne p2, v2, :L3
  .line 116
    iget-boolean p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollHappened:Z
    if-eqz p1, :L2
  .line 117
    invoke-direct { p0, v2 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchStateChanged(I)V
  .line 119
    iput-boolean v1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDispatchSelected:Z
  :L2
    return-void
  :L3
  .line 125
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->isInAnyDraggingState()Z
    move-result p1
    const/4 v1, -1
    if-eqz p1, :L6
    if-nez p2, :L6
  .line 127
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->updateScrollEventValues()V
  .line 128
    iget-boolean p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollHappened:Z
    if-nez p1, :L4
  .line 133
    iget-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p1, p1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    if-eq p1, v1, :L5
  .line 134
    iget-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p1, p1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    const/4 v3, 0
    invoke-direct { p0, p1, v3, v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchScrolled(IFI)V
    goto :L5
  :L4
  .line 137
    iget-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p1, p1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
    if-nez p1, :L6
  .line 145
    iget p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDragStartPosition:I
    iget-object v3, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget v3, v3, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    if-eq p1, v3, :L5
  .line 146
    iget-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p1, p1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    invoke-direct { p0, p1 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchSelected(I)V
  :L5
  .line 152
    invoke-direct { p0, v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchStateChanged(I)V
  .line 153
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->resetState()V
  :L6
  .line 157
    iget p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mAdapterState:I
    if-ne p1, v2, :L10
    if-nez p2, :L10
    iget-boolean p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDataSetChangeHappened:Z
    if-eqz p1, :L10
  .line 159
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->updateScrollEventValues()V
  .line 160
    iget-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p1, p1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
    if-nez p1, :L10
  .line 161
    iget p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mTarget:I
    iget-object p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p2, p2, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    if-eq p1, p2, :L9
  .line 162
    iget-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p1, p1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    if-ne p1, v1, :L7
    move p1, v0
    goto :L8
  :L7
    iget-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p1, p1, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
  :L8
    invoke-direct { p0, p1 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchSelected(I)V
  :L9
  .line 165
    invoke-direct { p0, v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchStateChanged(I)V
  .line 166
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->resetState()V
  :L10
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
  .registers 7
    const/4 p1, 1
  .line 177
    iput-boolean p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollHappened:Z
  .line 178
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->updateScrollEventValues()V
  .line 180
    iget-boolean v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDispatchSelected:Z
    const/4 v1, -1
    const/4 v2, 0
    if-eqz v0, :L5
  .line 182
    iput-boolean v2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDispatchSelected:Z
    if-gtz p3, :L2
    if-nez p3, :L3
    if-gez p2, :L0
    move p2, p1
    goto :L1
  :L0
    move p2, v2
  :L1
  .line 183
    iget-object p3, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mViewPager:Landroidx/viewpager2/widget/ViewPager2;
    invoke-virtual { p3 }, Landroidx/viewpager2/widget/ViewPager2;->isRtl()Z
    move-result p3
    if-ne p2, p3, :L3
  :L2
  .line 187
    iget-object p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p2, p2, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
    if-eqz p2, :L3
    iget-object p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p2, p2, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    add-int/2addr p2, p1
    goto :L4
  :L3
    iget-object p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p2, p2, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
  :L4
    iput p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mTarget:I
  .line 189
    iget p3, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mDragStartPosition:I
    if-eq p3, p2, :L7
  .line 190
    invoke-direct { p0, p2 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchSelected(I)V
    goto :L7
  :L5
  .line 192
    iget p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mAdapterState:I
    if-nez p2, :L7
  .line 195
    iget-object p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p2, p2, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    if-ne p2, v1, :L6
    move p2, v2
  :L6
  .line 197
    invoke-direct { p0, p2 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchSelected(I)V
  :L7
  .line 201
    iget-object p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p2, p2, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    if-ne p2, v1, :L8
    move p2, v2
    goto :L9
  :L8
    iget-object p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p2, p2, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
  :L9
    iget-object p3, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p3, p3, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffset:F
    iget-object v0, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget v0, v0, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
    invoke-direct { p0, p2, p3, v0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchScrolled(IFI)V
  .line 206
    iget-object p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p2, p2, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mPosition:I
    iget p3, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mTarget:I
    if-eq p2, p3, :L10
    if-ne p3, v1, :L11
  :L10
    iget-object p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollValues:Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;
    iget p2, p2, Landroidx/viewpager2/widget/ScrollEventAdapter$ScrollEventValues;->mOffsetPx:I
    if-nez p2, :L11
    iget p2, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mScrollState:I
    if-eq p2, p1, :L11
  .line 214
    invoke-direct { p0, v2 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->dispatchStateChanged(I)V
  .line 215
    invoke-direct { p0 }, Landroidx/viewpager2/widget/ScrollEventAdapter;->resetState()V
  :L11
    return-void
.end method

.method setOnPageChangeCallback(Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;)V
  .registers 2
  .line 356
    iput-object p1, p0, Landroidx/viewpager2/widget/ScrollEventAdapter;->mCallback:Landroidx/viewpager2/widget/ViewPager2$OnPageChangeCallback;
    return-void
.end method
