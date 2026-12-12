.class public Lcom/luck/picture/lib/widget/RecyclerPreloadView;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "RecyclerPreloadView.java"

.field private final static BOTTOM_DEFAULT:I = 1

.field public final static BOTTOM_PRELOAD:I = 2

.field private final static LIMIT:I = 150

.field private final static TAG:Ljava/lang/String; = "RecyclerPreloadView"

.field private isEnabledLoadMore:Z

.field private isInTheBottom:Z

.field private mFirstVisiblePosition:I

.field private mLastVisiblePosition:I

.field private onRecyclerViewPreloadListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewPreloadMoreListener;

.field private onRecyclerViewScrollListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollListener;

.field private onRecyclerViewScrollStateListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;

.field private reachBottomRow:I

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 39
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 26
    iput-boolean p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isInTheBottom:Z
  .line 27
    iput-boolean p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isEnabledLoadMore:Z
    const/4 p1, 1
  .line 36
    iput p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->reachBottomRow:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 43
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 0
  .line 26
    iput-boolean p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isInTheBottom:Z
  .line 27
    iput-boolean p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isEnabledLoadMore:Z
    const/4 p1, 1
  .line 36
    iput p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->reachBottomRow:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 47
    invoke-direct { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 0
  .line 26
    iput-boolean p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isInTheBottom:Z
  .line 27
    iput-boolean p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isEnabledLoadMore:Z
    const/4 p1, 1
  .line 36
    iput p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->reachBottomRow:I
    return-void
.end method

.method private setLayoutManagerPosition(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .registers 3
  .line 148
    instance-of v0, p1, Landroidx/recyclerview/widget/GridLayoutManager;
    if-eqz v0, :L0
  .line 149
    check-cast p1, Landroidx/recyclerview/widget/GridLayoutManager;
  .line 150
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/GridLayoutManager;->findFirstVisibleItemPosition()I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->mFirstVisiblePosition:I
  .line 151
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/GridLayoutManager;->findLastVisibleItemPosition()I
    move-result p1
    iput p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->mLastVisiblePosition:I
    return-void
  :L0
  .line 152
    instance-of v0, p1, Landroidx/recyclerview/widget/LinearLayoutManager;
    if-eqz v0, :L1
  .line 153
    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;
  .line 154
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->mFirstVisiblePosition:I
  .line 155
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I
    move-result p1
    iput p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->mLastVisiblePosition:I
  :L1
    return-void
.end method

.method public getFirstVisiblePosition()I
  .registers 2
  .line 79
    iget v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->mFirstVisiblePosition:I
    return v0
.end method

.method public getLastVisiblePosition()I
  .registers 2
  .line 88
    iget v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->mLastVisiblePosition:I
    return v0
.end method

.method public isEnabledLoadMore()Z
  .registers 2
  .line 70
    iget-boolean v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isEnabledLoadMore:Z
    return v0
.end method

.method public onScrollStateChanged(I)V
  .registers 3
  .line 162
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->onScrollStateChanged(I)V
    if-eqz p1, :L0
    const/4 v0, 1
    if-ne p1, v0, :L1
  :L0
  .line 164
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setLayoutManagerPosition(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  :L1
  .line 167
    iget-object v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewScrollListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollListener;
    if-eqz v0, :L2
  .line 168
    invoke-interface { v0, p1 }, Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollListener;->onScrollStateChanged(I)V
  :L2
    if-nez p1, :L3
  .line 172
    iget-object p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewScrollStateListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;
    if-eqz p1, :L3
  .line 173
    invoke-interface { p1 }, Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;->onScrollSlow()V
  :L3
    return-void
.end method

.method public onScrolled(II)V
  .registers 7
  .line 97
    invoke-super { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->onScrolled(II)V
  .line 98
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v0
    if-eqz v0, :L7
  .line 102
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setLayoutManagerPosition(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 103
    iget-object v1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewPreloadListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewPreloadMoreListener;
    if-eqz v1, :L3
  .line 104
    iget-boolean v1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isEnabledLoadMore:Z
    if-eqz v1, :L3
  .line 105
    invoke-virtual { p0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v1
    if-eqz v1, :L2
  .line 110
    instance-of v2, v0, Landroidx/recyclerview/widget/GridLayoutManager;
    const/4 v3, 0
    if-eqz v2, :L1
  .line 111
    check-cast v0, Landroidx/recyclerview/widget/GridLayoutManager;
  .line 112
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v1
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I
    move-result v2
    div-int/2addr v1, v2
  .line 113
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/GridLayoutManager;->findLastVisibleItemPosition()I
    move-result v2
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I
    move-result v0
    div-int/2addr v2, v0
  .line 114
    iget v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->reachBottomRow:I
    sub-int/2addr v1, v0
    if-lt v2, v1, :L1
  .line 119
    iget-boolean v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isInTheBottom:Z
    if-nez v0, :L0
  .line 120
    iget-object v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewPreloadListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewPreloadMoreListener;
    invoke-interface { v0 }, Lcom/luck/picture/lib/interfaces/OnRecyclerViewPreloadMoreListener;->onRecyclerViewPreloadMore()V
    if-lez p2, :L3
    const/4 v0, 1
  .line 122
    iput-boolean v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isInTheBottom:Z
    goto :L3
  :L0
    if-nez p2, :L3
  .line 127
    iput-boolean v3, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isInTheBottom:Z
    goto :L3
  :L1
  .line 118
    iput-boolean v3, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isInTheBottom:Z
    goto :L3
  :L2
  .line 107
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "Adapter is null,Please check it!"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
  .line 133
    iget-object v0, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewScrollListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollListener;
    if-eqz v0, :L4
  .line 134
    invoke-interface { v0, p1, p2 }, Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollListener;->onScrolled(II)V
  :L4
  .line 137
    iget-object p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewScrollStateListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;
    if-eqz p1, :L6
  .line 138
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    const/16 p2, 150
    if-ge p1, p2, :L5
  .line 139
    iget-object p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewScrollStateListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;
    invoke-interface { p1 }, Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;->onScrollSlow()V
    return-void
  :L5
  .line 141
    iget-object p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewScrollStateListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;
    invoke-interface { p1 }, Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;->onScrollFast()V
  :L6
    return-void
  :L7
  .line 100
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "LayoutManager is null,Please check it!"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setEnabledLoadMore(Z)V
  .registers 2
  .line 63
    iput-boolean p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isEnabledLoadMore:Z
    return-void
.end method

.method public setLastVisiblePosition(I)V
  .registers 2
  .line 92
    iput p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->mLastVisiblePosition:I
    return-void
.end method

.method public setOnRecyclerViewPreloadListener(Lcom/luck/picture/lib/interfaces/OnRecyclerViewPreloadMoreListener;)V
  .registers 2
  .line 182
    iput-object p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewPreloadListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewPreloadMoreListener;
    return-void
.end method

.method public setOnRecyclerViewScrollListener(Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollListener;)V
  .registers 2
  .line 194
    iput-object p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewScrollListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollListener;
    return-void
.end method

.method public setOnRecyclerViewScrollStateListener(Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;)V
  .registers 2
  .line 188
    iput-object p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onRecyclerViewScrollStateListener:Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;
    return-void
.end method

.method public setReachBottomRow(I)V
  .registers 3
    const/4 v0, 1
    if-ge p1, v0, :L0
    move p1, v0
  :L0
  .line 54
    iput p1, p0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->reachBottomRow:I
    return-void
.end method
