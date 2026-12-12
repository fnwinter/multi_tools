.class Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;

.method constructor <init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;)V
  .registers 2
  .line 3354
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 6
    if-eqz p1, :L0
  .line 3357
    invoke-virtual { p1 }, Landroid/animation/Animator;->getDuration()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long p1, v0, v2
    if-nez p1, :L0
    return-void
  :L0
  .line 3360
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v0, 0
    iput-object v0, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
  .line 3361
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz p1, :L2
  .line 3362
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq p1, v0, :L1
  .line 3363
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { p1, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L1
  .line 3365
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;->val$animationOnly:Z
    xor-int/lit8 v0, v0, 1
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setStateRefreshing(Z)V
    goto :L3
  :L2
  .line 3370
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { p1, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L3
    return-void
.end method
