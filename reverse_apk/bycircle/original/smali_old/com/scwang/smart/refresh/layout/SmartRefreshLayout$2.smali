.class Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setStateRefreshing(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.field final synthetic val$notify:Z

.method constructor <init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Z)V
  .registers 3
  .line 1288
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iput-boolean p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->val$notify:Z
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 6
    if-eqz p1, :L0
  .line 1291
    invoke-virtual { p1 }, Landroid/animation/Animator;->getDuration()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long p1, v0, v2
    if-nez p1, :L0
    return-void
  :L0
  .line 1294
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastOpenTime:J
  .line 1295
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  .line 1296
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshListener:Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;
    if-eqz p1, :L1
  .line 1297
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->val$notify:Z
    if-eqz p1, :L2
  .line 1298
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshListener:Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-interface { p1, v0 }, Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;->onRefresh(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
    goto :L2
  :L1
  .line 1300
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    if-nez p1, :L2
  .line 1301
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/16 v0, 3000
    invoke-virtual { p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  :L2
  .line 1303
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/high16 v0, 16672
    if-eqz p1, :L5
  .line 1304
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    cmpg-float p1, p1, v0
    if-gez p1, :L3
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    int-to-float p1, p1
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    mul-float/2addr p1, v1
    goto :L4
  :L3
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
  :L4
    float-to-int p1, p1
  .line 1305
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v3, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    invoke-interface { v1, v2, v3, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onStartAnimator(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;II)V
  :L5
  .line 1307
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    if-eqz p1, :L9
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    instance-of p1, p1, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    if-eqz p1, :L9
  .line 1308
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->val$notify:Z
    if-eqz p1, :L6
  .line 1309
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-interface { p1, v1 }, Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;->onRefresh(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  :L6
  .line 1311
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    cmpg-float p1, p1, v0
    if-gez p1, :L7
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    int-to-float p1, p1
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    mul-float/2addr p1, v0
    goto :L8
  :L7
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
  :L8
    float-to-int p1, p1
  .line 1312
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    check-cast v1, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    invoke-interface { v0, v1, v2, p1 }, Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;->onHeaderStartAnimator(Lcom/scwang/smart/refresh/layout/api/RefreshHeader;II)V
  :L9
    return-void
.end method
