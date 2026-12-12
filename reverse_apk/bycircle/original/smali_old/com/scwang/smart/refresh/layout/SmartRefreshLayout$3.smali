.class Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animSpinner(IILandroid/view/animation/Interpolator;I)Landroid/animation/ValueAnimator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.method constructor <init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;)V
  .registers 2
  .line 1540
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 6
    if-eqz p1, :L0
  .line 1543
    invoke-virtual { p1 }, Landroid/animation/Animator;->getDuration()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long p1, v0, v2
    if-nez p1, :L0
    return-void
  :L0
  .line 1551
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v0, 0
    iput-object v0, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
  .line 1552
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-nez p1, :L1
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq p1, v0, :L1
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean p1, p1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isOpening:Z
    if-nez p1, :L1
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean p1, p1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isDragging:Z
    if-nez p1, :L1
  .line 1553
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
    goto :L2
  :L1
  .line 1554
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq p1, v0, :L2
  .line 1560
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setViceState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  :L2
    return-void
.end method
