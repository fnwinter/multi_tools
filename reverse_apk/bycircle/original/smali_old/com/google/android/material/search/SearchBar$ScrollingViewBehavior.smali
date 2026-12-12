.class public Lcom/google/android/material/search/SearchBar$ScrollingViewBehavior;
.super Lcom/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior;
.source "SearchBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/search/SearchBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "ScrollingViewBehavior"
.end annotation

.field private initialized:Z

.method public constructor <init>()V
  .registers 2
  .line 1035
    invoke-direct { p0 }, Lcom/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior;-><init>()V
    const/4 v0, 0
  .line 1033
    iput-boolean v0, p0, Lcom/google/android/material/search/SearchBar$ScrollingViewBehavior;->initialized:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 1038
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 0
  .line 1033
    iput-boolean p1, p0, Lcom/google/android/material/search/SearchBar$ScrollingViewBehavior;->initialized:Z
    return-void
.end method

.method private setAppBarLayoutTransparent(Lcom/google/android/material/appbar/AppBarLayout;)V
  .registers 3
    const/4 v0, 0
  .line 1054
    invoke-virtual { p1, v0 }, Lcom/google/android/material/appbar/AppBarLayout;->setBackgroundColor(I)V
    const/4 v0, 0
  .line 1062
    invoke-virtual { p1, v0 }, Lcom/google/android/material/appbar/AppBarLayout;->setTargetElevation(F)V
    return-void
.end method

.method public onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
  .registers 4
  .line 1044
    invoke-super { p0, p1, p2, p3 }, Lcom/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior;->onDependentViewChanged(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;)Z
    move-result p1
  .line 1045
    iget-boolean p2, p0, Lcom/google/android/material/search/SearchBar$ScrollingViewBehavior;->initialized:Z
    if-nez p2, :L0
    instance-of p2, p3, Lcom/google/android/material/appbar/AppBarLayout;
    if-eqz p2, :L0
    const/4 p2, 1
  .line 1046
    iput-boolean p2, p0, Lcom/google/android/material/search/SearchBar$ScrollingViewBehavior;->initialized:Z
  .line 1047
    check-cast p3, Lcom/google/android/material/appbar/AppBarLayout;
  .line 1048
    invoke-direct { p0, p3 }, Lcom/google/android/material/search/SearchBar$ScrollingViewBehavior;->setAppBarLayoutTransparent(Lcom/google/android/material/appbar/AppBarLayout;)V
  :L0
    return p1
.end method

.method protected shouldHeaderOverlapScrollingChild()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
