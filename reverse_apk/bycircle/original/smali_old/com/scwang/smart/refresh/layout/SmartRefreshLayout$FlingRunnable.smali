.class public Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4
  name = "FlingRunnable"
.end annotation

.field mDamping:F

.field mFrame:I

.field mFrameDelay:I

.field mLastTime:J

.field mOffset:I

.field mStartTime:J

.field mVelocity:F

.field final synthetic this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.method constructor <init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;F)V
  .registers 5
  .line 1403
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 1396
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mFrame:I
    const/16 v0, 10
  .line 1397
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mFrameDelay:I
    const v0, 1065017672
  .line 1399
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mDamping:F
    const-wide/16 v0, 0
  .line 1400
    iput-wide v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mStartTime:J
  .line 1401
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mLastTime:J
  .line 1404
    iput p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mVelocity:F
  .line 1405
    iget p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mOffset:I
    return-void
.end method

.method public run()V
  .registers 12
  .line 1440
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
    if-ne v0, p0, :L2
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFinishing:Z
    if-nez v0, :L2
  .line 1442
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
  .line 1443
    iget-wide v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mLastTime:J
    sub-long v2, v0, v2
  .line 1444
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mVelocity:F
    float-to-double v4, v4
    iget v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mDamping:F
    float-to-double v6, v6
    iget-wide v8, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mStartTime:J
    sub-long v8, v0, v8
    long-to-float v8, v8
    iget v9, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mFrameDelay:I
    int-to-float v9, v9
    const/high16 v10, 17530
    div-float v9, v10, v9
    div-float/2addr v8, v9
    float-to-double v8, v8
    invoke-static { v6, v7, v8, v9 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v6
    mul-double/2addr v4, v6
    double-to-float v4, v4
    iput v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mVelocity:F
    long-to-float v2, v2
    const/high16 v3, 16256
    mul-float/2addr v2, v3
    div-float/2addr v2, v10
    mul-float/2addr v4, v2
  .line 1446
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    cmpl-float v2, v2, v3
    const/4 v3, 0
    if-lez v2, :L1
  .line 1447
    iput-wide v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mLastTime:J
  .line 1448
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mOffset:I
    int-to-float v0, v0
    add-float/2addr v0, v4
    float-to-int v0, v0
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mOffset:I
  .line 1449
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mOffset:I
    mul-int/2addr v0, v1
    const/4 v1, 1
    if-lez v0, :L0
  .line 1450
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mOffset:I
    invoke-interface { v0, v2, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  .line 1451
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mFrameDelay:I
    int-to-long v1, v1
    invoke-virtual { v0, p0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L2
  :L0
  .line 1453
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iput-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
  .line 1454
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    const/4 v2, 0
    invoke-interface { v0, v2, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  .line 1455
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getScrollableView()Landroid/view/View;
    move-result-object v0
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mVelocity:F
    neg-float v1, v1
    float-to-int v1, v1
    invoke-static { v0, v1 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->fling(Landroid/view/View;I)V
  .line 1456
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    if-eqz v0, :L2
    const/4 v0, 0
    cmpl-float v0, v4, v0
    if-lez v0, :L2
  .line 1457
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iput-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    goto :L2
  :L1
  .line 1461
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iput-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
  :L2
    return-void
.end method

.method public start()Ljava/lang/Runnable;
  .registers 12
  .line 1409
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFinishing:Z
    const/4 v1, 0
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 1412
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isOpening:Z
    if-nez v0, :L1
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreDataEffective:Z
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { v0, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v0
    if-eqz v0, :L4
  :L1
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v0, v2, :L2
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreDataEffective:Z
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 1413
    invoke-virtual { v0, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v0
    if-eqz v0, :L3
  :L2
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    neg-int v2, v2
    if-lt v0, v2, :L4
  :L3
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v2, :L9
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    if-le v0, v2, :L9
  :L4
  .line 1416
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
  .line 1417
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
  .line 1418
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mVelocity:F
    const/4 v4, 0
  :L5
    mul-int v5, v2, v0
    if-lez v5, :L9
    float-to-double v5, v3
  .line 1420
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mDamping:F
    float-to-double v7, v3
    add-int/lit8 v4, v4, 1
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mFrameDelay:I
    mul-int/2addr v3, v4
    int-to-float v3, v3
    const/high16 v9, 16672
    div-float/2addr v3, v9
    float-to-double v9, v3
    invoke-static { v7, v8, v9, v10 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v7
    mul-double/2addr v5, v7
    double-to-float v3, v5
  .line 1421
    iget v5, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mFrameDelay:I
    int-to-float v5, v5
    const/high16 v6, 16256
    mul-float/2addr v5, v6
    const/high16 v7, 17530
    div-float/2addr v5, v7
    mul-float/2addr v5, v3
  .line 1422
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v7
    cmpg-float v6, v7, v6
    if-gez v6, :L8
  .line 1423
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isOpening:Z
    if-eqz v2, :L7
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v2, v3, :L6
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    if-gt v0, v2, :L7
  :L6
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v2, v3, :L9
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    neg-int v2, v2
    if-ge v0, v2, :L9
  :L7
    return-object v1
  :L8
    int-to-float v0, v0
    add-float/2addr v0, v5
    float-to-int v0, v0
    goto :L5
  :L9
  .line 1433
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mStartTime:J
  .line 1434
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->mFrameDelay:I
    int-to-long v1, v1
    invoke-virtual { v0, p0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-object p0
.end method
