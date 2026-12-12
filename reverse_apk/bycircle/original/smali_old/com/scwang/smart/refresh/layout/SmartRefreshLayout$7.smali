.class Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMore(IZZ)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field count:I

.field final synthetic this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;

.field final synthetic val$more:I

.field final synthetic val$noMoreData:Z

.field final synthetic val$success:Z

.method constructor <init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;IZZ)V
  .registers 5
  .line 3094
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iput p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->val$more:I
    iput-boolean p3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->val$noMoreData:Z
    iput-boolean p4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->val$success:Z
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 p1, 0
  .line 3095
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->count:I
    return-void
.end method

.method public run()V
  .registers 19
    move-object/from16 v0, p0
  .line 3098
    iget v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->count:I
    const-wide/16 v2, 0
    const/4 v4, 1
    const/4 v5, 0
    if-nez v1, :L5
  .line 3099
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v6, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v1, v6, :L0
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v6, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v1, v6, :L0
  .line 3101
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iput-object v2, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    goto/16 :L4
  :L0
  .line 3102
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    if-eqz v1, :L3
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v1, v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isDragging:Z
    if-nez v1, :L1
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v6, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v1, v6, :L3
  :L1
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v1, v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFooter:Z
    if-eqz v1, :L3
  .line 3109
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 3110
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->cancel()V
  .line 3111
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v2, 0
    iput-object v2, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
  .line 3120
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    invoke-interface { v1, v5 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    move-result-object v1
    if-nez v1, :L2
  .line 3121
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v1, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
    goto :L4
  :L2
  .line 3123
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v1, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
    goto :L4
  :L3
  .line 3126
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v1, v2, :L4
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v1, :L4
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-eqz v1, :L4
  .line 3127
    iget v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->count:I
    add-int/2addr v1, v4
    iput v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->count:I
  .line 3128
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->val$more:I
    int-to-long v2, v2
    invoke-virtual { v1, v0, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  .line 3130
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { v1, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
    return-void
  :L4
  .line 3133
    iget-boolean v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->val$noMoreData:Z
    if-eqz v1, :L18
  .line 3134
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { v1, v4 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setNoMoreData(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    goto/16 :L18
  :L5
  .line 3137
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v1, v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v7, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->val$success:Z
    invoke-interface { v1, v6, v7 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onFinish(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Z)I
    move-result v1
  .line 3138
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v6, v6, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    if-eqz v6, :L6
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v6, v6, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    instance-of v6, v6, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v6, :L6
  .line 3139
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v6, v6, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    iget-object v7, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v7, v7, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    check-cast v7, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    iget-boolean v8, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->val$success:Z
    invoke-interface { v6, v7, v8 }, Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;->onFooterFinish(Lcom/scwang/smart/refresh/layout/api/RefreshFooter;Z)V
  :L6
    const v6, 2147483647
    if-ge v1, v6, :L18
  .line 3143
    iget-boolean v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->val$noMoreData:Z
    if-eqz v6, :L7
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v6, v6, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    if-eqz v6, :L7
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v6, v6, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gez v6, :L7
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v6, v6, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v6 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->canLoadMore()Z
    move-result v6
    if-eqz v6, :L7
    goto :L8
  :L7
    move v4, v5
  :L8
  .line 3144
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v6, v6, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-eqz v4, :L9
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v4, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iget-object v7, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v7, v7, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    neg-int v7, v7
    invoke-static { v4, v7 }, Ljava/lang/Math;->max(II)I
    move-result v4
    goto :L10
  :L9
    move v4, v5
  :L10
    sub-int/2addr v6, v4
  .line 3146
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v4, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
    if-nez v4, :L11
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v4, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedInProgress:Z
    if-eqz v4, :L15
  :L11
  .line 3147
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v15
  .line 3148
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v4, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
    if-eqz v4, :L14
  .line 3149
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v7, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchY:F
    iput v7, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
  .line 3150
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v7, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    sub-int/2addr v7, v6
    iput v7, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSpinner:I
  .line 3151
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iput-boolean v5, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
  .line 3152
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v4, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterTranslationContent:Z
    if-eqz v4, :L12
    move v4, v6
    goto :L13
  :L12
    move v4, v5
  :L13
  .line 3153
    iget-object v14, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v12, v14, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchX:F
    iget-object v7, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v7, v7, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchY:F
    int-to-float v4, v4
    add-float/2addr v7, v4
    iget-object v8, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v8, v8, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSlop:I
    mul-int/lit8 v8, v8, 2
    int-to-float v8, v8
    add-float v13, v7, v8
    const/16 v17, 0
    const/4 v11, 0
    move-wide v7, v15
    move-wide v9, v15
    move-object v2, v14
    move/from16 v14, v17
    invoke-static/range { v7 .. v14 }, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v3
    invoke-static { v2, v3 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->access$301(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroid/view/MotionEvent;)Z
  .line 3154
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v12, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchX:F
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v3, v3, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchY:F
    add-float v13, v3, v4
    const/4 v14, 0
    const/4 v11, 2
    invoke-static/range { v7 .. v14 }, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v3
    invoke-static { v2, v3 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->access$401(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroid/view/MotionEvent;)Z
  :L14
  .line 3156
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedInProgress:Z
    if-eqz v2, :L15
  .line 3157
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iput v5, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
  .line 3158
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v12, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchX:F
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v13, v3, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchY:F
    const/4 v14, 0
    const/4 v11, 1
    move-wide v7, v15
    move-wide v9, v15
    invoke-static/range { v7 .. v14 }, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v3
    invoke-static { v2, v3 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->access$501(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroid/view/MotionEvent;)Z
  .line 3159
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iput-boolean v5, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedInProgress:Z
  .line 3160
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iput v5, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSpinner:I
  :L15
  .line 3164
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget-object v2, v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    new-instance v3, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;
    invoke-direct { v3, v0, v6 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;I)V
  .line 3218
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;->this$0:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    iget v4, v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gez v4, :L16
    int-to-long v4, v1
    goto :L17
  :L16
    const-wide/16 v4, 0
  :L17
  .line 3164
    invoke-virtual { v2, v3, v4, v5 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L18
    return-void
.end method
