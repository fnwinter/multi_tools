.class public abstract Lcom/chad/library/adapter4/BaseSingleItemAdapter;
.super Lcom/chad/library/adapter4/BaseQuickAdapter;
.source "BaseSingleItemAdapter.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    "VH:",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">",
    "Lcom/chad/library/adapter4/BaseQuickAdapter<",
    "Ljava/lang/Object;",
    "TVH;>;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000@\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u001e\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008&\u0018\u0000*\u0008\u0008\u0000\u0010\u0001*\u00020\u0002*\u0008\u0008\u0001\u0010\u0003*\u00020\u00042\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u0002H\u00030\u0005B\u0011\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00018\u0000\u00a2\u0006\u0002\u0010\u0007J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0002H\u0016J\u0018\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0010\u001a\u00020\u0002H\u0016J\u001e\u0010\u0013\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u00122\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0015H\u0016J\u0016\u0010\u0013\u001a\u00020\u000f2\u000c\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0015H\u0016J\u0016\u0010\u0016\u001a\u00020\u00122\u000c\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0018H\u0004J\u001f\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00028\u00012\u0008\u0010\t\u001a\u0004\u0018\u00018\u0000H$\u00a2\u0006\u0002\u0010\u001bJ-\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00028\u00012\u0008\u0010\t\u001a\u0004\u0018\u00018\u00002\u000c\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0018H\u0016\u00a2\u0006\u0002\u0010\u001dJ'\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00028\u00012\u0006\u0010\u0011\u001a\u00020\u00122\u0008\u0010\t\u001a\u0004\u0018\u00010\u0002H\u0004\u00a2\u0006\u0002\u0010\u001eJ5\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u001a\u001a\u00028\u00012\u0006\u0010\u0011\u001a\u00020\u00122\u0008\u0010\t\u001a\u0004\u0018\u00010\u00022\u000c\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0018H\u0004\u00a2\u0006\u0002\u0010\u001fJ\u0010\u0010 \u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0002H\u0016J\u0010\u0010!\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0012H\u0016J\u0010\u0010\"\u001a\u00020\u000f2\u0006\u0010#\u001a\u00020$H\u0016J\u0019\u0010%\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0010\u001a\u00020\u0002H\u0096\u0002J\u001f\u0010\u000c\u001a\u00020\u000f2\u0008\u0010&\u001a\u0004\u0018\u00018\u00002\u0008\u0010'\u001a\u0004\u0018\u00010\u0002\u00a2\u0006\u0002\u0010(J\u0018\u0010)\u001a\u00020\u000f2\u000e\u0010*\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u0018H\u0016R(\u0010\t\u001a\u0004\u0018\u00018\u00002\u0008\u0010\u0008\u001a\u0004\u0018\u00018\u00008F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\u0007R\u0012\u0010\u0006\u001a\u0004\u0018\u00018\u0000X\u0082\u000e\u00a2\u0006\u0004\n\u0002\u0010\r\u00a8\u0006+"
  }
  d2 = {
    "Lcom/chad/library/adapter4/BaseSingleItemAdapter;",
    "T",
    "",
    "VH",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "Lcom/chad/library/adapter4/BaseQuickAdapter;",
    "mItem",
    "(Ljava/lang/Object;)V",
    "value",
    "item",
    "getItem",
    "()Ljava/lang/Object;",
    "setItem",
    "Ljava/lang/Object;",
    "add",
    "",
    "data",
    "position",
    "",
    "addAll",
    "collection",
    "",
    "getItemCount",
    "items",
    "",
    "onBindViewHolder",
    "holder",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/lang/Object;)V",
    "payloads",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/lang/Object;Ljava/util/List;)V",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V",
    "(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V",
    "remove",
    "removeAt",
    "removeAtRange",
    "range",
    "Lkotlin/ranges/IntRange;",
    "set",
    "t",
    "payload",
    "(Ljava/lang/Object;Ljava/lang/Object;)V",
    "submitList",
    "list",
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

.field private mItem:Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TT;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 3
    const/4 v0, 0
    const/4 v1, 1
    invoke-direct { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseSingleItemAdapter;-><init>(Ljava/lang/Object;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
    const/4 v1, 1
  .line 14
    invoke-direct { p0, v0, v1, v0 }, Lcom/chad/library/adapter4/BaseQuickAdapter;-><init>(Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 13
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->mItem:Ljava/lang/Object;
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 4
    and-int/lit8 p2, p2, 1
    if-eqz p2, :L0
    const/4 p1, 0
  :L0
  .line 13
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/BaseSingleItemAdapter;-><init>(Ljava/lang/Object;)V
    return-void
.end method

.method public add(ILjava/lang/Object;)V
  .registers 3
    const-string p1, "data"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 64
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "Please use setItem()"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public add(Ljava/lang/Object;)V
  .registers 3
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 60
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Please use setItem()"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public addAll(ILjava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/Collection<",
      "+",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string p1, "collection"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 72
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "Please use setItem()"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public addAll(Ljava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "+",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "collection"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 68
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Please use setItem()"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final getItem()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
  .line 49
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->mItem:Ljava/lang/Object;
    return-object v0
.end method

.method protected final getItemCount(Ljava/util/List;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+",
      "Ljava/lang/Object;",
      ">;)I"
    }
  .end annotation
  .registers 3
    const-string v0, "items"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 p1, 1
    return p1
.end method

.method protected final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;I",
      "Ljava/lang/Object;",
      ")V"
    }
  .end annotation
  .registers 4
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 23
    iget-object p2, p0, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->mItem:Ljava/lang/Object;
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/lang/Object;)V
    return-void
.end method

.method protected final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/lang/Object;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;I",
      "Ljava/lang/Object;",
      "Ljava/util/List<",
      "+",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 5
    const-string p2, "holder"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string p2, "payloads"
    invoke-static { p4, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 27
    iget-object p2, p0, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->mItem:Ljava/lang/Object;
    invoke-virtual { p0, p1, p2, p4 }, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/lang/Object;Ljava/util/List;)V
    return-void
.end method

.method protected abstract onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;TT;)V"
    }
  .end annotation
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/lang/Object;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;TT;",
      "Ljava/util/List<",
      "+",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 5
    const-string v0, "holder"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "payloads"
    invoke-static { p3, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 19
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/lang/Object;)V
    return-void
.end method

.method public remove(Ljava/lang/Object;)V
  .registers 3
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 76
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Please use setItem()"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public removeAt(I)V
  .registers 3
  .line 84
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Please use setItem()"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public removeAtRange(Lkotlin/ranges/IntRange;)V
  .registers 3
    const-string v0, "range"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 80
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Please use setItem()"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public set(ILjava/lang/Object;)V
  .registers 3
    const-string p1, "data"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 88
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "Please use setItem()"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final setItem(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 2
  .line 51
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->mItem:Ljava/lang/Object;
    const/4 p1, 0
  .line 52
    invoke-virtual { p0, p1 }, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->notifyItemChanged(I)V
    return-void
.end method

.method public final setItem(Ljava/lang/Object;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;",
      "Ljava/lang/Object;",
      ")V"
    }
  .end annotation
  .registers 3
  .line 41
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->mItem:Ljava/lang/Object;
    const/4 p1, 0
  .line 42
    invoke-virtual { p0, p1, p2 }, Lcom/chad/library/adapter4/BaseSingleItemAdapter;->notifyItemChanged(ILjava/lang/Object;)V
    return-void
.end method

.method public submitList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "+",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 56
    new-instance p1, Ljava/lang/RuntimeException;
    const-string v0, "Please use setItem()"
    invoke-direct { p1, v0 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
