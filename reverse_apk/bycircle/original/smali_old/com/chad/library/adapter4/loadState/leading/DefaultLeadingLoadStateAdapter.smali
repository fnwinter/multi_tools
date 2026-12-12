.class public final Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter;
.super Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;
.source "DefaultLeadingLoadStateAdapter.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter<",
    "Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0000\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u000eB\u0005\u00a2\u0006\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u00022\u0006\u0010\u0006\u001a\u00020\u0007H\u0016J\u0018\u0010\u000b\u001a\u00020\u00022\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u000f"
  }
  d2 = {
    "Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter;",
    "Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;",
    "Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;",
    "()V",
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
    "LeadingLoadStateVH",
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

.method public constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Lcom/chad/library/adapter4/loadState/leading/LeadingLoadStateAdapter;-><init>()V
    return-void
.end method

.method public getStateViewType(Lcom/chad/library/adapter4/loadState/LoadState;)I
  .registers 3
    const-string v0, "loadState"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 44
    sget p1, Lcom/chad/library/adapter4/R$layout;->brvah_leading_load_more:I
    return p1
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/loadState/LoadState;)V
  .registers 3
  .line 15
    check-cast p1, Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter;->onBindViewHolder(Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;Lcom/chad/library/adapter4/loadState/LoadState;)V
    return-void
.end method

.method public onBindViewHolder(Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;Lcom/chad/library/adapter4/loadState/LoadState;)V
  .registers 4
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "loadState"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 37
    instance-of p2, p2, Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    if-eqz p2, :L0
  .line 38
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;->getLoadingProgress()Landroid/view/View;
    move-result-object p1
    const/4 p2, 0
    invoke-virtual { p1, p2 }, Landroid/view/View;->setVisibility(I)V
    goto :L1
  :L0
  .line 40
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;->getLoadingProgress()Landroid/view/View;
    move-result-object p1
    const/16 p2, 8
    invoke-virtual { p1, p2 }, Landroid/view/View;->setVisibility(I)V
  :L1
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;Lcom/chad/library/adapter4/loadState/LoadState;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 3
  .line 15
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;Lcom/chad/library/adapter4/loadState/LoadState;)Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;Lcom/chad/library/adapter4/loadState/LoadState;)Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;
  .registers 5
    const-string v0, "parent"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "loadState"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 33
    new-instance p2, Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;
    const/4 v0, 0
    const/4 v1, 2
    invoke-direct { p2, p1, v0, v1, v0 }, Lcom/chad/library/adapter4/loadState/leading/DefaultLeadingLoadStateAdapter$LeadingLoadStateVH;-><init>(Landroid/view/ViewGroup;Landroid/view/View;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-object p2
.end method
