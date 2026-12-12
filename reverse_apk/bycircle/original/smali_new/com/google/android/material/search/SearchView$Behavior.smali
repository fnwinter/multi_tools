.class public Lcom/google/android/material/search/SearchView$Behavior;
.super Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
.source "SearchView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/search/SearchView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Behavior"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<",
    "Lcom/google/android/material/search/SearchView;",
    ">;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 1040
    invoke-direct { p0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 1043
    invoke-direct { p0, p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public bridge synthetic onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null
    }
  .end annotation
  .registers 4
  .line 1038
    check-cast p2, Lcom/google/android/material/search/SearchView;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/google/android/material/search/SearchView$Behavior;->onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/search/SearchView;Landroid/view/View;)Z
    move-result p1
    return p1
.end method

.method public onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/search/SearchView;Landroid/view/View;)Z
  .registers 4
  .line 1049
    invoke-virtual { p2 }, Lcom/google/android/material/search/SearchView;->isSetupWithSearchBar()Z
    move-result p1
    if-nez p1, :L0
    instance-of p1, p3, Lcom/google/android/material/search/SearchBar;
    if-eqz p1, :L0
  .line 1050
    check-cast p3, Lcom/google/android/material/search/SearchBar;
    invoke-virtual { p2, p3 }, Lcom/google/android/material/search/SearchView;->setupWithSearchBar(Lcom/google/android/material/search/SearchBar;)V
  :L0
    const/4 p1, 0
    return p1
.end method
