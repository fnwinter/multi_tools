.class Lcom/scwang/smart/refresh/layout/util/DesignUtil$1;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;
.source "DesignUtil.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/layout/util/DesignUtil;->checkCoordinatorLayout(Landroid/view/View;Lcom/scwang/smart/refresh/layout/api/RefreshKernel;Lcom/scwang/smart/refresh/layout/listener/CoordinatorLayoutListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$listener:Lcom/scwang/smart/refresh/layout/listener/CoordinatorLayoutListener;

.method constructor <init>(Lcom/scwang/smart/refresh/layout/listener/CoordinatorLayoutListener;)V
  .registers 2
  .line 25
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/util/DesignUtil$1;->val$listener:Lcom/scwang/smart/refresh/layout/listener/CoordinatorLayoutListener;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onOffsetChanged(Lcom/google/android/material/appbar/AppBarLayout;I)V
  .registers 7
  .line 28
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/util/DesignUtil$1;->val$listener:Lcom/scwang/smart/refresh/layout/listener/CoordinatorLayoutListener;
    const/4 v1, 1
    const/4 v2, 0
    if-ltz p2, :L0
    move v3, v1
    goto :L1
  :L0
    move v3, v2
  :L1
  .line 30
    invoke-virtual { p1 }, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I
    move-result p1
    add-int/2addr p1, p2
    if-gtz p1, :L2
    goto :L3
  :L2
    move v1, v2
  :L3
  .line 28
    invoke-interface { v0, v3, v1 }, Lcom/scwang/smart/refresh/layout/listener/CoordinatorLayoutListener;->onCoordinatorUpdate(ZZ)V
    return-void
.end method
