.class Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "RecyclerView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/RecyclerView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "ViewFlinger"
.end annotation

.field private mEatRunOnAnimationRequest:Z

.field mInterpolator:Landroid/view/animation/Interpolator;

.field private mLastFlingX:I

.field private mLastFlingY:I

.field mOverScroller:Landroid/widget/OverScroller;

.field private mReSchedulePostAnimationCallback:Z

.field final synthetic this$0:Landroidx/recyclerview/widget/RecyclerView;

.method constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 4
  .line 5729
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 5721
    sget-object v0, Landroidx/recyclerview/widget/RecyclerView;->sQuinticInterpolator:Landroid/view/animation/Interpolator;
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mInterpolator:Landroid/view/animation/Interpolator;
    const/4 v0, 0
  .line 5724
    iput-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mEatRunOnAnimationRequest:Z
  .line 5727
    iput-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mReSchedulePostAnimationCallback:Z
  .line 5730
    new-instance v0, Landroid/widget/OverScroller;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object p1
    sget-object v1, Landroidx/recyclerview/widget/RecyclerView;->sQuinticInterpolator:Landroid/view/animation/Interpolator;
    invoke-direct { v0, p1, v1 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mOverScroller:Landroid/widget/OverScroller;
    return-void
.end method

.method private computeScrollDuration(II)I
  .registers 5
  .line 5971
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
  .line 5972
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    if-le p1, p2, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 5974
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v0, :L2
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v1
    goto :L3
  :L2
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v1
  :L3
    if-eqz v0, :L4
    goto :L5
  :L4
    move p1, p2
  :L5
    int-to-float p1, p1
    int-to-float p2, v1
    div-float/2addr p1, p2
    const/high16 p2, 16256
    add-float/2addr p1, p2
    const/high16 p2, 17302
    mul-float/2addr p1, p2
    float-to-int p1, p1
    const/16 p2, 2000
  .line 5979
    invoke-static { p1, p2 }, Ljava/lang/Math;->min(II)I
    move-result p1
    return p1
.end method

.method private internalPostOnAnimation()V
  .registers 2
  .line 5898
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 5899
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-static { v0, p0 }, Landroidx/core/view/ViewCompat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V
    return-void
.end method

.method public fling(II)V
  .registers 15
  .line 5903
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    const/4 v1, 2
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollState(I)V
    const/4 v0, 0
  .line 5904
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mLastFlingY:I
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mLastFlingX:I
  .line 5908
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mInterpolator:Landroid/view/animation/Interpolator;
    sget-object v1, Landroidx/recyclerview/widget/RecyclerView;->sQuinticInterpolator:Landroid/view/animation/Interpolator;
    if-eq v0, v1, :L0
  .line 5909
    sget-object v0, Landroidx/recyclerview/widget/RecyclerView;->sQuinticInterpolator:Landroid/view/animation/Interpolator;
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mInterpolator:Landroid/view/animation/Interpolator;
  .line 5910
    new-instance v0, Landroid/widget/OverScroller;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v1
    sget-object v2, Landroidx/recyclerview/widget/RecyclerView;->sQuinticInterpolator:Landroid/view/animation/Interpolator;
    invoke-direct { v0, v1, v2 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mOverScroller:Landroid/widget/OverScroller;
  :L0
  .line 5912
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mOverScroller:Landroid/widget/OverScroller;
    const/high16 v10, -32768
    const v11, 2147483647
    const/4 v4, 0
    const/4 v5, 0
    const/high16 v8, -32768
    const v9, 2147483647
    move v6, p1
    move v7, p2
    invoke-virtual/range { v3 .. v11 }, Landroid/widget/OverScroller;->fling(IIIIIIII)V
  .line 5914
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->postOnAnimation()V
    return-void
.end method

.method postOnAnimation()V
  .registers 2
  .line 5890
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mEatRunOnAnimationRequest:Z
    if-eqz v0, :L0
    const/4 v0, 1
  .line 5891
    iput-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mReSchedulePostAnimationCallback:Z
    return-void
  :L0
  .line 5893
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->internalPostOnAnimation()V
    return-void
.end method

.method public run()V
  .registers 20
    move-object/from16 v0, p0
  .line 5735
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v1, :L0
  .line 5736
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->stop()V
    return-void
  :L0
    const/4 v1, 0
  .line 5740
    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mReSchedulePostAnimationCallback:Z
    const/4 v2, 1
  .line 5741
    iput-boolean v2, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mEatRunOnAnimationRequest:Z
  .line 5743
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView;->consumePendingUpdateOperations()V
  .line 5755
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mOverScroller:Landroid/widget/OverScroller;
  .line 5756
    invoke-virtual { v3 }, Landroid/widget/OverScroller;->computeScrollOffset()Z
    move-result v4
    if-eqz v4, :L29
  .line 5757
    invoke-virtual { v3 }, Landroid/widget/OverScroller;->getCurrX()I
    move-result v4
  .line 5758
    invoke-virtual { v3 }, Landroid/widget/OverScroller;->getCurrY()I
    move-result v5
  .line 5759
    iget v6, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mLastFlingX:I
    sub-int v6, v4, v6
  .line 5760
    iget v7, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mLastFlingY:I
    sub-int v7, v5, v7
  .line 5761
    iput v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mLastFlingX:I
  .line 5762
    iput v5, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mLastFlingY:I
  .line 5764
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4, v6 }, Landroidx/recyclerview/widget/RecyclerView;->consumeFlingInHorizontalStretch(I)I
    move-result v9
  .line 5765
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4, v7 }, Landroidx/recyclerview/widget/RecyclerView;->consumeFlingInVerticalStretch(I)I
    move-result v10
  .line 5771
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aput v1, v4, v1
  .line 5772
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aput v1, v4, v2
  .line 5773
    iget-object v8, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v11, v8, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    const/4 v12, 0
    const/4 v13, 1
    invoke-virtual/range { v8 .. v13 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchNestedPreScroll(II[I[II)Z
    move-result v4
    if-eqz v4, :L1
  .line 5775
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aget v4, v4, v1
    sub-int/2addr v9, v4
  .line 5776
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aget v4, v4, v2
    sub-int/2addr v10, v4
  :L1
  .line 5781
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/RecyclerView;->getOverScrollMode()I
    move-result v4
    const/4 v5, 2
    if-eq v4, v5, :L2
  .line 5782
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4, v9, v10 }, Landroidx/recyclerview/widget/RecyclerView;->considerReleasingGlowsOnScroll(II)V
  :L2
  .line 5786
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v4, :L6
  .line 5787
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aput v1, v4, v1
  .line 5788
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aput v1, v4, v2
  .line 5789
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v6, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    invoke-virtual { v4, v9, v10, v6 }, Landroidx/recyclerview/widget/RecyclerView;->scrollStep(II[I)V
  .line 5790
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aget v4, v4, v1
  .line 5791
    iget-object v6, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v6, v6, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aget v6, v6, v2
    sub-int/2addr v9, v4
    sub-int/2addr v10, v6
  .line 5797
    iget-object v7, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v7, v7, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v7, v7, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mSmoothScroller:Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;
    if-eqz v7, :L5
  .line 5798
    invoke-virtual { v7 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->isPendingInitialRun()Z
    move-result v8
    if-nez v8, :L5
  .line 5799
    invoke-virtual { v7 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->isRunning()Z
    move-result v8
    if-eqz v8, :L5
  .line 5800
    iget-object v8, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v8, v8, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v8 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v8
    if-nez v8, :L3
  .line 5802
    invoke-virtual { v7 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->stop()V
    goto :L5
  :L3
  .line 5803
    invoke-virtual { v7 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->getTargetPosition()I
    move-result v11
    if-lt v11, v8, :L4
    sub-int/2addr v8, v2
  .line 5804
    invoke-virtual { v7, v8 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->setTargetPosition(I)V
  .line 5805
    invoke-virtual { v7, v4, v6 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->onAnimation(II)V
    goto :L5
  :L4
  .line 5807
    invoke-virtual { v7, v4, v6 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->onAnimation(II)V
  :L5
    move v12, v4
    move v13, v6
    goto :L7
  :L6
    move v12, v1
    move v13, v12
  :L7
    move v14, v9
    move v15, v10
  .line 5812
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-nez v4, :L8
  .line 5813
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
  :L8
  .line 5817
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aput v1, v4, v1
  .line 5818
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aput v1, v4, v2
  .line 5819
    iget-object v11, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    const/16 v17, 1
    iget-object v4, v11, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    const/16 v16, 0
    move-object/from16 v18, v4
    invoke-virtual/range { v11 .. v18 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchNestedScroll(IIII[II[I)V
  .line 5821
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aget v4, v4, v1
    sub-int/2addr v14, v4
  .line 5822
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aget v4, v4, v2
    sub-int/2addr v15, v4
    if-nez v12, :L9
    if-eqz v13, :L10
  :L9
  .line 5825
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4, v12, v13 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchOnScrolled(II)V
  :L10
  .line 5828
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-static { v4 }, Landroidx/recyclerview/widget/RecyclerView;->access$200(Landroidx/recyclerview/widget/RecyclerView;)Z
    move-result v4
    if-nez v4, :L11
  .line 5829
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
  :L11
  .line 5837
    invoke-virtual { v3 }, Landroid/widget/OverScroller;->getCurrX()I
    move-result v4
    invoke-virtual { v3 }, Landroid/widget/OverScroller;->getFinalX()I
    move-result v6
    if-ne v4, v6, :L12
    move v4, v2
    goto :L13
  :L12
    move v4, v1
  :L13
  .line 5838
    invoke-virtual { v3 }, Landroid/widget/OverScroller;->getCurrY()I
    move-result v6
    invoke-virtual { v3 }, Landroid/widget/OverScroller;->getFinalY()I
    move-result v7
    if-ne v6, v7, :L14
    move v6, v2
    goto :L15
  :L14
    move v6, v1
  :L15
  .line 5839
    invoke-virtual { v3 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result v7
    if-nez v7, :L18
    if-nez v4, :L16
    if-eqz v14, :L17
  :L16
    if-nez v6, :L18
    if-eqz v15, :L17
    goto :L18
  :L17
    move v4, v1
    goto :L19
  :L18
    move v4, v2
  :L19
  .line 5846
    iget-object v6, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v6, v6, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v6, v6, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mSmoothScroller:Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;
    if-eqz v6, :L20
  .line 5848
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->isPendingInitialRun()Z
    move-result v6
    if-eqz v6, :L20
    goto :L28
  :L20
    if-eqz v4, :L28
  .line 5854
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/RecyclerView;->getOverScrollMode()I
    move-result v4
    if-eq v4, v5, :L27
  .line 5855
    invoke-virtual { v3 }, Landroid/widget/OverScroller;->getCurrVelocity()F
    move-result v3
    float-to-int v3, v3
    if-gez v14, :L21
    neg-int v4, v3
    goto :L23
  :L21
    if-lez v14, :L22
    move v4, v3
    goto :L23
  :L22
    move v4, v1
  :L23
    if-gez v15, :L24
    neg-int v3, v3
    goto :L26
  :L24
    if-lez v15, :L25
    goto :L26
  :L25
    move v3, v1
  :L26
  .line 5858
    iget-object v5, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v5, v4, v3 }, Landroidx/recyclerview/widget/RecyclerView;->absorbGlows(II)V
  :L27
  .line 5861
    sget-boolean v3, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z
    if-eqz v3, :L29
  .line 5862
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mPrefetchRegistry:Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->clearPrefetchPositions()V
    goto :L29
  :L28
  .line 5867
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->postOnAnimation()V
  .line 5868
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
    if-eqz v3, :L29
  .line 5869
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v3, v4, v12, v13 }, Landroidx/recyclerview/widget/GapWorker;->postFromTraversal(Landroidx/recyclerview/widget/RecyclerView;II)V
  :L29
  .line 5874
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mSmoothScroller:Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;
    if-eqz v3, :L30
  .line 5876
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->isPendingInitialRun()Z
    move-result v4
    if-eqz v4, :L30
  .line 5877
    invoke-virtual { v3, v1, v1 }, Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;->onAnimation(II)V
  :L30
  .line 5880
    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mEatRunOnAnimationRequest:Z
  .line 5881
    iget-boolean v3, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mReSchedulePostAnimationCallback:Z
    if-eqz v3, :L31
  .line 5882
    invoke-direct { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->internalPostOnAnimation()V
    return-void
  :L31
  .line 5884
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v3, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollState(I)V
  .line 5885
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->stopNestedScroll(I)V
    return-void
.end method

.method public smoothScrollBy(IIILandroid/view/animation/Interpolator;)V
  .registers 11
    const/high16 v0, -32768
    if-ne p3, v0, :L0
  .line 5934
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->computeScrollDuration(II)I
    move-result p3
  :L0
    move v5, p3
    if-nez p4, :L1
  .line 5937
    sget-object p4, Landroidx/recyclerview/widget/RecyclerView;->sQuinticInterpolator:Landroid/view/animation/Interpolator;
  :L1
  .line 5942
    iget-object p3, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mInterpolator:Landroid/view/animation/Interpolator;
    if-eq p3, p4, :L2
  .line 5943
    iput-object p4, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mInterpolator:Landroid/view/animation/Interpolator;
  .line 5944
    new-instance p3, Landroid/widget/OverScroller;
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p3, v0, p4 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V
    iput-object p3, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mOverScroller:Landroid/widget/OverScroller;
  :L2
    const/4 p3, 0
  .line 5948
    iput p3, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mLastFlingY:I
    iput p3, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mLastFlingX:I
  .line 5951
    iget-object p3, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    const/4 p4, 2
    invoke-virtual { p3, p4 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollState(I)V
  .line 5952
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mOverScroller:Landroid/widget/OverScroller;
    const/4 v1, 0
    const/4 v2, 0
    move v3, p1
    move v4, p2
    invoke-virtual/range { v0 .. v5 }, Landroid/widget/OverScroller;->startScroll(IIIII)V
  .line 5961
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->postOnAnimation()V
    return-void
.end method

.method public stop()V
  .registers 2
  .line 5983
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 5984
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mOverScroller:Landroid/widget/OverScroller;
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->abortAnimation()V
    return-void
.end method
