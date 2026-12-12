.class public abstract Lcom/chad/library/adapter4/BaseDifferAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "BaseDifferAdapter.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    "VH:",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">",
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "TT;TVH;>;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u001e\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008&\u0018\u0000*\u0008\u0008\u0000\u0010\u0001*\u00020\u0002*\u0008\u0008\u0001\u0010\u0003*\u00020\u00042\u000e\u0012\u0004\u0012\u0002H\u0001\u0012\u0004\u0012\u0002H\u00030\u0005B\u0015\u0008\u0016\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0007\u00a2\u0006\u0002\u0010\u0008B#\u0008\u0016\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0007\u0012\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00028\u00000\n\u00a2\u0006\u0002\u0010\u000bB\u0015\u0008\u0016\u0012\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00028\u00000\r\u00a2\u0006\u0002\u0010\u000eB!\u0012\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00028\u00000\r\u0012\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00028\u00000\n\u00a2\u0006\u0002\u0010\u000fJ\u0015\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00028\u0000H\u0016\u00a2\u0006\u0002\u0010\u001cJ\u001f\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00028\u00002\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016\u00a2\u0006\u0002\u0010\u001fJ\u001d\u0010\u0019\u001a\u00020\u001a2\u0006\u0010 \u001a\u00020!2\u0006\u0010\u001b\u001a\u00028\u0000H\u0016\u00a2\u0006\u0002\u0010\"J'\u0010\u0019\u001a\u00020\u001a2\u0006\u0010 \u001a\u00020!2\u0006\u0010\u001b\u001a\u00028\u00002\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016\u00a2\u0006\u0002\u0010#J\u001e\u0010$\u001a\u00020\u001a2\u0006\u0010 \u001a\u00020!2\u000c\u0010%\u001a\u0008\u0012\u0004\u0012\u00028\u00000&H\u0016J(\u0010$\u001a\u00020\u001a2\u0006\u0010 \u001a\u00020!2\u000c\u0010%\u001a\u0008\u0012\u0004\u0012\u00028\u00000&2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\u0016\u0010$\u001a\u00020\u001a2\u000c\u0010%\u001a\u0008\u0012\u0004\u0012\u00028\u00000&H\u0016J \u0010$\u001a\u00020\u001a2\u000c\u0010%\u001a\u0008\u0012\u0004\u0012\u00028\u00000&2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\u0018\u0010'\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020!2\u0006\u0010)\u001a\u00020!H\u0016J\"\u0010'\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020!2\u0006\u0010)\u001a\u00020!2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J$\u0010*\u001a\u00020\u001a2\u000c\u0010+\u001a\u0008\u0012\u0004\u0012\u00028\u00000\n2\u000c\u0010,\u001a\u0008\u0012\u0004\u0012\u00028\u00000\nH\u0016J\u0015\u0010-\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00028\u0000H\u0016\u00a2\u0006\u0002\u0010\u001cJ\u001f\u0010-\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00028\u00002\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016\u00a2\u0006\u0002\u0010\u001fJ\u0010\u0010.\u001a\u00020\u001a2\u0006\u0010 \u001a\u00020!H\u0016J\u001a\u0010.\u001a\u00020\u001a2\u0006\u0010 \u001a\u00020!2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\u0010\u0010/\u001a\u00020\u001a2\u0006\u00100\u001a\u000201H\u0016J\u001a\u0010/\u001a\u00020\u001a2\u0006\u00100\u001a\u0002012\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016J\u001e\u00102\u001a\u00020\u001a2\u0006\u0010 \u001a\u00020!2\u0006\u0010\u001b\u001a\u00028\u0000H\u0096\u0002\u00a2\u0006\u0002\u0010\"J'\u00102\u001a\u00020\u001a2\u0006\u0010 \u001a\u00020!2\u0006\u0010\u001b\u001a\u00028\u00002\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016\u00a2\u0006\u0002\u0010#J\u0018\u00103\u001a\u00020\u001a2\u000e\u00104\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u00010\nH\u0016J \u00103\u001a\u00020\u001a2\u000e\u00104\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u00010\n2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eJ\u0018\u00105\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020!2\u0006\u0010)\u001a\u00020!H\u0016J\"\u00105\u001a\u00020\u001a2\u0006\u0010(\u001a\u00020!2\u0006\u0010)\u001a\u00020!2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eH\u0016R0\u0010\t\u001a\u0008\u0012\u0004\u0012\u00028\u00000\n2\u000c\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00028\u00000\n8F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014R\u0014\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0018X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u00066"
  }
  d2 = {
    "Lcom/chad/library/adapter4/BaseDifferAdapter;",
    "T",
    "",
    "VH",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "diffCallback",
    "Landroidx/recyclerview/widget/DiffUtil$ItemCallback;",
    "(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V",
    "items",
    "",
    "(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;Ljava/util/List;)V",
    "config",
    "Landroidx/recyclerview/widget/AsyncDifferConfig;",
    "(Landroidx/recyclerview/widget/AsyncDifferConfig;)V",
    "(Landroidx/recyclerview/widget/AsyncDifferConfig;Ljava/util/List;)V",
    "value",
    "getItems",
    "()Ljava/util/List;",
    "setItems",
    "(Ljava/util/List;)V",
    "mDiffer",
    "Landroidx/recyclerview/widget/AsyncListDiffer;",
    "mListener",
    "Landroidx/recyclerview/widget/AsyncListDiffer$ListListener;",
    "add",
    "",
    "data",
    "(Ljava/lang/Object;)V",
    "commitCallback",
    "Ljava/lang/Runnable;",
    "(Ljava/lang/Object;Ljava/lang/Runnable;)V",
    "position",
    "",
    "(ILjava/lang/Object;)V",
    "(ILjava/lang/Object;Ljava/lang/Runnable;)V",
    "addAll",
    "collection",
    "",
    "move",
    "fromPosition",
    "toPosition",
    "onCurrentListChanged",
    "previousList",
    "currentList",
    "remove",
    "removeAt",
    "removeAtRange",
    "range",
    "Lkotlin/ranges/IntRange;",
    "set",
    "submitList",
    "list",
    "swap",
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

.field private final mDiffer:Landroidx/recyclerview/widget/AsyncListDiffer;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/recyclerview/widget/AsyncListDiffer<",
      "TT;>;"
    }
  .end annotation
.end field

.field private final mListener:Landroidx/recyclerview/widget/AsyncListDiffer$ListListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/recyclerview/widget/AsyncListDiffer$ListListener<",
      "TT;>;"
    }
  .end annotation
.end field

.method public static synthetic $r8$lambda$NNJ550nlycriUe3RxDcTU3szqrE(Lcom/chad/library/adapter4/BaseDifferAdapter;Ljava/util/List;Ljava/util/List;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->mListener$lambda$0(Lcom/chad/library/adapter4/BaseDifferAdapter;Ljava/util/List;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/AsyncDifferConfig;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/AsyncDifferConfig<",
      "TT;>;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "config"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 25
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object v0
    invoke-direct { p0, p1, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;-><init>(Landroidx/recyclerview/widget/AsyncDifferConfig;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/AsyncDifferConfig;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/AsyncDifferConfig<",
      "TT;>;",
      "Ljava/util/List<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 6
    const-string v0, "config"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "items"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    const/4 v1, 1
  .line 17
    invoke-direct { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 29
    new-instance v0, Landroidx/recyclerview/widget/AsyncListDiffer;
    new-instance v1, Landroidx/recyclerview/widget/AdapterListUpdateCallback;
    move-object v2, p0
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/AdapterListUpdateCallback;-><init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    check-cast v1, Landroidx/recyclerview/widget/ListUpdateCallback;
    invoke-direct { v0, v1, p1 }, Landroidx/recyclerview/widget/AsyncListDiffer;-><init>(Landroidx/recyclerview/widget/ListUpdateCallback;Landroidx/recyclerview/widget/AsyncDifferConfig;)V
    iput-object v0, p0, Lcom/chad/library/adapter4/BaseDifferAdapter;->mDiffer:Landroidx/recyclerview/widget/AsyncListDiffer;
  .line 32
    new-instance p1, Lcom/chad/library/adapter4/BaseDifferAdapter$$ExternalSyntheticLambda0;
    invoke-direct { p1, p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/chad/library/adapter4/BaseDifferAdapter;)V
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseDifferAdapter;->mListener:Landroidx/recyclerview/widget/AsyncListDiffer$ListListener;
  .line 50
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/AsyncListDiffer;->addListListener(Landroidx/recyclerview/widget/AsyncListDiffer$ListListener;)V
  .line 51
    invoke-virtual { v0, p2 }, Landroidx/recyclerview/widget/AsyncListDiffer;->submitList(Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/DiffUtil$ItemCallback<",
      "TT;>;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "diffCallback"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 19
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object v0
    invoke-direct { p0, p1, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;-><init>(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;Ljava/util/List;)V
    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/DiffUtil$ItemCallback<",
      "TT;>;",
      "Ljava/util/List<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "diffCallback"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "items"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 22
    new-instance v0, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;
    invoke-direct { v0, p1 }, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;-><init>(Landroidx/recyclerview/widget/DiffUtil$ItemCallback;)V
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AsyncDifferConfig$Builder;->build()Landroidx/recyclerview/widget/AsyncDifferConfig;
    move-result-object p1
    const-string v0, "build(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 21
    invoke-direct { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;-><init>(Landroidx/recyclerview/widget/AsyncDifferConfig;Ljava/util/List;)V
    return-void
.end method

.method private final static mListener$lambda$0(Lcom/chad/library/adapter4/BaseDifferAdapter;Ljava/util/List;Ljava/util/List;)V
  .registers 6
    const-string/jumbo v0, "this$0"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "previousList"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "currentList"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 34
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->displayEmptyView(Ljava/util/List;)Z
    move-result v0
  .line 35
    invoke-virtual { p0, p2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->displayEmptyView(Ljava/util/List;)Z
    move-result v1
    const/4 v2, 0
    if-eqz v0, :L0
    if-nez v1, :L0
  .line 38
    invoke-virtual { p0, v2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->notifyItemRemoved(I)V
  .line 39
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getRecyclerView()Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V
    goto :L2
  :L0
    if-eqz v1, :L1
    if-nez v0, :L1
  .line 41
    invoke-virtual { p0, v2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->notifyItemInserted(I)V
    goto :L2
  :L1
    if-eqz v0, :L2
    if-eqz v1, :L2
  .line 43
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { p0, v2, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->notifyItemChanged(ILjava/lang/Object;)V
  :L2
  .line 46
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->onCurrentListChanged(Ljava/util/List;Ljava/util/List;)V
    return-void
.end method

.method public add(ILjava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(ITT;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 102
    invoke-virtual { p0, p1, p2, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->add(ILjava/lang/Object;Ljava/lang/Runnable;)V
    return-void
.end method

.method public add(ILjava/lang/Object;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(ITT;",
      "Ljava/lang/Runnable;",
      ")V"
    }
  .end annotation
  .registers 5
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 152
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-gt p1, v0, :L0
    if-ltz p1, :L0
  .line 156
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v0
  .line 157
    invoke-interface { v0, p1, p2 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 158
    invoke-virtual { p0, v0, p3 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
  :L0
  .line 153
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string v0, "position: "
    invoke-direct { p3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p3, ". size:"
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object p3
    invoke-interface { p3 }, Ljava/util/List;->size()I
    move-result p3
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public add(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 98
    invoke-virtual { p0, p1, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->add(Ljava/lang/Object;Ljava/lang/Runnable;)V
    return-void
.end method

.method public add(Ljava/lang/Object;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;",
      "Ljava/lang/Runnable;",
      ")V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 145
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v0
  .line 146
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 147
    invoke-virtual { p0, v0, p2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
.end method

.method public addAll(ILjava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/Collection<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "collection"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 110
    invoke-virtual { p0, p1, p2, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->addAll(ILjava/util/Collection;Ljava/lang/Runnable;)V
    return-void
.end method

.method public addAll(ILjava/util/Collection;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/Collection<",
      "+TT;>;",
      "Ljava/lang/Runnable;",
      ")V"
    }
  .end annotation
  .registers 5
    const-string v0, "collection"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 170
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-gt p1, v0, :L0
    if-ltz p1, :L0
  .line 174
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v0
  .line 175
    invoke-interface { v0, p1, p2 }, Ljava/util/List;->addAll(ILjava/util/Collection;)Z
  .line 176
    invoke-virtual { p0, v0, p3 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
  :L0
  .line 171
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string v0, "position: "
    invoke-direct { p3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p3, ". size:"
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object p3
    invoke-interface { p3 }, Ljava/util/List;->size()I
    move-result p3
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public addAll(Ljava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "collection"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 106
    invoke-virtual { p0, p1, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->addAll(Ljava/util/Collection;Ljava/lang/Runnable;)V
    return-void
.end method

.method public addAll(Ljava/util/Collection;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "+TT;>;",
      "Ljava/lang/Runnable;",
      ")V"
    }
  .end annotation
  .registers 4
    const-string v0, "collection"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 163
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v0
  .line 164
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 165
    invoke-virtual { p0, v0, p2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
.end method

.method public final getItems()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 58
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseDifferAdapter;->mDiffer:Landroidx/recyclerview/widget/AsyncListDiffer;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AsyncListDiffer;->getCurrentList()Ljava/util/List;
    move-result-object v0
    const-string v1, "getCurrentList(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object v0
.end method

.method public move(II)V
  .registers 4
    const/4 v0, 0
  .line 130
    invoke-virtual { p0, p1, p2, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->move(IILjava/lang/Runnable;)V
    return-void
.end method

.method public move(IILjava/lang/Runnable;)V
  .registers 5
    if-ltz p1, :L0
  .line 229
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
    goto :L1
  :L0
    if-ltz p2, :L2
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p2, v0, :L2
  :L1
  .line 230
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v0
  .line 231
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    move-result-object p1
  .line 232
    invoke-interface { v0, p2, p1 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 233
    invoke-virtual { p0, v0, p3 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
  :L2
    return-void
.end method

.method public onCurrentListChanged(Ljava/util/List;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+TT;>;",
      "Ljava/util/List<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "previousList"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "currentList"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public remove(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 118
    invoke-virtual { p0, p1, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->remove(Ljava/lang/Object;Ljava/lang/Runnable;)V
    return-void
.end method

.method public remove(Ljava/lang/Object;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;",
      "Ljava/lang/Runnable;",
      ")V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 192
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v0
  .line 193
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 194
    invoke-virtual { p0, v0, p2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
.end method

.method public removeAt(I)V
  .registers 3
    const/4 v0, 0
  .line 114
    invoke-virtual { p0, p1, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->removeAt(ILjava/lang/Runnable;)V
    return-void
.end method

.method public removeAt(ILjava/lang/Runnable;)V
  .registers 5
  .line 181
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
  .line 185
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v0
  .line 186
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
  .line 187
    invoke-virtual { p0, v0, p2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
  :L0
  .line 182
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "position: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ". size:"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public removeAtRange(Lkotlin/ranges/IntRange;)V
  .registers 3
    const-string v0, "range"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 122
    invoke-virtual { p0, p1, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->removeAtRange(Lkotlin/ranges/IntRange;Ljava/lang/Runnable;)V
    return-void
.end method

.method public removeAtRange(Lkotlin/ranges/IntRange;Ljava/lang/Runnable;)V
  .registers 5
    const-string v0, "range"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 199
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 202
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getFirst()I
    move-result v0
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L5
  .line 206
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getLast()I
    move-result v0
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-lt v0, v1, :L1
  .line 207
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    goto :L2
  :L1
  .line 209
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getLast()I
    move-result v0
  :L2
  .line 212
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    check-cast v1, Ljava/util/Collection;
    invoke-static { v1 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v1
  .line 213
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getFirst()I
    move-result p1
    if-gt p1, v0, :L4
  :L3
  .line 214
    invoke-interface { v1, v0 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    if-eq v0, p1, :L4
    add-int/lit8 v0, v0, -1
    goto :L3
  :L4
  .line 216
    invoke-virtual { p0, v1, p2 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
  :L5
  .line 203
    new-instance p2, Ljava/lang/IndexOutOfBoundsException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Range first position: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getFirst()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " - last position: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p1 }, Lkotlin/ranges/IntRange;->getLast()I
    move-result p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ". size:"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public set(ILjava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(ITT;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 94
    invoke-virtual { p0, p1, p2, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->set(ILjava/lang/Object;Ljava/lang/Runnable;)V
    return-void
.end method

.method public set(ILjava/lang/Object;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(ITT;",
      "Ljava/lang/Runnable;",
      ")V"
    }
  .end annotation
  .registers 5
    const-string v0, "data"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 138
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v0
  .line 139
    invoke-interface { v0, p1, p2 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
  .line 140
    invoke-virtual { p0, v0, p3 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
.end method

.method public final setItems(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 4
    const-string/jumbo v0, "value"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 60
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseDifferAdapter;->mDiffer:Landroidx/recyclerview/widget/AsyncListDiffer;
    const/4 v1, 0
    invoke-virtual { v0, p1, v1 }, Landroidx/recyclerview/widget/AsyncListDiffer;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
.end method

.method public submitList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 4
  .line 79
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseDifferAdapter;->mDiffer:Landroidx/recyclerview/widget/AsyncListDiffer;
    const/4 v1, 0
    invoke-virtual { v0, p1, v1 }, Landroidx/recyclerview/widget/AsyncListDiffer;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
.end method

.method public final submitList(Ljava/util/List;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+TT;>;",
      "Ljava/lang/Runnable;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 90
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseDifferAdapter;->mDiffer:Landroidx/recyclerview/widget/AsyncListDiffer;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/AsyncListDiffer;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
    return-void
.end method

.method public swap(II)V
  .registers 4
    const/4 v0, 0
  .line 126
    invoke-virtual { p0, p1, p2, v0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->swap(IILjava/lang/Runnable;)V
    return-void
.end method

.method public swap(IILjava/lang/Runnable;)V
  .registers 5
    if-ltz p1, :L0
  .line 220
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
    goto :L1
  :L0
    if-ltz p2, :L2
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p2, v0, :L2
  :L1
  .line 221
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/util/Collection;
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v0
  .line 222
    invoke-static { v0, p1, p2 }, Ljava/util/Collections;->swap(Ljava/util/List;II)V
  .line 223
    invoke-virtual { p0, v0, p3 }, Lcom/chad/library/adapter4/BaseDifferAdapter;->submitList(Ljava/util/List;Ljava/lang/Runnable;)V
  :L2
    return-void
.end method
