.class Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->moveSpinnerInfinitely(F)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.method constructor <init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;)V
  .registers 2
  .line 1743
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 1746
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLoadMoreListener:Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;
    if-eqz v0, :L0
  .line 1747
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLoadMoreListener:Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;->onLoadMore(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
    goto :L1
  :L0
  .line 1748
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    if-nez v0, :L1
  .line 1749
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/16 v1, 2000
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMore(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  :L1
  .line 1751
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    if-eqz v0, :L2
  .line 1753
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;->onLoadMore(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  :L2
    return-void
.end method
