.class public abstract Lcom/chad/library/adapter4/BaseMultiItemAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "BaseMultiItemAdapter.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener;,
    Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;,
    Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "TT;",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000T\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\n\u0008&\u0018\u0000*\u0008\u0008\u0000\u0010\u0001*\u00020\u00022\u000e\u0012\u0004\u0012\u0002H\u0001\u0012\u0004\u0012\u00020\u00040\u0003:\u0003+,-B\u0015\u0012\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0006\u00a2\u0006\u0002\u0010\u0007J2\u0010\r\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0000\"\u0008\u0008\u0001\u0010\u000e*\u00020\u00042\u0006\u0010\u000f\u001a\u00020\u00102\u0012\u0010\u0011\u001a\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u0002H\u000e0\u000cJ\u001e\u0010\u0012\u001a\u0010\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u000c2\u0006\u0010\u0013\u001a\u00020\u0004H\u0002J\u001e\u0010\u0014\u001a\u00020\u00102\u0006\u0010\u0015\u001a\u00020\u00102\u000c\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0006H\u0014J\u0010\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u0010H\u0016J'\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u00102\u0008\u0010\u001c\u001a\u0004\u0018\u00018\u0000H\u0014\u00a2\u0006\u0002\u0010\u001dJ5\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u0013\u001a\u00020\u00042\u0006\u0010\u0015\u001a\u00020\u00102\u0008\u0010\u001c\u001a\u0004\u0018\u00018\u00002\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0006H\u0014\u00a2\u0006\u0002\u0010\u001fJ \u0010 \u001a\u00020\u00042\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\u0010H\u0014J\u0010\u0010&\u001a\u00020\u00182\u0006\u0010\u0013\u001a\u00020\u0004H\u0016J\u001c\u0010'\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u00002\u000e\u0010\u0011\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u00010\tJ\u0010\u0010(\u001a\u00020\u001b2\u0006\u0010\u0013\u001a\u00020\u0004H\u0016J\u0010\u0010)\u001a\u00020\u001b2\u0006\u0010\u0013\u001a\u00020\u0004H\u0016J\u0010\u0010*\u001a\u00020\u001b2\u0006\u0010\u0013\u001a\u00020\u0004H\u0016R\u0016\u0010\u0008\u001a\n\u0012\u0004\u0012\u00028\u0000\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R \u0010\n\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00028\u0000\u0012\u0004\u0012\u00020\u00040\u000c0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006."
  }
  d2 = {
    "Lcom/chad/library/adapter4/BaseMultiItemAdapter;",
    "T",
    "",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "items",
    "",
    "(Ljava/util/List;)V",
    "onItemViewTypeListener",
    "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener;",
    "typeViewHolders",
    "Landroid/util/SparseArray;",
    "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;",
    "addItemType",
    "V",
    "itemViewType",
    "",
    "listener",
    "findListener",
    "holder",
    "getItemViewType",
    "position",
    "list",
    "isFullSpanItem",
    "",
    "itemType",
    "onBindViewHolder",
    "",
    "item",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V",
    "payloads",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V",
    "onCreateViewHolder",
    "context",
    "Landroid/content/Context;",
    "parent",
    "Landroid/view/ViewGroup;",
    "viewType",
    "onFailedToRecycleView",
    "onItemViewType",
    "onViewAttachedToWindow",
    "onViewDetachedFromWindow",
    "onViewRecycled",
    "OnItemViewTypeListener",
    "OnMultiItem",
    "OnMultiItemAdapterListener",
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

.field private onItemViewTypeListener:Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener<",
      "TT;>;"
    }
  .end annotation
.end field

.field private final typeViewHolders:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener<",
      "TT;",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 3
    const/4 v0, 0
    const/4 v1, 1
    invoke-direct { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+TT;>;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "items"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 15
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;)V
  .line 18
    new-instance p1, Landroid/util/SparseArray;
    const/4 v0, 1
    invoke-direct { p1, v0 }, Landroid/util/SparseArray;-><init>(I)V
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->typeViewHolders:Landroid/util/SparseArray;
    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 4
    and-int/lit8 p2, p2, 1
    if-eqz p2, :L0
  .line 14
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object p1
  :L0
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method private final findListener(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ")",
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener<",
      "TT;",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 105
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    sget v0, Lcom/chad/library/adapter4/R$id;->BaseQuickAdapter_key_multi:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p1
    instance-of v0, p1, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
    if-eqz v0, :L0
    check-cast p1, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method public final addItemType(ILcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;)Lcom/chad/library/adapter4/BaseMultiItemAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">(I",
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener<",
      "TT;TV;>;)",
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter<",
      "TT;>;"
    }
  .end annotation
  .registers 5
    const-string v0, "listener"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 56
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/BaseMultiItemAdapter;
  .line 57
    instance-of v0, p2, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;
    if-eqz v0, :L0
  .line 58
    move-object v0, p2
    check-cast v0, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct { v1, p0 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    invoke-virtual { v0, v1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;->setWeakA$com_github_CymChad_brvah(Ljava/lang/ref/WeakReference;)V
  :L0
  .line 60
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->typeViewHolders:Landroid/util/SparseArray;
    invoke-virtual { v0, p1, p2 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    return-object p0
.end method

.method protected getItemViewType(ILjava/util/List;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "+TT;>;)I"
    }
  .end annotation
  .registers 4
    const-string v0, "list"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 75
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->onItemViewTypeListener:Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener;
    if-eqz v0, :L0
    invoke-interface { v0, p1, p2 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener;->onItemViewType(ILjava/util/List;)I
    move-result p1
    return p1
  :L0
  .line 76
    invoke-super { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->getItemViewType(ILjava/util/List;)I
    move-result p1
    return p1
.end method

.method public isFullSpanItem(I)Z
  .registers 4
  .line 100
    invoke-super { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->isFullSpanItem(I)Z
    move-result v0
    const/4 v1, 1
    if-nez v0, :L1
  .line 101
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->typeViewHolders:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
    if-eqz v0, :L0
    invoke-interface { v0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;->isFullSpanItem(I)Z
    move-result p1
    if-ne p1, v1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    return p1
  :L1
    return v1
.end method

.method protected onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "ITT;)V"
    }
  .end annotation
  .registers 5
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 34
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->findListener(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
    move-result-object v0
    if-eqz v0, :L0
    invoke-interface { v0, p1, p2, p3 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;->onBind(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  :L0
    return-void
.end method

.method protected onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      "ITT;",
      "Ljava/util/List<",
      "+",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 6
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "payloads"
    invoke-static { p4, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 40
    invoke-interface { p4 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
  .line 41
    invoke-virtual { p0, p1, p2, p3 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
    return-void
  :L0
  .line 45
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->findListener(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
    move-result-object v0
    if-eqz v0, :L1
    invoke-interface { v0, p1, p2, p3, p4 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;->onBind(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V
  :L1
    return-void
.end method

.method protected onCreateViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 6
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p1, "parent"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 25
    iget-object p1, p0, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->typeViewHolders:Landroid/util/SparseArray;
    invoke-virtual { p1, p3 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
    if-eqz p1, :L0
  .line 28
    invoke-virtual { p2 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "getContext(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-interface { p1, v0, p2, p3 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;->onCreate(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p2
  .line 29
    iget-object p3, p2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    sget v0, Lcom/chad/library/adapter4/R$id;->BaseQuickAdapter_key_multi:I
    invoke-virtual { p3, v0, p1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    return-object p2
  :L0
  .line 26
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "ViewType: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, " not found onViewHolderListener\uff0cplease use addItemType() first!"
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public onFailedToRecycleView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 96
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->findListener(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
    move-result-object v0
    if-eqz v0, :L0
    invoke-interface { v0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;->onFailedToRecycleView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public final onItemViewType(Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener;)Lcom/chad/library/adapter4/BaseMultiItemAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener<",
      "TT;>;)",
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 70
    move-object v0, p0
    check-cast v0, Lcom/chad/library/adapter4/BaseMultiItemAdapter;
  .line 71
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->onItemViewTypeListener:Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnItemViewTypeListener;
    return-object p0
.end method

.method public onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 80
    invoke-super { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 82
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->findListener(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
    move-result-object v0
    if-eqz v0, :L0
    invoke-interface { v0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L0
    return-void
.end method

.method public onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 86
    invoke-super { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 87
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->findListener(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
    move-result-object v0
    if-eqz v0, :L0
    invoke-interface { v0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;->onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L0
    return-void
.end method

.method public onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 3
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 91
    invoke-super { p0, p1 }, Lcom/chad/library/adapter4/BaseQuickAdapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 92
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->findListener(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
    move-result-object v0
    if-eqz v0, :L0
    invoke-interface { v0, p1 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L0
    return-void
.end method
