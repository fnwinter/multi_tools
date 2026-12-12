.class public Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4
  name = "BounceRunnable"
.end annotation

.field mFrame:I

.field mFrameDelay:I

.field mLastTime:J

.field mOffset:F

.field mSmoothDistance:I

.field mVelocity:F

.field final synthetic this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.method constructor <init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;FI)V
  .registers 7
  .line 1473
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 1467
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mFrame:I
    const/16 v0, 10
  .line 1468
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mFrameDelay:I
    const/4 v0, 0
  .line 1471
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mOffset:F
  .line 1474
    iput p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mVelocity:F
  .line 1475
    iput p3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mSmoothDistance:I
  .line 1476
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v1
    iput-wide v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mLastTime:J
  .line 1477
    iget-object p3, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mFrameDelay:I
    int-to-long v1, v1
    invoke-virtual { p3, p0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    cmpl-float p2, p2, v0
    if-lez p2, :L0
  .line 1479
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object p2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { p1, p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto :L1
  :L0
  .line 1481
    iget-object p1, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object p2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { p1, p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L1
    return-void
.end method

.method public run()V
  .registers 7
  .line 1486
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
    if-ne v0, p0, :L6
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFinishing:Z
    if-nez v0, :L6
  .line 1487
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mSmoothDistance:I
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    if-lt v0, v1, :L1
  .line 1488
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mSmoothDistance:I
    if-eqz v0, :L0
  .line 1489
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mVelocity:F
    float-to-double v0, v0
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mFrame:I
    add-int/lit8 v2, v2, 1
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mFrame:I
    mul-int/lit8 v2, v2, 2
    int-to-double v2, v2
    const-wide v4, 4601778099032424448L
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    mul-double/2addr v0, v2
    double-to-float v0, v0
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mVelocity:F
    goto :L2
  :L0
  .line 1491
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mVelocity:F
    float-to-double v0, v0
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mFrame:I
    add-int/lit8 v2, v2, 1
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mFrame:I
    mul-int/lit8 v2, v2, 2
    int-to-double v2, v2
    const-wide v4, 4605831339126554624L
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    mul-double/2addr v0, v2
    double-to-float v0, v0
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mVelocity:F
    goto :L2
  :L1
  .line 1494
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mVelocity:F
    float-to-double v0, v0
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mFrame:I
    add-int/lit8 v2, v2, 1
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mFrame:I
    mul-int/lit8 v2, v2, 2
    int-to-double v2, v2
    const-wide v4, 4606732058729906176L
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    mul-double/2addr v0, v2
    double-to-float v0, v0
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mVelocity:F
  :L2
  .line 1496
    invoke-static { }, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J
    move-result-wide v0
  .line 1497
    iget-wide v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mLastTime:J
    sub-long v2, v0, v2
    long-to-float v2, v2
    const/high16 v3, 16256
    mul-float/2addr v2, v3
    const/high16 v4, 17530
    div-float/2addr v2, v4
  .line 1498
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mVelocity:F
    mul-float/2addr v4, v2
  .line 1499
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    cmpl-float v2, v2, v3
    if-ltz v2, :L3
  .line 1500
    iput-wide v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mLastTime:J
  .line 1501
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mOffset:F
    add-float/2addr v0, v4
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mOffset:F
  .line 1502
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { v1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->moveSpinnerInfinitely(F)V
  .line 1503
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mFrameDelay:I
    int-to-long v1, v1
    invoke-virtual { v0, p0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L6
  :L3
  .line 1505
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isDragging:Z
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    if-eqz v0, :L4
  .line 1506
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto :L5
  :L4
  .line 1507
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isDragging:Z
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFooter:Z
    if-eqz v0, :L5
  .line 1508
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L5
  .line 1510
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v1, 0
    iput-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
  .line 1511
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mSmoothDistance:I
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    if-lt v0, v1, :L6
  .line 1512
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v0, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mSmoothDistance:I
    sub-int/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    invoke-static { v0 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->px2dp(I)F
    move-result v0
    float-to-int v0, v0
    const/16 v1, 30
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    const/16 v1, 100
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    mul-int/lit8 v0, v0, 10
  .line 1513
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;->mSmoothDistance:I
    const/4 v3, 0
    iget-object v4, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundInterpolator:Landroid/view/animation/Interpolator;
    invoke-virtual { v1, v2, v3, v4, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animSpinner(IILandroid/view/animation/Interpolator;I)Landroid/animation/ValueAnimator;
  :L6
    return-void
.end method
