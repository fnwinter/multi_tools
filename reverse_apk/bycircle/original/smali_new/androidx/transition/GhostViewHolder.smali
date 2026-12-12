.class Landroidx/transition/GhostViewHolder;
.super Landroid/widget/FrameLayout;
.source "GhostViewHolder.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/GhostViewHolder$Api21Impl;
  }
.end annotation

.field private mAttached:Z

.field private mParent:Landroid/view/ViewGroup;

.method constructor <init>(Landroid/view/ViewGroup;)V
  .registers 3
  .line 40
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    const/4 v0, 0
  .line 41
    invoke-virtual { p0, v0 }, Landroidx/transition/GhostViewHolder;->setClipChildren(Z)V
  .line 42
    iput-object p1, p0, Landroidx/transition/GhostViewHolder;->mParent:Landroid/view/ViewGroup;
  .line 43
    sget v0, Landroidx/transition/R$id;->ghost_view_holder:I
    invoke-virtual { p1, v0, p0 }, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V
  .line 44
    iget-object p1, p0, Landroidx/transition/GhostViewHolder;->mParent:Landroid/view/ViewGroup;
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object p1
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V
    const/4 p1, 1
  .line 45
    iput-boolean p1, p0, Landroidx/transition/GhostViewHolder;->mAttached:Z
    return-void
.end method

.method static getHolder(Landroid/view/ViewGroup;)Landroidx/transition/GhostViewHolder;
  .registers 2
  .line 71
    sget v0, Landroidx/transition/R$id;->ghost_view_holder:I
    invoke-virtual { p0, v0 }, Landroid/view/ViewGroup;->getTag(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroidx/transition/GhostViewHolder;
    return-object p0
.end method

.method private getInsertIndex(Ljava/util/ArrayList;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Landroid/view/View;",
      ">;)I"
    }
  .end annotation
  .registers 7
  .line 107
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 109
    invoke-virtual { p0 }, Landroidx/transition/GhostViewHolder;->getChildCount()I
    move-result v1
    add-int/lit8 v1, v1, -1
    const/4 v2, 0
  :L0
    if-gt v2, v1, :L3
    add-int v3, v2, v1
  .line 112
    div-int/lit8 v3, v3, 2
  .line 113
    invoke-virtual { p0, v3 }, Landroidx/transition/GhostViewHolder;->getChildAt(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroidx/transition/GhostViewPort;
  .line 114
    iget-object v4, v4, Landroidx/transition/GhostViewPort;->mView:Landroid/view/View;
    invoke-static { v4, v0 }, Landroidx/transition/GhostViewHolder;->getParents(Landroid/view/View;Ljava/util/ArrayList;)V
  .line 115
    invoke-static { p1, v0 }, Landroidx/transition/GhostViewHolder;->isOnTop(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    move-result v4
    if-eqz v4, :L1
    add-int/lit8 v3, v3, 1
    move v2, v3
    goto :L2
  :L1
    add-int/lit8 v3, v3, -1
    move v1, v3
  :L2
  .line 120
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
    goto :L0
  :L3
    return v2
.end method

.method private static getParents(Landroid/view/View;Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Ljava/util/ArrayList<",
      "Landroid/view/View;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 158
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 159
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :L0
  .line 160
    check-cast v0, Landroid/view/View;
    invoke-static { v0, p1 }, Landroidx/transition/GhostViewHolder;->getParents(Landroid/view/View;Ljava/util/ArrayList;)V
  :L0
  .line 162
    invoke-virtual { p1, p0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method private static isOnTop(Landroid/view/View;Landroid/view/View;)Z
  .registers 8
  .line 171
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 173
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v1
  .line 178
    invoke-static { p0 }, Landroidx/transition/GhostViewHolder$Api21Impl;->getZ(Landroid/view/View;)F
    move-result v2
    invoke-static { p1 }, Landroidx/transition/GhostViewHolder$Api21Impl;->getZ(Landroid/view/View;)F
    move-result v3
    cmpl-float v2, v2, v3
    const/4 v3, 0
    const/4 v4, 1
    if-eqz v2, :L1
  .line 179
    invoke-static { p0 }, Landroidx/transition/GhostViewHolder$Api21Impl;->getZ(Landroid/view/View;)F
    move-result p0
    invoke-static { p1 }, Landroidx/transition/GhostViewHolder$Api21Impl;->getZ(Landroid/view/View;)F
    move-result p1
    cmpl-float p0, p0, p1
    if-lez p0, :L0
    return v4
  :L0
    return v3
  :L1
    move v2, v3
  :L2
    if-ge v2, v1, :L5
  .line 188
    invoke-static { v0, v2 }, Landroidx/transition/ViewGroupUtils;->getChildDrawingOrder(Landroid/view/ViewGroup;I)I
    move-result v5
  .line 189
    invoke-virtual { v0, v5 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    if-ne v5, p0, :L3
    return v3
  :L3
    if-ne v5, p1, :L4
    return v4
  :L4
    add-int/lit8 v2, v2, 1
    goto :L2
  :L5
    return v4
.end method

.method private static isOnTop(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Landroid/view/View;",
      ">;",
      "Ljava/util/ArrayList<",
      "Landroid/view/View;",
      ">;)Z"
    }
  .end annotation
  .registers 8
  .line 134
    invoke-virtual { p0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    const/4 v1, 1
    if-nez v0, :L5
    invoke-virtual { p1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L5
    const/4 v0, 0
  .line 135
    invoke-virtual { p0, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    if-eq v2, v3, :L0
    goto :L5
  :L0
  .line 139
    invoke-virtual { p0 }, Ljava/util/ArrayList;->size()I
    move-result v2
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    move v3, v1
  :L1
    if-ge v3, v2, :L3
  .line 141
    invoke-virtual { p0, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/view/View;
  .line 142
    invoke-virtual { p1, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/view/View;
    if-eq v4, v5, :L2
  .line 146
    invoke-static { v4, v5 }, Landroidx/transition/GhostViewHolder;->isOnTop(Landroid/view/View;Landroid/view/View;)Z
    move-result p0
    return p0
  :L2
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
  .line 151
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p0
    if-ne p0, v2, :L4
    return v1
  :L4
    return v0
  :L5
    return v1
.end method

.method addGhostView(Landroidx/transition/GhostViewPort;)V
  .registers 4
  .line 90
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 91
    iget-object v1, p1, Landroidx/transition/GhostViewPort;->mView:Landroid/view/View;
    invoke-static { v1, v0 }, Landroidx/transition/GhostViewHolder;->getParents(Landroid/view/View;Ljava/util/ArrayList;)V
  .line 93
    invoke-direct { p0, v0 }, Landroidx/transition/GhostViewHolder;->getInsertIndex(Ljava/util/ArrayList;)I
    move-result v0
    if-ltz v0, :L1
  .line 94
    invoke-virtual { p0 }, Landroidx/transition/GhostViewHolder;->getChildCount()I
    move-result v1
    if-lt v0, v1, :L0
    goto :L1
  :L0
  .line 97
    invoke-virtual { p0, p1, v0 }, Landroidx/transition/GhostViewHolder;->addView(Landroid/view/View;I)V
    return-void
  :L1
  .line 95
    invoke-virtual { p0, p1 }, Landroidx/transition/GhostViewHolder;->addView(Landroid/view/View;)V
    return-void
.end method

.method public onViewAdded(Landroid/view/View;)V
  .registers 3
  .line 50
    iget-boolean v0, p0, Landroidx/transition/GhostViewHolder;->mAttached:Z
    if-eqz v0, :L0
  .line 53
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onViewAdded(Landroid/view/View;)V
    return-void
  :L0
  .line 51
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "This GhostViewHolder is detached!"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public onViewRemoved(Landroid/view/View;)V
  .registers 5
  .line 58
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->onViewRemoved(Landroid/view/View;)V
  .line 62
    invoke-virtual { p0 }, Landroidx/transition/GhostViewHolder;->getChildCount()I
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-ne v0, v1, :L0
    invoke-virtual { p0, v2 }, Landroidx/transition/GhostViewHolder;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    if-eq v0, p1, :L1
  :L0
  .line 63
    invoke-virtual { p0 }, Landroidx/transition/GhostViewHolder;->getChildCount()I
    move-result p1
    if-nez p1, :L2
  :L1
  .line 64
    iget-object p1, p0, Landroidx/transition/GhostViewHolder;->mParent:Landroid/view/ViewGroup;
    sget v0, Landroidx/transition/R$id;->ghost_view_holder:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewGroup;->setTag(ILjava/lang/Object;)V
  .line 65
    iget-object p1, p0, Landroidx/transition/GhostViewHolder;->mParent:Landroid/view/ViewGroup;
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object p1
    invoke-virtual { p1, p0 }, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V
  .line 66
    iput-boolean v2, p0, Landroidx/transition/GhostViewHolder;->mAttached:Z
  :L2
    return-void
.end method

.method popToOverlayTop()V
  .registers 3
  .line 75
    iget-boolean v0, p0, Landroidx/transition/GhostViewHolder;->mAttached:Z
    if-eqz v0, :L0
  .line 80
    iget-object v0, p0, Landroidx/transition/GhostViewHolder;->mParent:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewGroupOverlay;->remove(Landroid/view/View;)V
  .line 81
    iget-object v0, p0, Landroidx/transition/GhostViewHolder;->mParent:Landroid/view/ViewGroup;
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewGroupOverlay;->add(Landroid/view/View;)V
    return-void
  :L0
  .line 76
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "This GhostViewHolder is detached!"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
