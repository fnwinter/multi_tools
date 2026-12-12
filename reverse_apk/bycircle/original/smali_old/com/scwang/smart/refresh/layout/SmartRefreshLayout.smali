.class public Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
.super Landroid/view/ViewGroup;
.implements Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
.implements Landroidx/core/view/NestedScrollingParent;
.source "SmartRefreshLayout.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$RefreshKernelImpl;,
    Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;,
    Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;,
    Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;
  }
.end annotation

.field protected static sDefaultMarginLP:Landroid/view/ViewGroup$MarginLayoutParams;

.field protected static sFooterCreator:Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshFooterCreator;

.field protected static sHeaderCreator:Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshHeaderCreator;

.field protected static sRefreshInitializer:Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshInitializer;

.field protected animationRunnable:Ljava/lang/Runnable;

.field protected mAttachedToWindow:Z

.field protected mCurrentVelocity:I

.field protected mDisableContentWhenLoading:Z

.field protected mDisableContentWhenRefresh:Z

.field protected mDragDirection:C

.field protected mDragRate:F

.field protected mEnableAutoLoadMore:Z

.field protected mEnableClipFooterWhenFixedBehind:Z

.field protected mEnableClipHeaderWhenFixedBehind:Z

.field protected mEnableDisallowIntercept:Z

.field protected mEnableFooterFollowWhenNoMoreData:Z

.field protected mEnableFooterTranslationContent:Z

.field protected mEnableHeaderTranslationContent:Z

.field protected mEnableLoadMore:Z

.field protected mEnableLoadMoreWhenContentNotFull:Z

.field protected mEnableNestedScrolling:Z

.field protected mEnableOverScrollBounce:Z

.field protected mEnableOverScrollDrag:Z

.field protected mEnablePreviewInEditMode:Z

.field protected mEnablePureScrollMode:Z

.field protected mEnableRefresh:Z

.field protected mEnableScrollContentWhenLoaded:Z

.field protected mEnableScrollContentWhenRefreshed:Z

.field protected mFalsifyEvent:Landroid/view/MotionEvent;

.field protected mFixedFooterViewId:I

.field protected mFixedHeaderViewId:I

.field protected mFloorDuration:I

.field protected mFooterBackgroundColor:I

.field protected mFooterHeight:I

.field protected mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field protected mFooterInsetStart:I

.field protected mFooterLocked:Z

.field protected mFooterMaxDragRate:F

.field protected mFooterNeedTouchEventWhenLoading:Z

.field protected mFooterNoMoreData:Z

.field protected mFooterNoMoreDataEffective:Z

.field protected mFooterTranslationViewId:I

.field protected mFooterTriggerRate:F

.field protected mHandler:Landroid/os/Handler;

.field protected mHeaderBackgroundColor:I

.field protected mHeaderHeight:I

.field protected mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;

.field protected mHeaderInsetStart:I

.field protected mHeaderMaxDragRate:F

.field protected mHeaderNeedTouchEventWhenRefreshing:Z

.field protected mHeaderTranslationViewId:I

.field protected mHeaderTriggerRate:F

.field protected mIsBeingDragged:Z

.field protected mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;

.field protected mLastOpenTime:J

.field protected mLastSpinner:I

.field protected mLastTouchX:F

.field protected mLastTouchY:F

.field protected mLoadMoreListener:Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;

.field protected mManualFooterTranslationContent:Z

.field protected mManualHeaderTranslationContent:Z

.field protected mManualLoadMore:Z

.field protected mMaximumVelocity:I

.field protected mMinimumVelocity:I

.field protected mNestedChild:Landroidx/core/view/NestedScrollingChildHelper;

.field protected mNestedInProgress:Z

.field protected mNestedParent:Landroidx/core/view/NestedScrollingParentHelper;

.field protected mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;

.field protected mPaint:Landroid/graphics/Paint;

.field protected mParentOffsetInWindow:[I

.field protected mPrimaryColors:[I

.field protected mReboundDuration:I

.field protected mReboundInterpolator:Landroid/view/animation/Interpolator;

.field protected mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;

.field protected mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;

.field protected mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;

.field protected mRefreshListener:Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;

.field protected mScreenHeightPixels:I

.field protected mScrollBoundaryDecider:Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;

.field protected mScroller:Landroid/widget/Scroller;

.field protected mSpinner:I

.field protected mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field protected mSuperDispatchTouchEvent:Z

.field protected mTotalUnconsumed:I

.field protected mTouchSlop:I

.field protected mTouchSpinner:I

.field protected mTouchX:F

.field protected mTouchY:F

.field protected mTwoLevelBottomPullUpToCloseRate:F

.field protected mVelocityTracker:Landroid/view/VelocityTracker;

.field protected mVerticalPermit:Z

.field protected mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;

.field protected reboundAnimator:Landroid/animation/ValueAnimator;

.method static constructor <clinit>()V
  .registers 2
  .line 219
    new-instance v0, Landroid/view/ViewGroup$MarginLayoutParams;
    const/4 v1, -1
    invoke-direct { v0, v1, v1 }, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V
    sput-object v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sDefaultMarginLP:Landroid/view/ViewGroup$MarginLayoutParams;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 224
    invoke-direct { p0, p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 8
  .line 228
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/16 v0, 300
  .line 91
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFloorDuration:I
  .line 92
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
    const/high16 v0, 16128
  .line 98
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragRate:F
    const/16 v0, 110
  .line 99
    iput-char v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragDirection:C
    const/4 v0, -1
  .line 103
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedHeaderViewId:I
  .line 104
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedFooterViewId:I
  .line 105
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTranslationViewId:I
  .line 106
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTranslationViewId:I
    const/4 v0, 1
  .line 118
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    const/4 v1, 0
  .line 119
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 120
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableClipHeaderWhenFixedBehind:Z
  .line 121
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableClipFooterWhenFixedBehind:Z
  .line 122
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableHeaderTranslationContent:Z
  .line 123
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterTranslationContent:Z
  .line 124
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
  .line 125
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePreviewInEditMode:Z
  .line 126
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollBounce:Z
  .line 127
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
  .line 128
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableAutoLoadMore:Z
  .line 129
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePureScrollMode:Z
  .line 130
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableScrollContentWhenLoaded:Z
  .line 131
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableScrollContentWhenRefreshed:Z
  .line 132
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMoreWhenContentNotFull:Z
  .line 133
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableNestedScrolling:Z
  .line 134
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenRefresh:Z
  .line 135
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenLoading:Z
  .line 136
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
  .line 137
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreDataEffective:Z
  .line 139
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
  .line 140
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualHeaderTranslationContent:Z
  .line 141
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualFooterTranslationContent:Z
    const/4 v2, 2
  .line 154
    new-array v2, v2, [I
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mParentOffsetInWindow:[I
  .line 155
    new-instance v2, Landroidx/core/view/NestedScrollingChildHelper;
    invoke-direct { v2, p0 }, Landroidx/core/view/NestedScrollingChildHelper;-><init>(Landroid/view/View;)V
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedChild:Landroidx/core/view/NestedScrollingChildHelper;
  .line 156
    new-instance v2, Landroidx/core/view/NestedScrollingParentHelper;
    invoke-direct { v2, p0 }, Landroidx/core/view/NestedScrollingParentHelper;-><init>(Landroid/view/ViewGroup;)V
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedParent:Landroidx/core/view/NestedScrollingParentHelper;
  .line 162
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->DefaultUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 164
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->DefaultUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    const/high16 v2, 16416
  .line 169
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
  .line 170
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    const/high16 v2, 16256
  .line 171
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTriggerRate:F
  .line 172
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTriggerRate:F
    const v2, 1042983595
  .line 174
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTwoLevelBottomPullUpToCloseRate:F
  .line 183
    new-instance v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$RefreshKernelImpl;
    invoke-direct { v2, p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$RefreshKernelImpl;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;)V
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  .line 189
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 198
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    const-wide/16 v2, 0
  .line 200
    iput-wide v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastOpenTime:J
  .line 202
    iput v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderBackgroundColor:I
  .line 203
    iput v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterBackgroundColor:I
  .line 210
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
  .line 837
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVerticalPermit:Z
    const/4 v2, 0
  .line 868
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFalsifyEvent:Landroid/view/MotionEvent;
  .line 230
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v2
  .line 232
    new-instance v3, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v4
    invoke-direct { v3, v4 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
  .line 233
    new-instance v3, Landroid/widget/Scroller;
    invoke-direct { v3, p1 }, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V
    iput-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScroller:Landroid/widget/Scroller;
  .line 234
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v3
    iput-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 235
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I
    iput v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScreenHeightPixels:I
  .line 236
    new-instance v3, Lcom/scwang/smart/refresh/layout/util/SmartUtil;
    sget v4, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->INTERPOLATOR_VISCOUS_FLUID:I
    invoke-direct { v3, v4 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;-><init>(I)V
    iput-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundInterpolator:Landroid/view/animation/Interpolator;
  .line 237
    invoke-virtual { v2 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v3
    iput v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSlop:I
  .line 238
    invoke-virtual { v2 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v3
    iput v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mMinimumVelocity:I
  .line 239
    invoke-virtual { v2 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v2
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mMaximumVelocity:I
    const/high16 v2, 17008
  .line 241
    invoke-static { v2 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result v2
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    const/high16 v2, 17096
  .line 242
    invoke-static { v2 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result v2
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
  .line 244
    sget-object v2, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout:[I
    invoke-virtual { p1, p2, v2 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 246
    sget v2, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_android_clipToPadding:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-nez v2, :L0
  .line 247
    invoke-super { p0, v1 }, Landroid/view/ViewGroup;->setClipToPadding(Z)V
  :L0
  .line 249
    sget v2, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_android_clipChildren:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-nez v2, :L1
  .line 250
    invoke-super { p0, v1 }, Landroid/view/ViewGroup;->setClipChildren(Z)V
  :L1
  .line 253
    sget-object v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sRefreshInitializer:Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshInitializer;
    if-eqz v2, :L2
  .line 254
    invoke-interface { v2, p1, p0 }, Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshInitializer;->initialize(Landroid/content/Context;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  :L2
  .line 257
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlDragRate:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragRate:F
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragRate:F
  .line 258
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlHeaderMaxDragRate:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
  .line 259
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlFooterMaxDragRate:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
  .line 260
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlHeaderTriggerRate:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTriggerRate:F
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTriggerRate:F
  .line 261
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlFooterTriggerRate:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTriggerRate:F
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTriggerRate:F
  .line 262
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableRefresh:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
  .line 263
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlReboundDuration:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
  .line 264
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableLoadMore:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 265
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlHeaderHeight:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
  .line 266
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlFooterHeight:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
  .line 267
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlHeaderInsetStart:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderInsetStart:I
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderInsetStart:I
  .line 268
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlFooterInsetStart:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterInsetStart:I
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterInsetStart:I
  .line 269
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlDisableContentWhenRefresh:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenRefresh:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenRefresh:Z
  .line 270
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlDisableContentWhenLoading:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenLoading:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenLoading:Z
  .line 271
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableHeaderTranslationContent:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableHeaderTranslationContent:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableHeaderTranslationContent:Z
  .line 272
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableFooterTranslationContent:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterTranslationContent:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterTranslationContent:Z
  .line 273
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnablePreviewInEditMode:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePreviewInEditMode:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePreviewInEditMode:Z
  .line 274
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableAutoLoadMore:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableAutoLoadMore:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableAutoLoadMore:Z
  .line 275
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableOverScrollBounce:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollBounce:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollBounce:Z
  .line 276
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnablePureScrollMode:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePureScrollMode:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePureScrollMode:Z
  .line 277
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableScrollContentWhenLoaded:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableScrollContentWhenLoaded:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableScrollContentWhenLoaded:Z
  .line 278
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableScrollContentWhenRefreshed:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableScrollContentWhenRefreshed:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableScrollContentWhenRefreshed:Z
  .line 279
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableLoadMoreWhenContentNotFull:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMoreWhenContentNotFull:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMoreWhenContentNotFull:Z
  .line 280
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableFooterFollowWhenLoadFinished:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
  .line 281
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableFooterFollowWhenNoMoreData:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
  .line 282
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableClipHeaderWhenFixedBehind:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableClipHeaderWhenFixedBehind:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableClipHeaderWhenFixedBehind:Z
  .line 283
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableClipFooterWhenFixedBehind:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableClipFooterWhenFixedBehind:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableClipFooterWhenFixedBehind:Z
  .line 284
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableOverScrollDrag:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
  .line 285
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlFixedHeaderViewId:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedHeaderViewId:I
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedHeaderViewId:I
  .line 286
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlFixedFooterViewId:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedFooterViewId:I
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedFooterViewId:I
  .line 287
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlHeaderTranslationViewId:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTranslationViewId:I
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTranslationViewId:I
  .line 288
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlFooterTranslationViewId:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTranslationViewId:I
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTranslationViewId:I
  .line 289
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableNestedScrolling:I
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableNestedScrolling:Z
    invoke-virtual { p2, p1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableNestedScrolling:Z
  .line 290
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedChild:Landroidx/core/view/NestedScrollingChildHelper;
    invoke-virtual { v2, p1 }, Landroidx/core/view/NestedScrollingChildHelper;->setNestedScrollingEnabled(Z)V
  .line 292
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
    if-nez p1, :L4
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableLoadMore:I
    invoke-virtual { p2, p1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L3
    goto :L4
  :L3
    move p1, v1
    goto :L5
  :L4
    move p1, v0
  :L5
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
  .line 293
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualHeaderTranslationContent:Z
    if-nez p1, :L7
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableHeaderTranslationContent:I
    invoke-virtual { p2, p1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L6
    goto :L7
  :L6
    move p1, v1
    goto :L8
  :L7
    move p1, v0
  :L8
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualHeaderTranslationContent:Z
  .line 294
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualFooterTranslationContent:Z
    if-nez p1, :L10
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlEnableFooterTranslationContent:I
    invoke-virtual { p2, p1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L9
    goto :L10
  :L9
    move p1, v1
    goto :L11
  :L10
    move p1, v0
  :L11
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualFooterTranslationContent:Z
  .line 295
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlHeaderHeight:I
    invoke-virtual { p2, p1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L12
    sget-object p1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlLayoutUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    goto :L13
  :L12
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  :L13
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 296
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlFooterHeight:I
    invoke-virtual { p2, p1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L14
    sget-object p1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlLayoutUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    goto :L15
  :L14
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  :L15
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 298
    sget p1, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlAccentColor:I
    invoke-virtual { p2, p1, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p1
  .line 299
    sget v2, Lcom/scwang/smart/refresh/layout/kernel/R$styleable;->SmartRefreshLayout_srlPrimaryColor:I
    invoke-virtual { p2, v2, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v2
    if-eqz v2, :L17
    if-eqz p1, :L16
  .line 302
    filled-new-array { v2, p1 }, [I
    move-result-object p1
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPrimaryColors:[I
    goto :L18
  :L16
  .line 304
    filled-new-array { v2 }, [I
    move-result-object p1
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPrimaryColors:[I
    goto :L18
  :L17
    if-eqz p1, :L18
  .line 307
    filled-new-array { v1, p1 }, [I
    move-result-object p1
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPrimaryColors:[I
  :L18
  .line 310
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePureScrollMode:Z
    if-eqz p1, :L19
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
    if-nez p1, :L19
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-nez p1, :L19
  .line 311
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  :L19
  .line 314
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method static synthetic access$001(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroid/view/MotionEvent;)Z
  .registers 2
  .line 82
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p0
    return p0
.end method

.method static synthetic access$101(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroid/view/MotionEvent;)Z
  .registers 2
  .line 82
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p0
    return p0
.end method

.method static synthetic access$201(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroid/view/MotionEvent;)Z
  .registers 2
  .line 82
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p0
    return p0
.end method

.method static synthetic access$301(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroid/view/MotionEvent;)Z
  .registers 2
  .line 82
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p0
    return p0
.end method

.method static synthetic access$401(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroid/view/MotionEvent;)Z
  .registers 2
  .line 82
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p0
    return p0
.end method

.method static synthetic access$501(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Landroid/view/MotionEvent;)Z
  .registers 2
  .line 82
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p0
    return p0
.end method

.method public static setDefaultRefreshFooterCreator(Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshFooterCreator;)V
  .registers 1
  .line 3510
    sput-object p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sFooterCreator:Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshFooterCreator;
    return-void
.end method

.method public static setDefaultRefreshHeaderCreator(Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshHeaderCreator;)V
  .registers 1
  .line 3502
    sput-object p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sHeaderCreator:Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshHeaderCreator;
    return-void
.end method

.method public static setDefaultRefreshInitializer(Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshInitializer;)V
  .registers 1
  .line 3518
    sput-object p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sRefreshInitializer:Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshInitializer;
    return-void
.end method

.method protected animSpinner(IILandroid/view/animation/Interpolator;I)Landroid/animation/ValueAnimator;
  .registers 9
  .line 1530
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    const/4 v1, 0
    if-eq v0, p1, :L1
  .line 1531
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    const-wide/16 v2, 0
  .line 1532
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1533
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  .line 1534
    iput-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
  :L0
  .line 1536
    iput-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
  .line 1537
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    filled-new-array { v0, p1 }, [I
    move-result-object p1
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object p1
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    int-to-long v0, p4
  .line 1538
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1539
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1, p3 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 1540
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    new-instance p3, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;
    invoke-direct { p3, p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$3;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;)V
    invoke-virtual { p1, p3 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 1564
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    new-instance p3, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$4;
    invoke-direct { p3, p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$4;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;)V
    invoke-virtual { p1, p3 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 1570
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    int-to-long p2, p2
    invoke-virtual { p1, p2, p3 }, Landroid/animation/ValueAnimator;->setStartDelay(J)V
  .line 1572
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  .line 1573
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    return-object p1
  :L1
    return-object v1
.end method

.method protected animSpinnerBounce(F)V
  .registers 5
  .line 1583
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L5
    const/4 v0, 0
    cmpl-float v1, p1, v0
    if-lez v1, :L1
  .line 1584
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v1, v2, :L0
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->TwoLevel:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v1, v2, :L1
  :L0
  .line 1585
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    invoke-direct { v0, p0, p1, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;FI)V
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
    goto :L5
  :L1
    cmpg-float v0, p1, v0
    if-gez v0, :L4
  .line 1586
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v0, v1, :L3
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreDataEffective:Z
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 1587
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v0
    if-nez v0, :L3
  :L2
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableAutoLoadMore:Z
    if-eqz v0, :L4
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-nez v0, :L4
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 1588
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v0, v1, :L4
  :L3
  .line 1589
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    neg-int v1, v1
    invoke-direct { v0, p0, p1, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;FI)V
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
    goto :L5
  :L4
  .line 1590
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-nez v0, :L5
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollBounce:Z
    if-eqz v0, :L5
  .line 1591
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;
    const/4 v1, 0
    invoke-direct { v0, p0, p1, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$BounceRunnable;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;FI)V
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
  :L5
    return-void
.end method

.method public autoLoadMore()Z
  .registers 4
  .line 3397
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTriggerRate:F
    add-float/2addr v1, v2
    const/high16 v2, 16384
    div-float/2addr v1, v2
    const/4 v2, 0
    invoke-virtual { p0, v2, v0, v1, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->autoLoadMore(IIFZ)Z
    move-result v0
    return v0
.end method

.method public autoLoadMore(I)Z
  .registers 5
  .line 3409
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTriggerRate:F
    add-float/2addr v1, v2
    const/high16 v2, 16384
    div-float/2addr v1, v2
    const/4 v2, 0
    invoke-virtual { p0, p1, v0, v1, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->autoLoadMore(IIFZ)Z
    move-result p1
    return p1
.end method

.method public autoLoadMore(IIFZ)Z
  .registers 7
  .line 3434
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L2
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v0
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-nez v0, :L2
  .line 3435
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;
    invoke-direct { v0, p0, p3, p2, p4 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$9;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;FIZ)V
  .line 3485
    sget-object p2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, p2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setViceState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
    if-lez p1, :L0
  .line 3487
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    int-to-long p3, p1
    invoke-virtual { p2, v0, p3, p4 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L1
  :L0
  .line 3489
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L1
    const/4 p1, 1
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method public autoLoadMoreAnimationOnly()Z
  .registers 5
  .line 3420
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTriggerRate:F
    add-float/2addr v1, v2
    const/high16 v2, 16384
    div-float/2addr v1, v2
    const/4 v2, 1
    const/4 v3, 0
    invoke-virtual { p0, v3, v0, v1, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->autoLoadMore(IIFZ)Z
    move-result v0
    return v0
.end method

.method public autoRefresh()Z
  .registers 6
  .line 3287
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mAttachedToWindow:Z
    const/4 v1, 0
    if-eqz v0, :L0
    move v0, v1
    goto :L1
  :L0
    const/16 v0, 400
  :L1
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTriggerRate:F
    add-float/2addr v3, v4
    const/high16 v4, 16384
    div-float/2addr v3, v4
    invoke-virtual { p0, v0, v2, v3, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->autoRefresh(IIFZ)Z
    move-result v0
    return v0
.end method

.method public autoRefresh(I)Z
  .registers 5
  .line 3299
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTriggerRate:F
    add-float/2addr v1, v2
    const/high16 v2, 16384
    div-float/2addr v1, v2
    const/4 v2, 0
    invoke-virtual { p0, p1, v0, v1, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->autoRefresh(IIFZ)Z
    move-result p1
    return p1
.end method

.method public autoRefresh(IIFZ)Z
  .registers 7
  .line 3326
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L2
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v0
    if-eqz v0, :L2
  .line 3327
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;
    invoke-direct { v0, p0, p3, p2, p4 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$8;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;FIZ)V
  .line 3377
    sget-object p2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, p2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setViceState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
    if-lez p1, :L0
  .line 3379
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    int-to-long p3, p1
    invoke-virtual { p2, v0, p3, p4 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L1
  :L0
  .line 3381
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L1
    const/4 p1, 1
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method public autoRefreshAnimationOnly()Z
  .registers 5
  .line 3311
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mAttachedToWindow:Z
    if-eqz v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    const/16 v0, 400
  :L1
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTriggerRate:F
    add-float/2addr v2, v3
    const/high16 v3, 16384
    div-float/2addr v2, v3
    const/4 v3, 1
    invoke-virtual { p0, v0, v1, v2, v3 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->autoRefresh(IIFZ)Z
    move-result v0
    return v0
.end method

.method public closeHeaderOrFooter()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 3
  .line 3252
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L1
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L1
  :L0
  .line 3254
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  :L1
  .line 3256
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L2
  .line 3257
    invoke-virtual { p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    goto :L6
  :L2
  .line 3258
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L3
  .line 3259
    invoke-virtual { p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMore()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    goto :L6
  :L3
  .line 3266
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    move-result-object v0
    if-nez v0, :L4
  .line 3267
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
    goto :L6
  :L4
  .line 3269
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    if-eqz v0, :L5
  .line 3270
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
    goto :L6
  :L5
  .line 3272
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  :L6
    return-object p0
.end method

.method public computeScroll()V
  .registers 4
  .line 846
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->getCurrY()I
  .line 847
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->computeScrollOffset()Z
    move-result v0
    if-eqz v0, :L8
  .line 848
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->getFinalY()I
    move-result v0
    const/4 v1, 1
    if-gez v0, :L1
  .line 849
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    if-nez v2, :L0
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-eqz v2, :L1
  :L0
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->canRefresh()Z
    move-result v2
    if-nez v2, :L3
  :L1
    if-lez v0, :L7
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-nez v2, :L2
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-eqz v2, :L7
  :L2
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
  .line 850
    invoke-interface { v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->canLoadMore()Z
    move-result v2
    if-eqz v2, :L7
  :L3
  .line 851
    iget-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVerticalPermit:Z
    if-eqz v2, :L6
    if-lez v0, :L4
  .line 853
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->getCurrVelocity()F
    move-result v0
    neg-float v0, v0
    goto :L5
  :L4
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0 }, Landroid/widget/Scroller;->getCurrVelocity()F
    move-result v0
  :L5
  .line 854
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animSpinnerBounce(F)V
  :L6
  .line 856
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v0, v1 }, Landroid/widget/Scroller;->forceFinished(Z)V
    goto :L8
  :L7
  .line 858
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVerticalPermit:Z
  .line 860
    invoke-virtual { p0 }, Landroid/view/View;->invalidate()V
  :L8
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 24
    move-object/from16 v0, p0
    move-object/from16 v1, p1
  .line 882
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v6
    const/4 v10, 0
    const/4 v11, 1
    const/4 v2, 6
    if-ne v6, v2, :L0
    move v3, v11
    goto :L1
  :L0
    move v3, v10
  :L1
    if-eqz v3, :L2
  .line 884
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v4
    goto :L3
  :L2
    const/4 v4, -1
  :L3
  .line 888
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v5
    const/4 v7, 0
    move v9, v7
    move v12, v9
    move v8, v10
  :L4
    if-ge v8, v5, :L7
    if-ne v4, v8, :L5
    goto :L6
  :L5
  .line 891
    invoke-virtual { v1, v8 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v13
    add-float/2addr v9, v13
  .line 892
    invoke-virtual { v1, v8 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v13
    add-float/2addr v12, v13
  :L6
    add-int/lit8 v8, v8, 1
    goto :L4
  :L7
    if-eqz v3, :L8
    add-int/lit8 v5, v5, -1
  :L8
    int-to-float v3, v5
    div-float/2addr v9, v3
    div-float v8, v12, v3
    if-eq v6, v2, :L9
    const/4 v2, 5
    if-ne v6, v2, :L10
  :L9
  .line 897
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
    if-eqz v2, :L10
  .line 899
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchY:F
    sub-float v3, v8, v3
    add-float/2addr v2, v3
    iput v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
  :L10
  .line 901
    iput v9, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchX:F
  .line 902
    iput v8, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchY:F
  .line 911
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedInProgress:Z
    const/4 v3, 2
    if-eqz v2, :L15
  .line 912
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
  .line 913
    invoke-super/range { p0 .. p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    if-ne v6, v3, :L14
  .line 915
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    if-ne v2, v3, :L14
  .line 916
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchX:F
    float-to-int v2, v2
  .line 917
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getWidth()I
    move-result v3
  .line 918
    iget v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchX:F
    if-nez v3, :L11
    goto :L12
  :L11
    move v11, v3
  :L12
    int-to-float v5, v11
    div-float/2addr v4, v5
  .line 919
    iget-boolean v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    invoke-virtual { v0, v5 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v5
    if-eqz v5, :L13
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-lez v5, :L13
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v5, :L13
    invoke-interface { v5 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->isSupportHorizontalDrag()Z
    move-result v5
    if-eqz v5, :L13
  .line 920
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v5, v4, v2, v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onHorizontalDrag(FII)V
    goto :L14
  :L13
  .line 921
    iget-boolean v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { v0, v5 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v5
    if-eqz v5, :L14
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gez v5, :L14
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v5, :L14
    invoke-interface { v5 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->isSupportHorizontalDrag()Z
    move-result v5
    if-eqz v5, :L14
  .line 922
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v5, v4, v2, v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onHorizontalDrag(FII)V
  :L14
    return v1
  :L15
  .line 927
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->isEnabled()Z
    move-result v2
    if-eqz v2, :L62
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    if-nez v2, :L16
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-nez v2, :L16
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-eqz v2, :L62
  :L16
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderNeedTouchEventWhenRefreshing:Z
    if-eqz v2, :L18
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isOpening:Z
    if-nez v2, :L17
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFinishing:Z
    if-eqz v2, :L18
  :L17
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    if-nez v2, :L62
  :L18
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNeedTouchEventWhenLoading:Z
    if-eqz v2, :L20
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isOpening:Z
    if-nez v2, :L19
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFinishing:Z
    if-eqz v2, :L20
  :L19
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFooter:Z
    if-eqz v2, :L20
    goto/16 :L62
  :L20
  .line 934
    invoke-virtual { v0, v6 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->interceptAnimatorByAction(I)Z
    move-result v2
    if-nez v2, :L61
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFinishing:Z
    if-nez v2, :L61
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v4, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v2, v4, :L21
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenLoading:Z
    if-nez v2, :L61
  :L21
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v4, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v2, v4, :L22
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenRefresh:Z
    if-eqz v2, :L22
    goto/16 :L61
  :L22
    const/16 v2, 104
    if-eqz v6, :L58
    const/4 v4, 0
    if-eq v6, v11, :L54
    const/4 v5, 3
    if-eq v6, v3, :L23
    if-eq v6, v5, :L55
    goto/16 :L57
  :L23
  .line 974
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchX:F
    sub-float/2addr v9, v3
  .line 975
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
    sub-float v3, v8, v3
  .line 976
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v6, v1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 977
    iget-boolean v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
    if-nez v6, :L37
    iget-boolean v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableDisallowIntercept:Z
    if-nez v6, :L37
    iget-char v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragDirection:C
    if-eq v6, v2, :L37
    iget-object v12, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-eqz v12, :L37
    const/16 v12, 118
    if-eq v6, v12, :L25
  .line 978
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    iget v13, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSlop:I
    int-to-float v13, v13
    cmpl-float v6, v6, v13
    if-ltz v6, :L24
    invoke-static { v9 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v13
    cmpg-float v6, v6, v13
    if-gez v6, :L24
    goto :L25
  :L24
  .line 1001
    invoke-static { v9 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    iget v13, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSlop:I
    int-to-float v13, v13
    cmpl-float v6, v6, v13
    if-ltz v6, :L37
    invoke-static { v9 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v13
    cmpl-float v6, v6, v13
    if-lez v6, :L37
    iget-char v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragDirection:C
    if-eq v6, v12, :L37
  .line 1002
    iput-char v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragDirection:C
    goto/16 :L37
  :L25
  .line 979
    iput-char v12, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragDirection:C
    cmpl-float v2, v3, v7
    if-lez v2, :L28
  .line 980
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-ltz v2, :L27
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-nez v2, :L26
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    if-eqz v2, :L28
  :L26
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->canRefresh()Z
    move-result v2
    if-eqz v2, :L28
  :L27
  .line 981
    iput-boolean v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
  .line 982
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSlop:I
    int-to-float v2, v2
    sub-float v2, v8, v2
    iput v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
    goto :L32
  :L28
    cmpg-float v2, v3, v7
    if-gez v2, :L32
  .line 983
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gtz v2, :L31
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-nez v2, :L29
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-eqz v2, :L32
  :L29
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v6, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v2, v6, :L30
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    if-nez v2, :L31
  :L30
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->canLoadMore()Z
    move-result v2
    if-eqz v2, :L32
  :L31
  .line 984
    iput-boolean v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
  .line 985
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSlop:I
    int-to-float v2, v2
    add-float/2addr v2, v8
    iput v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
  :L32
  .line 987
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
    if-eqz v2, :L37
  .line 988
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
    sub-float v3, v8, v2
  .line 989
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSuperDispatchTouchEvent:Z
    if-eqz v2, :L33
  .line 990
    invoke-virtual { v1, v5 }, Landroid/view/MotionEvent;->setAction(I)V
  .line 991
    invoke-super/range { p0 .. p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  :L33
  .line 993
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gtz v6, :L35
    if-nez v6, :L34
    cmpl-float v6, v3, v7
    if-lez v6, :L34
    goto :L35
  :L34
    sget-object v6, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    goto :L36
  :L35
    sget-object v6, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  :L36
    invoke-interface { v2, v6 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  .line 994
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
  .line 995
    instance-of v6, v2, Landroid/view/ViewGroup;
    if-eqz v6, :L37
  .line 998
    check-cast v2, Landroid/view/ViewGroup;
    invoke-virtual { v2, v11 }, Landroid/view/ViewGroup;->requestDisallowInterceptTouchEvent(Z)V
  :L37
  .line 1005
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
    if-eqz v2, :L53
    float-to-int v2, v3
  .line 1006
    iget v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSpinner:I
    add-int/2addr v2, v6
  .line 1007
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v6, v6, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    if-eqz v6, :L38
    if-ltz v2, :L39
    iget v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastSpinner:I
    if-ltz v6, :L39
  :L38
    iget-object v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v6, v6, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFooter:Z
    if-eqz v6, :L52
    if-gtz v2, :L39
    iget v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastSpinner:I
    if-lez v6, :L52
  :L39
  .line 1008
    iput v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastSpinner:I
  .line 1009
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v20
  .line 1010
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFalsifyEvent:Landroid/view/MotionEvent;
    if-nez v1, :L40
  .line 1011
    iget v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchX:F
    add-float v17, v1, v9
    iget v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
    const/16 v19, 0
    const/16 v16, 0
    move-wide/from16 v12, v20
    move-wide/from16 v14, v20
    move/from16 v18, v1
    invoke-static/range { v12 .. v19 }, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v1
    iput-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFalsifyEvent:Landroid/view/MotionEvent;
  .line 1012
    invoke-super { v0, v1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  :L40
  .line 1014
    iget v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchX:F
    add-float v17, v1, v9
    iget v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
    int-to-float v6, v2
    add-float v18, v1, v6
    const/16 v19, 0
    const/16 v16, 2
    move-wide/from16 v12, v20
    move-wide/from16 v14, v20
    invoke-static/range { v12 .. v19 }, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v1
  .line 1015
    invoke-super { v0, v1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .line 1016
    iget-boolean v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    if-eqz v6, :L41
    iget v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSlop:I
    int-to-float v6, v6
    cmpl-float v3, v3, v6
    if-lez v3, :L41
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gez v3, :L41
  .line 1017
    iput-boolean v10, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
  :L41
    if-lez v2, :L43
  .line 1019
    iget-boolean v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-nez v3, :L42
    iget-boolean v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    if-eqz v3, :L43
  :L42
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->canRefresh()Z
    move-result v3
    if-eqz v3, :L43
  .line 1020
    iput v8, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchY:F
    iput v8, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
  .line 1021
    iput v10, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSpinner:I
  .line 1022
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { v2, v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto :L46
  :L43
    if-gez v2, :L45
  .line 1023
    iget-boolean v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-nez v3, :L44
    iget-boolean v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-eqz v3, :L45
  :L44
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->canLoadMore()Z
    move-result v3
    if-eqz v3, :L45
  .line 1024
    iput v8, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchY:F
    iput v8, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
  .line 1025
    iput v10, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSpinner:I
  .line 1026
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { v2, v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto :L46
  :L45
    move v10, v2
  :L46
  .line 1028
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    if-eqz v2, :L47
    if-ltz v10, :L48
  :L47
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v2, v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFooter:Z
    if-eqz v2, :L50
    if-lez v10, :L50
  :L48
  .line 1029
    iget v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-eqz v1, :L49
  .line 1030
    invoke-virtual { v0, v7 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->moveSpinnerInfinitely(F)V
  :L49
    return v11
  :L50
  .line 1033
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFalsifyEvent:Landroid/view/MotionEvent;
    if-eqz v2, :L51
  .line 1034
    iput-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFalsifyEvent:Landroid/view/MotionEvent;
  .line 1035
    invoke-virtual { v1, v5 }, Landroid/view/MotionEvent;->setAction(I)V
  .line 1036
    invoke-super { v0, v1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  :L51
  .line 1038
    invoke-virtual { v1 }, Landroid/view/MotionEvent;->recycle()V
    move v2, v10
  :L52
    int-to-float v1, v2
  .line 1040
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->moveSpinnerInfinitely(F)V
    return v11
  :L53
  .line 1042
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    if-eqz v2, :L57
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSlop:I
    int-to-float v2, v2
    cmpl-float v2, v3, v2
    if-lez v2, :L57
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gez v2, :L57
  .line 1043
    iput-boolean v10, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    goto :L57
  :L54
  .line 1047
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v2, v1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 1048
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mMaximumVelocity:I
    int-to-float v3, v3
    const/16 v5, 1000
    invoke-virtual { v2, v5, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
  .line 1049
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v2 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v2
    float-to-int v2, v2
    iput v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mCurrentVelocity:I
  .line 1050
    invoke-virtual { v0, v7 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->startFlingIfNeed(F)Z
  :L55
  .line 1052
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v2 }, Landroid/view/VelocityTracker;->clear()V
    const/16 v2, 110
  .line 1053
    iput-char v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragDirection:C
  .line 1054
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFalsifyEvent:Landroid/view/MotionEvent;
    if-eqz v2, :L56
  .line 1055
    invoke-virtual { v2 }, Landroid/view/MotionEvent;->recycle()V
  .line 1056
    iput-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFalsifyEvent:Landroid/view/MotionEvent;
  .line 1057
    invoke-virtual/range { p1 .. p1 }, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v4
  .line 1058
    iget v7, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchX:F
    const/4 v9, 0
    move-wide v2, v4
    invoke-static/range { v2 .. v9 }, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object v2
  .line 1059
    invoke-super { v0, v2 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .line 1060
    invoke-virtual { v2 }, Landroid/view/MotionEvent;->recycle()V
  :L56
  .line 1062
    invoke-virtual/range { p0 .. p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->overSpinner()V
  .line 1063
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
    if-eqz v2, :L57
  .line 1064
    iput-boolean v10, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
    return v11
  :L57
  .line 1070
    invoke-super/range { p0 .. p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    return v1
  :L58
  .line 950
    iput v10, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mCurrentVelocity:I
  .line 951
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v3, v1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 952
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { v3, v11 }, Landroid/widget/Scroller;->forceFinished(Z)V
  .line 956
    iput v9, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchX:F
  .line 957
    iput v8, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
  .line 958
    iput v10, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastSpinner:I
  .line 959
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iput v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchSpinner:I
  .line 960
    iput-boolean v10, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
  .line 961
    iput-boolean v10, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableDisallowIntercept:Z
  .line 963
    invoke-super/range { p0 .. p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v3
    iput-boolean v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSuperDispatchTouchEvent:Z
  .line 964
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v4, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->TwoLevel:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v3, v4, :L59
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTouchY:F
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    int-to-float v4, v4
    const/high16 v5, 16256
    iget v6, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTwoLevelBottomPullUpToCloseRate:F
    sub-float/2addr v5, v6
    mul-float/2addr v4, v5
    cmpg-float v3, v3, v4
    if-gez v3, :L59
  .line 965
    iput-char v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragDirection:C
  .line 966
    iget-boolean v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSuperDispatchTouchEvent:Z
    return v1
  :L59
  .line 968
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-eqz v2, :L60
  .line 970
    invoke-interface { v2, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->onActionDown(Landroid/view/MotionEvent;)V
  :L60
    return v11
  :L61
    return v10
  :L62
  .line 931
    invoke-super/range { p0 .. p1 }, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v1
    return v1
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
  .registers 15
  .line 770
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-eqz v0, :L0
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 771
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/4 v2, 1
    if-eqz v1, :L9
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v1
    if-ne v1, p2, :L9
  .line 772
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    invoke-virtual { p0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v1
    if-eqz v1, :L8
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePreviewInEditMode:Z
    if-nez v1, :L2
    invoke-virtual { p0 }, Landroid/view/View;->isInEditMode()Z
    move-result v1
    if-eqz v1, :L2
    goto/16 :L8
  :L2
    if-eqz v0, :L9
  .line 776
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v1
    invoke-virtual { v0 }, Landroid/view/View;->getPaddingTop()I
    move-result v3
    add-int/2addr v1, v3
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    add-int/2addr v1, v3
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result v3
    invoke-static { v1, v3 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 777
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderBackgroundColor:I
    if-eqz v3, :L5
    iget-object v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPaint:Landroid/graphics/Paint;
    if-eqz v4, :L5
  .line 778
    invoke-virtual { v4, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 779
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v3
    iget-boolean v3, v3, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    if-eqz v3, :L3
  .line 780
    invoke-virtual { p2 }, Landroid/view/View;->getBottom()I
    move-result v1
    goto :L4
  :L3
  .line 781
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v3
    sget-object v4, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v3, v4, :L4
  .line 782
    invoke-virtual { p2 }, Landroid/view/View;->getBottom()I
    move-result v1
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    add-int/2addr v1, v3
  :L4
  .line 784
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result v3
    int-to-float v6, v3
    invoke-virtual { p0 }, Landroid/view/View;->getWidth()I
    move-result v3
    int-to-float v7, v3
    int-to-float v8, v1
    iget-object v9, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPaint:Landroid/graphics/Paint;
    const/4 v5, 0
    move-object v4, p1
    invoke-virtual/range { v4 .. v9 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L5
  .line 792
    iget-boolean v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableClipHeaderWhenFixedBehind:Z
    if-eqz v3, :L6
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v3
    sget-object v4, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->FixedBehind:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-eq v3, v4, :L7
  :L6
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v3
    iget-boolean v3, v3, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    if-eqz v3, :L9
  :L7
  .line 793
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 794
    invoke-virtual { p2 }, Landroid/view/View;->getLeft()I
    move-result v0
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result v2
    invoke-virtual { p2 }, Landroid/view/View;->getRight()I
    move-result v3
    invoke-virtual { p1, v0, v2, v3, v1 }, Landroid/graphics/Canvas;->clipRect(IIII)Z
  .line 795
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/ViewGroup;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result p2
  .line 796
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    return p2
  :L8
    return v2
  :L9
  .line 801
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v1, :L17
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v1
    if-ne v1, p2, :L17
  .line 802
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { p0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v1
    if-eqz v1, :L16
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePreviewInEditMode:Z
    if-nez v1, :L10
    invoke-virtual { p0 }, Landroid/view/View;->isInEditMode()Z
    move-result v1
    if-eqz v1, :L10
    goto/16 :L16
  :L10
    if-eqz v0, :L17
  .line 806
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v1
    invoke-virtual { v0 }, Landroid/view/View;->getPaddingBottom()I
    move-result v0
    sub-int/2addr v1, v0
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    add-int/2addr v1, v0
    invoke-virtual { p2 }, Landroid/view/View;->getBottom()I
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 807
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterBackgroundColor:I
    if-eqz v1, :L13
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPaint:Landroid/graphics/Paint;
    if-eqz v2, :L13
  .line 808
    invoke-virtual { v2, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 809
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v1
    iget-boolean v1, v1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    if-eqz v1, :L11
  .line 810
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result v0
    goto :L12
  :L11
  .line 811
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v1
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v1, v2, :L12
  .line 812
    invoke-virtual { p2 }, Landroid/view/View;->getTop()I
    move-result v0
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    add-int/2addr v0, v1
  :L12
    int-to-float v3, v0
  .line 814
    invoke-virtual { p0 }, Landroid/view/View;->getWidth()I
    move-result v1
    int-to-float v4, v1
    invoke-virtual { p2 }, Landroid/view/View;->getBottom()I
    move-result v1
    int-to-float v5, v1
    iget-object v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPaint:Landroid/graphics/Paint;
    const/4 v2, 0
    move-object v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L13
  .line 822
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableClipFooterWhenFixedBehind:Z
    if-eqz v1, :L14
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v1
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->FixedBehind:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-eq v1, v2, :L15
  :L14
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v1
    iget-boolean v1, v1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    if-eqz v1, :L17
  :L15
  .line 823
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 824
    invoke-virtual { p2 }, Landroid/view/View;->getLeft()I
    move-result v1
    invoke-virtual { p2 }, Landroid/view/View;->getRight()I
    move-result v2
    invoke-virtual { p2 }, Landroid/view/View;->getBottom()I
    move-result v3
    invoke-virtual { p1, v1, v0, v2, v3 }, Landroid/graphics/Canvas;->clipRect(IIII)Z
  .line 825
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/ViewGroup;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result p2
  .line 826
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    return p2
  :L16
    return v2
  :L17
  .line 832
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/ViewGroup;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result p1
    return p1
.end method

.method public finishLoadMore()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
    const/4 v0, 1
  .line 2908
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMore(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object v0
    return-object v0
.end method

.method public finishLoadMore(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 4
    const/4 v0, 1
    const/4 v1, 0
  .line 3067
    invoke-virtual { p0, p1, v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMore(IZZ)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    return-object p1
.end method

.method public finishLoadMore(IZZ)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 8
    shr-int/lit8 v0, p1, 16
    shl-int/lit8 p1, p1, 16
    shr-int/lit8 p1, p1, 16
  .line 3094
    new-instance v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
    invoke-direct { v1, p0, v0, p3, p2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;IZZ)V
    if-lez p1, :L0
  .line 3224
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    int-to-long v2, p1
    invoke-virtual { p2, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L1
  :L0
  .line 3226
    invoke-interface { v1 }, Ljava/lang/Runnable;->run()V
  :L1
    return-object p0
.end method

.method public finishLoadMore(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 6
  .line 3078
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastOpenTime:J
    sub-long/2addr v0, v2
    const/4 v2, 0
    if-eqz p1, :L0
    long-to-int v0, v0
    const/16 v1, 300
    rsub-int v0, v0, 300
  .line 3079
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    shl-int/lit8 v0, v0, 16
    goto :L1
  :L0
    move v0, v2
  :L1
    invoke-virtual { p0, v0, p1, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMore(IZZ)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    return-object p1
.end method

.method public finishLoadMoreWithNoMoreData()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 5
  .line 3238
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastOpenTime:J
    sub-long/2addr v0, v2
    long-to-int v0, v0
    const/16 v1, 300
    rsub-int v0, v0, 300
    const/4 v2, 0
  .line 3239
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    shl-int/lit8 v0, v0, 16
    const/4 v1, 1
    invoke-virtual { p0, v0, v1, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMore(IZZ)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object v0
    return-object v0
.end method

.method public finishRefresh()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
    const/4 v0, 1
  .line 2898
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object v0
    return-object v0
.end method

.method public finishRefresh(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 4
    const/4 v0, 1
  .line 2919
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    invoke-virtual { p0, p1, v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh(IZLjava/lang/Boolean;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    return-object p1
.end method

.method public finishRefresh(IZLjava/lang/Boolean;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 8
    shr-int/lit8 v0, p1, 16
    shl-int/lit8 p1, p1, 16
    shr-int/lit8 p1, p1, 16
  .line 2951
    new-instance v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$6;
    invoke-direct { v1, p0, v0, p3, p2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$6;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;ILjava/lang/Boolean;Z)V
    if-lez p1, :L0
  .line 3041
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    int-to-long v2, p1
    invoke-virtual { p2, v1, v2, v3 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L1
  :L0
  .line 3043
    invoke-interface { v1 }, Ljava/lang/Runnable;->run()V
  :L1
    return-object p0
.end method

.method public finishRefresh(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 7
    const/4 v0, 0
    if-eqz p1, :L0
  .line 2931
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
    iget-wide v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastOpenTime:J
    sub-long/2addr v1, v3
    long-to-int p1, v1
    const/16 v1, 300
    rsub-int p1, p1, 300
  .line 2932
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    shl-int/lit8 p1, p1, 16
    const/4 v0, 1
  .line 2933
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    invoke-virtual { p0, p1, v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh(IZLjava/lang/Boolean;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    return-object p1
  :L0
    const/4 p1, 0
  .line 2935
    invoke-virtual { p0, v0, v0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh(IZLjava/lang/Boolean;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    return-object p1
.end method

.method public finishRefreshWithNoMoreData()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 5
  .line 3055
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastOpenTime:J
    sub-long/2addr v0, v2
    long-to-int v0, v0
    const/16 v1, 300
    rsub-int v0, v0, 300
    const/4 v2, 0
  .line 3056
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    shl-int/lit8 v0, v0, 16
    const/4 v1, 1
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    invoke-virtual { p0, v0, v1, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh(IZLjava/lang/Boolean;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object v0
    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .registers 4
  .line 1779
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-object v0
.end method

.method public getLayout()Landroid/view/ViewGroup;
  .registers 1
    return-object p0
.end method

.method public getNestedScrollAxes()I
  .registers 2
  .line 1816
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedParent:Landroidx/core/view/NestedScrollingParentHelper;
    invoke-virtual { v0 }, Landroidx/core/view/NestedScrollingParentHelper;->getNestedScrollAxes()I
    move-result v0
    return v0
.end method

.method public getRefreshFooter()Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
  .registers 3
  .line 2705
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    instance-of v1, v0, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v1, :L0
    check-cast v0, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getRefreshHeader()Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
  .registers 3
  .line 2716
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    instance-of v1, v0, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    if-eqz v1, :L0
    check-cast v0, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getState()Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .registers 2
  .line 2727
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    return-object v0
.end method

.method protected interceptAnimatorByAction(I)Z
  .registers 6
    const/4 v0, 1
    if-nez p1, :L5
  .line 1151
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    const/4 v1, 0
    if-eqz p1, :L4
  .line 1152
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean p1, p1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isFinishing:Z
    if-nez p1, :L3
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->TwoLevelReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq p1, v2, :L3
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->RefreshReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq p1, v2, :L3
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne p1, v2, :L0
    goto :L3
  :L0
  .line 1155
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne p1, v2, :L1
  .line 1156
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { p1, v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto :L2
  :L1
  .line 1157
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne p1, v2, :L2
  .line 1158
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { p1, v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L2
  .line 1160
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 0
    invoke-virtual { p1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1161
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->cancel()V
  .line 1162
    iput-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    goto :L4
  :L3
    return v0
  :L4
  .line 1164
    iput-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
  :L5
  .line 1166
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    if-eqz p1, :L6
    goto :L7
  :L6
    const/4 v0, 0
  :L7
    return v0
.end method

.method protected isEnableRefreshOrLoadMore(Z)Z
  .registers 2
    if-eqz p1, :L0
  .line 1385
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePureScrollMode:Z
    if-nez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method protected isEnableTranslationContent(ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
  .registers 3
    if-nez p1, :L1
  .line 1375
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePureScrollMode:Z
    if-nez p1, :L1
    if-eqz p2, :L1
    invoke-interface { p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object p1
    sget-object p2, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->FixedBehind:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne p1, p2, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method public isLoading()Z
  .registers 3
  .line 3538
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isNestedScrollingEnabled()Z
  .registers 2
  .line 1942
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableNestedScrolling:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-eqz v0, :L1
  :L0
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method public isRefreshing()Z
  .registers 3
  .line 3529
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method protected moveSpinnerInfinitely(F)V
  .registers 18
    move-object/from16 v0, p0
  .line 1659
    iget-boolean v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedInProgress:Z
    const/4 v2, 0
    if-eqz v1, :L0
    iget-boolean v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMoreWhenContentNotFull:Z
    if-nez v1, :L0
    cmpg-float v1, p1, v2
    if-gez v1, :L0
  .line 1660
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->canLoadMore()Z
    move-result v1
    if-nez v1, :L0
    move v1, v2
    goto :L1
  :L0
    move/from16 v1, p1
  :L1
  .line 1687
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScreenHeightPixels:I
    mul-int/lit8 v3, v3, 5
    int-to-float v3, v3
    cmpl-float v3, v1, v3
    const/4 v4, 0
    if-lez v3, :L2
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v3
    if-nez v3, :L2
    sget v3, Lcom/scwang/smart/refresh/layout/kernel/R$id;->srl_tag:I
    invoke-virtual { v0, v3 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v3
    if-nez v3, :L2
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchY:F
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScreenHeightPixels:I
    int-to-float v6, v5
    const/high16 v7, 16576
    div-float/2addr v6, v7
    cmpg-float v3, v3, v6
    if-gez v3, :L2
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchX:F
    int-to-float v5, v5
    const/high16 v6, 16768
    div-float/2addr v5, v6
    cmpg-float v3, v3, v5
    if-gez v3, :L2
  .line 1689
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v3
    const-string/jumbo v5, "\u4f60\u8fd9\u4e48\u6b7b\u62c9\uff0c\u81e3\u59be\u505a\u4e0d\u5230\u554a\uff01"
    invoke-static { v3, v5, v4 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/widget/Toast;->show()V
  .line 1690
    sget v3, Lcom/scwang/smart/refresh/layout/kernel/R$id;->srl_tag:I
    invoke-virtual { v0, v3, v5 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
  :L2
  .line 1692
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v5, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->TwoLevel:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    const/4 v6, 1
    if-ne v3, v5, :L3
    cmpl-float v3, v1, v2
    if-lez v3, :L3
  .line 1693
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    float-to-int v5, v1
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
    invoke-static { v5, v7 }, Ljava/lang/Math;->min(II)I
    move-result v5
    invoke-interface { v3, v5, v6 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto/16 :L22
  :L3
  .line 1694
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v5, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    const-wide/16 v7, 0
    const-wide/high16 v9, 16473
    const/high16 v11, 16672
    if-ne v3, v5, :L7
    cmpl-float v3, v1, v2
    if-ltz v3, :L7
  .line 1695
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    int-to-float v5, v3
    cmpg-float v5, v1, v5
    if-gez v5, :L4
  .line 1696
    iget-object v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    float-to-int v5, v1
    invoke-interface { v3, v5, v6 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto/16 :L22
  :L4
  .line 1698
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    cmpg-float v11, v5, v11
    if-gez v11, :L5
    int-to-float v11, v3
    mul-float/2addr v5, v11
  :L5
    int-to-float v3, v3
    sub-float/2addr v5, v3
    float-to-double v14, v5
  .line 1700
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScreenHeightPixels:I
    mul-int/lit8 v3, v3, 4
    div-int/lit8 v3, v3, 3
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getHeight()I
    move-result v5
    invoke-static { v3, v5 }, Ljava/lang/Math;->max(II)I
    move-result v3
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    sub-int/2addr v3, v5
    int-to-double v12, v3
    int-to-float v3, v5
    sub-float v3, v1, v3
  .line 1701
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragRate:F
    mul-float/2addr v3, v5
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    float-to-double v4, v3
    neg-double v2, v4
    cmpl-double v7, v12, v7
    if-nez v7, :L6
    const-wide/high16 v12, 16368
  :L6
    div-double/2addr v2, v12
  .line 1702
    invoke-static { v9, v10, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    const-wide/high16 v7, 16368
    sub-double v12, v7, v2
    mul-double/2addr v14, v12
    invoke-static { v14, v15, v4, v5 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v2
  .line 1703
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    double-to-int v2, v2
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    add-int/2addr v2, v3
    invoke-interface { v4, v2, v6 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto/16 :L22
  :L7
    cmpg-float v3, v1, v2
    if-gez v3, :L13
  .line 1705
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v2, v3, :L9
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    if-eqz v2, :L8
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-eqz v2, :L8
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreDataEffective:Z
    if-eqz v2, :L8
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 1706
    invoke-virtual { v0, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v2
    if-nez v2, :L9
  :L8
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableAutoLoadMore:Z
    if-eqz v2, :L13
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-nez v2, :L13
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 1707
    invoke-virtual { v0, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v2
    if-eqz v2, :L13
  :L9
  .line 1708
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    neg-int v3, v2
    int-to-float v3, v3
    cmpl-float v3, v1, v3
    if-lez v3, :L10
  .line 1709
    iget-object v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    float-to-int v3, v1
    invoke-interface { v2, v3, v6 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto/16 :L22
  :L10
  .line 1711
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    cmpg-float v4, v3, v11
    if-gez v4, :L11
    int-to-float v4, v2
    mul-float/2addr v3, v4
  :L11
    int-to-float v2, v2
    sub-float/2addr v3, v2
    float-to-double v2, v3
  .line 1713
    iget v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScreenHeightPixels:I
    mul-int/lit8 v4, v4, 4
    div-int/lit8 v4, v4, 3
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getHeight()I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    sub-int/2addr v4, v5
    int-to-double v11, v4
    int-to-float v4, v5
    add-float/2addr v4, v1
  .line 1714
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragRate:F
    mul-float/2addr v4, v5
    const/4 v5, 0
    invoke-static { v5, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v4
    neg-float v4, v4
    float-to-double v4, v4
    neg-double v13, v4
    cmpl-double v7, v11, v7
    if-nez v7, :L12
    const-wide/high16 v11, 16368
  :L12
    div-double/2addr v13, v11
  .line 1715
    invoke-static { v9, v10, v13, v14 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v7
    const-wide/high16 v9, 16368
    sub-double v12, v9, v7
    mul-double/2addr v2, v12
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v2
    neg-double v2, v2
  .line 1716
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    double-to-int v2, v2
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    sub-int/2addr v2, v3
    invoke-interface { v4, v2, v6 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto/16 :L22
  :L13
    const/4 v2, 0
    cmpl-float v3, v1, v2
    if-ltz v3, :L17
  .line 1719
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    cmpg-float v3, v2, v11
    if-gez v3, :L14
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    int-to-float v3, v3
    mul-float/2addr v3, v2
    float-to-double v2, v3
    goto :L15
  :L14
    float-to-double v2, v2
  :L15
  .line 1720
    iget v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScreenHeightPixels:I
    div-int/lit8 v4, v4, 2
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getHeight()I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    int-to-double v4, v4
  .line 1721
    iget v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragRate:F
    mul-float/2addr v11, v1
    const/4 v12, 0
    invoke-static { v12, v11 }, Ljava/lang/Math;->max(FF)F
    move-result v11
    float-to-double v11, v11
    neg-double v13, v11
    cmpl-double v7, v4, v7
    if-nez v7, :L16
    const-wide/high16 v4, 16368
  :L16
    div-double/2addr v13, v4
  .line 1722
    invoke-static { v9, v10, v13, v14 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    const-wide/high16 v7, 16368
    sub-double v4, v7, v4
    mul-double/2addr v2, v4
    invoke-static { v2, v3, v11, v12 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v2
  .line 1723
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    double-to-int v2, v2
    invoke-interface { v4, v2, v6 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto :L22
  :L17
  .line 1725
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    cmpg-float v3, v2, v11
    if-gez v3, :L18
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    int-to-float v3, v3
    mul-float/2addr v3, v2
    float-to-double v2, v3
    goto :L19
  :L18
    float-to-double v2, v2
  :L19
  .line 1726
    iget v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScreenHeightPixels:I
    div-int/lit8 v4, v4, 2
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getHeight()I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    int-to-double v4, v4
  .line 1727
    iget v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragRate:F
    mul-float/2addr v11, v1
    const/4 v12, 0
    invoke-static { v12, v11 }, Ljava/lang/Math;->min(FF)F
    move-result v11
    neg-float v11, v11
    float-to-double v11, v11
    neg-double v13, v11
    cmpl-double v7, v4, v7
    if-nez v7, :L20
    const-wide/high16 v7, 16368
    goto :L21
  :L20
    move-wide v7, v4
  :L21
    div-double/2addr v13, v7
  .line 1728
    invoke-static { v9, v10, v13, v14 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    const-wide/high16 v7, 16368
    sub-double v4, v7, v4
    mul-double/2addr v2, v4
    invoke-static { v2, v3, v11, v12 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v2
    neg-double v2, v2
  .line 1729
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    double-to-int v2, v2
    invoke-interface { v4, v2, v6 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L22
  .line 1731
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableAutoLoadMore:Z
    if-eqz v2, :L24
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-nez v2, :L24
    iget-boolean v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { v0, v2 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v2
    if-eqz v2, :L24
    const/4 v2, 0
    cmpg-float v1, v1, v2
    if-gez v1, :L24
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v1, v2, :L24
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v1, v2, :L24
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v1, v2, :L24
  .line 1735
    iget-boolean v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenLoading:Z
    if-eqz v1, :L23
    const/4 v1, 0
  .line 1736
    iput-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
  .line 1737
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v2, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    neg-int v2, v2
    invoke-interface { v1, v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
  :L23
    const/4 v1, 0
  .line 1739
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setStateDirectLoading(Z)V
  .line 1743
    iget-object v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    new-instance v2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;
    invoke-direct { v2, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$5;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;)V
    iget v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
    int-to-long v3, v3
    invoke-virtual { v1, v2, v3, v4 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L24
    return-void
.end method

.method protected notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  .registers 6
  .line 1177
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v0, p1, :L3
  .line 1179
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 1180
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  .line 1181
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
  .line 1182
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
  .line 1183
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    if-eqz v1, :L0
  .line 1185
    invoke-interface { v1, p0, v0, p1 }, Lcom/scwang/smart/refresh/layout/listener/OnStateChangedListener;->onStateChanged(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Lcom/scwang/smart/refresh/layout/constant/RefreshState;Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  :L0
    if-eqz v2, :L1
  .line 1188
    invoke-interface { v2, p0, v0, p1 }, Lcom/scwang/smart/refresh/layout/listener/OnStateChangedListener;->onStateChanged(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Lcom/scwang/smart/refresh/layout/constant/RefreshState;Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  :L1
    if-eqz v3, :L2
  .line 1191
    invoke-interface { v3, p0, v0, p1 }, Lcom/scwang/smart/refresh/layout/listener/OnStateChangedListener;->onStateChanged(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Lcom/scwang/smart/refresh/layout/constant/RefreshState;Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  :L2
  .line 1193
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne p1, v0, :L4
    const/4 p1, 0
  .line 1194
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    goto :L4
  :L3
  .line 1196
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq p1, v0, :L4
  .line 1200
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  :L4
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 6
  .line 380
    invoke-super { p0 }, Landroid/view/ViewGroup;->onAttachedToWindow()V
    const/4 v0, 1
  .line 381
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mAttachedToWindow:Z
  .line 384
    invoke-virtual { p0 }, Landroid/view/View;->isInEditMode()Z
    move-result v1
    if-nez v1, :L13
  .line 386
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-nez v1, :L1
  .line 387
    sget-object v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sHeaderCreator:Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshHeaderCreator;
    if-eqz v1, :L1
  .line 388
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-interface { v1, v2, p0 }, Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshHeaderCreator;->createRefreshHeader(Landroid/content/Context;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    move-result-object v1
    if-eqz v1, :L0
  .line 393
    invoke-virtual { p0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setRefreshHeader(Lcom/scwang/smart/refresh/layout/api/RefreshHeader;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    goto :L1
  :L0
  .line 391
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "DefaultRefreshHeaderCreator can not return null"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 396
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/4 v2, 0
    if-nez v1, :L3
  .line 397
    sget-object v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sFooterCreator:Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshFooterCreator;
    if-eqz v0, :L6
  .line 398
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-interface { v0, v1, p0 }, Lcom/scwang/smart/refresh/layout/listener/DefaultRefreshFooterCreator;->createRefreshFooter(Landroid/content/Context;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    move-result-object v0
    if-eqz v0, :L2
  .line 403
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setRefreshFooter(Lcom/scwang/smart/refresh/layout/api/RefreshFooter;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    goto :L6
  :L2
  .line 401
    new-instance v0, Ljava/lang/RuntimeException;
    const-string v1, "DefaultRefreshFooterCreator can not return null"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
  .line 406
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-nez v1, :L5
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
    if-nez v1, :L4
    goto :L5
  :L4
    move v0, v2
  :L5
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  :L6
  .line 409
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-nez v0, :L11
  .line 410
    invoke-virtual { p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->getChildCount()I
    move-result v0
    move v1, v2
  :L7
    if-ge v1, v0, :L11
  .line 411
    invoke-virtual { p0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 412
    iget-object v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v4, :L8
    invoke-interface { v4 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v4
    if-eq v3, v4, :L10
  :L8
    iget-object v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v4, :L9
  .line 413
    invoke-interface { v4 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v4
    if-eq v3, v4, :L10
  :L9
  .line 414
    new-instance v4, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;
    invoke-direct { v4, v3 }, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;-><init>(Landroid/view/View;)V
    iput-object v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
  :L10
    add-int/lit8 v1, v1, 1
    goto :L7
  :L11
  .line 418
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-nez v0, :L12
    const/high16 v0, 16800
  .line 419
    invoke-static { v0 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result v1
  .line 420
    new-instance v3, Landroid/widget/TextView;
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-direct { v3, v4 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const v4, -39424
  .line 421
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setTextColor(I)V
    const/16 v4, 17
  .line 422
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setGravity(I)V
  .line 423
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setTextSize(F)V
  .line 424
    sget v0, Lcom/scwang/smart/refresh/layout/kernel/R$string;->srl_content_empty:I
    invoke-virtual { v3, v0 }, Landroid/widget/TextView;->setText(I)V
  .line 425
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    const/4 v4, -1
    invoke-direct { v0, v4, v4 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;-><init>(II)V
    invoke-super { p0, v3, v2, v0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 426
    new-instance v0, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;
    invoke-direct { v0, v3 }, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;-><init>(Landroid/view/View;)V
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
  .line 427
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0, v1, v1, v1, v1 }, Landroid/view/View;->setPadding(IIII)V
  :L12
  .line 430
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedHeaderViewId:I
    invoke-virtual { p0, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
  .line 431
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedFooterViewId:I
    invoke-virtual { p0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
  .line 433
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    iget-object v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScrollBoundaryDecider:Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;
    invoke-interface { v3, v4 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->setScrollBoundaryDecider(Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;)V
  .line 434
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    iget-boolean v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMoreWhenContentNotFull:Z
    invoke-interface { v3, v4 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->setEnableLoadMoreWhenContentNotFull(Z)V
  .line 435
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    iget-object v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    invoke-interface { v3, v4, v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->setUpComponent(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;Landroid/view/View;Landroid/view/View;)V
  .line 437
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-eqz v0, :L13
  .line 438
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  .line 439
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    iput v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTranslationViewId:I
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTranslationViewId:I
    invoke-interface { v0, v2, v1, v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->moveSpinner(III)V
  :L13
  .line 444
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPrimaryColors:[I
    if-eqz v0, :L15
  .line 445
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v1, :L14
  .line 446
    invoke-interface { v1, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->setPrimaryColors([I)V
  :L14
  .line 448
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L15
  .line 449
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPrimaryColors:[I
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->setPrimaryColors([I)V
  :L15
  .line 454
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-eqz v0, :L16
  .line 455
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V
  :L16
  .line 457
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L17
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v0
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->front:Z
    if-eqz v0, :L17
  .line 458
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V
  :L17
  .line 460
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L18
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v0
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->front:Z
    if-eqz v0, :L18
  .line 461
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V
  :L18
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 7
  .line 716
    invoke-super { p0 }, Landroid/view/ViewGroup;->onDetachedFromWindow()V
    const/4 v0, 0
  .line 717
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mAttachedToWindow:Z
    const/4 v1, 1
  .line 718
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
    const/4 v2, 0
  .line 719
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
  .line 720
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    if-eqz v3, :L0
  .line 722
    invoke-virtual { v3 }, Landroid/animation/Animator;->removeAllListeners()V
  .line 723
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v3 }, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V
  .line 724
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v4, 0
    invoke-virtual { v3, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 725
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v3 }, Landroid/animation/ValueAnimator;->cancel()V
  .line 726
    iput-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
  :L0
  .line 734
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v3, :L1
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v4, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v3, v4, :L1
  .line 735
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v3, p0, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onFinish(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Z)I
  :L1
  .line 737
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v3, :L2
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v4, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v3, v4, :L2
  .line 738
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v3, p0, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onFinish(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;Z)I
  :L2
  .line 740
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-eqz v3, :L3
  .line 741
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    invoke-interface { v3, v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->moveSpinner(IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
  :L3
  .line 743
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v1, v3, :L4
  .line 744
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  :L4
  .line 746
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHandler:Landroid/os/Handler;
    if-eqz v1, :L5
  .line 747
    invoke-virtual { v1, v2 }, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V
  :L5
  .line 756
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    return-void
.end method

.method protected onFinishInflate()V
  .registers 12
  .line 326
    invoke-super { p0 }, Landroid/view/ViewGroup;->onFinishInflate()V
  .line 327
    invoke-super { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v1, 3
    if-gt v0, v1, :L25
    const/4 v2, -1
    const/4 v3, 0
    move v5, v2
    move v4, v3
    move v6, v4
  :L0
    const/4 v7, 2
    const/4 v8, 1
    if-ge v4, v0, :L6
  .line 335
    invoke-super { p0, v4 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v9
  .line 336
    invoke-static { v9 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->isContentView(Landroid/view/View;)Z
    move-result v10
    if-eqz v10, :L2
    if-lt v6, v7, :L1
    if-ne v4, v8, :L2
  :L1
    move v5, v4
    move v6, v7
    goto :L5
  :L2
  .line 339
    instance-of v7, v9, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-nez v7, :L5
    if-ge v6, v8, :L5
    if-lez v4, :L3
    move v6, v8
    goto :L4
  :L3
    move v6, v3
  :L4
    move v5, v4
  :L5
    add-int/lit8 v4, v4, 1
    goto :L0
  :L6
    if-ltz v5, :L10
  .line 348
    new-instance v4, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;
    invoke-super { p0, v5 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-direct { v4, v6 }, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;-><init>(Landroid/view/View;)V
    iput-object v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-ne v5, v8, :L9
    if-ne v0, v1, :L7
    goto :L8
  :L7
    move v7, v2
  :L8
    move v1, v3
    goto :L11
  :L9
    if-ne v0, v7, :L10
    move v1, v2
    move v7, v8
    goto :L11
  :L10
    move v1, v2
    move v7, v1
  :L11
    move v4, v3
  :L12
    if-ge v4, v0, :L24
  .line 360
    invoke-super { p0, v4 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    if-eq v4, v1, :L20
    if-eq v4, v7, :L13
    if-ne v1, v2, :L13
  .line 361
    iget-object v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-nez v6, :L13
    instance-of v6, v5, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    if-eqz v6, :L13
    goto :L20
  :L13
    if-eq v4, v7, :L14
    if-ne v7, v2, :L23
  .line 363
    instance-of v6, v5, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v6, :L23
  :L14
  .line 364
    iget-boolean v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-nez v6, :L16
    iget-boolean v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
    if-nez v6, :L15
    goto :L16
  :L15
    move v6, v3
    goto :L17
  :L16
    move v6, v8
  :L17
    iput-boolean v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 365
    instance-of v6, v5, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v6, :L18
    check-cast v5, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    goto :L19
  :L18
    new-instance v6, Lcom/scwang/smart/refresh/layout/wrapper/RefreshFooterWrapper;
    invoke-direct { v6, v5 }, Lcom/scwang/smart/refresh/layout/wrapper/RefreshFooterWrapper;-><init>(Landroid/view/View;)V
    move-object v5, v6
  :L19
    iput-object v5, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    goto :L23
  :L20
  .line 362
    instance-of v6, v5, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    if-eqz v6, :L21
    check-cast v5, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    goto :L22
  :L21
    new-instance v6, Lcom/scwang/smart/refresh/layout/wrapper/RefreshHeaderWrapper;
    invoke-direct { v6, v5 }, Lcom/scwang/smart/refresh/layout/wrapper/RefreshHeaderWrapper;-><init>(Landroid/view/View;)V
    move-object v5, v6
  :L22
    iput-object v5, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
  :L23
    add-int/lit8 v4, v4, 1
    goto :L12
  :L24
    return-void
  :L25
  .line 329
    new-instance v0, Ljava/lang/RuntimeException;
    const-string/jumbo v1, "\u6700\u591a\u53ea\u652f\u63013\u4e2a\u5b50View\uff0cMost only support three sub view"
    invoke-direct { v0, v1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method protected onLayout(ZIIII)V
  .registers 15
  .line 626
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingLeft()I
    move-result p1
  .line 627
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingTop()I
    move-result p2
  .line 628
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingBottom()I
  .line 630
    invoke-super { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result p3
    const/4 p4, 0
    move p5, p4
  :L0
    if-ge p5, p3, :L29
  .line 631
    invoke-super { p0, p5 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 633
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v1
    const/16 v2, 8
    if-eq v1, v2, :L28
    sget v1, Lcom/scwang/smart/refresh/layout/kernel/R$id;->srl_tag:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v1
    const-string v2, "GONE"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
    goto/16 :L28
  :L1
  .line 637
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    const/4 v2, 1
    if-eqz v1, :L7
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v1
    if-ne v1, v0, :L7
  .line 638
    invoke-virtual { p0 }, Landroid/view/View;->isInEditMode()Z
    move-result v1
    if-eqz v1, :L2
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePreviewInEditMode:Z
    if-eqz v1, :L2
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    invoke-virtual { p0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v1
    if-eqz v1, :L2
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v1, :L2
    move v1, v2
    goto :L3
  :L2
    move v1, p4
  :L3
  .line 639
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v3
  .line 640
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
  .line 641
    instance-of v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v5, :L4
    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;
    goto :L5
  :L4
    sget-object v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sDefaultMarginLP:Landroid/view/ViewGroup$MarginLayoutParams;
  :L5
  .line 642
    iget v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr v5, p1
  .line 643
    iget v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v4, p2
  .line 644
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v6
    add-int/2addr v6, v5
  .line 645
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
    add-int/2addr v7, v4
    if-eqz v1, :L6
  .line 646
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableHeaderTranslationContent:Z
    iget-object v8, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-virtual { p0, v1, v8 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableTranslationContent(ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
    move-result v1
    if-eqz v1, :L6
  .line 647
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    add-int/2addr v4, v1
    add-int/2addr v7, v1
  :L6
  .line 651
    invoke-virtual { v3, v5, v4, v6, v7 }, Landroid/view/View;->layout(IIII)V
  :L7
  .line 653
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v1, :L13
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v1
    if-ne v1, v0, :L13
  .line 654
    invoke-virtual { p0 }, Landroid/view/View;->isInEditMode()Z
    move-result v1
    if-eqz v1, :L8
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePreviewInEditMode:Z
    if-eqz v1, :L8
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    invoke-virtual { p0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v1
    if-eqz v1, :L8
    move v1, v2
    goto :L9
  :L8
    move v1, p4
  :L9
  .line 655
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v3
  .line 656
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
  .line 657
    instance-of v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v5, :L10
    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;
    goto :L11
  :L10
    sget-object v4, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sDefaultMarginLP:Landroid/view/ViewGroup$MarginLayoutParams;
  :L11
  .line 658
    iget v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
  .line 659
    iget v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iget v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderInsetStart:I
    add-int/2addr v4, v6
  .line 660
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v6
    add-int/2addr v6, v5
  .line 661
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
    add-int/2addr v7, v4
    if-nez v1, :L12
  .line 663
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v1
    sget-object v8, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v1, v8, :L12
  .line 664
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    sub-int/2addr v4, v1
    sub-int/2addr v7, v1
  :L12
  .line 673
    invoke-virtual { v3, v5, v4, v6, v7 }, Landroid/view/View;->layout(IIII)V
  :L13
  .line 675
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v1, :L28
    invoke-interface { v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v1
    if-ne v1, v0, :L28
  .line 676
    invoke-virtual { p0 }, Landroid/view/View;->isInEditMode()Z
    move-result v0
    if-eqz v0, :L14
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePreviewInEditMode:Z
    if-eqz v0, :L14
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v0
    if-eqz v0, :L14
    goto :L15
  :L14
    move v2, p4
  :L15
  .line 677
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v0
  .line 678
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 679
    instance-of v3, v1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v3, :L16
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;
    goto :L17
  :L16
    sget-object v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sDefaultMarginLP:Landroid/view/ViewGroup$MarginLayoutParams;
  :L17
  .line 680
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v3
  .line 681
    iget v4, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
  .line 682
    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v6
    add-int/2addr v5, v6
    iget v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterInsetStart:I
    sub-int/2addr v5, v6
  .line 683
    iget-boolean v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-eqz v6, :L20
    iget-boolean v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreDataEffective:Z
    if-eqz v6, :L20
    iget-boolean v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    if-eqz v6, :L20
    iget-object v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-eqz v6, :L20
    iget-object v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
  .line 684
    invoke-interface { v6 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v6
    sget-object v7, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v6, v7, :L20
    iget-boolean v6, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 685
    invoke-virtual { p0, v6 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v6
    if-eqz v6, :L20
  .line 686
    iget-object v5, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v5 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v5
  .line 687
    invoke-virtual { v5 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v6
  .line 688
    instance-of v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v7, :L18
    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;
    iget v6, v6, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    goto :L19
  :L18
    move v6, p4
  :L19
    add-int v7, p2, p2
    add-int/2addr v7, v6
  .line 689
    invoke-virtual { v5 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v5
    add-int/2addr v5, v7
  :L20
  .line 692
    sget-object v6, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v3, v6, :L21
  .line 693
    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterInsetStart:I
    sub-int v5, v1, v2
    goto :L27
  :L21
    if-nez v2, :L25
  .line 694
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->FixedFront:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-eq v3, v1, :L25
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->FixedBehind:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v3, v1, :L22
    goto :L25
  :L22
  .line 698
    iget-boolean v1, v3, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    if-eqz v1, :L27
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gez v1, :L27
  .line 699
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { p0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v1
    if-eqz v1, :L23
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    neg-int v1, v1
    goto :L24
  :L23
    move v1, p4
  :L24
    invoke-static { v1, p4 }, Ljava/lang/Math;->max(II)I
    move-result v1
    goto :L26
  :L25
  .line 697
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
  :L26
    sub-int/2addr v5, v1
  :L27
  .line 702
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    add-int/2addr v1, v4
  .line 703
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    add-int/2addr v2, v5
  .line 704
    invoke-virtual { v0, v4, v5, v1, v2 }, Landroid/view/View;->layout(IIII)V
  :L28
    add-int/lit8 p5, p5, 1
    goto/16 :L0
  :L29
    return-void
.end method

.method protected onMeasure(II)V
  .registers 20
    move-object/from16 v0, p0
    move/from16 v1, p1
    move/from16 v2, p2
  .line 479
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->isInEditMode()Z
    move-result v3
    if-eqz v3, :L0
    iget-boolean v3, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePreviewInEditMode:Z
    if-eqz v3, :L0
    const/4 v3, 1
    goto :L1
  :L0
    const/4 v3, 0
  :L1
  .line 481
    invoke-super/range { p0 .. p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v6
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
  :L2
    if-ge v7, v6, :L49
  .line 482
    invoke-super { v0, v7 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v10
  .line 484
    invoke-virtual { v10 }, Landroid/view/View;->getVisibility()I
    move-result v11
    const/16 v12, 8
    if-eq v11, v12, :L48
    sget v11, Lcom/scwang/smart/refresh/layout/kernel/R$id;->srl_tag:I
    invoke-virtual { v10, v11 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v11
    const-string v12, "GONE"
    invoke-virtual { v12, v11 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v11
    if-eqz v11, :L3
    goto/16 :L48
  :L3
  .line 488
    iget-object v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v11, :L20
    invoke-interface { v11 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v11
    if-ne v11, v10, :L20
  .line 489
    iget-object v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v11 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v11
  .line 490
    invoke-virtual { v11 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v12
  .line 491
    instance-of v14, v12, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v14, :L4
    move-object v14, v12
    check-cast v14, Landroid/view/ViewGroup$MarginLayoutParams;
    goto :L5
  :L4
    sget-object v14, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sDefaultMarginLP:Landroid/view/ViewGroup$MarginLayoutParams;
  :L5
  .line 492
    iget v4, v14, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    iget v13, v14, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v4, v13
    iget v13, v12, Landroid/view/ViewGroup$LayoutParams;->width:I
    invoke-static { v1, v4, v13 }, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I
    move-result v4
  .line 493
    iget v13, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
  .line 495
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget v5, v5, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->ordinal:I
    sget-object v15, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlLayoutUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget v15, v15, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->ordinal:I
    if-ge v5, v15, :L10
  .line 496
    iget v5, v12, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-lez v5, :L7
  .line 497
    iget v5, v12, Landroid/view/ViewGroup$LayoutParams;->height:I
    iget v13, v14, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v5, v13
    iget v13, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v5, v13
  .line 498
    iget-object v13, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    sget-object v15, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlExactUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-virtual { v13, v15 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->canReplaceWith(Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
    move-result v13
    if-eqz v13, :L6
  .line 499
    iget v12, v12, Landroid/view/ViewGroup$LayoutParams;->height:I
    iget v13, v14, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v12, v13
    iget v13, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v12, v13
    iput v12, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
  .line 500
    sget-object v12, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlExactUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object v12, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  :L6
    move v13, v5
    goto :L10
  :L7
  .line 502
    iget v5, v12, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/4 v12, -2
    if-ne v5, v12, :L10
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v5 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v5
    sget-object v12, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v5, v12, :L8
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget-boolean v5, v5, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    if-nez v5, :L10
  :L8
  .line 503
    invoke-static/range { p2 .. p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v5
    iget v12, v14, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    sub-int/2addr v5, v12
    iget v12, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    sub-int/2addr v5, v12
    const/4 v12, 0
    invoke-static { v5, v12 }, Ljava/lang/Math;->max(II)I
    move-result v5
    const/high16 v12, -32768
  .line 504
    invoke-static { v5, v12 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v15
    invoke-virtual { v11, v4, v15 }, Landroid/view/View;->measure(II)V
  .line 505
    invoke-virtual { v11 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v12
    if-lez v12, :L10
    if-eq v12, v5, :L9
  .line 508
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    sget-object v13, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlWrapUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-virtual { v5, v13 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->canReplaceWith(Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
    move-result v5
    if-eqz v5, :L9
  .line 509
    iget v5, v14, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v12, v5
    iget v5, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v12, v5
    iput v12, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
  .line 510
    sget-object v5, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlWrapUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  :L9
    const/4 v13, -1
  :L10
  .line 516
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v5 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v5
    sget-object v12, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v5, v12, :L11
  .line 517
    invoke-static/range { p2 .. p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v13
    const/4 v5, -1
    const/4 v12, 0
    goto :L16
  :L11
  .line 518
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v5 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v5
    iget-boolean v5, v5, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    if-eqz v5, :L14
    if-nez v3, :L14
  .line 519
    iget-boolean v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    invoke-virtual { v0, v5 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v5
    if-eqz v5, :L12
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    goto :L13
  :L12
    const/4 v5, 0
  :L13
    const/4 v12, 0
    invoke-static { v12, v5 }, Ljava/lang/Math;->max(II)I
    move-result v13
    goto :L15
  :L14
    const/4 v12, 0
  :L15
    const/4 v5, -1
  :L16
    if-eq v13, v5, :L17
  .line 523
    iget v5, v14, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    sub-int/2addr v13, v5
    iget v5, v14, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    sub-int/2addr v13, v5
    invoke-static { v13, v12 }, Ljava/lang/Math;->max(II)I
    move-result v5
    const/high16 v12, 16384
    invoke-static { v5, v12 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v5
    invoke-virtual { v11, v4, v5 }, Landroid/view/View;->measure(II)V
  :L17
  .line 526
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget-boolean v4, v4, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    if-nez v4, :L19
  .line 527
    iget v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    const/high16 v5, 16672
    cmpg-float v12, v4, v5
    if-gez v12, :L18
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    int-to-float v5, v5
    mul-float/2addr v4, v5
  :L18
  .line 528
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-virtual { v5 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified()Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    move-result-object v5
    iput-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 529
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    iget-object v12, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v13, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    float-to-int v4, v4
    invoke-interface { v5, v12, v13, v4 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onInitialized(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
  :L19
    if-eqz v3, :L20
  .line 532
    iget-boolean v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    invoke-virtual { v0, v4 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v4
    if-eqz v4, :L20
  .line 533
    invoke-virtual { v11 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v4
    add-int/2addr v8, v4
  .line 534
    invoke-virtual { v11 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    add-int/2addr v9, v4
  :L20
  .line 538
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v4, :L36
    invoke-interface { v4 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v4
    if-ne v4, v10, :L36
  .line 539
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v4 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v4
  .line 540
    invoke-virtual { v4 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
  .line 541
    instance-of v11, v5, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v11, :L21
    move-object v11, v5
    check-cast v11, Landroid/view/ViewGroup$MarginLayoutParams;
    goto :L22
  :L21
    sget-object v11, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sDefaultMarginLP:Landroid/view/ViewGroup$MarginLayoutParams;
  :L22
  .line 542
    iget v12, v11, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    iget v13, v11, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v12, v13
    iget v13, v5, Landroid/view/ViewGroup$LayoutParams;->width:I
    invoke-static { v1, v12, v13 }, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I
    move-result v12
  .line 543
    iget v13, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
  .line 545
    iget-object v14, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget v14, v14, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->ordinal:I
    sget-object v15, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlLayoutUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget v15, v15, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->ordinal:I
    if-ge v14, v15, :L26
  .line 546
    iget v14, v5, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-lez v14, :L23
  .line 547
    iget v13, v5, Landroid/view/ViewGroup$LayoutParams;->height:I
    iget v14, v11, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v13, v14
    iget v14, v11, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v13, v14
  .line 548
    iget-object v14, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    sget-object v15, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlExactUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-virtual { v14, v15 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->canReplaceWith(Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
    move-result v14
    if-eqz v14, :L26
  .line 549
    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->height:I
    iget v14, v11, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v5, v14
    iget v14, v11, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v5, v14
    iput v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
  .line 550
    sget-object v5, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlExactUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    goto :L26
  :L23
  .line 552
    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/4 v14, -2
    if-ne v5, v14, :L26
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v5 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v5
    sget-object v14, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v5, v14, :L24
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget-boolean v5, v5, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    if-nez v5, :L26
  :L24
  .line 553
    invoke-static/range { p2 .. p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v5
    iget v14, v11, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    sub-int/2addr v5, v14
    iget v14, v11, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    sub-int/2addr v5, v14
    const/4 v14, 0
    invoke-static { v5, v14 }, Ljava/lang/Math;->max(II)I
    move-result v5
    const/high16 v14, -32768
  .line 554
    invoke-static { v5, v14 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v14
    invoke-virtual { v4, v12, v14 }, Landroid/view/View;->measure(II)V
  .line 555
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v14
    if-lez v14, :L26
    if-eq v14, v5, :L25
  .line 558
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    sget-object v13, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlWrapUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-virtual { v5, v13 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->canReplaceWith(Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
    move-result v5
    if-eqz v5, :L25
  .line 559
    iget v5, v11, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v14, v5
    iget v5, v11, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v14, v5
    iput v14, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
  .line 560
    sget-object v5, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->XmlWrapUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  :L25
    const/4 v5, -1
    goto :L27
  :L26
    move v5, v13
  :L27
  .line 566
    iget-object v13, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v13 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v13
    sget-object v14, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne v13, v14, :L29
  .line 567
    invoke-static/range { p2 .. p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v5
  :L28
    const/4 v13, 0
    goto :L32
  :L29
  .line 568
    iget-object v13, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v13 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object v13
    iget-boolean v13, v13, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    if-eqz v13, :L28
    if-nez v3, :L28
  .line 569
    iget-boolean v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { v0, v5 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v5
    if-eqz v5, :L30
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    neg-int v5, v5
    goto :L31
  :L30
    const/4 v5, 0
  :L31
    const/4 v13, 0
    invoke-static { v13, v5 }, Ljava/lang/Math;->max(II)I
    move-result v5
  :L32
    const/4 v14, -1
    if-eq v5, v14, :L33
  .line 573
    iget v14, v11, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    sub-int/2addr v5, v14
    iget v11, v11, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    sub-int/2addr v5, v11
    invoke-static { v5, v13 }, Ljava/lang/Math;->max(II)I
    move-result v5
    const/high16 v11, 16384
    invoke-static { v5, v11 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v5
    invoke-virtual { v4, v12, v5 }, Landroid/view/View;->measure(II)V
  :L33
  .line 576
    iget-object v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget-boolean v5, v5, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    if-nez v5, :L35
  .line 577
    iget v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    const/high16 v11, 16672
    cmpg-float v11, v5, v11
    if-gez v11, :L34
    iget v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    int-to-float v11, v11
    mul-float/2addr v5, v11
  :L34
  .line 578
    iget-object v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-virtual { v11 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified()Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    move-result-object v11
    iput-object v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 579
    iget-object v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    iget-object v12, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v14, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    float-to-int v5, v5
    invoke-interface { v11, v12, v14, v5 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onInitialized(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
  :L35
    if-eqz v3, :L37
  .line 582
    iget-boolean v5, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { v0, v5 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v5
    if-eqz v5, :L37
  .line 583
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v5
    add-int/2addr v8, v5
  .line 584
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    add-int/2addr v9, v4
    goto :L37
  :L36
    const/4 v13, 0
  :L37
  .line 588
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-eqz v4, :L48
    invoke-interface { v4 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v4
    if-ne v4, v10, :L48
  .line 589
    iget-object v4, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v4 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v4
  .line 590
    invoke-virtual { v4 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
  .line 591
    instance-of v10, v5, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v10, :L38
    move-object v10, v5
    check-cast v10, Landroid/view/ViewGroup$MarginLayoutParams;
    goto :L39
  :L38
    sget-object v10, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sDefaultMarginLP:Landroid/view/ViewGroup$MarginLayoutParams;
  :L39
  .line 592
    iget-object v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v11, :L40
    iget-boolean v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    invoke-virtual { v0, v11 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v11
    if-eqz v11, :L40
    iget-boolean v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableHeaderTranslationContent:Z
    iget-object v12, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-virtual { v0, v11, v12 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableTranslationContent(ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
    move-result v11
    if-eqz v11, :L40
    const/4 v12, 1
    goto :L41
  :L40
    move v12, v13
  :L41
  .line 593
    iget-object v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v11, :L42
    iget-boolean v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { v0, v11 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v11
    if-eqz v11, :L42
    iget-boolean v11, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterTranslationContent:Z
    iget-object v14, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-virtual { v0, v11, v14 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableTranslationContent(ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
    move-result v11
    if-eqz v11, :L42
    const/4 v11, 1
    goto :L43
  :L42
    move v11, v13
  :L43
  .line 595
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getPaddingLeft()I
    move-result v14
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getPaddingRight()I
    move-result v15
    add-int/2addr v14, v15
    iget v15, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr v14, v15
    iget v15, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v14, v15
    iget v15, v5, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 594
    invoke-static { v1, v14, v15 }, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I
    move-result v14
  .line 597
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getPaddingTop()I
    move-result v15
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getPaddingBottom()I
    move-result v16
    add-int v15, v15, v16
    iget v13, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v15, v13
    iget v13, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v15, v13
    if-eqz v3, :L44
    if-eqz v12, :L44
  .line 598
    iget v12, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    goto :L45
  :L44
    const/4 v12, 0
  :L45
    add-int/2addr v15, v12
    if-eqz v3, :L46
    if-eqz v11, :L46
  .line 599
    iget v12, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    goto :L47
  :L46
    const/4 v12, 0
  :L47
    add-int/2addr v15, v12
    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 596
    invoke-static { v2, v15, v5 }, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I
    move-result v5
  .line 600
    invoke-virtual { v4, v14, v5 }, Landroid/view/View;->measure(II)V
  .line 601
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v5
    iget v11, v10, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr v5, v11
    iget v11, v10, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v5, v11
    add-int/2addr v8, v5
  .line 602
    invoke-virtual { v4 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    iget v5, v10, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    add-int/2addr v4, v5
    iget v5, v10, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v4, v5
    add-int/2addr v9, v4
  :L48
    add-int/lit8 v7, v7, 1
    goto/16 :L2
  :L49
  .line 605
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getPaddingLeft()I
    move-result v3
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getPaddingRight()I
    move-result v4
    add-int/2addr v3, v4
    add-int/2addr v8, v3
  .line 606
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getPaddingTop()I
    move-result v3
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getPaddingBottom()I
    move-result v4
    add-int/2addr v3, v4
    add-int/2addr v9, v3
  .line 608
    invoke-super/range { p0 .. p0 }, Landroid/view/ViewGroup;->getSuggestedMinimumWidth()I
    move-result v3
    invoke-static { v8, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-static { v3, v1 }, Landroid/view/View;->resolveSize(II)I
    move-result v1
  .line 609
    invoke-super/range { p0 .. p0 }, Landroid/view/ViewGroup;->getSuggestedMinimumHeight()I
    move-result v3
    invoke-static { v9, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-static { v3, v2 }, Landroid/view/View;->resolveSize(II)I
    move-result v2
  .line 607
    invoke-super { v0, v1, v2 }, Landroid/view/ViewGroup;->setMeasuredDimension(II)V
  .line 611
    invoke-virtual/range { p0 .. p0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    iput v1, v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastTouchX:F
    return-void
.end method

.method public onNestedFling(Landroid/view/View;FFZ)Z
  .registers 5
  .line 1913
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedChild:Landroidx/core/view/NestedScrollingChildHelper;
    invoke-virtual { p1, p2, p3, p4 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedFling(FFZ)Z
    move-result p1
    return p1
.end method

.method public onNestedPreFling(Landroid/view/View;FF)Z
  .registers 4
  .line 1908
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    if-eqz p1, :L0
    const/4 p1, 0
    cmpl-float p1, p3, p1
    if-gtz p1, :L2
  :L0
    neg-float p1, p3
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->startFlingIfNeed(F)Z
    move-result p1
    if-nez p1, :L2
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedChild:Landroidx/core/view/NestedScrollingChildHelper;
    invoke-virtual { p1, p2, p3 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedPreFling(FF)Z
    move-result p1
    if-eqz p1, :L1
    goto :L2
  :L1
    const/4 p1, 0
    goto :L3
  :L2
    const/4 p1, 1
  :L3
    return p1
.end method

.method public onNestedPreScroll(Landroid/view/View;II[I)V
  .registers 7
  .line 1848
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    mul-int v0, p3, p1
    const/4 v1, 0
    if-lez v0, :L2
  .line 1849
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    if-le p1, v0, :L0
  .line 1850
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
  .line 1851
    iput v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    move v1, p1
    goto :L1
  :L0
  .line 1854
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    sub-int/2addr p1, p3
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    move v1, p3
  :L1
  .line 1856
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    int-to-float p1, p1
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->moveSpinnerInfinitely(F)V
    goto :L3
  :L2
    if-lez p3, :L3
  .line 1857
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    if-eqz v0, :L3
    sub-int/2addr p1, p3
  .line 1859
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    int-to-float p1, p1
  .line 1860
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->moveSpinnerInfinitely(F)V
    move v1, p3
  :L3
  .line 1864
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedChild:Landroidx/core/view/NestedScrollingChildHelper;
    sub-int/2addr p3, v1
    const/4 v0, 0
    invoke-virtual { p1, p2, p3, p4, v0 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedPreScroll(II[I[I)Z
    const/4 p1, 1
  .line 1865
    aget p2, p4, p1
    add-int/2addr p2, v1
    aput p2, p4, p1
    return-void
.end method

.method public onNestedScroll(Landroid/view/View;IIII)V
  .registers 12
  .line 1872
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedChild:Landroidx/core/view/NestedScrollingChildHelper;
    iget-object v5, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mParentOffsetInWindow:[I
    move v1, p2
    move v2, p3
    move v3, p4
    move v4, p5
    invoke-virtual/range { v0 .. v5 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedScroll(IIII[I)Z
    move-result p1
  .line 1879
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mParentOffsetInWindow:[I
    const/4 p4, 1
    aget p2, p2, p4
    add-int/2addr p5, p2
    if-gez p5, :L1
  .line 1880
    iget-boolean p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    if-nez p2, :L0
    iget-boolean p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-eqz p2, :L1
  :L0
    iget p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    if-nez p2, :L3
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScrollBoundaryDecider:Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;
    if-eqz p2, :L3
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v0
    invoke-interface { p2, v0 }, Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;->canRefresh(Landroid/view/View;)Z
    move-result p2
    if-nez p2, :L3
  :L1
    if-lez p5, :L8
    iget-boolean p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-nez p2, :L2
    iget-boolean p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-eqz p2, :L8
  :L2
    iget p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    if-nez p2, :L3
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScrollBoundaryDecider:Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;
    if-eqz p2, :L3
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
  .line 1881
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v0
    invoke-interface { p2, v0 }, Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;->canLoadMore(Landroid/view/View;)Z
    move-result p2
    if-eqz p2, :L8
  :L3
  .line 1882
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq p2, v0, :L4
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean p2, p2, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isOpening:Z
    if-eqz p2, :L7
  :L4
  .line 1887
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    if-lez p5, :L5
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    goto :L6
  :L5
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  :L6
    invoke-interface { p2, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    if-nez p1, :L7
  .line 1890
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    if-eqz p1, :L7
  .line 1893
    invoke-interface { p1, p4 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L7
  .line 1897
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    sub-int/2addr p1, p5
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    int-to-float p1, p1
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->moveSpinnerInfinitely(F)V
  :L8
  .line 1900
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
    if-eqz p1, :L9
    if-gez p3, :L9
    const/4 p1, 0
  .line 1901
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
  :L9
    return-void
.end method

.method public onNestedScrollAccepted(Landroid/view/View;Landroid/view/View;I)V
  .registers 5
  .line 1830
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedParent:Landroidx/core/view/NestedScrollingParentHelper;
    invoke-virtual { v0, p1, p2, p3 }, Landroidx/core/view/NestedScrollingParentHelper;->onNestedScrollAccepted(Landroid/view/View;Landroid/view/View;I)V
  .line 1832
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedChild:Landroidx/core/view/NestedScrollingChildHelper;
    and-int/lit8 p2, p3, 2
    invoke-virtual { p1, p2 }, Landroidx/core/view/NestedScrollingChildHelper;->startNestedScroll(I)Z
  .line 1834
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
    const/4 p1, 1
  .line 1835
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedInProgress:Z
    const/4 p1, 0
  .line 1837
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->interceptAnimatorByAction(I)Z
    return-void
.end method

.method public onStartNestedScroll(Landroid/view/View;Landroid/view/View;I)Z
  .registers 4
  .line 1822
    invoke-virtual { p0 }, Landroid/view/View;->isEnabled()Z
    move-result p1
    if-eqz p1, :L1
    invoke-virtual { p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isNestedScrollingEnabled()Z
    move-result p1
    if-eqz p1, :L1
    and-int/lit8 p1, p3, 2
    if-eqz p1, :L1
  .line 1823
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-nez p1, :L0
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    if-nez p1, :L0
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-eqz p1, :L1
  :L0
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    return p1
.end method

.method public onStopNestedScroll(Landroid/view/View;)V
  .registers 3
  .line 1918
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedParent:Landroidx/core/view/NestedScrollingParentHelper;
    invoke-virtual { v0, p1 }, Landroidx/core/view/NestedScrollingParentHelper;->onStopNestedScroll(Landroid/view/View;)V
    const/4 p1, 0
  .line 1919
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedInProgress:Z
  .line 1922
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mTotalUnconsumed:I
  .line 1923
    invoke-virtual { p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->overSpinner()V
  .line 1925
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedChild:Landroidx/core/view/NestedScrollingChildHelper;
    invoke-virtual { p1 }, Landroidx/core/view/NestedScrollingChildHelper;->stopNestedScroll()V
    return-void
.end method

.method protected overSpinner()V
  .registers 5
  .line 1601
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->TwoLevel:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L1
  .line 1603
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mCurrentVelocity:I
    const/16 v1, -1000
    if-le v0, v1, :L0
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    invoke-virtual { p0 }, Landroid/view/View;->getHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    if-le v0, v1, :L0
  .line 1604
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    invoke-virtual { p0 }, Landroid/view/View;->getHeight()I
    move-result v1
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    move-result-object v0
    if-eqz v0, :L15
  .line 1606
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFloorDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    goto/16 :L15
  :L0
  .line 1608
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mIsBeingDragged:Z
    if-eqz v0, :L15
  .line 1609
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->finishTwoLevel()Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto/16 :L15
  :L1
  .line 1611
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    const/4 v2, 0
    if-eq v0, v1, :L13
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreDataEffective:Z
    if-eqz v0, :L2
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gez v0, :L2
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 1612
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v0
    if-eqz v0, :L2
    goto/16 :L13
  :L2
  .line 1618
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L4
  .line 1619
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    if-le v0, v1, :L3
  .line 1620
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    goto/16 :L15
  :L3
    if-gez v0, :L15
  .line 1622
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    invoke-interface { v0, v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    goto/16 :L15
  :L4
  .line 1624
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L5
  .line 1625
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullDownCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto/16 :L15
  :L5
  .line 1626
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L6
  .line 1627
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->PullUpCanceled:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto/16 :L15
  :L6
  .line 1628
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToRefresh:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L7
  .line 1629
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto/16 :L15
  :L7
  .line 1630
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToLoad:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L8
  .line 1631
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto :L15
  :L8
  .line 1632
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->ReleaseToTwoLevel:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L9
  .line 1633
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->TwoLevelReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->setState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    goto :L15
  :L9
  .line 1634
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->RefreshReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L10
  .line 1635
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L15
  .line 1636
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    goto :L15
  :L10
  .line 1638
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L11
  .line 1639
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->reboundAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L15
  .line 1640
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    neg-int v1, v1
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    goto :L15
  :L11
  .line 1642
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadFinish:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L12
    goto :L15
  :L12
  .line 1648
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-eqz v0, :L15
  .line 1649
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    invoke-interface { v0, v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    goto :L15
  :L13
  .line 1613
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    neg-int v3, v1
    if-ge v0, v3, :L14
  .line 1614
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    neg-int v1, v1
    invoke-interface { v0, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    goto :L15
  :L14
    if-lez v0, :L15
  .line 1616
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    invoke-interface { v0, v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
  :L15
    return-void
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
  .registers 3
  .line 1083
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getScrollableView()Landroid/view/View;
    move-result-object v0
  .line 1085
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->isNestedScrollingEnabled(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1086
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableDisallowIntercept:Z
  .line 1087
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->requestDisallowInterceptTouchEvent(Z)V
  :L0
    return-void
.end method

.method public resetNoMoreData()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
    const/4 v0, 0
  .line 2888
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setNoMoreData(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object v0
    return-object v0
.end method

.method public setDisableContentWhenLoading(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2525
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenLoading:Z
    return-object p0
.end method

.method public setDisableContentWhenRefresh(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2513
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDisableContentWhenRefresh:Z
    return-object p0
.end method

.method public setDragRate(F)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2169
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mDragRate:F
    return-object p0
.end method

.method public setEnableAutoLoadMore(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2317
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableAutoLoadMore:Z
    return-object p0
.end method

.method public setEnableClipFooterWhenFixedBehind(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2428
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableClipFooterWhenFixedBehind:Z
    return-object p0
.end method

.method public setEnableClipHeaderWhenFixedBehind(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2416
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableClipHeaderWhenFixedBehind:Z
    return-object p0
.end method

.method public setEnableFooterFollowWhenNoMoreData(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2404
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    return-object p0
.end method

.method public setEnableFooterTranslationContent(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2304
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterTranslationContent:Z
    const/4 p1, 1
  .line 2305
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualFooterTranslationContent:Z
    return-object p0
.end method

.method public setEnableHeaderTranslationContent(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2291
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableHeaderTranslationContent:Z
    const/4 p1, 1
  .line 2292
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualHeaderTranslationContent:Z
    return-object p0
.end method

.method public setEnableLoadMore(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 3
    const/4 v0, 1
  .line 2267
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
  .line 2268
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    return-object p0
.end method

.method public setEnableLoadMoreWhenContentNotFull(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 3
  .line 2377
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMoreWhenContentNotFull:Z
  .line 2378
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-eqz v0, :L0
  .line 2379
    invoke-interface { v0, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->setEnableLoadMoreWhenContentNotFull(Z)V
  :L0
    return-object p0
.end method

.method public setEnableNestedScroll(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2440
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setNestedScrollingEnabled(Z)V
    return-object p0
.end method

.method public setEnableOverScrollBounce(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2329
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollBounce:Z
    return-object p0
.end method

.method public setEnableOverScrollDrag(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2392
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    return-object p0
.end method

.method public setEnablePureScrollMode(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2341
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnablePureScrollMode:Z
    return-object p0
.end method

.method public setEnableRefresh(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2279
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    return-object p0
.end method

.method public setEnableScrollContentWhenLoaded(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2353
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableScrollContentWhenLoaded:Z
    return-object p0
.end method

.method public setEnableScrollContentWhenRefreshed(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2365
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableScrollContentWhenRefreshed:Z
    return-object p0
.end method

.method public setFixedFooterViewId(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2460
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedFooterViewId:I
    return-object p0
.end method

.method public setFixedHeaderViewId(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2450
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedHeaderViewId:I
    return-object p0
.end method

.method public setFooterHeight(F)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2066
    invoke-static { p1 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setFooterHeightPx(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    return-object p1
.end method

.method public setFooterHeightPx(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 8
  .line 2076
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    if-ne p1, v0, :L0
    return-object p0
  :L0
  .line 2079
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->CodeExact:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->canReplaceWith(Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
    move-result v0
    if-eqz v0, :L7
  .line 2080
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
  .line 2081
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz p1, :L6
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mAttachedToWindow:Z
    if-eqz p1, :L6
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget-boolean p1, p1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    if-eqz p1, :L6
  .line 2082
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object p1
  .line 2083
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-eq p1, v0, :L4
    iget-boolean v0, p1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    if-nez v0, :L4
  .line 2092
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v0
  .line 2093
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 2094
    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v2, :L1
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;
    goto :L2
  :L1
    sget-object v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sDefaultMarginLP:Landroid/view/ViewGroup$MarginLayoutParams;
  :L2
  .line 2095
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    const/high16 v3, 16384
    invoke-static { v2, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 2096
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    sub-int/2addr v4, v5
    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    sub-int/2addr v4, v5
    const/4 v5, 0
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    invoke-static { v4, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/View;->measure(II)V
  .line 2097
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
  .line 2098
    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v3
    add-int/2addr v1, v3
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterInsetStart:I
    sub-int/2addr v1, v3
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-eq p1, v3, :L3
    iget v5, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
  :L3
    sub-int/2addr v1, v5
  .line 2099
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p1
    add-int/2addr p1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v3
    add-int/2addr v3, v1
    invoke-virtual { v0, v2, v1, p1, v3 }, Landroid/view/View;->layout(IIII)V
  :L4
  .line 2101
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    const/high16 v0, 16672
    cmpg-float v0, p1, v0
    if-gez v0, :L5
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    int-to-float v0, v0
    mul-float/2addr p1, v0
  :L5
  .line 2102
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->CodeExact:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 2103
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    float-to-int p1, p1
    invoke-interface { v0, v1, v2, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onInitialized(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
    goto :L7
  :L6
  .line 2105
    sget-object p1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->CodeExactUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  :L7
    return-object p0
.end method

.method public setFooterInsetStart(F)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2144
    invoke-static { p1 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterInsetStart:I
    return-object p0
.end method

.method public setFooterInsetStartPx(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2156
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterInsetStart:I
    return-object p0
.end method

.method public setFooterMaxDragRate(F)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 5
  .line 2201
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
  .line 2202
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L1
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mAttachedToWindow:Z
    if-eqz v1, :L1
    const/high16 v1, 16672
    cmpg-float v1, p1, v1
    if-gez v1, :L0
  .line 2203
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    int-to-float v1, v1
    mul-float/2addr p1, v1
  :L0
  .line 2204
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    float-to-int p1, p1
    invoke-interface { v0, v1, v2, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onInitialized(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
    goto :L2
  :L1
  .line 2206
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-virtual { p1 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->unNotify()Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    move-result-object p1
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  :L2
    return-object p0
.end method

.method public setFooterTranslationViewId(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2480
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTranslationViewId:I
    return-object p0
.end method

.method public setFooterTriggerRate(F)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2231
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterTriggerRate:F
    return-object p0
.end method

.method public setHeaderHeight(F)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2014
    invoke-static { p1 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setHeaderHeightPx(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    return-object p1
.end method

.method public setHeaderHeightPx(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 8
  .line 2024
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    if-ne p1, v0, :L0
    return-object p0
  :L0
  .line 2027
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->CodeExact:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->canReplaceWith(Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
    move-result v0
    if-eqz v0, :L7
  .line 2028
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
  .line 2029
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz p1, :L6
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mAttachedToWindow:Z
    if-eqz p1, :L6
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iget-boolean p1, p1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->notified:Z
    if-eqz p1, :L6
  .line 2030
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object p1
  .line 2031
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->MatchLayout:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-eq p1, v0, :L4
    iget-boolean v0, p1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->scale:Z
    if-nez v0, :L4
  .line 2039
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v0
  .line 2040
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 2041
    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v2, :L1
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;
    goto :L2
  :L1
    sget-object v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->sDefaultMarginLP:Landroid/view/ViewGroup$MarginLayoutParams;
  :L2
  .line 2042
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    const/high16 v3, 16384
    invoke-static { v2, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 2043
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    sub-int/2addr v4, v5
    iget v5, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    sub-int/2addr v4, v5
    const/4 v5, 0
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    invoke-static { v4, v3 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
    invoke-virtual { v0, v2, v3 }, Landroid/view/View;->measure(II)V
  .line 2044
    iget v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
  .line 2045
    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderInsetStart:I
    add-int/2addr v1, v3
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne p1, v3, :L3
    iget v5, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
  :L3
    sub-int/2addr v1, v5
  .line 2046
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result p1
    add-int/2addr p1, v2
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v3
    add-int/2addr v3, v1
    invoke-virtual { v0, v2, v1, p1, v3 }, Landroid/view/View;->layout(IIII)V
  :L4
  .line 2048
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    const/high16 v0, 16672
    cmpg-float v0, p1, v0
    if-gez v0, :L5
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    int-to-float v0, v0
    mul-float/2addr p1, v0
  :L5
    float-to-int p1, p1
  .line 2049
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->CodeExact:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 2050
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    invoke-interface { v0, v1, v2, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onInitialized(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
    goto :L7
  :L6
  .line 2052
    sget-object p1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->CodeExactUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  :L7
    return-object p0
.end method

.method public setHeaderInsetStart(F)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2119
    invoke-static { p1 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->dp2px(F)I
    move-result p1
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderInsetStart:I
    return-object p0
.end method

.method public setHeaderInsetStartPx(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2131
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderInsetStart:I
    return-object p0
.end method

.method public setHeaderMaxDragRate(F)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 5
  .line 2182
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
  .line 2183
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L1
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mAttachedToWindow:Z
    if-eqz v1, :L1
    const/high16 v1, 16672
    cmpg-float v1, p1, v1
    if-gez v1, :L0
  .line 2184
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    int-to-float v1, v1
    mul-float/2addr p1, v1
  :L0
    float-to-int p1, p1
  .line 2185
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    invoke-interface { v0, v1, v2, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onInitialized(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
    goto :L2
  :L1
  .line 2187
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    invoke-virtual { p1 }, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->unNotify()Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    move-result-object p1
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  :L2
    return-object p0
.end method

.method public setHeaderTranslationViewId(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2470
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTranslationViewId:I
    return-object p0
.end method

.method public setHeaderTriggerRate(F)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2219
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderTriggerRate:F
    return-object p0
.end method

.method public setNestedScrollingEnabled(Z)V
  .registers 3
  .line 1932
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableNestedScrolling:Z
  .line 1934
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mNestedChild:Landroidx/core/view/NestedScrollingChildHelper;
    invoke-virtual { v0, p1 }, Landroidx/core/view/NestedScrollingChildHelper;->setNestedScrollingEnabled(Z)V
    return-void
.end method

.method public setNoMoreData(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 4
  .line 2854
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L0
    if-eqz p1, :L0
  .line 2855
    invoke-virtual { p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefreshWithNoMoreData()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    goto/16 :L3
  :L0
  .line 2856
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L1
    if-eqz p1, :L1
  .line 2857
    invoke-virtual { p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMoreWithNoMoreData()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    goto :L3
  :L1
  .line 2858
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-eq v0, p1, :L3
  .line 2859
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
  .line 2860
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    instance-of v1, v0, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v1, :L3
  .line 2861
    check-cast v0, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    invoke-interface { v0, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;->setNoMoreData(Z)Z
    move-result p1
    if-eqz p1, :L2
    const/4 p1, 1
  .line 2862
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreDataEffective:Z
  .line 2863
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-eqz p1, :L3
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableFooterFollowWhenNoMoreData:Z
    if-eqz p1, :L3
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-lez p1, :L3
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
  .line 2864
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object p1
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    if-ne p1, v0, :L3
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
  .line 2865
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result p1
    if-eqz p1, :L3
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
  .line 2866
    invoke-virtual { p0, p1, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableTranslationContent(ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
    move-result p1
    if-eqz p1, :L3
  .line 2867
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object p1
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Landroid/view/View;->setTranslationY(F)V
    goto :L3
  :L2
    const/4 p1, 0
  .line 2870
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreDataEffective:Z
  .line 2871
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "Footer:"
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " NoMoreData is not supported.(\u4e0d\u652f\u6301NoMoreData\uff0c\u8bf7\u4f7f\u7528[ClassicsFooter]\u6216\u8005[\u81ea\u5b9a\u4e49Footer\u5e76\u5b9e\u73b0setNoMoreData\u65b9\u6cd5\u4e14\u8fd4\u56detrue])"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 2872
    new-instance v0, Ljava/lang/RuntimeException;
    invoke-direct { v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
  .line 2873
    invoke-virtual { v0 }, Ljava/lang/Throwable;->printStackTrace()V
  :L3
    return-object p0
.end method

.method public setOnLoadMoreListener(Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 3
  .line 2761
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLoadMoreListener:Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;
  .line 2762
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
    if-nez v0, :L0
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    return-object p0
.end method

.method public setOnMultiListener(Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2790
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    return-object p0
.end method

.method public setOnRefreshListener(Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2749
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshListener:Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;
    return-object p0
.end method

.method public setOnRefreshLoadMoreListener(Lcom/scwang/smart/refresh/layout/listener/OnRefreshLoadMoreListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 3
  .line 2774
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshListener:Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;
  .line 2775
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLoadMoreListener:Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;
  .line 2776
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
    if-nez v0, :L0
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    iput-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    return-object p0
.end method

.method public varargs setPrimaryColors([I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 3
  .line 2802
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
  .line 2803
    invoke-interface { v0, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->setPrimaryColors([I)V
  :L0
  .line 2805
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L1
  .line 2806
    invoke-interface { v0, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->setPrimaryColors([I)V
  :L1
  .line 2808
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPrimaryColors:[I
    return-object p0
.end method

.method public varargs setPrimaryColorsId([I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 6
  .line 2821
    array-length v0, p1
    new-array v0, v0, [I
    const/4 v1, 0
  :L0
  .line 2822
    array-length v2, p1
    if-ge v1, v2, :L1
  .line 2823
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    aget v3, p1, v1
    invoke-static { v2, v3 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v2
    aput v2, v0, v1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 2825
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setPrimaryColors([I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-object p0
.end method

.method public setReboundDuration(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2255
    iput p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundDuration:I
    return-object p0
.end method

.method public setReboundInterpolator(Landroid/view/animation/Interpolator;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 2
  .line 2243
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mReboundInterpolator:Landroid/view/animation/Interpolator;
    return-object p0
.end method

.method public setRefreshContent(Landroid/view/View;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 3
    const/4 v0, 0
  .line 2644
    invoke-virtual { p0, p1, v0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setRefreshContent(Landroid/view/View;II)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    return-object p1
.end method

.method public setRefreshContent(Landroid/view/View;II)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 5
  .line 2660
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-eqz v0, :L0
  .line 2661
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->getView()Landroid/view/View;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L0
    const/4 v0, -1
    if-nez p2, :L1
    move p2, v0
  :L1
    if-nez p3, :L2
    move p3, v0
  :L2
  .line 2670
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    invoke-direct { v0, p2, p3 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;-><init>(II)V
  .line 2671
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
  .line 2672
    instance-of p3, p2, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    if-eqz p3, :L3
  .line 2673
    move-object v0, p2
    check-cast v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
  :L3
  .line 2676
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result p2
    invoke-super { p0, p1, p2, v0 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 2678
    new-instance p2, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;
    invoke-direct { p2, p1 }, Lcom/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper;-><init>(Landroid/view/View;)V
    iput-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
  .line 2679
    iget-boolean p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mAttachedToWindow:Z
    if-eqz p1, :L4
  .line 2680
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedHeaderViewId:I
    invoke-virtual { p0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
  .line 2681
    iget p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFixedFooterViewId:I
    invoke-virtual { p0, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
  .line 2683
    iget-object p3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScrollBoundaryDecider:Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;
    invoke-interface { p3, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->setScrollBoundaryDecider(Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;)V
  .line 2684
    iget-object p3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMoreWhenContentNotFull:Z
    invoke-interface { p3, v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->setEnableLoadMoreWhenContentNotFull(Z)V
  .line 2685
    iget-object p3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    invoke-interface { p3, v0, p1, p2 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->setUpComponent(Lcom/scwang/smart/refresh/layout/api/RefreshKernel;Landroid/view/View;Landroid/view/View;)V
  :L4
  .line 2688
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz p1, :L5
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object p1
    iget-boolean p1, p1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->front:Z
    if-eqz p1, :L5
  .line 2689
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object p1
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V
  :L5
  .line 2691
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz p1, :L6
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object p1
    iget-boolean p1, p1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->front:Z
    if-eqz p1, :L6
  .line 2692
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object p1
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V
  :L6
    return-object p0
.end method

.method public setRefreshFooter(Lcom/scwang/smart/refresh/layout/api/RefreshFooter;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 3
    const/4 v0, 0
  .line 2589
    invoke-virtual { p0, p1, v0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setRefreshFooter(Lcom/scwang/smart/refresh/layout/api/RefreshFooter;II)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    return-object p1
.end method

.method public setRefreshFooter(Lcom/scwang/smart/refresh/layout/api/RefreshFooter;II)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 6
  .line 2604
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
  .line 2605
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L0
  .line 2607
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/4 v0, 0
  .line 2608
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
  .line 2609
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterBackgroundColor:I
  .line 2610
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreDataEffective:Z
  .line 2611
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNeedTouchEventWhenLoading:Z
  .line 2612
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->DefaultUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
  .line 2613
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mManualLoadMore:Z
    if-eqz v1, :L2
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-eqz v1, :L1
    goto :L2
  :L1
    move v1, v0
    goto :L3
  :L2
    const/4 v1, 1
  :L3
    iput-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-nez p2, :L4
    const/4 p2, -1
  :L4
    if-nez p3, :L5
    const/4 p3, -2
  :L5
  .line 2619
    new-instance v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    invoke-direct { v1, p2, p3 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;-><init>(II)V
  .line 2620
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;->getView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
  .line 2621
    instance-of p2, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    if-eqz p2, :L6
  .line 2622
    move-object v1, p1
    check-cast v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
  :L6
  .line 2624
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object p1
    iget-boolean p1, p1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->front:Z
    if-eqz p1, :L7
  .line 2626
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result p2
    invoke-super { p0, p1, p2, v1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    goto :L8
  :L7
  .line 2628
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object p1
    invoke-super { p0, p1, v0, v1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  :L8
  .line 2630
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPrimaryColors:[I
    if-eqz p1, :L9
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz p2, :L9
  .line 2631
    invoke-interface { p2, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->setPrimaryColors([I)V
  :L9
    return-object p0
.end method

.method public setRefreshHeader(Lcom/scwang/smart/refresh/layout/api/RefreshHeader;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 3
    const/4 v0, 0
  .line 2537
    invoke-virtual { p0, p1, v0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setRefreshHeader(Lcom/scwang/smart/refresh/layout/api/RefreshHeader;II)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    move-result-object p1
    return-object p1
.end method

.method public setRefreshHeader(Lcom/scwang/smart/refresh/layout/api/RefreshHeader;II)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 6
  .line 2552
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz v0, :L0
  .line 2553
    invoke-interface { v0 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L0
  .line 2555
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/4 v0, 0
  .line 2556
    iput v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderBackgroundColor:I
  .line 2557
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderNeedTouchEventWhenRefreshing:Z
  .line 2558
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;->DefaultUnNotify:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    iput-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeightStatus:Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    if-nez p2, :L1
    const/4 p2, -1
  :L1
    if-nez p3, :L2
    const/4 p3, -2
  :L2
  .line 2564
    new-instance v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    invoke-direct { v1, p2, p3 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;-><init>(II)V
  .line 2565
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;->getView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
  .line 2566
    instance-of p2, p1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
    if-eqz p2, :L3
  .line 2567
    move-object v1, p1
    check-cast v1, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$LayoutParams;
  :L3
  .line 2569
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getSpinnerStyle()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    move-result-object p1
    iget-boolean p1, p1, Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;->front:Z
    if-eqz p1, :L4
  .line 2571
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object p1
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result p2
    invoke-super { p0, p1, p2, v1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    goto :L5
  :L4
  .line 2573
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    invoke-interface { p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->getView()Landroid/view/View;
    move-result-object p1
    invoke-super { p0, p1, v0, v1 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  :L5
  .line 2575
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mPrimaryColors:[I
    if-eqz p1, :L6
    iget-object p2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    if-eqz p2, :L6
  .line 2576
    invoke-interface { p2, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->setPrimaryColors([I)V
  :L6
    return-object p0
.end method

.method public setScrollBoundaryDecider(Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .registers 3
  .line 2839
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScrollBoundaryDecider:Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;
  .line 2840
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshContent:Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    if-eqz v0, :L0
  .line 2841
    invoke-interface { v0, p1 }, Lcom/scwang/smart/refresh/layout/api/RefreshContent;->setScrollBoundaryDecider(Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;)V
  :L0
    return-object p0
.end method

.method protected setStateDirectLoading(Z)V
  .registers 6
  .line 1209
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v0, v1, :L6
  .line 1210
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLastOpenTime:J
    const/4 v0, 1
  .line 1223
    iput-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterLocked:Z
  .line 1224
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  .line 1225
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mLoadMoreListener:Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;
    if-eqz v0, :L0
    if-eqz p1, :L1
  .line 1227
    invoke-interface { v0, p0 }, Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;->onLoadMore(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
    goto :L1
  :L0
  .line 1229
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    if-nez v0, :L1
    const/16 v0, 2000
  .line 1230
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMore(I)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  :L1
  .line 1232
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/high16 v1, 16672
    if-eqz v0, :L3
  .line 1233
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    cmpg-float v3, v2, v1
    if-gez v3, :L2
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    int-to-float v3, v3
    mul-float/2addr v2, v3
  :L2
  .line 1234
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    float-to-int v2, v2
    invoke-interface { v0, p0, v3, v2 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onStartAnimator(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;II)V
  :L3
  .line 1236
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    if-eqz v0, :L6
    iget-object v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    instance-of v2, v2, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v2, :L6
    if-eqz p1, :L4
  .line 1239
    invoke-interface { v0, p0 }, Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;->onLoadMore(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  :L4
  .line 1241
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    cmpg-float v0, p1, v1
    if-gez v0, :L5
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    int-to-float v0, v0
    mul-float/2addr p1, v0
  :L5
  .line 1242
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    check-cast v1, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    float-to-int p1, p1
    invoke-interface { v0, v1, v2, p1 }, Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;->onFooterStartAnimator(Lcom/scwang/smart/refresh/layout/api/RefreshFooter;II)V
  :L6
    return-void
.end method

.method protected setStateLoading(Z)V
  .registers 7
  .line 1252
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$1;
    invoke-direct { v0, p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$1;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Z)V
  .line 1261
    sget-object p1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->LoadReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  .line 1262
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    neg-int v1, v1
    invoke-interface { p1, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    move-result-object p1
    if-eqz p1, :L0
  .line 1264
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  :L0
  .line 1266
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/high16 v2, 16672
    if-eqz v1, :L2
  .line 1269
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    cmpg-float v4, v3, v2
    if-gez v4, :L1
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    int-to-float v4, v4
    mul-float/2addr v3, v4
  :L1
  .line 1270
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    float-to-int v3, v3
    invoke-interface { v1, p0, v4, v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onReleased(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;II)V
  :L2
  .line 1272
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    if-eqz v1, :L4
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshFooter:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    instance-of v4, v3, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    if-eqz v4, :L4
  .line 1274
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterMaxDragRate:F
    cmpg-float v2, v4, v2
    if-gez v2, :L3
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    int-to-float v2, v2
    mul-float/2addr v4, v2
  :L3
  .line 1275
    check-cast v3, Lcom/scwang/smart/refresh/layout/api/RefreshFooter;
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterHeight:I
    float-to-int v4, v4
    invoke-interface { v1, v3, v2, v4 }, Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;->onFooterReleased(Lcom/scwang/smart/refresh/layout/api/RefreshFooter;II)V
  :L4
    if-nez p1, :L5
    const/4 p1, 0
  .line 1279
    invoke-virtual { v0, p1 }, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V
  :L5
    return-void
.end method

.method protected setStateRefreshing(Z)V
  .registers 7
  .line 1288
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;
    invoke-direct { v0, p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$2;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;Z)V
  .line 1316
    sget-object p1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->RefreshReleased:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  .line 1317
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mKernel:Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    invoke-interface { p1, v1 }, Lcom/scwang/smart/refresh/layout/api/RefreshKernel;->animSpinner(I)Landroid/animation/ValueAnimator;
    move-result-object p1
    if-eqz p1, :L0
  .line 1319
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  :L0
  .line 1321
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/high16 v2, 16672
    if-eqz v1, :L2
  .line 1324
    iget v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    cmpg-float v4, v3, v2
    if-gez v4, :L1
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    int-to-float v4, v4
    mul-float/2addr v3, v4
  :L1
    float-to-int v3, v3
  .line 1325
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    invoke-interface { v1, p0, v4, v3 }, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;->onReleased(Lcom/scwang/smart/refresh/layout/api/RefreshLayout;II)V
  :L2
  .line 1327
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mOnMultiListener:Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
    if-eqz v1, :L4
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mRefreshHeader:Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    instance-of v4, v3, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    if-eqz v4, :L4
  .line 1329
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderMaxDragRate:F
    cmpg-float v2, v4, v2
    if-gez v2, :L3
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    int-to-float v2, v2
    mul-float/2addr v4, v2
  :L3
    float-to-int v2, v4
  .line 1330
    check-cast v3, Lcom/scwang/smart/refresh/layout/api/RefreshHeader;
    iget v4, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mHeaderHeight:I
    invoke-interface { v1, v3, v4, v2 }, Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;->onHeaderReleased(Lcom/scwang/smart/refresh/layout/api/RefreshHeader;II)V
  :L4
    if-nez p1, :L5
    const/4 p1, 0
  .line 1334
    invoke-virtual { v0, p1 }, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V
  :L5
    return-void
.end method

.method protected setViceState(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  .registers 4
  .line 1357
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isDragging:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v0, v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    iget-boolean v1, p1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isHeader:Z
    if-eq v0, v1, :L0
  .line 1358
    sget-object v0, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->None:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    invoke-virtual { p0, v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->notifyStateChanged(Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
  :L0
  .line 1360
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v0, p1, :L1
  .line 1361
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mViceState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
  :L1
    return-void
.end method

.method protected startFlingIfNeed(F)Z
  .registers 14
    const/4 v0, 0
    cmpl-float v1, p1, v0
    if-nez v1, :L0
  .line 1097
    iget p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mCurrentVelocity:I
    int-to-float p1, p1
  :L0
  .line 1110
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    iget v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mMinimumVelocity:I
    int-to-float v2, v2
    cmpl-float v1, v1, v2
    const/4 v2, 0
    if-lez v1, :L9
  .line 1111
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    int-to-float v1, v1
    mul-float/2addr v1, p1
    cmpg-float v1, v1, v0
    if-gez v1, :L3
  .line 1118
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    const/4 v4, 1
    if-eq v1, v3, :L2
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-eq v1, v3, :L2
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gez v1, :L1
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mFooterNoMoreData:Z
    if-eqz v1, :L1
    goto :L2
  :L1
  .line 1121
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    iget-boolean v1, v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->isReleaseToOpening:Z
    if-eqz v1, :L3
    return v4
  :L2
  .line 1119
    new-instance v0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;
    invoke-direct { v0, p0, p1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;-><init>(Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;F)V
    invoke-virtual { v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$FlingRunnable;->start()Ljava/lang/Runnable;
    move-result-object p1
    iput-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->animationRunnable:Ljava/lang/Runnable;
    return v4
  :L3
    cmpg-float v1, p1, v0
    if-gez v1, :L6
  .line 1125
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollBounce:Z
    if-eqz v1, :L4
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    if-nez v1, :L8
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-nez v1, :L8
  :L4
    iget-object v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v3, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Loading:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v1, v3, :L5
    iget v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gez v1, :L8
  :L5
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableAutoLoadMore:Z
    if-eqz v1, :L6
    iget-boolean v1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableLoadMore:Z
    invoke-virtual { p0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->isEnableRefreshOrLoadMore(Z)Z
    move-result v1
    if-nez v1, :L8
  :L6
    cmpl-float v0, p1, v0
    if-lez v0, :L9
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollBounce:Z
    if-eqz v0, :L7
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableRefresh:Z
    if-nez v0, :L8
  :L7
    iget-boolean v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mEnableOverScrollDrag:Z
    if-nez v0, :L8
    iget-object v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mState:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    sget-object v1, Lcom/scwang/smart/refresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    if-ne v0, v1, :L9
    iget v0, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mSpinner:I
    if-gtz v0, :L9
  :L8
  .line 1134
    iput-boolean v2, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mVerticalPermit:Z
  .line 1135
    iget-object v3, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScroller:Landroid/widget/Scroller;
    neg-float p1, p1
    float-to-int v7, p1
    const v10, -2147483647
    const v11, 2147483647
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-virtual/range { v3 .. v11 }, Landroid/widget/Scroller;->fling(IIIIIIII)V
  .line 1136
    iget-object p1, p0, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->mScroller:Landroid/widget/Scroller;
    invoke-virtual { p1 }, Landroid/widget/Scroller;->computeScrollOffset()Z
  .line 1138
    invoke-virtual { p0 }, Landroid/view/View;->invalidate()V
  :L9
    return v2
.end method
