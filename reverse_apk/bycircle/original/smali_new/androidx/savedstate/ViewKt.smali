.class public final Landroidx/savedstate/ViewKt;
.super Ljava/lang/Object;
.source "View.android.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u0012\u0010\u0000\u001a\u0004\u0018\u00010\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0007\u00a8\u0006\u0004"
  }
  d2 = {
    "findViewTreeSavedStateRegistryOwner",
    "Landroidx/savedstate/SavedStateRegistryOwner;",
    "view",
    "Landroid/view/View;",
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

.method public final static synthetic findViewTreeSavedStateRegistryOwner(Landroid/view/View;)Landroidx/savedstate/SavedStateRegistryOwner;
  .annotation runtime Lkotlin/Deprecated;
    level = .enum Lkotlin/DeprecationLevel;->HIDDEN:Lkotlin/DeprecationLevel;
    message = "Replaced by View.findViewTreeSavedStateRegistryOwner() from savedstate module"
    replaceWith = .subannotation Lkotlin/ReplaceWith;
      expression = "findViewTreeSavedStateRegistryOwner()"
      imports = {
        "androidx.savedstate.findViewTreeSavedStateRegistryOwner"
      }
    .end subannotation
  .end annotation
  .registers 2
    const-string/jumbo v0, "view"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 36
    invoke-static { p0 }, Landroidx/savedstate/ViewTreeSavedStateRegistryOwner;->get(Landroid/view/View;)Landroidx/savedstate/SavedStateRegistryOwner;
    move-result-object p0
    return-object p0
.end method
