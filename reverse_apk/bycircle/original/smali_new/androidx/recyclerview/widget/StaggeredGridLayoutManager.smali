.class public Landroidx/recyclerview/widget/StaggeredGridLayoutManager;
.super Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
.implements Landroidx/recyclerview/widget/RecyclerView$SmoothScroller$ScrollVectorProvider;
.source "StaggeredGridLayoutManager.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;,
    Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;,
    Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;,
    Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;,
    Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
  }
.end annotation

.field final static DEBUG:Z = false

.field public final static GAP_HANDLING_LAZY:I = 1
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public final static GAP_HANDLING_MOVE_ITEMS_BETWEEN_SPANS:I = 2

.field public final static GAP_HANDLING_NONE:I = 0

.field public final static HORIZONTAL:I = 0

.field final static INVALID_OFFSET:I = 0x80000000

.field private final static MAX_SCROLL_FACTOR:F = 0.33333334F

.field private final static TAG:Ljava/lang/String; = "StaggeredGridLManager"

.field public final static VERTICAL:I = 1

.field private final mAnchorInfo:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;

.field private final mCheckForGapsRunnable:Ljava/lang/Runnable;

.field private mFullSizeSpec:I

.field private mGapStrategy:I

.field private mLaidOutInvalidFullSpan:Z

.field private mLastLayoutFromEnd:Z

.field private mLastLayoutRTL:Z

.field private final mLayoutState:Landroidx/recyclerview/widget/LayoutState;

.field mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;

.field private mOrientation:I

.field private mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;

.field mPendingScrollPosition:I

.field mPendingScrollPositionOffset:I

.field private mPrefetchDistances:[I

.field mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;

.field private mRemainingSpans:Ljava/util/BitSet;

.field mReverseLayout:Z

.field mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;

.field mShouldReverseLayout:Z

.field private mSizePerSpan:I

.field private mSmoothScrollbarEnabled:Z

.field private mSpanCount:I

.field mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;

.field private final mTmpRect:Landroid/graphics/Rect;

.method public constructor <init>(II)V
  .registers 5
  .line 244
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;-><init>()V
    const/4 v0, -1
  .line 106
    iput v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    const/4 v1, 0
  .line 129
    iput-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mReverseLayout:Z
  .line 134
    iput-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
  .line 145
    iput v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    const/high16 v0, -32768
  .line 151
    iput v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPositionOffset:I
  .line 157
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    const/4 v0, 2
  .line 162
    iput v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mGapStrategy:I
  .line 188
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mTmpRect:Landroid/graphics/Rect;
  .line 193
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
    invoke-direct { v0, p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;-><init>(Landroidx/recyclerview/widget/StaggeredGridLayoutManager;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
  .line 201
    iput-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLaidOutInvalidFullSpan:Z
    const/4 v0, 1
  .line 207
    iput-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
  .line 215
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$1;
    invoke-direct { v0, p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$1;-><init>(Landroidx/recyclerview/widget/StaggeredGridLayoutManager;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mCheckForGapsRunnable:Ljava/lang/Runnable;
  .line 245
    iput p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
  .line 246
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setSpanCount(I)V
  .line 247
    new-instance p1, Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { p1 }, Landroidx/recyclerview/widget/LayoutState;-><init>()V
    iput-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
  .line 248
    invoke-direct { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->createOrientationHelpers()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 7
  .line 228
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;-><init>()V
    const/4 v0, -1
  .line 106
    iput v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    const/4 v1, 0
  .line 129
    iput-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mReverseLayout:Z
  .line 134
    iput-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
  .line 145
    iput v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    const/high16 v0, -32768
  .line 151
    iput v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPositionOffset:I
  .line 157
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    const/4 v0, 2
  .line 162
    iput v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mGapStrategy:I
  .line 188
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mTmpRect:Landroid/graphics/Rect;
  .line 193
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
    invoke-direct { v0, p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;-><init>(Landroidx/recyclerview/widget/StaggeredGridLayoutManager;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
  .line 201
    iput-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLaidOutInvalidFullSpan:Z
    const/4 v0, 1
  .line 207
    iput-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
  .line 215
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$1;
    invoke-direct { v0, p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$1;-><init>(Landroidx/recyclerview/widget/StaggeredGridLayoutManager;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mCheckForGapsRunnable:Ljava/lang/Runnable;
  .line 229
    invoke-static { p1, p2, p3, p4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getProperties(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroidx/recyclerview/widget/RecyclerView$LayoutManager$Properties;
    move-result-object p1
  .line 230
    iget p2, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager$Properties;->orientation:I
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setOrientation(I)V
  .line 231
    iget p2, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager$Properties;->spanCount:I
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setSpanCount(I)V
  .line 232
    iget-boolean p1, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager$Properties;->reverseLayout:Z
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setReverseLayout(Z)V
  .line 233
    new-instance p1, Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { p1 }, Landroidx/recyclerview/widget/LayoutState;-><init>()V
    iput-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
  .line 234
    invoke-direct { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->createOrientationHelpers()V
    return-void
.end method

.method private appendViewToAllSpans(Landroid/view/View;)V
  .registers 4
  .line 1780
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 1781
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->appendToSpan(Landroid/view/View;)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    return-void
.end method

.method private applyPendingSavedState(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;)V
  .registers 5
  .line 794
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanOffsetsSize:I
    if-lez v0, :L5
  .line 795
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanOffsetsSize:I
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ne v0, v1, :L4
    const/4 v0, 0
  :L0
  .line 796
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v0, v1, :L5
  .line 797
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->clear()V
  .line 798
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget-object v1, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanOffsets:[I
    aget v1, v1, v0
    const/high16 v2, -32768
    if-eq v1, v2, :L3
  .line 800
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget-boolean v2, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mAnchorLayoutFromEnd:Z
    if-eqz v2, :L1
  .line 801
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v2
    goto :L2
  :L1
  .line 803
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v2
  :L2
    add-int/2addr v1, v2
  :L3
  .line 806
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v2, v2, v0
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->setLine(I)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L4
  .line 809
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->invalidateSpanInfo()V
  .line 810
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mVisibleAnchorPosition:I
    iput v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mAnchorPosition:I
  :L5
  .line 813
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mLastLayoutRTL:Z
    iput-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutRTL:Z
  .line 814
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mReverseLayout:Z
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setReverseLayout(Z)V
  .line 815
    invoke-direct { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->resolveShouldLayoutReverse()V
  .line 817
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mAnchorPosition:I
    const/4 v1, -1
    if-eq v0, v1, :L6
  .line 818
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mAnchorPosition:I
    iput v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
  .line 819
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mAnchorLayoutFromEnd:Z
    iput-boolean v0, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    goto :L7
  :L6
  .line 821
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    iput-boolean v0, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
  :L7
  .line 823
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget p1, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanLookupSize:I
    const/4 v0, 1
    if-le p1, v0, :L8
  .line 824
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget-object v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanLookup:[I
    iput-object v0, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
  .line 825
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget-object v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mFullSpanItems:Ljava/util/List;
    iput-object v0, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
  :L8
    return-void
.end method

.method private attachViewToSpans(Landroid/view/View;Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;Landroidx/recyclerview/widget/LayoutState;)V
  .registers 5
  .line 1724
    iget p3, p3, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    const/4 v0, 1
    if-ne p3, v0, :L1
  .line 1725
    iget-boolean p3, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz p3, :L0
  .line 1726
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->appendViewToAllSpans(Landroid/view/View;)V
    return-void
  :L0
  .line 1728
    iget-object p2, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->appendToSpan(Landroid/view/View;)V
    return-void
  :L1
  .line 1731
    iget-boolean p3, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz p3, :L2
  .line 1732
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->prependViewToAllSpans(Landroid/view/View;)V
    return-void
  :L2
  .line 1734
    iget-object p2, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->prependToSpan(Landroid/view/View;)V
    return-void
.end method

.method private calculateScrollDirectionForPosition(I)I
  .registers 5
  .line 2017
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, -1
    const/4 v2, 1
    if-nez v0, :L1
  .line 2018
    iget-boolean p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eqz p1, :L0
    return v2
  :L0
    return v1
  :L1
  .line 2020
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getFirstChildPosition()I
    move-result v0
    if-ge p1, v0, :L2
    move p1, v2
    goto :L3
  :L2
    const/4 p1, 0
  :L3
  .line 2021
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eq p1, v0, :L4
    return v1
  :L4
    return v2
.end method

.method private checkSpanForGap(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;)Z
  .registers 5
  .line 402
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    const/4 v1, 0
    if-eqz v0, :L0
  .line 403
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine()I
    move-result v0
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v2
    if-ge v0, v2, :L1
  .line 405
    iget-object v0, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mViews:Ljava/util/ArrayList;
    iget-object v1, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mViews:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 406
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getLayoutParams(Landroid/view/View;)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    move-result-object p1
  .line 407
    iget-boolean p1, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    xor-int/lit8 p1, p1, 1
    return p1
  :L0
  .line 409
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine()I
    move-result v0
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v2
    if-le v0, v2, :L1
  .line 411
    iget-object v0, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mViews:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  .line 412
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getLayoutParams(Landroid/view/View;)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    move-result-object p1
  .line 413
    iget-boolean p1, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    xor-int/lit8 p1, p1, 1
    return p1
  :L1
    return v1
.end method

.method private computeScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 8
  .line 1100
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 1103
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
    xor-int/lit8 v0, v0, 1
  .line 1104
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemClosestToStart(Z)Landroid/view/View;
    move-result-object v2
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
    xor-int/lit8 v0, v0, 1
  .line 1105
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemClosestToEnd(Z)Landroid/view/View;
    move-result-object v3
    iget-boolean v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
    move-object v4, p0
    move-object v0, p1
  .line 1103
    invoke-static/range { v0 .. v5 }, Landroidx/recyclerview/widget/ScrollbarHelper;->computeScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/OrientationHelper;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Z)I
    move-result p1
    return p1
.end method

.method private computeScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 9
  .line 1080
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 1083
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
    xor-int/lit8 v0, v0, 1
  .line 1084
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemClosestToStart(Z)Landroid/view/View;
    move-result-object v2
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
    xor-int/lit8 v0, v0, 1
  .line 1085
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemClosestToEnd(Z)Landroid/view/View;
    move-result-object v3
    iget-boolean v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
    iget-boolean v6, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    move-object v4, p0
    move-object v0, p1
  .line 1083
    invoke-static/range { v0 .. v6 }, Landroidx/recyclerview/widget/ScrollbarHelper;->computeScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/OrientationHelper;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;ZZ)I
    move-result p1
    return p1
.end method

.method private computeScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 8
  .line 1120
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 1123
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
    xor-int/lit8 v0, v0, 1
  .line 1124
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemClosestToStart(Z)Landroid/view/View;
    move-result-object v2
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
    xor-int/lit8 v0, v0, 1
  .line 1125
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemClosestToEnd(Z)Landroid/view/View;
    move-result-object v3
    iget-boolean v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSmoothScrollbarEnabled:Z
    move-object v4, p0
    move-object v0, p1
  .line 1123
    invoke-static/range { v0 .. v5 }, Landroidx/recyclerview/widget/ScrollbarHelper;->computeScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/OrientationHelper;Landroid/view/View;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Z)I
    move-result p1
    return p1
.end method

.method private convertFocusDirectionToLayoutDirection(I)I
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
  .line 2387
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-ne p1, v1, :L1
    return v1
  :L1
    return v3
  :L2
  .line 2393
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-nez p1, :L3
    return v1
  :L3
    return v3
  :L4
  .line 2384
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-ne p1, v1, :L5
    return v0
  :L5
    return v3
  :L6
  .line 2390
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-nez p1, :L7
    return v0
  :L7
    return v3
  :L8
  .line 2376
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-ne p1, v1, :L9
    return v1
  :L9
  .line 2378
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isLayoutRTL()Z
    move-result p1
    if-eqz p1, :L10
    return v0
  :L10
    return v1
  :L11
  .line 2368
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-ne p1, v1, :L12
    return v0
  :L12
  .line 2370
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isLayoutRTL()Z
    move-result p1
    if-eqz p1, :L13
    return v1
  :L13
    return v0
.end method

.method private createFullSpanItemFromEnd(I)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .registers 6
  .line 1706
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;-><init>()V
  .line 1707
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    new-array v1, v1, [I
    iput-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mGapPerSpan:[I
    const/4 v1, 0
  :L0
  .line 1708
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v1, v2, :L1
  .line 1709
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mGapPerSpan:[I
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v3, v3, v1
    invoke-virtual { v3, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v3
    sub-int v3, p1, v3
    aput v3, v2, v1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-object v0
.end method

.method private createFullSpanItemFromStart(I)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
  .registers 6
  .line 1715
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;-><init>()V
  .line 1716
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    new-array v1, v1, [I
    iput-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mGapPerSpan:[I
    const/4 v1, 0
  :L0
  .line 1717
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v1, v2, :L1
  .line 1718
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mGapPerSpan:[I
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v3, v3, v1
    invoke-virtual { v3, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v3
    sub-int/2addr v3, p1
    aput v3, v2, v1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-object v0
.end method

.method private createOrientationHelpers()V
  .registers 2
  .line 257
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    invoke-static { p0, v0 }, Landroidx/recyclerview/widget/OrientationHelper;->createOrientationHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;I)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v0
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 258
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    rsub-int/lit8 v0, v0, 1
  .line 259
    invoke-static { p0, v0 }, Landroidx/recyclerview/widget/OrientationHelper;->createOrientationHelper(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;I)Landroidx/recyclerview/widget/OrientationHelper;
    move-result-object v0
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    return-void
.end method

.method private fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 21
    move-object/from16 v0, p0
    move-object/from16 v6, p1
    move-object/from16 v7, p2
  .line 1549
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mRemainingSpans:Ljava/util/BitSet;
    iget v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    const/4 v8, 0
    const/4 v9, 1
    invoke-virtual { v1, v8, v2, v9 }, Ljava/util/BitSet;->set(IIZ)V
  .line 1554
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget-boolean v1, v1, Landroidx/recyclerview/widget/LayoutState;->mInfinite:Z
    if-eqz v1, :L1
  .line 1555
    iget v1, v7, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    if-ne v1, v9, :L0
    const v1, 2147483647
    goto :L3
  :L0
    const/high16 v1, -32768
    goto :L3
  :L1
  .line 1561
    iget v1, v7, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    if-ne v1, v9, :L2
  .line 1562
    iget v1, v7, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
    iget v2, v7, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
    add-int/2addr v1, v2
    goto :L3
  :L2
  .line 1564
    iget v1, v7, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
    iget v2, v7, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
    sub-int/2addr v1, v2
  :L3
    move v10, v1
  .line 1568
    iget v1, v7, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    invoke-direct { v0, v1, v10 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateAllRemainingSpans(II)V
  .line 1575
    iget-boolean v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eqz v1, :L4
  .line 1576
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v1
    goto :L5
  :L4
  .line 1577
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v1
  :L5
    move v11, v1
    move v1, v8
  :L6
  .line 1579
    invoke-virtual/range { p2 .. p3 }, Landroidx/recyclerview/widget/LayoutState;->hasMore(Landroidx/recyclerview/widget/RecyclerView$State;)Z
    move-result v2
    const/4 v3, -1
    if-eqz v2, :L39
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget-boolean v2, v2, Landroidx/recyclerview/widget/LayoutState;->mInfinite:Z
    if-nez v2, :L7
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mRemainingSpans:Ljava/util/BitSet;
  .line 1580
    invoke-virtual { v2 }, Ljava/util/BitSet;->isEmpty()Z
    move-result v2
    if-nez v2, :L39
  :L7
  .line 1581
    invoke-virtual { v7, v6 }, Landroidx/recyclerview/widget/LayoutState;->next(Landroidx/recyclerview/widget/RecyclerView$Recycler;)Landroid/view/View;
    move-result-object v1
  .line 1582
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    move-object v12, v2
    check-cast v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
  .line 1583
    invoke-virtual { v12 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->getViewLayoutPosition()I
    move-result v2
  .line 1584
    iget-object v4, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { v4, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->getSpan(I)I
    move-result v4
    if-ne v4, v3, :L8
    move v5, v9
    goto :L9
  :L8
    move v5, v8
  :L9
    if-eqz v5, :L12
  .line 1588
    iget-boolean v4, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v4, :L10
    iget-object v4, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v4, v4, v8
    goto :L11
  :L10
    invoke-direct { v0, v7 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getNextSpan(Landroidx/recyclerview/widget/LayoutState;)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    move-result-object v4
  :L11
  .line 1589
    iget-object v13, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { v13, v2, v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->setSpan(ILandroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;)V
    goto :L13
  :L12
  .line 1597
    iget-object v13, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v4, v13, v4
  :L13
    move-object v13, v4
  .line 1600
    iput-object v13, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
  .line 1601
    iget v4, v7, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    if-ne v4, v9, :L14
  .line 1602
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->addView(Landroid/view/View;)V
    goto :L15
  :L14
  .line 1604
    invoke-virtual { v0, v1, v8 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->addView(Landroid/view/View;I)V
  :L15
  .line 1606
    invoke-direct { v0, v1, v12, v8 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->measureChildWithDecorationsAndMargin(Landroid/view/View;Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;Z)V
  .line 1610
    iget v4, v7, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    if-ne v4, v9, :L18
  .line 1611
    iget-boolean v4, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v4, :L16
    invoke-direct { v0, v11 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMaxEnd(I)I
    move-result v4
    goto :L17
  :L16
  .line 1612
    invoke-virtual { v13, v11 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v4
  :L17
  .line 1613
    iget-object v14, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v14, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v14
    add-int/2addr v14, v4
    if-eqz v5, :L21
  .line 1614
    iget-boolean v15, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v15, :L21
  .line 1616
    invoke-direct { v0, v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->createFullSpanItemFromEnd(I)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
    move-result-object v15
  .line 1617
    iput v3, v15, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mGapDir:I
  .line 1618
    iput v2, v15, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
  .line 1619
    iget-object v8, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { v8, v15 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->addFullSpanItem(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;)V
    goto :L21
  :L18
  .line 1622
    iget-boolean v4, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v4, :L19
    invoke-direct { v0, v11 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMinStart(I)I
    move-result v4
    goto :L20
  :L19
  .line 1623
    invoke-virtual { v13, v11 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v4
  :L20
    move v14, v4
  .line 1624
    iget-object v4, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v4, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v4
    sub-int v4, v14, v4
    if-eqz v5, :L21
  .line 1625
    iget-boolean v8, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v8, :L21
  .line 1627
    invoke-direct { v0, v14 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->createFullSpanItemFromStart(I)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
    move-result-object v8
  .line 1628
    iput v9, v8, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mGapDir:I
  .line 1629
    iput v2, v8, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
  .line 1630
    iget-object v15, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { v15, v8 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->addFullSpanItem(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;)V
  :L21
  .line 1635
    iget-boolean v8, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v8, :L26
    iget v8, v7, Landroidx/recyclerview/widget/LayoutState;->mItemDirection:I
    if-ne v8, v3, :L26
    if-eqz v5, :L22
  .line 1637
    iput-boolean v9, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLaidOutInvalidFullSpan:Z
    goto :L26
  :L22
  .line 1640
    iget v3, v7, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    if-ne v3, v9, :L23
  .line 1641
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->areAllEndsEqual()Z
    move-result v3
    goto :L24
  :L23
  .line 1643
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->areAllStartsEqual()Z
    move-result v3
  :L24
    xor-int/2addr v3, v9
    if-eqz v3, :L26
  .line 1646
    iget-object v3, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
  .line 1647
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->getFullSpanItem(I)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
    move-result-object v2
    if-eqz v2, :L25
  .line 1649
    iput-boolean v9, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mHasUnwantedGapAfter:Z
  :L25
  .line 1651
    iput-boolean v9, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLaidOutInvalidFullSpan:Z
  :L26
  .line 1655
    invoke-direct { v0, v1, v12, v7 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->attachViewToSpans(Landroid/view/View;Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;Landroidx/recyclerview/widget/LayoutState;)V
  .line 1658
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isLayoutRTL()Z
    move-result v2
    if-eqz v2, :L29
    iget v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-ne v2, v9, :L29
  .line 1659
    iget-boolean v2, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v2, :L27
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v2
    goto :L28
  :L27
  .line 1661
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1660
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v2
    iget v3, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    sub-int/2addr v3, v9
    iget v5, v13, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    sub-int/2addr v3, v5
    iget v5, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
    mul-int/2addr v3, v5
    sub-int/2addr v2, v3
  :L28
  .line 1662
    iget-object v3, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v3
    sub-int v3, v2, v3
    goto :L32
  :L29
  .line 1664
    iget-boolean v2, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v2, :L30
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v2
    goto :L31
  :L30
  .line 1666
    iget v2, v13, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    iget v3, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
    mul-int/2addr v2, v3
    iget-object v3, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v3
    add-int/2addr v2, v3
  :L31
    move v3, v2
  .line 1667
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v2
    add-int/2addr v2, v3
  :L32
    move v5, v2
    move v2, v3
  .line 1670
    iget v3, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-ne v3, v9, :L33
    move v3, v4
    move v4, v5
    move v5, v14
  .line 1671
    invoke-virtual/range { v0 .. v5 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->layoutDecoratedWithMargins(Landroid/view/View;IIII)V
    move-object/from16 v0, p0
    goto :L34
  :L33
    move v3, v2
    move v2, v4
    move v4, v14
  .line 1673
    invoke-virtual/range { v0 .. v5 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->layoutDecoratedWithMargins(Landroid/view/View;IIII)V
  :L34
  .line 1676
    iget-boolean v2, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v2, :L35
  .line 1677
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v2, v2, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    invoke-direct { v0, v2, v10 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateAllRemainingSpans(II)V
    goto :L36
  :L35
  .line 1679
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v2, v2, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    invoke-direct { v0, v13, v2, v10 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateRemainingSpans(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;II)V
  :L36
  .line 1681
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { v0, v6, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->recycle(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;)V
  .line 1682
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget-boolean v2, v2, Landroidx/recyclerview/widget/LayoutState;->mStopInFocusable:Z
    if-eqz v2, :L38
    invoke-virtual { v1 }, Landroid/view/View;->hasFocusable()Z
    move-result v1
    if-eqz v1, :L38
  .line 1683
    iget-boolean v1, v12, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v1, :L37
  .line 1684
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mRemainingSpans:Ljava/util/BitSet;
    invoke-virtual { v1 }, Ljava/util/BitSet;->clear()V
    goto :L38
  :L37
  .line 1686
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mRemainingSpans:Ljava/util/BitSet;
    iget v2, v13, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Ljava/util/BitSet;->set(IZ)V
  :L38
    move v1, v9
    const/4 v8, 0
    goto/16 :L6
  :L39
    if-nez v1, :L40
  .line 1692
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { v0, v6, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->recycle(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;)V
  :L40
  .line 1695
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v1, v1, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    if-ne v1, v3, :L41
  .line 1696
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v1
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMinStart(I)I
    move-result v1
  .line 1697
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v2
    sub-int/2addr v2, v1
    goto :L42
  :L41
  .line 1699
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v1
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMaxEnd(I)I
    move-result v1
  .line 1700
    iget-object v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v2
    sub-int v2, v1, v2
  :L42
    if-lez v2, :L43
  .line 1702
    iget v1, v7, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
    return v1
  :L43
    const/16 v16, 0
    return v16
.end method

.method private findFirstReferenceChildPosition(I)I
  .registers 6
  .line 2192
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
  .line 2194
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 2195
    invoke-virtual { p0, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v3
    if-ltz v3, :L1
    if-ge v3, p1, :L1
    return v3
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return v1
.end method

.method private findLastReferenceChildPosition(I)I
  .registers 4
  .line 2209
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L2
  .line 2210
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 2211
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v1
    if-ltz v1, :L1
    if-ge v1, p1, :L1
    return v1
  :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
    const/4 p1, 0
    return p1
.end method

.method private fixEndGap(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)V
  .registers 6
    const/high16 v0, -32768
  .line 1385
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMaxEnd(I)I
    move-result v1
    if-ne v1, v0, :L0
    goto :L1
  :L0
  .line 1389
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v0
    sub-int/2addr v0, v1
    if-lez v0, :L1
    neg-int v1, v0
  .line 1392
    invoke-virtual { p0, v1, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->scrollBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    neg-int p1, p1
    sub-int/2addr v0, p1
    if-eqz p3, :L1
    if-lez v0, :L1
  .line 1398
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/OrientationHelper;->offsetChildren(I)V
  :L1
    return-void
.end method

.method private fixStartGap(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)V
  .registers 6
    const v0, 2147483647
  .line 1404
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMinStart(I)I
    move-result v1
    if-ne v1, v0, :L0
    goto :L1
  :L0
  .line 1408
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v0
    sub-int/2addr v1, v0
    if-lez v1, :L1
  .line 1411
    invoke-virtual { p0, v1, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->scrollBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    sub-int/2addr v1, p1
    if-eqz p3, :L1
    if-lez v1, :L1
  .line 1417
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    neg-int p2, v1
    invoke-virtual { p1, p2 }, Landroidx/recyclerview/widget/OrientationHelper;->offsetChildren(I)V
  :L1
    return-void
.end method

.method private getMaxEnd(I)I
  .registers 5
  .line 1859
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v0
    const/4 v1, 1
  :L0
  .line 1860
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v1, v2, :L2
  .line 1861
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v2, v2, v1
    invoke-virtual { v2, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v2
    if-le v2, v0, :L1
    move v0, v2
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return v0
.end method

.method private getMaxStart(I)I
  .registers 5
  .line 1817
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v0
    const/4 v1, 1
  :L0
  .line 1818
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v1, v2, :L2
  .line 1819
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v2, v2, v1
    invoke-virtual { v2, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v2
    if-le v2, v0, :L1
    move v0, v2
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return v0
.end method

.method private getMinEnd(I)I
  .registers 5
  .line 1870
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v0
    const/4 v1, 1
  :L0
  .line 1871
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v1, v2, :L2
  .line 1872
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v2, v2, v1
    invoke-virtual { v2, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v2
    if-ge v2, v0, :L1
    move v0, v2
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return v0
.end method

.method private getMinStart(I)I
  .registers 5
  .line 1828
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    const/4 v1, 0
    aget-object v0, v0, v1
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v0
    const/4 v1, 1
  :L0
  .line 1829
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v1, v2, :L2
  .line 1830
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v2, v2, v1
    invoke-virtual { v2, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v2
    if-ge v2, v0, :L1
    move v0, v2
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return v0
.end method

.method private getNextSpan(Landroidx/recyclerview/widget/LayoutState;)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
  .registers 9
  .line 1954
    iget v0, p1, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->preferLastSpan(I)Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L0
  .line 1957
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    sub-int/2addr v0, v1
    const/4 v2, -1
    move v3, v2
    goto :L1
  :L0
  .line 1962
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    const/4 v0, 0
    move v3, v1
  :L1
  .line 1965
    iget p1, p1, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    const/4 v4, 0
    if-ne p1, v1, :L5
  .line 1968
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result p1
    const v1, 2147483647
  :L2
    if-eq v0, v2, :L4
  .line 1970
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v5, v5, v0
  .line 1971
    invoke-virtual { v5, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v6
    if-ge v6, v1, :L3
    move-object v4, v5
    move v1, v6
  :L3
    add-int/2addr v0, v3
    goto :L2
  :L4
    return-object v4
  :L5
  .line 1981
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result p1
    const/high16 v1, -32768
  :L6
    if-eq v0, v2, :L8
  .line 1983
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v5, v5, v0
  .line 1984
    invoke-virtual { v5, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v6
    if-le v6, v1, :L7
    move-object v4, v5
    move v1, v6
  :L7
    add-int/2addr v0, v3
    goto :L6
  :L8
    return-object v4
.end method

.method private handleUpdate(III)V
  .registers 10
  .line 1505
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getLastChildPosition()I
    move-result v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getFirstChildPosition()I
    move-result v0
  :L1
    const/16 v1, 8
    if-ne p3, v1, :L3
    if-ge p1, p2, :L2
    add-int/lit8 v2, p2, 1
    goto :L4
  :L2
    add-int/lit8 v2, p1, 1
    move v3, p2
    goto :L5
  :L3
    add-int v2, p1, p2
  :L4
    move v3, p1
  :L5
  .line 1522
    iget-object v4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { v4, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->invalidateAfter(I)I
    const/4 v4, 1
    if-eq p3, v4, :L8
    const/4 v5, 2
    if-eq p3, v5, :L7
    if-eq p3, v1, :L6
    goto :L9
  :L6
  .line 1532
    iget-object p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { p3, p1, v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->offsetForRemoval(II)V
  .line 1533
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { p1, p2, v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->offsetForAddition(II)V
    goto :L9
  :L7
  .line 1528
    iget-object p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { p3, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->offsetForRemoval(II)V
    goto :L9
  :L8
  .line 1525
    iget-object p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { p3, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->offsetForAddition(II)V
  :L9
    if-gt v2, v0, :L10
    goto :L13
  :L10
  .line 1541
    iget-boolean p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eqz p1, :L11
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getFirstChildPosition()I
    move-result p1
    goto :L12
  :L11
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getLastChildPosition()I
    move-result p1
  :L12
    if-gt v3, p1, :L13
  .line 1543
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
  :L13
    return-void
.end method

.method private measureChildWithDecorationsAndMargin(Landroid/view/View;IIZ)V
  .registers 9
  .line 1201
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->calculateItemDecorationsForChild(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 1202
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
  .line 1203
    iget v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->leftMargin:I
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mTmpRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    add-int/2addr v1, v2
    iget v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->rightMargin:I
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mTmpRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->right:I
    add-int/2addr v2, v3
    invoke-direct { p0, p2, v1, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateSpecWithExtra(III)I
    move-result p2
  .line 1205
    iget v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->topMargin:I
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mTmpRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    add-int/2addr v1, v2
    iget v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->bottomMargin:I
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mTmpRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v2, v3
    invoke-direct { p0, p3, v1, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateSpecWithExtra(III)I
    move-result p3
    if-eqz p4, :L0
  .line 1208
    invoke-virtual { p0, p1, p2, p3, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->shouldReMeasureChild(Landroid/view/View;IILandroidx/recyclerview/widget/RecyclerView$LayoutParams;)Z
    move-result p4
    goto :L1
  :L0
  .line 1209
    invoke-virtual { p0, p1, p2, p3, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->shouldMeasureChild(Landroid/view/View;IILandroidx/recyclerview/widget/RecyclerView$LayoutParams;)Z
    move-result p4
  :L1
    if-eqz p4, :L2
  .line 1211
    invoke-virtual { p1, p2, p3 }, Landroid/view/View;->measure(II)V
  :L2
    return-void
.end method

.method private measureChildWithDecorationsAndMargin(Landroid/view/View;Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;Z)V
  .registers 10
  .line 1136
    iget-boolean v0, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    const/4 v1, 1
    if-eqz v0, :L1
  .line 1137
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-ne v0, v1, :L0
  .line 1138
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mFullSizeSpec:I
  .line 1140
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getHeight()I
    move-result v2
  .line 1141
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getHeightMode()I
    move-result v3
  .line 1142
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingTop()I
    move-result v4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingBottom()I
    move-result v5
    add-int/2addr v4, v5
    iget p2, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->height:I
  .line 1139
    invoke-static { v2, v3, v4, p2, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildMeasureSpec(IIIIZ)I
    move-result p2
  .line 1138
    invoke-direct { p0, p1, v0, p2, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->measureChildWithDecorationsAndMargin(Landroid/view/View;IIZ)V
    return-void
  :L0
  .line 1150
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getWidth()I
    move-result v0
  .line 1151
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getWidthMode()I
    move-result v2
  .line 1152
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingLeft()I
    move-result v3
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingRight()I
    move-result v4
    add-int/2addr v3, v4
    iget p2, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->width:I
  .line 1149
    invoke-static { v0, v2, v3, p2, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildMeasureSpec(IIIIZ)I
    move-result p2
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mFullSizeSpec:I
  .line 1147
    invoke-direct { p0, p1, p2, v0, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->measureChildWithDecorationsAndMargin(Landroid/view/View;IIZ)V
    return-void
  :L1
  .line 1159
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    const/4 v2, 0
    if-ne v0, v1, :L2
  .line 1162
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
  .line 1166
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getWidthMode()I
    move-result v3
    iget v4, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->width:I
  .line 1164
    invoke-static { v0, v3, v2, v4, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildMeasureSpec(IIIIZ)I
    move-result v0
  .line 1171
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getHeight()I
    move-result v2
  .line 1172
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getHeightMode()I
    move-result v3
  .line 1173
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingTop()I
    move-result v4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingBottom()I
    move-result v5
    add-int/2addr v4, v5
    iget p2, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->height:I
  .line 1170
    invoke-static { v2, v3, v4, p2, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildMeasureSpec(IIIIZ)I
    move-result p2
  .line 1162
    invoke-direct { p0, p1, v0, p2, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->measureChildWithDecorationsAndMargin(Landroid/view/View;IIZ)V
    return-void
  :L2
  .line 1183
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getWidth()I
    move-result v0
  .line 1184
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getWidthMode()I
    move-result v3
  .line 1185
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingLeft()I
    move-result v4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingRight()I
    move-result v5
    add-int/2addr v4, v5
    iget v5, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->width:I
  .line 1182
    invoke-static { v0, v3, v4, v5, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildMeasureSpec(IIIIZ)I
    move-result v0
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
  .line 1190
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getHeightMode()I
    move-result v3
    iget p2, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->height:I
  .line 1188
    invoke-static { v1, v3, v2, p2, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildMeasureSpec(IIIIZ)I
    move-result p2
  .line 1180
    invoke-direct { p0, p1, v0, p2, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->measureChildWithDecorationsAndMargin(Landroid/view/View;IIZ)V
    return-void
.end method

.method private onLayoutChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)V
  .registers 12
  .line 619
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
  .line 620
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    const/4 v2, -1
    if-nez v1, :L0
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    if-eq v1, v2, :L1
  :L0
  .line 621
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v1
    if-nez v1, :L1
  .line 622
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->removeAndRecycleAllViews(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .line 623
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->reset()V
    return-void
  :L1
  .line 628
    iget-boolean v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mValid:Z
    const/4 v3, 0
    const/4 v4, 1
    if-eqz v1, :L3
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    if-ne v1, v2, :L3
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-eqz v1, :L2
    goto :L3
  :L2
    move v1, v3
    goto :L4
  :L3
    move v1, v4
  :L4
    if-eqz v1, :L7
  .line 631
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->reset()V
  .line 632
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-eqz v5, :L5
  .line 633
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->applyPendingSavedState(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;)V
    goto :L6
  :L5
  .line 635
    invoke-direct { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->resolveShouldLayoutReverse()V
  .line 636
    iget-boolean v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    iput-boolean v5, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
  :L6
  .line 638
    invoke-virtual { p0, p2, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateAnchorInfoForLayout(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;)V
  .line 639
    iput-boolean v4, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mValid:Z
  :L7
  .line 641
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-nez v5, :L9
    iget v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    if-ne v5, v2, :L9
  .line 642
    iget-boolean v5, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    iget-boolean v6, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutFromEnd:Z
    if-ne v5, v6, :L8
  .line 643
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isLayoutRTL()Z
    move-result v5
    iget-boolean v6, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutRTL:Z
    if-eq v5, v6, :L9
  :L8
  .line 644
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->clear()V
  .line 645
    iput-boolean v4, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mInvalidateOffsets:Z
  :L9
  .line 649
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v5
    if-lez v5, :L19
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-eqz v5, :L10
    iget v5, v5, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanOffsetsSize:I
    if-ge v5, v4, :L19
  :L10
  .line 651
    iget-boolean v5, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mInvalidateOffsets:Z
    if-eqz v5, :L13
    move v1, v3
  :L11
  .line 652
    iget v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v1, v5, :L19
  .line 654
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v5, v5, v1
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->clear()V
  .line 655
    iget v5, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
    const/high16 v6, -32768
    if-eq v5, v6, :L12
  .line 656
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v5, v5, v1
    iget v6, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
    invoke-virtual { v5, v6 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->setLine(I)V
  :L12
    add-int/lit8 v1, v1, 1
    goto :L11
  :L13
    if-nez v1, :L16
  .line 660
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
    iget-object v1, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mSpanReferenceLines:[I
    if-nez v1, :L14
    goto :L16
  :L14
    move v1, v3
  :L15
  .line 667
    iget v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v1, v5, :L19
  .line 668
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v5, v5, v1
  .line 669
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->clear()V
  .line 670
    iget-object v6, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
    iget-object v6, v6, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mSpanReferenceLines:[I
    aget v6, v6, v1
    invoke-virtual { v5, v6 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->setLine(I)V
    add-int/lit8 v1, v1, 1
    goto :L15
  :L16
    move v1, v3
  :L17
  .line 661
    iget v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v1, v5, :L18
  .line 662
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v5, v5, v1
    iget-boolean v6, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    iget v7, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
    invoke-virtual { v5, v6, v7 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->cacheReferenceLineAndClear(ZI)V
    add-int/lit8 v1, v1, 1
    goto :L17
  :L18
  .line 665
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    invoke-virtual { v1, v5 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->saveSpanReferenceLines([Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;)V
  :L19
  .line 675
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->detachAndScrapAttachedViews(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .line 676
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iput-boolean v3, v1, Landroidx/recyclerview/widget/LayoutState;->mRecycle:Z
  .line 677
    iput-boolean v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLaidOutInvalidFullSpan:Z
  .line 678
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result v1
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateMeasureSpecs(I)V
  .line 679
    iget v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mPosition:I
    invoke-direct { p0, v1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateLayoutState(ILandroidx/recyclerview/widget/RecyclerView$State;)V
  .line 680
    iget-boolean v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    if-eqz v1, :L20
  .line 682
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setLayoutStateDirection(I)V
  .line 683
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { p0, p1, v1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;)I
  .line 685
    invoke-direct { p0, v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setLayoutStateDirection(I)V
  .line 686
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mPosition:I
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v5, v5, Landroidx/recyclerview/widget/LayoutState;->mItemDirection:I
    add-int/2addr v2, v5
    iput v2, v1, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
  .line 687
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { p0, p1, v1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;)I
    goto :L21
  :L20
  .line 690
    invoke-direct { p0, v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setLayoutStateDirection(I)V
  .line 691
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { p0, p1, v1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;)I
  .line 693
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setLayoutStateDirection(I)V
  .line 694
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mPosition:I
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v5, v5, Landroidx/recyclerview/widget/LayoutState;->mItemDirection:I
    add-int/2addr v2, v5
    iput v2, v1, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
  .line 695
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { p0, p1, v1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;)I
  :L21
  .line 698
    invoke-direct { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->repositionToWrapContentIfNecessary()V
  .line 700
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v1
    if-lez v1, :L23
  .line 701
    iget-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eqz v1, :L22
  .line 702
    invoke-direct { p0, p1, p2, v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->fixEndGap(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)V
  .line 703
    invoke-direct { p0, p1, p2, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->fixStartGap(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)V
    goto :L23
  :L22
  .line 705
    invoke-direct { p0, p1, p2, v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->fixStartGap(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)V
  .line 706
    invoke-direct { p0, p1, p2, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->fixEndGap(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)V
  :L23
    if-eqz p3, :L25
  .line 710
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result p3
    if-nez p3, :L25
  .line 711
    iget p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mGapStrategy:I
    if-eqz p3, :L25
  .line 712
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result p3
    if-lez p3, :L25
    iget-boolean p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLaidOutInvalidFullSpan:Z
    if-nez p3, :L24
  .line 713
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->hasGapsToFix()Landroid/view/View;
    move-result-object p3
    if-eqz p3, :L25
  :L24
  .line 715
    iget-object p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mCheckForGapsRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 716
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->checkForGaps()Z
    move-result p3
    if-eqz p3, :L25
    goto :L26
  :L25
    move v4, v3
  :L26
  .line 721
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result p3
    if-eqz p3, :L27
  .line 722
    iget-object p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->reset()V
  :L27
  .line 724
    iget-boolean p3, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    iput-boolean p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutFromEnd:Z
  .line 725
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isLayoutRTL()Z
    move-result p3
    iput-boolean p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutRTL:Z
    if-eqz v4, :L28
  .line 727
    iget-object p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->reset()V
  .line 728
    invoke-direct { p0, p1, p2, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->onLayoutChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)V
  :L28
    return-void
.end method

.method private preferLastSpan(I)Z
  .registers 6
  .line 1944
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    const/4 v1, -1
    const/4 v2, 1
    const/4 v3, 0
    if-nez v0, :L3
    if-ne p1, v1, :L0
    move p1, v2
    goto :L1
  :L0
    move p1, v3
  :L1
  .line 1945
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eq p1, v0, :L2
    return v2
  :L2
    return v3
  :L3
    if-ne p1, v1, :L4
    move p1, v2
    goto :L5
  :L4
    move p1, v3
  :L5
  .line 1947
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-ne p1, v0, :L6
    move p1, v2
    goto :L7
  :L6
    move p1, v3
  :L7
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isLayoutRTL()Z
    move-result v0
    if-ne p1, v0, :L8
    return v2
  :L8
    return v3
.end method

.method private prependViewToAllSpans(Landroid/view/View;)V
  .registers 4
  .line 1787
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 1788
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->prependToSpan(Landroid/view/View;)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    return-void
.end method

.method private recycle(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;)V
  .registers 5
  .line 1740
    iget-boolean v0, p2, Landroidx/recyclerview/widget/LayoutState;->mRecycle:Z
    if-eqz v0, :L8
    iget-boolean v0, p2, Landroidx/recyclerview/widget/LayoutState;->mInfinite:Z
    if-eqz v0, :L0
    goto :L8
  :L0
  .line 1743
    iget v0, p2, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
    const/4 v1, -1
    if-nez v0, :L2
  .line 1745
    iget v0, p2, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    if-ne v0, v1, :L1
  .line 1746
    iget p2, p2, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->recycleFromEnd(Landroidx/recyclerview/widget/RecyclerView$Recycler;I)V
    return-void
  :L1
  .line 1748
    iget p2, p2, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->recycleFromStart(Landroidx/recyclerview/widget/RecyclerView$Recycler;I)V
    return-void
  :L2
  .line 1753
    iget v0, p2, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
    if-ne v0, v1, :L5
  .line 1755
    iget v0, p2, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
    iget v1, p2, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
    invoke-direct { p0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMaxStart(I)I
    move-result v1
    sub-int/2addr v0, v1
    if-gez v0, :L3
  .line 1758
    iget p2, p2, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
    goto :L4
  :L3
  .line 1760
    iget v1, p2, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
    iget p2, p2, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
    invoke-static { v0, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    sub-int p2, v1, p2
  :L4
  .line 1762
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->recycleFromEnd(Landroidx/recyclerview/widget/RecyclerView$Recycler;I)V
    return-void
  :L5
  .line 1765
    iget v0, p2, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMinEnd(I)I
    move-result v0
    iget v1, p2, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
    sub-int/2addr v0, v1
    if-gez v0, :L6
  .line 1768
    iget p2, p2, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
    goto :L7
  :L6
  .line 1770
    iget v1, p2, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
    iget p2, p2, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
    invoke-static { v0, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    add-int/2addr p2, v1
  :L7
  .line 1772
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->recycleFromStart(Landroidx/recyclerview/widget/RecyclerView$Recycler;I)V
  :L8
    return-void
.end method

.method private recycleFromEnd(Landroidx/recyclerview/widget/RecyclerView$Recycler;I)V
  .registers 9
  .line 1910
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 1
    sub-int/2addr v0, v1
  :L0
    if-ltz v0, :L7
  .line 1913
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 1914
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v3
    if-lt v3, p2, :L7
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1915
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getTransformedStartWithDecoration(Landroid/view/View;)I
    move-result v3
    if-lt v3, p2, :L7
  .line 1916
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
  .line 1918
    iget-boolean v4, v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v4, :L4
    const/4 v3, 0
    move v4, v3
  :L1
  .line 1919
    iget v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v4, v5, :L3
  .line 1920
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v5, v5, v4
    iget-object v5, v5, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mViews:Ljava/util/ArrayList;
    invoke-virtual { v5 }, Ljava/util/ArrayList;->size()I
    move-result v5
    if-ne v5, v1, :L2
    goto :L7
  :L2
    add-int/lit8 v4, v4, 1
    goto :L1
  :L3
  .line 1924
    iget v4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v3, v4, :L6
  .line 1925
    iget-object v4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v4, v4, v3
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->popEnd()V
    add-int/lit8 v3, v3, 1
    goto :L3
  :L4
  .line 1928
    iget-object v4, v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iget-object v4, v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mViews:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    if-ne v4, v1, :L5
    goto :L7
  :L5
  .line 1931
    iget-object v3, v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->popEnd()V
  :L6
  .line 1933
    invoke-virtual { p0, v2, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->removeAndRecycleView(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L7
    return-void
.end method

.method private recycleFromStart(Landroidx/recyclerview/widget/RecyclerView$Recycler;I)V
  .registers 8
  :L0
  .line 1881
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    if-lez v0, :L7
    const/4 v0, 0
  .line 1882
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 1883
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v2
    if-gt v2, p2, :L7
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1884
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getTransformedEndWithDecoration(Landroid/view/View;)I
    move-result v2
    if-gt v2, p2, :L7
  .line 1885
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
  .line 1887
    iget-boolean v3, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    const/4 v4, 1
    if-eqz v3, :L4
    move v2, v0
  :L1
  .line 1888
    iget v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v2, v3, :L3
  .line 1889
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v3, v3, v2
    iget-object v3, v3, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mViews:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ne v3, v4, :L2
    goto :L7
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
  .line 1893
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v0, v2, :L6
  .line 1894
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v2, v2, v0
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->popStart()V
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
  .line 1897
    iget-object v0, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iget-object v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ne v0, v4, :L5
    goto :L7
  :L5
  .line 1900
    iget-object v0, v2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->popStart()V
  :L6
  .line 1902
    invoke-virtual { p0, v1, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->removeAndRecycleView(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
    goto :L0
  :L7
    return-void
.end method

.method private repositionToWrapContentIfNecessary()V
  .registers 9
  .line 742
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getMode()I
    move-result v0
    const/high16 v1, 16384
    if-ne v0, v1, :L0
    goto/16 :L12
  :L0
  .line 746
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 0
    move v3, v1
  :L1
    if-ge v3, v0, :L5
  .line 748
    invoke-virtual { p0, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v4
  .line 749
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v5, v4 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v5
    int-to-float v5, v5
    cmpg-float v6, v5, v2
    if-gez v6, :L2
    goto :L4
  :L2
  .line 753
    invoke-virtual { v4 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
  .line 754
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->isFullSpan()Z
    move-result v4
    if-eqz v4, :L3
    const/high16 v4, 16256
    mul-float/2addr v5, v4
  .line 755
    iget v4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    int-to-float v4, v4
    div-float/2addr v5, v4
  :L3
  .line 757
    invoke-static { v2, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v2
  :L4
    add-int/lit8 v3, v3, 1
    goto :L1
  :L5
  .line 759
    iget v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
  .line 760
    iget v4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    int-to-float v4, v4
    mul-float/2addr v2, v4
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
  .line 761
    iget-object v4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/OrientationHelper;->getMode()I
    move-result v4
    const/high16 v5, -32768
    if-ne v4, v5, :L6
  .line 762
    iget-object v4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result v4
    invoke-static { v2, v4 }, Ljava/lang/Math;->min(II)I
    move-result v2
  :L6
  .line 764
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateMeasureSpecs(I)V
  .line 765
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
    if-ne v2, v3, :L7
    goto :L12
  :L7
    if-ge v1, v0, :L12
  .line 769
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 770
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
  .line 771
    iget-boolean v5, v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v5, :L8
    goto :L11
  :L8
  .line 774
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isLayoutRTL()Z
    move-result v5
    const/4 v6, 1
    if-eqz v5, :L9
    iget v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-ne v5, v6, :L9
  .line 775
    iget v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    sub-int/2addr v5, v6
    iget-object v7, v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iget v7, v7, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    sub-int/2addr v5, v7
    neg-int v5, v5
    iget v7, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
    mul-int/2addr v5, v7
  .line 776
    iget v7, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    sub-int/2addr v7, v6
    iget-object v4, v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iget v4, v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    sub-int/2addr v7, v4
    neg-int v4, v7
    mul-int/2addr v4, v3
    sub-int/2addr v5, v4
  .line 777
    invoke-virtual { v2, v5 }, Landroid/view/View;->offsetLeftAndRight(I)V
    goto :L11
  :L9
  .line 779
    iget-object v5, v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iget v5, v5, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    iget v7, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
    mul-int/2addr v5, v7
  .line 780
    iget-object v4, v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iget v4, v4, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    mul-int/2addr v4, v3
  .line 781
    iget v7, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-ne v7, v6, :L10
    sub-int/2addr v5, v4
  .line 782
    invoke-virtual { v2, v5 }, Landroid/view/View;->offsetLeftAndRight(I)V
    goto :L11
  :L10
    sub-int/2addr v5, v4
  .line 784
    invoke-virtual { v2, v5 }, Landroid/view/View;->offsetTopAndBottom(I)V
  :L11
    add-int/lit8 v1, v1, 1
    goto :L7
  :L12
    return-void
.end method

.method private resolveShouldLayoutReverse()V
  .registers 3
  .line 559
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    const/4 v1, 1
    if-eq v0, v1, :L1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isLayoutRTL()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 562
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mReverseLayout:Z
    xor-int/2addr v0, v1
    iput-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    return-void
  :L1
  .line 560
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mReverseLayout:Z
    iput-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    return-void
.end method

.method private setLayoutStateDirection(I)V
  .registers 6
  .line 1453
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iput p1, v0, Landroidx/recyclerview/widget/LayoutState;->mLayoutDirection:I
  .line 1454
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    const/4 v2, 1
    const/4 v3, -1
    if-ne p1, v3, :L0
    move p1, v2
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    if-ne v1, p1, :L2
    goto :L3
  :L2
    move v2, v3
  :L3
  .line 1455
    iput v2, v0, Landroidx/recyclerview/widget/LayoutState;->mItemDirection:I
    return-void
.end method

.method private updateAllRemainingSpans(II)V
  .registers 5
    const/4 v0, 0
  :L0
  .line 1793
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v0, v1, :L3
  .line 1794
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    iget-object v1, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mViews:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v1
    if-eqz v1, :L1
    goto :L2
  :L1
  .line 1797
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    invoke-direct { p0, v1, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateRemainingSpans(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;II)V
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    return-void
.end method

.method private updateAnchorFromChildren(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;)Z
  .registers 4
  .line 848
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutFromEnd:Z
    if-eqz v0, :L0
  .line 849
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result p1
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findLastReferenceChildPosition(I)I
    move-result p1
    goto :L1
  :L0
  .line 850
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result p1
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstReferenceChildPosition(I)I
    move-result p1
  :L1
    iput p1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mPosition:I
    const/high16 p1, -32768
  .line 851
    iput p1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
    const/4 p1, 1
    return p1
.end method

.method private updateLayoutState(ILandroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 7
  .line 1422
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    const/4 v1, 0
    iput v1, v0, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
  .line 1423
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iput p1, v0, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
  .line 1426
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isSmoothScrolling()Z
    move-result v0
    const/4 v2, 1
    if-eqz v0, :L3
  .line 1427
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->getTargetScrollPosition()I
    move-result p2
    const/4 v0, -1
    if-eq p2, v0, :L3
  .line 1429
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-ge p2, p1, :L0
    move p1, v2
    goto :L1
  :L0
    move p1, v1
  :L1
    if-ne v0, p1, :L2
  .line 1430
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result p1
    move p2, v1
    goto :L4
  :L2
  .line 1432
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result p1
    move p2, p1
    move p1, v1
    goto :L4
  :L3
    move p1, v1
    move p2, p1
  :L4
  .line 1438
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getClipToPadding()Z
    move-result v0
    if-eqz v0, :L5
  .line 1440
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v3
    sub-int/2addr v3, p2
    iput v3, v0, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
  .line 1441
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v0
    add-int/2addr v0, p1
    iput v0, p2, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
    goto :L6
  :L5
  .line 1443
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getEnd()I
    move-result v3
    add-int/2addr v3, p1
    iput v3, v0, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
  .line 1444
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    neg-int p2, p2
    iput p2, p1, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
  :L6
  .line 1446
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iput-boolean v1, p1, Landroidx/recyclerview/widget/LayoutState;->mStopInFocusable:Z
  .line 1447
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iput-boolean v2, p1, Landroidx/recyclerview/widget/LayoutState;->mRecycle:Z
  .line 1448
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getMode()I
    move-result p2
    if-nez p2, :L7
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 1449
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/OrientationHelper;->getEnd()I
    move-result p2
    if-nez p2, :L7
    move v1, v2
  :L7
    iput-boolean v1, p1, Landroidx/recyclerview/widget/LayoutState;->mInfinite:Z
    return-void
.end method

.method private updateRemainingSpans(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;II)V
  .registers 7
  .line 1802
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getDeletedSize()I
    move-result v0
    const/4 v1, -1
    const/4 v2, 0
    if-ne p2, v1, :L0
  .line 1804
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine()I
    move-result p2
    add-int/2addr p2, v0
    if-gt p2, p3, :L1
  .line 1806
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mRemainingSpans:Ljava/util/BitSet;
    iget p1, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    invoke-virtual { p2, p1, v2 }, Ljava/util/BitSet;->set(IZ)V
    return-void
  :L0
  .line 1809
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine()I
    move-result p2
    sub-int/2addr p2, v0
    if-lt p2, p3, :L1
  .line 1811
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mRemainingSpans:Ljava/util/BitSet;
    iget p1, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    invoke-virtual { p2, p1, v2 }, Ljava/util/BitSet;->set(IZ)V
  :L1
    return-void
.end method

.method private updateSpecWithExtra(III)I
  .registers 6
    if-nez p2, :L0
    if-nez p3, :L0
    goto :L1
  :L0
  .line 1220
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
    const/high16 v1, -32768
    if-eq v0, v1, :L2
    const/high16 v1, 16384
    if-ne v0, v1, :L1
    goto :L2
  :L1
    return p1
  :L2
  .line 1223
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
    sub-int/2addr p1, p2
    sub-int/2addr p1, p3
    const/4 p2, 0
    invoke-static { p2, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
  .line 1222
    invoke-static { p1, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
    return p1
.end method

.method areAllEndsEqual()Z
  .registers 7
  .line 1839
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    const/4 v1, 0
    aget-object v0, v0, v1
    const/high16 v2, -32768
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v0
    const/4 v3, 1
    move v4, v3
  :L0
  .line 1840
    iget v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v4, v5, :L2
  .line 1841
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v5, v5, v4
    invoke-virtual { v5, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v5
    if-eq v5, v0, :L1
    return v1
  :L1
    add-int/lit8 v4, v4, 1
    goto :L0
  :L2
    return v3
.end method

.method areAllStartsEqual()Z
  .registers 7
  .line 1849
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    const/4 v1, 0
    aget-object v0, v0, v1
    const/high16 v2, -32768
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v0
    const/4 v3, 1
    move v4, v3
  :L0
  .line 1850
    iget v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v4, v5, :L2
  .line 1851
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v5, v5, v4
    invoke-virtual { v5, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v5
    if-eq v5, v0, :L1
    return v1
  :L1
    add-int/lit8 v4, v4, 1
    goto :L0
  :L2
    return v3
.end method

.method public assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .registers 3
  .line 527
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-nez v0, :L0
  .line 528
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public canScrollHorizontally()Z
  .registers 2
  .line 2001
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public canScrollVertically()Z
  .registers 3
  .line 1996
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    return v1
  :L0
    const/4 v0, 0
    return v0
.end method

.method checkForGaps()Z
  .registers 8
  .line 269
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L10
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mGapStrategy:I
    if-eqz v0, :L10
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isAttachedToWindow()Z
    move-result v0
    if-nez v0, :L0
    goto :L10
  :L0
  .line 273
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eqz v0, :L1
  .line 274
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getLastChildPosition()I
    move-result v0
  .line 275
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getFirstChildPosition()I
    move-result v2
    goto :L2
  :L1
  .line 277
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getFirstChildPosition()I
    move-result v0
  .line 278
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getLastChildPosition()I
    move-result v2
  :L2
    const/4 v3, 1
    if-nez v0, :L3
  .line 281
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->hasGapsToFix()Landroid/view/View;
    move-result-object v4
    if-eqz v4, :L3
  .line 283
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->clear()V
  .line 284
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestSimpleAnimationsInNextLayout()V
  .line 285
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
    return v3
  :L3
  .line 289
    iget-boolean v4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLaidOutInvalidFullSpan:Z
    if-nez v4, :L4
    return v1
  :L4
  .line 292
    iget-boolean v4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    const/4 v5, -1
    if-eqz v4, :L5
    move v4, v5
    goto :L6
  :L5
    move v4, v3
  :L6
  .line 293
    iget-object v6, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    add-int/2addr v2, v3
  .line 294
    invoke-virtual { v6, v0, v2, v4, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->getFirstFullSpanItemInRange(IIIZ)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
    move-result-object v6
    if-nez v6, :L7
  .line 296
    iput-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLaidOutInvalidFullSpan:Z
  .line 297
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->forceInvalidateAfter(I)I
    return v1
  :L7
  .line 300
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    iget v2, v6, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    mul-int/2addr v4, v5
  .line 301
    invoke-virtual { v1, v0, v2, v4, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->getFirstFullSpanItemInRange(IIIZ)Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;
    move-result-object v0
    if-nez v0, :L8
  .line 304
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    iget v1, v6, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->forceInvalidateAfter(I)I
    goto :L9
  :L8
  .line 306
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    iget v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup$FullSpanItem;->mPosition:I
    add-int/2addr v0, v3
    invoke-virtual { v1, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->forceInvalidateAfter(I)I
  :L9
  .line 308
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestSimpleAnimationsInNextLayout()V
  .line 309
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
    return v3
  :L10
    return v1
.end method

.method public checkLayoutParams(Landroidx/recyclerview/widget/RecyclerView$LayoutParams;)Z
  .registers 2
  .line 2247
    instance-of p1, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    return p1
.end method

.method public collectAdjacentPrefetchPositions(IILandroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V
  .registers 9
  .line 2097
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-nez v0, :L0
    goto :L1
  :L0
    move p1, p2
  :L1
  .line 2098
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result p2
    if-eqz p2, :L11
    if-nez p1, :L2
    goto/16 :L11
  :L2
  .line 2102
    invoke-virtual { p0, p1, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->prepareLayoutStateForDelta(ILandroidx/recyclerview/widget/RecyclerView$State;)V
  .line 2105
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrefetchDistances:[I
    if-eqz p1, :L3
    array-length p1, p1
    iget p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge p1, p2, :L4
  :L3
  .line 2106
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    new-array p1, p1, [I
    iput-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrefetchDistances:[I
  :L4
    const/4 p1, 0
    move p2, p1
    move v0, p2
  :L5
  .line 2110
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge p2, v1, :L9
  .line 2112
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v1, v1, Landroidx/recyclerview/widget/LayoutState;->mItemDirection:I
    const/4 v2, -1
    if-ne v1, v2, :L6
  .line 2113
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v1, v1, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v2, v2, p2
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v3, v3, Landroidx/recyclerview/widget/LayoutState;->mStartLine:I
    invoke-virtual { v2, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v2
    goto :L7
  :L6
  .line 2114
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, p2
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v2, v2, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
    invoke-virtual { v1, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v1
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v2, v2, Landroidx/recyclerview/widget/LayoutState;->mEndLine:I
  :L7
    sub-int/2addr v1, v2
    if-ltz v1, :L8
  .line 2117
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrefetchDistances:[I
    aput v1, v2, v0
    add-int/lit8 v0, v0, 1
  :L8
    add-int/lit8 p2, p2, 1
    goto :L5
  :L9
  .line 2121
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrefetchDistances:[I
    invoke-static { p2, p1, v0 }, Ljava/util/Arrays;->sort([III)V
  :L10
    if-ge p1, v0, :L11
  .line 2124
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-virtual { p2, p3 }, Landroidx/recyclerview/widget/LayoutState;->hasMore(Landroidx/recyclerview/widget/RecyclerView$State;)Z
    move-result p2
    if-eqz p2, :L11
  .line 2125
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget p2, p2, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrefetchDistances:[I
    aget v1, v1, p1
    invoke-interface { p4, p2, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;->addPosition(II)V
  .line 2127
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v1, p2, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v2, v2, Landroidx/recyclerview/widget/LayoutState;->mItemDirection:I
    add-int/2addr v1, v2
    iput v1, p2, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
    add-int/lit8 p1, p1, 1
    goto :L10
  :L11
    return-void
.end method

.method public computeHorizontalScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1096
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->computeScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public computeHorizontalScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1076
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->computeScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public computeHorizontalScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1116
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->computeScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public computeScrollVectorForPosition(I)Landroid/graphics/PointF;
  .registers 5
  .line 2026
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->calculateScrollDirectionForPosition(I)I
    move-result p1
  .line 2027
    new-instance v0, Landroid/graphics/PointF;
    invoke-direct { v0 }, Landroid/graphics/PointF;-><init>()V
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 2031
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    const/4 v2, 0
    if-nez v1, :L1
    int-to-float p1, p1
  .line 2032
    iput p1, v0, Landroid/graphics/PointF;->x:F
  .line 2033
    iput v2, v0, Landroid/graphics/PointF;->y:F
    return-object v0
  :L1
  .line 2035
    iput v2, v0, Landroid/graphics/PointF;->x:F
    int-to-float p1, p1
  .line 2036
    iput p1, v0, Landroid/graphics/PointF;->y:F
    return-object v0
.end method

.method public computeVerticalScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1111
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->computeScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public computeVerticalScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1091
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->computeScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public computeVerticalScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 2
  .line 1131
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->computeScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public findFirstCompletelyVisibleItemPositions([I)[I
  .registers 5
    if-nez p1, :L0
  .line 999
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    new-array p1, p1, [I
    goto :L1
  :L0
  .line 1000
    array-length v0, p1
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-lt v0, v1, :L4
  :L1
    const/4 v0, 0
  :L2
  .line 1004
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v0, v1, :L3
  .line 1005
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->findFirstCompletelyVisibleItemPosition()I
    move-result v1
    aput v1, p1, v0
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
    return-object p1
  :L4
  .line 1001
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Provided int[]'s size must be more than or equal to span count. Expected:"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", array size:"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    array-length p1, p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method findFirstVisibleItemClosestToEnd(Z)Landroid/view/View;
  .registers 9
  .line 1361
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v0
  .line 1362
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v1
  .line 1364
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v2
    add-int/lit8 v2, v2, -1
    const/4 v3, 0
  :L0
    if-ltz v2, :L5
  .line 1365
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v4
  .line 1366
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v5, v4 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v5
  .line 1367
    iget-object v6, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v6, v4 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v6
    if-le v6, v0, :L4
    if-lt v5, v1, :L1
    goto :L4
  :L1
    if-le v6, v1, :L3
    if-nez p1, :L2
    goto :L3
  :L2
    if-nez v3, :L4
    move-object v3, v4
    goto :L4
  :L3
    return-object v4
  :L4
    add-int/lit8 v2, v2, -1
    goto :L0
  :L5
    return-object v3
.end method

.method findFirstVisibleItemClosestToStart(Z)Landroid/view/View;
  .registers 10
  .line 1331
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v0
  .line 1332
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v1
  .line 1333
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v2
    const/4 v3, 0
    const/4 v4, 0
  :L0
    if-ge v4, v2, :L5
  .line 1336
    invoke-virtual { p0, v4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  .line 1337
    iget-object v6, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v6, v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v6
  .line 1338
    iget-object v7, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v7, v5 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v7
    if-le v7, v0, :L4
    if-lt v6, v1, :L1
    goto :L4
  :L1
    if-ge v6, v0, :L3
    if-nez p1, :L2
    goto :L3
  :L2
    if-nez v3, :L4
    move-object v3, v5
    goto :L4
  :L3
    return-object v5
  :L4
    add-int/lit8 v4, v4, 1
    goto :L0
  :L5
    return-object v3
.end method

.method findFirstVisibleItemPositionInt()I
  .registers 3
  .line 1319
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    const/4 v1, 1
    if-eqz v0, :L0
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemClosestToEnd(Z)Landroid/view/View;
    move-result-object v0
    goto :L1
  :L0
  .line 1320
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemClosestToStart(Z)Landroid/view/View;
    move-result-object v0
  :L1
    if-nez v0, :L2
    const/4 v0, -1
    return v0
  :L2
  .line 1321
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    return v0
.end method

.method public findFirstVisibleItemPositions([I)[I
  .registers 5
    if-nez p1, :L0
  .line 967
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    new-array p1, p1, [I
    goto :L1
  :L0
  .line 968
    array-length v0, p1
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-lt v0, v1, :L4
  :L1
    const/4 v0, 0
  :L2
  .line 972
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v0, v1, :L3
  .line 973
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->findFirstVisibleItemPosition()I
    move-result v1
    aput v1, p1, v0
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
    return-object p1
  :L4
  .line 969
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Provided int[]'s size must be more than or equal to span count. Expected:"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", array size:"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    array-length p1, p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public findLastCompletelyVisibleItemPositions([I)[I
  .registers 5
    if-nez p1, :L0
  .line 1063
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    new-array p1, p1, [I
    goto :L1
  :L0
  .line 1064
    array-length v0, p1
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-lt v0, v1, :L4
  :L1
    const/4 v0, 0
  :L2
  .line 1068
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v0, v1, :L3
  .line 1069
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->findLastCompletelyVisibleItemPosition()I
    move-result v1
    aput v1, p1, v0
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
    return-object p1
  :L4
  .line 1065
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Provided int[]'s size must be more than or equal to span count. Expected:"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", array size:"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    array-length p1, p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public findLastVisibleItemPositions([I)[I
  .registers 5
    if-nez p1, :L0
  .line 1031
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    new-array p1, p1, [I
    goto :L1
  :L0
  .line 1032
    array-length v0, p1
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-lt v0, v1, :L4
  :L1
    const/4 v0, 0
  :L2
  .line 1036
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v0, v1, :L3
  .line 1037
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->findLastVisibleItemPosition()I
    move-result v1
    aput v1, p1, v0
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
    return-object p1
  :L4
  .line 1033
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Provided int[]'s size must be more than or equal to span count. Expected:"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", array size:"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    array-length p1, p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public generateDefaultLayoutParams()Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .registers 4
  .line 2222
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    const/4 v1, -2
    const/4 v2, -1
    if-nez v0, :L0
  .line 2223
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    invoke-direct { v0, v1, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;-><init>(II)V
    return-object v0
  :L0
  .line 2226
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    invoke-direct { v0, v2, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;-><init>(II)V
    return-object v0
.end method

.method public generateLayoutParams(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .registers 4
  .line 2233
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    invoke-direct { v0, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-object v0
.end method

.method public generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .registers 3
  .line 2238
    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v0, :L0
  .line 2239
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;
    invoke-direct { v0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
    return-object v0
  :L0
  .line 2241
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    invoke-direct { v0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method getFirstChildPosition()I
  .registers 3
  .line 2182
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 2183
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    return v0
.end method

.method public getGapStrategy()I
  .registers 2
  .line 499
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mGapStrategy:I
    return v0
.end method

.method getLastChildPosition()I
  .registers 2
  .line 2177
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
    add-int/lit8 v0, v0, -1
  .line 2178
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    return v0
.end method

.method public getOrientation()I
  .registers 2
  .line 2251
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    return v0
.end method

.method public getReverseLayout()Z
  .registers 2
  .line 579
    iget-boolean v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mReverseLayout:Z
    return v0
.end method

.method public getSpanCount()I
  .registers 2
  .line 538
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    return v0
.end method

.method hasGapsToFix()Landroid/view/View;
  .registers 13
  .line 339
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    add-int/lit8 v1, v0, -1
  .line 340
    new-instance v2, Ljava/util/BitSet;
    iget v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    invoke-direct { v2, v3 }, Ljava/util/BitSet;-><init>(I)V
  .line 341
    iget v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    const/4 v4, 0
    const/4 v5, 1
    invoke-virtual { v2, v4, v3, v5 }, Ljava/util/BitSet;->set(IIZ)V
  .line 344
    iget v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    const/4 v6, -1
    if-ne v3, v5, :L0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->isLayoutRTL()Z
    move-result v3
    if-eqz v3, :L0
    move v3, v5
    goto :L1
  :L0
    move v3, v6
  :L1
  .line 346
    iget-boolean v7, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eqz v7, :L2
    move v0, v6
    goto :L3
  :L2
    move v1, v4
  :L3
    if-ge v1, v0, :L4
    move v6, v5
  :L4
    if-eq v1, v0, :L18
  .line 355
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v7
  .line 356
    invoke-virtual { v7 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v8
    check-cast v8, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
  .line 357
    iget-object v9, v8, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iget v9, v9, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    invoke-virtual { v2, v9 }, Ljava/util/BitSet;->get(I)Z
    move-result v9
    if-eqz v9, :L6
  .line 358
    iget-object v9, v8, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    invoke-direct { p0, v9 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->checkSpanForGap(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;)Z
    move-result v9
    if-eqz v9, :L5
    goto :L16
  :L5
  .line 361
    iget-object v9, v8, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iget v9, v9, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    invoke-virtual { v2, v9 }, Ljava/util/BitSet;->clear(I)V
  :L6
  .line 363
    iget-boolean v9, v8, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
    if-eqz v9, :L7
    goto :L17
  :L7
    add-int v9, v1, v6
    if-eq v9, v0, :L17
  .line 368
    invoke-virtual { p0, v9 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildAt(I)Landroid/view/View;
    move-result-object v9
  .line 370
    iget-boolean v10, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eqz v10, :L9
  .line 372
    iget-object v10, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v10, v7 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v10
  .line 373
    iget-object v11, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v11, v9 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result v11
    if-ge v10, v11, :L8
    goto :L16
  :L8
    if-ne v10, v11, :L17
    goto :L11
  :L9
  .line 380
    iget-object v10, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v10, v7 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v10
  .line 381
    iget-object v11, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v11, v9 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v11
    if-le v10, v11, :L10
    goto :L16
  :L10
    if-ne v10, v11, :L17
  :L11
  .line 390
    invoke-virtual { v9 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v9
    check-cast v9, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
  .line 391
    iget-object v8, v8, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iget v8, v8, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    iget-object v9, v9, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iget v9, v9, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    sub-int/2addr v8, v9
    if-gez v8, :L12
    move v8, v5
    goto :L13
  :L12
    move v8, v4
  :L13
    if-gez v3, :L14
    move v9, v5
    goto :L15
  :L14
    move v9, v4
  :L15
    if-eq v8, v9, :L17
  :L16
    return-object v7
  :L17
    add-int/2addr v1, v6
    goto :L4
  :L18
    const/4 v0, 0
    return-object v0
.end method

.method public invalidateSpanAssignments()V
  .registers 2
  .line 548
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->clear()V
  .line 549
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
    return-void
.end method

.method public isAutoMeasureEnabled()Z
  .registers 2
  .line 253
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mGapStrategy:I
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isLayoutRTL()Z
  .registers 3
  .line 567
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
    return v1
  :L0
    const/4 v0, 0
    return v0
.end method

.method public offsetChildrenHorizontal(I)V
  .registers 4
  .line 1460
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->offsetChildrenHorizontal(I)V
    const/4 v0, 0
  :L0
  .line 1461
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v0, v1, :L1
  .line 1462
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->onOffset(I)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method

.method public offsetChildrenVertical(I)V
  .registers 4
  .line 1468
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->offsetChildrenVertical(I)V
    const/4 v0, 0
  :L0
  .line 1469
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v0, v1, :L1
  .line 1470
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v0
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->onOffset(I)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method

.method public onAdapterChanged(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .registers 3
  .line 611
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->clear()V
    const/4 p1, 0
  :L0
  .line 612
    iget p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge p1, p2, :L1
  .line 613
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object p2, p2, p1
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->clear()V
    add-int/lit8 p1, p1, 1
    goto :L0
  :L1
    return-void
.end method

.method public onDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .registers 4
  .line 322
    invoke-super { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .line 324
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mCheckForGapsRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->removeCallbacks(Ljava/lang/Runnable;)Z
    const/4 p2, 0
  :L0
  .line 325
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge p2, v0, :L1
  .line 326
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v0, v0, p2
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->clear()V
    add-int/lit8 p2, p2, 1
    goto :L0
  :L1
  .line 329
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method public onFocusSearchFailed(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)Landroid/view/View;
  .registers 13
  .line 2258
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 2262
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findContainingItemView(Landroid/view/View;)Landroid/view/View;
    move-result-object p1
    if-nez p1, :L1
    return-object v1
  :L1
  .line 2267
    invoke-direct { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->resolveShouldLayoutReverse()V
  .line 2268
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->convertFocusDirectionToLayoutDirection(I)I
    move-result p2
    const/high16 v0, -32768
    if-ne p2, v0, :L2
    return-object v1
  :L2
  .line 2272
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
  .line 2273
    iget-boolean v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mFullSpan:Z
  .line 2274
    iget-object v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->mSpan:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    const/4 v3, 1
    if-ne p2, v3, :L3
  .line 2277
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getLastChildPosition()I
    move-result v4
    goto :L4
  :L3
  .line 2279
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getFirstChildPosition()I
    move-result v4
  :L4
  .line 2281
    invoke-direct { p0, v4, p4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateLayoutState(ILandroidx/recyclerview/widget/RecyclerView$State;)V
  .line 2282
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setLayoutStateDirection(I)V
  .line 2284
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v6, v5, Landroidx/recyclerview/widget/LayoutState;->mItemDirection:I
    add-int/2addr v6, v4
    iput v6, v5, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
  .line 2285
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget-object v6, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result v6
    int-to-float v6, v6
    const v7, 1051372203
    mul-float/2addr v6, v7
    float-to-int v6, v6
    iput v6, v5, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
  .line 2286
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iput-boolean v3, v5, Landroidx/recyclerview/widget/LayoutState;->mStopInFocusable:Z
  .line 2287
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    const/4 v6, 0
    iput-boolean v6, v5, Landroidx/recyclerview/widget/LayoutState;->mRecycle:Z
  .line 2288
    iget-object v5, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { p0, p3, v5, p4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;)I
  .line 2289
    iget-boolean p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    iput-boolean p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutFromEnd:Z
    if-nez v2, :L5
  .line 2291
    invoke-virtual { v0, v4, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getFocusableViewAfter(II)Landroid/view/View;
    move-result-object p3
    if-eqz p3, :L5
    if-eq p3, p1, :L5
    return-object p3
  :L5
  .line 2299
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->preferLastSpan(I)Z
    move-result p3
    if-eqz p3, :L8
  .line 2300
    iget p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    sub-int/2addr p3, v3
  :L6
    if-ltz p3, :L11
  .line 2301
    iget-object p4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object p4, p4, p3
    invoke-virtual { p4, v4, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getFocusableViewAfter(II)Landroid/view/View;
    move-result-object p4
    if-eqz p4, :L7
    if-eq p4, p1, :L7
    return-object p4
  :L7
    add-int/lit8 p3, p3, -1
    goto :L6
  :L8
    move p3, v6
  :L9
  .line 2307
    iget p4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge p3, p4, :L11
  .line 2308
    iget-object p4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object p4, p4, p3
    invoke-virtual { p4, v4, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getFocusableViewAfter(II)Landroid/view/View;
    move-result-object p4
    if-eqz p4, :L10
    if-eq p4, p1, :L10
    return-object p4
  :L10
    add-int/lit8 p3, p3, 1
    goto :L9
  :L11
  .line 2319
    iget-boolean p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mReverseLayout:Z
    xor-int/2addr p3, v3
    const/4 p4, -1
    if-ne p2, p4, :L12
    move p4, v3
    goto :L13
  :L12
    move p4, v6
  :L13
    if-ne p3, p4, :L14
    move p3, v3
    goto :L15
  :L14
    move p3, v6
  :L15
    if-nez v2, :L18
    if-eqz p3, :L16
  .line 2323
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->findFirstPartiallyVisibleItemPosition()I
    move-result p4
    goto :L17
  :L16
  .line 2324
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->findLastPartiallyVisibleItemPosition()I
    move-result p4
  :L17
  .line 2322
    invoke-virtual { p0, p4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object p4
    if-eqz p4, :L18
    if-eq p4, p1, :L18
    return-object p4
  :L18
  .line 2330
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->preferLastSpan(I)Z
    move-result p2
    if-eqz p2, :L24
  .line 2331
    iget p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    sub-int/2addr p2, v3
  :L19
    if-ltz p2, :L28
  .line 2332
    iget p4, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->mIndex:I
    if-ne p2, p4, :L20
    goto :L23
  :L20
    if-eqz p3, :L21
  .line 2336
    iget-object p4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object p4, p4, p2
    invoke-virtual { p4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->findFirstPartiallyVisibleItemPosition()I
    move-result p4
    goto :L22
  :L21
  .line 2337
    iget-object p4, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object p4, p4, p2
    invoke-virtual { p4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->findLastPartiallyVisibleItemPosition()I
    move-result p4
  :L22
  .line 2335
    invoke-virtual { p0, p4 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object p4
    if-eqz p4, :L23
    if-eq p4, p1, :L23
    return-object p4
  :L23
    add-int/lit8 p2, p2, -1
    goto :L19
  :L24
  .line 2343
    iget p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v6, p2, :L28
    if-eqz p3, :L25
  .line 2345
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object p2, p2, v6
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->findFirstPartiallyVisibleItemPosition()I
    move-result p2
    goto :L26
  :L25
  .line 2346
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object p2, p2, v6
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->findLastPartiallyVisibleItemPosition()I
    move-result p2
  :L26
  .line 2344
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object p2
    if-eqz p2, :L27
    if-eq p2, p1, :L27
    return-object p2
  :L27
    add-int/lit8 v6, v6, 1
    goto :L24
  :L28
    return-object v1
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 4
  .line 1294
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
  .line 1295
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    if-lez v0, :L2
    const/4 v0, 0
  .line 1296
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemClosestToStart(Z)Landroid/view/View;
    move-result-object v1
  .line 1297
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemClosestToEnd(Z)Landroid/view/View;
    move-result-object v0
    if-eqz v1, :L2
    if-nez v0, :L0
    goto :L2
  :L0
  .line 1301
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v1
  .line 1302
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPosition(Landroid/view/View;)I
    move-result v0
    if-ge v1, v0, :L1
  .line 1304
    invoke-virtual { p1, v1 }, Landroid/view/accessibility/AccessibilityEvent;->setFromIndex(I)V
  .line 1305
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setToIndex(I)V
    return-void
  :L1
  .line 1307
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityEvent;->setFromIndex(I)V
  .line 1308
    invoke-virtual { p1, v1 }, Landroid/view/accessibility/AccessibilityEvent;->setToIndex(I)V
  :L2
    return-void
.end method

.method public onItemsAdded(Landroidx/recyclerview/widget/RecyclerView;II)V
  .registers 4
    const/4 p1, 1
  .line 1481
    invoke-direct { p0, p2, p3, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->handleUpdate(III)V
    return-void
.end method

.method public onItemsChanged(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 2
  .line 1486
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->clear()V
  .line 1487
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
    return-void
.end method

.method public onItemsMoved(Landroidx/recyclerview/widget/RecyclerView;III)V
  .registers 5
    const/16 p1, 8
  .line 1492
    invoke-direct { p0, p2, p3, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->handleUpdate(III)V
    return-void
.end method

.method public onItemsRemoved(Landroidx/recyclerview/widget/RecyclerView;II)V
  .registers 4
    const/4 p1, 2
  .line 1476
    invoke-direct { p0, p2, p3, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->handleUpdate(III)V
    return-void
.end method

.method public onItemsUpdated(Landroidx/recyclerview/widget/RecyclerView;IILjava/lang/Object;)V
  .registers 5
    const/4 p1, 4
  .line 1498
    invoke-direct { p0, p2, p3, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->handleUpdate(III)V
    return-void
.end method

.method public onLayoutChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 4
    const/4 v0, 1
  .line 604
    invoke-direct { p0, p1, p2, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->onLayoutChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;Z)V
    return-void
.end method

.method public onLayoutCompleted(Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 2
  .line 734
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onLayoutCompleted(Landroidx/recyclerview/widget/RecyclerView$State;)V
    const/4 p1, -1
  .line 735
    iput p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    const/high16 p1, -32768
  .line 736
    iput p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPositionOffset:I
    const/4 p1, 0
  .line 737
    iput-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
  .line 738
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mAnchorInfo:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->reset()V
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 4
  .line 1230
    instance-of v0, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-eqz v0, :L1
  .line 1231
    check-cast p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iput-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
  .line 1232
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 1233
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->invalidateAnchorPositionInfo()V
  .line 1234
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->invalidateSpanInfo()V
  :L0
  .line 1236
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
  :L1
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
  .registers 5
  .line 1244
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-eqz v0, :L0
  .line 1245
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;-><init>(Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;)V
    return-object v0
  :L0
  .line 1247
    new-instance v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;-><init>()V
  .line 1248
    iget-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mReverseLayout:Z
    iput-boolean v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mReverseLayout:Z
  .line 1249
    iget-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutFromEnd:Z
    iput-boolean v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mAnchorLayoutFromEnd:Z
  .line 1250
    iget-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutRTL:Z
    iput-boolean v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mLastLayoutRTL:Z
  .line 1252
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    const/4 v2, 0
    if-eqz v1, :L1
    iget-object v1, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    if-eqz v1, :L1
  .line 1253
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    iget-object v1, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mData:[I
    iput-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanLookup:[I
  .line 1254
    iget-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanLookup:[I
    array-length v1, v1
    iput v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanLookupSize:I
  .line 1255
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLazySpanLookup:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;
    iget-object v1, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LazySpanLookup;->mFullSpanItems:Ljava/util/List;
    iput-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mFullSpanItems:Ljava/util/List;
    goto :L2
  :L1
  .line 1257
    iput v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanLookupSize:I
  :L2
  .line 1260
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v1
    if-lez v1, :L10
  .line 1261
    iget-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutFromEnd:Z
    if-eqz v1, :L3
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getLastChildPosition()I
    move-result v1
    goto :L4
  :L3
  .line 1262
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getFirstChildPosition()I
    move-result v1
  :L4
    iput v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mAnchorPosition:I
  .line 1263
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemPositionInt()I
    move-result v1
    iput v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mVisibleAnchorPosition:I
  .line 1264
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    iput v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanOffsetsSize:I
  .line 1265
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    new-array v1, v1, [I
    iput-object v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanOffsets:[I
  :L5
  .line 1266
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge v2, v1, :L9
  .line 1268
    iget-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutFromEnd:Z
    const/high16 v3, -32768
    if-eqz v1, :L6
  .line 1269
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v2
    invoke-virtual { v1, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getEndLine(I)I
    move-result v1
    if-eq v1, v3, :L8
  .line 1271
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v3
    goto :L7
  :L6
  .line 1274
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    aget-object v1, v1, v2
    invoke-virtual { v1, v3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;->getStartLine(I)I
    move-result v1
    if-eq v1, v3, :L8
  .line 1276
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v3
  :L7
    sub-int/2addr v1, v3
  :L8
  .line 1279
    iget-object v3, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanOffsets:[I
    aput v1, v3, v2
    add-int/lit8 v2, v2, 1
    goto :L5
  :L9
    return-object v0
  :L10
    const/4 v1, -1
  .line 1282
    iput v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mAnchorPosition:I
  .line 1283
    iput v1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mVisibleAnchorPosition:I
  .line 1284
    iput v2, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanOffsetsSize:I
    return-object v0
.end method

.method public onScrollStateChanged(I)V
  .registers 2
    if-nez p1, :L0
  .line 316
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->checkForGaps()Z
  :L0
    return-void
.end method

.method prepareLayoutStateForDelta(ILandroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 7
    const/4 v0, 1
    if-lez p1, :L0
  .line 2136
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getLastChildPosition()I
    move-result v1
    move v2, v0
    goto :L1
  :L0
  .line 2139
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getFirstChildPosition()I
    move-result v1
    const/4 v2, -1
  :L1
  .line 2141
    iget-object v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iput-boolean v0, v3, Landroidx/recyclerview/widget/LayoutState;->mRecycle:Z
  .line 2142
    invoke-direct { p0, v1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateLayoutState(ILandroidx/recyclerview/widget/RecyclerView$State;)V
  .line 2143
    invoke-direct { p0, v2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setLayoutStateDirection(I)V
  .line 2144
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v0, p2, Landroidx/recyclerview/widget/LayoutState;->mItemDirection:I
    add-int/2addr v1, v0
    iput v1, p2, Landroidx/recyclerview/widget/LayoutState;->mCurrentPosition:I
  .line 2145
    iget-object p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    iput p1, p2, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
    return-void
.end method

.method scrollBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 6
  .line 2149
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getChildCount()I
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L4
    if-nez p1, :L0
    goto :L4
  :L0
  .line 2153
    invoke-virtual { p0, p1, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->prepareLayoutStateForDelta(ILandroidx/recyclerview/widget/RecyclerView$State;)V
  .line 2154
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { p0, p2, v0, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->fill(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p3
  .line 2155
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iget v0, v0, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
    if-ge v0, p3, :L1
    goto :L3
  :L1
    if-gez p1, :L2
    neg-int p1, p3
    goto :L3
  :L2
    move p1, p3
  :L3
  .line 2168
    iget-object p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    neg-int v0, p1
    invoke-virtual { p3, v0 }, Landroidx/recyclerview/widget/OrientationHelper;->offsetChildren(I)V
  .line 2170
    iget-boolean p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    iput-boolean p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLastLayoutFromEnd:Z
  .line 2171
    iget-object p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    iput v1, p3, Landroidx/recyclerview/widget/LayoutState;->mAvailable:I
  .line 2172
    iget-object p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mLayoutState:Landroidx/recyclerview/widget/LayoutState;
    invoke-direct { p0, p2, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->recycle(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/LayoutState;)V
    return p1
  :L4
    return v1
.end method

.method public scrollHorizontallyBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 4
  .line 2007
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->scrollBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public scrollToPosition(I)V
  .registers 3
  .line 2051
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-eqz v0, :L0
    iget v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mAnchorPosition:I
    if-eq v0, p1, :L0
  .line 2052
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->invalidateAnchorPositionInfo()V
  :L0
  .line 2054
    iput p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    const/high16 p1, -32768
  .line 2055
    iput p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPositionOffset:I
  .line 2056
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
    return-void
.end method

.method public scrollToPositionWithOffset(II)V
  .registers 4
  .line 2073
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-eqz v0, :L0
  .line 2074
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->invalidateAnchorPositionInfo()V
  :L0
  .line 2076
    iput p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
  .line 2077
    iput p2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPositionOffset:I
  .line 2078
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
    return-void
.end method

.method public scrollVerticallyBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
  .registers 4
  .line 2013
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->scrollBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    return p1
.end method

.method public setGapStrategy(I)V
  .registers 3
    const/4 v0, 0
  .line 512
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .line 513
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mGapStrategy:I
    if-ne p1, v0, :L0
    return-void
  :L0
    if-eqz p1, :L2
    const/4 v0, 2
    if-ne p1, v0, :L1
    goto :L2
  :L1
  .line 518
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "invalid gap strategy. Must be GAP_HANDLING_NONE or GAP_HANDLING_MOVE_ITEMS_BETWEEN_SPANS"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 521
    iput p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mGapStrategy:I
  .line 522
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
    return-void
.end method

.method public setMeasuredDimension(Landroid/graphics/Rect;II)V
  .registers 8
  .line 586
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingLeft()I
    move-result v0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingRight()I
    move-result v1
    add-int/2addr v0, v1
  .line 587
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingTop()I
    move-result v1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getPaddingBottom()I
    move-result v2
    add-int/2addr v1, v2
  .line 588
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    const/4 v3, 1
    if-ne v2, v3, :L0
  .line 589
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result p1
    add-int/2addr p1, v1
  .line 590
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMinimumHeight()I
    move-result v1
    invoke-static { p3, p1, v1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->chooseSize(III)I
    move-result p1
  .line 591
    iget p3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    mul-int/2addr p3, v1
    add-int/2addr p3, v0
  .line 592
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMinimumWidth()I
    move-result v0
  .line 591
    invoke-static { p2, p3, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->chooseSize(III)I
    move-result p2
    goto :L1
  :L0
  .line 594
    invoke-virtual { p1 }, Landroid/graphics/Rect;->width()I
    move-result p1
    add-int/2addr p1, v0
  .line 595
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMinimumWidth()I
    move-result v0
    invoke-static { p2, p1, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->chooseSize(III)I
    move-result p2
  .line 596
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    mul-int/2addr p1, v0
    add-int/2addr p1, v1
  .line 597
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getMinimumHeight()I
    move-result v0
  .line 596
    invoke-static { p3, p1, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->chooseSize(III)I
    move-result p1
  :L1
  .line 599
    invoke-virtual { p0, p2, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->setMeasuredDimension(II)V
    return-void
.end method

.method public setOrientation(I)V
  .registers 3
    if-eqz p1, :L1
    const/4 v0, 1
    if-ne p1, v0, :L0
    goto :L1
  :L0
  .line 449
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "invalid orientation."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    const/4 v0, 0
  .line 451
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .line 452
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
    if-ne p1, v0, :L2
    return-void
  :L2
  .line 455
    iput p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mOrientation:I
  .line 456
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 457
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    iput-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 458
    iput-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 459
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
    return-void
.end method

.method public setReverseLayout(Z)V
  .registers 3
    const/4 v0, 0
  .line 476
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .line 477
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-eqz v0, :L0
    iget-boolean v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mReverseLayout:Z
    if-eq v0, p1, :L0
  .line 478
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iput-boolean p1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mReverseLayout:Z
  :L0
  .line 480
    iput-boolean p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mReverseLayout:Z
  .line 481
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
    return-void
.end method

.method public setSpanCount(I)V
  .registers 4
    const/4 v0, 0
  .line 428
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .line 429
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-eq p1, v0, :L2
  .line 430
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->invalidateSpanAssignments()V
  .line 431
    iput p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
  .line 432
    new-instance p1, Ljava/util/BitSet;
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    invoke-direct { p1, v0 }, Ljava/util/BitSet;-><init>(I)V
    iput-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mRemainingSpans:Ljava/util/BitSet;
  .line 433
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    new-array p1, p1, [Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    iput-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    const/4 p1, 0
  :L0
  .line 434
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    if-ge p1, v0, :L1
  .line 435
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpans:[Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    new-instance v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;
    invoke-direct { v1, p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$Span;-><init>(Landroidx/recyclerview/widget/StaggeredGridLayoutManager;I)V
    aput-object v1, v0, p1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L1
  .line 437
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->requestLayout()V
  :L2
    return-void
.end method

.method public smoothScrollToPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V
  .registers 4
  .line 2044
    new-instance p2, Landroidx/recyclerview/widget/LinearSmoothScroller;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-direct { p2, p1 }, Landroidx/recyclerview/widget/LinearSmoothScroller;-><init>(Landroid/content/Context;)V
  .line 2045
    invoke-virtual { p2, p3 }, Landroidx/recyclerview/widget/LinearSmoothScroller;->setTargetPosition(I)V
  .line 2046
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->startSmoothScroll(Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;)V
    return-void
.end method

.method public supportsPredictiveItemAnimations()Z
  .registers 2
  .line 943
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method updateAnchorFromPendingData(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;)Z
  .registers 7
  .line 857
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L20
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    const/4 v2, -1
    if-ne v0, v2, :L0
    goto/16 :L20
  :L0
    const/high16 v3, -32768
    if-ltz v0, :L19
  .line 861
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result p1
    if-lt v0, p1, :L1
    goto/16 :L19
  :L1
  .line 867
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    const/4 v0, 1
    if-eqz p1, :L3
    iget p1, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mAnchorPosition:I
    if-eq p1, v2, :L3
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingSavedState:Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;
    iget p1, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$SavedState;->mSpanOffsetsSize:I
    if-ge p1, v0, :L2
    goto :L3
  :L2
  .line 928
    iput v3, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
  .line 929
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    iput p1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mPosition:I
    goto/16 :L18
  :L3
  .line 870
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findViewByPosition(I)Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L14
  .line 874
    iget-boolean v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mShouldReverseLayout:Z
    if-eqz v1, :L4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getLastChildPosition()I
    move-result v1
    goto :L5
  :L4
  .line 875
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getFirstChildPosition()I
    move-result v1
  :L5
    iput v1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mPosition:I
  .line 876
    iget v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPositionOffset:I
    if-eq v1, v3, :L8
  .line 877
    iget-boolean v1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    if-eqz v1, :L6
  .line 878
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v1
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPositionOffset:I
    sub-int/2addr v1, v2
  .line 880
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result p1
    sub-int/2addr v1, p1
    iput v1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
    goto :L7
  :L6
  .line 882
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v1
    iget v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPositionOffset:I
    add-int/2addr v1, v2
  .line 884
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result p1
    sub-int/2addr v1, p1
    iput v1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
  :L7
    return v0
  :L8
  .line 890
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedMeasurement(Landroid/view/View;)I
    move-result v1
  .line 891
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getTotalSpace()I
    move-result v2
    if-le v1, v2, :L11
  .line 893
    iget-boolean p1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
    if-eqz p1, :L9
  .line 894
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result p1
    goto :L10
  :L9
  .line 895
    iget-object p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result p1
  :L10
    iput p1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
    return v0
  :L11
  .line 899
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedStart(Landroid/view/View;)I
    move-result v1
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 900
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/OrientationHelper;->getStartAfterPadding()I
    move-result v2
    sub-int/2addr v1, v2
    if-gez v1, :L12
    neg-int p1, v1
  .line 902
    iput p1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
    return v0
  :L12
  .line 905
    iget-object v1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/OrientationHelper;->getEndAfterPadding()I
    move-result v1
    iget-object v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPrimaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 906
    invoke-virtual { v2, p1 }, Landroidx/recyclerview/widget/OrientationHelper;->getDecoratedEnd(Landroid/view/View;)I
    move-result p1
    sub-int/2addr v1, p1
    if-gez v1, :L13
  .line 908
    iput v1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
    return v0
  :L13
  .line 912
    iput v3, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mOffset:I
    goto :L18
  :L14
  .line 916
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
    iput p1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mPosition:I
  .line 917
    iget p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPositionOffset:I
    if-ne p1, v3, :L16
  .line 918
    iget p1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mPosition:I
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->calculateScrollDirectionForPosition(I)I
    move-result p1
    if-ne p1, v0, :L15
    move v1, v0
  :L15
  .line 920
    iput-boolean v1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mLayoutFromEnd:Z
  .line 921
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->assignCoordinateFromPadding()V
    goto :L17
  :L16
  .line 923
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->assignCoordinateFromPadding(I)V
  :L17
  .line 925
    iput-boolean v0, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mInvalidateOffsets:Z
  :L18
    return v0
  :L19
  .line 862
    iput v2, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPosition:I
  .line 863
    iput v3, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mPendingScrollPositionOffset:I
  :L20
    return v1
.end method

.method updateAnchorInfoForLayout(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;)V
  .registers 4
  .line 830
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateAnchorFromPendingData(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 833
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->updateAnchorFromChildren(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;)Z
    move-result p1
    if-eqz p1, :L2
  :L1
    return-void
  :L2
  .line 839
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->assignCoordinateFromPadding()V
    const/4 p1, 0
  .line 840
    iput p1, p2, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$AnchorInfo;->mPosition:I
    return-void
.end method

.method updateMeasureSpecs(I)V
  .registers 3
  .line 935
    iget v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSpanCount:I
    div-int v0, p1, v0
    iput v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSizePerSpan:I
  .line 937
    iget-object v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mSecondaryOrientation:Landroidx/recyclerview/widget/OrientationHelper;
  .line 938
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/OrientationHelper;->getMode()I
    move-result v0
  .line 937
    invoke-static { p1, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->mFullSizeSpec:I
    return-void
.end method
