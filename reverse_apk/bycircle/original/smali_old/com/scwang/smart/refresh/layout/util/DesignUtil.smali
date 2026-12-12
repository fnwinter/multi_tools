.class public Lcom/scwang/smart/refresh/layout/util/DesignUtil;
.super Ljava/lang/Object;
.source "DesignUtil.java"

.method public constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static checkCoordinatorLayout(Landroid/view/View;Lcom/scwang/smart/refresh/layout/api/RefreshKernel;Lcom/scwang/smart/refresh/layout/listener/CoordinatorLayoutListener;)V
  .catchall { :L0 .. :L2 } :L3
  .registers 5
  :L0
  .line 19
    instance-of v0, p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
    if-eqz v0, :L4
  .line 20
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    const/4 v0, 0
    invoke-interface { p1, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshLayout;->setEnableNestedScroll(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 21
    check-cast p0, Landroid/view/ViewGroup;
  .line 22
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result p1
    add-int/lit8 p1, p1, -1
  :L1
    if-ltz p1, :L4
  .line 23
    invoke-virtual { p0, p1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 24
    instance-of v1, v0, Lcom/google/android/material/appbar/AppBarLayout;
    if-eqz v1, :L2
  .line 25
    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;
    new-instance v1, Lcom/scwang/smart/refresh/layout/util/DesignUtil$1;
    invoke-direct { v1, p2 }, Lcom/scwang/smart/refresh/layout/util/DesignUtil$1;-><init>(Lcom/scwang/smart/refresh/layout/listener/CoordinatorLayoutListener;)V
    invoke-virtual { v0, v1 }, Lcom/google/android/material/appbar/AppBarLayout;->addOnOffsetChangedListener(Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;)V
  :L2
    add-int/lit8 p1, p1, -1
    goto :L1
  :L3
    move-exception p0
  .line 37
    invoke-virtual { p0 }, Ljava/lang/Throwable;->printStackTrace()V
  :L4
    return-void
.end method
