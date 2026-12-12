.class public abstract Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
.super Lcom/chad/library/adapter4/loadState/LoadStateAdapter;
.source "TrailingLoadStateAdapter.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<VH:",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">",
    "Lcom/chad/library/adapter4/loadState/LoadStateAdapter<",
    "TVH;>;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000H\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\n\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008&\u0018\u0000*\u0008\u0008\u0000\u0010\u0001*\u00020\u00022\u0008\u0012\u0004\u0012\u0002H\u00010\u0003:\u0001.B\u000f\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0006\u0010\u0017\u001a\u00020\u0018J\u001d\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u001a\u001a\u00020\u00122\u0006\u0010\u001b\u001a\u00020\u0012H\u0000\u00a2\u0006\u0002\u0008\u001cJ\u0010\u0010\u001d\u001a\u00020\u00052\u0006\u0010\u001e\u001a\u00020\u001fH\u0016J\u0012\u0010 \u001a\u00020\u00122\u0008\u0010!\u001a\u0004\u0018\u00010\"H\u0002J\u0006\u0010#\u001a\u00020\u0018J\u0006\u0010$\u001a\u00020\u0018J\u0008\u0010%\u001a\u00020\u0005H\u0002J\u0008\u0010&\u001a\u00020\u0018H\u0002J\u0015\u0010'\u001a\u00020\u00182\u0006\u0010(\u001a\u00028\u0000H\u0017\u00a2\u0006\u0002\u0010)J\u0016\u0010*\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u00002\u0008\u0010+\u001a\u0004\u0018\u00010\rJ\u0008\u0010,\u001a\u00020-H\u0016R\u001a\u0010\u0007\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\u0006R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0004\u0010\u0008R\u000e\u0010\n\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\u000e\u001a\u0004\u0018\u00010\r2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\"\u0004\u0008\u0015\u0010\u0016\u00a8\u0006/"
  }
  d2 = {
    "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;",
    "VH",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "Lcom/chad/library/adapter4/loadState/LoadStateAdapter;",
    "isLoadEndDisplay",
    "",
    "(Z)V",
    "isAutoLoadMore",
    "()Z",
    "setAutoLoadMore",
    "mDelayNextLoadFlag",
    "mNotFullPageNextLoadFlag",
    "<set-?>",
    "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;",
    "onTrailingListener",
    "getOnTrailingListener",
    "()Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;",
    "preloadSize",
    "",
    "getPreloadSize",
    "()I",
    "setPreloadSize",
    "(I)V",
    "checkDisableLoadMoreIfNotFullPage",
    "",
    "checkPreload",
    "itemCount",
    "currentPosition",
    "checkPreload$com_github_CymChad_brvah",
    "displayLoadStateAsItem",
    "loadState",
    "Lcom/chad/library/adapter4/loadState/LoadState;",
    "getTheBiggestNumber",
    "numbers",
    "",
    "invokeFailRetry",
    "invokeLoadMore",
    "isFullScreen",
    "loadAction",
    "onViewAttachedToWindow",
    "holder",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V",
    "setOnLoadMoreListener",
    "listener",
    "toString",
    "",
    "OnTrailingListener",
    "com.github.CymChad.brvah"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field private isAutoLoadMore:Z

.field private final isLoadEndDisplay:Z

.field private mDelayNextLoadFlag:Z

.field private mNotFullPageNextLoadFlag:Z

.field private onTrailingListener:Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;

.field private preloadSize:I

.method public static synthetic $r8$lambda$\u002dI_tu1u53WH3sfGM4ooyE3hQ4es(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;)V
  .registers 1
    invoke-static { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->loadAction$lambda$0(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;)V
    return-void
.end method

.method public static synthetic $r8$lambda$8yd4XjcHYZp7qrlNBIsrsTa7U2c(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;)V
  .registers 1
    invoke-static { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->checkDisableLoadMoreIfNotFullPage$lambda$1(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;)V
    return-void
.end method

.method public static synthetic $r8$lambda$AZ\u002dbMfrZeUXImD3vDPTqna7vpqI(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->checkDisableLoadMoreIfNotFullPage$lambda$2(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;Landroidx/recyclerview/widget/RecyclerView;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 4
    const/4 v0, 1
    const/4 v1, 0
    const/4 v2, 0
    invoke-direct { p0, v2, v0, v1 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;-><init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Z)V
  .registers 2
  .line 24
    invoke-direct { p0 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;-><init>()V
  .line 23
    iput-boolean p1, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->isLoadEndDisplay:Z
    const/4 p1, 1
  .line 39
    iput-boolean p1, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->isAutoLoadMore:Z
    return-void
.end method

.method public synthetic constructor <init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 4
    const/4 p3, 1
    and-int/2addr p2, p3
    if-eqz p2, :L0
    move p1, p3
  :L0
  .line 17
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;-><init>(Z)V
    return-void
.end method

.method private final static checkDisableLoadMoreIfNotFullPage$lambda$1(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;)V
  .registers 2
    const-string/jumbo v0, "this$0"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 130
    invoke-direct { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->isFullScreen()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 0
  .line 131
    iput-boolean v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->mNotFullPageNextLoadFlag:Z
  :L0
    return-void
.end method

.method private final static checkDisableLoadMoreIfNotFullPage$lambda$2(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 4
    const-string v0, "$manager"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string/jumbo v0, "this$0"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "$recyclerView"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 136
    check-cast p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->getSpanCount()I
    move-result v0
    new-array v0, v0, [I
  .line 137
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findLastCompletelyVisibleItemPositions([I)[I
  .line 138
    invoke-direct { p1, v0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->getTheBiggestNumber([I)I
    move-result p0
    add-int/lit8 p0, p0, 1
  .line 139
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object p2
    if-eqz p2, :L0
    invoke-virtual { p2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result p2
    if-ne p0, p2, :L0
    return-void
  :L0
    const/4 p0, 0
  .line 140
    iput-boolean p0, p1, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->mNotFullPageNextLoadFlag:Z
    return-void
.end method

.method private final getTheBiggestNumber([I)I
  .registers 6
    const/4 v0, -1
    if-eqz p1, :L3
  .line 156
    array-length v1, p1
    if-nez v1, :L0
    return v0
  :L0
  .line 159
    array-length v1, p1
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L3
    aget v3, p1, v2
    if-le v3, v0, :L2
    move v0, v3
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
    return v0
.end method

.method private final isFullScreen()Z
  .registers 6
  .line 147
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v0
    const/4 v1, 1
    if-eqz v0, :L6
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
    move-result-object v0
    if-nez v0, :L0
    goto :L6
  :L0
  .line 148
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v2
    const/4 v3, 0
    if-eqz v2, :L1
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v2
    goto :L2
  :L1
    move-object v2, v3
  :L2
    instance-of v4, v2, Landroidx/recyclerview/widget/LinearLayoutManager;
    if-eqz v4, :L3
    move-object v3, v2
    check-cast v3, Landroidx/recyclerview/widget/LinearLayoutManager;
  :L3
    if-nez v3, :L4
    return v1
  :L4
  .line 150
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastCompletelyVisibleItemPosition()I
    move-result v2
    add-int/2addr v2, v1
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    if-ne v2, v0, :L6
  .line 151
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstCompletelyVisibleItemPosition()I
    move-result v0
    if-eqz v0, :L5
    goto :L6
  :L5
    const/4 v0, 0
    return v0
  :L6
    return v1
.end method

.method private final loadAction()V
  .registers 3
  .line 72
    iget-boolean v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->isAutoLoadMore:Z
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->onTrailingListener:Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;->isAllowLoading()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 78
    iget-boolean v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->mNotFullPageNextLoadFlag:Z
    if-nez v0, :L4
    iget-boolean v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->mDelayNextLoadFlag:Z
    if-eqz v0, :L1
    goto :L4
  :L1
  .line 82
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->getLoadState()Lcom/chad/library/adapter4/loadState/LoadState;
    move-result-object v0
    instance-of v0, v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    if-eqz v0, :L4
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->getLoadState()Lcom/chad/library/adapter4/loadState/LoadState;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/chad/library/adapter4/loadState/LoadState;->getEndOfPaginationReached()Z
    move-result v0
    if-nez v0, :L4
  .line 83
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v0
    if-nez v0, :L2
    goto :L4
  :L2
  .line 85
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->isComputingLayout()Z
    move-result v1
    if-eqz v1, :L3
    const/4 v1, 1
  .line 88
    iput-boolean v1, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->mDelayNextLoadFlag:Z
  .line 89
    new-instance v1, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;)V
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z
    return-void
  :L3
  .line 96
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->invokeLoadMore()V
  :L4
    return-void
.end method

.method private final static loadAction$lambda$0(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;)V
  .registers 2
    const-string/jumbo v0, "this$0"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 90
    iput-boolean v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->mDelayNextLoadFlag:Z
  .line 91
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->invokeLoadMore()V
    return-void
.end method

.method public final checkDisableLoadMoreIfNotFullPage()V
  .registers 4
    const/4 v0, 1
  .line 124
    iput-boolean v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->mNotFullPageNextLoadFlag:Z
  .line 125
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 126
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    move-result-object v1
    if-nez v1, :L1
    goto :L3
  :L1
  .line 128
    instance-of v2, v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    if-eqz v2, :L2
  .line 129
    new-instance v1, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;)V
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z
    return-void
  :L2
  .line 134
    instance-of v2, v1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;
    if-eqz v2, :L3
  .line 135
    new-instance v2, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$$ExternalSyntheticLambda2;
    invoke-direct { v2, v1, p0, v0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$$ExternalSyntheticLambda2;-><init>(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;Landroidx/recyclerview/widget/RecyclerView;)V
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z
  :L3
    return-void
.end method

.method public final checkPreload$com_github_CymChad_brvah(II)V
  .registers 4
    add-int/lit8 v0, p1, -1
    if-le p2, v0, :L0
    goto :L1
  :L0
    sub-int/2addr p1, p2
    add-int/lit8 p1, p1, -1
  .line 103
    iget p2, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->preloadSize:I
    if-gt p1, p2, :L1
  .line 104
    invoke-direct { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->loadAction()V
  :L1
    return-void
.end method

.method public displayLoadStateAsItem(Lcom/chad/library/adapter4/loadState/LoadState;)Z
  .registers 4
    const-string v0, "loadState"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 57
    invoke-super { p0, p1 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->displayLoadStateAsItem(Lcom/chad/library/adapter4/loadState/LoadState;)Z
    move-result v0
    if-nez v0, :L2
  .line 58
    instance-of v0, p1, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    if-eqz v0, :L0
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/LoadState;->getEndOfPaginationReached()Z
    move-result v1
    if-eqz v1, :L2
  :L0
  .line 59
    iget-boolean v1, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->isLoadEndDisplay:Z
    if-eqz v1, :L1
    if-eqz v0, :L1
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/LoadState;->getEndOfPaginationReached()Z
    move-result p1
    if-eqz p1, :L1
    goto :L2
  :L1
    const/4 p1, 0
    return p1
  :L2
    const/4 p1, 1
    return p1
.end method

.method public final getOnTrailingListener()Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;
  .registers 2
  .line 31
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->onTrailingListener:Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;
    return-object v0
.end method

.method public final getPreloadSize()I
  .registers 2
  .line 46
    iget v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->preloadSize:I
    return v0
.end method

.method public final invokeFailRetry()V
  .registers 2
  .line 114
    sget-object v0, Lcom/chad/library/adapter4/loadState/LoadState$Loading;->INSTANCE:Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    check-cast v0, Lcom/chad/library/adapter4/loadState/LoadState;
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->setLoadState(Lcom/chad/library/adapter4/loadState/LoadState;)V
  .line 115
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->onTrailingListener:Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;->onFailRetry()V
  :L0
    return-void
.end method

.method public final invokeLoadMore()V
  .registers 2
  .line 109
    sget-object v0, Lcom/chad/library/adapter4/loadState/LoadState$Loading;->INSTANCE:Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    check-cast v0, Lcom/chad/library/adapter4/loadState/LoadState;
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->setLoadState(Lcom/chad/library/adapter4/loadState/LoadState;)V
  .line 110
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->onTrailingListener:Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;->onLoad()V
  :L0
    return-void
.end method

.method public final isAutoLoadMore()Z
  .registers 2
  .line 39
    iget-boolean v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->isAutoLoadMore:Z
    return v0
.end method

.method public final isLoadEndDisplay()Z
  .registers 2
  .line 23
    iget-boolean v0, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->isLoadEndDisplay:Z
    return v0
.end method

.method public onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 64
    invoke-direct { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->loadAction()V
    return-void
.end method

.method public final setAutoLoadMore(Z)V
  .registers 2
  .line 39
    iput-boolean p1, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->isAutoLoadMore:Z
    return-void
.end method

.method public final setOnLoadMoreListener(Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;)Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;",
      ")",
      "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter<",
      "TVH;>;"
    }
  .end annotation
  .registers 3
  .line 172
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
  .line 173
    iput-object p1, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->onTrailingListener:Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter$OnTrailingListener;
    return-object p0
.end method

.method public final setPreloadSize(I)V
  .registers 2
  .line 46
    iput p1, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->preloadSize:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 177
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "\n            TrailingLoadStateAdapter ->\n            [isLoadEndDisplay: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 179
    iget-boolean v1, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->isLoadEndDisplay:Z
  .line 177
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 179
    const-string v1, "],\n            [isAutoLoadMore: "
  .line 177
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 180
    iget-boolean v1, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->isAutoLoadMore:Z
  .line 177
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 180
    const-string v1, "],\n            [preloadSize: "
  .line 177
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 181
    iget v1, p0, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->preloadSize:I
  .line 177
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 181
    const-string v1, "],\n            [loadState: "
  .line 177
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 182
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;->getLoadState()Lcom/chad/library/adapter4/loadState/LoadState;
    move-result-object v1
  .line 177
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 182
    const-string v1, "]\n        "
  .line 177
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 183
    invoke-static { v0 }, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
