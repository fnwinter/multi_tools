.class public final Landroidx/recyclerview/widget/RecyclerView$Recycler;
.super Ljava/lang/Object;
.source "RecyclerView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/RecyclerView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "Recycler"
.end annotation

.field final static DEFAULT_CACHE_SIZE:I = 2

.field final mAttachedScrap:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
.end field

.field final mCachedViews:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
.end field

.field mChangedScrap:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
.end field

.field mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;

.field private mRequestedCacheMax:I

.field private final mUnmodifiableAttachedScrap:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
.end field

.field private mViewCacheExtension:Landroidx/recyclerview/widget/RecyclerView$ViewCacheExtension;

.field mViewCacheMax:I

.field final synthetic this$0:Landroidx/recyclerview/widget/RecyclerView;

.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
  .line 6466
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 6467
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    const/4 v0, 0
  .line 6468
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
  .line 6470
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
  .line 6473
    invoke-static { p1 }, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mUnmodifiableAttachedScrap:Ljava/util/List;
    const/4 p1, 2
  .line 6475
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRequestedCacheMax:I
  .line 6476
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mViewCacheMax:I
    return-void
.end method

.method private attachAccessibilityDelegateOnBind(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 4
  .line 6868
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->isAccessibilityEnabled()Z
    move-result v0
    if-eqz v0, :L3
  .line 6869
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
  .line 6870
    invoke-static { p1 }, Landroidx/core/view/ViewCompat;->getImportantForAccessibility(Landroid/view/View;)I
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
  .line 6872
    invoke-static { p1, v0 }, Landroidx/core/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V
  :L0
  .line 6875
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAccessibilityDelegate:Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;
    if-nez v0, :L1
    goto :L3
  :L1
  .line 6878
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAccessibilityDelegate:Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;->getItemDelegate()Landroidx/core/view/AccessibilityDelegateCompat;
    move-result-object v0
  .line 6879
    instance-of v1, v0, Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate;
    if-eqz v1, :L2
  .line 6882
    move-object v1, v0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate;
  .line 6883
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate;->saveOriginalDelegate(Landroid/view/View;)V
  :L2
  .line 6885
    invoke-static { p1, v0 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
  :L3
    return-void
.end method

.method private invalidateDisplayListInt(Landroid/view/ViewGroup;Z)V
  .registers 7
  .line 6896
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v1, 1
    sub-int/2addr v0, v1
  :L0
    if-ltz v0, :L2
  .line 6897
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 6898
    instance-of v3, v2, Landroid/view/ViewGroup;
    if-eqz v3, :L1
  .line 6899
    check-cast v2, Landroid/view/ViewGroup;
    invoke-direct { p0, v2, v1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->invalidateDisplayListInt(Landroid/view/ViewGroup;Z)V
  :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
    if-nez p2, :L3
    return-void
  :L3
  .line 6906
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result p2
    const/4 v0, 4
    if-ne p2, v0, :L4
    const/4 p2, 0
  .line 6907
    invoke-virtual { p1, p2 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 6908
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->setVisibility(I)V
    return-void
  :L4
  .line 6910
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getVisibility()I
    move-result p2
  .line 6911
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->setVisibility(I)V
  .line 6912
    invoke-virtual { p1, p2 }, Landroid/view/ViewGroup;->setVisibility(I)V
    return-void
.end method

.method private invalidateDisplayListInt(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
  .line 6890
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    instance-of v0, v0, Landroid/view/ViewGroup;
    if-eqz v0, :L0
  .line 6891
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    check-cast p1, Landroid/view/ViewGroup;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->invalidateDisplayListInt(Landroid/view/ViewGroup;Z)V
  :L0
    return-void
.end method

.method private maybeSendPoolingContainerAttach()V
  .registers 3
  .line 7452
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 7454
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->isAttachedToWindow()Z
    move-result v0
    if-eqz v0, :L0
  .line 7455
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->attachForPoolingContainer(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  :L0
    return-void
.end method

.method private poolingContainerDetach(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "*>;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 7460
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->poolingContainerDetach(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V
    return-void
.end method

.method private poolingContainerDetach(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "*>;Z)V"
    }
  .end annotation
  .registers 4
  .line 7464
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    if-eqz v0, :L0
  .line 7465
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->detachForPoolingContainer(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V
  :L0
    return-void
.end method

.method private tryBindViewHolderByDeadline(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;IIJ)Z
  .registers 13
    const/4 v0, 0
  .line 6573
    iput-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mBindingAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .line 6574
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iput-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 6575
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemViewType()I
    move-result v2
  .line 6576
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J
    move-result-wide v3
    const-wide v0, 9223372036854775807L
    cmp-long v0, p4, v0
    if-eqz v0, :L0
  .line 6577
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    move-wide v5, p4
  .line 6578
    invoke-virtual/range { v1 .. v6 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->willBindInTime(IJJ)Z
    move-result p4
    if-nez p4, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 6582
    iget-object p4, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object p4, p4, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { p4, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->bindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .line 6583
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J
    move-result-wide p4
  .line 6584
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemViewType()I
    move-result v0
    sub-long/2addr p4, v3
    invoke-virtual { p2, v0, p4, p5 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->factorInBindTime(IJ)V
  .line 6585
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->attachAccessibilityDelegateOnBind(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 6586
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object p2, p2, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result p2
    if-eqz p2, :L1
  .line 6587
    iput p3, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
  :L1
    const/4 p1, 1
    return p1
.end method

.method addViewHolderToRecycledViewPool(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Z)V
  .registers 7
  .line 7094
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->clearNestedRecyclerViewIfNotNested(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 7095
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
  .line 7096
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->mAccessibilityDelegate:Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;
    const/4 v2, 0
    if-eqz v1, :L2
  .line 7097
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->mAccessibilityDelegate:Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;->getItemDelegate()Landroidx/core/view/AccessibilityDelegateCompat;
    move-result-object v1
  .line 7099
    instance-of v3, v1, Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate;
    if-eqz v3, :L0
  .line 7100
    check-cast v1, Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate;
  .line 7102
    invoke-virtual { v1, v0 }, Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate$ItemDelegate;->getAndRemoveOriginalDelegateForItem(Landroid/view/View;)Landroidx/core/view/AccessibilityDelegateCompat;
    move-result-object v1
    goto :L1
  :L0
    move-object v1, v2
  :L1
  .line 7105
    invoke-static { v0, v1 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
  :L2
    if-eqz p2, :L3
  .line 7108
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->dispatchViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L3
  .line 7110
    iput-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mBindingAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .line 7111
    iput-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 7112
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getRecycledViewPool()Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    move-result-object p2
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->putRecycledView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    return-void
.end method

.method public bindViewToPosition(Landroid/view/View;I)V
  .registers 9
  .line 6608
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v1
    if-eqz v1, :L6
  .line 6614
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { p1, p2 }, Landroidx/recyclerview/widget/AdapterHelper;->findPositionOffset(I)I
    move-result v2
    if-ltz v2, :L5
  .line 6615
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result p1
    if-ge v2, p1, :L5
    const-wide v4, 9223372036854775807L
    move-object v0, p0
    move v3, p2
  .line 6620
    invoke-direct/range { v0 .. v5 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->tryBindViewHolderByDeadline(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;IIJ)Z
  .line 6622
    iget-object p1, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    if-nez p1, :L0
  .line 6625
    iget-object p1, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 6626
    iget-object p2, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p2, p1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    goto :L2
  :L0
  .line 6627
    iget-object p2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/RecyclerView;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    move-result p2
    if-nez p2, :L1
  .line 6628
    iget-object p2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p2, p1 }, Landroidx/recyclerview/widget/RecyclerView;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 6629
    iget-object p2, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p2, p1 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    goto :L2
  :L1
  .line 6631
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  :L2
    const/4 p2, 1
  .line 6634
    iput-boolean p2, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
  .line 6635
    iput-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 6636
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    if-nez v1, :L3
    goto :L4
  :L3
    const/4 p2, 0
  :L4
    iput-boolean p2, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mPendingInvalidate:Z
    return-void
  :L5
    move-object v0, p0
    move v3, p2
  .line 6616
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v1, "Inconsistency detected. Invalid item position "
    invoke-direct { p2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v1, "(offset:"
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v1, ").state:"
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
  .line 6618
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v1
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p1
  :L6
    move-object v0, p0
  .line 6610
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v1, "The view does not have a ViewHolder. You cannot pass arbitrary views to this method, they should be created by the Adapter"
    invoke-direct { p2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 6612
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public clear()V
  .registers 2
  .line 6489
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 6490
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleAndClearCachedViews()V
    return-void
.end method

.method clearOldPositions()V
  .registers 5
  .line 7524
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L1
  .line 7526
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 7527
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearOldPosition()V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 7529
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    move v2, v1
  :L2
    if-ge v2, v0, :L3
  .line 7531
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearOldPosition()V
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
  .line 7533
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    if-eqz v0, :L5
  .line 7534
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
  :L4
    if-ge v1, v0, :L5
  .line 7536
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearOldPosition()V
    add-int/lit8 v1, v1, 1
    goto :L4
  :L5
    return-void
.end method

.method clearScrap()V
  .registers 2
  .line 7183
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 7184
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    if-eqz v0, :L0
  .line 7185
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  :L0
    return-void
.end method

.method public convertPreLayoutPositionToPostLayout(I)I
  .registers 5
    if-ltz p1, :L1
  .line 6658
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v0
    if-ge p1, v0, :L1
  .line 6662
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v0
    if-nez v0, :L0
    return p1
  :L0
  .line 6665
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->findPositionOffset(I)I
    move-result p1
    return p1
  :L1
  .line 6659
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "invalid position "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". State item count is "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
  .line 6660
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method dispatchViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 5
  .line 7337
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mRecyclerListener:Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;
    if-eqz v0, :L0
  .line 7338
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mRecyclerListener:Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;
    invoke-interface { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L0
  .line 7341
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mRecyclerListeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L2
  .line 7343
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->mRecyclerListeners:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;
    invoke-interface { v2, p1 }, Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
  .line 7345
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v0, :L3
  .line 7346
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L3
  .line 7348
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    if-eqz v0, :L4
  .line 7349
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/ViewInfoStore;->removeViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L4
    return-void
.end method

.method getChangedScrapViewForPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 11
  .line 7192
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    const/4 v1, 0
    if-eqz v0, :L6
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L0
    goto :L6
  :L0
    const/4 v2, 0
    move v3, v2
  :L1
    const/16 v4, 32
    if-ge v3, v0, :L3
  .line 7197
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    invoke-virtual { v5, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 7198
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->wasReturnedFromScrap()Z
    move-result v6
    if-nez v6, :L2
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I
    move-result v6
    if-ne v6, p1, :L2
  .line 7199
    invoke-virtual { v5, v4 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
    return-object v5
  :L2
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
  .line 7204
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v3
    if-eqz v3, :L6
  .line 7205
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v3, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->findPositionOffset(I)I
    move-result p1
    if-lez p1, :L6
  .line 7206
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v3
    if-ge p1, v3, :L6
  .line 7207
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v3, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemId(I)J
    move-result-wide v5
  :L4
    if-ge v2, v0, :L6
  .line 7209
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    invoke-virtual { p1, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 7210
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->wasReturnedFromScrap()Z
    move-result v3
    if-nez v3, :L5
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemId()J
    move-result-wide v7
    cmp-long v3, v7, v5
    if-nez v3, :L5
  .line 7211
    invoke-virtual { p1, v4 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
    return-object p1
  :L5
    add-int/lit8 v2, v2, 1
    goto :L4
  :L6
    return-object v1
.end method

.method getRecycledViewPool()Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
  .registers 2
  .line 7481
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    if-nez v0, :L0
  .line 7482
    new-instance v0, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
  .line 7483
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->maybeSendPoolingContainerAttach()V
  :L0
  .line 7485
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    return-object v0
.end method

.method getScrapCount()I
  .registers 2
  .line 7175
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    return v0
.end method

.method public getScrapList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 6521
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mUnmodifiableAttachedScrap:Ljava/util/List;
    return-object v0
.end method

.method getScrapOrCachedViewForId(JIZ)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 10
  .line 7283
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L4
  .line 7285
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 7286
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemId()J
    move-result-wide v2
    cmp-long v2, v2, p1
    if-nez v2, :L3
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->wasReturnedFromScrap()Z
    move-result v2
    if-nez v2, :L3
  .line 7287
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemViewType()I
    move-result v2
    if-ne p3, v2, :L2
    const/16 p1, 32
  .line 7288
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
  .line 7289
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result p1
    if-eqz p1, :L1
  .line 7298
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result p1
    if-nez p1, :L1
    const/4 p1, 2
    const/16 p2, 14
  .line 7299
    invoke-virtual { v1, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setFlags(II)V
  :L1
    return-object v1
  :L2
    if-nez p4, :L3
  .line 7308
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  .line 7309
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    const/4 v4, 0
    invoke-virtual { v2, v3, v4 }, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V
  .line 7310
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->quickRecycleScrapView(Landroid/view/View;)V
  :L3
    add-int/lit8 v0, v0, -1
    goto :L0
  :L4
  .line 7316
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L5
    const/4 v1, 0
    if-ltz v0, :L9
  .line 7318
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 7319
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemId()J
    move-result-wide v3
    cmp-long v3, v3, p1
    if-nez v3, :L8
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isAttachedToTransitionOverlay()Z
    move-result v3
    if-nez v3, :L8
  .line 7320
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemViewType()I
    move-result v3
    if-ne p3, v3, :L7
    if-nez p4, :L6
  .line 7322
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L6
    return-object v2
  :L7
    if-nez p4, :L8
  .line 7326
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleCachedViewAt(I)V
    return-object v1
  :L8
    add-int/lit8 v0, v0, -1
    goto :L5
  :L9
    return-object v1
.end method

.method getScrapOrHiddenOrCachedHolderForPosition(IZ)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 8
  .line 7228
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L3
  .line 7232
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 7233
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->wasReturnedFromScrap()Z
    move-result v4
    if-nez v4, :L2
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I
    move-result v4
    if-ne v4, p1, :L2
  .line 7234
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isInvalid()Z
    move-result v4
    if-nez v4, :L2
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v4, v4, Landroidx/recyclerview/widget/RecyclerView$State;->mInPreLayout:Z
    if-nez v4, :L1
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v4
    if-nez v4, :L2
  :L1
    const/16 p1, 32
  .line 7235
    invoke-virtual { v3, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
    return-object v3
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
    if-nez p2, :L5
  .line 7241
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/ChildHelper;->findHiddenNonRemovedView(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L5
  .line 7245
    invoke-static { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
  .line 7246
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object p2, p2, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { p2, v0 }, Landroidx/recyclerview/widget/ChildHelper;->unhide(Landroid/view/View;)V
  .line 7247
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object p2, p2, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { p2, v0 }, Landroidx/recyclerview/widget/ChildHelper;->indexOfChild(Landroid/view/View;)I
    move-result p2
    const/4 v1, -1
    if-eq p2, v1, :L4
  .line 7252
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v1, p2 }, Landroidx/recyclerview/widget/ChildHelper;->detachViewFromParent(I)V
  .line 7253
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->scrapView(Landroid/view/View;)V
    const/16 p2, 8224
  .line 7254
    invoke-virtual { p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
    return-object p1
  :L4
  .line 7249
    new-instance p2, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "layout index should not be -1 after unhiding a view:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 7250
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p2
  :L5
  .line 7261
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
  :L6
    if-ge v1, v0, :L9
  .line 7263
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 7266
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isInvalid()Z
    move-result v3
    if-nez v3, :L8
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I
    move-result v3
    if-ne v3, p1, :L8
  .line 7267
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isAttachedToTransitionOverlay()Z
    move-result v3
    if-nez v3, :L8
    if-nez p2, :L7
  .line 7269
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { p1, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
  :L7
    return-object v2
  :L8
    add-int/lit8 v1, v1, 1
    goto :L6
  :L9
    const/4 p1, 0
    return-object p1
.end method

.method getScrapViewAt(I)Landroid/view/View;
  .registers 3
  .line 7179
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    return-object p1
.end method

.method public getViewForPosition(I)Landroid/view/View;
  .registers 3
    const/4 v0, 0
  .line 6684
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getViewForPosition(IZ)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method getViewForPosition(IZ)Landroid/view/View;
  .registers 5
    const-wide v0, 9223372036854775807L
  .line 6688
    invoke-virtual { p0, p1, p2, v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->tryGetViewHolderForPositionByDeadline(IZJ)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    return-object p1
.end method

.method markItemDecorInsetsDirty()V
  .registers 5
  .line 7542
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
  .line 7544
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 7545
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    if-eqz v2, :L1
    const/4 v3, 1
  .line 7547
    iput-boolean v3, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return-void
.end method

.method markKnownViewsInvalid()V
  .registers 5
  .line 7508
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
  .line 7510
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    if-eqz v2, :L1
    const/4 v3, 6
  .line 7512
    invoke-virtual { v2, v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
    const/4 v3, 0
  .line 7513
    invoke-virtual { v2, v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addChangePayload(Ljava/lang/Object;)V
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 7517
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v0, :L4
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v0
    if-nez v0, :L3
    goto :L4
  :L3
    return-void
  :L4
  .line 7519
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleAndClearCachedViews()V
    return-void
.end method

.method offsetPositionRecordsForInsert(II)V
  .registers 8
  .line 7393
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
  .line 7395
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    if-eqz v3, :L1
  .line 7396
    iget v4, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-lt v4, p1, :L1
  .line 7402
    invoke-virtual { v3, p2, v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->offsetPosition(IZ)V
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return-void
.end method

.method offsetPositionRecordsForMove(II)V
  .registers 11
    if-ge p1, p2, :L0
    const/4 v0, -1
    move v1, p1
    move v2, p2
    goto :L1
  :L0
    const/4 v0, 1
    move v2, p1
    move v1, p2
  :L1
  .line 7374
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 0
    move v5, v4
  :L2
    if-ge v5, v3, :L6
  .line 7376
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v6, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    if-eqz v6, :L5
  .line 7377
    iget v7, v6, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-lt v7, v1, :L5
    iget v7, v6, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-le v7, v2, :L3
    goto :L5
  :L3
  .line 7380
    iget v7, v6, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-ne v7, p1, :L4
    sub-int v7, p2, p1
  .line 7381
    invoke-virtual { v6, v7, v4 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->offsetPosition(IZ)V
    goto :L5
  :L4
  .line 7383
    invoke-virtual { v6, v0, v4 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->offsetPosition(IZ)V
  :L5
    add-int/lit8 v5, v5, 1
    goto :L2
  :L6
    return-void
.end method

.method offsetPositionRecordsForRemove(IIZ)V
  .registers 8
    add-int v0, p1, p2
  .line 7415
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
  :L0
    if-ltz v1, :L3
  .line 7417
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    if-eqz v2, :L2
  .line 7419
    iget v3, v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-lt v3, v0, :L1
    neg-int v3, p2
  .line 7425
    invoke-virtual { v2, v3, p3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->offsetPosition(IZ)V
    goto :L2
  :L1
  .line 7426
    iget v3, v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-lt v3, p1, :L2
    const/16 v3, 8
  .line 7428
    invoke-virtual { v2, v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
  .line 7429
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleCachedViewAt(I)V
  :L2
    add-int/lit8 v1, v1, -1
    goto :L0
  :L3
    return-void
.end method

.method onAdapterChanged(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "*>;",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "*>;Z)V"
    }
  .end annotation
  .registers 5
  .line 7356
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->clear()V
    const/4 v0, 1
  .line 7357
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->poolingContainerDetach(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V
  .line 7358
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getRecycledViewPool()Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    move-result-object v0
    invoke-virtual { v0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->onAdapterChanged(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V
  .line 7360
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->maybeSendPoolingContainerAttach()V
    return-void
.end method

.method onAttachedToWindow()V
  .registers 1
  .line 7470
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->maybeSendPoolingContainerAttach()V
    return-void
.end method

.method onDetachedFromWindow()V
  .registers 3
    const/4 v0, 0
  :L0
  .line 7474
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge v0, v1, :L1
  .line 7475
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-static { v1 }, Landroidx/customview/poolingcontainer/PoolingContainer;->callPoolingContainerOnRelease(Landroid/view/View;)V
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 7477
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->poolingContainerDetach(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method

.method quickRecycleScrapView(Landroid/view/View;)V
  .registers 3
  .line 7121
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    const/4 v0, 0
  .line 7122
    iput-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mScrapContainer:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    const/4 v0, 0
  .line 7123
    iput-boolean v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mInChangeScrap:Z
  .line 7124
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearReturnedFromScrapFlag()V
  .line 7125
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleViewHolderInternal(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    return-void
.end method

.method recycleAndClearCachedViews()V
  .registers 2
  .line 6959
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 6961
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleCachedViewAt(I)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
  .line 6963
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 6964
    sget-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z
    if-eqz v0, :L2
  .line 6965
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mPrefetchRegistry:Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->clearPrefetchPositions()V
  :L2
    return-void
.end method

.method recycleCachedViewAt(I)V
  .registers 4
  .line 6984
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    const/4 v1, 1
  .line 6988
    invoke-virtual { p0, v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->addViewHolderToRecycledViewPool(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Z)V
  .line 6989
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    return-void
.end method

.method public recycleView(Landroid/view/View;)V
  .registers 5
  .line 6929
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v0
  .line 6930
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isTmpDetached()Z
    move-result v1
    if-eqz v1, :L0
  .line 6931
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    const/4 v2, 0
    invoke-virtual { v1, p1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V
  :L0
  .line 6933
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isScrap()Z
    move-result p1
    if-eqz p1, :L1
  .line 6934
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->unScrap()V
    goto :L2
  :L1
  .line 6935
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->wasReturnedFromScrap()Z
    move-result p1
    if-eqz p1, :L2
  .line 6936
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearReturnedFromScrapFlag()V
  :L2
  .line 6938
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleViewHolderInternal(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 6953
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz p1, :L3
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRecyclable()Z
    move-result p1
    if-nez p1, :L3
  .line 6954
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->endAnimation(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L3
    return-void
.end method

.method recycleViewHolderInternal(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 8
  .line 6998
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isScrap()Z
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-nez v0, :L18
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L0
    goto/16 :L18
  :L0
  .line 7005
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isTmpDetached()Z
    move-result v0
    if-nez v0, :L17
  .line 7011
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v0
    if-nez v0, :L16
  .line 7017
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->doesTransientStatePreventRecycling()Z
    move-result v0
  .line 7018
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v3, :L1
    if-eqz v0, :L1
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .line 7020
    invoke-virtual { v3, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onFailedToRecycleView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    move-result v3
    if-eqz v3, :L1
    move v3, v2
    goto :L2
  :L1
    move v3, v1
  :L2
    if-nez v3, :L4
  .line 7027
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRecyclable()Z
    move-result v3
    if-eqz v3, :L3
    goto :L4
  :L3
    move v2, v1
    goto :L14
  :L4
  .line 7028
    iget v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mViewCacheMax:I
    if-lez v3, :L10
    const/16 v3, 526
  .line 7029
    invoke-virtual { p1, v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->hasAnyOfTheFlags(I)Z
    move-result v3
    if-nez v3, :L10
  .line 7034
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
  .line 7035
    iget v4, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mViewCacheMax:I
    if-lt v3, v4, :L5
    if-lez v3, :L5
  .line 7036
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleCachedViewAt(I)V
    add-int/lit8 v3, v3, -1
  :L5
  .line 7041
    sget-boolean v4, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z
    if-eqz v4, :L9
    if-lez v3, :L9
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mPrefetchRegistry:Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;
    iget v5, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
  .line 7043
    invoke-virtual { v4, v5 }, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->lastPrefetchIncludedPosition(I)Z
    move-result v4
    if-nez v4, :L9
    add-int/lit8 v3, v3, -1
  :L6
    if-ltz v3, :L8
  .line 7047
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v4, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    iget v4, v4, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
  .line 7048
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v5, v5, Landroidx/recyclerview/widget/RecyclerView;->mPrefetchRegistry:Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;
    invoke-virtual { v5, v4 }, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;->lastPrefetchIncludedPosition(I)Z
    move-result v4
    if-nez v4, :L7
    goto :L8
  :L7
    add-int/lit8 v3, v3, -1
    goto :L6
  :L8
    add-int/2addr v3, v2
  :L9
  .line 7055
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v4, v3, p1 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    move v3, v2
    goto :L11
  :L10
    move v3, v1
  :L11
    if-nez v3, :L12
  .line 7059
    invoke-virtual { p0, p1, v2 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->addViewHolderToRecycledViewPool(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Z)V
    goto :L13
  :L12
    move v2, v1
  :L13
    move v1, v3
  :L14
  .line 7077
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v3, p1 }, Landroidx/recyclerview/widget/ViewInfoStore;->removeViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    if-nez v1, :L15
    if-nez v2, :L15
    if-eqz v0, :L15
  .line 7079
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-static { v0 }, Landroidx/customview/poolingcontainer/PoolingContainer;->callPoolingContainerOnRelease(Landroid/view/View;)V
    const/4 v0, 0
  .line 7080
    iput-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mBindingAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .line 7081
    iput-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  :L15
    return-void
  :L16
  .line 7012
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Trying to recycle an ignored view holder. You should first call stopIgnoringView(view) before calling recycle."
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 7014
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L17
  .line 7006
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Tmp detached view should be removed from RecyclerView before it can be recycled: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 7008
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L18
  .line 6999
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Scrapped or attached views may not be recycled. isScrap:"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 7001
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isScrap()Z
    move-result v4
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, " isAttached:"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
  .line 7002
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    if-eqz p1, :L19
    move v1, v2
  :L19
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object p1
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method scrapView(Landroid/view/View;)V
  .registers 4
  .line 7138
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    const/16 v0, 12
  .line 7139
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->hasAnyOfTheFlags(I)Z
    move-result v0
    if-nez v0, :L2
  .line 7140
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isUpdated()Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->canReuseUpdatedViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L2
  :L0
  .line 7149
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    if-nez v0, :L1
  .line 7150
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
  :L1
    const/4 v0, 1
  .line 7152
    invoke-virtual { p1, p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setScrapContainer(Landroidx/recyclerview/widget/RecyclerView$Recycler;Z)V
  .line 7153
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
  :L2
  .line 7141
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isInvalid()Z
    move-result v0
    if-eqz v0, :L4
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v0
    if-nez v0, :L4
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v0
    if-eqz v0, :L3
    goto :L4
  :L3
  .line 7142
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Called scrap view with an invalid view. Invalid views cannot be reused from scrap, they should rebound from recycler pool."
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 7144
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
    const/4 v0, 0
  .line 7146
    invoke-virtual { p1, p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setScrapContainer(Landroidx/recyclerview/widget/RecyclerView$Recycler;Z)V
  .line 7147
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method setRecycledViewPool(Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;)V
  .registers 3
  .line 7440
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->poolingContainerDetach(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 7441
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    if-eqz v0, :L0
  .line 7442
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->detach()V
  :L0
  .line 7444
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    if-eqz p1, :L1
  .line 7445
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object p1
    if-eqz p1, :L1
  .line 7446
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->attach()V
  :L1
  .line 7448
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->maybeSendPoolingContainerAttach()V
    return-void
.end method

.method setViewCacheExtension(Landroidx/recyclerview/widget/RecyclerView$ViewCacheExtension;)V
  .registers 2
  .line 7436
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mViewCacheExtension:Landroidx/recyclerview/widget/RecyclerView$ViewCacheExtension;
    return-void
.end method

.method public setViewCacheSize(I)V
  .registers 2
  .line 6499
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRequestedCacheMax:I
  .line 6500
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->updateViewCacheSize()V
    return-void
.end method

.method tryGetViewHolderForPositionByDeadline(IZJ)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 21
    move-object/from16 v0, p0
    move/from16 v3, p1
    move/from16 v1, p2
    if-ltz v3, :L28
  .line 6711
    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v2
    if-ge v3, v2, :L28
  .line 6719
    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v2
    const/4 v4, 0
    const/4 v6, 1
    const/4 v7, 0
    if-eqz v2, :L0
  .line 6720
    invoke-virtual/range { p0 .. p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getChangedScrapViewForPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v2
    if-eqz v2, :L1
    move v5, v6
    goto :L2
  :L0
    move-object v2, v4
  :L1
    move v5, v7
  :L2
    if-nez v2, :L7
  .line 6725
    invoke-virtual/range { p0 .. p2 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getScrapOrHiddenOrCachedHolderForPosition(IZ)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v2
    if-eqz v2, :L7
  .line 6727
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->validateViewHolderForOffsetPosition(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    move-result v8
    if-nez v8, :L6
    if-nez v1, :L5
    const/4 v8, 4
  .line 6732
    invoke-virtual { v2, v8 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
  .line 6733
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isScrap()Z
    move-result v8
    if-eqz v8, :L3
  .line 6734
    iget-object v8, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v9, v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v8, v9, v7 }, Landroidx/recyclerview/widget/RecyclerView;->removeDetachedView(Landroid/view/View;Z)V
  .line 6735
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->unScrap()V
    goto :L4
  :L3
  .line 6736
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->wasReturnedFromScrap()Z
    move-result v8
    if-eqz v8, :L4
  .line 6737
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearReturnedFromScrapFlag()V
  :L4
  .line 6739
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleViewHolderInternal(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L5
    move-object v2, v4
    goto :L7
  :L6
    move v5, v6
  :L7
    if-nez v2, :L17
  .line 6748
    iget-object v8, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v8, v8, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v8, v3 }, Landroidx/recyclerview/widget/AdapterHelper;->findPositionOffset(I)I
    move-result v8
    if-ltz v8, :L16
  .line 6749
    iget-object v9, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v9, v9, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v9 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v9
    if-ge v8, v9, :L16
  .line 6755
    iget-object v9, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v9, v9, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v9, v8 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I
    move-result v11
  .line 6757
    iget-object v9, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v9, v9, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v9 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v9
    if-eqz v9, :L8
  .line 6758
    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v2, v8 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemId(I)J
    move-result-wide v9
    invoke-virtual { v0, v9, v10, v11, v1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getScrapOrCachedViewForId(JIZ)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v2
    if-eqz v2, :L8
  .line 6762
    iput v8, v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    move v5, v6
  :L8
    if-nez v2, :L11
  .line 6766
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mViewCacheExtension:Landroidx/recyclerview/widget/RecyclerView$ViewCacheExtension;
    if-eqz v1, :L11
  .line 6770
    invoke-virtual { v1, v0, v3, v11 }, Landroidx/recyclerview/widget/RecyclerView$ViewCacheExtension;->getViewForPositionAndType(Landroidx/recyclerview/widget/RecyclerView$Recycler;II)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L11
  .line 6772
    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v2
    if-eqz v2, :L10
  .line 6777
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v1
    if-nez v1, :L9
    goto :L11
  :L9
  .line 6778
    new-instance v1, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "getViewForPositionAndType returned a view that is ignored. You must call stopIgnoring before returning this view."
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 6780
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L10
  .line 6774
    new-instance v1, Ljava/lang/IllegalArgumentException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "getViewForPositionAndType returned a view which does not have a ViewHolder"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 6776
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L11
    if-nez v2, :L13
  .line 6789
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getRecycledViewPool()Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    move-result-object v1
    invoke-virtual { v1, v11 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->getRecycledView(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v1
    if-eqz v1, :L12
  .line 6791
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->resetInternal()V
  .line 6792
    sget-boolean v2, Landroidx/recyclerview/widget/RecyclerView;->FORCE_INVALIDATE_DISPLAY_LIST:Z
    if-eqz v2, :L12
  .line 6793
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->invalidateDisplayListInt(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L12
    move-object v2, v1
  :L13
    if-nez v2, :L17
  .line 6798
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J
    move-result-wide v12
    const-wide v1, 9223372036854775807L
    cmp-long v1, p3, v1
    if-eqz v1, :L14
  .line 6799
    iget-object v10, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    move-wide/from16 v14, p3
  .line 6800
    invoke-virtual/range { v10 .. v15 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->willCreateInTime(IJJ)Z
    move-result v1
    if-nez v1, :L14
    return-object v4
  :L14
  .line 6804
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1, v2, v11 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->createViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v2
  .line 6805
    sget-boolean v1, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z
    if-eqz v1, :L15
  .line 6807
    iget-object v1, v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-static { v1 }, Landroidx/recyclerview/widget/RecyclerView;->findNestedRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v1
    if-eqz v1, :L15
  .line 6809
    new-instance v4, Ljava/lang/ref/WeakReference;
    invoke-direct { v4, v1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v4, v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mNestedRecyclerView:Ljava/lang/ref/WeakReference;
  :L15
  .line 6813
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->getNanoTime()J
    move-result-wide v8
  .line 6814
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRecyclerPool:Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    sub-long/2addr v8, v12
    invoke-virtual { v1, v11, v8, v9 }, Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;->factorInCreateTime(IJ)V
    goto :L17
  :L16
  .line 6750
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v4, "Inconsistency detected. Invalid item position "
    invoke-direct { v2, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "(offset:"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, ").state:"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
  .line 6752
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v1
  :L17
    move-object v1, v2
    move v8, v5
    if-eqz v8, :L18
  .line 6824
    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v2
    if-nez v2, :L18
    const/16 v2, 8192
  .line 6825
    invoke-virtual { v1, v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->hasAnyOfTheFlags(I)Z
    move-result v4
    if-eqz v4, :L18
  .line 6826
    invoke-virtual { v1, v7, v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setFlags(II)V
  .line 6827
    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v2, v2, Landroidx/recyclerview/widget/RecyclerView$State;->mRunSimpleAnimations:Z
    if-eqz v2, :L18
  .line 6829
    invoke-static { v1 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->buildAdapterChangeFlagsForAnimations(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result v2
    or-int/lit16 v2, v2, 4096
  .line 6831
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v4, v4, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    iget-object v5, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v5, v5, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
  .line 6832
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getUnmodifiedPayloads()Ljava/util/List;
    move-result-object v9
  .line 6831
    invoke-virtual { v4, v5, v1, v2, v9 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->recordPreLayoutInformation(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;
    move-result-object v2
  .line 6833
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4, v1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->recordAnimationInfoIfBouncedHiddenView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
  :L18
  .line 6838
    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v2
    if-eqz v2, :L19
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isBound()Z
    move-result v2
    if-eqz v2, :L19
  .line 6840
    iput v3, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
    goto :L20
  :L19
  .line 6841
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isBound()Z
    move-result v2
    if-eqz v2, :L21
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->needsUpdate()Z
    move-result v2
    if-nez v2, :L21
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isInvalid()Z
    move-result v2
    if-eqz v2, :L20
    goto :L21
  :L20
    move v2, v7
    goto :L22
  :L21
  .line 6847
    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v2, v3 }, Landroidx/recyclerview/widget/AdapterHelper;->findPositionOffset(I)I
    move-result v2
    move-wide/from16 v4, p3
  .line 6848
    invoke-direct/range { v0 .. v5 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->tryBindViewHolderByDeadline(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;IIJ)Z
    move-result v2
  :L22
  .line 6851
    iget-object v3, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    if-nez v3, :L23
  .line 6854
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView;->generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 6855
    iget-object v4, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v4, v3 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    goto :L25
  :L23
  .line 6856
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4, v3 }, Landroidx/recyclerview/widget/RecyclerView;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    move-result v4
    if-nez v4, :L24
  .line 6857
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v4, v3 }, Landroidx/recyclerview/widget/RecyclerView;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 6858
    iget-object v4, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v4, v3 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    goto :L25
  :L24
  .line 6860
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  :L25
  .line 6862
    iput-object v1, v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    if-eqz v8, :L26
    if-eqz v2, :L26
    goto :L27
  :L26
    move v6, v7
  :L27
  .line 6863
    iput-boolean v6, v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mPendingInvalidate:Z
    return-object v1
  :L28
  .line 6712
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v4, "Invalid item position "
    invoke-direct { v2, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v4, "("
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "). Item count:"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
  .line 6713
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 6714
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method unscrapView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
  .line 7164
    iget-boolean v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mInChangeScrap:Z
    if-eqz v0, :L0
  .line 7165
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    goto :L1
  :L0
  .line 7167
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mAttachedScrap:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  :L1
    const/4 v0, 0
  .line 7169
    iput-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mScrapContainer:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    const/4 v0, 0
  .line 7170
    iput-boolean v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mInChangeScrap:Z
  .line 7171
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearReturnedFromScrapFlag()V
    return-void
.end method

.method updateViewCacheSize()V
  .registers 4
  .line 6504
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mPrefetchMaxCountObserved:I
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 6505
    iget v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mRequestedCacheMax:I
    add-int/2addr v1, v0
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mViewCacheMax:I
  .line 6508
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L2
    if-ltz v0, :L3
  .line 6509
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    iget v2, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mViewCacheMax:I
    if-le v1, v2, :L3
  .line 6510
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleCachedViewAt(I)V
    add-int/lit8 v0, v0, -1
    goto :L2
  :L3
    return-void
.end method

.method validateViewHolderForOffsetPosition(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
  .registers 9
  .line 6535
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v0
    if-eqz v0, :L0
  .line 6540
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result p1
    return p1
  :L0
  .line 6542
    iget v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-ltz v0, :L4
    iget v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v1
    if-ge v0, v1, :L4
  .line 6546
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L1
  .line 6548
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    iget v2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I
    move-result v0
  .line 6549
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemViewType()I
    move-result v2
    if-eq v0, v2, :L1
    return v1
  :L1
  .line 6553
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v0
    const/4 v2, 1
    if-eqz v0, :L3
  .line 6554
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemId()J
    move-result-wide v3
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    iget p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemId(I)J
    move-result-wide v5
    cmp-long p1, v3, v5
    if-nez p1, :L2
    return v2
  :L2
    return v1
  :L3
    return v2
  :L4
  .line 6543
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Inconsistency detected. Invalid view holder adapter position"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->this$0:Landroidx/recyclerview/widget/RecyclerView;
  .line 6544
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method viewRangeUpdate(II)V
  .registers 6
    add-int/2addr p2, p1
  .line 7490
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L3
  .line 7492
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mCachedViews:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    if-nez v1, :L1
    goto :L2
  :L1
  .line 7497
    iget v2, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-lt v2, p1, :L2
    if-ge v2, p2, :L2
    const/4 v2, 2
  .line 7499
    invoke-virtual { v1, v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
  .line 7500
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleCachedViewAt(I)V
  :L2
    add-int/lit8 v0, v0, -1
    goto :L0
  :L3
    return-void
.end method
