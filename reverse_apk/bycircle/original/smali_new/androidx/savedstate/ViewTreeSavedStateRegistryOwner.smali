.class public final Landroidx/savedstate/ViewTreeSavedStateRegistryOwner;
.super Ljava/lang/Object;
.source "ViewTreeSavedStateRegistryOwner.android.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u001a\u001b\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0008\u0010\u0003\u001a\u0004\u0018\u00010\u0004H\u0007\u00a2\u0006\u0002\u0008\u0005\u001a\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0004*\u00020\u0002H\u0007\u00a2\u0006\u0002\u0008\u0007\u00a8\u0006\u0008"
  }
  d2 = {
    "setViewTreeSavedStateRegistryOwner",
    "",
    "Landroid/view/View;",
    "owner",
    "Landroidx/savedstate/SavedStateRegistryOwner;",
    "set",
    "findViewTreeSavedStateRegistryOwner",
    "get",
    "savedstate_release"
  }
  k = 2
  mv = {
    2,
    0,
    0
  }
  xi = 48
.end annotation

.method public final static get(Landroid/view/View;)Landroidx/savedstate/SavedStateRegistryOwner;
  .registers 4
    const-string v0, "<this>"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  :L0
    const/4 v0, 0
    if-eqz p0, :L5
  .line 57
    sget v1, Landroidx/savedstate/R$id;->view_tree_saved_state_registry_owner:I
    invoke-virtual { p0, v1 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v1
    instance-of v2, v1, Landroidx/savedstate/SavedStateRegistryOwner;
    if-eqz v2, :L1
    check-cast v1, Landroidx/savedstate/SavedStateRegistryOwner;
    goto :L2
  :L1
    move-object v1, v0
  :L2
    if-eqz v1, :L3
    return-object v1
  :L3
  .line 62
    invoke-static { p0 }, Landroidx/core/viewtree/ViewTree;->getParentOrViewTreeDisjointParent(Landroid/view/View;)Landroid/view/ViewParent;
    move-result-object p0
    instance-of v1, p0, Landroid/view/View;
    if-eqz v1, :L4
    check-cast p0, Landroid/view/View;
    goto :L0
  :L4
    move-object p0, v0
    goto :L0
  :L5
    return-object v0
.end method

.method public final static set(Landroid/view/View;Landroidx/savedstate/SavedStateRegistryOwner;)V
  .registers 3
    const-string v0, "<this>"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 39
    sget v0, Landroidx/savedstate/R$id;->view_tree_saved_state_registry_owner:I
    invoke-virtual { p0, v0, p1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    return-void
.end method
