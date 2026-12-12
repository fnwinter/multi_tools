.class public abstract Lcom/chad/library/adapter4/loadState/LoadStateAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.implements Lcom/chad/library/adapter4/fullspan/FullSpanAdapterType;
.source "LoadStateAdapter.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/loadState/LoadStateAdapter$LoadStateListener;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<VH:",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">",
    "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
    "TVH;>;",
    "Lcom/chad/library/adapter4/fullspan/FullSpanAdapterType;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nLoadStateAdapter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LoadStateAdapter.kt\ncom/chad/library/adapter4/loadState/LoadStateAdapter\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,146:1\n1855#2,2:147\n*S KotlinDebug\n*F\n+ 1 LoadStateAdapter.kt\ncom/chad/library/adapter4/loadState/LoadStateAdapter\n*L\n40#1:147,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000`\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0010!\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008&\u0018\u0000*\u0008\u0008\u0000\u0010\u0001*\u00020\u00022\u0008\u0012\u0004\u0012\u0002H\u00010\u00032\u00020\u0004:\u00012B\u0005\u00a2\u0006\u0002\u0010\u0005J\u000e\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0011J\u0010\u0010\u001b\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\nH\u0016J\u0006\u0010\u001c\u001a\u00020\u001dJ\u000e\u0010\u001e\u001a\u00020\u001d2\u0006\u0010\u001f\u001a\u00020\u001dJ\u0010\u0010 \u001a\u00020\u001d2\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010!\u001a\u00020\u00192\u0006\u0010\u0015\u001a\u00020\u0014H\u0017J\u001d\u0010\"\u001a\u00020\u00192\u0006\u0010#\u001a\u00028\u00002\u0006\u0010\t\u001a\u00020\nH&\u00a2\u0006\u0002\u0010$J\u001b\u0010\"\u001a\u00020\u00192\u0006\u0010#\u001a\u00028\u00002\u0006\u0010\u001f\u001a\u00020\u001d\u00a2\u0006\u0002\u0010%J)\u0010\"\u001a\u00020\u00192\u0006\u0010#\u001a\u00028\u00002\u0006\u0010\u001f\u001a\u00020\u001d2\u000c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020(0'\u00a2\u0006\u0002\u0010)J\u001d\u0010*\u001a\u00028\u00002\u0006\u0010+\u001a\u00020,2\u0006\u0010\t\u001a\u00020\nH&\u00a2\u0006\u0002\u0010-J\u001b\u0010*\u001a\u00028\u00002\u0006\u0010+\u001a\u00020,2\u0006\u0010.\u001a\u00020\u001d\u00a2\u0006\u0002\u0010/J\u0010\u00100\u001a\u00020\u00192\u0006\u0010\u0015\u001a\u00020\u0014H\u0017J\u000e\u00101\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u0011R\u0011\u0010\u0006\u001a\u00020\u00078F\u00a2\u0006\u0006\u001a\u0004\u0008\u0006\u0010\u0008R$\u0010\t\u001a\u00020\n2\u0006\u0010\t\u001a\u00020\n@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\"\u0004\u0008\r\u0010\u000eR\u001e\u0010\u000f\u001a\u0012\u0012\u0004\u0012\u00020\u00110\u0010j\u0008\u0012\u0004\u0012\u00020\u0011`\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\"\u0010\u0015\u001a\u0004\u0018\u00010\u00142\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0014@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\u00a8\u00063"
  }
  d2 = {
    "Lcom/chad/library/adapter4/loadState/LoadStateAdapter;",
    "VH",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
    "Lcom/chad/library/adapter4/fullspan/FullSpanAdapterType;",
    "()V",
    "isLoading",
    "",
    "()Z",
    "loadState",
    "Lcom/chad/library/adapter4/loadState/LoadState;",
    "getLoadState",
    "()Lcom/chad/library/adapter4/loadState/LoadState;",
    "setLoadState",
    "(Lcom/chad/library/adapter4/loadState/LoadState;)V",
    "loadStateListeners",
    "Ljava/util/ArrayList;",
    "Lcom/chad/library/adapter4/loadState/LoadStateAdapter$LoadStateListener;",
    "Lkotlin/collections/ArrayList;",
    "<set-?>",
    "Landroidx/recyclerview/widget/RecyclerView;",
    "recyclerView",
    "getRecyclerView",
    "()Landroidx/recyclerview/widget/RecyclerView;",
    "addLoadStateListener",
    "",
    "listener",
    "displayLoadStateAsItem",
    "getItemCount",
    "",
    "getItemViewType",
    "position",
    "getStateViewType",
    "onAttachedToRecyclerView",
    "onBindViewHolder",
    "holder",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/loadState/LoadState;)V",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V",
    "payloads",
    "",
    "",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V",
    "onCreateViewHolder",
    "parent",
    "Landroid/view/ViewGroup;",
    "(Landroid/view/ViewGroup;Lcom/chad/library/adapter4/loadState/LoadState;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "viewType",
    "(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "onDetachedFromRecyclerView",
    "removeLoadStateListener",
    "LoadStateListener",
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

.field private loadState:Lcom/chad/library/adapter4/loadState/LoadState;

.field private final loadStateListeners:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/chad/library/adapter4/loadState/LoadStateAdapter$LoadStateListener;",
      ">;"
    }
  .end annotation
.end field

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.method public constructor <init>()V
  .registers 3
  .line 13
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V
  .line 23
    sget-object v0, Lcom/chad/library/adapter4/loadState/LoadState$None;->INSTANCE:Lcom/chad/library/adapter4/loadState/LoadState$None;
    check-cast v0, Lcom/chad/library/adapter4/loadState/LoadState;
    iput-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadState:Lcom/chad/library/adapter4/loadState/LoadState;
  .line 59
    new-instance v0, Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadStateListeners:Ljava/util/ArrayList;
    return-void
.end method

.method public final addLoadStateListener(Lcom/chad/library/adapter4/loadState/LoadStateAdapter$LoadStateListener;)V
  .registers 3
    const-string v0, "listener"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 135
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadStateListeners:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public displayLoadStateAsItem(Lcom/chad/library/adapter4/loadState/LoadState;)Z
  .registers 3
    const-string v0, "loadState"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 131
    instance-of v0, p1, Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    if-nez v0, :L1
    instance-of p1, p1, Lcom/chad/library/adapter4/loadState/LoadState$Error;
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method public final getItemCount()I
  .registers 2
  .line 75
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadState:Lcom/chad/library/adapter4/loadState/LoadState;
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->displayLoadStateAsItem(Lcom/chad/library/adapter4/loadState/LoadState;)Z
    move-result v0
    return v0
.end method

.method public final getItemViewType(I)I
  .registers 2
  .line 73
    iget-object p1, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadState:Lcom/chad/library/adapter4/loadState/LoadState;
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->getStateViewType(Lcom/chad/library/adapter4/loadState/LoadState;)I
    move-result p1
    return p1
.end method

.method public final getLoadState()Lcom/chad/library/adapter4/loadState/LoadState;
  .registers 2
  .line 23
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadState:Lcom/chad/library/adapter4/loadState/LoadState;
    return-object v0
.end method

.method public final getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
  .registers 2
  .line 56
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    return-object v0
.end method

.method public getStateViewType(Lcom/chad/library/adapter4/loadState/LoadState;)I
  .registers 3
    const-string v0, "loadState"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 p1, 0
    return p1
.end method

.method public final isLoading()Z
  .registers 3
  .line 53
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadState:Lcom/chad/library/adapter4/loadState/LoadState;
    sget-object v1, Lcom/chad/library/adapter4/loadState/LoadState$Loading;->INSTANCE:Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 79
    iput-object p1, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;I)V"
    }
  .end annotation
  .registers 3
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 66
    iget-object p2, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadState:Lcom/chad/library/adapter4/loadState/LoadState;
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/loadState/LoadState;)V
    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;I",
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 5
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "payloads"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 70
    invoke-super { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)V
    return-void
.end method

.method public abstract onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Lcom/chad/library/adapter4/loadState/LoadState;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;",
      "Lcom/chad/library/adapter4/loadState/LoadState;",
      ")V"
    }
  .end annotation
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/ViewGroup;",
      "I)TVH;"
    }
  .end annotation
  .registers 3
    const-string p2, "parent"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 62
    iget-object p2, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadState:Lcom/chad/library/adapter4/loadState/LoadState;
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;Lcom/chad/library/adapter4/loadState/LoadState;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    return-object p1
.end method

.method public abstract onCreateViewHolder(Landroid/view/ViewGroup;Lcom/chad/library/adapter4/loadState/LoadState;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/ViewGroup;",
      "Lcom/chad/library/adapter4/loadState/LoadState;",
      ")TVH;"
    }
  .end annotation
.end method

.method public onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .registers 3
    const-string v0, "recyclerView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 p1, 0
  .line 84
    iput-object p1, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;
    return-void
.end method

.method public final removeLoadStateListener(Lcom/chad/library/adapter4/loadState/LoadStateAdapter$LoadStateListener;)V
  .registers 3
    const-string v0, "listener"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 139
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadStateListeners:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public final setLoadState(Lcom/chad/library/adapter4/loadState/LoadState;)V
  .registers 6
    const-string v0, "loadState"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 25
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadState:Lcom/chad/library/adapter4/loadState/LoadState;
    invoke-static { v0, p1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
  .line 26
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadState:Lcom/chad/library/adapter4/loadState/LoadState;
  .line 28
    invoke-virtual { p0, v0 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->displayLoadStateAsItem(Lcom/chad/library/adapter4/loadState/LoadState;)Z
    move-result v1
  .line 29
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->displayLoadStateAsItem(Lcom/chad/library/adapter4/loadState/LoadState;)Z
    move-result v2
    const/4 v3, 0
    if-eqz v1, :L0
    if-nez v2, :L0
  .line 32
    invoke-virtual { p0, v3 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->notifyItemRemoved(I)V
    goto :L2
  :L0
    if-eqz v2, :L1
    if-nez v1, :L1
  .line 34
    invoke-virtual { p0, v3 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->notifyItemInserted(I)V
    goto :L2
  :L1
    if-eqz v1, :L2
    if-eqz v2, :L2
  .line 36
    invoke-virtual { p0, v3 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->notifyItemChanged(I)V
  :L2
  .line 38
    iput-object p1, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadState:Lcom/chad/library/adapter4/loadState/LoadState;
  .line 40
    iget-object v1, p0, Lcom/chad/library/adapter4/loadState/LoadStateAdapter;->loadStateListeners:Ljava/util/ArrayList;
    check-cast v1, Ljava/lang/Iterable;
  .line 147
    invoke-interface { v1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/chad/library/adapter4/loadState/LoadStateAdapter$LoadStateListener;
  .line 41
    invoke-interface { v2, v0, p1 }, Lcom/chad/library/adapter4/loadState/LoadStateAdapter$LoadStateListener;->loadState(Lcom/chad/library/adapter4/loadState/LoadState;Lcom/chad/library/adapter4/loadState/LoadState;)V
    goto :L3
  :L4
    return-void
.end method
