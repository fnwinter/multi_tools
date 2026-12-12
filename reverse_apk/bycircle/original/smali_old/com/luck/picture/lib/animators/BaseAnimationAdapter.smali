.class public abstract Lcom/luck/picture/lib/animators/BaseAnimationAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "BaseAnimationAdapter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">;"
  }
.end annotation

.field private isFirstOnly:Z

.field private mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
.end field

.field private mDuration:I

.field private mInterpolator:Landroid/view/animation/Interpolator;

.field private mLastPosition:I

.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 24
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V
    const/16 v0, 250
  .line 18
    iput v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mDuration:I
  .line 19
    new-instance v0, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    iput-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mInterpolator:Landroid/view/animation/Interpolator;
    const/4 v0, -1
  .line 20
    iput v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mLastPosition:I
    const/4 v0, 1
  .line 22
    iput-boolean v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->isFirstOnly:Z
  .line 25
    iput-object p1, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    return-void
.end method

.method protected abstract getAnimators(Landroid/view/View;)[Landroid/animation/Animator;
.end method

.method public getItemCount()I
  .registers 2
  .line 93
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    return v0
.end method

.method public getItemId(I)J
  .registers 4
  .line 125
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemId(I)J
    move-result-wide v0
    return-wide v0
.end method

.method public getItemViewType(I)I
  .registers 3
  .line 116
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I
    move-result p1
    return p1
.end method

.method public getWrappedAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 120
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    return-object v0
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
  .line 47
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 48
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    return-void
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 8
  .line 71
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .line 73
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I
    move-result p2
  .line 74
    iget-boolean v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->isFirstOnly:Z
    if-eqz v0, :L1
    iget v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mLastPosition:I
    if-le p2, v0, :L0
    goto :L1
  :L0
  .line 81
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-static { p1 }, Lcom/luck/picture/lib/animators/ViewHelper;->clear(Landroid/view/View;)V
    goto :L4
  :L1
  .line 75
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->getAnimators(Landroid/view/View;)[Landroid/animation/Animator;
    move-result-object p1
    array-length v0, p1
    const/4 v1, 0
  :L2
    if-ge v1, v0, :L3
    aget-object v2, p1, v1
  .line 76
    iget v3, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mDuration:I
    int-to-long v3, v3
    invoke-virtual { v2, v3, v4 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/animation/Animator;->start()V
  .line 77
    iget-object v3, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v2, v3 }, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 79
    iput p2, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mLastPosition:I
  :L4
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 4
  .line 30
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    return-object p1
.end method

.method public onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
  .line 53
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 54
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    return-void
.end method

.method public onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
  .line 59
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 60
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    return-void
.end method

.method public onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
  .line 65
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 66
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    return-void
.end method

.method public onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
  .line 87
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 88
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    return-void
.end method

.method public registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
  .registers 3
  .line 35
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
  .line 36
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
    return-void
.end method

.method public setDuration(I)V
  .registers 2
  .line 97
    iput p1, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mDuration:I
    return-void
.end method

.method public setFirstOnly(Z)V
  .registers 2
  .line 111
    iput-boolean p1, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->isFirstOnly:Z
    return-void
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)V
  .registers 2
  .line 101
    iput-object p1, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mInterpolator:Landroid/view/animation/Interpolator;
    return-void
.end method

.method public setStartPosition(I)V
  .registers 2
  .line 105
    iput p1, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mLastPosition:I
    return-void
.end method

.method public unregisterAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
  .registers 3
  .line 41
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->unregisterAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
  .line 42
    iget-object v0, p0, Lcom/luck/picture/lib/animators/BaseAnimationAdapter;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->unregisterAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
    return-void
.end method
