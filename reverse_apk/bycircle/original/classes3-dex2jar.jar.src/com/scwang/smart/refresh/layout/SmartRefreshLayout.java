package com.scwang.smart.refresh.layout;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.animation.AnimationUtils;
import android.view.animation.Interpolator;
import android.widget.Scroller;
import android.widget.TextView;
import android.widget.Toast;
import androidx.core.content.ContextCompat;
import androidx.core.view.NestedScrollingChildHelper;
import androidx.core.view.NestedScrollingParent;
import androidx.core.view.NestedScrollingParentHelper;
import androidx.core.view.ViewCompat;
import com.scwang.smart.refresh.layout.api.RefreshComponent;
import com.scwang.smart.refresh.layout.api.RefreshContent;
import com.scwang.smart.refresh.layout.api.RefreshFooter;
import com.scwang.smart.refresh.layout.api.RefreshHeader;
import com.scwang.smart.refresh.layout.api.RefreshKernel;
import com.scwang.smart.refresh.layout.api.RefreshLayout;
import com.scwang.smart.refresh.layout.constant.DimensionStatus;
import com.scwang.smart.refresh.layout.constant.RefreshState;
import com.scwang.smart.refresh.layout.constant.SpinnerStyle;
import com.scwang.smart.refresh.layout.kernel.R;
import com.scwang.smart.refresh.layout.listener.DefaultRefreshFooterCreator;
import com.scwang.smart.refresh.layout.listener.DefaultRefreshHeaderCreator;
import com.scwang.smart.refresh.layout.listener.DefaultRefreshInitializer;
import com.scwang.smart.refresh.layout.listener.OnLoadMoreListener;
import com.scwang.smart.refresh.layout.listener.OnMultiListener;
import com.scwang.smart.refresh.layout.listener.OnRefreshListener;
import com.scwang.smart.refresh.layout.listener.OnRefreshLoadMoreListener;
import com.scwang.smart.refresh.layout.listener.ScrollBoundaryDecider;
import com.scwang.smart.refresh.layout.util.SmartUtil;
import com.scwang.smart.refresh.layout.wrapper.RefreshContentWrapper;

public class SmartRefreshLayout extends ViewGroup implements RefreshLayout, NestedScrollingParent {
  protected static ViewGroup.MarginLayoutParams sDefaultMarginLP = new ViewGroup.MarginLayoutParams(-1, -1);
  
  protected static DefaultRefreshFooterCreator sFooterCreator;
  
  protected static DefaultRefreshHeaderCreator sHeaderCreator;
  
  protected static DefaultRefreshInitializer sRefreshInitializer;
  
  protected Runnable animationRunnable;
  
  protected boolean mAttachedToWindow;
  
  protected int mCurrentVelocity;
  
  protected boolean mDisableContentWhenLoading;
  
  protected boolean mDisableContentWhenRefresh;
  
  protected char mDragDirection;
  
  protected float mDragRate;
  
  protected boolean mEnableAutoLoadMore;
  
  protected boolean mEnableClipFooterWhenFixedBehind;
  
  protected boolean mEnableClipHeaderWhenFixedBehind;
  
  protected boolean mEnableDisallowIntercept;
  
  protected boolean mEnableFooterFollowWhenNoMoreData;
  
  protected boolean mEnableFooterTranslationContent;
  
  protected boolean mEnableHeaderTranslationContent;
  
  protected boolean mEnableLoadMore;
  
  protected boolean mEnableLoadMoreWhenContentNotFull;
  
  protected boolean mEnableNestedScrolling;
  
  protected boolean mEnableOverScrollBounce;
  
  protected boolean mEnableOverScrollDrag;
  
  protected boolean mEnablePreviewInEditMode;
  
  protected boolean mEnablePureScrollMode;
  
  protected boolean mEnableRefresh;
  
  protected boolean mEnableScrollContentWhenLoaded;
  
  protected boolean mEnableScrollContentWhenRefreshed;
  
  protected MotionEvent mFalsifyEvent;
  
  protected int mFixedFooterViewId;
  
  protected int mFixedHeaderViewId;
  
  protected int mFloorDuration;
  
  protected int mFooterBackgroundColor;
  
  protected int mFooterHeight;
  
  protected DimensionStatus mFooterHeightStatus;
  
  protected int mFooterInsetStart;
  
  protected boolean mFooterLocked;
  
  protected float mFooterMaxDragRate;
  
  protected boolean mFooterNeedTouchEventWhenLoading;
  
  protected boolean mFooterNoMoreData;
  
  protected boolean mFooterNoMoreDataEffective;
  
  protected int mFooterTranslationViewId;
  
  protected float mFooterTriggerRate;
  
  protected Handler mHandler;
  
  protected int mHeaderBackgroundColor;
  
  protected int mHeaderHeight;
  
  protected DimensionStatus mHeaderHeightStatus;
  
  protected int mHeaderInsetStart;
  
  protected float mHeaderMaxDragRate;
  
  protected boolean mHeaderNeedTouchEventWhenRefreshing;
  
  protected int mHeaderTranslationViewId;
  
  protected float mHeaderTriggerRate;
  
  protected boolean mIsBeingDragged;
  
  protected RefreshKernel mKernel;
  
  protected long mLastOpenTime;
  
  protected int mLastSpinner;
  
  protected float mLastTouchX;
  
  protected float mLastTouchY;
  
  protected OnLoadMoreListener mLoadMoreListener;
  
  protected boolean mManualFooterTranslationContent;
  
  protected boolean mManualHeaderTranslationContent;
  
  protected boolean mManualLoadMore;
  
  protected int mMaximumVelocity;
  
  protected int mMinimumVelocity;
  
  protected NestedScrollingChildHelper mNestedChild;
  
  protected boolean mNestedInProgress;
  
  protected NestedScrollingParentHelper mNestedParent;
  
  protected OnMultiListener mOnMultiListener;
  
  protected Paint mPaint;
  
  protected int[] mParentOffsetInWindow;
  
  protected int[] mPrimaryColors;
  
  protected int mReboundDuration;
  
  protected Interpolator mReboundInterpolator;
  
  protected RefreshContent mRefreshContent;
  
  protected RefreshComponent mRefreshFooter;
  
  protected RefreshComponent mRefreshHeader;
  
  protected OnRefreshListener mRefreshListener;
  
  protected int mScreenHeightPixels;
  
  protected ScrollBoundaryDecider mScrollBoundaryDecider;
  
  protected Scroller mScroller;
  
  protected int mSpinner;
  
  protected RefreshState mState;
  
  protected boolean mSuperDispatchTouchEvent;
  
  protected int mTotalUnconsumed;
  
  protected int mTouchSlop;
  
  protected int mTouchSpinner;
  
  protected float mTouchX;
  
  protected float mTouchY;
  
  protected float mTwoLevelBottomPullUpToCloseRate;
  
  protected VelocityTracker mVelocityTracker;
  
  protected boolean mVerticalPermit;
  
  protected RefreshState mViceState;
  
  protected ValueAnimator reboundAnimator;
  
  public SmartRefreshLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public SmartRefreshLayout(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    DimensionStatus dimensionStatus;
    this.mFloorDuration = 300;
    this.mReboundDuration = 300;
    this.mDragRate = 0.5F;
    this.mDragDirection = 'n';
    this.mFixedHeaderViewId = -1;
    this.mFixedFooterViewId = -1;
    this.mHeaderTranslationViewId = -1;
    this.mFooterTranslationViewId = -1;
    this.mEnableRefresh = true;
    this.mEnableLoadMore = false;
    this.mEnableClipHeaderWhenFixedBehind = true;
    this.mEnableClipFooterWhenFixedBehind = true;
    this.mEnableHeaderTranslationContent = true;
    this.mEnableFooterTranslationContent = true;
    this.mEnableFooterFollowWhenNoMoreData = false;
    this.mEnablePreviewInEditMode = true;
    this.mEnableOverScrollBounce = true;
    this.mEnableOverScrollDrag = false;
    this.mEnableAutoLoadMore = true;
    this.mEnablePureScrollMode = false;
    this.mEnableScrollContentWhenLoaded = true;
    this.mEnableScrollContentWhenRefreshed = true;
    this.mEnableLoadMoreWhenContentNotFull = true;
    this.mEnableNestedScrolling = true;
    this.mDisableContentWhenRefresh = false;
    this.mDisableContentWhenLoading = false;
    this.mFooterNoMoreData = false;
    this.mFooterNoMoreDataEffective = false;
    this.mManualLoadMore = false;
    this.mManualHeaderTranslationContent = false;
    this.mManualFooterTranslationContent = false;
    this.mParentOffsetInWindow = new int[2];
    this.mNestedChild = new NestedScrollingChildHelper((View)this);
    this.mNestedParent = new NestedScrollingParentHelper(this);
    this.mHeaderHeightStatus = DimensionStatus.DefaultUnNotify;
    this.mFooterHeightStatus = DimensionStatus.DefaultUnNotify;
    this.mHeaderMaxDragRate = 2.5F;
    this.mFooterMaxDragRate = 2.5F;
    this.mHeaderTriggerRate = 1.0F;
    this.mFooterTriggerRate = 1.0F;
    this.mTwoLevelBottomPullUpToCloseRate = 0.16666667F;
    this.mKernel = new RefreshKernelImpl();
    this.mState = RefreshState.None;
    this.mViceState = RefreshState.None;
    this.mLastOpenTime = 0L;
    this.mHeaderBackgroundColor = 0;
    this.mFooterBackgroundColor = 0;
    this.mFooterLocked = false;
    this.mVerticalPermit = false;
    this.mFalsifyEvent = null;
    ViewConfiguration viewConfiguration = ViewConfiguration.get(paramContext);
    this.mHandler = new Handler(Looper.getMainLooper());
    this.mScroller = new Scroller(paramContext);
    this.mVelocityTracker = VelocityTracker.obtain();
    this.mScreenHeightPixels = (paramContext.getResources().getDisplayMetrics()).heightPixels;
    this.mReboundInterpolator = (Interpolator)new SmartUtil(SmartUtil.INTERPOLATOR_VISCOUS_FLUID);
    this.mTouchSlop = viewConfiguration.getScaledTouchSlop();
    this.mMinimumVelocity = viewConfiguration.getScaledMinimumFlingVelocity();
    this.mMaximumVelocity = viewConfiguration.getScaledMaximumFlingVelocity();
    this.mFooterHeight = SmartUtil.dp2px(60.0F);
    this.mHeaderHeight = SmartUtil.dp2px(100.0F);
    TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.SmartRefreshLayout);
    if (!typedArray.hasValue(R.styleable.SmartRefreshLayout_android_clipToPadding))
      setClipToPadding(false); 
    if (!typedArray.hasValue(R.styleable.SmartRefreshLayout_android_clipChildren))
      setClipChildren(false); 
    DefaultRefreshInitializer defaultRefreshInitializer = sRefreshInitializer;
    if (defaultRefreshInitializer != null)
      defaultRefreshInitializer.initialize(paramContext, this); 
    this.mDragRate = typedArray.getFloat(R.styleable.SmartRefreshLayout_srlDragRate, this.mDragRate);
    this.mHeaderMaxDragRate = typedArray.getFloat(R.styleable.SmartRefreshLayout_srlHeaderMaxDragRate, this.mHeaderMaxDragRate);
    this.mFooterMaxDragRate = typedArray.getFloat(R.styleable.SmartRefreshLayout_srlFooterMaxDragRate, this.mFooterMaxDragRate);
    this.mHeaderTriggerRate = typedArray.getFloat(R.styleable.SmartRefreshLayout_srlHeaderTriggerRate, this.mHeaderTriggerRate);
    this.mFooterTriggerRate = typedArray.getFloat(R.styleable.SmartRefreshLayout_srlFooterTriggerRate, this.mFooterTriggerRate);
    this.mEnableRefresh = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableRefresh, this.mEnableRefresh);
    this.mReboundDuration = typedArray.getInt(R.styleable.SmartRefreshLayout_srlReboundDuration, this.mReboundDuration);
    this.mEnableLoadMore = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableLoadMore, this.mEnableLoadMore);
    this.mHeaderHeight = typedArray.getDimensionPixelOffset(R.styleable.SmartRefreshLayout_srlHeaderHeight, this.mHeaderHeight);
    this.mFooterHeight = typedArray.getDimensionPixelOffset(R.styleable.SmartRefreshLayout_srlFooterHeight, this.mFooterHeight);
    this.mHeaderInsetStart = typedArray.getDimensionPixelOffset(R.styleable.SmartRefreshLayout_srlHeaderInsetStart, this.mHeaderInsetStart);
    this.mFooterInsetStart = typedArray.getDimensionPixelOffset(R.styleable.SmartRefreshLayout_srlFooterInsetStart, this.mFooterInsetStart);
    this.mDisableContentWhenRefresh = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlDisableContentWhenRefresh, this.mDisableContentWhenRefresh);
    this.mDisableContentWhenLoading = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlDisableContentWhenLoading, this.mDisableContentWhenLoading);
    this.mEnableHeaderTranslationContent = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableHeaderTranslationContent, this.mEnableHeaderTranslationContent);
    this.mEnableFooterTranslationContent = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableFooterTranslationContent, this.mEnableFooterTranslationContent);
    this.mEnablePreviewInEditMode = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnablePreviewInEditMode, this.mEnablePreviewInEditMode);
    this.mEnableAutoLoadMore = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableAutoLoadMore, this.mEnableAutoLoadMore);
    this.mEnableOverScrollBounce = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableOverScrollBounce, this.mEnableOverScrollBounce);
    this.mEnablePureScrollMode = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnablePureScrollMode, this.mEnablePureScrollMode);
    this.mEnableScrollContentWhenLoaded = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableScrollContentWhenLoaded, this.mEnableScrollContentWhenLoaded);
    this.mEnableScrollContentWhenRefreshed = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableScrollContentWhenRefreshed, this.mEnableScrollContentWhenRefreshed);
    this.mEnableLoadMoreWhenContentNotFull = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableLoadMoreWhenContentNotFull, this.mEnableLoadMoreWhenContentNotFull);
    this.mEnableFooterFollowWhenNoMoreData = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableFooterFollowWhenLoadFinished, this.mEnableFooterFollowWhenNoMoreData);
    this.mEnableFooterFollowWhenNoMoreData = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableFooterFollowWhenNoMoreData, this.mEnableFooterFollowWhenNoMoreData);
    this.mEnableClipHeaderWhenFixedBehind = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableClipHeaderWhenFixedBehind, this.mEnableClipHeaderWhenFixedBehind);
    this.mEnableClipFooterWhenFixedBehind = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableClipFooterWhenFixedBehind, this.mEnableClipFooterWhenFixedBehind);
    this.mEnableOverScrollDrag = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableOverScrollDrag, this.mEnableOverScrollDrag);
    this.mFixedHeaderViewId = typedArray.getResourceId(R.styleable.SmartRefreshLayout_srlFixedHeaderViewId, this.mFixedHeaderViewId);
    this.mFixedFooterViewId = typedArray.getResourceId(R.styleable.SmartRefreshLayout_srlFixedFooterViewId, this.mFixedFooterViewId);
    this.mHeaderTranslationViewId = typedArray.getResourceId(R.styleable.SmartRefreshLayout_srlHeaderTranslationViewId, this.mHeaderTranslationViewId);
    this.mFooterTranslationViewId = typedArray.getResourceId(R.styleable.SmartRefreshLayout_srlFooterTranslationViewId, this.mFooterTranslationViewId);
    boolean bool = typedArray.getBoolean(R.styleable.SmartRefreshLayout_srlEnableNestedScrolling, this.mEnableNestedScrolling);
    this.mEnableNestedScrolling = bool;
    this.mNestedChild.setNestedScrollingEnabled(bool);
    if (this.mManualLoadMore || typedArray.hasValue(R.styleable.SmartRefreshLayout_srlEnableLoadMore)) {
      bool = true;
    } else {
      bool = false;
    } 
    this.mManualLoadMore = bool;
    if (this.mManualHeaderTranslationContent || typedArray.hasValue(R.styleable.SmartRefreshLayout_srlEnableHeaderTranslationContent)) {
      bool = true;
    } else {
      bool = false;
    } 
    this.mManualHeaderTranslationContent = bool;
    if (this.mManualFooterTranslationContent || typedArray.hasValue(R.styleable.SmartRefreshLayout_srlEnableFooterTranslationContent)) {
      bool = true;
    } else {
      bool = false;
    } 
    this.mManualFooterTranslationContent = bool;
    if (typedArray.hasValue(R.styleable.SmartRefreshLayout_srlHeaderHeight)) {
      dimensionStatus = DimensionStatus.XmlLayoutUnNotify;
    } else {
      dimensionStatus = this.mHeaderHeightStatus;
    } 
    this.mHeaderHeightStatus = dimensionStatus;
    if (typedArray.hasValue(R.styleable.SmartRefreshLayout_srlFooterHeight)) {
      dimensionStatus = DimensionStatus.XmlLayoutUnNotify;
    } else {
      dimensionStatus = this.mFooterHeightStatus;
    } 
    this.mFooterHeightStatus = dimensionStatus;
    int i = typedArray.getColor(R.styleable.SmartRefreshLayout_srlAccentColor, 0);
    int j = typedArray.getColor(R.styleable.SmartRefreshLayout_srlPrimaryColor, 0);
    if (j != 0) {
      if (i != 0) {
        this.mPrimaryColors = new int[] { j, i };
      } else {
        this.mPrimaryColors = new int[] { j };
      } 
    } else if (i != 0) {
      this.mPrimaryColors = new int[] { 0, i };
    } 
    if (this.mEnablePureScrollMode && !this.mManualLoadMore && !this.mEnableLoadMore)
      this.mEnableLoadMore = true; 
    typedArray.recycle();
  }
  
  public static void setDefaultRefreshFooterCreator(DefaultRefreshFooterCreator paramDefaultRefreshFooterCreator) {
    sFooterCreator = paramDefaultRefreshFooterCreator;
  }
  
  public static void setDefaultRefreshHeaderCreator(DefaultRefreshHeaderCreator paramDefaultRefreshHeaderCreator) {
    sHeaderCreator = paramDefaultRefreshHeaderCreator;
  }
  
  public static void setDefaultRefreshInitializer(DefaultRefreshInitializer paramDefaultRefreshInitializer) {
    sRefreshInitializer = paramDefaultRefreshInitializer;
  }
  
  protected ValueAnimator animSpinner(int paramInt1, int paramInt2, Interpolator paramInterpolator, int paramInt3) {
    if (this.mSpinner != paramInt1) {
      ValueAnimator valueAnimator = this.reboundAnimator;
      if (valueAnimator != null) {
        valueAnimator.setDuration(0L);
        this.reboundAnimator.cancel();
        this.reboundAnimator = null;
      } 
      this.animationRunnable = null;
      valueAnimator = ValueAnimator.ofInt(new int[] { this.mSpinner, paramInt1 });
      this.reboundAnimator = valueAnimator;
      valueAnimator.setDuration(paramInt3);
      this.reboundAnimator.setInterpolator((TimeInterpolator)paramInterpolator);
      this.reboundAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
            final SmartRefreshLayout this$0;
            
            public void onAnimationEnd(Animator param1Animator) {
              if (param1Animator != null && param1Animator.getDuration() == 0L)
                return; 
              SmartRefreshLayout.this.reboundAnimator = null;
              if (SmartRefreshLayout.this.mSpinner == 0 && SmartRefreshLayout.this.mState != RefreshState.None && !SmartRefreshLayout.this.mState.isOpening && !SmartRefreshLayout.this.mState.isDragging) {
                SmartRefreshLayout.this.notifyStateChanged(RefreshState.None);
              } else if (SmartRefreshLayout.this.mState != SmartRefreshLayout.this.mViceState) {
                SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
                smartRefreshLayout.setViceState(smartRefreshLayout.mState);
              } 
            }
          });
      this.reboundAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final SmartRefreshLayout this$0;
            
            public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
              SmartRefreshLayout.this.mKernel.moveSpinner(((Integer)param1ValueAnimator.getAnimatedValue()).intValue(), false);
            }
          });
      this.reboundAnimator.setStartDelay(paramInt2);
      this.reboundAnimator.start();
      return this.reboundAnimator;
    } 
    return null;
  }
  
  protected void animSpinnerBounce(float paramFloat) {
    if (this.reboundAnimator == null)
      if (paramFloat > 0.0F && (this.mState == RefreshState.Refreshing || this.mState == RefreshState.TwoLevel)) {
        this.animationRunnable = new BounceRunnable(paramFloat, this.mHeaderHeight);
      } else if (paramFloat < 0.0F && (this.mState == RefreshState.Loading || (this.mEnableFooterFollowWhenNoMoreData && this.mFooterNoMoreData && this.mFooterNoMoreDataEffective && isEnableRefreshOrLoadMore(this.mEnableLoadMore)) || (this.mEnableAutoLoadMore && !this.mFooterNoMoreData && isEnableRefreshOrLoadMore(this.mEnableLoadMore) && this.mState != RefreshState.Refreshing))) {
        this.animationRunnable = new BounceRunnable(paramFloat, -this.mFooterHeight);
      } else if (this.mSpinner == 0 && this.mEnableOverScrollBounce) {
        this.animationRunnable = new BounceRunnable(paramFloat, 0);
      }  
  }
  
  public boolean autoLoadMore() {
    return autoLoadMore(0, this.mReboundDuration, (this.mFooterMaxDragRate + this.mFooterTriggerRate) / 2.0F, false);
  }
  
  public boolean autoLoadMore(int paramInt) {
    return autoLoadMore(paramInt, this.mReboundDuration, (this.mFooterMaxDragRate + this.mFooterTriggerRate) / 2.0F, false);
  }
  
  public boolean autoLoadMore(int paramInt1, final int duration, final float dragRate, final boolean animationOnly) {
    if (this.mState == RefreshState.None && isEnableRefreshOrLoadMore(this.mEnableLoadMore) && !this.mFooterNoMoreData) {
      Runnable runnable = new Runnable() {
          final SmartRefreshLayout this$0;
          
          final boolean val$animationOnly;
          
          final float val$dragRate;
          
          final int val$duration;
          
          public void run() {
            float f1;
            if (SmartRefreshLayout.this.mViceState != RefreshState.Loading)
              return; 
            if (SmartRefreshLayout.this.reboundAnimator != null) {
              SmartRefreshLayout.this.reboundAnimator.setDuration(0L);
              SmartRefreshLayout.this.reboundAnimator.cancel();
              SmartRefreshLayout.this.reboundAnimator = null;
            } 
            SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
            smartRefreshLayout.mLastTouchX = smartRefreshLayout.getMeasuredWidth() / 2.0F;
            SmartRefreshLayout.this.mKernel.setState(RefreshState.PullUpToLoad);
            if (SmartRefreshLayout.this.mFooterHeight == 0) {
              f1 = SmartRefreshLayout.this.mFooterTriggerRate;
            } else {
              f1 = SmartRefreshLayout.this.mFooterHeight;
            } 
            float f3 = dragRate;
            float f2 = f3;
            if (f3 < 10.0F)
              f2 = f3 * f1; 
            smartRefreshLayout = SmartRefreshLayout.this;
            smartRefreshLayout.reboundAnimator = ValueAnimator.ofInt(new int[] { smartRefreshLayout.mSpinner, -((int)f2) });
            SmartRefreshLayout.this.reboundAnimator.setDuration(duration);
            SmartRefreshLayout.this.reboundAnimator.setInterpolator((TimeInterpolator)new SmartUtil(SmartUtil.INTERPOLATOR_VISCOUS_FLUID));
            SmartRefreshLayout.this.reboundAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                  final SmartRefreshLayout.null this$1;
                  
                  public void onAnimationUpdate(ValueAnimator param2ValueAnimator) {
                    if (SmartRefreshLayout.this.reboundAnimator != null && SmartRefreshLayout.this.mRefreshFooter != null)
                      SmartRefreshLayout.this.mKernel.moveSpinner(((Integer)param2ValueAnimator.getAnimatedValue()).intValue(), true); 
                  }
                });
            SmartRefreshLayout.this.reboundAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
                  final SmartRefreshLayout.null this$1;
                  
                  public void onAnimationEnd(Animator param2Animator) {
                    if (param2Animator != null && param2Animator.getDuration() == 0L)
                      return; 
                    SmartRefreshLayout.this.reboundAnimator = null;
                    if (SmartRefreshLayout.this.mRefreshFooter != null) {
                      if (SmartRefreshLayout.this.mState != RefreshState.ReleaseToLoad)
                        SmartRefreshLayout.this.mKernel.setState(RefreshState.ReleaseToLoad); 
                      SmartRefreshLayout.this.setStateLoading(animationOnly ^ true);
                    } else {
                      SmartRefreshLayout.this.mKernel.setState(RefreshState.None);
                    } 
                  }
                });
            SmartRefreshLayout.this.reboundAnimator.start();
          }
        };
      setViceState(RefreshState.Loading);
      if (paramInt1 > 0) {
        this.mHandler.postDelayed(runnable, paramInt1);
      } else {
        runnable.run();
      } 
      return true;
    } 
    return false;
  }
  
  public boolean autoLoadMoreAnimationOnly() {
    return autoLoadMore(0, this.mReboundDuration, (this.mFooterMaxDragRate + this.mFooterTriggerRate) / 2.0F, true);
  }
  
  public boolean autoRefresh() {
    char c;
    if (this.mAttachedToWindow) {
      c = Character.MIN_VALUE;
    } else {
      c = 'Ɛ';
    } 
    return autoRefresh(c, this.mReboundDuration, (this.mHeaderMaxDragRate + this.mHeaderTriggerRate) / 2.0F, false);
  }
  
  public boolean autoRefresh(int paramInt) {
    return autoRefresh(paramInt, this.mReboundDuration, (this.mHeaderMaxDragRate + this.mHeaderTriggerRate) / 2.0F, false);
  }
  
  public boolean autoRefresh(int paramInt1, final int duration, final float dragRate, final boolean animationOnly) {
    if (this.mState == RefreshState.None && isEnableRefreshOrLoadMore(this.mEnableRefresh)) {
      Runnable runnable = new Runnable() {
          final SmartRefreshLayout this$0;
          
          final boolean val$animationOnly;
          
          final float val$dragRate;
          
          final int val$duration;
          
          public void run() {
            float f2;
            if (SmartRefreshLayout.this.mViceState != RefreshState.Refreshing)
              return; 
            if (SmartRefreshLayout.this.reboundAnimator != null) {
              SmartRefreshLayout.this.reboundAnimator.setDuration(0L);
              SmartRefreshLayout.this.reboundAnimator.cancel();
              SmartRefreshLayout.this.reboundAnimator = null;
            } 
            SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
            smartRefreshLayout.mLastTouchX = smartRefreshLayout.getMeasuredWidth() / 2.0F;
            SmartRefreshLayout.this.mKernel.setState(RefreshState.PullDownToRefresh);
            if (SmartRefreshLayout.this.mHeaderHeight == 0) {
              f2 = SmartRefreshLayout.this.mHeaderTriggerRate;
            } else {
              f2 = SmartRefreshLayout.this.mHeaderHeight;
            } 
            float f3 = dragRate;
            float f1 = f3;
            if (f3 < 10.0F)
              f1 = f3 * f2; 
            smartRefreshLayout = SmartRefreshLayout.this;
            smartRefreshLayout.reboundAnimator = ValueAnimator.ofInt(new int[] { smartRefreshLayout.mSpinner, (int)f1 });
            SmartRefreshLayout.this.reboundAnimator.setDuration(duration);
            SmartRefreshLayout.this.reboundAnimator.setInterpolator((TimeInterpolator)new SmartUtil(SmartUtil.INTERPOLATOR_VISCOUS_FLUID));
            SmartRefreshLayout.this.reboundAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                  final SmartRefreshLayout.null this$1;
                  
                  public void onAnimationUpdate(ValueAnimator param2ValueAnimator) {
                    if (SmartRefreshLayout.this.reboundAnimator != null && SmartRefreshLayout.this.mRefreshHeader != null)
                      SmartRefreshLayout.this.mKernel.moveSpinner(((Integer)param2ValueAnimator.getAnimatedValue()).intValue(), true); 
                  }
                });
            SmartRefreshLayout.this.reboundAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
                  final SmartRefreshLayout.null this$1;
                  
                  public void onAnimationEnd(Animator param2Animator) {
                    if (param2Animator != null && param2Animator.getDuration() == 0L)
                      return; 
                    SmartRefreshLayout.this.reboundAnimator = null;
                    if (SmartRefreshLayout.this.mRefreshHeader != null) {
                      if (SmartRefreshLayout.this.mState != RefreshState.ReleaseToRefresh)
                        SmartRefreshLayout.this.mKernel.setState(RefreshState.ReleaseToRefresh); 
                      SmartRefreshLayout.this.setStateRefreshing(animationOnly ^ true);
                    } else {
                      SmartRefreshLayout.this.mKernel.setState(RefreshState.None);
                    } 
                  }
                });
            SmartRefreshLayout.this.reboundAnimator.start();
          }
        };
      setViceState(RefreshState.Refreshing);
      if (paramInt1 > 0) {
        this.mHandler.postDelayed(runnable, paramInt1);
      } else {
        runnable.run();
      } 
      return true;
    } 
    return false;
  }
  
  public boolean autoRefreshAnimationOnly() {
    char c;
    if (this.mAttachedToWindow) {
      c = Character.MIN_VALUE;
    } else {
      c = 'Ɛ';
    } 
    return autoRefresh(c, this.mReboundDuration, (this.mHeaderMaxDragRate + this.mHeaderTriggerRate) / 2.0F, true);
  }
  
  public RefreshLayout closeHeaderOrFooter() {
    if (this.mState == RefreshState.None && (this.mViceState == RefreshState.Refreshing || this.mViceState == RefreshState.Loading))
      this.mViceState = RefreshState.None; 
    if (this.mState == RefreshState.Refreshing) {
      finishRefresh();
    } else if (this.mState == RefreshState.Loading) {
      finishLoadMore();
    } else if (this.mKernel.animSpinner(0) == null) {
      notifyStateChanged(RefreshState.None);
    } else if (this.mState.isHeader) {
      notifyStateChanged(RefreshState.PullDownCanceled);
    } else {
      notifyStateChanged(RefreshState.PullUpCanceled);
    } 
    return this;
  }
  
  public void computeScroll() {
    this.mScroller.getCurrY();
    if (this.mScroller.computeScrollOffset()) {
      int i = this.mScroller.getFinalY();
      if ((i < 0 && (this.mEnableRefresh || this.mEnableOverScrollDrag) && this.mRefreshContent.canRefresh()) || (i > 0 && (this.mEnableLoadMore || this.mEnableOverScrollDrag) && this.mRefreshContent.canLoadMore())) {
        if (this.mVerticalPermit) {
          float f;
          if (i > 0) {
            f = -this.mScroller.getCurrVelocity();
          } else {
            f = this.mScroller.getCurrVelocity();
          } 
          animSpinnerBounce(f);
        } 
        this.mScroller.forceFinished(true);
      } else {
        this.mVerticalPermit = true;
        invalidate();
      } 
    } 
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    RefreshComponent refreshComponent;
    int i;
    int n = paramMotionEvent.getActionMasked();
    boolean bool1 = false;
    boolean bool2 = true;
    if (n == 6) {
      i = 1;
    } else {
      i = 0;
    } 
    if (i) {
      j = paramMotionEvent.getActionIndex();
    } else {
      j = -1;
    } 
    int m = paramMotionEvent.getPointerCount();
    float f2 = 0.0F;
    float f1 = 0.0F;
    int k;
    for (k = 0; k < m; k++) {
      if (j != k) {
        f2 += paramMotionEvent.getX(k);
        f1 += paramMotionEvent.getY(k);
      } 
    } 
    int j = m;
    if (i)
      j = m - 1; 
    float f3 = j;
    f2 /= f3;
    f3 = f1 / f3;
    if ((n == 6 || n == 5) && this.mIsBeingDragged)
      this.mTouchY += f3 - this.mLastTouchY; 
    this.mLastTouchX = f2;
    this.mLastTouchY = f3;
    if (this.mNestedInProgress) {
      i = this.mTotalUnconsumed;
      boolean bool = super.dispatchTouchEvent(paramMotionEvent);
      if (n == 2 && i == this.mTotalUnconsumed) {
        k = (int)this.mLastTouchX;
        j = getWidth();
        f1 = this.mLastTouchX;
        if (j == 0) {
          i = bool2;
        } else {
          i = j;
        } 
        f1 /= i;
        if (isEnableRefreshOrLoadMore(this.mEnableRefresh) && this.mSpinner > 0) {
          refreshComponent = this.mRefreshHeader;
          if (refreshComponent != null && refreshComponent.isSupportHorizontalDrag()) {
            this.mRefreshHeader.onHorizontalDrag(f1, k, j);
            return bool;
          } 
        } 
        if (isEnableRefreshOrLoadMore(this.mEnableLoadMore) && this.mSpinner < 0) {
          refreshComponent = this.mRefreshFooter;
          if (refreshComponent != null && refreshComponent.isSupportHorizontalDrag())
            this.mRefreshFooter.onHorizontalDrag(f1, k, j); 
        } 
      } 
      return bool;
    } 
    if (!isEnabled() || (!this.mEnableRefresh && !this.mEnableLoadMore && !this.mEnableOverScrollDrag) || (this.mHeaderNeedTouchEventWhenRefreshing && (this.mState.isOpening || this.mState.isFinishing) && this.mState.isHeader) || (this.mFooterNeedTouchEventWhenLoading && (this.mState.isOpening || this.mState.isFinishing) && this.mState.isFooter))
      return super.dispatchTouchEvent((MotionEvent)refreshComponent); 
    if (interceptAnimatorByAction(n) || this.mState.isFinishing || (this.mState == RefreshState.Loading && this.mDisableContentWhenLoading) || (this.mState == RefreshState.Refreshing && this.mDisableContentWhenRefresh))
      return false; 
    if (n != 0) {
      if (n != 1) {
        if (n != 2) {
          if (n != 3)
            return super.dispatchTouchEvent((MotionEvent)refreshComponent); 
        } else {
          float f = f2 - this.mTouchX;
          f2 = f3 - this.mTouchY;
          this.mVelocityTracker.addMovement((MotionEvent)refreshComponent);
          f1 = f2;
          if (!this.mIsBeingDragged) {
            f1 = f2;
            if (!this.mEnableDisallowIntercept) {
              i = this.mDragDirection;
              f1 = f2;
              if (i != 104) {
                f1 = f2;
                if (this.mRefreshContent != null)
                  if (i == 118 || (Math.abs(f2) >= this.mTouchSlop && Math.abs(f) < Math.abs(f2))) {
                    this.mDragDirection = 'v';
                    if (f2 > 0.0F && (this.mSpinner < 0 || ((this.mEnableOverScrollDrag || this.mEnableRefresh) && this.mRefreshContent.canRefresh()))) {
                      this.mIsBeingDragged = true;
                      this.mTouchY = f3 - this.mTouchSlop;
                    } else if (f2 < 0.0F && (this.mSpinner > 0 || ((this.mEnableOverScrollDrag || this.mEnableLoadMore) && ((this.mState == RefreshState.Loading && this.mFooterLocked) || this.mRefreshContent.canLoadMore())))) {
                      this.mIsBeingDragged = true;
                      this.mTouchY = this.mTouchSlop + f3;
                    } 
                    f1 = f2;
                    if (this.mIsBeingDragged) {
                      RefreshState refreshState;
                      f2 = f3 - this.mTouchY;
                      if (this.mSuperDispatchTouchEvent) {
                        refreshComponent.setAction(3);
                        super.dispatchTouchEvent((MotionEvent)refreshComponent);
                      } 
                      RefreshKernel refreshKernel = this.mKernel;
                      i = this.mSpinner;
                      if (i > 0 || (i == 0 && f2 > 0.0F)) {
                        refreshState = RefreshState.PullDownToRefresh;
                      } else {
                        refreshState = RefreshState.PullUpToLoad;
                      } 
                      refreshKernel.setState(refreshState);
                      ViewParent viewParent = getParent();
                      f1 = f2;
                      if (viewParent instanceof ViewGroup) {
                        ((ViewGroup)viewParent).requestDisallowInterceptTouchEvent(true);
                        f1 = f2;
                      } 
                    } 
                  } else {
                    f1 = f2;
                    if (Math.abs(f) >= this.mTouchSlop) {
                      f1 = f2;
                      if (Math.abs(f) > Math.abs(f2)) {
                        f1 = f2;
                        if (this.mDragDirection != 'v') {
                          this.mDragDirection = 'h';
                          f1 = f2;
                        } 
                      } 
                    } 
                  }  
              } 
            } 
          } 
          if (this.mIsBeingDragged) {
            j = (int)f1 + this.mTouchSpinner;
            if (!this.mViceState.isHeader || (j >= 0 && this.mLastSpinner >= 0)) {
              i = j;
              if (this.mViceState.isFooter) {
                if (j <= 0) {
                  i = j;
                  if (this.mLastSpinner > 0) {
                    this.mLastSpinner = j;
                    long l1 = refreshComponent.getEventTime();
                  } 
                  moveSpinnerInfinitely(i);
                  return true;
                } 
              } else {
                moveSpinnerInfinitely(i);
                return true;
              } 
            } 
          } else {
            if (this.mFooterLocked && f1 > this.mTouchSlop && this.mSpinner < 0)
              this.mFooterLocked = false; 
            return super.dispatchTouchEvent((MotionEvent)refreshComponent);
          } 
          this.mLastSpinner = j;
          long l = refreshComponent.getEventTime();
        } 
      } else {
        this.mVelocityTracker.addMovement((MotionEvent)refreshComponent);
        this.mVelocityTracker.computeCurrentVelocity(1000, this.mMaximumVelocity);
        this.mCurrentVelocity = (int)this.mVelocityTracker.getYVelocity();
        startFlingIfNeed(0.0F);
      } 
      this.mVelocityTracker.clear();
      this.mDragDirection = 'n';
      MotionEvent motionEvent = this.mFalsifyEvent;
      if (motionEvent != null) {
        motionEvent.recycle();
        this.mFalsifyEvent = null;
        long l = refreshComponent.getEventTime();
        motionEvent = MotionEvent.obtain(l, l, n, this.mTouchX, f3, 0);
        super.dispatchTouchEvent(motionEvent);
        motionEvent.recycle();
      } 
      overSpinner();
      if (this.mIsBeingDragged) {
        this.mIsBeingDragged = false;
        return true;
      } 
      return super.dispatchTouchEvent((MotionEvent)refreshComponent);
    } 
    this.mCurrentVelocity = 0;
    this.mVelocityTracker.addMovement((MotionEvent)refreshComponent);
    this.mScroller.forceFinished(true);
    this.mTouchX = f2;
    this.mTouchY = f3;
    this.mLastSpinner = 0;
    this.mTouchSpinner = this.mSpinner;
    this.mIsBeingDragged = false;
    this.mEnableDisallowIntercept = false;
    this.mSuperDispatchTouchEvent = super.dispatchTouchEvent((MotionEvent)refreshComponent);
    if (this.mState == RefreshState.TwoLevel && this.mTouchY < getMeasuredHeight() * (1.0F - this.mTwoLevelBottomPullUpToCloseRate)) {
      this.mDragDirection = 'h';
      return this.mSuperDispatchTouchEvent;
    } 
    RefreshContent refreshContent = this.mRefreshContent;
    if (refreshContent != null)
      refreshContent.onActionDown((MotionEvent)refreshComponent); 
    return true;
  }
  
  protected boolean drawChild(Canvas paramCanvas, View paramView, long paramLong) {
    RefreshContent refreshContent = this.mRefreshContent;
    if (refreshContent != null) {
      View view = refreshContent.getView();
    } else {
      refreshContent = null;
    } 
    RefreshComponent refreshComponent = this.mRefreshHeader;
    if (refreshComponent != null && refreshComponent.getView() == paramView) {
      if (!isEnableRefreshOrLoadMore(this.mEnableRefresh) || (!this.mEnablePreviewInEditMode && isInEditMode()))
        return true; 
      if (refreshContent != null) {
        int j = Math.max(refreshContent.getTop() + refreshContent.getPaddingTop() + this.mSpinner, paramView.getTop());
        int k = this.mHeaderBackgroundColor;
        int i = j;
        if (k != 0) {
          Paint paint = this.mPaint;
          i = j;
          if (paint != null) {
            paint.setColor(k);
            if ((this.mRefreshHeader.getSpinnerStyle()).scale) {
              i = paramView.getBottom();
            } else {
              i = j;
              if (this.mRefreshHeader.getSpinnerStyle() == SpinnerStyle.Translate)
                i = paramView.getBottom() + this.mSpinner; 
            } 
            paramCanvas.drawRect(0.0F, paramView.getTop(), getWidth(), i, this.mPaint);
          } 
        } 
        if ((this.mEnableClipHeaderWhenFixedBehind && this.mRefreshHeader.getSpinnerStyle() == SpinnerStyle.FixedBehind) || (this.mRefreshHeader.getSpinnerStyle()).scale) {
          paramCanvas.save();
          paramCanvas.clipRect(paramView.getLeft(), paramView.getTop(), paramView.getRight(), i);
          boolean bool = super.drawChild(paramCanvas, paramView, paramLong);
          paramCanvas.restore();
          return bool;
        } 
      } 
    } 
    refreshComponent = this.mRefreshFooter;
    if (refreshComponent != null && refreshComponent.getView() == paramView) {
      if (!isEnableRefreshOrLoadMore(this.mEnableLoadMore) || (!this.mEnablePreviewInEditMode && isInEditMode()))
        return true; 
      if (refreshContent != null) {
        int i = Math.min(refreshContent.getBottom() - refreshContent.getPaddingBottom() + this.mSpinner, paramView.getBottom());
        int k = this.mFooterBackgroundColor;
        int j = i;
        if (k != 0) {
          Paint paint = this.mPaint;
          j = i;
          if (paint != null) {
            paint.setColor(k);
            if ((this.mRefreshFooter.getSpinnerStyle()).scale) {
              i = paramView.getTop();
            } else if (this.mRefreshFooter.getSpinnerStyle() == SpinnerStyle.Translate) {
              i = paramView.getTop() + this.mSpinner;
            } 
            paramCanvas.drawRect(0.0F, i, getWidth(), paramView.getBottom(), this.mPaint);
            j = i;
          } 
        } 
        if ((this.mEnableClipFooterWhenFixedBehind && this.mRefreshFooter.getSpinnerStyle() == SpinnerStyle.FixedBehind) || (this.mRefreshFooter.getSpinnerStyle()).scale) {
          paramCanvas.save();
          paramCanvas.clipRect(paramView.getLeft(), j, paramView.getRight(), paramView.getBottom());
          boolean bool = super.drawChild(paramCanvas, paramView, paramLong);
          paramCanvas.restore();
          return bool;
        } 
      } 
    } 
    return super.drawChild(paramCanvas, paramView, paramLong);
  }
  
  public RefreshLayout finishLoadMore() {
    return finishLoadMore(true);
  }
  
  public RefreshLayout finishLoadMore(int paramInt) {
    return finishLoadMore(paramInt, true, false);
  }
  
  public RefreshLayout finishLoadMore(int paramInt, final boolean success, final boolean noMoreData) {
    int i = paramInt << 16 >> 16;
    Runnable runnable = new Runnable() {
        int count = 0;
        
        final SmartRefreshLayout this$0;
        
        final int val$more;
        
        final boolean val$noMoreData;
        
        final boolean val$success;
        
        public void run() {
          final int offset = this.count;
          int i = 1;
          if (j == 0) {
            if (SmartRefreshLayout.this.mState == RefreshState.None && SmartRefreshLayout.this.mViceState == RefreshState.Loading) {
              SmartRefreshLayout.this.mViceState = RefreshState.None;
            } else if (SmartRefreshLayout.this.reboundAnimator != null && (SmartRefreshLayout.this.mState.isDragging || SmartRefreshLayout.this.mState == RefreshState.LoadReleased) && SmartRefreshLayout.this.mState.isFooter) {
              SmartRefreshLayout.this.reboundAnimator.setDuration(0L);
              SmartRefreshLayout.this.reboundAnimator.cancel();
              SmartRefreshLayout.this.reboundAnimator = null;
              if (SmartRefreshLayout.this.mKernel.animSpinner(0) == null) {
                SmartRefreshLayout.this.notifyStateChanged(RefreshState.None);
              } else {
                SmartRefreshLayout.this.notifyStateChanged(RefreshState.PullUpCanceled);
              } 
            } else if (SmartRefreshLayout.this.mState == RefreshState.Loading && SmartRefreshLayout.this.mRefreshFooter != null && SmartRefreshLayout.this.mRefreshContent != null) {
              this.count++;
              SmartRefreshLayout.this.mHandler.postDelayed(this, more);
              SmartRefreshLayout.this.notifyStateChanged(RefreshState.LoadFinish);
              return;
            } 
            if (noMoreData)
              SmartRefreshLayout.this.setNoMoreData(true); 
          } else {
            int k = SmartRefreshLayout.this.mRefreshFooter.onFinish(SmartRefreshLayout.this, success);
            if (SmartRefreshLayout.this.mOnMultiListener != null && SmartRefreshLayout.this.mRefreshFooter instanceof RefreshFooter)
              SmartRefreshLayout.this.mOnMultiListener.onFooterFinish((RefreshFooter)SmartRefreshLayout.this.mRefreshFooter, success); 
            if (k < Integer.MAX_VALUE) {
              long l;
              if (!noMoreData || !SmartRefreshLayout.this.mEnableFooterFollowWhenNoMoreData || SmartRefreshLayout.this.mSpinner >= 0 || !SmartRefreshLayout.this.mRefreshContent.canLoadMore())
                i = 0; 
              j = SmartRefreshLayout.this.mSpinner;
              if (i) {
                i = Math.max(SmartRefreshLayout.this.mSpinner, -SmartRefreshLayout.this.mFooterHeight);
              } else {
                i = 0;
              } 
              j -= i;
              if (SmartRefreshLayout.this.mIsBeingDragged || SmartRefreshLayout.this.mNestedInProgress) {
                l = System.currentTimeMillis();
                if (SmartRefreshLayout.this.mIsBeingDragged) {
                  SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
                  smartRefreshLayout.mTouchY = smartRefreshLayout.mLastTouchY;
                  smartRefreshLayout = SmartRefreshLayout.this;
                  smartRefreshLayout.mTouchSpinner = smartRefreshLayout.mSpinner - j;
                  SmartRefreshLayout.this.mIsBeingDragged = false;
                  if (SmartRefreshLayout.this.mEnableFooterTranslationContent) {
                    i = j;
                  } else {
                    i = 0;
                  } 
                  smartRefreshLayout = SmartRefreshLayout.this;
                  float f1 = smartRefreshLayout.mLastTouchX;
                  float f3 = SmartRefreshLayout.this.mLastTouchY;
                  float f2 = i;
                  smartRefreshLayout.dispatchTouchEvent(MotionEvent.obtain(l, l, 0, f1, f3 + f2 + (SmartRefreshLayout.this.mTouchSlop * 2), 0));
                  smartRefreshLayout = SmartRefreshLayout.this;
                  smartRefreshLayout.dispatchTouchEvent(MotionEvent.obtain(l, l, 2, smartRefreshLayout.mLastTouchX, SmartRefreshLayout.this.mLastTouchY + f2, 0));
                } 
                if (SmartRefreshLayout.this.mNestedInProgress) {
                  SmartRefreshLayout.this.mTotalUnconsumed = 0;
                  SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
                  smartRefreshLayout.dispatchTouchEvent(MotionEvent.obtain(l, l, 1, smartRefreshLayout.mLastTouchX, SmartRefreshLayout.this.mLastTouchY, 0));
                  SmartRefreshLayout.this.mNestedInProgress = false;
                  SmartRefreshLayout.this.mTouchSpinner = 0;
                } 
              } 
              Handler handler = SmartRefreshLayout.this.mHandler;
              Runnable runnable = new Runnable() {
                  final SmartRefreshLayout.null this$1;
                  
                  final int val$offset;
                  
                  public void run() {
                    // Byte code:
                    //   0: aload_0
                    //   1: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   4: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   7: getfield mEnableScrollContentWhenLoaded : Z
                    //   10: ifeq -> 77
                    //   13: aload_0
                    //   14: getfield val$offset : I
                    //   17: ifge -> 77
                    //   20: aload_0
                    //   21: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   24: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   27: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
                    //   30: aload_0
                    //   31: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   34: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   37: getfield mSpinner : I
                    //   40: invokeinterface scrollContentWhenFinished : (I)Landroid/animation/ValueAnimator$AnimatorUpdateListener;
                    //   45: astore_2
                    //   46: aload_2
                    //   47: astore_1
                    //   48: aload_2
                    //   49: ifnull -> 79
                    //   52: aload_2
                    //   53: iconst_2
                    //   54: newarray int
                    //   56: dup
                    //   57: iconst_0
                    //   58: iconst_0
                    //   59: iastore
                    //   60: dup
                    //   61: iconst_1
                    //   62: iconst_0
                    //   63: iastore
                    //   64: invokestatic ofInt : ([I)Landroid/animation/ValueAnimator;
                    //   67: invokeinterface onAnimationUpdate : (Landroid/animation/ValueAnimator;)V
                    //   72: aload_2
                    //   73: astore_1
                    //   74: goto -> 79
                    //   77: aconst_null
                    //   78: astore_1
                    //   79: new com/scwang/smart/refresh/layout/SmartRefreshLayout$7$1$1
                    //   82: dup
                    //   83: aload_0
                    //   84: invokespecial <init> : (Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7$1;)V
                    //   87: astore_2
                    //   88: aload_0
                    //   89: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   92: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   95: getfield mSpinner : I
                    //   98: ifle -> 121
                    //   101: aload_0
                    //   102: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   105: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   108: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
                    //   111: iconst_0
                    //   112: invokeinterface animSpinner : (I)Landroid/animation/ValueAnimator;
                    //   117: astore_1
                    //   118: goto -> 345
                    //   121: aload_1
                    //   122: ifnonnull -> 254
                    //   125: aload_0
                    //   126: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   129: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   132: getfield mSpinner : I
                    //   135: ifne -> 141
                    //   138: goto -> 254
                    //   141: aload_0
                    //   142: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   145: getfield val$noMoreData : Z
                    //   148: ifeq -> 234
                    //   151: aload_0
                    //   152: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   155: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   158: getfield mEnableFooterFollowWhenNoMoreData : Z
                    //   161: ifeq -> 234
                    //   164: aload_0
                    //   165: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   168: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   171: getfield mSpinner : I
                    //   174: aload_0
                    //   175: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   178: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   181: getfield mFooterHeight : I
                    //   184: ineg
                    //   185: if_icmplt -> 204
                    //   188: aload_0
                    //   189: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   192: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   195: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.None : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
                    //   198: invokevirtual notifyStateChanged : (Lcom/scwang/smart/refresh/layout/constant/RefreshState;)V
                    //   201: goto -> 343
                    //   204: aload_0
                    //   205: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   208: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   211: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
                    //   214: aload_0
                    //   215: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   218: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   221: getfield mFooterHeight : I
                    //   224: ineg
                    //   225: invokeinterface animSpinner : (I)Landroid/animation/ValueAnimator;
                    //   230: astore_1
                    //   231: goto -> 345
                    //   234: aload_0
                    //   235: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   238: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   241: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
                    //   244: iconst_0
                    //   245: invokeinterface animSpinner : (I)Landroid/animation/ValueAnimator;
                    //   250: astore_1
                    //   251: goto -> 345
                    //   254: aload_0
                    //   255: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   258: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   261: getfield reboundAnimator : Landroid/animation/ValueAnimator;
                    //   264: ifnull -> 306
                    //   267: aload_0
                    //   268: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   271: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   274: getfield reboundAnimator : Landroid/animation/ValueAnimator;
                    //   277: lconst_0
                    //   278: invokevirtual setDuration : (J)Landroid/animation/ValueAnimator;
                    //   281: pop
                    //   282: aload_0
                    //   283: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   286: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   289: getfield reboundAnimator : Landroid/animation/ValueAnimator;
                    //   292: invokevirtual cancel : ()V
                    //   295: aload_0
                    //   296: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   299: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   302: aconst_null
                    //   303: putfield reboundAnimator : Landroid/animation/ValueAnimator;
                    //   306: aload_0
                    //   307: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   310: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   313: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
                    //   316: iconst_0
                    //   317: iconst_0
                    //   318: invokeinterface moveSpinner : (IZ)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
                    //   323: pop
                    //   324: aload_0
                    //   325: getfield this$1 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout$7;
                    //   328: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
                    //   331: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
                    //   334: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.None : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
                    //   337: invokeinterface setState : (Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
                    //   342: pop
                    //   343: aconst_null
                    //   344: astore_1
                    //   345: aload_1
                    //   346: ifnull -> 357
                    //   349: aload_1
                    //   350: aload_2
                    //   351: invokevirtual addListener : (Landroid/animation/Animator$AnimatorListener;)V
                    //   354: goto -> 362
                    //   357: aload_2
                    //   358: aconst_null
                    //   359: invokevirtual onAnimationEnd : (Landroid/animation/Animator;)V
                    //   362: return
                  }
                };
              if (SmartRefreshLayout.this.mSpinner < 0) {
                l = k;
              } else {
                l = 0L;
              } 
              handler.postDelayed(runnable, l);
            } 
          } 
        }
      };
    if (i > 0) {
      this.mHandler.postDelayed(runnable, i);
    } else {
      runnable.run();
    } 
    return this;
  }
  
  public RefreshLayout finishLoadMore(boolean paramBoolean) {
    boolean bool;
    long l1 = System.currentTimeMillis();
    long l2 = this.mLastOpenTime;
    if (paramBoolean) {
      bool = Math.min(Math.max(0, 300 - (int)(l1 - l2)), 300) << 16;
    } else {
      bool = false;
    } 
    return finishLoadMore(bool, paramBoolean, false);
  }
  
  public RefreshLayout finishLoadMoreWithNoMoreData() {
    return finishLoadMore(Math.min(Math.max(0, 300 - (int)(System.currentTimeMillis() - this.mLastOpenTime)), 300) << 16, true, true);
  }
  
  public RefreshLayout finishRefresh() {
    return finishRefresh(true);
  }
  
  public RefreshLayout finishRefresh(int paramInt) {
    return finishRefresh(paramInt, true, Boolean.FALSE);
  }
  
  public RefreshLayout finishRefresh(int paramInt, final boolean success, final Boolean noMoreData) {
    int i = paramInt << 16 >> 16;
    Runnable runnable = new Runnable() {
        int count = 0;
        
        final SmartRefreshLayout this$0;
        
        final int val$more;
        
        final Boolean val$noMoreData;
        
        final boolean val$success;
        
        public void run() {
          int i = this.count;
          ValueAnimator.AnimatorUpdateListener animatorUpdateListener = null;
          if (i == 0) {
            if (SmartRefreshLayout.this.mState == RefreshState.None && SmartRefreshLayout.this.mViceState == RefreshState.Refreshing) {
              SmartRefreshLayout.this.mViceState = RefreshState.None;
            } else if (SmartRefreshLayout.this.reboundAnimator != null && SmartRefreshLayout.this.mState.isHeader && (SmartRefreshLayout.this.mState.isDragging || SmartRefreshLayout.this.mState == RefreshState.RefreshReleased)) {
              SmartRefreshLayout.this.reboundAnimator.setDuration(0L);
              SmartRefreshLayout.this.reboundAnimator.cancel();
              SmartRefreshLayout.this.reboundAnimator = null;
              if (SmartRefreshLayout.this.mKernel.animSpinner(0) == null) {
                SmartRefreshLayout.this.notifyStateChanged(RefreshState.None);
              } else {
                SmartRefreshLayout.this.notifyStateChanged(RefreshState.PullDownCanceled);
              } 
            } else if (SmartRefreshLayout.this.mState == RefreshState.Refreshing && SmartRefreshLayout.this.mRefreshHeader != null && SmartRefreshLayout.this.mRefreshContent != null) {
              this.count++;
              SmartRefreshLayout.this.mHandler.postDelayed(this, more);
              SmartRefreshLayout.this.notifyStateChanged(RefreshState.RefreshFinish);
              if (noMoreData == Boolean.FALSE)
                SmartRefreshLayout.this.setNoMoreData(false); 
            } 
            if (noMoreData == Boolean.TRUE)
              SmartRefreshLayout.this.setNoMoreData(true); 
          } else {
            i = SmartRefreshLayout.this.mRefreshHeader.onFinish(SmartRefreshLayout.this, success);
            if (SmartRefreshLayout.this.mOnMultiListener != null && SmartRefreshLayout.this.mRefreshHeader instanceof RefreshHeader)
              SmartRefreshLayout.this.mOnMultiListener.onHeaderFinish((RefreshHeader)SmartRefreshLayout.this.mRefreshHeader, success); 
            if (i < Integer.MAX_VALUE) {
              if (SmartRefreshLayout.this.mIsBeingDragged || SmartRefreshLayout.this.mNestedInProgress) {
                long l = System.currentTimeMillis();
                if (SmartRefreshLayout.this.mIsBeingDragged) {
                  SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
                  smartRefreshLayout.mTouchY = smartRefreshLayout.mLastTouchY;
                  SmartRefreshLayout.this.mTouchSpinner = 0;
                  SmartRefreshLayout.this.mIsBeingDragged = false;
                  smartRefreshLayout = SmartRefreshLayout.this;
                  smartRefreshLayout.dispatchTouchEvent(MotionEvent.obtain(l, l, 0, smartRefreshLayout.mLastTouchX, SmartRefreshLayout.this.mLastTouchY + SmartRefreshLayout.this.mSpinner - (SmartRefreshLayout.this.mTouchSlop * 2), 0));
                  smartRefreshLayout = SmartRefreshLayout.this;
                  smartRefreshLayout.dispatchTouchEvent(MotionEvent.obtain(l, l, 2, smartRefreshLayout.mLastTouchX, SmartRefreshLayout.this.mLastTouchY + SmartRefreshLayout.this.mSpinner, 0));
                } 
                if (SmartRefreshLayout.this.mNestedInProgress) {
                  SmartRefreshLayout.this.mTotalUnconsumed = 0;
                  SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
                  smartRefreshLayout.dispatchTouchEvent(MotionEvent.obtain(l, l, 1, smartRefreshLayout.mLastTouchX, SmartRefreshLayout.this.mLastTouchY, 0));
                  SmartRefreshLayout.this.mNestedInProgress = false;
                  SmartRefreshLayout.this.mTouchSpinner = 0;
                } 
              } 
              if (SmartRefreshLayout.this.mSpinner > 0) {
                SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
                ValueAnimator valueAnimator = smartRefreshLayout.animSpinner(0, i, smartRefreshLayout.mReboundInterpolator, SmartRefreshLayout.this.mReboundDuration);
                if (SmartRefreshLayout.this.mEnableScrollContentWhenRefreshed)
                  animatorUpdateListener = SmartRefreshLayout.this.mRefreshContent.scrollContentWhenFinished(SmartRefreshLayout.this.mSpinner); 
                if (valueAnimator != null && animatorUpdateListener != null)
                  valueAnimator.addUpdateListener(animatorUpdateListener); 
              } else if (SmartRefreshLayout.this.mSpinner < 0) {
                SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
                smartRefreshLayout.animSpinner(0, i, smartRefreshLayout.mReboundInterpolator, SmartRefreshLayout.this.mReboundDuration);
              } else {
                SmartRefreshLayout.this.mKernel.moveSpinner(0, false);
                SmartRefreshLayout.this.mKernel.setState(RefreshState.None);
              } 
            } 
          } 
        }
      };
    if (i > 0) {
      this.mHandler.postDelayed(runnable, i);
    } else {
      runnable.run();
    } 
    return this;
  }
  
  public RefreshLayout finishRefresh(boolean paramBoolean) {
    return paramBoolean ? finishRefresh(Math.min(Math.max(0, 300 - (int)(System.currentTimeMillis() - this.mLastOpenTime)), 300) << 16, true, Boolean.FALSE) : finishRefresh(0, false, (Boolean)null);
  }
  
  public RefreshLayout finishRefreshWithNoMoreData() {
    return finishRefresh(Math.min(Math.max(0, 300 - (int)(System.currentTimeMillis() - this.mLastOpenTime)), 300) << 16, true, Boolean.TRUE);
  }
  
  public ViewGroup.LayoutParams generateLayoutParams(AttributeSet paramAttributeSet) {
    return (ViewGroup.LayoutParams)new LayoutParams(getContext(), paramAttributeSet);
  }
  
  public ViewGroup getLayout() {
    return this;
  }
  
  public int getNestedScrollAxes() {
    return this.mNestedParent.getNestedScrollAxes();
  }
  
  public RefreshFooter getRefreshFooter() {
    RefreshComponent refreshComponent = this.mRefreshFooter;
    if (refreshComponent instanceof RefreshFooter) {
      RefreshFooter refreshFooter = (RefreshFooter)refreshComponent;
    } else {
      refreshComponent = null;
    } 
    return (RefreshFooter)refreshComponent;
  }
  
  public RefreshHeader getRefreshHeader() {
    RefreshComponent refreshComponent = this.mRefreshHeader;
    if (refreshComponent instanceof RefreshHeader) {
      RefreshHeader refreshHeader = (RefreshHeader)refreshComponent;
    } else {
      refreshComponent = null;
    } 
    return (RefreshHeader)refreshComponent;
  }
  
  public RefreshState getState() {
    return this.mState;
  }
  
  protected boolean interceptAnimatorByAction(int paramInt) {
    boolean bool = true;
    if (paramInt == 0) {
      if (this.reboundAnimator != null) {
        if (this.mState.isFinishing || this.mState == RefreshState.TwoLevelReleased || this.mState == RefreshState.RefreshReleased || this.mState == RefreshState.LoadReleased)
          return true; 
        if (this.mState == RefreshState.PullDownCanceled) {
          this.mKernel.setState(RefreshState.PullDownToRefresh);
        } else if (this.mState == RefreshState.PullUpCanceled) {
          this.mKernel.setState(RefreshState.PullUpToLoad);
        } 
        this.reboundAnimator.setDuration(0L);
        this.reboundAnimator.cancel();
        this.reboundAnimator = null;
      } 
      this.animationRunnable = null;
    } 
    if (this.reboundAnimator == null)
      bool = false; 
    return bool;
  }
  
  protected boolean isEnableRefreshOrLoadMore(boolean paramBoolean) {
    if (paramBoolean && !this.mEnablePureScrollMode) {
      paramBoolean = true;
    } else {
      paramBoolean = false;
    } 
    return paramBoolean;
  }
  
  protected boolean isEnableTranslationContent(boolean paramBoolean, RefreshComponent paramRefreshComponent) {
    return (paramBoolean || this.mEnablePureScrollMode || paramRefreshComponent == null || paramRefreshComponent.getSpinnerStyle() == SpinnerStyle.FixedBehind);
  }
  
  public boolean isLoading() {
    boolean bool;
    if (this.mState == RefreshState.Loading) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isNestedScrollingEnabled() {
    boolean bool;
    if (this.mEnableNestedScrolling && (this.mEnableOverScrollDrag || this.mEnableRefresh || this.mEnableLoadMore)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isRefreshing() {
    boolean bool;
    if (this.mState == RefreshState.Refreshing) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  protected void moveSpinnerInfinitely(float paramFloat) {
    if (this.mNestedInProgress && !this.mEnableLoadMoreWhenContentNotFull && paramFloat < 0.0F && !this.mRefreshContent.canLoadMore())
      paramFloat = 0.0F; 
    if (paramFloat > (this.mScreenHeightPixels * 5) && getTag() == null && getTag(R.id.srl_tag) == null) {
      float f = this.mLastTouchY;
      int i = this.mScreenHeightPixels;
      if (f < i / 6.0F && this.mLastTouchX < i / 16.0F) {
        Toast.makeText(getContext(), "你这么死拉，臣妾做不到啊！", 0).show();
        setTag(R.id.srl_tag, "你这么死拉，臣妾做不到啊！");
      } 
    } 
    if (this.mState == RefreshState.TwoLevel && paramFloat > 0.0F) {
      this.mKernel.moveSpinner(Math.min((int)paramFloat, getMeasuredHeight()), true);
    } else if (this.mState == RefreshState.Refreshing && paramFloat >= 0.0F) {
      int i = this.mHeaderHeight;
      if (paramFloat < i) {
        this.mKernel.moveSpinner((int)paramFloat, true);
      } else {
        float f2 = this.mHeaderMaxDragRate;
        float f1 = f2;
        if (f2 < 10.0F)
          f1 = f2 * i; 
        double d4 = (f1 - i);
        int j = Math.max(this.mScreenHeightPixels * 4 / 3, getHeight());
        i = this.mHeaderHeight;
        double d2 = (j - i);
        double d5 = Math.max(0.0F, (paramFloat - i) * this.mDragRate);
        double d3 = -d5;
        double d1 = d2;
        if (d2 == 0.0D)
          d1 = 1.0D; 
        d1 = Math.min(d4 * (1.0D - Math.pow(100.0D, d3 / d1)), d5);
        this.mKernel.moveSpinner((int)d1 + this.mHeaderHeight, true);
      } 
    } else if (paramFloat < 0.0F && (this.mState == RefreshState.Loading || (this.mEnableFooterFollowWhenNoMoreData && this.mFooterNoMoreData && this.mFooterNoMoreDataEffective && isEnableRefreshOrLoadMore(this.mEnableLoadMore)) || (this.mEnableAutoLoadMore && !this.mFooterNoMoreData && isEnableRefreshOrLoadMore(this.mEnableLoadMore)))) {
      int i = this.mFooterHeight;
      if (paramFloat > -i) {
        this.mKernel.moveSpinner((int)paramFloat, true);
      } else {
        float f2 = this.mFooterMaxDragRate;
        float f1 = f2;
        if (f2 < 10.0F)
          f1 = f2 * i; 
        double d4 = (f1 - i);
        i = Math.max(this.mScreenHeightPixels * 4 / 3, getHeight());
        int j = this.mFooterHeight;
        double d2 = (i - j);
        double d5 = -Math.min(0.0F, (j + paramFloat) * this.mDragRate);
        double d3 = -d5;
        double d1 = d2;
        if (d2 == 0.0D)
          d1 = 1.0D; 
        d1 = -Math.min(d4 * (1.0D - Math.pow(100.0D, d3 / d1)), d5);
        this.mKernel.moveSpinner((int)d1 - this.mFooterHeight, true);
      } 
    } else if (paramFloat >= 0.0F) {
      float f = this.mHeaderMaxDragRate;
      if (f < 10.0F) {
        d1 = (this.mHeaderHeight * f);
      } else {
        d1 = f;
      } 
      double d3 = Math.max(this.mScreenHeightPixels / 2, getHeight());
      double d5 = Math.max(0.0F, this.mDragRate * paramFloat);
      double d4 = -d5;
      double d2 = d3;
      if (d3 == 0.0D)
        d2 = 1.0D; 
      double d1 = Math.min(d1 * (1.0D - Math.pow(100.0D, d4 / d2)), d5);
      this.mKernel.moveSpinner((int)d1, true);
    } else {
      float f = this.mFooterMaxDragRate;
      if (f < 10.0F) {
        d1 = (this.mFooterHeight * f);
      } else {
        d1 = f;
      } 
      double d2 = Math.max(this.mScreenHeightPixels / 2, getHeight());
      double d3 = -Math.min(0.0F, this.mDragRate * paramFloat);
      double d4 = -d3;
      if (d2 == 0.0D)
        d2 = 1.0D; 
      double d1 = -Math.min(d1 * (1.0D - Math.pow(100.0D, d4 / d2)), d3);
      this.mKernel.moveSpinner((int)d1, true);
    } 
    if (this.mEnableAutoLoadMore && !this.mFooterNoMoreData && isEnableRefreshOrLoadMore(this.mEnableLoadMore) && paramFloat < 0.0F && this.mState != RefreshState.Refreshing && this.mState != RefreshState.Loading && this.mState != RefreshState.LoadFinish) {
      if (this.mDisableContentWhenLoading) {
        this.animationRunnable = null;
        this.mKernel.animSpinner(-this.mFooterHeight);
      } 
      setStateDirectLoading(false);
      this.mHandler.postDelayed(new Runnable() {
            final SmartRefreshLayout this$0;
            
            public void run() {
              if (SmartRefreshLayout.this.mLoadMoreListener != null) {
                SmartRefreshLayout.this.mLoadMoreListener.onLoadMore(SmartRefreshLayout.this);
              } else if (SmartRefreshLayout.this.mOnMultiListener == null) {
                SmartRefreshLayout.this.finishLoadMore(2000);
              } 
              OnMultiListener onMultiListener = SmartRefreshLayout.this.mOnMultiListener;
              if (onMultiListener != null)
                onMultiListener.onLoadMore(SmartRefreshLayout.this); 
            }
          },  this.mReboundDuration);
    } 
  }
  
  protected void notifyStateChanged(RefreshState paramRefreshState) {
    RefreshState refreshState = this.mState;
    if (refreshState != paramRefreshState) {
      this.mState = paramRefreshState;
      this.mViceState = paramRefreshState;
      RefreshComponent refreshComponent2 = this.mRefreshHeader;
      RefreshComponent refreshComponent1 = this.mRefreshFooter;
      OnMultiListener onMultiListener = this.mOnMultiListener;
      if (refreshComponent2 != null)
        refreshComponent2.onStateChanged(this, refreshState, paramRefreshState); 
      if (refreshComponent1 != null)
        refreshComponent1.onStateChanged(this, refreshState, paramRefreshState); 
      if (onMultiListener != null)
        onMultiListener.onStateChanged(this, refreshState, paramRefreshState); 
      if (paramRefreshState == RefreshState.LoadFinish)
        this.mFooterLocked = false; 
    } else if (this.mViceState != refreshState) {
      this.mViceState = refreshState;
    } 
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    boolean bool = true;
    this.mAttachedToWindow = true;
    if (!isInEditMode()) {
      if (this.mRefreshHeader == null) {
        DefaultRefreshHeaderCreator defaultRefreshHeaderCreator = sHeaderCreator;
        if (defaultRefreshHeaderCreator != null) {
          RefreshHeader refreshHeader = defaultRefreshHeaderCreator.createRefreshHeader(getContext(), this);
          if (refreshHeader != null) {
            setRefreshHeader(refreshHeader);
          } else {
            throw new RuntimeException("DefaultRefreshHeaderCreator can not return null");
          } 
        } 
      } 
      if (this.mRefreshFooter == null) {
        DefaultRefreshFooterCreator defaultRefreshFooterCreator = sFooterCreator;
        if (defaultRefreshFooterCreator != null) {
          RefreshFooter refreshFooter = defaultRefreshFooterCreator.createRefreshFooter(getContext(), this);
          if (refreshFooter != null) {
            setRefreshFooter(refreshFooter);
          } else {
            throw new RuntimeException("DefaultRefreshFooterCreator can not return null");
          } 
        } 
      } else {
        boolean bool1 = bool;
        if (!this.mEnableLoadMore)
          if (!this.mManualLoadMore) {
            bool1 = bool;
          } else {
            bool1 = false;
          }  
        this.mEnableLoadMore = bool1;
      } 
      if (this.mRefreshContent == null) {
        int i = getChildCount();
        for (byte b = 0; b < i; b++) {
          View view = getChildAt(b);
          RefreshComponent refreshComponent1 = this.mRefreshHeader;
          if (refreshComponent1 == null || view != refreshComponent1.getView()) {
            refreshComponent1 = this.mRefreshFooter;
            if (refreshComponent1 == null || view != refreshComponent1.getView())
              this.mRefreshContent = (RefreshContent)new RefreshContentWrapper(view); 
          } 
        } 
      } 
      if (this.mRefreshContent == null) {
        int i = SmartUtil.dp2px(20.0F);
        TextView textView = new TextView(getContext());
        textView.setTextColor(-39424);
        textView.setGravity(17);
        textView.setTextSize(20.0F);
        textView.setText(R.string.srl_content_empty);
        addView((View)textView, 0, (ViewGroup.LayoutParams)new LayoutParams(-1, -1));
        RefreshContentWrapper refreshContentWrapper = new RefreshContentWrapper((View)textView);
        this.mRefreshContent = (RefreshContent)refreshContentWrapper;
        refreshContentWrapper.getView().setPadding(i, i, i, i);
      } 
      View view2 = findViewById(this.mFixedHeaderViewId);
      View view1 = findViewById(this.mFixedFooterViewId);
      this.mRefreshContent.setScrollBoundaryDecider(this.mScrollBoundaryDecider);
      this.mRefreshContent.setEnableLoadMoreWhenContentNotFull(this.mEnableLoadMoreWhenContentNotFull);
      this.mRefreshContent.setUpComponent(this.mKernel, view2, view1);
      if (this.mSpinner != 0) {
        notifyStateChanged(RefreshState.None);
        RefreshContent refreshContent1 = this.mRefreshContent;
        this.mSpinner = 0;
        refreshContent1.moveSpinner(0, this.mHeaderTranslationViewId, this.mFooterTranslationViewId);
      } 
    } 
    int[] arrayOfInt = this.mPrimaryColors;
    if (arrayOfInt != null) {
      RefreshComponent refreshComponent1 = this.mRefreshHeader;
      if (refreshComponent1 != null)
        refreshComponent1.setPrimaryColors(arrayOfInt); 
      refreshComponent1 = this.mRefreshFooter;
      if (refreshComponent1 != null)
        refreshComponent1.setPrimaryColors(this.mPrimaryColors); 
    } 
    RefreshContent refreshContent = this.mRefreshContent;
    if (refreshContent != null)
      bringChildToFront(refreshContent.getView()); 
    RefreshComponent refreshComponent = this.mRefreshHeader;
    if (refreshComponent != null && (refreshComponent.getSpinnerStyle()).front)
      bringChildToFront(this.mRefreshHeader.getView()); 
    refreshComponent = this.mRefreshFooter;
    if (refreshComponent != null && (refreshComponent.getSpinnerStyle()).front)
      bringChildToFront(this.mRefreshFooter.getView()); 
  }
  
  protected void onDetachedFromWindow() {
    super.onDetachedFromWindow();
    this.mAttachedToWindow = false;
    this.mManualLoadMore = true;
    this.animationRunnable = null;
    ValueAnimator valueAnimator = this.reboundAnimator;
    if (valueAnimator != null) {
      valueAnimator.removeAllListeners();
      this.reboundAnimator.removeAllUpdateListeners();
      this.reboundAnimator.setDuration(0L);
      this.reboundAnimator.cancel();
      this.reboundAnimator = null;
    } 
    if (this.mRefreshHeader != null && this.mState == RefreshState.Refreshing)
      this.mRefreshHeader.onFinish(this, false); 
    if (this.mRefreshFooter != null && this.mState == RefreshState.Loading)
      this.mRefreshFooter.onFinish(this, false); 
    if (this.mSpinner != 0)
      this.mKernel.moveSpinner(0, true); 
    if (this.mState != RefreshState.None)
      notifyStateChanged(RefreshState.None); 
    Handler handler = this.mHandler;
    if (handler != null)
      handler.removeCallbacksAndMessages(null); 
    this.mFooterLocked = false;
  }
  
  protected void onFinishInflate() {
    // Byte code:
    //   0: aload_0
    //   1: invokespecial onFinishInflate : ()V
    //   4: aload_0
    //   5: invokespecial getChildCount : ()I
    //   8: istore #6
    //   10: iload #6
    //   12: iconst_3
    //   13: if_icmpgt -> 355
    //   16: iconst_m1
    //   17: istore #5
    //   19: iconst_0
    //   20: istore_1
    //   21: iconst_0
    //   22: istore #4
    //   24: iconst_2
    //   25: istore_2
    //   26: iload_1
    //   27: iload #6
    //   29: if_icmpge -> 116
    //   32: aload_0
    //   33: iload_1
    //   34: invokespecial getChildAt : (I)Landroid/view/View;
    //   37: astore #8
    //   39: aload #8
    //   41: invokestatic isContentView : (Landroid/view/View;)Z
    //   44: ifeq -> 65
    //   47: iload #4
    //   49: iconst_2
    //   50: if_icmplt -> 58
    //   53: iload_1
    //   54: iconst_1
    //   55: if_icmpne -> 65
    //   58: iload_1
    //   59: istore_3
    //   60: iconst_2
    //   61: istore_2
    //   62: goto -> 104
    //   65: iload #5
    //   67: istore_3
    //   68: iload #4
    //   70: istore_2
    //   71: aload #8
    //   73: instanceof com/scwang/smart/refresh/layout/api/RefreshComponent
    //   76: ifne -> 104
    //   79: iload #5
    //   81: istore_3
    //   82: iload #4
    //   84: istore_2
    //   85: iload #4
    //   87: iconst_1
    //   88: if_icmpge -> 104
    //   91: iload_1
    //   92: ifle -> 100
    //   95: iconst_1
    //   96: istore_2
    //   97: goto -> 102
    //   100: iconst_0
    //   101: istore_2
    //   102: iload_1
    //   103: istore_3
    //   104: iinc #1, 1
    //   107: iload_3
    //   108: istore #5
    //   110: iload_2
    //   111: istore #4
    //   113: goto -> 24
    //   116: iload #5
    //   118: iflt -> 173
    //   121: aload_0
    //   122: new com/scwang/smart/refresh/layout/wrapper/RefreshContentWrapper
    //   125: dup
    //   126: aload_0
    //   127: iload #5
    //   129: invokespecial getChildAt : (I)Landroid/view/View;
    //   132: invokespecial <init> : (Landroid/view/View;)V
    //   135: putfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    //   138: iload #5
    //   140: iconst_1
    //   141: if_icmpne -> 160
    //   144: iload #6
    //   146: iconst_3
    //   147: if_icmpne -> 153
    //   150: goto -> 155
    //   153: iconst_m1
    //   154: istore_2
    //   155: iconst_0
    //   156: istore_1
    //   157: goto -> 177
    //   160: iload #6
    //   162: iconst_2
    //   163: if_icmpne -> 173
    //   166: iconst_m1
    //   167: istore_1
    //   168: iconst_1
    //   169: istore_2
    //   170: goto -> 177
    //   173: iconst_m1
    //   174: istore_1
    //   175: iconst_m1
    //   176: istore_2
    //   177: iconst_0
    //   178: istore_3
    //   179: iload_3
    //   180: iload #6
    //   182: if_icmpge -> 354
    //   185: aload_0
    //   186: iload_3
    //   187: invokespecial getChildAt : (I)Landroid/view/View;
    //   190: astore #8
    //   192: iload_3
    //   193: iload_1
    //   194: if_icmpeq -> 313
    //   197: iload_3
    //   198: iload_2
    //   199: if_icmpeq -> 225
    //   202: iload_1
    //   203: iconst_m1
    //   204: if_icmpne -> 225
    //   207: aload_0
    //   208: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   211: ifnonnull -> 225
    //   214: aload #8
    //   216: instanceof com/scwang/smart/refresh/layout/api/RefreshHeader
    //   219: ifeq -> 225
    //   222: goto -> 313
    //   225: iload_3
    //   226: iload_2
    //   227: if_icmpeq -> 243
    //   230: iload_2
    //   231: iconst_m1
    //   232: if_icmpne -> 348
    //   235: aload #8
    //   237: instanceof com/scwang/smart/refresh/layout/api/RefreshFooter
    //   240: ifeq -> 348
    //   243: aload_0
    //   244: getfield mEnableLoadMore : Z
    //   247: ifne -> 266
    //   250: aload_0
    //   251: getfield mManualLoadMore : Z
    //   254: ifne -> 260
    //   257: goto -> 266
    //   260: iconst_0
    //   261: istore #7
    //   263: goto -> 269
    //   266: iconst_1
    //   267: istore #7
    //   269: aload_0
    //   270: iload #7
    //   272: putfield mEnableLoadMore : Z
    //   275: aload #8
    //   277: instanceof com/scwang/smart/refresh/layout/api/RefreshFooter
    //   280: ifeq -> 293
    //   283: aload #8
    //   285: checkcast com/scwang/smart/refresh/layout/api/RefreshFooter
    //   288: astore #8
    //   290: goto -> 304
    //   293: new com/scwang/smart/refresh/layout/wrapper/RefreshFooterWrapper
    //   296: dup
    //   297: aload #8
    //   299: invokespecial <init> : (Landroid/view/View;)V
    //   302: astore #8
    //   304: aload_0
    //   305: aload #8
    //   307: putfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   310: goto -> 348
    //   313: aload #8
    //   315: instanceof com/scwang/smart/refresh/layout/api/RefreshHeader
    //   318: ifeq -> 331
    //   321: aload #8
    //   323: checkcast com/scwang/smart/refresh/layout/api/RefreshHeader
    //   326: astore #8
    //   328: goto -> 342
    //   331: new com/scwang/smart/refresh/layout/wrapper/RefreshHeaderWrapper
    //   334: dup
    //   335: aload #8
    //   337: invokespecial <init> : (Landroid/view/View;)V
    //   340: astore #8
    //   342: aload_0
    //   343: aload #8
    //   345: putfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   348: iinc #3, 1
    //   351: goto -> 179
    //   354: return
    //   355: new java/lang/RuntimeException
    //   358: dup
    //   359: ldc_w '最多只支持3个子View，Most only support three sub view'
    //   362: invokespecial <init> : (Ljava/lang/String;)V
    //   365: athrow
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual getPaddingLeft : ()I
    //   4: istore #10
    //   6: aload_0
    //   7: invokevirtual getPaddingTop : ()I
    //   10: istore #11
    //   12: aload_0
    //   13: invokevirtual getPaddingBottom : ()I
    //   16: pop
    //   17: aload_0
    //   18: invokespecial getChildCount : ()I
    //   21: istore #9
    //   23: iconst_0
    //   24: istore #4
    //   26: iload #4
    //   28: iload #9
    //   30: if_icmpge -> 863
    //   33: aload_0
    //   34: iload #4
    //   36: invokespecial getChildAt : (I)Landroid/view/View;
    //   39: astore #15
    //   41: aload #15
    //   43: invokevirtual getVisibility : ()I
    //   46: bipush #8
    //   48: if_icmpeq -> 857
    //   51: ldc_w 'GONE'
    //   54: aload #15
    //   56: getstatic com/scwang/smart/refresh/layout/kernel/R$id.srl_tag : I
    //   59: invokevirtual getTag : (I)Ljava/lang/Object;
    //   62: invokevirtual equals : (Ljava/lang/Object;)Z
    //   65: ifeq -> 71
    //   68: goto -> 857
    //   71: aload_0
    //   72: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    //   75: astore #14
    //   77: iconst_1
    //   78: istore #6
    //   80: aload #14
    //   82: ifnull -> 277
    //   85: aload #14
    //   87: invokeinterface getView : ()Landroid/view/View;
    //   92: aload #15
    //   94: if_acmpne -> 277
    //   97: aload_0
    //   98: invokevirtual isInEditMode : ()Z
    //   101: ifeq -> 135
    //   104: aload_0
    //   105: getfield mEnablePreviewInEditMode : Z
    //   108: ifeq -> 135
    //   111: aload_0
    //   112: aload_0
    //   113: getfield mEnableRefresh : Z
    //   116: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   119: ifeq -> 135
    //   122: aload_0
    //   123: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   126: ifnull -> 135
    //   129: iconst_1
    //   130: istore #5
    //   132: goto -> 138
    //   135: iconst_0
    //   136: istore #5
    //   138: aload_0
    //   139: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    //   142: invokeinterface getView : ()Landroid/view/View;
    //   147: astore #16
    //   149: aload #16
    //   151: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   154: astore #14
    //   156: aload #14
    //   158: instanceof android/view/ViewGroup$MarginLayoutParams
    //   161: ifeq -> 174
    //   164: aload #14
    //   166: checkcast android/view/ViewGroup$MarginLayoutParams
    //   169: astore #14
    //   171: goto -> 179
    //   174: getstatic com/scwang/smart/refresh/layout/SmartRefreshLayout.sDefaultMarginLP : Landroid/view/ViewGroup$MarginLayoutParams;
    //   177: astore #14
    //   179: aload #14
    //   181: getfield leftMargin : I
    //   184: iload #10
    //   186: iadd
    //   187: istore #13
    //   189: aload #14
    //   191: getfield topMargin : I
    //   194: iload #11
    //   196: iadd
    //   197: istore #8
    //   199: aload #16
    //   201: invokevirtual getMeasuredWidth : ()I
    //   204: istore #12
    //   206: aload #16
    //   208: invokevirtual getMeasuredHeight : ()I
    //   211: iload #8
    //   213: iadd
    //   214: istore #7
    //   216: iload #8
    //   218: istore_3
    //   219: iload #7
    //   221: istore_2
    //   222: iload #5
    //   224: ifeq -> 263
    //   227: iload #8
    //   229: istore_3
    //   230: iload #7
    //   232: istore_2
    //   233: aload_0
    //   234: aload_0
    //   235: getfield mEnableHeaderTranslationContent : Z
    //   238: aload_0
    //   239: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   242: invokevirtual isEnableTranslationContent : (ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
    //   245: ifeq -> 263
    //   248: aload_0
    //   249: getfield mHeaderHeight : I
    //   252: istore_2
    //   253: iload #8
    //   255: iload_2
    //   256: iadd
    //   257: istore_3
    //   258: iload #7
    //   260: iload_2
    //   261: iadd
    //   262: istore_2
    //   263: aload #16
    //   265: iload #13
    //   267: iload_3
    //   268: iload #12
    //   270: iload #13
    //   272: iadd
    //   273: iload_2
    //   274: invokevirtual layout : (IIII)V
    //   277: aload_0
    //   278: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   281: astore #14
    //   283: aload #14
    //   285: ifnull -> 472
    //   288: aload #14
    //   290: invokeinterface getView : ()Landroid/view/View;
    //   295: aload #15
    //   297: if_acmpne -> 472
    //   300: aload_0
    //   301: invokevirtual isInEditMode : ()Z
    //   304: ifeq -> 331
    //   307: aload_0
    //   308: getfield mEnablePreviewInEditMode : Z
    //   311: ifeq -> 331
    //   314: aload_0
    //   315: aload_0
    //   316: getfield mEnableRefresh : Z
    //   319: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   322: ifeq -> 331
    //   325: iconst_1
    //   326: istore #5
    //   328: goto -> 334
    //   331: iconst_0
    //   332: istore #5
    //   334: aload_0
    //   335: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   338: invokeinterface getView : ()Landroid/view/View;
    //   343: astore #16
    //   345: aload #16
    //   347: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   350: astore #14
    //   352: aload #14
    //   354: instanceof android/view/ViewGroup$MarginLayoutParams
    //   357: ifeq -> 370
    //   360: aload #14
    //   362: checkcast android/view/ViewGroup$MarginLayoutParams
    //   365: astore #14
    //   367: goto -> 375
    //   370: getstatic com/scwang/smart/refresh/layout/SmartRefreshLayout.sDefaultMarginLP : Landroid/view/ViewGroup$MarginLayoutParams;
    //   373: astore #14
    //   375: aload #14
    //   377: getfield leftMargin : I
    //   380: istore #12
    //   382: aload #14
    //   384: getfield topMargin : I
    //   387: aload_0
    //   388: getfield mHeaderInsetStart : I
    //   391: iadd
    //   392: istore #8
    //   394: aload #16
    //   396: invokevirtual getMeasuredWidth : ()I
    //   399: istore #13
    //   401: aload #16
    //   403: invokevirtual getMeasuredHeight : ()I
    //   406: iload #8
    //   408: iadd
    //   409: istore #7
    //   411: iload #8
    //   413: istore_3
    //   414: iload #7
    //   416: istore_2
    //   417: iload #5
    //   419: ifne -> 458
    //   422: iload #8
    //   424: istore_3
    //   425: iload #7
    //   427: istore_2
    //   428: aload_0
    //   429: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   432: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   437: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.Translate : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   440: if_acmpne -> 458
    //   443: aload_0
    //   444: getfield mHeaderHeight : I
    //   447: istore_2
    //   448: iload #8
    //   450: iload_2
    //   451: isub
    //   452: istore_3
    //   453: iload #7
    //   455: iload_2
    //   456: isub
    //   457: istore_2
    //   458: aload #16
    //   460: iload #12
    //   462: iload_3
    //   463: iload #13
    //   465: iload #12
    //   467: iadd
    //   468: iload_2
    //   469: invokevirtual layout : (IIII)V
    //   472: aload_0
    //   473: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   476: astore #14
    //   478: aload #14
    //   480: ifnull -> 857
    //   483: aload #14
    //   485: invokeinterface getView : ()Landroid/view/View;
    //   490: aload #15
    //   492: if_acmpne -> 857
    //   495: aload_0
    //   496: invokevirtual isInEditMode : ()Z
    //   499: ifeq -> 526
    //   502: aload_0
    //   503: getfield mEnablePreviewInEditMode : Z
    //   506: ifeq -> 526
    //   509: aload_0
    //   510: aload_0
    //   511: getfield mEnableLoadMore : Z
    //   514: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   517: ifeq -> 526
    //   520: iload #6
    //   522: istore_3
    //   523: goto -> 528
    //   526: iconst_0
    //   527: istore_3
    //   528: aload_0
    //   529: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   532: invokeinterface getView : ()Landroid/view/View;
    //   537: astore #15
    //   539: aload #15
    //   541: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   544: astore #14
    //   546: aload #14
    //   548: instanceof android/view/ViewGroup$MarginLayoutParams
    //   551: ifeq -> 564
    //   554: aload #14
    //   556: checkcast android/view/ViewGroup$MarginLayoutParams
    //   559: astore #14
    //   561: goto -> 569
    //   564: getstatic com/scwang/smart/refresh/layout/SmartRefreshLayout.sDefaultMarginLP : Landroid/view/ViewGroup$MarginLayoutParams;
    //   567: astore #14
    //   569: aload_0
    //   570: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   573: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   578: astore #17
    //   580: aload #14
    //   582: getfield leftMargin : I
    //   585: istore #6
    //   587: aload #14
    //   589: getfield topMargin : I
    //   592: aload_0
    //   593: invokevirtual getMeasuredHeight : ()I
    //   596: iadd
    //   597: aload_0
    //   598: getfield mFooterInsetStart : I
    //   601: isub
    //   602: istore #5
    //   604: iload #5
    //   606: istore_2
    //   607: aload_0
    //   608: getfield mFooterNoMoreData : Z
    //   611: ifeq -> 730
    //   614: iload #5
    //   616: istore_2
    //   617: aload_0
    //   618: getfield mFooterNoMoreDataEffective : Z
    //   621: ifeq -> 730
    //   624: iload #5
    //   626: istore_2
    //   627: aload_0
    //   628: getfield mEnableFooterFollowWhenNoMoreData : Z
    //   631: ifeq -> 730
    //   634: iload #5
    //   636: istore_2
    //   637: aload_0
    //   638: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    //   641: ifnull -> 730
    //   644: iload #5
    //   646: istore_2
    //   647: aload_0
    //   648: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   651: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   656: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.Translate : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   659: if_acmpne -> 730
    //   662: iload #5
    //   664: istore_2
    //   665: aload_0
    //   666: aload_0
    //   667: getfield mEnableLoadMore : Z
    //   670: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   673: ifeq -> 730
    //   676: aload_0
    //   677: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    //   680: invokeinterface getView : ()Landroid/view/View;
    //   685: astore #18
    //   687: aload #18
    //   689: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   692: astore #16
    //   694: aload #16
    //   696: instanceof android/view/ViewGroup$MarginLayoutParams
    //   699: ifeq -> 714
    //   702: aload #16
    //   704: checkcast android/view/ViewGroup$MarginLayoutParams
    //   707: getfield topMargin : I
    //   710: istore_2
    //   711: goto -> 716
    //   714: iconst_0
    //   715: istore_2
    //   716: aload #18
    //   718: invokevirtual getMeasuredHeight : ()I
    //   721: iload #11
    //   723: iload #11
    //   725: iadd
    //   726: iload_2
    //   727: iadd
    //   728: iadd
    //   729: istore_2
    //   730: aload #17
    //   732: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.MatchLayout : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   735: if_acmpne -> 752
    //   738: aload #14
    //   740: getfield topMargin : I
    //   743: aload_0
    //   744: getfield mFooterInsetStart : I
    //   747: isub
    //   748: istore_3
    //   749: goto -> 834
    //   752: iload_3
    //   753: ifne -> 825
    //   756: aload #17
    //   758: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.FixedFront : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   761: if_acmpeq -> 825
    //   764: aload #17
    //   766: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.FixedBehind : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   769: if_acmpne -> 775
    //   772: goto -> 825
    //   775: iload_2
    //   776: istore_3
    //   777: aload #17
    //   779: getfield scale : Z
    //   782: ifeq -> 834
    //   785: iload_2
    //   786: istore_3
    //   787: aload_0
    //   788: getfield mSpinner : I
    //   791: ifge -> 834
    //   794: aload_0
    //   795: aload_0
    //   796: getfield mEnableLoadMore : Z
    //   799: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   802: ifeq -> 814
    //   805: aload_0
    //   806: getfield mSpinner : I
    //   809: ineg
    //   810: istore_3
    //   811: goto -> 816
    //   814: iconst_0
    //   815: istore_3
    //   816: iload_3
    //   817: iconst_0
    //   818: invokestatic max : (II)I
    //   821: istore_3
    //   822: goto -> 830
    //   825: aload_0
    //   826: getfield mFooterHeight : I
    //   829: istore_3
    //   830: iload_2
    //   831: iload_3
    //   832: isub
    //   833: istore_3
    //   834: aload #15
    //   836: iload #6
    //   838: iload_3
    //   839: aload #15
    //   841: invokevirtual getMeasuredWidth : ()I
    //   844: iload #6
    //   846: iadd
    //   847: aload #15
    //   849: invokevirtual getMeasuredHeight : ()I
    //   852: iload_3
    //   853: iadd
    //   854: invokevirtual layout : (IIII)V
    //   857: iinc #4, 1
    //   860: goto -> 26
    //   863: return
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    // Byte code:
    //   0: aload_0
    //   1: invokevirtual isInEditMode : ()Z
    //   4: ifeq -> 20
    //   7: aload_0
    //   8: getfield mEnablePreviewInEditMode : Z
    //   11: ifeq -> 20
    //   14: iconst_1
    //   15: istore #10
    //   17: goto -> 23
    //   20: iconst_0
    //   21: istore #10
    //   23: aload_0
    //   24: invokespecial getChildCount : ()I
    //   27: istore #12
    //   29: iconst_0
    //   30: istore #11
    //   32: iconst_0
    //   33: istore #7
    //   35: iconst_0
    //   36: istore #6
    //   38: iload #11
    //   40: iload #12
    //   42: if_icmpge -> 1634
    //   45: aload_0
    //   46: iload #11
    //   48: invokespecial getChildAt : (I)Landroid/view/View;
    //   51: astore #18
    //   53: iload #7
    //   55: istore #9
    //   57: iload #6
    //   59: istore #8
    //   61: aload #18
    //   63: invokevirtual getVisibility : ()I
    //   66: bipush #8
    //   68: if_icmpeq -> 1620
    //   71: ldc_w 'GONE'
    //   74: aload #18
    //   76: getstatic com/scwang/smart/refresh/layout/kernel/R$id.srl_tag : I
    //   79: invokevirtual getTag : (I)Ljava/lang/Object;
    //   82: invokevirtual equals : (Ljava/lang/Object;)Z
    //   85: ifeq -> 99
    //   88: iload #7
    //   90: istore #9
    //   92: iload #6
    //   94: istore #8
    //   96: goto -> 1620
    //   99: aload_0
    //   100: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   103: astore #17
    //   105: iload #7
    //   107: istore #9
    //   109: iload #6
    //   111: istore #8
    //   113: aload #17
    //   115: ifnull -> 688
    //   118: iload #7
    //   120: istore #9
    //   122: iload #6
    //   124: istore #8
    //   126: aload #17
    //   128: invokeinterface getView : ()Landroid/view/View;
    //   133: aload #18
    //   135: if_acmpne -> 688
    //   138: aload_0
    //   139: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   142: invokeinterface getView : ()Landroid/view/View;
    //   147: astore #20
    //   149: aload #20
    //   151: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   154: astore #19
    //   156: aload #19
    //   158: instanceof android/view/ViewGroup$MarginLayoutParams
    //   161: ifeq -> 174
    //   164: aload #19
    //   166: checkcast android/view/ViewGroup$MarginLayoutParams
    //   169: astore #17
    //   171: goto -> 179
    //   174: getstatic com/scwang/smart/refresh/layout/SmartRefreshLayout.sDefaultMarginLP : Landroid/view/ViewGroup$MarginLayoutParams;
    //   177: astore #17
    //   179: iload_1
    //   180: aload #17
    //   182: getfield leftMargin : I
    //   185: aload #17
    //   187: getfield rightMargin : I
    //   190: iadd
    //   191: aload #19
    //   193: getfield width : I
    //   196: invokestatic getChildMeasureSpec : (III)I
    //   199: istore #9
    //   201: aload_0
    //   202: getfield mHeaderHeight : I
    //   205: istore #8
    //   207: iload #8
    //   209: istore #5
    //   211: aload_0
    //   212: getfield mHeaderHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   215: getfield ordinal : I
    //   218: getstatic com/scwang/smart/refresh/layout/constant/DimensionStatus.XmlLayoutUnNotify : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   221: getfield ordinal : I
    //   224: if_icmpge -> 454
    //   227: aload #19
    //   229: getfield height : I
    //   232: ifle -> 310
    //   235: aload #19
    //   237: getfield height : I
    //   240: istore #5
    //   242: aload #17
    //   244: getfield bottomMargin : I
    //   247: istore #13
    //   249: aload #17
    //   251: getfield topMargin : I
    //   254: istore #8
    //   256: aload_0
    //   257: getfield mHeaderHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   260: getstatic com/scwang/smart/refresh/layout/constant/DimensionStatus.XmlExactUnNotify : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   263: invokevirtual canReplaceWith : (Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
    //   266: ifeq -> 297
    //   269: aload_0
    //   270: aload #19
    //   272: getfield height : I
    //   275: aload #17
    //   277: getfield bottomMargin : I
    //   280: iadd
    //   281: aload #17
    //   283: getfield topMargin : I
    //   286: iadd
    //   287: putfield mHeaderHeight : I
    //   290: aload_0
    //   291: getstatic com/scwang/smart/refresh/layout/constant/DimensionStatus.XmlExactUnNotify : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   294: putfield mHeaderHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   297: iload #5
    //   299: iload #13
    //   301: iadd
    //   302: iload #8
    //   304: iadd
    //   305: istore #5
    //   307: goto -> 454
    //   310: iload #8
    //   312: istore #5
    //   314: aload #19
    //   316: getfield height : I
    //   319: bipush #-2
    //   321: if_icmpne -> 454
    //   324: aload_0
    //   325: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   328: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   333: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.MatchLayout : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   336: if_acmpne -> 353
    //   339: iload #8
    //   341: istore #5
    //   343: aload_0
    //   344: getfield mHeaderHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   347: getfield notified : Z
    //   350: ifne -> 454
    //   353: iload_2
    //   354: invokestatic getSize : (I)I
    //   357: aload #17
    //   359: getfield bottomMargin : I
    //   362: isub
    //   363: aload #17
    //   365: getfield topMargin : I
    //   368: isub
    //   369: iconst_0
    //   370: invokestatic max : (II)I
    //   373: istore #13
    //   375: aload #20
    //   377: iload #9
    //   379: iload #13
    //   381: ldc_w -2147483648
    //   384: invokestatic makeMeasureSpec : (II)I
    //   387: invokevirtual measure : (II)V
    //   390: aload #20
    //   392: invokevirtual getMeasuredHeight : ()I
    //   395: istore #14
    //   397: iload #8
    //   399: istore #5
    //   401: iload #14
    //   403: ifle -> 454
    //   406: iload #14
    //   408: iload #13
    //   410: if_icmpeq -> 451
    //   413: aload_0
    //   414: getfield mHeaderHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   417: getstatic com/scwang/smart/refresh/layout/constant/DimensionStatus.XmlWrapUnNotify : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   420: invokevirtual canReplaceWith : (Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
    //   423: ifeq -> 451
    //   426: aload_0
    //   427: iload #14
    //   429: aload #17
    //   431: getfield bottomMargin : I
    //   434: iadd
    //   435: aload #17
    //   437: getfield topMargin : I
    //   440: iadd
    //   441: putfield mHeaderHeight : I
    //   444: aload_0
    //   445: getstatic com/scwang/smart/refresh/layout/constant/DimensionStatus.XmlWrapUnNotify : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   448: putfield mHeaderHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   451: iconst_m1
    //   452: istore #5
    //   454: aload_0
    //   455: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   458: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   463: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.MatchLayout : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   466: if_acmpne -> 478
    //   469: iload_2
    //   470: invokestatic getSize : (I)I
    //   473: istore #5
    //   475: goto -> 532
    //   478: aload_0
    //   479: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   482: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   487: getfield scale : Z
    //   490: ifeq -> 532
    //   493: iload #10
    //   495: ifne -> 532
    //   498: aload_0
    //   499: aload_0
    //   500: getfield mEnableRefresh : Z
    //   503: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   506: ifeq -> 518
    //   509: aload_0
    //   510: getfield mSpinner : I
    //   513: istore #5
    //   515: goto -> 521
    //   518: iconst_0
    //   519: istore #5
    //   521: iconst_0
    //   522: iload #5
    //   524: invokestatic max : (II)I
    //   527: istore #5
    //   529: goto -> 532
    //   532: iload #5
    //   534: iconst_m1
    //   535: if_icmpeq -> 569
    //   538: aload #20
    //   540: iload #9
    //   542: iload #5
    //   544: aload #17
    //   546: getfield bottomMargin : I
    //   549: isub
    //   550: aload #17
    //   552: getfield topMargin : I
    //   555: isub
    //   556: iconst_0
    //   557: invokestatic max : (II)I
    //   560: ldc_w 1073741824
    //   563: invokestatic makeMeasureSpec : (II)I
    //   566: invokevirtual measure : (II)V
    //   569: aload_0
    //   570: getfield mHeaderHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   573: getfield notified : Z
    //   576: ifne -> 636
    //   579: aload_0
    //   580: getfield mHeaderMaxDragRate : F
    //   583: fstore #4
    //   585: fload #4
    //   587: fstore_3
    //   588: fload #4
    //   590: ldc_w 10.0
    //   593: fcmpg
    //   594: ifge -> 606
    //   597: fload #4
    //   599: aload_0
    //   600: getfield mHeaderHeight : I
    //   603: i2f
    //   604: fmul
    //   605: fstore_3
    //   606: aload_0
    //   607: aload_0
    //   608: getfield mHeaderHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   611: invokevirtual notified : ()Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   614: putfield mHeaderHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   617: aload_0
    //   618: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   621: aload_0
    //   622: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    //   625: aload_0
    //   626: getfield mHeaderHeight : I
    //   629: fload_3
    //   630: f2i
    //   631: invokeinterface onInitialized : (Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
    //   636: iload #7
    //   638: istore #9
    //   640: iload #6
    //   642: istore #8
    //   644: iload #10
    //   646: ifeq -> 688
    //   649: iload #7
    //   651: istore #9
    //   653: iload #6
    //   655: istore #8
    //   657: aload_0
    //   658: aload_0
    //   659: getfield mEnableRefresh : Z
    //   662: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   665: ifeq -> 688
    //   668: iload #7
    //   670: aload #20
    //   672: invokevirtual getMeasuredWidth : ()I
    //   675: iadd
    //   676: istore #9
    //   678: iload #6
    //   680: aload #20
    //   682: invokevirtual getMeasuredHeight : ()I
    //   685: iadd
    //   686: istore #8
    //   688: aload_0
    //   689: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   692: astore #17
    //   694: aload #17
    //   696: ifnull -> 1269
    //   699: aload #17
    //   701: invokeinterface getView : ()Landroid/view/View;
    //   706: aload #18
    //   708: if_acmpne -> 1269
    //   711: aload_0
    //   712: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   715: invokeinterface getView : ()Landroid/view/View;
    //   720: astore #20
    //   722: aload #20
    //   724: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   727: astore #19
    //   729: aload #19
    //   731: instanceof android/view/ViewGroup$MarginLayoutParams
    //   734: ifeq -> 747
    //   737: aload #19
    //   739: checkcast android/view/ViewGroup$MarginLayoutParams
    //   742: astore #17
    //   744: goto -> 752
    //   747: getstatic com/scwang/smart/refresh/layout/SmartRefreshLayout.sDefaultMarginLP : Landroid/view/ViewGroup$MarginLayoutParams;
    //   750: astore #17
    //   752: iload_1
    //   753: aload #17
    //   755: getfield leftMargin : I
    //   758: aload #17
    //   760: getfield rightMargin : I
    //   763: iadd
    //   764: aload #19
    //   766: getfield width : I
    //   769: invokestatic getChildMeasureSpec : (III)I
    //   772: istore #7
    //   774: aload_0
    //   775: getfield mFooterHeight : I
    //   778: istore #6
    //   780: iload #6
    //   782: istore #5
    //   784: aload_0
    //   785: getfield mFooterHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   788: getfield ordinal : I
    //   791: getstatic com/scwang/smart/refresh/layout/constant/DimensionStatus.XmlLayoutUnNotify : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   794: getfield ordinal : I
    //   797: if_icmpge -> 1026
    //   800: aload #19
    //   802: getfield height : I
    //   805: ifle -> 879
    //   808: aload #19
    //   810: getfield height : I
    //   813: aload #17
    //   815: getfield topMargin : I
    //   818: iadd
    //   819: aload #17
    //   821: getfield bottomMargin : I
    //   824: iadd
    //   825: istore #6
    //   827: iload #6
    //   829: istore #5
    //   831: aload_0
    //   832: getfield mFooterHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   835: getstatic com/scwang/smart/refresh/layout/constant/DimensionStatus.XmlExactUnNotify : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   838: invokevirtual canReplaceWith : (Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
    //   841: ifeq -> 1026
    //   844: aload_0
    //   845: aload #19
    //   847: getfield height : I
    //   850: aload #17
    //   852: getfield topMargin : I
    //   855: iadd
    //   856: aload #17
    //   858: getfield bottomMargin : I
    //   861: iadd
    //   862: putfield mFooterHeight : I
    //   865: aload_0
    //   866: getstatic com/scwang/smart/refresh/layout/constant/DimensionStatus.XmlExactUnNotify : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   869: putfield mFooterHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   872: iload #6
    //   874: istore #5
    //   876: goto -> 1026
    //   879: iload #6
    //   881: istore #5
    //   883: aload #19
    //   885: getfield height : I
    //   888: bipush #-2
    //   890: if_icmpne -> 1026
    //   893: aload_0
    //   894: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   897: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   902: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.MatchLayout : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   905: if_acmpne -> 922
    //   908: iload #6
    //   910: istore #5
    //   912: aload_0
    //   913: getfield mFooterHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   916: getfield notified : Z
    //   919: ifne -> 1026
    //   922: iload_2
    //   923: invokestatic getSize : (I)I
    //   926: aload #17
    //   928: getfield bottomMargin : I
    //   931: isub
    //   932: aload #17
    //   934: getfield topMargin : I
    //   937: isub
    //   938: iconst_0
    //   939: invokestatic max : (II)I
    //   942: istore #14
    //   944: aload #20
    //   946: iload #7
    //   948: iload #14
    //   950: ldc_w -2147483648
    //   953: invokestatic makeMeasureSpec : (II)I
    //   956: invokevirtual measure : (II)V
    //   959: aload #20
    //   961: invokevirtual getMeasuredHeight : ()I
    //   964: istore #13
    //   966: iload #6
    //   968: istore #5
    //   970: iload #13
    //   972: ifle -> 1026
    //   975: iload #13
    //   977: iload #14
    //   979: if_icmpeq -> 1020
    //   982: aload_0
    //   983: getfield mFooterHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   986: getstatic com/scwang/smart/refresh/layout/constant/DimensionStatus.XmlWrapUnNotify : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   989: invokevirtual canReplaceWith : (Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;)Z
    //   992: ifeq -> 1020
    //   995: aload_0
    //   996: iload #13
    //   998: aload #17
    //   1000: getfield topMargin : I
    //   1003: iadd
    //   1004: aload #17
    //   1006: getfield bottomMargin : I
    //   1009: iadd
    //   1010: putfield mFooterHeight : I
    //   1013: aload_0
    //   1014: getstatic com/scwang/smart/refresh/layout/constant/DimensionStatus.XmlWrapUnNotify : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   1017: putfield mFooterHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   1020: iconst_m1
    //   1021: istore #5
    //   1023: goto -> 1026
    //   1026: aload_0
    //   1027: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   1030: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   1035: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.MatchLayout : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   1038: if_acmpne -> 1050
    //   1041: iload_2
    //   1042: invokestatic getSize : (I)I
    //   1045: istore #6
    //   1047: goto -> 1110
    //   1050: iload #5
    //   1052: istore #6
    //   1054: aload_0
    //   1055: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   1058: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
    //   1063: getfield scale : Z
    //   1066: ifeq -> 1047
    //   1069: iload #5
    //   1071: istore #6
    //   1073: iload #10
    //   1075: ifne -> 1047
    //   1078: aload_0
    //   1079: aload_0
    //   1080: getfield mEnableLoadMore : Z
    //   1083: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   1086: ifeq -> 1099
    //   1089: aload_0
    //   1090: getfield mSpinner : I
    //   1093: ineg
    //   1094: istore #5
    //   1096: goto -> 1102
    //   1099: iconst_0
    //   1100: istore #5
    //   1102: iconst_0
    //   1103: iload #5
    //   1105: invokestatic max : (II)I
    //   1108: istore #6
    //   1110: iload #6
    //   1112: iconst_m1
    //   1113: if_icmpeq -> 1147
    //   1116: aload #20
    //   1118: iload #7
    //   1120: iload #6
    //   1122: aload #17
    //   1124: getfield bottomMargin : I
    //   1127: isub
    //   1128: aload #17
    //   1130: getfield topMargin : I
    //   1133: isub
    //   1134: iconst_0
    //   1135: invokestatic max : (II)I
    //   1138: ldc_w 1073741824
    //   1141: invokestatic makeMeasureSpec : (II)I
    //   1144: invokevirtual measure : (II)V
    //   1147: aload_0
    //   1148: getfield mFooterHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   1151: getfield notified : Z
    //   1154: ifne -> 1214
    //   1157: aload_0
    //   1158: getfield mFooterMaxDragRate : F
    //   1161: fstore #4
    //   1163: fload #4
    //   1165: fstore_3
    //   1166: fload #4
    //   1168: ldc_w 10.0
    //   1171: fcmpg
    //   1172: ifge -> 1184
    //   1175: fload #4
    //   1177: aload_0
    //   1178: getfield mFooterHeight : I
    //   1181: i2f
    //   1182: fmul
    //   1183: fstore_3
    //   1184: aload_0
    //   1185: aload_0
    //   1186: getfield mFooterHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   1189: invokevirtual notified : ()Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   1192: putfield mFooterHeightStatus : Lcom/scwang/smart/refresh/layout/constant/DimensionStatus;
    //   1195: aload_0
    //   1196: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   1199: aload_0
    //   1200: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    //   1203: aload_0
    //   1204: getfield mFooterHeight : I
    //   1207: fload_3
    //   1208: f2i
    //   1209: invokeinterface onInitialized : (Lcom/scwang/smart/refresh/layout/api/RefreshKernel;II)V
    //   1214: iload #9
    //   1216: istore #5
    //   1218: iload #8
    //   1220: istore #6
    //   1222: iload #10
    //   1224: ifeq -> 1277
    //   1227: iload #9
    //   1229: istore #5
    //   1231: iload #8
    //   1233: istore #6
    //   1235: aload_0
    //   1236: aload_0
    //   1237: getfield mEnableLoadMore : Z
    //   1240: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   1243: ifeq -> 1277
    //   1246: iload #9
    //   1248: aload #20
    //   1250: invokevirtual getMeasuredWidth : ()I
    //   1253: iadd
    //   1254: istore #5
    //   1256: iload #8
    //   1258: aload #20
    //   1260: invokevirtual getMeasuredHeight : ()I
    //   1263: iadd
    //   1264: istore #6
    //   1266: goto -> 1277
    //   1269: iload #8
    //   1271: istore #6
    //   1273: iload #9
    //   1275: istore #5
    //   1277: aload_0
    //   1278: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    //   1281: astore #17
    //   1283: iload #5
    //   1285: istore #9
    //   1287: iload #6
    //   1289: istore #8
    //   1291: aload #17
    //   1293: ifnull -> 1620
    //   1296: iload #5
    //   1298: istore #9
    //   1300: iload #6
    //   1302: istore #8
    //   1304: aload #17
    //   1306: invokeinterface getView : ()Landroid/view/View;
    //   1311: aload #18
    //   1313: if_acmpne -> 1620
    //   1316: aload_0
    //   1317: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    //   1320: invokeinterface getView : ()Landroid/view/View;
    //   1325: astore #18
    //   1327: aload #18
    //   1329: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
    //   1332: astore #19
    //   1334: aload #19
    //   1336: instanceof android/view/ViewGroup$MarginLayoutParams
    //   1339: ifeq -> 1352
    //   1342: aload #19
    //   1344: checkcast android/view/ViewGroup$MarginLayoutParams
    //   1347: astore #17
    //   1349: goto -> 1357
    //   1352: getstatic com/scwang/smart/refresh/layout/SmartRefreshLayout.sDefaultMarginLP : Landroid/view/ViewGroup$MarginLayoutParams;
    //   1355: astore #17
    //   1357: aload_0
    //   1358: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   1361: ifnull -> 1396
    //   1364: aload_0
    //   1365: aload_0
    //   1366: getfield mEnableRefresh : Z
    //   1369: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   1372: ifeq -> 1396
    //   1375: aload_0
    //   1376: aload_0
    //   1377: getfield mEnableHeaderTranslationContent : Z
    //   1380: aload_0
    //   1381: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   1384: invokevirtual isEnableTranslationContent : (ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
    //   1387: ifeq -> 1396
    //   1390: iconst_1
    //   1391: istore #8
    //   1393: goto -> 1399
    //   1396: iconst_0
    //   1397: istore #8
    //   1399: aload_0
    //   1400: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   1403: ifnull -> 1438
    //   1406: aload_0
    //   1407: aload_0
    //   1408: getfield mEnableLoadMore : Z
    //   1411: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
    //   1414: ifeq -> 1438
    //   1417: aload_0
    //   1418: aload_0
    //   1419: getfield mEnableFooterTranslationContent : Z
    //   1422: aload_0
    //   1423: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    //   1426: invokevirtual isEnableTranslationContent : (ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
    //   1429: ifeq -> 1438
    //   1432: iconst_1
    //   1433: istore #7
    //   1435: goto -> 1441
    //   1438: iconst_0
    //   1439: istore #7
    //   1441: iload_1
    //   1442: aload_0
    //   1443: invokevirtual getPaddingLeft : ()I
    //   1446: aload_0
    //   1447: invokevirtual getPaddingRight : ()I
    //   1450: iadd
    //   1451: aload #17
    //   1453: getfield leftMargin : I
    //   1456: iadd
    //   1457: aload #17
    //   1459: getfield rightMargin : I
    //   1462: iadd
    //   1463: aload #19
    //   1465: getfield width : I
    //   1468: invokestatic getChildMeasureSpec : (III)I
    //   1471: istore #16
    //   1473: aload_0
    //   1474: invokevirtual getPaddingTop : ()I
    //   1477: istore #9
    //   1479: aload_0
    //   1480: invokevirtual getPaddingBottom : ()I
    //   1483: istore #15
    //   1485: aload #17
    //   1487: getfield topMargin : I
    //   1490: istore #13
    //   1492: aload #17
    //   1494: getfield bottomMargin : I
    //   1497: istore #14
    //   1499: iload #10
    //   1501: ifeq -> 1518
    //   1504: iload #8
    //   1506: ifeq -> 1518
    //   1509: aload_0
    //   1510: getfield mHeaderHeight : I
    //   1513: istore #8
    //   1515: goto -> 1521
    //   1518: iconst_0
    //   1519: istore #8
    //   1521: iload #10
    //   1523: ifeq -> 1540
    //   1526: iload #7
    //   1528: ifeq -> 1540
    //   1531: aload_0
    //   1532: getfield mFooterHeight : I
    //   1535: istore #7
    //   1537: goto -> 1543
    //   1540: iconst_0
    //   1541: istore #7
    //   1543: aload #18
    //   1545: iload #16
    //   1547: iload_2
    //   1548: iload #9
    //   1550: iload #15
    //   1552: iadd
    //   1553: iload #13
    //   1555: iadd
    //   1556: iload #14
    //   1558: iadd
    //   1559: iload #8
    //   1561: iadd
    //   1562: iload #7
    //   1564: iadd
    //   1565: aload #19
    //   1567: getfield height : I
    //   1570: invokestatic getChildMeasureSpec : (III)I
    //   1573: invokevirtual measure : (II)V
    //   1576: iload #5
    //   1578: aload #18
    //   1580: invokevirtual getMeasuredWidth : ()I
    //   1583: aload #17
    //   1585: getfield leftMargin : I
    //   1588: iadd
    //   1589: aload #17
    //   1591: getfield rightMargin : I
    //   1594: iadd
    //   1595: iadd
    //   1596: istore #9
    //   1598: iload #6
    //   1600: aload #18
    //   1602: invokevirtual getMeasuredHeight : ()I
    //   1605: aload #17
    //   1607: getfield topMargin : I
    //   1610: iadd
    //   1611: aload #17
    //   1613: getfield bottomMargin : I
    //   1616: iadd
    //   1617: iadd
    //   1618: istore #8
    //   1620: iinc #11, 1
    //   1623: iload #9
    //   1625: istore #7
    //   1627: iload #8
    //   1629: istore #6
    //   1631: goto -> 38
    //   1634: aload_0
    //   1635: invokevirtual getPaddingLeft : ()I
    //   1638: istore #10
    //   1640: aload_0
    //   1641: invokevirtual getPaddingRight : ()I
    //   1644: istore #5
    //   1646: aload_0
    //   1647: invokevirtual getPaddingTop : ()I
    //   1650: istore #8
    //   1652: aload_0
    //   1653: invokevirtual getPaddingBottom : ()I
    //   1656: istore #9
    //   1658: aload_0
    //   1659: iload #7
    //   1661: iload #10
    //   1663: iload #5
    //   1665: iadd
    //   1666: iadd
    //   1667: aload_0
    //   1668: invokespecial getSuggestedMinimumWidth : ()I
    //   1671: invokestatic max : (II)I
    //   1674: iload_1
    //   1675: invokestatic resolveSize : (II)I
    //   1678: iload #6
    //   1680: iload #8
    //   1682: iload #9
    //   1684: iadd
    //   1685: iadd
    //   1686: aload_0
    //   1687: invokespecial getSuggestedMinimumHeight : ()I
    //   1690: invokestatic max : (II)I
    //   1693: iload_2
    //   1694: invokestatic resolveSize : (II)I
    //   1697: invokespecial setMeasuredDimension : (II)V
    //   1700: aload_0
    //   1701: aload_0
    //   1702: invokevirtual getMeasuredWidth : ()I
    //   1705: i2f
    //   1706: fconst_2
    //   1707: fdiv
    //   1708: putfield mLastTouchX : F
    //   1711: return
  }
  
  public boolean onNestedFling(View paramView, float paramFloat1, float paramFloat2, boolean paramBoolean) {
    return this.mNestedChild.dispatchNestedFling(paramFloat1, paramFloat2, paramBoolean);
  }
  
  public boolean onNestedPreFling(View paramView, float paramFloat1, float paramFloat2) {
    return ((this.mFooterLocked && paramFloat2 > 0.0F) || startFlingIfNeed(-paramFloat2) || this.mNestedChild.dispatchNestedPreFling(paramFloat1, paramFloat2));
  }
  
  public void onNestedPreScroll(View paramView, int paramInt1, int paramInt2, int[] paramArrayOfint) {
    int i;
    int j = this.mTotalUnconsumed;
    byte b = 0;
    if (paramInt2 * j > 0) {
      if (Math.abs(paramInt2) > Math.abs(this.mTotalUnconsumed)) {
        i = this.mTotalUnconsumed;
        this.mTotalUnconsumed = 0;
      } else {
        this.mTotalUnconsumed -= paramInt2;
        i = paramInt2;
      } 
      moveSpinnerInfinitely(this.mTotalUnconsumed);
    } else {
      i = b;
      if (paramInt2 > 0) {
        i = b;
        if (this.mFooterLocked) {
          i = j - paramInt2;
          this.mTotalUnconsumed = i;
          moveSpinnerInfinitely(i);
          i = paramInt2;
        } 
      } 
    } 
    this.mNestedChild.dispatchNestedPreScroll(paramInt1, paramInt2 - i, paramArrayOfint, null);
    paramArrayOfint[1] = paramArrayOfint[1] + i;
  }
  
  public void onNestedScroll(View paramView, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    // Byte code:
    //   0: aload_0
    //   1: getfield mNestedChild : Landroidx/core/view/NestedScrollingChildHelper;
    //   4: iload_2
    //   5: iload_3
    //   6: iload #4
    //   8: iload #5
    //   10: aload_0
    //   11: getfield mParentOffsetInWindow : [I
    //   14: invokevirtual dispatchNestedScroll : (IIII[I)Z
    //   17: istore #6
    //   19: iload #5
    //   21: aload_0
    //   22: getfield mParentOffsetInWindow : [I
    //   25: iconst_1
    //   26: iaload
    //   27: iadd
    //   28: istore_2
    //   29: iload_2
    //   30: ifge -> 81
    //   33: aload_0
    //   34: getfield mEnableRefresh : Z
    //   37: ifne -> 47
    //   40: aload_0
    //   41: getfield mEnableOverScrollDrag : Z
    //   44: ifeq -> 81
    //   47: aload_0
    //   48: getfield mTotalUnconsumed : I
    //   51: ifne -> 133
    //   54: aload_0
    //   55: getfield mScrollBoundaryDecider : Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;
    //   58: astore_1
    //   59: aload_1
    //   60: ifnull -> 133
    //   63: aload_1
    //   64: aload_0
    //   65: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    //   68: invokeinterface getView : ()Landroid/view/View;
    //   73: invokeinterface canRefresh : (Landroid/view/View;)Z
    //   78: ifne -> 133
    //   81: iload_2
    //   82: ifle -> 222
    //   85: aload_0
    //   86: getfield mEnableLoadMore : Z
    //   89: ifne -> 99
    //   92: aload_0
    //   93: getfield mEnableOverScrollDrag : Z
    //   96: ifeq -> 222
    //   99: aload_0
    //   100: getfield mTotalUnconsumed : I
    //   103: ifne -> 133
    //   106: aload_0
    //   107: getfield mScrollBoundaryDecider : Lcom/scwang/smart/refresh/layout/listener/ScrollBoundaryDecider;
    //   110: astore_1
    //   111: aload_1
    //   112: ifnull -> 133
    //   115: aload_1
    //   116: aload_0
    //   117: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
    //   120: invokeinterface getView : ()Landroid/view/View;
    //   125: invokeinterface canLoadMore : (Landroid/view/View;)Z
    //   130: ifeq -> 222
    //   133: aload_0
    //   134: getfield mViceState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    //   137: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.None : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    //   140: if_acmpeq -> 153
    //   143: aload_0
    //   144: getfield mViceState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    //   147: getfield isOpening : Z
    //   150: ifeq -> 204
    //   153: aload_0
    //   154: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    //   157: astore #7
    //   159: iload_2
    //   160: ifle -> 170
    //   163: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.PullUpToLoad : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    //   166: astore_1
    //   167: goto -> 174
    //   170: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.PullDownToRefresh : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
    //   173: astore_1
    //   174: aload #7
    //   176: aload_1
    //   177: invokeinterface setState : (Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
    //   182: pop
    //   183: iload #6
    //   185: ifne -> 204
    //   188: aload_0
    //   189: invokevirtual getParent : ()Landroid/view/ViewParent;
    //   192: astore_1
    //   193: aload_1
    //   194: ifnull -> 204
    //   197: aload_1
    //   198: iconst_1
    //   199: invokeinterface requestDisallowInterceptTouchEvent : (Z)V
    //   204: aload_0
    //   205: getfield mTotalUnconsumed : I
    //   208: iload_2
    //   209: isub
    //   210: istore_2
    //   211: aload_0
    //   212: iload_2
    //   213: putfield mTotalUnconsumed : I
    //   216: aload_0
    //   217: iload_2
    //   218: i2f
    //   219: invokevirtual moveSpinnerInfinitely : (F)V
    //   222: aload_0
    //   223: getfield mFooterLocked : Z
    //   226: ifeq -> 238
    //   229: iload_3
    //   230: ifge -> 238
    //   233: aload_0
    //   234: iconst_0
    //   235: putfield mFooterLocked : Z
    //   238: return
  }
  
  public void onNestedScrollAccepted(View paramView1, View paramView2, int paramInt) {
    this.mNestedParent.onNestedScrollAccepted(paramView1, paramView2, paramInt);
    this.mNestedChild.startNestedScroll(paramInt & 0x2);
    this.mTotalUnconsumed = this.mSpinner;
    this.mNestedInProgress = true;
    interceptAnimatorByAction(0);
  }
  
  public boolean onStartNestedScroll(View paramView1, View paramView2, int paramInt) {
    boolean bool;
    if (isEnabled() && isNestedScrollingEnabled() && (paramInt & 0x2) != 0 && (this.mEnableOverScrollDrag || this.mEnableRefresh || this.mEnableLoadMore)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public void onStopNestedScroll(View paramView) {
    this.mNestedParent.onStopNestedScroll(paramView);
    this.mNestedInProgress = false;
    this.mTotalUnconsumed = 0;
    overSpinner();
    this.mNestedChild.stopNestedScroll();
  }
  
  protected void overSpinner() {
    if (this.mState == RefreshState.TwoLevel) {
      if (this.mCurrentVelocity > -1000 && this.mSpinner > getHeight() / 2) {
        ValueAnimator valueAnimator = this.mKernel.animSpinner(getHeight());
        if (valueAnimator != null)
          valueAnimator.setDuration(this.mFloorDuration); 
      } else if (this.mIsBeingDragged) {
        this.mKernel.finishTwoLevel();
      } 
    } else {
      if (this.mState == RefreshState.Loading || (this.mEnableFooterFollowWhenNoMoreData && this.mFooterNoMoreData && this.mFooterNoMoreDataEffective && this.mSpinner < 0 && isEnableRefreshOrLoadMore(this.mEnableLoadMore))) {
        int i = this.mSpinner;
        int j = this.mFooterHeight;
        if (i < -j) {
          this.mKernel.animSpinner(-j);
        } else if (i > 0) {
          this.mKernel.animSpinner(0);
        } 
        return;
      } 
      if (this.mState == RefreshState.Refreshing) {
        int i = this.mSpinner;
        int j = this.mHeaderHeight;
        if (i > j) {
          this.mKernel.animSpinner(j);
        } else if (i < 0) {
          this.mKernel.animSpinner(0);
        } 
      } else if (this.mState == RefreshState.PullDownToRefresh) {
        this.mKernel.setState(RefreshState.PullDownCanceled);
      } else if (this.mState == RefreshState.PullUpToLoad) {
        this.mKernel.setState(RefreshState.PullUpCanceled);
      } else if (this.mState == RefreshState.ReleaseToRefresh) {
        this.mKernel.setState(RefreshState.Refreshing);
      } else if (this.mState == RefreshState.ReleaseToLoad) {
        this.mKernel.setState(RefreshState.Loading);
      } else if (this.mState == RefreshState.ReleaseToTwoLevel) {
        this.mKernel.setState(RefreshState.TwoLevelReleased);
      } else if (this.mState == RefreshState.RefreshReleased) {
        if (this.reboundAnimator == null)
          this.mKernel.animSpinner(this.mHeaderHeight); 
      } else if (this.mState == RefreshState.LoadReleased) {
        if (this.reboundAnimator == null)
          this.mKernel.animSpinner(-this.mFooterHeight); 
      } else if (this.mState != RefreshState.LoadFinish && this.mSpinner != 0) {
        this.mKernel.animSpinner(0);
      } 
    } 
  }
  
  public void requestDisallowInterceptTouchEvent(boolean paramBoolean) {
    if (ViewCompat.isNestedScrollingEnabled(this.mRefreshContent.getScrollableView())) {
      this.mEnableDisallowIntercept = paramBoolean;
      super.requestDisallowInterceptTouchEvent(paramBoolean);
    } 
  }
  
  public RefreshLayout resetNoMoreData() {
    return setNoMoreData(false);
  }
  
  public RefreshLayout setDisableContentWhenLoading(boolean paramBoolean) {
    this.mDisableContentWhenLoading = paramBoolean;
    return this;
  }
  
  public RefreshLayout setDisableContentWhenRefresh(boolean paramBoolean) {
    this.mDisableContentWhenRefresh = paramBoolean;
    return this;
  }
  
  public RefreshLayout setDragRate(float paramFloat) {
    this.mDragRate = paramFloat;
    return this;
  }
  
  public RefreshLayout setEnableAutoLoadMore(boolean paramBoolean) {
    this.mEnableAutoLoadMore = paramBoolean;
    return this;
  }
  
  public RefreshLayout setEnableClipFooterWhenFixedBehind(boolean paramBoolean) {
    this.mEnableClipFooterWhenFixedBehind = paramBoolean;
    return this;
  }
  
  public RefreshLayout setEnableClipHeaderWhenFixedBehind(boolean paramBoolean) {
    this.mEnableClipHeaderWhenFixedBehind = paramBoolean;
    return this;
  }
  
  public RefreshLayout setEnableFooterFollowWhenNoMoreData(boolean paramBoolean) {
    this.mEnableFooterFollowWhenNoMoreData = paramBoolean;
    return this;
  }
  
  public RefreshLayout setEnableFooterTranslationContent(boolean paramBoolean) {
    this.mEnableFooterTranslationContent = paramBoolean;
    this.mManualFooterTranslationContent = true;
    return this;
  }
  
  public RefreshLayout setEnableHeaderTranslationContent(boolean paramBoolean) {
    this.mEnableHeaderTranslationContent = paramBoolean;
    this.mManualHeaderTranslationContent = true;
    return this;
  }
  
  public RefreshLayout setEnableLoadMore(boolean paramBoolean) {
    this.mManualLoadMore = true;
    this.mEnableLoadMore = paramBoolean;
    return this;
  }
  
  public RefreshLayout setEnableLoadMoreWhenContentNotFull(boolean paramBoolean) {
    this.mEnableLoadMoreWhenContentNotFull = paramBoolean;
    RefreshContent refreshContent = this.mRefreshContent;
    if (refreshContent != null)
      refreshContent.setEnableLoadMoreWhenContentNotFull(paramBoolean); 
    return this;
  }
  
  public RefreshLayout setEnableNestedScroll(boolean paramBoolean) {
    setNestedScrollingEnabled(paramBoolean);
    return this;
  }
  
  public RefreshLayout setEnableOverScrollBounce(boolean paramBoolean) {
    this.mEnableOverScrollBounce = paramBoolean;
    return this;
  }
  
  public RefreshLayout setEnableOverScrollDrag(boolean paramBoolean) {
    this.mEnableOverScrollDrag = paramBoolean;
    return this;
  }
  
  public RefreshLayout setEnablePureScrollMode(boolean paramBoolean) {
    this.mEnablePureScrollMode = paramBoolean;
    return this;
  }
  
  public RefreshLayout setEnableRefresh(boolean paramBoolean) {
    this.mEnableRefresh = paramBoolean;
    return this;
  }
  
  public RefreshLayout setEnableScrollContentWhenLoaded(boolean paramBoolean) {
    this.mEnableScrollContentWhenLoaded = paramBoolean;
    return this;
  }
  
  public RefreshLayout setEnableScrollContentWhenRefreshed(boolean paramBoolean) {
    this.mEnableScrollContentWhenRefreshed = paramBoolean;
    return this;
  }
  
  public RefreshLayout setFixedFooterViewId(int paramInt) {
    this.mFixedFooterViewId = paramInt;
    return this;
  }
  
  public RefreshLayout setFixedHeaderViewId(int paramInt) {
    this.mFixedHeaderViewId = paramInt;
    return this;
  }
  
  public RefreshLayout setFooterHeight(float paramFloat) {
    return setFooterHeightPx(SmartUtil.dp2px(paramFloat));
  }
  
  public RefreshLayout setFooterHeightPx(int paramInt) {
    if (paramInt == this.mFooterHeight)
      return this; 
    if (this.mFooterHeightStatus.canReplaceWith(DimensionStatus.CodeExact)) {
      this.mFooterHeight = paramInt;
      if (this.mRefreshFooter != null && this.mAttachedToWindow && this.mFooterHeightStatus.notified) {
        SpinnerStyle spinnerStyle = this.mRefreshFooter.getSpinnerStyle();
        if (spinnerStyle != SpinnerStyle.MatchLayout && !spinnerStyle.scale) {
          ViewGroup.MarginLayoutParams marginLayoutParams;
          View view = this.mRefreshFooter.getView();
          ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
          if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
            marginLayoutParams = (ViewGroup.MarginLayoutParams)layoutParams;
          } else {
            marginLayoutParams = sDefaultMarginLP;
          } 
          int i = View.MeasureSpec.makeMeasureSpec(view.getMeasuredWidth(), 1073741824);
          int k = this.mFooterHeight;
          int j = marginLayoutParams.bottomMargin;
          int m = marginLayoutParams.topMargin;
          paramInt = 0;
          view.measure(i, View.MeasureSpec.makeMeasureSpec(Math.max(k - j - m, 0), 1073741824));
          i = marginLayoutParams.leftMargin;
          m = marginLayoutParams.topMargin;
          j = getMeasuredHeight();
          k = this.mFooterInsetStart;
          if (spinnerStyle != SpinnerStyle.Translate)
            paramInt = this.mFooterHeight; 
          paramInt = m + j - k - paramInt;
          view.layout(i, paramInt, view.getMeasuredWidth() + i, view.getMeasuredHeight() + paramInt);
        } 
        float f2 = this.mFooterMaxDragRate;
        float f1 = f2;
        if (f2 < 10.0F)
          f1 = f2 * this.mFooterHeight; 
        this.mFooterHeightStatus = DimensionStatus.CodeExact;
        this.mRefreshFooter.onInitialized(this.mKernel, this.mFooterHeight, (int)f1);
      } else {
        this.mFooterHeightStatus = DimensionStatus.CodeExactUnNotify;
      } 
    } 
    return this;
  }
  
  public RefreshLayout setFooterInsetStart(float paramFloat) {
    this.mFooterInsetStart = SmartUtil.dp2px(paramFloat);
    return this;
  }
  
  public RefreshLayout setFooterInsetStartPx(int paramInt) {
    this.mFooterInsetStart = paramInt;
    return this;
  }
  
  public RefreshLayout setFooterMaxDragRate(float paramFloat) {
    this.mFooterMaxDragRate = paramFloat;
    RefreshComponent refreshComponent = this.mRefreshFooter;
    if (refreshComponent != null && this.mAttachedToWindow) {
      float f = paramFloat;
      if (paramFloat < 10.0F)
        f = paramFloat * this.mFooterHeight; 
      refreshComponent.onInitialized(this.mKernel, this.mFooterHeight, (int)f);
    } else {
      this.mFooterHeightStatus = this.mFooterHeightStatus.unNotify();
    } 
    return this;
  }
  
  public RefreshLayout setFooterTranslationViewId(int paramInt) {
    this.mFooterTranslationViewId = paramInt;
    return this;
  }
  
  public RefreshLayout setFooterTriggerRate(float paramFloat) {
    this.mFooterTriggerRate = paramFloat;
    return this;
  }
  
  public RefreshLayout setHeaderHeight(float paramFloat) {
    return setHeaderHeightPx(SmartUtil.dp2px(paramFloat));
  }
  
  public RefreshLayout setHeaderHeightPx(int paramInt) {
    if (paramInt == this.mHeaderHeight)
      return this; 
    if (this.mHeaderHeightStatus.canReplaceWith(DimensionStatus.CodeExact)) {
      this.mHeaderHeight = paramInt;
      if (this.mRefreshHeader != null && this.mAttachedToWindow && this.mHeaderHeightStatus.notified) {
        SpinnerStyle spinnerStyle = this.mRefreshHeader.getSpinnerStyle();
        if (spinnerStyle != SpinnerStyle.MatchLayout && !spinnerStyle.scale) {
          ViewGroup.MarginLayoutParams marginLayoutParams;
          View view = this.mRefreshHeader.getView();
          ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
          if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
            marginLayoutParams = (ViewGroup.MarginLayoutParams)layoutParams;
          } else {
            marginLayoutParams = sDefaultMarginLP;
          } 
          int j = View.MeasureSpec.makeMeasureSpec(view.getMeasuredWidth(), 1073741824);
          int k = this.mHeaderHeight;
          int m = marginLayoutParams.bottomMargin;
          int i = marginLayoutParams.topMargin;
          paramInt = 0;
          view.measure(j, View.MeasureSpec.makeMeasureSpec(Math.max(k - m - i, 0), 1073741824));
          i = marginLayoutParams.leftMargin;
          j = marginLayoutParams.topMargin;
          k = this.mHeaderInsetStart;
          if (spinnerStyle == SpinnerStyle.Translate)
            paramInt = this.mHeaderHeight; 
          paramInt = j + k - paramInt;
          view.layout(i, paramInt, view.getMeasuredWidth() + i, view.getMeasuredHeight() + paramInt);
        } 
        float f2 = this.mHeaderMaxDragRate;
        float f1 = f2;
        if (f2 < 10.0F)
          f1 = f2 * this.mHeaderHeight; 
        paramInt = (int)f1;
        this.mHeaderHeightStatus = DimensionStatus.CodeExact;
        this.mRefreshHeader.onInitialized(this.mKernel, this.mHeaderHeight, paramInt);
      } else {
        this.mHeaderHeightStatus = DimensionStatus.CodeExactUnNotify;
      } 
    } 
    return this;
  }
  
  public RefreshLayout setHeaderInsetStart(float paramFloat) {
    this.mHeaderInsetStart = SmartUtil.dp2px(paramFloat);
    return this;
  }
  
  public RefreshLayout setHeaderInsetStartPx(int paramInt) {
    this.mHeaderInsetStart = paramInt;
    return this;
  }
  
  public RefreshLayout setHeaderMaxDragRate(float paramFloat) {
    this.mHeaderMaxDragRate = paramFloat;
    RefreshComponent refreshComponent = this.mRefreshHeader;
    if (refreshComponent != null && this.mAttachedToWindow) {
      float f = paramFloat;
      if (paramFloat < 10.0F)
        f = paramFloat * this.mHeaderHeight; 
      int i = (int)f;
      refreshComponent.onInitialized(this.mKernel, this.mHeaderHeight, i);
    } else {
      this.mHeaderHeightStatus = this.mHeaderHeightStatus.unNotify();
    } 
    return this;
  }
  
  public RefreshLayout setHeaderTranslationViewId(int paramInt) {
    this.mHeaderTranslationViewId = paramInt;
    return this;
  }
  
  public RefreshLayout setHeaderTriggerRate(float paramFloat) {
    this.mHeaderTriggerRate = paramFloat;
    return this;
  }
  
  public void setNestedScrollingEnabled(boolean paramBoolean) {
    this.mEnableNestedScrolling = paramBoolean;
    this.mNestedChild.setNestedScrollingEnabled(paramBoolean);
  }
  
  public RefreshLayout setNoMoreData(boolean paramBoolean) {
    if (this.mState == RefreshState.Refreshing && paramBoolean) {
      finishRefreshWithNoMoreData();
    } else if (this.mState == RefreshState.Loading && paramBoolean) {
      finishLoadMoreWithNoMoreData();
    } else if (this.mFooterNoMoreData != paramBoolean) {
      this.mFooterNoMoreData = paramBoolean;
      RefreshComponent refreshComponent = this.mRefreshFooter;
      if (refreshComponent instanceof RefreshFooter)
        if (((RefreshFooter)refreshComponent).setNoMoreData(paramBoolean)) {
          this.mFooterNoMoreDataEffective = true;
          if (this.mFooterNoMoreData && this.mEnableFooterFollowWhenNoMoreData && this.mSpinner > 0 && this.mRefreshFooter.getSpinnerStyle() == SpinnerStyle.Translate && isEnableRefreshOrLoadMore(this.mEnableLoadMore) && isEnableTranslationContent(this.mEnableRefresh, this.mRefreshHeader))
            this.mRefreshFooter.getView().setTranslationY(this.mSpinner); 
        } else {
          this.mFooterNoMoreDataEffective = false;
          (new RuntimeException("Footer:" + this.mRefreshFooter + " NoMoreData is not supported.(不支持NoMoreData，请使用[ClassicsFooter]或者[自定义Footer并实现setNoMoreData方法且返回true])")).printStackTrace();
        }  
    } 
    return this;
  }
  
  public RefreshLayout setOnLoadMoreListener(OnLoadMoreListener paramOnLoadMoreListener) {
    this.mLoadMoreListener = paramOnLoadMoreListener;
    if (this.mEnableLoadMore || (!this.mManualLoadMore && paramOnLoadMoreListener != null)) {
      boolean bool1 = true;
      this.mEnableLoadMore = bool1;
      return this;
    } 
    boolean bool = false;
    this.mEnableLoadMore = bool;
    return this;
  }
  
  public RefreshLayout setOnMultiListener(OnMultiListener paramOnMultiListener) {
    this.mOnMultiListener = paramOnMultiListener;
    return this;
  }
  
  public RefreshLayout setOnRefreshListener(OnRefreshListener paramOnRefreshListener) {
    this.mRefreshListener = paramOnRefreshListener;
    return this;
  }
  
  public RefreshLayout setOnRefreshLoadMoreListener(OnRefreshLoadMoreListener paramOnRefreshLoadMoreListener) {
    this.mRefreshListener = (OnRefreshListener)paramOnRefreshLoadMoreListener;
    this.mLoadMoreListener = (OnLoadMoreListener)paramOnRefreshLoadMoreListener;
    if (this.mEnableLoadMore || (!this.mManualLoadMore && paramOnRefreshLoadMoreListener != null)) {
      boolean bool1 = true;
      this.mEnableLoadMore = bool1;
      return this;
    } 
    boolean bool = false;
    this.mEnableLoadMore = bool;
    return this;
  }
  
  public RefreshLayout setPrimaryColors(int... paramVarArgs) {
    RefreshComponent refreshComponent = this.mRefreshHeader;
    if (refreshComponent != null)
      refreshComponent.setPrimaryColors(paramVarArgs); 
    refreshComponent = this.mRefreshFooter;
    if (refreshComponent != null)
      refreshComponent.setPrimaryColors(paramVarArgs); 
    this.mPrimaryColors = paramVarArgs;
    return this;
  }
  
  public RefreshLayout setPrimaryColorsId(int... paramVarArgs) {
    int[] arrayOfInt = new int[paramVarArgs.length];
    for (byte b = 0; b < paramVarArgs.length; b++)
      arrayOfInt[b] = ContextCompat.getColor(getContext(), paramVarArgs[b]); 
    setPrimaryColors(arrayOfInt);
    return this;
  }
  
  public RefreshLayout setReboundDuration(int paramInt) {
    this.mReboundDuration = paramInt;
    return this;
  }
  
  public RefreshLayout setReboundInterpolator(Interpolator paramInterpolator) {
    this.mReboundInterpolator = paramInterpolator;
    return this;
  }
  
  public RefreshLayout setRefreshContent(View paramView) {
    return setRefreshContent(paramView, 0, 0);
  }
  
  public RefreshLayout setRefreshContent(View paramView, int paramInt1, int paramInt2) {
    RefreshContent refreshContent = this.mRefreshContent;
    if (refreshContent != null)
      removeView(refreshContent.getView()); 
    int i = paramInt1;
    if (paramInt1 == 0)
      i = -1; 
    paramInt1 = paramInt2;
    if (paramInt2 == 0)
      paramInt1 = -1; 
    LayoutParams layoutParams = new LayoutParams(i, paramInt1);
    ViewGroup.LayoutParams layoutParams1 = paramView.getLayoutParams();
    if (layoutParams1 instanceof LayoutParams)
      layoutParams = (LayoutParams)layoutParams1; 
    addView(paramView, getChildCount(), (ViewGroup.LayoutParams)layoutParams);
    this.mRefreshContent = (RefreshContent)new RefreshContentWrapper(paramView);
    if (this.mAttachedToWindow) {
      View view = findViewById(this.mFixedHeaderViewId);
      paramView = findViewById(this.mFixedFooterViewId);
      this.mRefreshContent.setScrollBoundaryDecider(this.mScrollBoundaryDecider);
      this.mRefreshContent.setEnableLoadMoreWhenContentNotFull(this.mEnableLoadMoreWhenContentNotFull);
      this.mRefreshContent.setUpComponent(this.mKernel, view, paramView);
    } 
    RefreshComponent refreshComponent = this.mRefreshHeader;
    if (refreshComponent != null && (refreshComponent.getSpinnerStyle()).front)
      bringChildToFront(this.mRefreshHeader.getView()); 
    refreshComponent = this.mRefreshFooter;
    if (refreshComponent != null && (refreshComponent.getSpinnerStyle()).front)
      bringChildToFront(this.mRefreshFooter.getView()); 
    return this;
  }
  
  public RefreshLayout setRefreshFooter(RefreshFooter paramRefreshFooter) {
    return setRefreshFooter(paramRefreshFooter, 0, 0);
  }
  
  public RefreshLayout setRefreshFooter(RefreshFooter paramRefreshFooter, int paramInt1, int paramInt2) {
    boolean bool;
    RefreshComponent refreshComponent = this.mRefreshFooter;
    if (refreshComponent != null)
      removeView(refreshComponent.getView()); 
    this.mRefreshFooter = (RefreshComponent)paramRefreshFooter;
    this.mFooterLocked = false;
    this.mFooterBackgroundColor = 0;
    this.mFooterNoMoreDataEffective = false;
    this.mFooterNeedTouchEventWhenLoading = false;
    this.mFooterHeightStatus = DimensionStatus.DefaultUnNotify;
    if (!this.mManualLoadMore || this.mEnableLoadMore) {
      bool = true;
    } else {
      bool = false;
    } 
    this.mEnableLoadMore = bool;
    int i = paramInt1;
    if (paramInt1 == 0)
      i = -1; 
    paramInt1 = paramInt2;
    if (paramInt2 == 0)
      paramInt1 = -2; 
    LayoutParams layoutParams2 = new LayoutParams(i, paramInt1);
    ViewGroup.LayoutParams layoutParams = paramRefreshFooter.getView().getLayoutParams();
    LayoutParams layoutParams1 = layoutParams2;
    if (layoutParams instanceof LayoutParams)
      layoutParams1 = (LayoutParams)layoutParams; 
    if ((this.mRefreshFooter.getSpinnerStyle()).front) {
      addView(this.mRefreshFooter.getView(), getChildCount(), (ViewGroup.LayoutParams)layoutParams1);
    } else {
      addView(this.mRefreshFooter.getView(), 0, (ViewGroup.LayoutParams)layoutParams1);
    } 
    int[] arrayOfInt = this.mPrimaryColors;
    if (arrayOfInt != null) {
      RefreshComponent refreshComponent1 = this.mRefreshFooter;
      if (refreshComponent1 != null)
        refreshComponent1.setPrimaryColors(arrayOfInt); 
    } 
    return this;
  }
  
  public RefreshLayout setRefreshHeader(RefreshHeader paramRefreshHeader) {
    return setRefreshHeader(paramRefreshHeader, 0, 0);
  }
  
  public RefreshLayout setRefreshHeader(RefreshHeader paramRefreshHeader, int paramInt1, int paramInt2) {
    RefreshComponent refreshComponent = this.mRefreshHeader;
    if (refreshComponent != null)
      removeView(refreshComponent.getView()); 
    this.mRefreshHeader = (RefreshComponent)paramRefreshHeader;
    this.mHeaderBackgroundColor = 0;
    this.mHeaderNeedTouchEventWhenRefreshing = false;
    this.mHeaderHeightStatus = DimensionStatus.DefaultUnNotify;
    int i = paramInt1;
    if (paramInt1 == 0)
      i = -1; 
    paramInt1 = paramInt2;
    if (paramInt2 == 0)
      paramInt1 = -2; 
    LayoutParams layoutParams2 = new LayoutParams(i, paramInt1);
    ViewGroup.LayoutParams layoutParams = paramRefreshHeader.getView().getLayoutParams();
    LayoutParams layoutParams1 = layoutParams2;
    if (layoutParams instanceof LayoutParams)
      layoutParams1 = (LayoutParams)layoutParams; 
    if ((this.mRefreshHeader.getSpinnerStyle()).front) {
      addView(this.mRefreshHeader.getView(), getChildCount(), (ViewGroup.LayoutParams)layoutParams1);
    } else {
      addView(this.mRefreshHeader.getView(), 0, (ViewGroup.LayoutParams)layoutParams1);
    } 
    int[] arrayOfInt = this.mPrimaryColors;
    if (arrayOfInt != null) {
      RefreshComponent refreshComponent1 = this.mRefreshHeader;
      if (refreshComponent1 != null)
        refreshComponent1.setPrimaryColors(arrayOfInt); 
    } 
    return this;
  }
  
  public RefreshLayout setScrollBoundaryDecider(ScrollBoundaryDecider paramScrollBoundaryDecider) {
    this.mScrollBoundaryDecider = paramScrollBoundaryDecider;
    RefreshContent refreshContent = this.mRefreshContent;
    if (refreshContent != null)
      refreshContent.setScrollBoundaryDecider(paramScrollBoundaryDecider); 
    return this;
  }
  
  protected void setStateDirectLoading(boolean paramBoolean) {
    if (this.mState != RefreshState.Loading) {
      this.mLastOpenTime = System.currentTimeMillis();
      this.mFooterLocked = true;
      notifyStateChanged(RefreshState.Loading);
      OnLoadMoreListener onLoadMoreListener = this.mLoadMoreListener;
      if (onLoadMoreListener != null) {
        if (paramBoolean)
          onLoadMoreListener.onLoadMore(this); 
      } else if (this.mOnMultiListener == null) {
        finishLoadMore(2000);
      } 
      RefreshComponent refreshComponent = this.mRefreshFooter;
      if (refreshComponent != null) {
        float f2 = this.mFooterMaxDragRate;
        float f1 = f2;
        if (f2 < 10.0F)
          f1 = f2 * this.mFooterHeight; 
        refreshComponent.onStartAnimator(this, this.mFooterHeight, (int)f1);
      } 
      OnMultiListener onMultiListener = this.mOnMultiListener;
      if (onMultiListener != null && this.mRefreshFooter instanceof RefreshFooter) {
        if (paramBoolean)
          onMultiListener.onLoadMore(this); 
        float f2 = this.mFooterMaxDragRate;
        float f1 = f2;
        if (f2 < 10.0F)
          f1 = f2 * this.mFooterHeight; 
        this.mOnMultiListener.onFooterStartAnimator((RefreshFooter)this.mRefreshFooter, this.mFooterHeight, (int)f1);
      } 
    } 
  }
  
  protected void setStateLoading(final boolean notify) {
    AnimatorListenerAdapter animatorListenerAdapter = new AnimatorListenerAdapter() {
        final SmartRefreshLayout this$0;
        
        final boolean val$notify;
        
        public void onAnimationEnd(Animator param1Animator) {
          if (param1Animator != null && param1Animator.getDuration() == 0L)
            return; 
          SmartRefreshLayout.this.setStateDirectLoading(notify);
        }
      };
    notifyStateChanged(RefreshState.LoadReleased);
    ValueAnimator valueAnimator = this.mKernel.animSpinner(-this.mFooterHeight);
    if (valueAnimator != null)
      valueAnimator.addListener((Animator.AnimatorListener)animatorListenerAdapter); 
    RefreshComponent refreshComponent = this.mRefreshFooter;
    if (refreshComponent != null) {
      float f2 = this.mFooterMaxDragRate;
      float f1 = f2;
      if (f2 < 10.0F)
        f1 = f2 * this.mFooterHeight; 
      refreshComponent.onReleased(this, this.mFooterHeight, (int)f1);
    } 
    OnMultiListener onMultiListener = this.mOnMultiListener;
    if (onMultiListener != null) {
      RefreshComponent refreshComponent1 = this.mRefreshFooter;
      if (refreshComponent1 instanceof RefreshFooter) {
        float f2 = this.mFooterMaxDragRate;
        float f1 = f2;
        if (f2 < 10.0F)
          f1 = f2 * this.mFooterHeight; 
        onMultiListener.onFooterReleased((RefreshFooter)refreshComponent1, this.mFooterHeight, (int)f1);
      } 
    } 
    if (valueAnimator == null)
      animatorListenerAdapter.onAnimationEnd(null); 
  }
  
  protected void setStateRefreshing(final boolean notify) {
    AnimatorListenerAdapter animatorListenerAdapter = new AnimatorListenerAdapter() {
        final SmartRefreshLayout this$0;
        
        final boolean val$notify;
        
        public void onAnimationEnd(Animator param1Animator) {
          if (param1Animator != null && param1Animator.getDuration() == 0L)
            return; 
          SmartRefreshLayout.this.mLastOpenTime = System.currentTimeMillis();
          SmartRefreshLayout.this.notifyStateChanged(RefreshState.Refreshing);
          if (SmartRefreshLayout.this.mRefreshListener != null) {
            if (notify)
              SmartRefreshLayout.this.mRefreshListener.onRefresh(SmartRefreshLayout.this); 
          } else if (SmartRefreshLayout.this.mOnMultiListener == null) {
            SmartRefreshLayout.this.finishRefresh(3000);
          } 
          if (SmartRefreshLayout.this.mRefreshHeader != null) {
            float f;
            if (SmartRefreshLayout.this.mHeaderMaxDragRate < 10.0F) {
              f = SmartRefreshLayout.this.mHeaderHeight * SmartRefreshLayout.this.mHeaderMaxDragRate;
            } else {
              f = SmartRefreshLayout.this.mHeaderMaxDragRate;
            } 
            int i = (int)f;
            RefreshComponent refreshComponent = SmartRefreshLayout.this.mRefreshHeader;
            SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
            refreshComponent.onStartAnimator(smartRefreshLayout, smartRefreshLayout.mHeaderHeight, i);
          } 
          if (SmartRefreshLayout.this.mOnMultiListener != null && SmartRefreshLayout.this.mRefreshHeader instanceof RefreshHeader) {
            float f;
            if (notify)
              SmartRefreshLayout.this.mOnMultiListener.onRefresh(SmartRefreshLayout.this); 
            if (SmartRefreshLayout.this.mHeaderMaxDragRate < 10.0F) {
              f = SmartRefreshLayout.this.mHeaderHeight * SmartRefreshLayout.this.mHeaderMaxDragRate;
            } else {
              f = SmartRefreshLayout.this.mHeaderMaxDragRate;
            } 
            int i = (int)f;
            SmartRefreshLayout.this.mOnMultiListener.onHeaderStartAnimator((RefreshHeader)SmartRefreshLayout.this.mRefreshHeader, SmartRefreshLayout.this.mHeaderHeight, i);
          } 
        }
      };
    notifyStateChanged(RefreshState.RefreshReleased);
    ValueAnimator valueAnimator = this.mKernel.animSpinner(this.mHeaderHeight);
    if (valueAnimator != null)
      valueAnimator.addListener((Animator.AnimatorListener)animatorListenerAdapter); 
    RefreshComponent refreshComponent = this.mRefreshHeader;
    if (refreshComponent != null) {
      float f2 = this.mHeaderMaxDragRate;
      float f1 = f2;
      if (f2 < 10.0F)
        f1 = f2 * this.mHeaderHeight; 
      int i = (int)f1;
      refreshComponent.onReleased(this, this.mHeaderHeight, i);
    } 
    OnMultiListener onMultiListener = this.mOnMultiListener;
    if (onMultiListener != null) {
      RefreshComponent refreshComponent1 = this.mRefreshHeader;
      if (refreshComponent1 instanceof RefreshHeader) {
        float f2 = this.mHeaderMaxDragRate;
        float f1 = f2;
        if (f2 < 10.0F)
          f1 = f2 * this.mHeaderHeight; 
        int i = (int)f1;
        onMultiListener.onHeaderReleased((RefreshHeader)refreshComponent1, this.mHeaderHeight, i);
      } 
    } 
    if (valueAnimator == null)
      animatorListenerAdapter.onAnimationEnd(null); 
  }
  
  protected void setViceState(RefreshState paramRefreshState) {
    if (this.mState.isDragging && this.mState.isHeader != paramRefreshState.isHeader)
      notifyStateChanged(RefreshState.None); 
    if (this.mViceState != paramRefreshState)
      this.mViceState = paramRefreshState; 
  }
  
  protected boolean startFlingIfNeed(float paramFloat) {
    float f = paramFloat;
    if (paramFloat == 0.0F)
      f = this.mCurrentVelocity; 
    if (Math.abs(f) > this.mMinimumVelocity) {
      if (this.mSpinner * f < 0.0F) {
        if (this.mState == RefreshState.Refreshing || this.mState == RefreshState.Loading || (this.mSpinner < 0 && this.mFooterNoMoreData)) {
          this.animationRunnable = (new FlingRunnable(f)).start();
          return true;
        } 
        if (this.mState.isReleaseToOpening)
          return true; 
      } 
      if ((f < 0.0F && ((this.mEnableOverScrollBounce && (this.mEnableLoadMore || this.mEnableOverScrollDrag)) || (this.mState == RefreshState.Loading && this.mSpinner >= 0) || (this.mEnableAutoLoadMore && isEnableRefreshOrLoadMore(this.mEnableLoadMore)))) || (f > 0.0F && ((this.mEnableOverScrollBounce && this.mEnableRefresh) || this.mEnableOverScrollDrag || (this.mState == RefreshState.Refreshing && this.mSpinner <= 0)))) {
        this.mVerticalPermit = false;
        this.mScroller.fling(0, 0, 0, (int)-f, 0, 0, -2147483647, 2147483647);
        this.mScroller.computeScrollOffset();
        invalidate();
      } 
    } 
    return false;
  }
  
  protected class BounceRunnable implements Runnable {
    int mFrame = 0;
    
    int mFrameDelay = 10;
    
    long mLastTime;
    
    float mOffset = 0.0F;
    
    int mSmoothDistance;
    
    float mVelocity;
    
    final SmartRefreshLayout this$0;
    
    BounceRunnable(float param1Float, int param1Int) {
      this.mVelocity = param1Float;
      this.mSmoothDistance = param1Int;
      this.mLastTime = AnimationUtils.currentAnimationTimeMillis();
      SmartRefreshLayout.this.mHandler.postDelayed(this, this.mFrameDelay);
      if (param1Float > 0.0F) {
        SmartRefreshLayout.this.mKernel.setState(RefreshState.PullDownToRefresh);
      } else {
        SmartRefreshLayout.this.mKernel.setState(RefreshState.PullUpToLoad);
      } 
    }
    
    public void run() {
      if (SmartRefreshLayout.this.animationRunnable == this && !SmartRefreshLayout.this.mState.isFinishing) {
        if (Math.abs(SmartRefreshLayout.this.mSpinner) >= Math.abs(this.mSmoothDistance)) {
          if (this.mSmoothDistance != 0) {
            double d = this.mVelocity;
            int i = this.mFrame + 1;
            this.mFrame = i;
            this.mVelocity = (float)(d * Math.pow(0.44999998807907104D, (i * 2)));
          } else {
            double d = this.mVelocity;
            int i = this.mFrame + 1;
            this.mFrame = i;
            this.mVelocity = (float)(d * Math.pow(0.8500000238418579D, (i * 2)));
          } 
        } else {
          double d = this.mVelocity;
          int i = this.mFrame + 1;
          this.mFrame = i;
          this.mVelocity = (float)(d * Math.pow(0.949999988079071D, (i * 2)));
        } 
        long l = AnimationUtils.currentAnimationTimeMillis();
        float f = (float)(l - this.mLastTime) * 1.0F / 1000.0F;
        f = this.mVelocity * f;
        if (Math.abs(f) >= 1.0F) {
          this.mLastTime = l;
          f = this.mOffset + f;
          this.mOffset = f;
          SmartRefreshLayout.this.moveSpinnerInfinitely(f);
          SmartRefreshLayout.this.mHandler.postDelayed(this, this.mFrameDelay);
        } else {
          if (SmartRefreshLayout.this.mViceState.isDragging && SmartRefreshLayout.this.mViceState.isHeader) {
            SmartRefreshLayout.this.mKernel.setState(RefreshState.PullDownCanceled);
          } else if (SmartRefreshLayout.this.mViceState.isDragging && SmartRefreshLayout.this.mViceState.isFooter) {
            SmartRefreshLayout.this.mKernel.setState(RefreshState.PullUpCanceled);
          } 
          SmartRefreshLayout.this.animationRunnable = null;
          if (Math.abs(SmartRefreshLayout.this.mSpinner) >= Math.abs(this.mSmoothDistance)) {
            int i = Math.min(Math.max((int)SmartUtil.px2dp(Math.abs(SmartRefreshLayout.this.mSpinner - this.mSmoothDistance)), 30), 100);
            SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
            smartRefreshLayout.animSpinner(this.mSmoothDistance, 0, smartRefreshLayout.mReboundInterpolator, i * 10);
          } 
        } 
      } 
    }
  }
  
  protected class FlingRunnable implements Runnable {
    float mDamping = 0.98F;
    
    int mFrame = 0;
    
    int mFrameDelay = 10;
    
    long mLastTime = AnimationUtils.currentAnimationTimeMillis();
    
    int mOffset;
    
    long mStartTime = 0L;
    
    float mVelocity;
    
    final SmartRefreshLayout this$0;
    
    FlingRunnable(float param1Float) {
      this.mVelocity = param1Float;
      this.mOffset = SmartRefreshLayout.this.mSpinner;
    }
    
    public void run() {
      if (SmartRefreshLayout.this.animationRunnable == this && !SmartRefreshLayout.this.mState.isFinishing) {
        long l1 = AnimationUtils.currentAnimationTimeMillis();
        long l2 = this.mLastTime;
        float f = (float)(this.mVelocity * Math.pow(this.mDamping, ((float)(l1 - this.mStartTime) / 1000.0F / this.mFrameDelay)));
        this.mVelocity = f;
        f *= (float)(l1 - l2) * 1.0F / 1000.0F;
        if (Math.abs(f) > 1.0F) {
          this.mLastTime = l1;
          this.mOffset = (int)(this.mOffset + f);
          if (SmartRefreshLayout.this.mSpinner * this.mOffset > 0) {
            SmartRefreshLayout.this.mKernel.moveSpinner(this.mOffset, true);
            SmartRefreshLayout.this.mHandler.postDelayed(this, this.mFrameDelay);
          } else {
            SmartRefreshLayout.this.animationRunnable = null;
            SmartRefreshLayout.this.mKernel.moveSpinner(0, true);
            SmartUtil.fling(SmartRefreshLayout.this.mRefreshContent.getScrollableView(), (int)-this.mVelocity);
            if (SmartRefreshLayout.this.mFooterLocked && f > 0.0F)
              SmartRefreshLayout.this.mFooterLocked = false; 
          } 
        } else {
          SmartRefreshLayout.this.animationRunnable = null;
        } 
      } 
    }
    
    public Runnable start() {
      // Byte code:
      //   0: aload_0
      //   1: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   4: getfield mState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   7: getfield isFinishing : Z
      //   10: ifeq -> 15
      //   13: aconst_null
      //   14: areturn
      //   15: aload_0
      //   16: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   19: getfield mSpinner : I
      //   22: ifeq -> 369
      //   25: aload_0
      //   26: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   29: getfield mState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   32: getfield isOpening : Z
      //   35: ifne -> 87
      //   38: aload_0
      //   39: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   42: getfield mFooterNoMoreData : Z
      //   45: ifeq -> 197
      //   48: aload_0
      //   49: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   52: getfield mEnableFooterFollowWhenNoMoreData : Z
      //   55: ifeq -> 197
      //   58: aload_0
      //   59: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   62: getfield mFooterNoMoreDataEffective : Z
      //   65: ifeq -> 197
      //   68: aload_0
      //   69: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   72: astore #10
      //   74: aload #10
      //   76: aload #10
      //   78: getfield mEnableLoadMore : Z
      //   81: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
      //   84: ifeq -> 197
      //   87: aload_0
      //   88: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   91: getfield mState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   94: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.Loading : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   97: if_acmpeq -> 149
      //   100: aload_0
      //   101: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   104: getfield mFooterNoMoreData : Z
      //   107: ifeq -> 167
      //   110: aload_0
      //   111: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   114: getfield mEnableFooterFollowWhenNoMoreData : Z
      //   117: ifeq -> 167
      //   120: aload_0
      //   121: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   124: getfield mFooterNoMoreDataEffective : Z
      //   127: ifeq -> 167
      //   130: aload_0
      //   131: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   134: astore #10
      //   136: aload #10
      //   138: aload #10
      //   140: getfield mEnableLoadMore : Z
      //   143: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
      //   146: ifeq -> 167
      //   149: aload_0
      //   150: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   153: getfield mSpinner : I
      //   156: aload_0
      //   157: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   160: getfield mFooterHeight : I
      //   163: ineg
      //   164: if_icmplt -> 197
      //   167: aload_0
      //   168: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   171: getfield mState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   174: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.Refreshing : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   177: if_acmpne -> 369
      //   180: aload_0
      //   181: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   184: getfield mSpinner : I
      //   187: aload_0
      //   188: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   191: getfield mHeaderHeight : I
      //   194: if_icmple -> 369
      //   197: aload_0
      //   198: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   201: getfield mSpinner : I
      //   204: istore #7
      //   206: aload_0
      //   207: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   210: getfield mSpinner : I
      //   213: istore #9
      //   215: aload_0
      //   216: getfield mVelocity : F
      //   219: fstore #5
      //   221: iconst_0
      //   222: istore #8
      //   224: iload #9
      //   226: iload #7
      //   228: imul
      //   229: ifle -> 369
      //   232: fload #5
      //   234: f2d
      //   235: dstore_1
      //   236: aload_0
      //   237: getfield mDamping : F
      //   240: f2d
      //   241: dstore_3
      //   242: iinc #8, 1
      //   245: dload_1
      //   246: dload_3
      //   247: aload_0
      //   248: getfield mFrameDelay : I
      //   251: iload #8
      //   253: imul
      //   254: i2f
      //   255: ldc 10.0
      //   257: fdiv
      //   258: f2d
      //   259: invokestatic pow : (DD)D
      //   262: dmul
      //   263: d2f
      //   264: fstore #5
      //   266: aload_0
      //   267: getfield mFrameDelay : I
      //   270: i2f
      //   271: fconst_1
      //   272: fmul
      //   273: ldc 1000.0
      //   275: fdiv
      //   276: fload #5
      //   278: fmul
      //   279: fstore #6
      //   281: fload #6
      //   283: invokestatic abs : (F)F
      //   286: fconst_1
      //   287: fcmpg
      //   288: ifge -> 357
      //   291: aload_0
      //   292: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   295: getfield mState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   298: getfield isOpening : Z
      //   301: ifeq -> 355
      //   304: aload_0
      //   305: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   308: getfield mState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   311: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.Refreshing : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   314: if_acmpne -> 329
      //   317: iload #7
      //   319: aload_0
      //   320: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   323: getfield mHeaderHeight : I
      //   326: if_icmpgt -> 355
      //   329: aload_0
      //   330: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   333: getfield mState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   336: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.Refreshing : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   339: if_acmpeq -> 369
      //   342: iload #7
      //   344: aload_0
      //   345: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   348: getfield mFooterHeight : I
      //   351: ineg
      //   352: if_icmpge -> 369
      //   355: aconst_null
      //   356: areturn
      //   357: iload #7
      //   359: i2f
      //   360: fload #6
      //   362: fadd
      //   363: f2i
      //   364: istore #7
      //   366: goto -> 224
      //   369: aload_0
      //   370: invokestatic currentAnimationTimeMillis : ()J
      //   373: putfield mStartTime : J
      //   376: aload_0
      //   377: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   380: getfield mHandler : Landroid/os/Handler;
      //   383: aload_0
      //   384: aload_0
      //   385: getfield mFrameDelay : I
      //   388: i2l
      //   389: invokevirtual postDelayed : (Ljava/lang/Runnable;J)Z
      //   392: pop
      //   393: aload_0
      //   394: areturn
    }
  }
  
  public static class LayoutParams extends ViewGroup.MarginLayoutParams {
    public int backgroundColor = 0;
    
    public SpinnerStyle spinnerStyle = null;
    
    public LayoutParams(int param1Int1, int param1Int2) {
      super(param1Int1, param1Int2);
    }
    
    public LayoutParams(Context param1Context, AttributeSet param1AttributeSet) {
      super(param1Context, param1AttributeSet);
      TypedArray typedArray = param1Context.obtainStyledAttributes(param1AttributeSet, R.styleable.SmartRefreshLayout_Layout);
      this.backgroundColor = typedArray.getColor(R.styleable.SmartRefreshLayout_Layout_layout_srlBackgroundColor, this.backgroundColor);
      if (typedArray.hasValue(R.styleable.SmartRefreshLayout_Layout_layout_srlSpinnerStyle))
        this.spinnerStyle = SpinnerStyle.values[typedArray.getInt(R.styleable.SmartRefreshLayout_Layout_layout_srlSpinnerStyle, SpinnerStyle.Translate.ordinal)]; 
      typedArray.recycle();
    }
  }
  
  public class RefreshKernelImpl implements RefreshKernel {
    final SmartRefreshLayout this$0;
    
    public ValueAnimator animSpinner(int param1Int) {
      SmartRefreshLayout smartRefreshLayout = SmartRefreshLayout.this;
      return smartRefreshLayout.animSpinner(param1Int, 0, smartRefreshLayout.mReboundInterpolator, SmartRefreshLayout.this.mReboundDuration);
    }
    
    public RefreshKernel finishTwoLevel() {
      if (SmartRefreshLayout.this.mState == RefreshState.TwoLevel) {
        SmartRefreshLayout.this.mKernel.setState(RefreshState.TwoLevelFinish);
        if (SmartRefreshLayout.this.mSpinner == 0) {
          moveSpinner(0, false);
          SmartRefreshLayout.this.notifyStateChanged(RefreshState.None);
        } else {
          animSpinner(0).setDuration(SmartRefreshLayout.this.mFloorDuration);
        } 
      } 
      return this;
    }
    
    public RefreshContent getRefreshContent() {
      return SmartRefreshLayout.this.mRefreshContent;
    }
    
    public RefreshLayout getRefreshLayout() {
      return SmartRefreshLayout.this;
    }
    
    public RefreshKernel moveSpinner(int param1Int, boolean param1Boolean) {
      // Byte code:
      //   0: aload_0
      //   1: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   4: getfield mSpinner : I
      //   7: iload_1
      //   8: if_icmpne -> 63
      //   11: aload_0
      //   12: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   15: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   18: ifnull -> 36
      //   21: aload_0
      //   22: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   25: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   28: invokeinterface isSupportHorizontalDrag : ()Z
      //   33: ifne -> 63
      //   36: aload_0
      //   37: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   40: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   43: ifnull -> 61
      //   46: aload_0
      //   47: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   50: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   53: invokeinterface isSupportHorizontalDrag : ()Z
      //   58: ifne -> 63
      //   61: aload_0
      //   62: areturn
      //   63: aload_0
      //   64: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   67: astore #13
      //   69: aload #13
      //   71: getfield mSpinner : I
      //   74: istore #9
      //   76: aload_0
      //   77: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   80: iload_1
      //   81: putfield mSpinner : I
      //   84: iload_2
      //   85: ifeq -> 357
      //   88: aload_0
      //   89: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   92: getfield mViceState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   95: getfield isDragging : Z
      //   98: ifne -> 114
      //   101: aload_0
      //   102: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   105: getfield mViceState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   108: getfield isOpening : Z
      //   111: ifeq -> 357
      //   114: aload_0
      //   115: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   118: getfield mSpinner : I
      //   121: i2f
      //   122: fstore #4
      //   124: aload_0
      //   125: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   128: getfield mHeaderTriggerRate : F
      //   131: ldc 10.0
      //   133: fcmpg
      //   134: ifge -> 157
      //   137: aload_0
      //   138: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   141: getfield mHeaderHeight : I
      //   144: i2f
      //   145: aload_0
      //   146: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   149: getfield mHeaderTriggerRate : F
      //   152: fmul
      //   153: fstore_3
      //   154: goto -> 165
      //   157: aload_0
      //   158: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   161: getfield mHeaderTriggerRate : F
      //   164: fstore_3
      //   165: fload #4
      //   167: fload_3
      //   168: fcmpl
      //   169: ifle -> 204
      //   172: aload_0
      //   173: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   176: getfield mState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   179: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.ReleaseToTwoLevel : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   182: if_acmpeq -> 357
      //   185: aload_0
      //   186: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   189: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
      //   192: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.ReleaseToRefresh : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   195: invokeinterface setState : (Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
      //   200: pop
      //   201: goto -> 357
      //   204: aload_0
      //   205: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   208: getfield mSpinner : I
      //   211: ineg
      //   212: i2f
      //   213: fstore #4
      //   215: aload_0
      //   216: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   219: getfield mFooterTriggerRate : F
      //   222: ldc 10.0
      //   224: fcmpg
      //   225: ifge -> 248
      //   228: aload_0
      //   229: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   232: getfield mFooterHeight : I
      //   235: i2f
      //   236: aload_0
      //   237: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   240: getfield mFooterTriggerRate : F
      //   243: fmul
      //   244: fstore_3
      //   245: goto -> 256
      //   248: aload_0
      //   249: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   252: getfield mFooterTriggerRate : F
      //   255: fstore_3
      //   256: fload #4
      //   258: fload_3
      //   259: fcmpl
      //   260: ifle -> 292
      //   263: aload_0
      //   264: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   267: getfield mFooterNoMoreData : Z
      //   270: ifne -> 292
      //   273: aload_0
      //   274: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   277: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
      //   280: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.ReleaseToLoad : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   283: invokeinterface setState : (Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
      //   288: pop
      //   289: goto -> 357
      //   292: aload_0
      //   293: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   296: getfield mSpinner : I
      //   299: ifge -> 331
      //   302: aload_0
      //   303: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   306: getfield mFooterNoMoreData : Z
      //   309: ifne -> 331
      //   312: aload_0
      //   313: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   316: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
      //   319: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.PullUpToLoad : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   322: invokeinterface setState : (Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
      //   327: pop
      //   328: goto -> 357
      //   331: aload_0
      //   332: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   335: getfield mSpinner : I
      //   338: ifle -> 357
      //   341: aload_0
      //   342: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   345: getfield mKernel : Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
      //   348: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.PullDownToRefresh : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   351: invokeinterface setState : (Lcom/scwang/smart/refresh/layout/constant/RefreshState;)Lcom/scwang/smart/refresh/layout/api/RefreshKernel;
      //   356: pop
      //   357: aload_0
      //   358: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   361: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
      //   364: ifnull -> 783
      //   367: iload_1
      //   368: iflt -> 417
      //   371: aload_0
      //   372: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   375: astore #12
      //   377: aload #12
      //   379: aload #12
      //   381: getfield mEnableHeaderTranslationContent : Z
      //   384: aload_0
      //   385: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   388: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   391: invokevirtual isEnableTranslationContent : (ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
      //   394: ifeq -> 406
      //   397: iload_1
      //   398: istore #6
      //   400: iconst_1
      //   401: istore #5
      //   403: goto -> 423
      //   406: iload #9
      //   408: ifge -> 417
      //   411: iconst_0
      //   412: istore #6
      //   414: goto -> 400
      //   417: iconst_0
      //   418: istore #6
      //   420: iconst_0
      //   421: istore #5
      //   423: iload #6
      //   425: istore #7
      //   427: iload #5
      //   429: istore #8
      //   431: iload_1
      //   432: ifgt -> 493
      //   435: aload_0
      //   436: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   439: astore #12
      //   441: aload #12
      //   443: aload #12
      //   445: getfield mEnableFooterTranslationContent : Z
      //   448: aload_0
      //   449: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   452: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   455: invokevirtual isEnableTranslationContent : (ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
      //   458: ifeq -> 474
      //   461: iload_1
      //   462: istore #5
      //   464: iconst_1
      //   465: istore #8
      //   467: iload #5
      //   469: istore #7
      //   471: goto -> 493
      //   474: iload #6
      //   476: istore #7
      //   478: iload #5
      //   480: istore #8
      //   482: iload #9
      //   484: ifle -> 493
      //   487: iconst_0
      //   488: istore #5
      //   490: goto -> 464
      //   493: iload #8
      //   495: ifeq -> 783
      //   498: aload_0
      //   499: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   502: getfield mRefreshContent : Lcom/scwang/smart/refresh/layout/api/RefreshContent;
      //   505: iload #7
      //   507: aload_0
      //   508: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   511: getfield mHeaderTranslationViewId : I
      //   514: aload_0
      //   515: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   518: getfield mFooterTranslationViewId : I
      //   521: invokeinterface moveSpinner : (III)V
      //   526: aload_0
      //   527: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   530: getfield mFooterNoMoreData : Z
      //   533: ifeq -> 628
      //   536: aload_0
      //   537: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   540: getfield mFooterNoMoreDataEffective : Z
      //   543: ifeq -> 628
      //   546: aload_0
      //   547: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   550: getfield mEnableFooterFollowWhenNoMoreData : Z
      //   553: ifeq -> 628
      //   556: aload_0
      //   557: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   560: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   563: instanceof com/scwang/smart/refresh/layout/api/RefreshFooter
      //   566: ifeq -> 628
      //   569: aload_0
      //   570: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   573: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   576: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   581: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.Translate : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   584: if_acmpne -> 628
      //   587: aload_0
      //   588: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   591: astore #12
      //   593: aload #12
      //   595: aload #12
      //   597: getfield mEnableLoadMore : Z
      //   600: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
      //   603: ifeq -> 628
      //   606: aload_0
      //   607: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   610: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   613: invokeinterface getView : ()Landroid/view/View;
      //   618: iconst_0
      //   619: iload #7
      //   621: invokestatic max : (II)I
      //   624: i2f
      //   625: invokevirtual setTranslationY : (F)V
      //   628: aload_0
      //   629: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   632: getfield mEnableClipHeaderWhenFixedBehind : Z
      //   635: ifeq -> 669
      //   638: aload_0
      //   639: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   642: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   645: ifnull -> 669
      //   648: aload_0
      //   649: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   652: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   655: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   660: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.FixedBehind : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   663: if_acmpne -> 669
      //   666: goto -> 679
      //   669: aload_0
      //   670: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   673: getfield mHeaderBackgroundColor : I
      //   676: ifeq -> 685
      //   679: iconst_1
      //   680: istore #5
      //   682: goto -> 688
      //   685: iconst_0
      //   686: istore #5
      //   688: aload_0
      //   689: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   692: getfield mEnableClipFooterWhenFixedBehind : Z
      //   695: ifeq -> 729
      //   698: aload_0
      //   699: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   702: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   705: ifnull -> 729
      //   708: aload_0
      //   709: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   712: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   715: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   720: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.FixedBehind : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   723: if_acmpne -> 729
      //   726: goto -> 739
      //   729: aload_0
      //   730: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   733: getfield mFooterBackgroundColor : I
      //   736: ifeq -> 745
      //   739: iconst_1
      //   740: istore #6
      //   742: goto -> 748
      //   745: iconst_0
      //   746: istore #6
      //   748: iload #5
      //   750: ifeq -> 763
      //   753: iload #7
      //   755: ifge -> 778
      //   758: iload #9
      //   760: ifgt -> 778
      //   763: iload #6
      //   765: ifeq -> 783
      //   768: iload #7
      //   770: ifle -> 778
      //   773: iload #9
      //   775: ifge -> 783
      //   778: aload #13
      //   780: invokevirtual invalidate : ()V
      //   783: iload_1
      //   784: ifge -> 792
      //   787: iload #9
      //   789: ifle -> 1391
      //   792: aload_0
      //   793: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   796: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   799: ifnull -> 1391
      //   802: iload_1
      //   803: iconst_0
      //   804: invokestatic max : (II)I
      //   807: istore #7
      //   809: aload_0
      //   810: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   813: getfield mHeaderHeight : I
      //   816: istore #8
      //   818: aload_0
      //   819: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   822: getfield mHeaderMaxDragRate : F
      //   825: ldc 10.0
      //   827: fcmpg
      //   828: ifge -> 851
      //   831: aload_0
      //   832: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   835: getfield mHeaderHeight : I
      //   838: i2f
      //   839: aload_0
      //   840: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   843: getfield mHeaderMaxDragRate : F
      //   846: fmul
      //   847: fstore_3
      //   848: goto -> 859
      //   851: aload_0
      //   852: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   855: getfield mHeaderMaxDragRate : F
      //   858: fstore_3
      //   859: fload_3
      //   860: f2i
      //   861: istore #10
      //   863: iload #7
      //   865: i2f
      //   866: fstore #4
      //   868: aload_0
      //   869: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   872: getfield mHeaderTriggerRate : F
      //   875: ldc 10.0
      //   877: fcmpg
      //   878: ifge -> 901
      //   881: aload_0
      //   882: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   885: getfield mHeaderTriggerRate : F
      //   888: aload_0
      //   889: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   892: getfield mHeaderHeight : I
      //   895: i2f
      //   896: fmul
      //   897: fstore_3
      //   898: goto -> 909
      //   901: aload_0
      //   902: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   905: getfield mHeaderTriggerRate : F
      //   908: fstore_3
      //   909: fload #4
      //   911: fconst_1
      //   912: fmul
      //   913: fload_3
      //   914: fdiv
      //   915: fstore_3
      //   916: aload_0
      //   917: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   920: astore #12
      //   922: aload #12
      //   924: aload #12
      //   926: getfield mEnableRefresh : Z
      //   929: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
      //   932: ifne -> 958
      //   935: aload_0
      //   936: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   939: getfield mState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   942: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.RefreshFinish : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   945: if_acmpne -> 955
      //   948: iload_2
      //   949: ifne -> 955
      //   952: goto -> 958
      //   955: goto -> 1326
      //   958: iload #9
      //   960: aload_0
      //   961: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   964: getfield mSpinner : I
      //   967: if_icmpeq -> 1240
      //   970: aload_0
      //   971: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   974: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   977: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   982: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.Translate : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   985: if_acmpne -> 1065
      //   988: aload_0
      //   989: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   992: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   995: invokeinterface getView : ()Landroid/view/View;
      //   1000: aload_0
      //   1001: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1004: getfield mSpinner : I
      //   1007: i2f
      //   1008: invokevirtual setTranslationY : (F)V
      //   1011: aload_0
      //   1012: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1015: getfield mHeaderBackgroundColor : I
      //   1018: ifeq -> 1217
      //   1021: aload_0
      //   1022: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1025: getfield mPaint : Landroid/graphics/Paint;
      //   1028: ifnull -> 1217
      //   1031: aload_0
      //   1032: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1035: astore #12
      //   1037: aload #12
      //   1039: aload #12
      //   1041: getfield mEnableHeaderTranslationContent : Z
      //   1044: aload_0
      //   1045: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1048: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1051: invokevirtual isEnableTranslationContent : (ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
      //   1054: ifne -> 1217
      //   1057: aload #13
      //   1059: invokevirtual invalidate : ()V
      //   1062: goto -> 1217
      //   1065: aload_0
      //   1066: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1069: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1072: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   1077: getfield scale : Z
      //   1080: ifeq -> 1217
      //   1083: aload_0
      //   1084: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1087: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1090: invokeinterface getView : ()Landroid/view/View;
      //   1095: astore #14
      //   1097: aload #14
      //   1099: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
      //   1102: astore #12
      //   1104: aload #12
      //   1106: instanceof android/view/ViewGroup$MarginLayoutParams
      //   1109: ifeq -> 1122
      //   1112: aload #12
      //   1114: checkcast android/view/ViewGroup$MarginLayoutParams
      //   1117: astore #12
      //   1119: goto -> 1127
      //   1122: getstatic com/scwang/smart/refresh/layout/SmartRefreshLayout.sDefaultMarginLP : Landroid/view/ViewGroup$MarginLayoutParams;
      //   1125: astore #12
      //   1127: aload #14
      //   1129: aload #14
      //   1131: invokevirtual getMeasuredWidth : ()I
      //   1134: ldc 1073741824
      //   1136: invokestatic makeMeasureSpec : (II)I
      //   1139: aload_0
      //   1140: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1143: getfield mSpinner : I
      //   1146: aload #12
      //   1148: getfield bottomMargin : I
      //   1151: isub
      //   1152: aload #12
      //   1154: getfield topMargin : I
      //   1157: isub
      //   1158: iconst_0
      //   1159: invokestatic max : (II)I
      //   1162: ldc 1073741824
      //   1164: invokestatic makeMeasureSpec : (II)I
      //   1167: invokevirtual measure : (II)V
      //   1170: aload #12
      //   1172: getfield leftMargin : I
      //   1175: istore #5
      //   1177: aload #12
      //   1179: getfield topMargin : I
      //   1182: aload_0
      //   1183: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1186: getfield mHeaderInsetStart : I
      //   1189: iadd
      //   1190: istore #6
      //   1192: aload #14
      //   1194: iload #5
      //   1196: iload #6
      //   1198: aload #14
      //   1200: invokevirtual getMeasuredWidth : ()I
      //   1203: iload #5
      //   1205: iadd
      //   1206: aload #14
      //   1208: invokevirtual getMeasuredHeight : ()I
      //   1211: iload #6
      //   1213: iadd
      //   1214: invokevirtual layout : (IIII)V
      //   1217: aload_0
      //   1218: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1221: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1224: iload_2
      //   1225: fload_3
      //   1226: iload #7
      //   1228: iload #8
      //   1230: iload #10
      //   1232: invokeinterface onMoving : (ZFIII)V
      //   1237: goto -> 1240
      //   1240: iload_2
      //   1241: ifeq -> 1326
      //   1244: aload_0
      //   1245: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1248: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1251: invokeinterface isSupportHorizontalDrag : ()Z
      //   1256: ifeq -> 1326
      //   1259: aload_0
      //   1260: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1263: getfield mLastTouchX : F
      //   1266: f2i
      //   1267: istore #11
      //   1269: aload #13
      //   1271: invokevirtual getWidth : ()I
      //   1274: istore #6
      //   1276: aload_0
      //   1277: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1280: getfield mLastTouchX : F
      //   1283: fstore #4
      //   1285: iload #6
      //   1287: ifne -> 1296
      //   1290: iconst_1
      //   1291: istore #5
      //   1293: goto -> 1300
      //   1296: iload #6
      //   1298: istore #5
      //   1300: fload #4
      //   1302: iload #5
      //   1304: i2f
      //   1305: fdiv
      //   1306: fstore #4
      //   1308: aload_0
      //   1309: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1312: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1315: fload #4
      //   1317: iload #11
      //   1319: iload #6
      //   1321: invokeinterface onHorizontalDrag : (FII)V
      //   1326: iload #9
      //   1328: aload_0
      //   1329: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1332: getfield mSpinner : I
      //   1335: if_icmpeq -> 1391
      //   1338: aload_0
      //   1339: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1342: getfield mOnMultiListener : Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
      //   1345: ifnull -> 1391
      //   1348: aload_0
      //   1349: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1352: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1355: instanceof com/scwang/smart/refresh/layout/api/RefreshHeader
      //   1358: ifeq -> 1391
      //   1361: aload_0
      //   1362: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1365: getfield mOnMultiListener : Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
      //   1368: aload_0
      //   1369: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1372: getfield mRefreshHeader : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1375: checkcast com/scwang/smart/refresh/layout/api/RefreshHeader
      //   1378: iload_2
      //   1379: fload_3
      //   1380: iload #7
      //   1382: iload #8
      //   1384: iload #10
      //   1386: invokeinterface onHeaderMoving : (Lcom/scwang/smart/refresh/layout/api/RefreshHeader;ZFIII)V
      //   1391: iload_1
      //   1392: ifle -> 1400
      //   1395: iload #9
      //   1397: ifge -> 1992
      //   1400: aload_0
      //   1401: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1404: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1407: ifnull -> 1992
      //   1410: iload_1
      //   1411: iconst_0
      //   1412: invokestatic min : (II)I
      //   1415: ineg
      //   1416: istore #8
      //   1418: aload_0
      //   1419: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1422: getfield mFooterHeight : I
      //   1425: istore #7
      //   1427: aload_0
      //   1428: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1431: getfield mFooterMaxDragRate : F
      //   1434: ldc 10.0
      //   1436: fcmpg
      //   1437: ifge -> 1460
      //   1440: aload_0
      //   1441: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1444: getfield mFooterHeight : I
      //   1447: i2f
      //   1448: aload_0
      //   1449: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1452: getfield mFooterMaxDragRate : F
      //   1455: fmul
      //   1456: fstore_3
      //   1457: goto -> 1468
      //   1460: aload_0
      //   1461: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1464: getfield mFooterMaxDragRate : F
      //   1467: fstore_3
      //   1468: fload_3
      //   1469: f2i
      //   1470: istore #6
      //   1472: iload #8
      //   1474: i2f
      //   1475: fstore #4
      //   1477: aload_0
      //   1478: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1481: getfield mFooterTriggerRate : F
      //   1484: ldc 10.0
      //   1486: fcmpg
      //   1487: ifge -> 1510
      //   1490: aload_0
      //   1491: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1494: getfield mFooterTriggerRate : F
      //   1497: aload_0
      //   1498: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1501: getfield mFooterHeight : I
      //   1504: i2f
      //   1505: fmul
      //   1506: fstore_3
      //   1507: goto -> 1518
      //   1510: aload_0
      //   1511: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1514: getfield mFooterTriggerRate : F
      //   1517: fstore_3
      //   1518: fload #4
      //   1520: fconst_1
      //   1521: fmul
      //   1522: fload_3
      //   1523: fdiv
      //   1524: fstore_3
      //   1525: aload_0
      //   1526: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1529: astore #12
      //   1531: aload #12
      //   1533: aload #12
      //   1535: getfield mEnableLoadMore : Z
      //   1538: invokevirtual isEnableRefreshOrLoadMore : (Z)Z
      //   1541: ifne -> 1561
      //   1544: aload_0
      //   1545: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1548: getfield mState : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   1551: getstatic com/scwang/smart/refresh/layout/constant/RefreshState.LoadFinish : Lcom/scwang/smart/refresh/layout/constant/RefreshState;
      //   1554: if_acmpne -> 1927
      //   1557: iload_2
      //   1558: ifne -> 1927
      //   1561: iload #9
      //   1563: aload_0
      //   1564: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1567: getfield mSpinner : I
      //   1570: if_icmpeq -> 1844
      //   1573: aload_0
      //   1574: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1577: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1580: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   1585: getstatic com/scwang/smart/refresh/layout/constant/SpinnerStyle.Translate : Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   1588: if_acmpne -> 1668
      //   1591: aload_0
      //   1592: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1595: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1598: invokeinterface getView : ()Landroid/view/View;
      //   1603: aload_0
      //   1604: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1607: getfield mSpinner : I
      //   1610: i2f
      //   1611: invokevirtual setTranslationY : (F)V
      //   1614: aload_0
      //   1615: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1618: getfield mFooterBackgroundColor : I
      //   1621: ifeq -> 1824
      //   1624: aload_0
      //   1625: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1628: getfield mPaint : Landroid/graphics/Paint;
      //   1631: ifnull -> 1824
      //   1634: aload_0
      //   1635: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1638: astore #12
      //   1640: aload #12
      //   1642: aload #12
      //   1644: getfield mEnableFooterTranslationContent : Z
      //   1647: aload_0
      //   1648: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1651: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1654: invokevirtual isEnableTranslationContent : (ZLcom/scwang/smart/refresh/layout/api/RefreshComponent;)Z
      //   1657: ifne -> 1824
      //   1660: aload #13
      //   1662: invokevirtual invalidate : ()V
      //   1665: goto -> 1824
      //   1668: aload_0
      //   1669: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1672: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1675: invokeinterface getSpinnerStyle : ()Lcom/scwang/smart/refresh/layout/constant/SpinnerStyle;
      //   1680: getfield scale : Z
      //   1683: ifeq -> 1824
      //   1686: aload_0
      //   1687: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1690: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1693: invokeinterface getView : ()Landroid/view/View;
      //   1698: astore #14
      //   1700: aload #14
      //   1702: invokevirtual getLayoutParams : ()Landroid/view/ViewGroup$LayoutParams;
      //   1705: astore #12
      //   1707: aload #12
      //   1709: instanceof android/view/ViewGroup$MarginLayoutParams
      //   1712: ifeq -> 1725
      //   1715: aload #12
      //   1717: checkcast android/view/ViewGroup$MarginLayoutParams
      //   1720: astore #12
      //   1722: goto -> 1730
      //   1725: getstatic com/scwang/smart/refresh/layout/SmartRefreshLayout.sDefaultMarginLP : Landroid/view/ViewGroup$MarginLayoutParams;
      //   1728: astore #12
      //   1730: aload #14
      //   1732: aload #14
      //   1734: invokevirtual getMeasuredWidth : ()I
      //   1737: ldc 1073741824
      //   1739: invokestatic makeMeasureSpec : (II)I
      //   1742: aload_0
      //   1743: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1746: getfield mSpinner : I
      //   1749: ineg
      //   1750: aload #12
      //   1752: getfield bottomMargin : I
      //   1755: isub
      //   1756: aload #12
      //   1758: getfield topMargin : I
      //   1761: isub
      //   1762: iconst_0
      //   1763: invokestatic max : (II)I
      //   1766: ldc 1073741824
      //   1768: invokestatic makeMeasureSpec : (II)I
      //   1771: invokevirtual measure : (II)V
      //   1774: aload #12
      //   1776: getfield leftMargin : I
      //   1779: istore #5
      //   1781: aload #12
      //   1783: getfield topMargin : I
      //   1786: aload #13
      //   1788: invokevirtual getMeasuredHeight : ()I
      //   1791: iadd
      //   1792: aload_0
      //   1793: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1796: getfield mFooterInsetStart : I
      //   1799: isub
      //   1800: istore_1
      //   1801: aload #14
      //   1803: iload #5
      //   1805: iload_1
      //   1806: aload #14
      //   1808: invokevirtual getMeasuredHeight : ()I
      //   1811: isub
      //   1812: aload #14
      //   1814: invokevirtual getMeasuredWidth : ()I
      //   1817: iload #5
      //   1819: iadd
      //   1820: iload_1
      //   1821: invokevirtual layout : (IIII)V
      //   1824: aload_0
      //   1825: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1828: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1831: iload_2
      //   1832: fload_3
      //   1833: iload #8
      //   1835: iload #7
      //   1837: iload #6
      //   1839: invokeinterface onMoving : (ZFIII)V
      //   1844: iload_2
      //   1845: ifeq -> 1927
      //   1848: aload_0
      //   1849: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1852: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1855: invokeinterface isSupportHorizontalDrag : ()Z
      //   1860: ifeq -> 1927
      //   1863: aload_0
      //   1864: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1867: getfield mLastTouchX : F
      //   1870: f2i
      //   1871: istore #10
      //   1873: aload #13
      //   1875: invokevirtual getWidth : ()I
      //   1878: istore #5
      //   1880: aload_0
      //   1881: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1884: getfield mLastTouchX : F
      //   1887: fstore #4
      //   1889: iload #5
      //   1891: ifne -> 1899
      //   1894: iconst_1
      //   1895: istore_1
      //   1896: goto -> 1902
      //   1899: iload #5
      //   1901: istore_1
      //   1902: fload #4
      //   1904: iload_1
      //   1905: i2f
      //   1906: fdiv
      //   1907: fstore #4
      //   1909: aload_0
      //   1910: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1913: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1916: fload #4
      //   1918: iload #10
      //   1920: iload #5
      //   1922: invokeinterface onHorizontalDrag : (FII)V
      //   1927: iload #9
      //   1929: aload_0
      //   1930: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1933: getfield mSpinner : I
      //   1936: if_icmpeq -> 1992
      //   1939: aload_0
      //   1940: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1943: getfield mOnMultiListener : Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
      //   1946: ifnull -> 1992
      //   1949: aload_0
      //   1950: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1953: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1956: instanceof com/scwang/smart/refresh/layout/api/RefreshFooter
      //   1959: ifeq -> 1992
      //   1962: aload_0
      //   1963: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1966: getfield mOnMultiListener : Lcom/scwang/smart/refresh/layout/listener/OnMultiListener;
      //   1969: aload_0
      //   1970: getfield this$0 : Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
      //   1973: getfield mRefreshFooter : Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
      //   1976: checkcast com/scwang/smart/refresh/layout/api/RefreshFooter
      //   1979: iload_2
      //   1980: fload_3
      //   1981: iload #8
      //   1983: iload #7
      //   1985: iload #6
      //   1987: invokeinterface onFooterMoving : (Lcom/scwang/smart/refresh/layout/api/RefreshFooter;ZFIII)V
      //   1992: aload_0
      //   1993: areturn
    }
    
    public RefreshKernel requestDefaultTranslationContentFor(RefreshComponent param1RefreshComponent, boolean param1Boolean) {
      if (param1RefreshComponent.equals(SmartRefreshLayout.this.mRefreshHeader)) {
        if (!SmartRefreshLayout.this.mManualHeaderTranslationContent) {
          SmartRefreshLayout.this.mManualHeaderTranslationContent = true;
          SmartRefreshLayout.this.mEnableHeaderTranslationContent = param1Boolean;
        } 
      } else if (param1RefreshComponent.equals(SmartRefreshLayout.this.mRefreshFooter) && !SmartRefreshLayout.this.mManualFooterTranslationContent) {
        SmartRefreshLayout.this.mManualFooterTranslationContent = true;
        SmartRefreshLayout.this.mEnableFooterTranslationContent = param1Boolean;
      } 
      return this;
    }
    
    public RefreshKernel requestDrawBackgroundFor(RefreshComponent param1RefreshComponent, int param1Int) {
      if (SmartRefreshLayout.this.mPaint == null && param1Int != 0)
        SmartRefreshLayout.this.mPaint = new Paint(); 
      if (param1RefreshComponent.equals(SmartRefreshLayout.this.mRefreshHeader)) {
        SmartRefreshLayout.this.mHeaderBackgroundColor = param1Int;
      } else if (param1RefreshComponent.equals(SmartRefreshLayout.this.mRefreshFooter)) {
        SmartRefreshLayout.this.mFooterBackgroundColor = param1Int;
      } 
      return this;
    }
    
    public RefreshKernel requestFloorBottomPullUpToCloseRate(float param1Float) {
      SmartRefreshLayout.this.mTwoLevelBottomPullUpToCloseRate = param1Float;
      return this;
    }
    
    public RefreshKernel requestFloorDuration(int param1Int) {
      SmartRefreshLayout.this.mFloorDuration = param1Int;
      return this;
    }
    
    public RefreshKernel requestNeedTouchEventFor(RefreshComponent param1RefreshComponent, boolean param1Boolean) {
      if (param1RefreshComponent.equals(SmartRefreshLayout.this.mRefreshHeader)) {
        SmartRefreshLayout.this.mHeaderNeedTouchEventWhenRefreshing = param1Boolean;
      } else if (param1RefreshComponent.equals(SmartRefreshLayout.this.mRefreshFooter)) {
        SmartRefreshLayout.this.mFooterNeedTouchEventWhenLoading = param1Boolean;
      } 
      return this;
    }
    
    public RefreshKernel requestRemeasureHeightFor(RefreshComponent param1RefreshComponent) {
      SmartRefreshLayout smartRefreshLayout;
      if (param1RefreshComponent.equals(SmartRefreshLayout.this.mRefreshHeader)) {
        if (SmartRefreshLayout.this.mHeaderHeightStatus.notified) {
          smartRefreshLayout = SmartRefreshLayout.this;
          smartRefreshLayout.mHeaderHeightStatus = smartRefreshLayout.mHeaderHeightStatus.unNotify();
        } 
      } else if (smartRefreshLayout.equals(SmartRefreshLayout.this.mRefreshFooter) && SmartRefreshLayout.this.mFooterHeightStatus.notified) {
        smartRefreshLayout = SmartRefreshLayout.this;
        smartRefreshLayout.mFooterHeightStatus = smartRefreshLayout.mFooterHeightStatus.unNotify();
      } 
      return this;
    }
    
    public RefreshKernel setState(RefreshState param1RefreshState) {
      SmartRefreshLayout smartRefreshLayout;
      switch (param1RefreshState) {
        default:
          SmartRefreshLayout.this.notifyStateChanged(param1RefreshState);
          return null;
        case null:
          SmartRefreshLayout.this.setStateLoading(true);
          return null;
        case null:
          SmartRefreshLayout.this.setStateRefreshing(true);
          return null;
        case null:
          if (!SmartRefreshLayout.this.mState.isOpening) {
            SmartRefreshLayout smartRefreshLayout1 = SmartRefreshLayout.this;
            if (smartRefreshLayout1.isEnableRefreshOrLoadMore(smartRefreshLayout1.mEnableLoadMore)) {
              SmartRefreshLayout.this.notifyStateChanged(RefreshState.LoadReleased);
              return null;
            } 
          } 
          SmartRefreshLayout.this.setViceState(RefreshState.LoadReleased);
          return null;
        case null:
          if (!SmartRefreshLayout.this.mState.isOpening) {
            SmartRefreshLayout smartRefreshLayout1 = SmartRefreshLayout.this;
            if (smartRefreshLayout1.isEnableRefreshOrLoadMore(smartRefreshLayout1.mEnableRefresh)) {
              SmartRefreshLayout.this.notifyStateChanged(RefreshState.RefreshReleased);
              return null;
            } 
          } 
          SmartRefreshLayout.this.setViceState(RefreshState.RefreshReleased);
          return null;
        case null:
          if (!SmartRefreshLayout.this.mState.isOpening) {
            SmartRefreshLayout smartRefreshLayout1 = SmartRefreshLayout.this;
            if (smartRefreshLayout1.isEnableRefreshOrLoadMore(smartRefreshLayout1.mEnableRefresh)) {
              SmartRefreshLayout.this.notifyStateChanged(RefreshState.ReleaseToTwoLevel);
              return null;
            } 
          } 
          SmartRefreshLayout.this.setViceState(RefreshState.ReleaseToTwoLevel);
          return null;
        case null:
          smartRefreshLayout = SmartRefreshLayout.this;
          if (smartRefreshLayout.isEnableRefreshOrLoadMore(smartRefreshLayout.mEnableLoadMore) && !SmartRefreshLayout.this.mState.isOpening && !SmartRefreshLayout.this.mState.isFinishing && (!SmartRefreshLayout.this.mFooterNoMoreData || !SmartRefreshLayout.this.mEnableFooterFollowWhenNoMoreData || !SmartRefreshLayout.this.mFooterNoMoreDataEffective)) {
            SmartRefreshLayout.this.notifyStateChanged(RefreshState.ReleaseToLoad);
          } else {
            SmartRefreshLayout.this.setViceState(RefreshState.ReleaseToLoad);
          } 
          return null;
        case null:
          if (!SmartRefreshLayout.this.mState.isOpening) {
            smartRefreshLayout = SmartRefreshLayout.this;
            if (smartRefreshLayout.isEnableRefreshOrLoadMore(smartRefreshLayout.mEnableRefresh)) {
              SmartRefreshLayout.this.notifyStateChanged(RefreshState.ReleaseToRefresh);
              return null;
            } 
          } 
          SmartRefreshLayout.this.setViceState(RefreshState.ReleaseToRefresh);
          return null;
        case null:
          smartRefreshLayout = SmartRefreshLayout.this;
          if (smartRefreshLayout.isEnableRefreshOrLoadMore(smartRefreshLayout.mEnableLoadMore) && !SmartRefreshLayout.this.mState.isOpening && (!SmartRefreshLayout.this.mFooterNoMoreData || !SmartRefreshLayout.this.mEnableFooterFollowWhenNoMoreData || !SmartRefreshLayout.this.mFooterNoMoreDataEffective)) {
            SmartRefreshLayout.this.notifyStateChanged(RefreshState.PullUpCanceled);
            setState(RefreshState.None);
          } else {
            SmartRefreshLayout.this.setViceState(RefreshState.PullUpCanceled);
          } 
          return null;
        case null:
          if (!SmartRefreshLayout.this.mState.isOpening) {
            smartRefreshLayout = SmartRefreshLayout.this;
            if (smartRefreshLayout.isEnableRefreshOrLoadMore(smartRefreshLayout.mEnableRefresh)) {
              SmartRefreshLayout.this.notifyStateChanged(RefreshState.PullDownCanceled);
              setState(RefreshState.None);
              return null;
            } 
          } 
          SmartRefreshLayout.this.setViceState(RefreshState.PullDownCanceled);
          return null;
        case null:
          smartRefreshLayout = SmartRefreshLayout.this;
          if (smartRefreshLayout.isEnableRefreshOrLoadMore(smartRefreshLayout.mEnableLoadMore) && !SmartRefreshLayout.this.mState.isOpening && !SmartRefreshLayout.this.mState.isFinishing && (!SmartRefreshLayout.this.mFooterNoMoreData || !SmartRefreshLayout.this.mEnableFooterFollowWhenNoMoreData || !SmartRefreshLayout.this.mFooterNoMoreDataEffective)) {
            SmartRefreshLayout.this.notifyStateChanged(RefreshState.PullUpToLoad);
          } else {
            SmartRefreshLayout.this.setViceState(RefreshState.PullUpToLoad);
          } 
          return null;
        case null:
          if (!SmartRefreshLayout.this.mState.isOpening) {
            smartRefreshLayout = SmartRefreshLayout.this;
            if (smartRefreshLayout.isEnableRefreshOrLoadMore(smartRefreshLayout.mEnableRefresh)) {
              SmartRefreshLayout.this.notifyStateChanged(RefreshState.PullDownToRefresh);
              return null;
            } 
          } 
          SmartRefreshLayout.this.setViceState(RefreshState.PullDownToRefresh);
          return null;
        case null:
          break;
      } 
      if (SmartRefreshLayout.this.mState != RefreshState.None && SmartRefreshLayout.this.mSpinner == 0) {
        SmartRefreshLayout.this.notifyStateChanged(RefreshState.None);
      } else if (SmartRefreshLayout.this.mSpinner != 0) {
        animSpinner(0);
      } 
      return null;
    }
    
    public RefreshKernel startTwoLevel(boolean param1Boolean) {
      if (param1Boolean) {
        AnimatorListenerAdapter animatorListenerAdapter = new AnimatorListenerAdapter() {
            final SmartRefreshLayout.RefreshKernelImpl this$1;
            
            public void onAnimationEnd(Animator param2Animator) {
              if (param2Animator != null && param2Animator.getDuration() == 0L)
                return; 
              SmartRefreshLayout.this.mKernel.setState(RefreshState.TwoLevel);
            }
          };
        ValueAnimator valueAnimator = animSpinner(SmartRefreshLayout.this.getMeasuredHeight());
        if (valueAnimator != null && valueAnimator == SmartRefreshLayout.this.reboundAnimator) {
          valueAnimator.setDuration(SmartRefreshLayout.this.mFloorDuration);
          valueAnimator.addListener((Animator.AnimatorListener)animatorListenerAdapter);
        } else {
          animatorListenerAdapter.onAnimationEnd(null);
        } 
      } else if (animSpinner(0) == null) {
        SmartRefreshLayout.this.notifyStateChanged(RefreshState.None);
      } 
      return this;
    }
  }
  
  class null extends AnimatorListenerAdapter {
    final SmartRefreshLayout.RefreshKernelImpl this$1;
    
    public void onAnimationEnd(Animator param1Animator) {
      if (param1Animator != null && param1Animator.getDuration() == 0L)
        return; 
      SmartRefreshLayout.this.mKernel.setState(RefreshState.TwoLevel);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layout\SmartRefreshLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */