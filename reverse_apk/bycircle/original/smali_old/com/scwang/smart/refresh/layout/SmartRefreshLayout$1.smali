.class Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setStateLoading(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.field final synthetic val$notify:Z

.method constructor <init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Z)V
  .registers 3
  .line 1252
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$1;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iput-boolean p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$1;->val$notify:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 6
    if-eqz p1, :L0
  .line 1255
    invoke-virtual { p1 }, Landroid/animation/Animator;->getDuration()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long p1, v0, v2
    if-nez p1, :L0
    return-void
  :L0
  .line 1258
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$1;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$1;->val$notify:Z
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setStateDirectLoading(Z)V
    return-void
.end method
