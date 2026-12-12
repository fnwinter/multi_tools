.class Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;

.method constructor <init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;)V
  .registers 2
  .line 3462
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 6
    if-eqz p1, :L0
  .line 3465
    invoke-virtual { p1 }, Landroid/animation/Animator;->getDuration()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long p1, v0, v2
    if-nez p1, :L0
    return-void
  :L0
  .line 3468
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v0, 0
    iput-object v0, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
  .line 3469
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz p1, :L2
  .line 3470
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq p1, v0, :L1
  .line 3471
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { p1, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L1
  .line 3473
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;->val$animationOnly:Z
    xor-int/lit8 v0, v0, 1
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setStateLoading(Z)V
    goto :L3
  :L2
  .line 3478
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9$2;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { p1, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L3
    return-void
.end method
