.class public final Lcom/chad/library/adapter4/util/AdapterUtilsKt;
.super Ljava/lang/Object;
.source "AdapterUtils.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002\u001a\u0014\u0010\u0003\u001a\u00020\u0004*\u00020\u00052\u0008\u0008\u0001\u0010\u0006\u001a\u00020\u0007\u00a8\u0006\u0008"
  }
  d2 = {
    "asStaggeredGridFullSpan",
    "",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    "getItemView",
    "Landroid/view/View;",
    "Landroid/view/ViewGroup;",
    "layoutResId",
    "",
    "com.github.CymChad.brvah"
  }
  k = 2
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.method public final static asStaggeredGridFullSpan(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 2
    const-string v0, "<this>"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 26
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p0
  .line 27
    instance-of v0, p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    if-eqz v0, :L0
  .line 28
    check-cast p0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;
    const/4 v0, 1
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->setFullSpan(Z)V
  :L0
    return-void
.end method

.method public final static getItemView(Landroid/view/ViewGroup;I)Landroid/view/View;
  .registers 4
    const-string v0, "<this>"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 18
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, p1, p0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    const-string p1, "inflate(...)"
    invoke-static { p0, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p0
.end method
