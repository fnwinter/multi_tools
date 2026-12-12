.class Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;
.super Ljava/lang/Object;
.implements Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;
.source "GapWorker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/GapWorker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "LayoutPrefetchRegistryImpl"
.end annotation

.field mCount:I

.field mPrefetchArray:[I

.field mPrefetchDx:I

.field mPrefetchDy:I

.method constructor <init>()V
  .registers 1
  .line 65
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public addPosition(II)V
  .registers 8
    if-ltz p1, :L3
    if-ltz p2, :L2
  .line 121
    iget v0, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mCount:I
    mul-int/lit8 v1, v0, 2
  .line 122
    iget-object v2, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchArray:[I
    const/4 v3, 4
    if-nez v2, :L0
  .line 123
    new-array v0, v3, [I
    iput-object v0, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchArray:[I
    const/4 v2, -1
  .line 124
    invoke-static { v0, v2 }, Ljava/util/Arrays;->fill([II)V
    goto :L1
  :L0
  .line 125
    array-length v4, v2
    if-lt v1, v4, :L1
    mul-int/2addr v0, v3
  .line 127
    new-array v0, v0, [I
    iput-object v0, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchArray:[I
  .line 128
    array-length v3, v2
    const/4 v4, 0
    invoke-static { v2, v4, v0, v4, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L1
  .line 132
    iget-object v0, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchArray:[I
    aput p1, v0, v1
    add-int/lit8 v1, v1, 1
  .line 133
    aput p2, v0, v1
  .line 135
    iget p1, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mCount:I
    add-int/lit8 p1, p1, 1
    iput p1, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mCount:I
    return-void
  :L2
  .line 117
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Pixel distance must be non-negative"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
  .line 113
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Layout positions must be non-negative"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method clearPrefetchPositions()V
  .registers 3
  .line 152
    iget-object v0, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchArray:[I
    if-eqz v0, :L0
    const/4 v1, -1
  .line 153
    invoke-static { v0, v1 }, Ljava/util/Arrays;->fill([II)V
  :L0
    const/4 v0, 0
  .line 155
    iput v0, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mCount:I
    return-void
.end method

.method collectPrefetchPositionsFromView(Landroidx/recyclerview/widget/RecyclerView;Z)V
  .registers 7
    const/4 v0, 0
  .line 79
    iput v0, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mCount:I
  .line 80
    iget-object v0, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchArray:[I
    if-eqz v0, :L0
    const/4 v1, -1
  .line 81
    invoke-static { v0, v1 }, Ljava/util/Arrays;->fill([II)V
  :L0
  .line 84
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
  .line 85
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v1, :L3
    if-eqz v0, :L3
  .line 87
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->isItemPrefetchEnabled()Z
    move-result v1
    if-eqz v1, :L3
    if-eqz p2, :L1
  .line 91
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/AdapterHelper;->hasPendingUpdates()Z
    move-result v1
    if-nez v1, :L2
  .line 92
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v1
    invoke-virtual { v0, v1, p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->collectInitialPrefetchPositions(ILandroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V
    goto :L2
  :L1
  .line 96
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->hasPendingAdapterUpdates()Z
    move-result v1
    if-nez v1, :L2
  .line 97
    iget v1, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchDx:I
    iget v2, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchDy:I
    iget-object v3, p1, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, v1, v2, v3, p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->collectAdjacentPrefetchPositions(IILandroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$LayoutManager$LayoutPrefetchRegistry;)V
  :L2
  .line 102
    iget v1, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mCount:I
    iget v2, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mPrefetchMaxCountObserved:I
    if-le v1, v2, :L3
  .line 103
    iget v1, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mCount:I
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mPrefetchMaxCountObserved:I
  .line 104
    iput-boolean p2, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mPrefetchMaxObservedInInitialPrefetch:Z
  .line 105
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->updateViewCacheSize()V
  :L3
    return-void
.end method

.method lastPrefetchIncludedPosition(I)Z
  .registers 6
  .line 139
    iget-object v0, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchArray:[I
    const/4 v1, 0
    if-eqz v0, :L2
  .line 140
    iget v0, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mCount:I
    mul-int/lit8 v0, v0, 2
    move v2, v1
  :L0
    if-ge v2, v0, :L2
  .line 142
    iget-object v3, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchArray:[I
    aget v3, v3, v2
    if-ne v3, p1, :L1
    const/4 p1, 1
    return p1
  :L1
    add-int/lit8 v2, v2, 2
    goto :L0
  :L2
    return v1
.end method

.method setPrefetchVector(II)V
  .registers 3
  .line 74
    iput p1, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchDx:I
  .line 75
    iput p2, p0, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->mPrefetchDy:I
    return-void
.end method
