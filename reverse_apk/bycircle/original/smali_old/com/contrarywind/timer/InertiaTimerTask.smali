.class public final Lcom/contrarywind/timer/InertiaTimerTask;
.super Ljava/util/TimerTask;
.source "InertiaTimerTask.java"

.field private mCurrentVelocityY:F

.field private final mFirstVelocityY:F

.field private final mWheelView:Lcom/contrarywind/view/WheelView;

.method public constructor <init>(Lcom/contrarywind/view/WheelView;F)V
  .registers 3
  .line 24
    invoke-direct { p0 }, Ljava/util/TimerTask;-><init>()V
  .line 25
    iput-object p1, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
  .line 26
    iput p2, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mFirstVelocityY:F
    const/high16 p1, 20224
  .line 27
    iput p1, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
    return-void
.end method

.method public final run()V
  .registers 13
  .line 34
    iget v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
    const/high16 v1, 20224
    cmpl-float v0, v0, v1
    const/4 v1, 0
    if-nez v0, :L3
  .line 35
    iget v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mFirstVelocityY:F
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    const/high16 v2, 17658
    cmpl-float v0, v0, v2
    if-lez v0, :L2
  .line 36
    iget v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mFirstVelocityY:F
    cmpl-float v0, v0, v1
    if-lez v0, :L0
    goto :L1
  :L0
    const/high16 v2, -15110
  :L1
    iput v2, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
    goto :L3
  :L2
  .line 38
    iget v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mFirstVelocityY:F
    iput v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
  :L3
  .line 43
    iget v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpl-float v0, v0, v1
    const/high16 v2, 16800
    if-ltz v0, :L4
    iget v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpg-float v0, v0, v2
    if-gtz v0, :L4
  .line 44
    iget-object v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0 }, Lcom/contrarywind/view/WheelView;->cancelFuture()V
  .line 45
    iget-object v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0 }, Lcom/contrarywind/view/WheelView;->getHandler()Landroid/os/Handler;
    move-result-object v0
    const/16 v1, 2000
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->sendEmptyMessage(I)Z
    return-void
  :L4
  .line 49
    iget v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
    const/high16 v3, 17096
    div-float/2addr v0, v3
    float-to-int v0, v0
  .line 50
    iget-object v3, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v3 }, Lcom/contrarywind/view/WheelView;->getTotalScrollY()F
    move-result v4
    int-to-float v0, v0
    sub-float/2addr v4, v0
    invoke-virtual { v3, v4 }, Lcom/contrarywind/view/WheelView;->setTotalScrollY(F)V
  .line 51
    iget-object v3, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v3 }, Lcom/contrarywind/view/WheelView;->isLoop()Z
    move-result v3
    if-nez v3, :L8
  .line 52
    iget-object v3, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v3 }, Lcom/contrarywind/view/WheelView;->getItemHeight()F
    move-result v3
  .line 53
    iget-object v4, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v4 }, Lcom/contrarywind/view/WheelView;->getInitPosition()I
    move-result v4
    neg-int v4, v4
    int-to-float v4, v4
    mul-float/2addr v4, v3
  .line 54
    iget-object v5, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v5 }, Lcom/contrarywind/view/WheelView;->getItemsCount()I
    move-result v5
    add-int/lit8 v5, v5, -1
    iget-object v6, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v6 }, Lcom/contrarywind/view/WheelView;->getInitPosition()I
    move-result v6
    sub-int/2addr v5, v6
    int-to-float v5, v5
    mul-float/2addr v5, v3
  .line 55
    iget-object v6, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v6 }, Lcom/contrarywind/view/WheelView;->getTotalScrollY()F
    move-result v6
    float-to-double v6, v6
    float-to-double v8, v3
    const-wide/high16 v10, 16336
    mul-double/2addr v8, v10
    sub-double/2addr v6, v8
    float-to-double v10, v4
    cmpg-double v3, v6, v10
    if-gez v3, :L5
  .line 56
    iget-object v3, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v3 }, Lcom/contrarywind/view/WheelView;->getTotalScrollY()F
    move-result v3
    add-float v4, v3, v0
    goto :L6
  :L5
  .line 57
    iget-object v3, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v3 }, Lcom/contrarywind/view/WheelView;->getTotalScrollY()F
    move-result v3
    float-to-double v6, v3
    add-double/2addr v6, v8
    float-to-double v8, v5
    cmpl-double v3, v6, v8
    if-lez v3, :L6
  .line 58
    iget-object v3, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v3 }, Lcom/contrarywind/view/WheelView;->getTotalScrollY()F
    move-result v3
    add-float v5, v3, v0
  :L6
  .line 61
    iget-object v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0 }, Lcom/contrarywind/view/WheelView;->getTotalScrollY()F
    move-result v0
    cmpg-float v0, v0, v4
    if-gtz v0, :L7
    const/high16 v0, 16928
  .line 62
    iput v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
  .line 63
    iget-object v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    float-to-int v3, v4
    int-to-float v3, v3
    invoke-virtual { v0, v3 }, Lcom/contrarywind/view/WheelView;->setTotalScrollY(F)V
    goto :L8
  :L7
  .line 64
    iget-object v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0 }, Lcom/contrarywind/view/WheelView;->getTotalScrollY()F
    move-result v0
    cmpl-float v0, v0, v5
    if-ltz v0, :L8
  .line 65
    iget-object v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    float-to-int v3, v5
    int-to-float v3, v3
    invoke-virtual { v0, v3 }, Lcom/contrarywind/view/WheelView;->setTotalScrollY(F)V
    const/high16 v0, -15840
  .line 66
    iput v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
  :L8
  .line 70
    iget v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
    cmpg-float v1, v0, v1
    if-gez v1, :L9
    add-float/2addr v0, v2
  .line 71
    iput v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
    goto :L10
  :L9
    sub-float/2addr v0, v2
  .line 73
    iput v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mCurrentVelocityY:F
  :L10
  .line 77
    iget-object v0, p0, Lcom/contrarywind/timer/InertiaTimerTask;->mWheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { v0 }, Lcom/contrarywind/view/WheelView;->getHandler()Landroid/os/Handler;
    move-result-object v0
    const/16 v1, 1000
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->sendEmptyMessage(I)Z
    return-void
.end method
