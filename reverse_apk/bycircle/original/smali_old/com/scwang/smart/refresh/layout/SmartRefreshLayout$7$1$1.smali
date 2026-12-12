.class Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;

.method constructor <init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;)V
  .registers 2
  .line 3175
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1$1;->this$2:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 6
    if-eqz p1, :L0
  .line 3178
    invoke-virtual { p1 }, Landroid/animation/Animator;->getDuration()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long p1, v0, v2
    if-nez p1, :L0
    return-void
  :L0
  .line 3181
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1$1;->this$2:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v0, 0
    iput-boolean v0, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
  .line 3182
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1$1;->this$2:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
    iget-boolean p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->val$noMoreData:Z
    if-eqz p1, :L1
  .line 3183
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1$1;->this$2:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setNoMoreData(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  :L1
  .line 3185
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1$1;->this$2:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne p1, v0, :L2
  .line 3186
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1$1;->this$2:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;->this$1:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  :L2
    return-void
.end method
