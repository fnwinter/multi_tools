.class public final Lcom/lxj/easyadapter/ItemDelegateManager;
.super Ljava/lang/Object;
.source "ItemDelegateManager.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\t\u0018\u0000*\u0004\u0008\u0000\u0010\u00012\u00020\u0002B\u0005\u00a2\u0006\u0002\u0010\u0003J\u001a\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u00002\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0006J\"\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u00002\u0006\u0010\r\u001a\u00020\u00082\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0006J5\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00028\u00002\u0006\u0010\u0013\u001a\u00020\u00082\u0010\u0008\u0002\u0010\u0014\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u0015\u00a2\u0006\u0002\u0010\u0016J\u000e\u0010\u0017\u001a\u00020\u00082\u0006\u0010\r\u001a\u00020\u0008J\u0014\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u00062\u0006\u0010\r\u001a\u00020\u0008J\u001b\u0010\u0019\u001a\u00020\u00082\u0006\u0010\u0012\u001a\u00028\u00002\u0006\u0010\u0013\u001a\u00020\u0008\u00a2\u0006\u0002\u0010\u001aJ\u0014\u0010\u0019\u001a\u00020\u00082\u000c\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0006J\u001a\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u00002\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u0006J\u0014\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00028\u00000\u00002\u0006\u0010\u001d\u001a\u00020\u0008R\u001a\u0010\u0004\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00028\u00000\u00060\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0007\u001a\u00020\u00088F\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\n\u00a8\u0006\u001e"
  }
  d2 = {
    "Lcom/lxj/easyadapter/ItemDelegateManager;",
    "T",
    "",
    "()V",
    "delegates",
    "Landroid/util/SparseArray;",
    "Lcom/lxj/easyadapter/ItemDelegate;",
    "itemViewDelegateCount",
    "",
    "getItemViewDelegateCount",
    "()I",
    "addDelegate",
    "delegate",
    "viewType",
    "convert",
    "",
    "holder",
    "Lcom/lxj/easyadapter/ViewHolder;",
    "item",
    "position",
    "payloads",
    "",
    "(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V",
    "getItemLayoutId",
    "getItemViewDelegate",
    "getItemViewType",
    "(Ljava/lang/Object;I)I",
    "itemViewDelegate",
    "removeDelegate",
    "itemType",
    "easy-adapter_release"
  }
  k = 1
  mv = {
    1,
    6,
    0
  }
  xi = 48
.end annotation

.field private delegates:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Lcom/lxj/easyadapter/ItemDelegate<",
      "TT;>;>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 10
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    iput-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    return-void
.end method

.method public static synthetic convert$default(Lcom/lxj/easyadapter/ItemDelegateManager;Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;ILjava/lang/Object;)V
  .registers 7
    and-int/lit8 p5, p5, 8
    if-eqz p5, :L0
    const/4 p4, 0
  :L0
  .line 65
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/lxj/easyadapter/ItemDelegateManager;->convert(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V
    return-void
.end method

.method public final addDelegate(ILcom/lxj/easyadapter/ItemDelegate;)Lcom/lxj/easyadapter/ItemDelegateManager;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/lxj/easyadapter/ItemDelegate<",
      "TT;>;)",
      "Lcom/lxj/easyadapter/ItemDelegateManager<",
      "TT;>;"
    }
  .end annotation
  .registers 5
    const-string v0, "delegate"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 23
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
  .line 30
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0, p1, p2 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    return-object p0
  :L0
  .line 24
    new-instance p2, Ljava/lang/IllegalArgumentException;
  .line 25
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "An ItemDelegate is already registered for the viewType = "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 27
    const-string v1, ". Already registered ItemDelegate is "
  .line 25
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 28
    iget-object v1, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v1, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object p1
  .line 25
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 24
    invoke-direct { p2, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public final addDelegate(Lcom/lxj/easyadapter/ItemDelegate;)Lcom/lxj/easyadapter/ItemDelegateManager;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/lxj/easyadapter/ItemDelegate<",
      "TT;>;)",
      "Lcom/lxj/easyadapter/ItemDelegateManager<",
      "TT;>;"
    }
  .end annotation
  .registers 4
    const-string v0, "delegate"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 16
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v0
  .line 17
    iget-object v1, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v1, v0, p1 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    return-object p0
.end method

.method public final convert(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/lxj/easyadapter/ViewHolder;",
      "TT;I",
      "Ljava/util/List<",
      "+",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 9
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 66
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L5
    add-int/lit8 v2, v1, 1
  .line 68
    iget-object v3, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v3, v1 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/lxj/easyadapter/ItemDelegate;
  .line 70
    invoke-interface { v1, p2, p3 }, Lcom/lxj/easyadapter/ItemDelegate;->isThisType(Ljava/lang/Object;I)Z
    move-result v3
    if-eqz v3, :L4
  .line 71
    move-object v0, p4
    check-cast v0, Ljava/util/Collection;
    if-eqz v0, :L2
    invoke-interface { v0 }, Ljava/util/Collection;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 74
    invoke-interface { v1, p1, p2, p3, p4 }, Lcom/lxj/easyadapter/ItemDelegate;->bindWithPayloads(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;ILjava/util/List;)V
    goto :L3
  :L2
  .line 72
    invoke-interface { v1, p1, p2, p3 }, Lcom/lxj/easyadapter/ItemDelegate;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
  :L3
    return-void
  :L4
    move v1, v2
    goto :L0
  :L5
    return-void
.end method

.method public final getItemLayoutId(I)I
  .registers 2
  .line 89
    invoke-virtual { p0, p1 }, Lcom/lxj/easyadapter/ItemDelegateManager;->getItemViewDelegate(I)Lcom/lxj/easyadapter/ItemDelegate;
    move-result-object p1
    invoke-interface { p1 }, Lcom/lxj/easyadapter/ItemDelegate;->getLayoutId()I
    move-result p1
    return p1
.end method

.method public final getItemViewDelegate(I)Lcom/lxj/easyadapter/ItemDelegate;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lcom/lxj/easyadapter/ItemDelegate<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 85
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p1, Lcom/lxj/easyadapter/ItemDelegate;
    return-object p1
.end method

.method public final getItemViewDelegateCount()I
  .registers 2
  .line 13
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v0
    return v0
.end method

.method public final getItemViewType(Lcom/lxj/easyadapter/ItemDelegate;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/lxj/easyadapter/ItemDelegate<",
      "TT;>;)I"
    }
  .end annotation
  .registers 3
    const-string v0, "itemViewDelegate"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 93
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->indexOfValue(Ljava/lang/Object;)I
    move-result p1
    return p1
.end method

.method public final getItemViewType(Ljava/lang/Object;I)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;I)I"
    }
  .end annotation
  .registers 6
  .line 53
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-ltz v0, :L3
  :L0
    add-int/lit8 v1, v0, -1
  .line 55
    iget-object v2, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v2, v0 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/lxj/easyadapter/ItemDelegate;
  .line 56
    invoke-interface { v2, p1, p2 }, Lcom/lxj/easyadapter/ItemDelegate;->isThisType(Ljava/lang/Object;I)Z
    move-result v2
    if-eqz v2, :L1
  .line 57
    iget-object p1, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { p1, v0 }, Landroid/util/SparseArray;->keyAt(I)I
    move-result p1
    return p1
  :L1
    if-gez v1, :L2
    goto :L3
  :L2
    move v0, v1
    goto :L0
  :L3
    const/4 p1, 0
    return p1
.end method

.method public final removeDelegate(I)Lcom/lxj/easyadapter/ItemDelegateManager;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Lcom/lxj/easyadapter/ItemDelegateManager<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 44
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->indexOfKey(I)I
    move-result p1
    if-ltz p1, :L0
  .line 47
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->removeAt(I)V
  :L0
    return-object p0
.end method

.method public final removeDelegate(Lcom/lxj/easyadapter/ItemDelegate;)Lcom/lxj/easyadapter/ItemDelegateManager;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/lxj/easyadapter/ItemDelegate<",
      "TT;>;)",
      "Lcom/lxj/easyadapter/ItemDelegateManager<",
      "TT;>;"
    }
  .end annotation
  .registers 3
    const-string v0, "delegate"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 35
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->indexOfValue(Ljava/lang/Object;)I
    move-result p1
    if-ltz p1, :L0
  .line 38
    iget-object v0, p0, Lcom/lxj/easyadapter/ItemDelegateManager;->delegates:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->removeAt(I)V
  :L0
    return-object p0
.end method
