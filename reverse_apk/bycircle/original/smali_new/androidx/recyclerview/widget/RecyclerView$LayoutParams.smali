.class public Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
.super Landroid/view/ViewGroup$MarginLayoutParams;
.source "RecyclerView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/RecyclerView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "LayoutParams"
.end annotation

.field final mDecorInsets:Landroid/graphics/Rect;

.field mInsetsDirty:Z

.field mPendingInvalidate:Z

.field mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

.method public constructor <init>(II)V
  .registers 3
  .line 12442
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V
  .line 12430
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mDecorInsets:Landroid/graphics/Rect;
    const/4 p1, 1
  .line 12431
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
    const/4 p1, 0
  .line 12435
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mPendingInvalidate:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 12438
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 12430
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mDecorInsets:Landroid/graphics/Rect;
    const/4 p1, 1
  .line 12431
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
    const/4 p1, 0
  .line 12435
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mPendingInvalidate:Z
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
  .registers 2
  .line 12450
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
  .line 12430
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mDecorInsets:Landroid/graphics/Rect;
    const/4 p1, 1
  .line 12431
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
    const/4 p1, 0
  .line 12435
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mPendingInvalidate:Z
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
  .registers 2
  .line 12446
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
  .line 12430
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mDecorInsets:Landroid/graphics/Rect;
    const/4 p1, 1
  .line 12431
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
    const/4 p1, 0
  .line 12435
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mPendingInvalidate:Z
    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView$LayoutParams;)V
  .registers 2
  .line 12454
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
  .line 12430
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mDecorInsets:Landroid/graphics/Rect;
    const/4 p1, 1
  .line 12431
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
    const/4 p1, 0
  .line 12435
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mPendingInvalidate:Z
    return-void
.end method

.method public getAbsoluteAdapterPosition()I
  .registers 2
  .line 12540
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAbsoluteAdapterPosition()I
    move-result v0
    return v0
.end method

.method public getBindingAdapterPosition()I
  .registers 2
  .line 12552
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result v0
    return v0
.end method

.method public getViewAdapterPosition()I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 12525
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getBindingAdapterPosition()I
    move-result v0
    return v0
.end method

.method public getViewLayoutPosition()I
  .registers 2
  .line 12514
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I
    move-result v0
    return v0
.end method

.method public getViewPosition()I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 12504
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getPosition()I
    move-result v0
    return v0
.end method

.method public isItemChanged()Z
  .registers 2
  .line 12496
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isUpdated()Z
    move-result v0
    return v0
.end method

.method public isItemRemoved()Z
  .registers 2
  .line 12485
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v0
    return v0
.end method

.method public isViewInvalid()Z
  .registers 2
  .line 12474
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isInvalid()Z
    move-result v0
    return v0
.end method

.method public viewNeedsUpdate()Z
  .registers 2
  .line 12464
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->needsUpdate()Z
    move-result v0
    return v0
.end method
