.class public abstract Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.super Ljava/lang/Object;
.source "RecyclerView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/RecyclerView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "ViewHolder"
.end annotation

.field final static FLAG_ADAPTER_FULLUPDATE:I = 1024

.field final static FLAG_ADAPTER_POSITION_UNKNOWN:I = 512

.field final static FLAG_APPEARED_IN_PRE_LAYOUT:I = 4096

.field final static FLAG_BOUNCED_FROM_HIDDEN_LIST:I = 8192

.field final static FLAG_BOUND:I = 1

.field final static FLAG_IGNORE:I = 128

.field final static FLAG_INVALID:I = 4

.field final static FLAG_MOVED:I = 2048

.field final static FLAG_NOT_RECYCLABLE:I = 16

.field final static FLAG_REMOVED:I = 8

.field final static FLAG_RETURNED_FROM_SCRAP:I = 32

.field final static FLAG_TMP_DETACHED:I = 256

.field final static FLAG_UPDATE:I = 2

.field private final static FULLUPDATE_PAYLOADS:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field final static PENDING_ACCESSIBILITY_STATE_NOT_SET:I = -1

.field public final itemView:Landroid/view/View;

.field mBindingAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "+",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
.end field

.field mFlags:I

.field mInChangeScrap:Z

.field private mIsRecyclableCount:I

.field mItemId:J

.field mItemViewType:I

.field mNestedRecyclerView:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroidx/recyclerview/widget/RecyclerView;",
      ">;"
    }
  .end annotation
.end field

.field mOldPosition:I

.field mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field mPayloads:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field mPendingAccessibilityState:I

.field mPosition:I

.field mPreLayoutPosition:I

.field mScrapContainer:Landroidx/recyclerview/widget/RecyclerView$Recycler;

.field mShadowedHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.field mShadowingHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.field mUnmodifiedPayloads:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field private mWasImportantForAccessibilityBeforeHidden:I

.method static constructor <clinit>()V
  .registers 1
  .line 11782
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v0
    sput-object v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->FULLUPDATE_PAYLOADS:Ljava/util/List;
    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
  .registers 5
  .line 11812
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 11676
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
  .line 11677
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOldPosition:I
    const-wide/16 v1, -1
  .line 11678
    iput-wide v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mItemId:J
  .line 11679
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mItemViewType:I
  .line 11680
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
    const/4 v1, 0
  .line 11683
    iput-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mShadowedHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 11685
    iput-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mShadowingHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 11784
    iput-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPayloads:Ljava/util/List;
  .line 11785
    iput-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mUnmodifiedPayloads:Ljava/util/List;
    const/4 v2, 0
  .line 11787
    iput v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mIsRecyclableCount:I
  .line 11791
    iput-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mScrapContainer:Landroidx/recyclerview/widget/RecyclerView$Recycler;
  .line 11793
    iput-boolean v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mInChangeScrap:Z
  .line 11797
    iput v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mWasImportantForAccessibilityBeforeHidden:I
  .line 11800
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPendingAccessibilityState:I
    if-eqz p1, :L0
  .line 11816
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    return-void
  :L0
  .line 11814
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "itemView may not be null"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private createPayloadsIfNeeded()V
  .registers 2
  .line 12124
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPayloads:Ljava/util/List;
    if-nez v0, :L0
  .line 12125
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPayloads:Ljava/util/List;
  .line 12126
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
    move-result-object v0
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mUnmodifiedPayloads:Ljava/util/List;
  :L0
    return-void
.end method

.method addChangePayload(Ljava/lang/Object;)V
  .registers 4
    const/16 v0, 1024
    if-nez p1, :L0
  .line 12116
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
    return-void
  :L0
  .line 12117
    iget v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/2addr v0, v1
    if-nez v0, :L1
  .line 12118
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->createPayloadsIfNeeded()V
  .line 12119
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPayloads:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
    return-void
.end method

.method addFlags(I)V
  .registers 3
  .line 12111
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    or-int/2addr p1, v0
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    return-void
.end method

.method clearOldPosition()V
  .registers 2
    const/4 v0, -1
  .line 11842
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOldPosition:I
  .line 11843
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
    return-void
.end method

.method clearPayload()V
  .registers 2
  .line 12131
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPayloads:Ljava/util/List;
    if-eqz v0, :L0
  .line 12132
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  :L0
  .line 12134
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit16 v0, v0, -1025
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    return-void
.end method

.method clearReturnedFromScrapFlag()V
  .registers 2
  .line 12058
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit8 v0, v0, -33
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    return-void
.end method

.method clearTmpDetachFlag()V
  .registers 2
  .line 12062
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit16 v0, v0, -257
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    return-void
.end method

.method doesTransientStatePreventRecycling()Z
  .registers 2
  .line 12269
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit8 v0, v0, 16
    if-nez v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->hasTransientState(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method flagRemovedAndOffsetPosition(IIZ)V
  .registers 5
    const/16 v0, 8
  .line 11820
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
  .line 11821
    invoke-virtual { p0, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->offsetPosition(IZ)V
  .line 11822
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    return-void
.end method

.method public final getAbsoluteAdapterPosition()I
  .registers 2
  .line 11995
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-nez v0, :L0
    const/4 v0, -1
    return v0
  :L0
  .line 11998
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapterPositionInRecyclerView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result v0
    return v0
.end method

.method public final getAdapterPosition()I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 11907
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result v0
    return v0
.end method

.method public final getBindingAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "+",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 12010
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mBindingAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    return-object v0
.end method

.method public final getBindingAdapterPosition()I
  .registers 4
  .line 11942
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mBindingAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    const/4 v1, -1
    if-nez v0, :L0
    return v1
  :L0
  .line 11945
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-nez v0, :L1
    return v1
  :L1
  .line 11949
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    if-nez v0, :L2
    return v1
  :L2
  .line 11953
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v2, p0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapterPositionInRecyclerView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result v2
    if-ne v2, v1, :L3
    return v1
  :L3
  .line 11957
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mBindingAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1, p0, v2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->findRelativeAdapterPositionIn(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I
    move-result v0
    return v0
.end method

.method public final getItemId()J
  .registers 3
  .line 12035
    iget-wide v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mItemId:J
    return-wide v0
.end method

.method public final getItemViewType()I
  .registers 2
  .line 12042
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mItemViewType:I
    return v0
.end method

.method public final getLayoutPosition()I
  .registers 3
  .line 11894
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
    const/4 v1, -1
    if-ne v0, v1, :L0
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
  :L0
    return v0
.end method

.method public final getOldPosition()I
  .registers 2
  .line 12025
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOldPosition:I
    return v0
.end method

.method public final getPosition()I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 11867
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
    const/4 v1, -1
    if-ne v0, v1, :L0
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
  :L0
    return v0
.end method

.method getUnmodifiedPayloads()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 12138
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit16 v0, v0, 1024
    if-nez v0, :L2
  .line 12139
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPayloads:Ljava/util/List;
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 12144
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mUnmodifiedPayloads:Ljava/util/List;
    return-object v0
  :L1
  .line 12141
    sget-object v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->FULLUPDATE_PAYLOADS:Ljava/util/List;
    return-object v0
  :L2
  .line 12147
    sget-object v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->FULLUPDATE_PAYLOADS:Ljava/util/List;
    return-object v0
.end method

.method hasAnyOfTheFlags(I)Z
  .registers 3
  .line 12091
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/2addr p1, v0
    if-eqz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method isAdapterPositionUnknown()Z
  .registers 2
  .line 12103
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit16 v0, v0, 512
    if-nez v0, :L1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isInvalid()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    const/4 v0, 1
    return v0
.end method

.method isAttachedToTransitionOverlay()Z
  .registers 3
  .line 12099
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOwnerRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-eq v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isBound()Z
  .registers 3
  .line 12083
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    const/4 v1, 1
    and-int/2addr v0, v1
    if-eqz v0, :L0
    return v1
  :L0
    const/4 v0, 0
    return v0
.end method

.method isInvalid()Z
  .registers 2
  .line 12075
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit8 v0, v0, 4
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public final isRecyclable()Z
  .registers 2
  .line 12252
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit8 v0, v0, 16
    if-nez v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
  .line 12253
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->hasTransientState(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isRemoved()Z
  .registers 2
  .line 12087
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit8 v0, v0, 8
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isScrap()Z
  .registers 2
  .line 12046
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mScrapContainer:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isTmpDetached()Z
  .registers 2
  .line 12095
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit16 v0, v0, 256
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isUpdated()Z
  .registers 2
  .line 12273
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method needsUpdate()Z
  .registers 2
  .line 12079
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit8 v0, v0, 2
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method offsetPosition(IZ)V
  .registers 5
  .line 11826
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOldPosition:I
    const/4 v1, -1
    if-ne v0, v1, :L0
  .line 11827
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOldPosition:I
  :L0
  .line 11829
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
    if-ne v0, v1, :L1
  .line 11830
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
  :L1
    if-eqz p2, :L2
  .line 11833
    iget p2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
    add-int/2addr p2, p1
    iput p2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
  :L2
  .line 11835
    iget p2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    add-int/2addr p2, p1
    iput p2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
  .line 11836
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    if-eqz p1, :L3
  .line 11837
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    const/4 p2, 1
    iput-boolean p2, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
  :L3
    return-void
.end method

.method onEnteredHiddenState(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 4
  .line 12171
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPendingAccessibilityState:I
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 12172
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mWasImportantForAccessibilityBeforeHidden:I
    goto :L1
  :L0
  .line 12174
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
  .line 12175
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->getImportantForAccessibility(Landroid/view/View;)I
    move-result v0
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mWasImportantForAccessibilityBeforeHidden:I
  :L1
    const/4 v0, 4
  .line 12177
    invoke-virtual { p1, p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setChildImportantForAccessibilityInternal(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Z
    return-void
.end method

.method onLeftHiddenState(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
  .line 12185
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mWasImportantForAccessibilityBeforeHidden:I
    invoke-virtual { p1, p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setChildImportantForAccessibilityInternal(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Z
    const/4 p1, 0
  .line 12187
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mWasImportantForAccessibilityBeforeHidden:I
    return-void
.end method

.method resetInternal()V
  .registers 5
    const/4 v0, 0
  .line 12152
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    const/4 v1, -1
  .line 12153
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
  .line 12154
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOldPosition:I
    const-wide/16 v2, -1
  .line 12155
    iput-wide v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mItemId:J
  .line 12156
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
  .line 12157
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mIsRecyclableCount:I
    const/4 v2, 0
  .line 12158
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mShadowedHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 12159
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mShadowingHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 12160
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearPayload()V
  .line 12161
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mWasImportantForAccessibilityBeforeHidden:I
  .line 12162
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPendingAccessibilityState:I
  .line 12163
    invoke-static { p0 }, Landroidx/recyclerview/widget/RecyclerView;->clearNestedRecyclerViewIfNotNested(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    return-void
.end method

.method saveOldPosition()V
  .registers 3
  .line 11847
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOldPosition:I
    const/4 v1, -1
    if-ne v0, v1, :L0
  .line 11848
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOldPosition:I
  :L0
    return-void
.end method

.method setFlags(II)V
  .registers 5
  .line 12107
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    not-int v1, p2
    and-int/2addr v0, v1
    and-int/2addr p1, p2
    or-int/2addr p1, v0
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    return-void
.end method

.method public final setIsRecyclable(Z)V
  .registers 4
    const/4 v0, 1
  .line 12228
    iget v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mIsRecyclableCount:I
    if-eqz p1, :L0
    sub-int/2addr v1, v0
    goto :L1
  :L0
    add-int/2addr v1, v0
  :L1
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mIsRecyclableCount:I
    if-gez v1, :L2
    const/4 p1, 0
  .line 12230
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mIsRecyclableCount:I
  .line 12235
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "isRecyclable decremented below 0: unmatched pair of setIsRecyable() calls for "
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v0, "View"
    invoke-static { v0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L2
    if-nez p1, :L3
    if-ne v1, v0, :L3
  .line 12238
    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    or-int/lit8 p1, p1, 16
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    return-void
  :L3
    if-eqz p1, :L4
    if-nez v1, :L4
  .line 12240
    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit8 p1, p1, -17
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
  :L4
    return-void
.end method

.method setScrapContainer(Landroidx/recyclerview/widget/RecyclerView$Recycler;Z)V
  .registers 3
  .line 12070
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mScrapContainer:Landroidx/recyclerview/widget/RecyclerView$Recycler;
  .line 12071
    iput-boolean p2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mInChangeScrap:Z
    return-void
.end method

.method shouldBeKeptAsChild()Z
  .registers 2
  .line 12261
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit8 v0, v0, 16
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method shouldIgnore()Z
  .registers 2
  .line 11853
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit16 v0, v0, 128
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method stopIgnoring()V
  .registers 2
  .line 12066
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit16 v0, v0, -129
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 5
  .line 12193
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->isAnonymousClass()Z
    move-result v0
    if-eqz v0, :L0
    const-string v0, "ViewHolder"
    goto :L1
  :L0
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v0
  :L1
  .line 12194
    new-instance v1, Ljava/lang/StringBuilder;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string/jumbo v2, "{"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 12195
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " position="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " id="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mItemId:J
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", oldPos="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOldPosition:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", pLpos:"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPreLayoutPosition:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 12197
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isScrap()Z
    move-result v0
    if-eqz v0, :L4
  .line 12198
    const-string v0, " scrap "
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 12199
    iget-boolean v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mInChangeScrap:Z
    if-eqz v2, :L2
    const-string v2, "[changeScrap]"
    goto :L3
  :L2
    const-string v2, "[attachedScrap]"
  :L3
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
  .line 12201
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isInvalid()Z
    move-result v0
    if-eqz v0, :L5
    const-string v0, " invalid"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L5
  .line 12202
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isBound()Z
    move-result v0
    if-nez v0, :L6
    const-string v0, " unbound"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L6
  .line 12203
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->needsUpdate()Z
    move-result v0
    if-eqz v0, :L7
    const-string v0, " update"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L7
  .line 12204
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v0
    if-eqz v0, :L8
    const-string v0, " removed"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L8
  .line 12205
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v0
    if-eqz v0, :L9
    const-string v0, " ignored"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L9
  .line 12206
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isTmpDetached()Z
    move-result v0
    if-eqz v0, :L10
    const-string v0, " tmpDetached"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L10
  .line 12207
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRecyclable()Z
    move-result v0
    if-nez v0, :L11
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, " not recyclable("
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mIsRecyclableCount:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ")"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L11
  .line 12208
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isAdapterPositionUnknown()Z
    move-result v0
    if-eqz v0, :L12
    const-string v0, " undefined adapter position"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L12
  .line 12210
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-nez v0, :L13
    const-string v0, " no parent"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L13
  .line 12211
    const-string/jumbo v0, "}"
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 12212
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method unScrap()V
  .registers 2
  .line 12050
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mScrapContainer:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->unscrapView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    return-void
.end method

.method wasReturnedFromScrap()Z
  .registers 2
  .line 12054
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mFlags:I
    and-int/lit8 v0, v0, 32
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method
