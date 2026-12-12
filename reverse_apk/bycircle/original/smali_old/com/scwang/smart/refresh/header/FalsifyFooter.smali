.class public Lcom/scwang/smart/refresh/header/FalsifyFooter;
.super Lcom/scwang/smart/refresh/header/falsify/FalsifyAbstract;
.implements Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
.source "FalsifyFooter.java"

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 22
    invoke-direct { p0, p1, v0 }, Lcom/scwang/smart/refresh/header/FalsifyFooter;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 26
    invoke-direct { p0, p1, p2, v0 }, Lcom/scwang/smart/refresh/header/falsify/FalsifyAbstract;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public onInitialized(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
  .registers 4
  .line 33
    iput-object p1, p0, Lcom/scwang/smart/refresh/header/FalsifyFooter;->mRefreshKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  .line 34
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->getRefreshLayout()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    const/4 p2, 0
    invoke-interface { p1, p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshLayout;->setEnableAutoLoadMore(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method public onReleased(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;II)V
  .registers 4
  .line 39
    iget-object p2, p0, Lcom/scwang/smart/refresh/header/FalsifyFooter;->mRefreshKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    if-eqz p2, :L0
  .line 46
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshLayout;->closeHeaderOrFooter()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  :L0
    return-void
.end method
