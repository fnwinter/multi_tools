.class public abstract Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;
.super Ljava/lang/Object;
.implements Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;
.source "BaseMultiItemAdapter.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/chad/library/adapter4/BaseMultiItemAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "OnMultiItem"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    "V:",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener<",
    "TT;TV;>;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008&\u0018\u0000*\u0008\u0008\u0001\u0010\u0001*\u00020\u0002*\u0008\u0008\u0002\u0010\u0003*\u00020\u00042\u000e\u0012\u0004\u0012\u0002H\u0001\u0012\u0004\u0012\u0002H\u00030\u0005B\u0005\u00a2\u0006\u0002\u0010\u0006R\u0019\u0010\u0007\u001a\n\u0012\u0004\u0012\u00028\u0001\u0018\u00010\u00088F\u00a2\u0006\u0006\u001a\u0004\u0008\t\u0010\nR\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u000c8F\u00a2\u0006\u0006\u001a\u0004\u0008\r\u0010\u000eR(\u0010\u000f\u001a\u0010\u0012\n\u0012\u0008\u0012\u0004\u0012\u00028\u00010\u0008\u0018\u00010\u0010X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\"\u0004\u0008\u0013\u0010\u0014\u00a8\u0006\u0015"
  }
  d2 = {
    "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;",
    "T",
    "",
    "V",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItemAdapterListener;",
    "()V",
    "adapter",
    "Lcom/chad/library/adapter4/BaseMultiItemAdapter;",
    "getAdapter",
    "()Lcom/chad/library/adapter4/BaseMultiItemAdapter;",
    "context",
    "Landroid/content/Context;",
    "getContext",
    "()Landroid/content/Context;",
    "weakA",
    "Ljava/lang/ref/WeakReference;",
    "getWeakA$com_github_CymChad_brvah",
    "()Ljava/lang/ref/WeakReference;",
    "setWeakA$com_github_CymChad_brvah",
    "(Ljava/lang/ref/WeakReference;)V",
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

.field private weakA:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter<",
      "TT;>;>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
  .line 144
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getAdapter()Lcom/chad/library/adapter4/BaseMultiItemAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 149
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;->weakA:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chad/library/adapter4/BaseMultiItemAdapter;
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method public final getContext()Landroid/content/Context;
  .registers 2
  .line 152
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;->weakA:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chad/library/adapter4/BaseMultiItemAdapter;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/chad/library/adapter4/BaseMultiItemAdapter;->getContext()Landroid/content/Context;
    move-result-object v0
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method public final getWeakA$com_github_CymChad_brvah()Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/ref/WeakReference<",
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter<",
      "TT;>;>;"
    }
  .end annotation
  .registers 2
  .line 146
    iget-object v0, p0, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;->weakA:Ljava/lang/ref/WeakReference;
    return-object v0
.end method

.method public final setWeakA$com_github_CymChad_brvah(Ljava/lang/ref/WeakReference;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/ref/WeakReference<",
      "Lcom/chad/library/adapter4/BaseMultiItemAdapter<",
      "TT;>;>;)V"
    }
  .end annotation
  .registers 2
  .line 146
    iput-object p1, p0, Lcom/chad/library/adapter4/BaseMultiItemAdapter$OnMultiItem;->weakA:Ljava/lang/ref/WeakReference;
    return-void
.end method
