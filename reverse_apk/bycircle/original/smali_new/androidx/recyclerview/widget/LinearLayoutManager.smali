.class public Landroidx/recyclerview/widget/LinearLayoutManager;
.super Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
.implements Landroidx/recyclerview/widget/ItemTouchHelper$ViewDropHandler;
.implements Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
.source "LinearLayoutManager.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;,
    Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;,
    Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;,
    Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
  }
.end annotation

.field final static DEBUG:Z = false

.field public final static HORIZONTAL:I = 0

.field public final static INVALID_OFFSET:I = 0x80000000

.field private final static MAX_SCROLL_FACTOR:F = 0.33333334F

.field private final static TAG:Ljava/lang/String; = "LinearLayoutManager"

.field public final static VERTICAL:I = 1

.field final mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;

.field private mInitialPrefetchItemCount:I

.field private mLastStackFromEnd:Z

.field private final mLayoutChunkResult:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;

.field private mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;

.field mOrientation:I

.field mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;

.field mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;

.field mPendingScrollPosition:I

.field mPendingScrollPositionOffset:I

.field private mRecycleChildrenOnDetach:Z

.field private mReusableIntPair:[I

.field private mReverseLayout:Z

.field mShouldReverseLayout:Z

.field private mSmoothScrollbarEnabled:Z

.field private mStackFromEnd:Z

.method public constructor <init>(Landroid/content/Context;)V
  .registers 4
    const/4 v0, 1
    const/4 v1, 0
  .line 163
    invoke-direct { p0, p1, v0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IZ)V
  .registers 5
  .line 178
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;-><init>()V
    const/4 p1, 1
  .line 67
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    const/4 v0, 0
  .line 94
    iput-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReverseLayout:Z
  .line 101
    iput-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
  .line 108
    iput-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
  .line 114
    iput-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    const/4 p1, -1
  .line 120
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    const/high16 p1, -32768
  .line 126
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
    const/4 p1, 0
  .line 130
    iput-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
  .line 136
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-direct { p1 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;-><init>()V
    iput-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
  .line 141
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;
    invoke-direct { p1 }, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;-><init>()V
    iput-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutChunkResult:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;
    const/4 p1, 2
  .line 146
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mInitialPrefetchItemCount:I
  .line 151
    new-array p1, p1, [I
    iput-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReusableIntPair:[I
  .line 179
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V
  .line 180
    invoke-virtual { p0, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->setReverseLayout(Z)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 7
  .line 193
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;-><init>()V
    const/4 v0, 1
  .line 67
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    const/4 v1, 0
  .line 94
    iput-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReverseLayout:Z
  .line 101
    iput-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
  .line 108
    iput-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
  .line 114
    iput-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    const/4 v0, -1
  .line 120
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    const/high16 v0, -32768
  .line 126
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
    const/4 v0, 0
  .line 130
    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
  .line 136
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
  .line 141
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutChunkResult:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;
    const/4 v0, 2
  .line 146
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mInitialPrefetchItemCount:I
  .line 151
    new-array v0, v0, [I
    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReusableIntPair:[I
  .line 194
    invoke-static { p1, p2, p3, p4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getProperties(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroidx/recyclerview/widget/RecyclerView$LayoutManager$Properties;
    move-result-object p1
  .line 195
    iget p2, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager$Properties;->orientation:I
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V
  .line 196
    iget-boolean p2, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager$Properties;->reverseLayout:Z
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->setReverseLayout(Z)V
  .line 197
    iget-boolean p1, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager$Properties;->stackFromEnd:Z
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->setStackFromEnd(Z)V
    return-void
.end method

.method private computeScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 8
  .line 1209
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 1212
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
  .line 1213
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    const/4 v2, 1
    xor-int/2addr v0, v2
  .line 1214
    invoke-virtual { p0, v0, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleChildClosestToStart(ZZ)Landroid/view/View;
    move-result-object v0
    iget-boolean v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    xor-int/2addr v3, v2
  .line 1215
    invoke-virtual { p0, v3, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleChildClosestToEnd(ZZ)Landroid/view/View;
    move-result-object v3
    iget-boolean v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    move-object v4, p0
    move-object v2, v0
    move-object v0, p1
  .line 1213
    invoke-static/range { v0 .. v5 }, Landroidx/recyclerview/widget/ScrollbarHelper;->computeScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/OrientationHelper;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Z)I
    move-result p1
    return p1
.end method

.method private computeScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 9
  .line 1198
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 1201
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
  .line 1202
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    const/4 v2, 1
    xor-int/2addr v0, v2
  .line 1203
    invoke-virtual { p0, v0, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleChildClosestToStart(ZZ)Landroid/view/View;
    move-result-object v0
    iget-boolean v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    xor-int/2addr v3, v2
  .line 1204
    invoke-virtual { p0, v3, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleChildClosestToEnd(ZZ)Landroid/view/View;
    move-result-object v3
    iget-boolean v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    iget-boolean v6, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    move-object v4, p0
    move-object v2, v0
    move-object v0, p1
  .line 1202
    invoke-static/range { v0 .. v6 }, Landroidx/recyclerview/widget/ScrollbarHelper;->computeScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/OrientationHelper;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;ZZ)I
    move-result p1
    return p1
.end method

.method private computeScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 8
  .line 1220
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 1223
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
  .line 1224
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    const/4 v2, 1
    xor-int/2addr v0, v2
  .line 1225
    invoke-virtual { p0, v0, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleChildClosestToStart(ZZ)Landroid/view/View;
    move-result-object v0
    iget-boolean v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    xor-int/2addr v3, v2
  .line 1226
    invoke-virtual { p0, v3, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleChildClosestToEnd(ZZ)Landroid/view/View;
    move-result-object v3
    iget-boolean v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    move-object v4, p0
    move-object v2, v0
    move-object v0, p1
  .line 1224
    invoke-static/range { v0 .. v5 }, Landroidx/recyclerview/widget/ScrollbarHelper;->computeScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/OrientationHelper;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Z)I
    move-result p1
    return p1
.end method

.method private findFirstPartiallyOrCompletelyInvisibleChild()Landroid/view/View;
  .registers 3
    const/4 v0, 0
  .line 1955
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v1
    invoke-virtual { p0, v0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findOnePartiallyOrCompletelyInvisibleChild(II)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private findLastPartiallyOrCompletelyInvisibleChild()Landroid/view/View;
  .registers 3
  .line 1959
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    const/4 v1, -1
    invoke-virtual { p0, v0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findOnePartiallyOrCompletelyInvisibleChild(II)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private findPartiallyOrCompletelyInvisibleChildClosestToEnd()Landroid/view/View;
  .registers 2
  .line 1943
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v0, :L0
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstPartiallyOrCompletelyInvisibleChild()Landroid/view/View;
    move-result-object v0
    return-object v0
  :L0
  .line 1944
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastPartiallyOrCompletelyInvisibleChild()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private findPartiallyOrCompletelyInvisibleChildClosestToStart()Landroid/view/View;
  .registers 2
  .line 1950
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v0, :L0
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastPartiallyOrCompletelyInvisibleChild()Landroid/view/View;
    move-result-object v0
    return-object v0
  :L0
  .line 1951
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstPartiallyOrCompletelyInvisibleChild()Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private fixLayoutEndGap(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  .registers 6
  .line 989
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v0
    sub-int/2addr v0, p1
    if-lez v0, :L1
    neg-int v0, v0
  .line 992
    invoke-virtual { p0, v0, p2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p2
    neg-int p2, p2
    add-int/2addr p1, p2
    if-eqz p4, :L0
  .line 1000
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result p3
    sub-int/2addr p3, p1
    if-lez p3, :L0
  .line 1002
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1, p3 }, Landroidx/recyclerview/widget/OrientationHelper;->offsetChildren(I)V
    add-int/2addr p3, p2
    return p3
  :L0
    return p2
  :L1
    const/4 p1, 0
    return p1
.end method

.method private fixLayoutStartGap(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  .registers 6
  .line 1014
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v0
    sub-int v0, p1, v0
    if-lez v0, :L1
  .line 1018
    invoke-virtual { p0, v0, p2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p2
    neg-int p2, p2
    add-int/2addr p1, p2
    if-eqz p4, :L0
  .line 1025
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result p3
    sub-int/2addr p1, p3
    if-lez p1, :L0
  .line 1027
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    neg-int p4, p1
    invoke-virtual { p3, p4 }, Landroidx/recyclerview/widget/OrientationHelper;->offsetChildren(I)V
    sub-int/2addr p2, p1
  :L0
    return p2
  :L1
    const/4 p1, 0
    return p1
.end method

.method private getChildClosestToEnd()Landroid/view/View;
  .registers 2
  .line 1806
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L1
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private getChildClosestToStart()Landroid/view/View;
  .registers 2
  .line 1796
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private layoutForPredictiveAnimations(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;II)V
  .registers 15
  .line 779
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->willRunPredictiveAnimations()Z
    move-result v0
    if-eqz v0, :L10
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    if-eqz v0, :L10
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v0
    if-nez v0, :L10
  .line 780
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->supportsPredictiveItemAnimations()Z
    move-result v0
    if-nez v0, :L0
    goto/16 :L10
  :L0
  .line 785
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getScrapList()Ljava/util/List;
    move-result-object v0
  .line 786
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 0
  .line 787
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { p0, v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v3
    move v4, v2
    move v5, v4
    move v6, v5
  :L1
    if-ge v4, v1, :L7
  .line 789
    invoke-interface { v0, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 790
    invoke-virtual { v7 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v8
    if-eqz v8, :L2
    goto :L6
  :L2
  .line 793
    invoke-virtual { v7 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I
    move-result v8
    if-ge v8, v3, :L3
    const/4 v8, 1
    goto :L4
  :L3
    move v8, v2
  :L4
  .line 794
    iget-boolean v9, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eq v8, v9, :L5
  .line 797
    iget-object v8, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    iget-object v7, v7, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v8, v7 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v7
    add-int/2addr v5, v7
    goto :L6
  :L5
  .line 799
    iget-object v8, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    iget-object v7, v7, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v8, v7 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v7
    add-int/2addr v6, v7
  :L6
    add-int/lit8 v4, v4, 1
    goto :L1
  :L7
  .line 807
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput-object v0, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrapList:Ljava/util/List;
    if-lez v5, :L8
  .line 809
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildClosestToStart()Landroid/view/View;
    move-result-object v0
  .line 810
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    invoke-direct { p0, v0, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutStateToFillStart(II)V
  .line 811
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v5, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 812
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v2, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
  .line 813
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->assignPositionFromScrapList()V
  .line 814
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p1, p3, p2, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  :L8
    if-lez v6, :L9
  .line 818
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildClosestToEnd()Landroid/view/View;
    move-result-object p3
  .line 819
    invoke-virtual { p0, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result p3
    invoke-direct { p0, p3, p4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutStateToFillEnd(II)V
  .line 820
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v6, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 821
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v2, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
  .line 822
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->assignPositionFromScrapList()V
  .line 823
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p1, p3, p2, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  :L9
  .line 825
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    const/4 p2, 0
    iput-object p2, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrapList:Ljava/util/List;
  :L10
    return-void
.end method

.method private logChildren()V
  .registers 6
  .line 2148
    const-string v0, "internal representation of views on the screen"
    const-string v1, "LinearLayoutManager"
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    const/4 v0, 0
  :L0
  .line 2149
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v2
    if-ge v0, v2, :L1
  .line 2150
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 2151
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "item "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ", coord:"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object v4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 2152
    invoke-virtual { v4, v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v2
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 2151
    invoke-static { v1, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 2154
    const-string v0, "=============="
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method private recycleByLayoutState(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;)V
  .registers 6
  .line 1581
    iget-boolean v0, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mRecycle:Z
    if-eqz v0, :L2
    iget-boolean v0, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mInfinite:Z
    if-eqz v0, :L0
    goto :L2
  :L0
  .line 1584
    iget v0, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
  .line 1585
    iget v1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mNoRecycleSpace:I
  .line 1586
    iget p2, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
    const/4 v2, -1
    if-ne p2, v2, :L1
  .line 1587
    invoke-direct { p0, p1, v0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->recycleViewsFromEnd(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)V
    return-void
  :L1
  .line 1589
    invoke-direct { p0, p1, v0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->recycleViewsFromStart(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)V
  :L2
    return-void
.end method

.method private recycleChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)V
  .registers 4
    if-ne p2, p3, :L0
    goto :L3
  :L0
    if-le p3, p2, :L2
    add-int/lit8 p3, p3, -1
  :L1
    if-lt p3, p2, :L3
  .line 1464
    invoke-virtual { p0, p3, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->removeAndRecycleViewAt(ILandroidx/recyclerview/widget/RecyclerView$Recycler;)V
    add-int/lit8 p3, p3, -1
    goto :L1
  :L2
    if-le p2, p3, :L3
  .line 1468
    invoke-virtual { p0, p2, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->removeAndRecycleViewAt(ILandroidx/recyclerview/widget/RecyclerView$Recycler;)V
    add-int/lit8 p2, p2, -1
    goto :L2
  :L3
    return-void
.end method

.method private recycleViewsFromEnd(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)V
  .registers 8
  .line 1537
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    if-gez p2, :L0
    goto :L8
  :L0
  .line 1545
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEnd()I
    move-result v1
    sub-int/2addr v1, p2
    add-int/2addr v1, p3
  .line 1546
    iget-boolean p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz p2, :L4
    const/4 p2, 0
    move p3, p2
  :L1
    if-ge p3, v0, :L8
  .line 1548
    invoke-virtual { p0, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 1549
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v3
    if-lt v3, v1, :L3
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1550
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getTransformedStartWithDecoration(Landroid/view/View;)I
    move-result v2
    if-ge v2, v1, :L2
    goto :L3
  :L2
    add-int/lit8 p3, p3, 1
    goto :L1
  :L3
  .line 1552
    invoke-direct { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->recycleChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)V
    return-void
  :L4
    add-int/lit8 v0, v0, -1
    move p2, v0
  :L5
    if-ltz p2, :L8
  .line 1558
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object p3
  .line 1559
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2, p3 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v2
    if-lt v2, v1, :L7
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1560
    invoke-virtual { v2, p3 }, Landroidx/recyclerview/widget/OrientationHelper;->getTransformedStartWithDecoration(Landroid/view/View;)I
    move-result p3
    if-ge p3, v1, :L6
    goto :L7
  :L6
    add-int/lit8 p2, p2, -1
    goto :L5
  :L7
  .line 1562
    invoke-direct { p0, p1, v0, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->recycleChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)V
  :L8
    return-void
.end method

.method private recycleViewsFromStart(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)V
  .registers 8
    if-gez p2, :L0
    goto :L8
  :L0
    sub-int/2addr p2, p3
  .line 1497
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result p3
  .line 1498
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v0, :L4
    add-int/lit8 p3, p3, -1
    move v0, p3
  :L1
    if-ltz v0, :L8
  .line 1500
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 1501
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v2
    if-gt v2, p2, :L3
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1502
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getTransformedEndWithDecoration(Landroid/view/View;)I
    move-result v1
    if-le v1, p2, :L2
    goto :L3
  :L2
    add-int/lit8 v0, v0, -1
    goto :L1
  :L3
  .line 1504
    invoke-direct { p0, p1, p3, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->recycleChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)V
    return-void
  :L4
    const/4 v0, 0
    move v1, v0
  :L5
    if-ge v1, p3, :L8
  .line 1510
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 1511
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v3
    if-gt v3, p2, :L7
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1512
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getTransformedEndWithDecoration(Landroid/view/View;)I
    move-result v2
    if-le v2, p2, :L6
    goto :L7
  :L6
    add-int/lit8 v1, v1, 1
    goto :L5
  :L7
  .line 1514
    invoke-direct { p0, p1, v0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->recycleChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)V
  :L8
    return-void
.end method

.method private resolveShouldLayoutReverse()V
  .registers 3
  .line 380
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    const/4 v1, 1
    if-eq v0, v1, :L1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->isLayoutRTL()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 383
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReverseLayout:Z
    xor-int/2addr v0, v1
    iput-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    return-void
  :L1
  .line 381
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReverseLayout:Z
    iput-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    return-void
.end method

.method private updateAnchorFromChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)Z
  .registers 9
  .line 858
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 861
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getFocusedChild()Landroid/view/View;
    move-result-object v0
    const/4 v2, 1
    if-eqz v0, :L1
  .line 862
    invoke-virtual { p3, v0, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->isViewValidAsAnchor(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$State;)Z
    move-result v3
    if-eqz v3, :L1
  .line 863
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result p1
    invoke-virtual { p3, v0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->assignFromViewAndKeepVisibleRect(Landroid/view/View;I)V
    return v2
  :L1
  .line 866
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLastStackFromEnd:Z
    iget-boolean v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
    if-eq v0, v3, :L2
    return v1
  :L2
  .line 869
    iget-boolean v0, p3, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    iget-boolean v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
  .line 870
    invoke-virtual { p0, p1, p2, v0, v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findReferenceChild(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;ZZ)Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L9
  .line 876
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    invoke-virtual { p3, p1, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->assignFromView(Landroid/view/View;I)V
  .line 879
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result p2
    if-nez p2, :L8
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->supportsPredictiveItemAnimations()Z
    move-result p2
    if-eqz p2, :L8
  .line 881
    iget-object p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result p2
  .line 882
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result p1
  .line 883
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v0
  .line 884
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v3
    if-gt p1, v0, :L3
    if-ge p2, v0, :L3
    move v4, v2
    goto :L4
  :L3
    move v4, v1
  :L4
    if-lt p2, v3, :L5
    if-le p1, v3, :L5
    move v1, v2
  :L5
    if-nez v4, :L6
    if-eqz v1, :L8
  :L6
  .line 890
    iget-boolean p1, p3, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    if-eqz p1, :L7
    move v0, v3
  :L7
    iput v0, p3, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mCoordinate:I
  :L8
    return v2
  :L9
    return v1
.end method

.method private updateAnchorFromPendingData(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)Z
  .registers 7
  .line 903
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L20
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    const/4 v2, -1
    if-ne v0, v2, :L0
    goto/16 :L20
  :L0
    const/high16 v3, -32768
    if-ltz v0, :L19
  .line 907
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result p1
    if-lt v0, p1, :L1
    goto/16 :L19
  :L1
  .line 918
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    iput p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mPosition:I
  .line 919
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    const/4 v0, 1
    if-eqz p1, :L4
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->hasValidAnchor()Z
    move-result p1
    if-eqz p1, :L4
  .line 922
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    iget-boolean p1, p1, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorLayoutFromEnd:Z
    iput-boolean p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
  .line 923
    iget-boolean p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    if-eqz p1, :L2
  .line 924
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result p1
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    iget v1, v1, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorOffset:I
    sub-int/2addr p1, v1
    iput p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mCoordinate:I
    goto :L3
  :L2
  .line 927
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result p1
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    iget v1, v1, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorOffset:I
    add-int/2addr p1, v1
    iput p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mCoordinate:I
  :L3
    return v0
  :L4
  .line 933
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
    if-ne p1, v3, :L16
  .line 934
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L10
  .line 936
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v2
  .line 937
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result v3
    if-le v2, v3, :L5
  .line 939
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->assignCoordinateFromPadding()V
    return v0
  :L5
  .line 942
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v2
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 943
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v3
    sub-int/2addr v2, v3
    if-gez v2, :L6
  .line 945
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result p1
    iput p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mCoordinate:I
  .line 946
    iput-boolean v1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    return v0
  :L6
  .line 949
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v1
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 950
    invoke-virtual { v2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v2
    sub-int/2addr v1, v2
    if-gez v1, :L7
  .line 952
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result p1
    iput p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mCoordinate:I
  .line 953
    iput-boolean v0, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    return v0
  :L7
  .line 956
    iget-boolean v1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    if-eqz v1, :L8
  .line 957
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result p1
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 958
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpaceChange()I
    move-result v1
    add-int/2addr p1, v1
    goto :L9
  :L8
  .line 959
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result p1
  :L9
    iput p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mCoordinate:I
    goto :L15
  :L10
  .line 961
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result p1
    if-lez p1, :L14
  .line 963
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result p1
  .line 964
    iget v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    if-ge v2, p1, :L11
    move p1, v0
    goto :L12
  :L11
    move p1, v1
  :L12
    iget-boolean v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-ne p1, v2, :L13
    move v1, v0
  :L13
    iput-boolean v1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
  :L14
  .line 967
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->assignCoordinateFromPadding()V
  :L15
    return v0
  :L16
  .line 972
    iget-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    iput-boolean p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
  .line 974
    iget-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz p1, :L17
  .line 975
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result p1
    iget v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
    sub-int/2addr p1, v1
    iput p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mCoordinate:I
    goto :L18
  :L17
  .line 978
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result p1
    iget v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
    add-int/2addr p1, v1
    iput p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mCoordinate:I
  :L18
    return v0
  :L19
  .line 908
    iput v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
  .line 909
    iput v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
  :L20
    return v1
.end method

.method private updateAnchorInfoForLayout(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)V
  .registers 5
  .line 830
    invoke-direct { p0, p2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateAnchorFromPendingData(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 837
    invoke-direct { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateAnchorFromChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)Z
    move-result p1
    if-eqz p1, :L2
  :L1
    return-void
  :L2
  .line 846
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->assignCoordinateFromPadding()V
  .line 847
    iget-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
    if-eqz p1, :L3
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result p1
    add-int/lit8 p1, p1, -1
    goto :L4
  :L3
    const/4 p1, 0
  :L4
    iput p1, p3, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mPosition:I
    return-void
.end method

.method private updateLayoutState(IIZLandroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 9
  .line 1263
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->resolveIsInfinite()Z
    move-result v1
    iput-boolean v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mInfinite:Z
  .line 1264
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput p1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
  .line 1265
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReusableIntPair:[I
    const/4 v1, 0
    aput v1, v0, v1
    const/4 v2, 1
  .line 1266
    aput v1, v0, v2
  .line 1267
    invoke-virtual { p0, p4, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->calculateExtraLayoutSpace(Landroidx/recyclerview/widget/RecyclerView$State;[I)V
  .line 1268
    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReusableIntPair:[I
    aget p4, p4, v1
    invoke-static { v1, p4 }, Ljava/lang/Math;->max(II)I
    move-result p4
  .line 1269
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReusableIntPair:[I
    aget v0, v0, v2
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    if-ne p1, v2, :L0
    move v1, v2
  :L0
  .line 1271
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    if-eqz v1, :L1
    move v3, v0
    goto :L2
  :L1
    move v3, p4
  :L2
    iput v3, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 1272
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    if-eqz v1, :L3
    goto :L4
  :L3
    move p4, v0
  :L4
    iput p4, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mNoRecycleSpace:I
    const/4 p1, -1
    if-eqz v1, :L6
  .line 1275
    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v0, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndPadding()I
    move-result v1
    add-int/2addr v0, v1
    iput v0, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 1277
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildClosestToEnd()Landroid/view/View;
    move-result-object p4
  .line 1279
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v1, :L5
    move v2, p1
  :L5
  .line 1280
    iput v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mItemDirection:I
  .line 1281
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v1, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mItemDirection:I
    add-int/2addr v0, v1
    iput v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
  .line 1282
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0, p4 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v0
    iput v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 1284
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1, p4 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result p1
    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1285
    invoke-virtual { p4 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result p4
    sub-int/2addr p1, p4
    goto :L9
  :L6
  .line 1288
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildClosestToStart()Landroid/view/View;
    move-result-object p4
  .line 1289
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v3
    add-int/2addr v1, v3
    iput v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 1290
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v1, :L7
    goto :L8
  :L7
    move v2, p1
  :L8
  .line 1291
    iput v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mItemDirection:I
  .line 1292
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v1, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mItemDirection:I
    add-int/2addr v0, v1
    iput v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
  .line 1293
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0, p4 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v0
    iput v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 1294
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1, p4 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result p1
    neg-int p1, p1
    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1295
    invoke-virtual { p4 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result p4
    add-int/2addr p1, p4
  :L9
  .line 1297
    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput p2, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    if-eqz p3, :L10
  .line 1299
    iget-object p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget p3, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    sub-int/2addr p3, p1
    iput p3, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
  :L10
  .line 1301
    iget-object p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
    return-void
.end method

.method private updateLayoutStateToFillEnd(II)V
  .registers 6
  .line 1039
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v1
    sub-int/2addr v1, p2
    iput v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
  .line 1040
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    const/4 v2, 1
    if-eqz v1, :L0
    const/4 v1, -1
    goto :L1
  :L0
    move v1, v2
  :L1
  .line 1041
    iput v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mItemDirection:I
  .line 1042
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput p1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
  .line 1043
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v2, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
  .line 1044
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput p2, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 1045
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    const/high16 p2, -32768
    iput p2, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
    return-void
.end method

.method private updateLayoutStateToFillEnd(Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)V
  .registers 3
  .line 1035
    iget v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mPosition:I
    iget p1, p1, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mCoordinate:I
    invoke-direct { p0, v0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutStateToFillEnd(II)V
    return-void
.end method

.method private updateLayoutStateToFillStart(II)V
  .registers 5
  .line 1053
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v1
    sub-int v1, p2, v1
    iput v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
  .line 1054
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput p1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
  .line 1055
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    const/4 v1, -1
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    move v0, v1
  :L1
  .line 1056
    iput v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mItemDirection:I
  .line 1057
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v1, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
  .line 1058
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput p2, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 1059
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    const/high16 p2, -32768
    iput p2, p1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
    return-void
.end method

.method private updateLayoutStateToFillStart(Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)V
  .registers 3
  .line 1049
    iget v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mPosition:I
    iget p1, p1, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mCoordinate:I
    invoke-direct { p0, v0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutStateToFillStart(II)V
    return-void
.end method

.method public assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .registers 3
  .line 1444
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    if-nez v0, :L0
  .line 1445
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  :L0
    return-void
.end method

.method protected calculateExtraLayoutSpace(Landroidx/recyclerview/widget/RecyclerView$State;[I)V
  .registers 6
  .line 507
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getExtraLayoutSpace(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
  .line 508
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
    const/4 v1, -1
    const/4 v2, 0
    if-ne v0, v1, :L0
    move v0, v2
    goto :L1
  :L0
    move v0, p1
    move p1, v2
  :L1
  .line 514
    aput p1, p2, v2
    const/4 p1, 1
  .line 515
    aput v0, p2, p1
    return-void
.end method

.method public canScrollHorizontally()Z
  .registers 2
  .line 313
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public canScrollVertically()Z
  .registers 3
  .line 321
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    return v1
  :L0
    const/4 v0, 0
    return v0
.end method

.method public collectAdjacentPrefetchPositions(IILandroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V
  .registers 6
  .line 1402
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-nez v0, :L0
    goto :L1
  :L0
    move p1, p2
  :L1
  .line 1403
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result p2
    if-eqz p2, :L5
    if-nez p1, :L2
    goto :L5
  :L2
  .line 1408
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
    const/4 p2, 1
    if-lez p1, :L3
    move v0, p2
    goto :L4
  :L3
    const/4 v0, -1
  :L4
  .line 1410
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
  .line 1411
    invoke-direct { p0, v0, p1, p2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutState(IIZLandroidx/recyclerview/widget/RecyclerView$State;)V
  .line 1412
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p3, p1, p4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->collectPrefetchPositionsForLayoutState(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V
  :L5
    return-void
.end method

.method public collectInitialPrefetchPositions(ILandroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V
  .registers 8
  .line 1323
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    const/4 v1, -1
    const/4 v2, 0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->hasValidAnchor()Z
    move-result v0
    if-eqz v0, :L0
  .line 1325
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorLayoutFromEnd:Z
  .line 1326
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    iget v3, v3, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorPosition:I
    goto :L2
  :L0
  .line 1328
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->resolveShouldLayoutReverse()V
  .line 1329
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
  .line 1330
    iget v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    if-ne v3, v1, :L2
    if-eqz v0, :L1
    add-int/lit8 v3, p1, -1
    goto :L2
  :L1
    move v3, v2
  :L2
    if-eqz v0, :L3
    goto :L4
  :L3
    const/4 v1, 1
  :L4
    move v0, v2
  :L5
  .line 1341
    iget v4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mInitialPrefetchItemCount:I
    if-ge v0, v4, :L6
    if-ltz v3, :L6
    if-ge v3, p1, :L6
  .line 1343
    invoke-interface { p2, v3, v2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;->addPosition(II)V
    add-int/2addr v3, v1
    add-int/lit8 v0, v0, 1
    goto :L5
  :L6
    return-void
.end method

.method collectPrefetchPositionsForLayoutState(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V
  .registers 5
  .line 1311
    iget v0, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
    if-ltz v0, :L0
  .line 1312
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result p1
    if-ge v0, p1, :L0
    const/4 p1, 0
  .line 1313
    iget p2, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
    invoke-static { p1, p2 }, Ljava/lang/Math;->max(II)I
    move-result p1
    invoke-interface { p3, v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;->addPosition(II)V
  :L0
    return-void
.end method

.method public computeHorizontalScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1176
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->computeScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public computeHorizontalScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1164
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->computeScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public computeHorizontalScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1188
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->computeScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public computeScrollVectorForPosition(I)Landroid/graphics/PointF;
  .registers 5
  .line 531
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
    const/4 v0, 0
  .line 534
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v1
    const/4 v2, 1
    if-ge p1, v1, :L1
    move v0, v2
  :L1
  .line 535
    iget-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eq v0, p1, :L2
    const/4 v2, -1
  :L2
  .line 536
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    const/4 v0, 0
    if-nez p1, :L3
  .line 537
    new-instance p1, Landroid/graphics/PointF;
    int-to-float v1, v2
    invoke-direct { p1, v1, v0 }, Landroid/graphics/PointF;-><init>(FF)V
    return-object p1
  :L3
  .line 539
    new-instance p1, Landroid/graphics/PointF;
    int-to-float v1, v2
    invoke-direct { p1, v0, v1 }, Landroid/graphics/PointF;-><init>(FF)V
    return-object p1
.end method

.method public computeVerticalScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1182
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->computeScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public computeVerticalScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1170
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->computeScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public computeVerticalScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1194
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->computeScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method convertFocusDirectionToLayoutDirection(I)I
  .registers 6
    const/4 v0, -1
    const/4 v1, 1
    if-eq p1, v1, :L11
    const/4 v2, 2
    if-eq p1, v2, :L8
    const/16 v2, 17
    const/high16 v3, -32768
    if-eq p1, v2, :L6
    const/16 v2, 33
    if-eq p1, v2, :L4
    const/16 v0, 66
    if-eq p1, v0, :L2
    const/16 v0, 130
    if-eq p1, v0, :L0
    return v3
  :L0
  .line 1772
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-ne p1, v1, :L1
    return v1
  :L1
    return v3
  :L2
  .line 1778
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-nez p1, :L3
    return v1
  :L3
    return v3
  :L4
  .line 1769
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-ne p1, v1, :L5
    return v0
  :L5
    return v3
  :L6
  .line 1775
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-nez p1, :L7
    return v0
  :L7
    return v3
  :L8
  .line 1761
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-ne p1, v1, :L9
    return v1
  :L9
  .line 1763
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->isLayoutRTL()Z
    move-result p1
    if-eqz p1, :L10
    return v0
  :L10
    return v1
  :L11
  .line 1753
    iget p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-ne p1, v1, :L12
    return v0
  :L12
  .line 1755
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->isLayoutRTL()Z
    move-result p1
    if-eqz p1, :L13
    return v1
  :L13
    return v0
.end method

.method createLayoutState()Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
  .registers 2
  .line 1079
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;-><init>()V
    return-object v0
.end method

.method ensureLayoutState()V
  .registers 2
  .line 1068
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    if-nez v0, :L0
  .line 1069
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->createLayoutState()Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    move-result-object v0
    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
  :L0
    return-void
.end method

.method fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  .registers 12
  .line 1607
    iget v0, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
  .line 1608
    iget v1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
    const/high16 v2, -32768
    if-eq v1, v2, :L1
  .line 1610
    iget v1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    if-gez v1, :L0
  .line 1611
    iget v1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
    iget v3, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    add-int/2addr v1, v3
    iput v1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
  :L0
  .line 1613
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->recycleByLayoutState(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;)V
  :L1
  .line 1615
    iget v1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    iget v3, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
    add-int/2addr v1, v3
  .line 1616
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutChunkResult:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;
  :L2
  .line 1617
    iget-boolean v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mInfinite:Z
    if-nez v4, :L3
    if-lez v1, :L9
  :L3
    invoke-virtual { p2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->hasMore(Landroidx/recyclerview/widget/RecyclerView$State;)Z
    move-result v4
    if-eqz v4, :L9
  .line 1618
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->resetInternal()V
  .line 1622
    invoke-virtual { p0, p1, p3, p2, v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->layoutChunk(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;)V
  .line 1626
    iget-boolean v4, v3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mFinished:Z
    if-eqz v4, :L4
    goto :L9
  :L4
  .line 1629
    iget v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
    iget v5, v3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mConsumed:I
    iget v6, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
    mul-int/2addr v5, v6
    add-int/2addr v4, v5
    iput v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 1636
    iget-boolean v4, v3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mIgnoreConsumed:Z
    if-eqz v4, :L5
    iget-object v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrapList:Ljava/util/List;
    if-nez v4, :L5
  .line 1637
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v4
    if-nez v4, :L6
  :L5
  .line 1638
    iget v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    iget v5, v3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mConsumed:I
    sub-int/2addr v4, v5
    iput v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
  .line 1640
    iget v4, v3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mConsumed:I
    sub-int/2addr v1, v4
  :L6
  .line 1643
    iget v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
    if-eq v4, v2, :L8
  .line 1644
    iget v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
    iget v5, v3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mConsumed:I
    add-int/2addr v4, v5
    iput v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
  .line 1645
    iget v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    if-gez v4, :L7
  .line 1646
    iget v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
    iget v5, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    add-int/2addr v4, v5
    iput v4, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
  :L7
  .line 1648
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->recycleByLayoutState(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;)V
  :L8
    if-eqz p4, :L2
  .line 1650
    iget-boolean v4, v3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mFocusable:Z
    if-eqz v4, :L2
  :L9
  .line 1657
    iget p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    sub-int/2addr v0, p1
    return v0
.end method

.method public findFirstCompletelyVisibleItemPosition()I
  .registers 4
  .line 1998
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    invoke-virtual { p0, v2, v0, v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findOneVisibleChild(IIZZ)Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, -1
    return v0
  :L0
  .line 1999
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    return v0
.end method

.method findFirstVisibleChildClosestToEnd(ZZ)Landroid/view/View;
  .registers 5
  .line 1836
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v0, :L0
    const/4 v0, 0
  .line 1837
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v1
    invoke-virtual { p0, v0, v1, p1, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findOneVisibleChild(IIZZ)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L0
  .line 1840
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    const/4 v1, -1
    invoke-virtual { p0, v0, v1, p1, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findOneVisibleChild(IIZZ)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method findFirstVisibleChildClosestToStart(ZZ)Landroid/view/View;
  .registers 5
  .line 1818
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v0, :L0
  .line 1819
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
    const/4 v1, -1
    invoke-virtual { p0, v0, v1, p1, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findOneVisibleChild(IIZZ)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L0
    const/4 v0, 0
  .line 1822
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v1
    invoke-virtual { p0, v0, v1, p1, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findOneVisibleChild(IIZZ)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method public findFirstVisibleItemPosition()I
  .registers 4
  .line 1981
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    invoke-virtual { p0, v2, v0, v2, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findOneVisibleChild(IIZZ)Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, -1
    return v0
  :L0
  .line 1982
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    return v0
.end method

.method public findLastCompletelyVisibleItemPosition()I
  .registers 5
  .line 2038
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 1
    sub-int/2addr v0, v1
    const/4 v2, 0
    const/4 v3, -1
    invoke-virtual { p0, v0, v3, v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findOneVisibleChild(IIZZ)Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
    return v3
  :L0
  .line 2039
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    return v0
.end method

.method public findLastVisibleItemPosition()I
  .registers 5
  .line 2021
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 1
    sub-int/2addr v0, v1
    const/4 v2, 0
    const/4 v3, -1
    invoke-virtual { p0, v0, v3, v2, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findOneVisibleChild(IIZZ)Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
    return v3
  :L0
  .line 2022
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    return v0
.end method

.method findOnePartiallyOrCompletelyInvisibleChild(II)Landroid/view/View;
  .registers 6
  .line 2070
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
    if-le p2, p1, :L0
    goto :L1
  :L0
    if-ge p2, p1, :L5
  :L1
  .line 2077
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v0
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 2078
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v1
    if-ge v0, v1, :L2
    const/16 v0, 16644
    const/16 v1, 16388
    goto :L3
  :L2
    const/16 v0, 4161
    const/16 v1, 4097
  :L3
  .line 2089
    iget v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-nez v2, :L4
  .line 2090
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mHorizontalBoundCheck:Landroidx/recyclerview/widget/ViewBoundsCheck;
    invoke-virtual { v2, p1, p2, v0, v1 }, Landroidx/recyclerview/widget/ViewBoundsCheck;->findOneViewWithinBoundFlags(IIII)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L4
  .line 2092
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mVerticalBoundCheck:Landroidx/recyclerview/widget/ViewBoundsCheck;
    invoke-virtual { v2, p1, p2, v0, v1 }, Landroidx/recyclerview/widget/ViewBoundsCheck;->findOneViewWithinBoundFlags(IIII)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L5
  .line 2073
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method findOneVisibleChild(IIZZ)Landroid/view/View;
  .registers 6
  .line 2048
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
    const/16 v0, 320
    if-eqz p3, :L0
    const/16 p3, 24579
    goto :L1
  :L0
    move p3, v0
  :L1
    if-eqz p4, :L2
    goto :L3
  :L2
    const/4 v0, 0
  :L3
  .line 2062
    iget p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-nez p4, :L4
  .line 2063
    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mHorizontalBoundCheck:Landroidx/recyclerview/widget/ViewBoundsCheck;
    invoke-virtual { p4, p1, p2, p3, v0 }, Landroidx/recyclerview/widget/ViewBoundsCheck;->findOneViewWithinBoundFlags(IIII)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L4
  .line 2065
    iget-object p4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mVerticalBoundCheck:Landroidx/recyclerview/widget/ViewBoundsCheck;
    invoke-virtual { p4, p1, p2, p3, v0 }, Landroidx/recyclerview/widget/ViewBoundsCheck;->findOneViewWithinBoundFlags(IIII)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method findReferenceChild(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;ZZ)Landroid/view/View;
  .registers 21
    move-object/from16 v0, p0
  .line 1868
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
  .line 1872
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v1
    const/4 v2, 0
    const/4 v3, 1
    if-eqz p4, :L0
  .line 1875
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v1
    sub-int/2addr v1, v3
    const/4 v4, -1
    move v5, v4
    goto :L1
  :L0
    move v4, v1
    move v1, v2
    move v5, v3
  :L1
  .line 1880
    invoke-virtual/range { p2 .. p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v6
  .line 1882
    iget-object v7, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v7 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v7
  .line 1883
    iget-object v8, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v8 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v8
    const/4 v9, 0
    move-object v10, v9
    move-object v11, v10
  :L2
    if-eq v1, v4, :L16
  .line 1890
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v12
  .line 1891
    invoke-virtual { v0, v12 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v13
  .line 1892
    iget-object v14, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v14, v12 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v14
  .line 1893
    iget-object v15, v0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v15, v12 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v15
    if-ltz v13, :L15
    if-ge v13, v6, :L15
  .line 1895
    invoke-virtual { v12 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v13
    check-cast v13, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    invoke-virtual { v13 }, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->isItemRemoved()Z
    move-result v13
    if-eqz v13, :L3
    if-nez v11, :L15
    move-object v11, v12
    goto :L15
  :L3
    if-gt v15, v7, :L4
    if-ge v14, v7, :L4
    move v13, v3
    goto :L5
  :L4
    move v13, v2
  :L5
    if-lt v14, v8, :L6
    if-le v15, v8, :L6
    move v14, v3
    goto :L7
  :L6
    move v14, v2
  :L7
    if-nez v13, :L9
    if-eqz v14, :L8
    goto :L9
  :L8
    return-object v12
  :L9
    if-eqz p3, :L11
    if-eqz v14, :L10
    goto :L12
  :L10
    if-nez v9, :L15
    goto :L14
  :L11
    if-eqz v13, :L13
  :L12
    move-object v10, v12
    goto :L15
  :L13
    if-nez v9, :L15
  :L14
    move-object v9, v12
  :L15
    add-int/2addr v1, v5
    goto :L2
  :L16
    if-eqz v9, :L17
    return-object v9
  :L17
    if-eqz v10, :L18
    return-object v10
  :L18
    return-object v11
.end method

.method public findViewByPosition(I)Landroid/view/View;
  .registers 4
  .line 426
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
    const/4 v1, 0
  .line 430
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v1
    sub-int v1, p1, v1
    if-ltz v1, :L1
    if-ge v1, v0, :L1
  .line 433
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 434
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v1
    if-ne v1, p1, :L1
    return-object v0
  :L1
  .line 439
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method public generateDefaultLayoutParams()Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .registers 3
  .line 211
    new-instance v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    const/4 v1, -2
    invoke-direct { v0, v1, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;-><init>(II)V
    return-object v0
.end method

.method protected getExtraLayoutSpace(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 466
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->hasTargetScrollPosition()Z
    move-result p1
    if-eqz p1, :L0
  .line 467
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public getInitialPrefetchItemCount()I
  .registers 2
  .line 1395
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mInitialPrefetchItemCount:I
    return v0
.end method

.method public getOrientation()I
  .registers 2
  .line 348
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    return v0
.end method

.method public getRecycleChildrenOnDetach()Z
  .registers 2
  .line 223
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mRecycleChildrenOnDetach:Z
    return v0
.end method

.method public getReverseLayout()Z
  .registers 2
  .line 394
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReverseLayout:Z
    return v0
.end method

.method public getStackFromEnd()Z
  .registers 2
  .line 337
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
    return v0
.end method

.method public isAutoMeasureEnabled()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method protected isLayoutRTL()Z
  .registers 3
  .line 1064
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
    return v1
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isSmoothScrollbarEnabled()Z
  .registers 2
  .line 1257
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    return v0
.end method

.method layoutChunk(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;)V
  .registers 11
  .line 1662
    invoke-virtual { p3, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->next(Landroidx/recyclerview/widget/RecyclerView$Recycler;)Landroid/view/View;
    move-result-object v1
    const/4 p1, 1
    if-nez v1, :L0
  .line 1669
    iput-boolean p1, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mFinished:Z
    return-void
  :L0
  .line 1672
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    check-cast p2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 1673
    iget-object v0, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrapList:Ljava/util/List;
    const/4 v2, -1
    const/4 v3, 0
    if-nez v0, :L4
  .line 1674
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    iget v4, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
    if-ne v4, v2, :L1
    move v4, p1
    goto :L2
  :L1
    move v4, v3
  :L2
    if-ne v0, v4, :L3
  .line 1676
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->addView(Landroid/view/View;)V
    goto :L8
  :L3
  .line 1678
    invoke-virtual { p0, v1, v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->addView(Landroid/view/View;I)V
    goto :L8
  :L4
  .line 1681
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    iget v4, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
    if-ne v4, v2, :L5
    move v4, p1
    goto :L6
  :L5
    move v4, v3
  :L6
    if-ne v0, v4, :L7
  .line 1683
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->addDisappearingView(Landroid/view/View;)V
    goto :L8
  :L7
  .line 1685
    invoke-virtual { p0, v1, v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->addDisappearingView(Landroid/view/View;I)V
  :L8
  .line 1688
    invoke-virtual { p0, v1, v3, v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->measureChildWithMargins(Landroid/view/View;II)V
  .line 1689
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v0
    iput v0, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mConsumed:I
  .line 1691
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-ne v0, p1, :L12
  .line 1692
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->isLayoutRTL()Z
    move-result v0
    if-eqz v0, :L9
  .line 1693
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPaddingRight()I
    move-result v3
    sub-int/2addr v0, v3
  .line 1694
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurementInOther(Landroid/view/View;)I
    move-result v3
    sub-int v3, v0, v3
    goto :L10
  :L9
  .line 1696
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPaddingLeft()I
    move-result v3
  .line 1697
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurementInOther(Landroid/view/View;)I
    move-result v0
    add-int/2addr v0, v3
  :L10
  .line 1699
    iget v4, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
    if-ne v4, v2, :L11
  .line 1700
    iget v2, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 1701
    iget p3, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
    iget v4, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mConsumed:I
    sub-int/2addr p3, v4
    move v4, v0
    move v5, v2
    move v2, v3
    move-object v0, p0
    move v3, p3
    goto :L16
  :L11
  .line 1703
    iget v2, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 1704
    iget p3, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
    iget v4, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mConsumed:I
    add-int/2addr p3, v4
    move v4, v3
    move v3, v2
    move v2, v4
    move v5, p3
    move v4, v0
    goto :L15
  :L12
  .line 1707
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPaddingTop()I
    move-result v0
  .line 1708
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurementInOther(Landroid/view/View;)I
    move-result v3
    add-int/2addr v3, v0
  .line 1710
    iget v4, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
    if-ne v4, v2, :L13
  .line 1711
    iget v2, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 1712
    iget p3, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
    iget v4, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mConsumed:I
    sub-int/2addr p3, v4
    move v4, v2
    move v5, v3
    move v2, p3
    goto :L14
  :L13
  .line 1714
    iget v2, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 1715
    iget p3, p3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
    iget v4, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mConsumed:I
    add-int/2addr p3, v4
    move v4, p3
    move v5, v3
  :L14
    move v3, v0
  :L15
    move-object v0, p0
  :L16
  .line 1720
    invoke-virtual/range { v0 .. v5 }, Landroidx/recyclerview/widget/LinearLayoutManager;->layoutDecoratedWithMargins(Landroid/view/View;IIII)V
  .line 1727
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->isItemRemoved()Z
    move-result p3
    if-nez p3, :L17
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->isItemChanged()Z
    move-result p2
    if-eqz p2, :L18
  :L17
  .line 1728
    iput-boolean p1, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mIgnoreConsumed:Z
  :L18
  .line 1730
    invoke-virtual { v1 }, Landroid/view/View;->hasFocusable()Z
    move-result p1
    iput-boolean p1, p4, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutChunkResult;->mFocusable:Z
    return-void
.end method

.method onAnchorReady(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;I)V
  .registers 5
    return-void
.end method

.method public onDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .registers 3
  .line 246
    invoke-super { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .line 247
    iget-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mRecycleChildrenOnDetach:Z
    if-eqz p1, :L0
  .line 248
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->removeAndRecycleAllViews(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .line 249
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->clear()V
  :L0
    return-void
.end method

.method public onFocusSearchFailed(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)Landroid/view/View;
  .registers 8
  .line 2100
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->resolveShouldLayoutReverse()V
  .line 2101
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result p1
    const/4 v0, 0
    if-nez p1, :L0
    return-object v0
  :L0
  .line 2105
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->convertFocusDirectionToLayoutDirection(I)I
    move-result p1
    const/high16 p2, -32768
    if-ne p1, p2, :L1
    return-object v0
  :L1
  .line 2109
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
  .line 2110
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result v1
    int-to-float v1, v1
    const v2, 1051372203
    mul-float/2addr v1, v2
    float-to-int v1, v1
    const/4 v2, 0
  .line 2111
    invoke-direct { p0, p1, v1, v2, p4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutState(IIZLandroidx/recyclerview/widget/RecyclerView$State;)V
  .line 2112
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput p2, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
  .line 2113
    iget-object p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput-boolean v2, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mRecycle:Z
  .line 2114
    iget-object p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    const/4 v1, 1
    invoke-virtual { p0, p3, p2, p4, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
    const/4 p2, -1
    if-ne p1, p2, :L2
  .line 2122
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findPartiallyOrCompletelyInvisibleChildClosestToStart()Landroid/view/View;
    move-result-object p3
    goto :L3
  :L2
  .line 2124
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findPartiallyOrCompletelyInvisibleChildClosestToEnd()Landroid/view/View;
    move-result-object p3
  :L3
    if-ne p1, p2, :L4
  .line 2130
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildClosestToStart()Landroid/view/View;
    move-result-object p1
    goto :L5
  :L4
  .line 2132
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildClosestToEnd()Landroid/view/View;
    move-result-object p1
  :L5
  .line 2134
    invoke-virtual { p1 }, Landroid/view/View;->hasFocusable()Z
    move-result p2
    if-eqz p2, :L7
    if-nez p3, :L6
    return-object v0
  :L6
    return-object p1
  :L7
    return-object p3
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 3
  .line 256
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .line 257
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    if-lez v0, :L0
  .line 258
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setFromIndex(I)V
  .line 259
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setToIndex(I)V
  :L0
    return-void
.end method

.method public onLayoutChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 11
  .line 559
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    const/4 v1, -1
    if-nez v0, :L0
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    if-eq v0, v1, :L1
  :L0
  .line 560
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v0
    if-nez v0, :L1
  .line 561
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->removeAndRecycleAllViews(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
    return-void
  :L1
  .line 565
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->hasValidAnchor()Z
    move-result v0
    if-eqz v0, :L2
  .line 566
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    iget v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorPosition:I
    iput v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
  :L2
  .line 569
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
  .line 570
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    const/4 v2, 0
    iput-boolean v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mRecycle:Z
  .line 572
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->resolveShouldLayoutReverse()V
  .line 574
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getFocusedChild()Landroid/view/View;
    move-result-object v0
  .line 575
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    iget-boolean v3, v3, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mValid:Z
    const/4 v4, 1
    if-eqz v3, :L5
    iget v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    if-ne v3, v1, :L5
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    if-eqz v3, :L3
    goto :L5
  :L3
    if-eqz v0, :L6
  .line 582
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3, v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v3
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 583
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v5
    if-ge v3, v5, :L4
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 584
    invoke-virtual { v3, v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v3
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 585
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v5
    if-gt v3, v5, :L6
  :L4
  .line 597
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v5
    invoke-virtual { v3, v0, v5 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->assignFromViewAndKeepVisibleRect(Landroid/view/View;I)V
    goto :L6
  :L5
  .line 577
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->reset()V
  .line 578
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    iget-boolean v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    iget-boolean v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
    xor-int/2addr v3, v5
    iput-boolean v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
  .line 580
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-direct { p0, p1, p2, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateAnchorInfoForLayout(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)V
  .line 581
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    iput-boolean v4, v0, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mValid:Z
  :L6
  .line 606
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLastScrollDelta:I
    if-ltz v3, :L7
    move v3, v4
    goto :L8
  :L7
    move v3, v1
  :L8
  .line 607
    iput v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLayoutDirection:I
  .line 608
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReusableIntPair:[I
    aput v2, v0, v2
  .line 609
    aput v2, v0, v4
  .line 610
    invoke-virtual { p0, p2, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->calculateExtraLayoutSpace(Landroidx/recyclerview/widget/RecyclerView$State;[I)V
  .line 611
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReusableIntPair:[I
    aget v0, v0, v2
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 612
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v3
    add-int/2addr v0, v3
  .line 613
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReusableIntPair:[I
    aget v3, v3, v4
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 614
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndPadding()I
    move-result v5
    add-int/2addr v3, v5
  .line 615
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v5
    if-eqz v5, :L12
    iget v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    if-eq v5, v1, :L12
    iget v6, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
    const/high16 v7, -32768
    if-eq v6, v7, :L12
  .line 620
    invoke-virtual { p0, v5 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object v5
    if-eqz v5, :L12
  .line 624
    iget-boolean v6, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v6, :L9
  .line 625
    iget-object v6, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v6
    iget-object v7, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 626
    invoke-virtual { v7, v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v5
    sub-int/2addr v6, v5
  .line 627
    iget v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
    goto :L10
  :L9
  .line 629
    iget-object v6, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v6, v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v5
    iget-object v6, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 630
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v6
    sub-int/2addr v5, v6
  .line 631
    iget v6, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
  :L10
    sub-int/2addr v6, v5
    if-lez v6, :L11
    add-int/2addr v0, v6
    goto :L12
  :L11
    sub-int/2addr v3, v6
  :L12
  .line 643
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    iget-boolean v5, v5, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    if-eqz v5, :L14
  .line 644
    iget-boolean v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v5, :L15
  :L13
    move v1, v4
    goto :L15
  :L14
  .line 647
    iget-boolean v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v5, :L13
  :L15
  .line 651
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-virtual { p0, p1, p2, v5, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->onAnchorReady(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;I)V
  .line 652
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->detachAndScrapAttachedViews(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .line 653
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->resolveIsInfinite()Z
    move-result v5
    iput-boolean v5, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mInfinite:Z
  .line 654
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v5
    iput-boolean v5, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mIsPreLayout:Z
  .line 657
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v2, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mNoRecycleSpace:I
  .line 658
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    iget-boolean v1, v1, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    if-eqz v1, :L17
  .line 660
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-direct { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutStateToFillStart(Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)V
  .line 661
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v0, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 662
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p1, v0, p2, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  .line 663
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 664
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v1, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
  .line 665
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v5, v5, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    if-lez v5, :L16
  .line 666
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v5, v5, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    add-int/2addr v3, v5
  :L16
  .line 669
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-direct { p0, v5 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutStateToFillEnd(Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)V
  .line 670
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v3, v5, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 671
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v5, v3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
    iget-object v6, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v6, v6, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mItemDirection:I
    add-int/2addr v5, v6
    iput v5, v3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
  .line 672
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p1, v3, p2, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  .line 673
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v3, v3, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 675
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v5, v5, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    if-lez v5, :L19
  .line 677
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v5, v5, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
  .line 678
    invoke-direct { p0, v1, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutStateToFillStart(II)V
  .line 679
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v5, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 680
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p1, v0, p2, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  .line 681
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
    goto :L19
  :L17
  .line 685
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-direct { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutStateToFillEnd(Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)V
  .line 686
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v3, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 687
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p1, v1, p2, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  .line 688
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v3, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 689
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v1, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
  .line 690
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v5, v5, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    if-lez v5, :L18
  .line 691
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v5, v5, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    add-int/2addr v0, v5
  :L18
  .line 694
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-direct { p0, v5 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutStateToFillStart(Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;)V
  .line 695
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v0, v5, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 696
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v5, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
    iget-object v6, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v6, v6, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mItemDirection:I
    add-int/2addr v5, v6
    iput v5, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mCurrentPosition:I
  .line 697
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p1, v0, p2, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  .line 698
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  .line 700
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v5, v5, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
    if-lez v5, :L19
  .line 701
    iget-object v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v5, v5, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mAvailable:I
  .line 703
    invoke-direct { p0, v1, v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutStateToFillEnd(II)V
  .line 704
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput v5, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mExtraFillSpace:I
  .line 705
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    invoke-virtual { p0, p1, v1, p2, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
  .line 706
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v3, v1, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mOffset:I
  :L19
  .line 713
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v1
    if-lez v1, :L22
  .line 717
    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    iget-boolean v5, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
    xor-int/2addr v1, v5
    if-eqz v1, :L20
  .line 718
    invoke-direct { p0, v3, p1, p2, v4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fixLayoutEndGap(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
    move-result v1
    add-int/2addr v0, v1
    add-int/2addr v3, v1
  .line 721
    invoke-direct { p0, v0, p1, p2, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fixLayoutStartGap(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
    move-result v1
    goto :L21
  :L20
  .line 725
    invoke-direct { p0, v0, p1, p2, v4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fixLayoutStartGap(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
    move-result v1
    add-int/2addr v0, v1
    add-int/2addr v3, v1
  .line 728
    invoke-direct { p0, v3, p1, p2, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fixLayoutEndGap(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
    move-result v1
  :L21
    add-int/2addr v0, v1
    add-int/2addr v3, v1
  :L22
  .line 733
    invoke-direct { p0, p1, p2, v0, v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->layoutForPredictiveAnimations(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;II)V
  .line 734
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result p1
    if-nez p1, :L23
  .line 735
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->onLayoutComplete()V
    goto :L24
  :L23
  .line 737
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->reset()V
  :L24
  .line 739
    iget-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
    iput-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLastStackFromEnd:Z
    return-void
.end method

.method public onLayoutCompleted(Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 2
  .line 748
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onLayoutCompleted(Landroidx/recyclerview/widget/RecyclerView$State;)V
    const/4 p1, 0
  .line 749
    iput-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    const/4 p1, -1
  .line 750
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    const/high16 p1, -32768
  .line 751
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
  .line 752
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->reset()V
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 4
  .line 294
    instance-of v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    if-eqz v0, :L1
  .line 295
    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    iput-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
  .line 296
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 297
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->invalidateAnchor()V
  :L0
  .line 299
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->requestLayout()V
  :L1
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
  .registers 5
  .line 266
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    if-eqz v0, :L0
  .line 267
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;-><init>(Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;)V
    return-object v0
  :L0
  .line 269
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;-><init>()V
  .line 270
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v1
    if-lez v1, :L2
  .line 271
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
  .line 272
    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLastStackFromEnd:Z
    iget-boolean v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    xor-int/2addr v1, v2
  .line 273
    iput-boolean v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorLayoutFromEnd:Z
    if-eqz v1, :L1
  .line 275
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildClosestToEnd()Landroid/view/View;
    move-result-object v1
  .line 276
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v2
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 277
    invoke-virtual { v3, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v3
    sub-int/2addr v2, v3
    iput v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorOffset:I
  .line 278
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v1
    iput v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorPosition:I
    return-object v0
  :L1
  .line 280
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildClosestToStart()Landroid/view/View;
    move-result-object v1
  .line 281
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v2
    iput v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorPosition:I
  .line 282
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v1
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 283
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v2
    sub-int/2addr v1, v2
    iput v1, v0, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->mAnchorOffset:I
    return-object v0
  :L2
  .line 286
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->invalidateAnchor()V
    return-object v0
.end method

.method public prepareForDrop(Landroid/view/View;Landroid/view/View;II)V
  .registers 8
  .line 2219
    const-string p3, "Cannot drop a view during a scroll or layout calculation"
    invoke-virtual { p0, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .line 2220
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
  .line 2221
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->resolveShouldLayoutReverse()V
  .line 2222
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result p3
  .line 2223
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result p4
    const/4 v0, 1
    const/4 v1, -1
    if-ge p3, p4, :L0
    move p3, v0
    goto :L1
  :L0
    move p3, v1
  :L1
  .line 2226
    iget-boolean v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    if-eqz v2, :L3
    if-ne p3, v0, :L2
  .line 2228
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 2229
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result p3
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 2230
    invoke-virtual { v0, p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result p2
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 2231
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result p1
    add-int/2addr p2, p1
    sub-int/2addr p3, p2
  .line 2228
    invoke-virtual { p0, p4, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V
    return-void
  :L2
  .line 2233
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 2234
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result p1
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 2235
    invoke-virtual { p3, p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result p2
    sub-int/2addr p1, p2
  .line 2233
    invoke-virtual { p0, p4, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V
    return-void
  :L3
    if-ne p3, v1, :L4
  .line 2239
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1, p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result p1
    invoke-virtual { p0, p4, p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V
    return-void
  :L4
  .line 2241
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 2242
    invoke-virtual { p3, p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result p2
    iget-object p3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 2243
    invoke-virtual { p3, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result p1
    sub-int/2addr p2, p1
  .line 2241
    invoke-virtual { p0, p4, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V
    return-void
.end method

.method resolveIsInfinite()Z
  .registers 2
  .line 1305
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getMode()I
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1306
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getEnd()I
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method scrollBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 9
  .line 1416
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L5
    if-nez p1, :L0
    goto :L5
  :L0
  .line 1419
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->ensureLayoutState()V
  .line 1420
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    const/4 v2, 1
    iput-boolean v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mRecycle:Z
    if-lez p1, :L1
    move v0, v2
    goto :L2
  :L1
    const/4 v0, -1
  :L2
  .line 1422
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v3
  .line 1423
    invoke-direct { p0, v0, v3, v2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->updateLayoutState(IIZLandroidx/recyclerview/widget/RecyclerView$State;)V
  .line 1424
    iget-object v2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iget v2, v2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mScrollingOffset:I
    iget-object v4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
  .line 1425
    invoke-virtual { p0, p2, v4, p3, v1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;Z)I
    move-result p2
    add-int/2addr v2, p2
    if-gez v2, :L3
    return v1
  :L3
    if-le v3, v2, :L4
    mul-int p1, v0, v2
  :L4
  .line 1433
    iget-object p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    neg-int p3, p1
    invoke-virtual { p2, p3 }, Landroidx/recyclerview/widget/OrientationHelper;->offsetChildren(I)V
  .line 1437
    iget-object p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;
    iput p1, p2, Landroidx/recyclerview/widget/LinearLayoutManager$LayoutState;->mLastScrollDelta:I
    return p1
  :L5
    return v1
.end method

.method public scrollHorizontallyBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 6
  .line 1142
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 1145
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public scrollToPosition(I)V
  .registers 2
  .line 1098
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
    const/high16 p1, -32768
  .line 1099
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
  .line 1100
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    if-eqz p1, :L0
  .line 1101
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->invalidateAnchor()V
  :L0
  .line 1103
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->requestLayout()V
    return-void
.end method

.method public scrollToPositionWithOffset(II)V
  .registers 3
  .line 1126
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPosition:I
  .line 1127
    iput p2, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingScrollPositionOffset:I
  .line 1128
    iget-object p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    if-eqz p1, :L0
  .line 1129
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;->invalidateAnchor()V
  :L0
  .line 1131
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->requestLayout()V
    return-void
.end method

.method public scrollVerticallyBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 5
  .line 1155
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 1158
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public setInitialPrefetchItemCount(I)V
  .registers 2
  .line 1380
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mInitialPrefetchItemCount:I
    return-void
.end method

.method public setOrientation(I)V
  .registers 5
    if-eqz p1, :L1
    const/4 v0, 1
    if-ne p1, v0, :L0
    goto :L1
  :L0
  .line 359
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "invalid orientation:"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    const/4 v0, 0
  .line 362
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .line 364
    iget v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
    if-ne p1, v0, :L3
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    if-nez v0, :L2
    goto :L3
  :L2
    return-void
  :L3
  .line 366
    invoke-static { p0, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->createOrientationHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;I)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v0
    iput-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 367
    iget-object v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;
    iput-object v0, v1, Landroidx/recyclerview/widget/LinearLayoutManager$AnchorInfo;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
  .line 368
    iput p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientation:I
  .line 369
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->requestLayout()V
    return-void
.end method

.method public setRecycleChildrenOnDetach(Z)V
  .registers 2
  .line 240
    iput-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mRecycleChildrenOnDetach:Z
    return-void
.end method

.method public setReverseLayout(Z)V
  .registers 3
    const/4 v0, 0
  .line 412
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .line 413
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReverseLayout:Z
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 416
    iput-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mReverseLayout:Z
  .line 417
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->requestLayout()V
    return-void
.end method

.method public setSmoothScrollbarEnabled(Z)V
  .registers 2
  .line 1247
    iput-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mSmoothScrollbarEnabled:Z
    return-void
.end method

.method public setStackFromEnd(Z)V
  .registers 3
    const/4 v0, 0
  .line 328
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .line 329
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 332
    iput-boolean p1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
  .line 333
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->requestLayout()V
    return-void
.end method

.method shouldMeasureTwice()Z
  .registers 3
  .line 1735
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getHeightMode()I
    move-result v0
    const/high16 v1, 16384
    if-eq v0, v1, :L0
  .line 1736
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getWidthMode()I
    move-result v0
    if-eq v0, v1, :L0
  .line 1737
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->hasFlexibleChildInBothOrientations()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public smoothScrollToPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V
  .registers 4
  .line 522
    new-instance p2, Landroidx/recyclerview/widget/LinearSmoothScroller;
  .line 523
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-direct { p2, p1 }, Landroidx/recyclerview/widget/LinearSmoothScroller;-><init>(Landroid/content/Context;)V
  .line 524
    invoke-virtual { p2, p3 }, Landroidx/recyclerview/widget/LinearSmoothScroller;->setTargetPosition(I)V
  .line 525
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->startSmoothScroll(Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;)V
    return-void
.end method

.method public supportsPredictiveItemAnimations()Z
  .registers 3
  .line 2209
    iget-object v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/LinearLayoutManager$SavedState;
    if-nez v0, :L0
    iget-boolean v0, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mLastStackFromEnd:Z
    iget-boolean v1, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mStackFromEnd:Z
    if-ne v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method validateChildOrder()V
  .registers 11
  .line 2168
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v1, "validating child count "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "LinearLayoutManager"
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 2169
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 1
    if-ge v0, v1, :L0
    goto/16 :L12
  :L0
    const/4 v0, 0
  .line 2172
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v2
  .line 2173
    iget-object v3, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v3
  .line 2174
    iget-boolean v4, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mShouldReverseLayout:Z
    const-string v5, "detected invalid location"
    const-string v6, "detected invalid position. loc invalid? "
    if-eqz v4, :L6
    move v4, v1
  :L1
  .line 2175
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v7
    if-ge v4, v7, :L12
  .line 2176
    invoke-virtual { p0, v4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v7
  .line 2177
    invoke-virtual { p0, v7 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v8
  .line 2178
    iget-object v9, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v9, v7 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v7
    if-ge v8, v2, :L4
  .line 2180
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->logChildren()V
  .line 2181
    new-instance v2, Ljava/lang/RuntimeException;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    if-ge v7, v3, :L2
    goto :L3
  :L2
    move v1, v0
  :L3
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v2
  :L4
    if-gt v7, v3, :L5
    add-int/lit8 v4, v4, 1
    goto :L1
  :L5
  .line 2185
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->logChildren()V
  .line 2186
    new-instance v0, Ljava/lang/RuntimeException;
    invoke-direct { v0, v5 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
  :L6
    move v4, v1
  :L7
  .line 2190
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildCount()I
    move-result v7
    if-ge v4, v7, :L12
  .line 2191
    invoke-virtual { p0, v4 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v7
  .line 2192
    invoke-virtual { p0, v7 }, Landroidx/recyclerview/widget/LinearLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v8
  .line 2193
    iget-object v9, p0, Landroidx/recyclerview/widget/LinearLayoutManager;->mOrientationHelper:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v9, v7 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v7
    if-ge v8, v2, :L10
  .line 2195
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->logChildren()V
  .line 2196
    new-instance v2, Ljava/lang/RuntimeException;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    if-ge v7, v3, :L8
    goto :L9
  :L8
    move v1, v0
  :L9
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v2
  :L10
    if-lt v7, v3, :L11
    add-int/lit8 v4, v4, 1
    goto :L7
  :L11
  .line 2200
    invoke-direct { p0 }, Landroidx/recyclerview/widget/LinearLayoutManager;->logChildren()V
  .line 2201
    new-instance v0, Ljava/lang/RuntimeException;
    invoke-direct { v0, v5 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
  :L12
    return-void
.end method
