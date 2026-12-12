.class public final Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;
.super Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;
.source "DefaultTrailingLoadStateAdapter.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter<",
    "Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0000\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0010B\u000f\u0012\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0002\u0010\u0005J\u0010\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0018\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\u00022\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0018\u0010\r\u001a\u00020\u00022\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0008\u001a\u00020\tH\u0016\u00a8\u0006\u0011"
  }
  d2 = {
    "Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;",
    "Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;",
    "Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;",
    "isLoadEndDisplay",
    "",
    "(Z)V",
    "getStateViewType",
    "",
    "loadState",
    "Lcom/chad/library/adapter4/loadState/LoadState;",
    "onBindViewHolder",
    "",
    "holder",
    "onCreateViewHolder",
    "parent",
    "Landroid/view/ViewGroup;",
    "TrailingLoadStateVH",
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

.method public static synthetic $r8$lambda$VJgeDR3LGMGKacCQT36hrCfgM24(Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;->onCreateViewHolder$lambda$2$lambda$0(Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$sSeJ2jhvmm7J24VhKy1a64IkWTk(Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;->onCreateViewHolder$lambda$2$lambda$1(Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 4
    const/4 v0, 1
    const/4 v1, 0
    const/4 v2, 0
    invoke-direct { p0, v2, v0, v1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;-><init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Z)V
  .registers 2
  .line 15
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/loadState/trailing/TrailingLoadStateAdapter;-><init>(Z)V
    return-void
.end method

.method public synthetic constructor <init>(ZILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 4
    const/4 p3, 1
    and-int/2addr p2, p3
    if-eqz p2, :L0
    move p1, p3
  :L0
  .line 15
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;-><init>(Z)V
    return-void
.end method

.method private final static onCreateViewHolder$lambda$2$lambda$0(Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;Landroid/view/View;)V
  .registers 2
    const-string/jumbo p1, "this$0"
    invoke-static { p0, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 37
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;->invokeFailRetry()V
    return-void
.end method

.method private final static onCreateViewHolder$lambda$2$lambda$1(Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;Landroid/view/View;)V
  .registers 2
    const-string/jumbo p1, "this$0"
    invoke-static { p0, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 42
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;->invokeLoadMore()V
    return-void
.end method

.method public getStateViewType(Lcom/chad/library/adapter4/loadState/LoadState;)I
  .registers 3
    const-string v0, "loadState"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 88
    sget p1, Lcom/chad/library/adapter4/R$layout;->brvah_trailing_load_more:I
    return p1
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/loadState/LoadState;)V
  .registers 3
  .line 15
    check-cast p1, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;->onBindViewHolder(Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;Lcom/chad/library/adapter4/loadState/LoadState;)V
    return-void
.end method

.method public onBindViewHolder(Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;Lcom/chad/library/adapter4/loadState/LoadState;)V
  .registers 6
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "loadState"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 54
    instance-of v0, p2, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    const/4 v1, 0
    const/16 v2, 8
    if-eqz v0, :L1
  .line 55
    invoke-virtual { p2 }, Lcom/chad/library/adapter4/loadState/LoadState;->getEndOfPaginationReached()Z
    move-result p2
    if-eqz p2, :L0
  .line 56
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadCompleteView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 57
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadingView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 58
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadFailView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 59
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadEndView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1, v1 }, Landroid/view/View;->setVisibility(I)V
    return-void
  :L0
  .line 61
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadCompleteView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 62
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadingView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 63
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadFailView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 64
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadEndView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1, v2 }, Landroid/view/View;->setVisibility(I)V
    return-void
  :L1
  .line 67
    instance-of v0, p2, Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    if-eqz v0, :L2
  .line 68
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadCompleteView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 69
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadingView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 70
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadFailView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 71
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadEndView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1, v2 }, Landroid/view/View;->setVisibility(I)V
    return-void
  :L2
  .line 73
    instance-of v0, p2, Lcom/chad/library/adapter4/loadState/LoadState$Error;
    if-eqz v0, :L3
  .line 74
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadCompleteView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 75
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadingView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 76
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadFailView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 77
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadEndView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1, v2 }, Landroid/view/View;->setVisibility(I)V
    return-void
  :L3
  .line 79
    instance-of p2, p2, Lcom/chad/library/adapter4/loadState/LoadState$None;
    if-eqz p2, :L4
  .line 80
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadCompleteView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 81
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadingView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 82
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadFailView()Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  .line 83
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadEndView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1, v2 }, Landroid/view/View;->setVisibility(I)V
  :L4
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;Lcom/chad/library/adapter4/loadState/LoadState;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 3
  .line 15
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;Lcom/chad/library/adapter4/loadState/LoadState;)Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;Lcom/chad/library/adapter4/loadState/LoadState;)Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;
  .registers 5
    const-string v0, "parent"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "loadState"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 33
    new-instance p2, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;
    const/4 v0, 0
    const/4 v1, 2
    invoke-direct { p2, p1, v0, v1, v0 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;-><init>(Landroid/view/ViewGroup;Landroid/view/View;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 34
    invoke-virtual { p2 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadFailView()Landroid/view/View;
    move-result-object p1
    new-instance v0, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 39
    invoke-virtual { p2 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$TrailingLoadStateVH;->getLoadCompleteView()Landroid/view/View;
    move-result-object p1
    new-instance v0, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$$ExternalSyntheticLambda1;
    invoke-direct { v0, p0 }, Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/chad/library/adapter4/loadState/trailing/DefaultTrailingLoadStateAdapter;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object p2
.end method
