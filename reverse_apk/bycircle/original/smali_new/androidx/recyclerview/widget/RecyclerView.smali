.class public Landroidx/recyclerview/widget/RecyclerView;
.super Landroid/view/ViewGroup;
.implements Landroidx/core/view/ScrollingView;
.implements Landroidx/core/view/NestedScrollingChild2;
.implements Landroidx/core/view/NestedScrollingChild3;
.source "RecyclerView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback;,
    Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;,
    Landroidx/recyclerview/widget/RecyclerView$ItemAnimatorRestoreListener;,
    Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;,
    Landroidx/recyclerview/widget/RecyclerView$State;,
    Landroidx/recyclerview/widget/RecyclerView$SavedState;,
    Landroidx/recyclerview/widget/RecyclerView$AdapterDataObservable;,
    Landroidx/recyclerview/widget/RecyclerView$SmoothScroller;,
    Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;,
    Landroidx/recyclerview/widget/RecyclerView$LayoutParams;,
    Landroidx/recyclerview/widget/RecyclerView$ViewHolder;,
    Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;,
    Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;,
    Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;,
    Landroidx/recyclerview/widget/RecyclerView$SimpleOnItemTouchListener;,
    Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;,
    Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;,
    Landroidx/recyclerview/widget/RecyclerView$LayoutManager;,
    Landroidx/recyclerview/widget/RecyclerView$Adapter;,
    Landroidx/recyclerview/widget/RecyclerView$ViewCacheExtension;,
    Landroidx/recyclerview/widget/RecyclerView$Recycler;,
    Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;,
    Landroidx/recyclerview/widget/RecyclerView$StretchEdgeEffectFactory;,
    Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;,
    Landroidx/recyclerview/widget/RecyclerView$RecyclerViewDataObserver;,
    Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;,
    Landroidx/recyclerview/widget/RecyclerView$Orientation;
  }
.end annotation

.field final static ALLOW_SIZE_IN_UNSPECIFIED_SPEC:Z = false

.field final static ALLOW_THREAD_GAP_WORK:Z = false

.field final static DEBUG:Z = false

.field private final static DECELERATION_RATE:F = 0.0F

.field final static DEFAULT_ORIENTATION:I = 1

.field final static DISPATCH_TEMP_DETACH:Z = false

.field private final static FLING_DESTRETCH_FACTOR:F = 4.0F

.field private final static FORCE_ABS_FOCUS_SEARCH_DIRECTION:Z = false

.field final static FORCE_INVALIDATE_DISPLAY_LIST:Z = false

.field final static FOREVER_NS:J = 9223372036854775807L

.field public final static HORIZONTAL:I = 0

.field private final static IGNORE_DETACHED_FOCUSED_CHILD:Z = false

.field private final static INFLEXION:F = 0.35F

.field private final static INVALID_POINTER:I = -1

.field public final static INVALID_TYPE:I = -1

.field private final static LAYOUT_MANAGER_CONSTRUCTOR_SIGNATURE:[Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "[",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end field

.field final static MAX_SCROLL_DURATION:I = 2000

.field private final static NESTED_SCROLLING_ATTRS:[I

.field public final static NO_ID:J = -1L

.field public final static NO_POSITION:I = -1

.field final static POST_UPDATES_ON_ANIMATION:Z = false

.field private final static SCROLL_FRICTION:F = 0.015F

.field public final static SCROLL_STATE_DRAGGING:I = 1

.field public final static SCROLL_STATE_IDLE:I = 0

.field public final static SCROLL_STATE_SETTLING:I = 2

.field final static TAG:Ljava/lang/String; = "RecyclerView"

.field public final static TOUCH_SLOP_DEFAULT:I = 0

.field public final static TOUCH_SLOP_PAGING:I = 1

.field final static TRACE_BIND_VIEW_TAG:Ljava/lang/String; = "RV OnBindView"

.field final static TRACE_CREATE_VIEW_TAG:Ljava/lang/String; = "RV CreateView"

.field private final static TRACE_HANDLE_ADAPTER_UPDATES_TAG:Ljava/lang/String; = "RV PartialInvalidate"

.field final static TRACE_NESTED_PREFETCH_TAG:Ljava/lang/String; = "RV Nested Prefetch"

.field private final static TRACE_ON_DATA_SET_CHANGE_LAYOUT_TAG:Ljava/lang/String; = "RV FullInvalidate"

.field private final static TRACE_ON_LAYOUT_TAG:Ljava/lang/String; = "RV OnLayout"

.field final static TRACE_PREFETCH_TAG:Ljava/lang/String; = "RV Prefetch"

.field final static TRACE_SCROLL_TAG:Ljava/lang/String; = "RV Scroll"

.field public final static UNDEFINED_DURATION:I = 0x80000000

.field final static VERBOSE_TRACING:Z = false

.field public final static VERTICAL:I = 1

.field final static sDefaultEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$StretchEdgeEffectFactory;

.field final static sQuinticInterpolator:Landroid/view/animation/Interpolator;

.field mAccessibilityDelegate:Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;

.field private final mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;

.field mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;

.field mAdapterUpdateDuringMeasure:Z

.field private mBottomGlow:Landroid/widget/EdgeEffect;

.field private mChildDrawingOrderCallback:Landroidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback;

.field mChildHelper:Landroidx/recyclerview/widget/ChildHelper;

.field mClipToPadding:Z

.field mDataSetHasChangedAfterLayout:Z

.field mDispatchItemsChangedEvent:Z

.field private mDispatchScrollCounter:I

.field private mEatenAccessibilityChangeFlags:I

.field private mEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;

.field mEnableFastScroller:Z

.field mFirstLayoutComplete:Z

.field mGapWorker:Landroidx/recyclerview/widget/GapWorker;

.field mHasFixedSize:Z

.field private mIgnoreMotionEventTillDown:Z

.field private mInitialTouchX:I

.field private mInitialTouchY:I

.field private mInterceptRequestLayoutDepth:I

.field private mInterceptingOnItemTouchListener:Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;

.field mIsAttached:Z

.field mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;

.field private mItemAnimatorListener:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorListener;

.field private mItemAnimatorRunner:Ljava/lang/Runnable;

.field final mItemDecorations:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;",
      ">;"
    }
  .end annotation
.end field

.field mItemsAddedOrRemoved:Z

.field mItemsChanged:Z

.field private mLastAutoMeasureNonExactMeasuredHeight:I

.field private mLastAutoMeasureNonExactMeasuredWidth:I

.field private mLastAutoMeasureSkippedDueToExact:Z

.field private mLastTouchX:I

.field private mLastTouchY:I

.field mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

.field private mLayoutOrScrollCounter:I

.field mLayoutSuppressed:Z

.field mLayoutWasDefered:Z

.field private mLeftGlow:Landroid/widget/EdgeEffect;

.field private final mMaxFlingVelocity:I

.field private final mMinFlingVelocity:I

.field private final mMinMaxLayoutPositions:[I

.field private final mNestedOffsets:[I

.field private final mObserver:Landroidx/recyclerview/widget/RecyclerView$RecyclerViewDataObserver;

.field private mOnChildAttachStateListeners:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;",
      ">;"
    }
  .end annotation
.end field

.field private mOnFlingListener:Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;

.field private final mOnItemTouchListeners:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;",
      ">;"
    }
  .end annotation
.end field

.field final mPendingAccessibilityImportanceChange:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
      ">;"
    }
  .end annotation
.end field

.field mPendingSavedState:Landroidx/recyclerview/widget/RecyclerView$SavedState;

.field private final mPhysicalCoef:F

.field mPostedAnimatorRunner:Z

.field mPrefetchRegistry:Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;

.field private mPreserveFocusAfterLayout:Z

.field final mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;

.field mRecyclerListener:Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;

.field final mRecyclerListeners:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;",
      ">;"
    }
  .end annotation
.end field

.field final mReusableIntPair:[I

.field private mRightGlow:Landroid/widget/EdgeEffect;

.field private mScaledHorizontalScrollFactor:F

.field private mScaledVerticalScrollFactor:F

.field private mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

.field private mScrollListeners:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;",
      ">;"
    }
  .end annotation
.end field

.field private final mScrollOffset:[I

.field private mScrollPointerId:I

.field private mScrollState:I

.field private mScrollingChildHelper:Landroidx/core/view/NestedScrollingChildHelper;

.field final mState:Landroidx/recyclerview/widget/RecyclerView$State;

.field final mTempRect:Landroid/graphics/Rect;

.field private final mTempRect2:Landroid/graphics/Rect;

.field final mTempRectF:Landroid/graphics/RectF;

.field private mTopGlow:Landroid/widget/EdgeEffect;

.field private mTouchSlop:I

.field final mUpdateChildViewsRunnable:Ljava/lang/Runnable;

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field final mViewFlinger:Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;

.field private final mViewInfoProcessCallback:Landroidx/recyclerview/widget/ViewInfoStore$ProcessCallback;

.field final mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;

.method static constructor <clinit>()V
  .registers 4
    const v0, 16843830
  .line 226
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/recyclerview/widget/RecyclerView;->NESTED_SCROLLING_ATTRS:[I
    const-wide v0, 4605200834963974390L
  .line 234
    invoke-static { v0, v1 }, Ljava/lang/Math;->log(D)D
    move-result-wide v0
    const-wide v2, 4606281698874543309L
    invoke-static { v2, v3 }, Ljava/lang/Math;->log(D)D
    move-result-wide v2
    div-double/2addr v0, v2
    double-to-float v0, v0
    sput v0, Landroidx/recyclerview/widget/RecyclerView;->DECELERATION_RATE:F
    const/4 v0, 0
  .line 244
    sput-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->FORCE_INVALIDATE_DISPLAY_LIST:Z
    const/4 v1, 1
  .line 251
    sput-boolean v1, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_SIZE_IN_UNSPECIFIED_SPEC:Z
  .line 253
    sput-boolean v1, Landroidx/recyclerview/widget/RecyclerView;->POST_UPDATES_ON_ANIMATION:Z
  .line 259
    sput-boolean v1, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z
  .line 265
    sput-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->FORCE_ABS_FOCUS_SEARCH_DIRECTION:Z
  .line 275
    sput-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->IGNORE_DETACHED_FOCUSED_CHILD:Z
    const/4 v2, 4
  .line 386
    new-array v2, v2, [Ljava/lang/Class;
    const-class v3, Landroid/content/Context;
    aput-object v3, v2, v0
    const-class v0, Landroid/util/AttributeSet;
    aput-object v0, v2, v1
    const/4 v0, 2
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v1, v2, v0
    const/4 v0, 3
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    aput-object v1, v2, v0
    sput-object v2, Landroidx/recyclerview/widget/RecyclerView;->LAYOUT_MANAGER_CONSTRUCTOR_SIGNATURE:[Ljava/lang/Class;
  .line 630
    new-instance v0, Landroidx/recyclerview/widget/RecyclerView$3;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/RecyclerView$3;-><init>()V
    sput-object v0, Landroidx/recyclerview/widget/RecyclerView;->sQuinticInterpolator:Landroid/view/animation/Interpolator;
  .line 638
    new-instance v0, Landroidx/recyclerview/widget/RecyclerView$StretchEdgeEffectFactory;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/RecyclerView$StretchEdgeEffectFactory;-><init>()V
    sput-object v0, Landroidx/recyclerview/widget/RecyclerView;->sDefaultEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$StretchEdgeEffectFactory;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 705
    invoke-direct { p0, p1, v0 }, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 709
    sget v0, Landroidx/recyclerview/R$attr;->recyclerViewStyle:I
    invoke-direct { p0, p1, p2, v0 }, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 14
  .line 713
    invoke-direct/range { p0 .. p3 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 389
    new-instance v2, Landroidx/recyclerview/widget/RecyclerView$RecyclerViewDataObserver;
    invoke-direct { v2, p0 }, Landroidx/recyclerview/widget/RecyclerView$RecyclerViewDataObserver;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mObserver:Landroidx/recyclerview/widget/RecyclerView$RecyclerViewDataObserver;
  .line 391
    new-instance v2, Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-direct { v2, p0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
  .line 408
    new-instance v2, Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-direct { v2 }, Landroidx/recyclerview/widget/ViewInfoStore;-><init>()V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
  .line 422
    new-instance v2, Landroidx/recyclerview/widget/RecyclerView$1;
    invoke-direct { v2, p0 }, Landroidx/recyclerview/widget/RecyclerView$1;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mUpdateChildViewsRunnable:Ljava/lang/Runnable;
  .line 442
    new-instance v2, Landroid/graphics/Rect;
    invoke-direct { v2 }, Landroid/graphics/Rect;-><init>()V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
  .line 443
    new-instance v2, Landroid/graphics/Rect;
    invoke-direct { v2 }, Landroid/graphics/Rect;-><init>()V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
  .line 444
    new-instance v2, Landroid/graphics/RectF;
    invoke-direct { v2 }, Landroid/graphics/RectF;-><init>()V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRectF:Landroid/graphics/RectF;
  .line 451
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecyclerListeners:Ljava/util/List;
  .line 452
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
  .line 453
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnItemTouchListeners:Ljava/util/ArrayList;
    const/4 v7, 0
  .line 469
    iput v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptRequestLayoutDepth:I
  .line 499
    iput-boolean v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
  .line 508
    iput-boolean v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mDispatchItemsChangedEvent:Z
  .line 518
    iput v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutOrScrollCounter:I
  .line 527
    iput v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mDispatchScrollCounter:I
  .line 529
    sget-object v2, Landroidx/recyclerview/widget/RecyclerView;->sDefaultEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$StretchEdgeEffectFactory;
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;
  .line 533
    new-instance v2, Landroidx/recyclerview/widget/DefaultItemAnimator;
    invoke-direct { v2 }, Landroidx/recyclerview/widget/DefaultItemAnimator;-><init>()V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
  .line 563
    iput v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollState:I
    const/4 v8, -1
  .line 564
    iput v8, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
    const/4 v2, 1
  .line 576
    iput v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mScaledHorizontalScrollFactor:F
  .line 577
    iput v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mScaledVerticalScrollFactor:F
    const/4 v9, 1
  .line 579
    iput-boolean v9, p0, Landroidx/recyclerview/widget/RecyclerView;->mPreserveFocusAfterLayout:Z
  .line 581
    new-instance v2, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;
    invoke-direct { v2, p0 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewFlinger:Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;
  .line 585
    sget-boolean v2, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z
    if-eqz v2, :L0
    new-instance v2, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;
    invoke-direct { v2 }, Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;-><init>()V
    goto :L1
  :L0
    const/4 v2, 0
  :L1
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mPrefetchRegistry:Landroidx/recyclerview/widget/GapWorker$LayoutPrefetchRegistryImpl;
  .line 587
    new-instance v2, Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-direct { v2 }, Landroidx/recyclerview/widget/RecyclerView$State;-><init>()V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
  .line 593
    iput-boolean v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemsAddedOrRemoved:Z
  .line 594
    iput-boolean v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemsChanged:Z
  .line 595
    new-instance v2, Landroidx/recyclerview/widget/RecyclerView$ItemAnimatorRestoreListener;
    invoke-direct { v2, p0 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimatorRestoreListener;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimatorListener:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorListener;
  .line 597
    iput-boolean v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mPostedAnimatorRunner:Z
    const/4 v2, 2
  .line 603
    new-array v4, v2, [I
    iput-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mMinMaxLayoutPositions:[I
  .line 606
    new-array v4, v2, [I
    iput-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollOffset:[I
  .line 607
    new-array v4, v2, [I
    iput-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mNestedOffsets:[I
  .line 610
    new-array v4, v2, [I
    iput-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
  .line 617
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
    iput-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingAccessibilityImportanceChange:Ljava/util/List;
  .line 620
    new-instance v4, Landroidx/recyclerview/widget/RecyclerView$2;
    invoke-direct { v4, p0 }, Landroidx/recyclerview/widget/RecyclerView$2;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    iput-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimatorRunner:Ljava/lang/Runnable;
  .line 660
    iput v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureNonExactMeasuredWidth:I
  .line 661
    iput v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureNonExactMeasuredHeight:I
  .line 666
    new-instance v4, Landroidx/recyclerview/widget/RecyclerView$4;
    invoke-direct { v4, p0 }, Landroidx/recyclerview/widget/RecyclerView$4;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    iput-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoProcessCallback:Landroidx/recyclerview/widget/ViewInfoStore$ProcessCallback;
  .line 714
    invoke-virtual { p0, v9 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollContainer(Z)V
  .line 715
    invoke-virtual { p0, v9 }, Landroidx/recyclerview/widget/RecyclerView;->setFocusableInTouchMode(Z)V
  .line 717
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v4
  .line 718
    invoke-virtual { v4 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v6
    iput v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mTouchSlop:I
  .line 720
    invoke-static { v4, p1 }, Landroidx/core/view/ViewConfigurationCompat;->getScaledHorizontalScrollFactor(Landroid/view/ViewConfiguration;Landroid/content/Context;)F
    move-result v6
    iput v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mScaledHorizontalScrollFactor:F
  .line 722
    invoke-static { v4, p1 }, Landroidx/core/view/ViewConfigurationCompat;->getScaledVerticalScrollFactor(Landroid/view/ViewConfiguration;Landroid/content/Context;)F
    move-result v6
    iput v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mScaledVerticalScrollFactor:F
  .line 723
    invoke-virtual { v4 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v6
    iput v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mMinFlingVelocity:I
  .line 724
    invoke-virtual { v4 }, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I
    move-result v4
    iput v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mMaxFlingVelocity:I
  .line 725
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v4
    iget v4, v4, Landroid/util/DisplayMetrics;->density:F
    const/high16 v6, 17184
    mul-float/2addr v4, v6
    const v6, 1136724797
    mul-float/2addr v4, v6
    const v6, 1062668861
    mul-float/2addr v4, v6
  .line 726
    iput v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mPhysicalCoef:F
  .line 730
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getOverScrollMode()I
    move-result v4
    if-ne v4, v2, :L2
    move v2, v9
    goto :L3
  :L2
    move v2, v7
  :L3
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->setWillNotDraw(Z)V
  .line 732
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimatorListener:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorListener;
    invoke-virtual { v2, v4 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->setListener(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorListener;)V
  .line 733
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->initAdapterManager()V
  .line 734
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->initChildrenHelper()V
  .line 735
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->initAutofill()V
  .line 737
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getImportantForAccessibility(Landroid/view/View;)I
    move-result v2
    if-nez v2, :L4
  .line 739
    invoke-static { p0, v9 }, Landroidx/core/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V
  :L4
  .line 742
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v4, "accessibility"
  .line 743
    invoke-virtual { v2, v4 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/view/accessibility/AccessibilityManager;
    iput-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;
  .line 744
    new-instance v2, Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;
    invoke-direct { v2, p0 }, Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->setAccessibilityDelegateCompat(Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;)V
  .line 746
    sget-object v2, Landroidx/recyclerview/R$styleable;->RecyclerView:[I
    invoke-virtual { p1, p2, v2, p3, v7 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    move-result-object v4
  .line 749
    sget-object v2, Landroidx/recyclerview/R$styleable;->RecyclerView:[I
    const/4 v6, 0
    move-object v0, p0
    move-object v1, p1
    move-object v3, p2
    move v5, p3
    invoke-static/range { v0 .. v6 }, Landroidx/core/view/ViewCompat;->saveAttributeDataForStyleable(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;II)V
  .line 751
    sget v1, Landroidx/recyclerview/R$styleable;->RecyclerView_layoutManager:I
    invoke-virtual { v4, v1 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v2
  .line 752
    sget v1, Landroidx/recyclerview/R$styleable;->RecyclerView_android_descendantFocusability:I
    invoke-virtual { v4, v1, v8 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    if-ne v1, v8, :L5
    const/high16 v1, 4
  .line 755
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setDescendantFocusability(I)V
  :L5
  .line 757
    sget v1, Landroidx/recyclerview/R$styleable;->RecyclerView_android_clipToPadding:I
    invoke-virtual { v4, v1, v9 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
  .line 758
    sget v1, Landroidx/recyclerview/R$styleable;->RecyclerView_fastScrollEnabled:I
    invoke-virtual { v4, v1, v7 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mEnableFastScroller:Z
    if-eqz v1, :L6
  .line 760
    sget v1, Landroidx/recyclerview/R$styleable;->RecyclerView_fastScrollVerticalThumbDrawable:I
  .line 761
    invoke-virtual { v4, v1 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    check-cast v1, Landroid/graphics/drawable/StateListDrawable;
  .line 762
    sget v3, Landroidx/recyclerview/R$styleable;->RecyclerView_fastScrollVerticalTrackDrawable:I
  .line 763
    invoke-virtual { v4, v3 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v3
  .line 764
    sget v5, Landroidx/recyclerview/R$styleable;->RecyclerView_fastScrollHorizontalThumbDrawable:I
  .line 765
    invoke-virtual { v4, v5 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v5
    check-cast v5, Landroid/graphics/drawable/StateListDrawable;
  .line 766
    sget v6, Landroidx/recyclerview/R$styleable;->RecyclerView_fastScrollHorizontalTrackDrawable:I
  .line 767
    invoke-virtual { v4, v6 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v6
  .line 768
    invoke-virtual { p0, v1, v3, v5, v6 }, Landroidx/recyclerview/widget/RecyclerView;->initFastScroller(Landroid/graphics/drawable/StateListDrawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/StateListDrawable;Landroid/graphics/drawable/Drawable;)V
  :L6
  .line 771
    invoke-virtual { v4 }, Landroid/content/res/TypedArray;->recycle()V
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    move-object v3, p2
    move v4, p3
  .line 774
    invoke-direct/range { v0 .. v5 }, Landroidx/recyclerview/widget/RecyclerView;->createLayoutManager(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;II)V
  .line 778
    sget-object v2, Landroidx/recyclerview/widget/RecyclerView;->NESTED_SCROLLING_ATTRS:[I
    invoke-virtual { p1, p2, v2, p3, v7 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    move-result-object v4
    const/4 v6, 0
    move-object v0, p0
    move-object v1, p1
    move-object v3, p2
    move v5, p3
  .line 780
    invoke-static/range { v0 .. v6 }, Landroidx/core/view/ViewCompat;->saveAttributeDataForStyleable(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;II)V
  .line 782
    invoke-virtual { v4, v7, v9 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
  .line 783
    invoke-virtual { v4 }, Landroid/content/res/TypedArray;->recycle()V
  .line 786
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setNestedScrollingEnabled(Z)V
  .line 787
    invoke-static { p0, v9 }, Landroidx/customview/poolingcontainer/PoolingContainer;->setPoolingContainer(Landroid/view/View;Z)V
    return-void
.end method

.method static synthetic access$000(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .registers 4
  .line 217
    invoke-virtual { p0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method static synthetic access$100(Landroidx/recyclerview/widget/RecyclerView;I)V
  .registers 2
  .line 217
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->detachViewFromParent(I)V
    return-void
.end method

.method static synthetic access$200(Landroidx/recyclerview/widget/RecyclerView;)Z
  .registers 1
  .line 217
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->awakenScrollBars()Z
    move-result p0
    return p0
.end method

.method static synthetic access$300(Landroidx/recyclerview/widget/RecyclerView;II)V
  .registers 3
  .line 217
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->setMeasuredDimension(II)V
    return-void
.end method

.method private addAnimatingView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 7
  .line 1530
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
  .line 1531
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    const/4 v2, 1
    if-ne v1, p0, :L0
    move v1, v2
    goto :L1
  :L0
    const/4 v1, 0
  :L1
  .line 1532
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v4
    invoke-virtual { v3, v4 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->unscrapView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 1533
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isTmpDetached()Z
    move-result p1
    if-eqz p1, :L2
  .line 1535
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    const/4 v1, -1
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    invoke-virtual { p1, v0, v1, v3, v2 }, Landroidx/recyclerview/widget/ChildHelper;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;Z)V
    return-void
  :L2
    if-nez v1, :L3
  .line 1537
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { p1, v0, v2 }, Landroidx/recyclerview/widget/ChildHelper;->addView(Landroid/view/View;Z)V
    return-void
  :L3
  .line 1539
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/ChildHelper;->hide(Landroid/view/View;)V
    return-void
.end method

.method private animateChange(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;ZZ)V
  .registers 8
    const/4 v0, 0
  .line 4850
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setIsRecyclable(Z)V
    if-eqz p5, :L0
  .line 4852
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->addAnimatingView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L0
    if-eq p1, p2, :L2
    if-eqz p6, :L1
  .line 4856
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/RecyclerView;->addAnimatingView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L1
  .line 4858
    iput-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mShadowedHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 4860
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->addAnimatingView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 4861
    iget-object p5, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { p5, p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->unscrapView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 4862
    invoke-virtual { p2, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setIsRecyclable(Z)V
  .line 4863
    iput-object p1, p2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mShadowingHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  :L2
  .line 4865
    iget-object p5, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    invoke-virtual { p5, p1, p2, p3, p4 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->animateChange(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z
    move-result p1
    if-eqz p1, :L3
  .line 4866
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->postAnimationRunner()V
  :L3
    return-void
.end method

.method private cancelScroll()V
  .registers 2
  .line 3882
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->resetScroll()V
    const/4 v0, 0
  .line 3883
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollState(I)V
    return-void
.end method

.method static clearNestedRecyclerViewIfNotNested(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 4
  .line 6421
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mNestedRecyclerView:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L4
  .line 6422
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mNestedRecyclerView:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
  :L0
    const/4 v1, 0
    if-eqz v0, :L3
  .line 6424
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    if-ne v0, v2, :L1
    goto :L4
  :L1
  .line 6428
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 6429
    instance-of v2, v0, Landroid/view/View;
    if-eqz v2, :L2
  .line 6430
    check-cast v0, Landroid/view/View;
    goto :L0
  :L2
    move-object v0, v1
    goto :L0
  :L3
  .line 6435
    iput-object v1, p0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mNestedRecyclerView:Ljava/lang/ref/WeakReference;
  :L4
    return-void
.end method

.method private consumeFlingInStretch(ILandroid/widget/EdgeEffect;Landroid/widget/EdgeEffect;I)I
  .registers 9
    const/high16 v0, 16128
    const/4 v1, 0
    const/high16 v2, 16512
    if-lez p1, :L1
    if-eqz p2, :L1
  .line 2848
    invoke-static { p2 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v3
    cmpl-float v3, v3, v1
    if-eqz v3, :L1
    neg-int p3, p1
    int-to-float p3, p3
    mul-float/2addr p3, v2
    int-to-float v1, p4
    div-float/2addr p3, v1
    neg-int p4, p4
    int-to-float p4, p4
    div-float/2addr p4, v2
  .line 2851
    invoke-static { p2, p3, v0 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    move-result p3
    mul-float/2addr p4, p3
  .line 2850
    invoke-static { p4 }, Ljava/lang/Math;->round(F)I
    move-result p3
    if-eq p3, p1, :L0
  .line 2853
    invoke-virtual { p2 }, Landroid/widget/EdgeEffect;->finish()V
  :L0
    sub-int/2addr p1, p3
    return p1
  :L1
    if-gez p1, :L3
    if-eqz p3, :L3
  .line 2857
    invoke-static { p3 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result p2
    cmpl-float p2, p2, v1
    if-eqz p2, :L3
    int-to-float p2, p1
    mul-float/2addr p2, v2
    int-to-float p4, p4
    div-float/2addr p2, p4
    div-float/2addr p4, v2
  .line 2860
    invoke-static { p3, p2, v0 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    move-result p2
    mul-float/2addr p4, p2
  .line 2859
    invoke-static { p4 }, Ljava/lang/Math;->round(F)I
    move-result p2
    if-eq p2, p1, :L2
  .line 2862
    invoke-virtual { p3 }, Landroid/widget/EdgeEffect;->finish()V
  :L2
    sub-int/2addr p1, p2
  :L3
    return p1
.end method

.method private createLayoutManager(Landroid/content/Context;Ljava/lang/String;Landroid/util/AttributeSet;II)V
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L3 } :L15
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L3 } :L14
  .catch Ljava/lang/InstantiationException; { :L0 .. :L3 } :L13
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L3 } :L12
  .catch Ljava/lang/ClassCastException; { :L0 .. :L3 } :L11
  .catch Ljava/lang/NoSuchMethodException; { :L4 .. :L5 } :L6
  .catch Ljava/lang/ClassNotFoundException; { :L4 .. :L5 } :L15
  .catch Ljava/lang/reflect/InvocationTargetException; { :L4 .. :L5 } :L14
  .catch Ljava/lang/InstantiationException; { :L4 .. :L5 } :L13
  .catch Ljava/lang/IllegalAccessException; { :L4 .. :L5 } :L12
  .catch Ljava/lang/ClassCastException; { :L4 .. :L5 } :L11
  .catch Ljava/lang/NoSuchMethodException; { :L7 .. :L8 } :L10
  .catch Ljava/lang/ClassNotFoundException; { :L7 .. :L8 } :L15
  .catch Ljava/lang/reflect/InvocationTargetException; { :L7 .. :L8 } :L14
  .catch Ljava/lang/InstantiationException; { :L7 .. :L8 } :L13
  .catch Ljava/lang/IllegalAccessException; { :L7 .. :L8 } :L12
  .catch Ljava/lang/ClassCastException; { :L7 .. :L8 } :L11
  .catch Ljava/lang/ClassNotFoundException; { :L9 .. :L11 } :L15
  .catch Ljava/lang/reflect/InvocationTargetException; { :L9 .. :L11 } :L14
  .catch Ljava/lang/InstantiationException; { :L9 .. :L11 } :L13
  .catch Ljava/lang/IllegalAccessException; { :L9 .. :L11 } :L12
  .catch Ljava/lang/ClassCastException; { :L9 .. :L11 } :L11
  .registers 12
  .line 846
    const-string v0, ": Could not instantiate the LayoutManager: "
    if-eqz p2, :L16
  .line 847
    invoke-virtual { p2 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p2
  .line 848
    invoke-virtual { p2 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L16
  .line 849
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->getFullClassName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
  :L0
  .line 852
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isInEditMode()Z
    move-result v1
    if-eqz v1, :L1
  .line 854
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v1
    goto :L2
  :L1
  .line 856
    invoke-virtual { p1 }, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v1
  :L2
    const/4 v2, 0
  .line 859
    invoke-static { p2, v2, v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object v1
    const-class v3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
  .line 860
    invoke-virtual { v1, v3 }, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;
    move-result-object v1
  :L3
    const/4 v3, 1
  :L4
  .line 864
    sget-object v4, Landroidx/recyclerview/widget/RecyclerView;->LAYOUT_MANAGER_CONSTRUCTOR_SIGNATURE:[Ljava/lang/Class;
  .line 865
    invoke-virtual { v1, v4 }, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v4
    const/4 v5, 4
  .line 866
    new-array v5, v5, [Ljava/lang/Object;
    aput-object p1, v5, v2
    aput-object p3, v5, v3
    invoke-static { p4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    const/4 p4, 2
    aput-object p1, v5, p4
    invoke-static { p5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    const/4 p4, 3
    aput-object p1, v5, p4
  :L5
    goto :L9
  :L6
    move-exception p1
  :L7
  .line 869
    new-array p4, v2, [Ljava/lang/Class;
    invoke-virtual { v1, p4 }, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v4
  :L8
    const/4 v5, 0
  :L9
  .line 876
    invoke-virtual { v4, v3 }, Ljava/lang/reflect/Constructor;->setAccessible(Z)V
  .line 877
    invoke-virtual { v4, v5 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
    goto/16 :L16
  :L10
    move-exception p4
  .line 871
    invoke-virtual { p4, p1 }, Ljava/lang/NoSuchMethodException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
  .line 872
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance p5, Ljava/lang/StringBuilder;
    invoke-direct { p5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-interface { p3 }, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p5
    const-string v1, ": Error creating LayoutManager "
    invoke-virtual { p5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p5
    invoke-virtual { p5, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p5
    invoke-virtual { p5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p5
    invoke-direct { p1, p5, p4 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p1
  :L11
    move-exception p1
  .line 891
    new-instance p4, Ljava/lang/IllegalStateException;
    new-instance p5, Ljava/lang/StringBuilder;
    invoke-direct { p5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-interface { p3 }, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p5, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string p5, ": Class is not a LayoutManager "
    invoke-virtual { p3, p5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p4, p2, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p4
  :L12
    move-exception p1
  .line 888
    new-instance p4, Ljava/lang/IllegalStateException;
    new-instance p5, Ljava/lang/StringBuilder;
    invoke-direct { p5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-interface { p3 }, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p5, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string p5, ": Cannot access non-public constructor "
    invoke-virtual { p3, p5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p4, p2, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p4
  :L13
    move-exception p1
  .line 885
    new-instance p4, Ljava/lang/IllegalStateException;
    new-instance p5, Ljava/lang/StringBuilder;
    invoke-direct { p5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-interface { p3 }, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p5, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p4, p2, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p4
  :L14
    move-exception p1
  .line 882
    new-instance p4, Ljava/lang/IllegalStateException;
    new-instance p5, Ljava/lang/StringBuilder;
    invoke-direct { p5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-interface { p3 }, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p5, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p4, p2, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p4
  :L15
    move-exception p1
  .line 879
    new-instance p4, Ljava/lang/IllegalStateException;
    new-instance p5, Ljava/lang/StringBuilder;
    invoke-direct { p5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-interface { p3 }, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p5, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string p5, ": Unable to find LayoutManager "
    invoke-virtual { p3, p5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p4, p2, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p4
  :L16
    return-void
.end method

.method private didChildRangeChange(II)Z
  .registers 7
  .line 4796
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mMinMaxLayoutPositions:[I
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->findMinMaxChildLayoutPositions([I)V
  .line 4797
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mMinMaxLayoutPositions:[I
    const/4 v1, 0
    aget v2, v0, v1
    const/4 v3, 1
    if-ne v2, p1, :L1
    aget p1, v0, v3
    if-eq p1, p2, :L0
    goto :L1
  :L0
    return v1
  :L1
    return v3
.end method

.method private dispatchContentChangedIfNecessary()V
  .registers 4
  .line 4119
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mEatenAccessibilityChangeFlags:I
    const/4 v1, 0
  .line 4120
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mEatenAccessibilityChangeFlags:I
    if-eqz v0, :L0
  .line 4121
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isAccessibilityEnabled()Z
    move-result v1
    if-eqz v1, :L0
  .line 4122
    invoke-static { }, Landroid/view/accessibility/AccessibilityEvent;->obtain()Landroid/view/accessibility/AccessibilityEvent;
    move-result-object v1
    const/16 v2, 2048
  .line 4123
    invoke-virtual { v1, v2 }, Landroid/view/accessibility/AccessibilityEvent;->setEventType(I)V
  .line 4124
    invoke-static { v1, v0 }, Landroidx/core/view/accessibility/AccessibilityEventCompat;->setContentChangeTypes(Landroid/view/accessibility/AccessibilityEvent;I)V
  .line 4125
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->sendAccessibilityEventUnchecked(Landroid/view/accessibility/AccessibilityEvent;)V
  :L0
    return-void
.end method

.method private dispatchLayoutStep1()V
  .registers 9
  .line 4498
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$State;->assertLayoutStep(I)V
  .line 4499
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->fillRemainingScrollValues(Landroidx/recyclerview/widget/RecyclerView$State;)V
  .line 4500
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v2, 0
    iput-boolean v2, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mIsMeasuring:Z
  .line 4501
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->startInterceptRequestLayout()V
  .line 4502
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ViewInfoStore;->clear()V
  .line 4503
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onEnterLayoutOrScroll()V
  .line 4504
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->processAdapterUpdatesAndSetAnimationFlags()V
  .line 4505
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->saveFocusInfo()V
  .line 4506
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v3, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mRunSimpleAnimations:Z
    if-eqz v3, :L0
    iget-boolean v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemsChanged:Z
    if-eqz v3, :L0
    goto :L1
  :L0
    move v1, v2
  :L1
    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mTrackOldChangeHolders:Z
  .line 4507
    iput-boolean v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemsChanged:Z
    iput-boolean v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemsAddedOrRemoved:Z
  .line 4508
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mRunPredictiveAnimations:Z
    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mInPreLayout:Z
  .line 4509
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mItemCount:I
  .line 4510
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mMinMaxLayoutPositions:[I
    invoke-direct { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->findMinMaxChildLayoutPositions([I)V
  .line 4512
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mRunSimpleAnimations:Z
    if-eqz v0, :L5
  .line 4514
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    move v1, v2
  :L2
    if-ge v1, v0, :L5
  .line 4516
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v3, v1 }, Landroidx/recyclerview/widget/ChildHelper;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-static { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v3
  .line 4517
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v4
    if-nez v4, :L4
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isInvalid()Z
    move-result v4
    if-eqz v4, :L3
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v4
    if-nez v4, :L3
    goto :L4
  :L3
  .line 4520
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
  .line 4522
    invoke-static { v3 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->buildAdapterChangeFlagsForAnimations(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result v6
  .line 4523
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getUnmodifiedPayloads()Ljava/util/List;
    move-result-object v7
  .line 4521
    invoke-virtual { v4, v5, v3, v6, v7 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->recordPreLayoutInformation(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;
    move-result-object v4
  .line 4524
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v5, v3, v4 }, Landroidx/recyclerview/widget/ViewInfoStore;->addToPreLayout(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
  .line 4525
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v4, v4, Landroidx/recyclerview/widget/RecyclerView$State;->mTrackOldChangeHolders:Z
    if-eqz v4, :L4
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isUpdated()Z
    move-result v4
    if-eqz v4, :L4
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v4
    if-nez v4, :L4
  .line 4526
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v4
    if-nez v4, :L4
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isInvalid()Z
    move-result v4
    if-nez v4, :L4
  .line 4527
    invoke-virtual { p0, v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChangedHolderKey(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)J
    move-result-wide v4
  .line 4535
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v6, v4, v5, v3 }, Landroidx/recyclerview/widget/ViewInfoStore;->addToOldChangeHolders(JLandroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L4
    add-int/lit8 v1, v1, 1
    goto :L2
  :L5
  .line 4539
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mRunPredictiveAnimations:Z
    if-eqz v0, :L12
  .line 4546
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->saveOldPositions()V
  .line 4547
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mStructureChanged:Z
  .line 4548
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v2, v1, Landroidx/recyclerview/widget/RecyclerView$State;->mStructureChanged:Z
  .line 4550
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v1, v3, v4 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onLayoutChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .line 4551
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v0, v1, Landroidx/recyclerview/widget/RecyclerView$State;->mStructureChanged:Z
    move v0, v2
  :L6
  .line 4553
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L11
  .line 4554
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v1, v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 4555
    invoke-static { v1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v1
  .line 4556
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v3
    if-eqz v3, :L7
    goto :L10
  :L7
  .line 4559
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v3, v1 }, Landroidx/recyclerview/widget/ViewInfoStore;->isInPreLayout(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    move-result v3
    if-nez v3, :L10
  .line 4560
    invoke-static { v1 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->buildAdapterChangeFlagsForAnimations(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result v3
    const/16 v4, 8192
  .line 4562
    invoke-virtual { v1, v4 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->hasAnyOfTheFlags(I)Z
    move-result v4
    if-nez v4, :L8
    or-int/lit16 v3, v3, 4096
  :L8
  .line 4566
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
  .line 4567
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getUnmodifiedPayloads()Ljava/util/List;
    move-result-object v7
  .line 4566
    invoke-virtual { v5, v6, v1, v3, v7 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->recordPreLayoutInformation(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;ILjava/util/List;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;
    move-result-object v3
    if-eqz v4, :L9
  .line 4569
    invoke-virtual { p0, v1, v3 }, Landroidx/recyclerview/widget/RecyclerView;->recordAnimationInfoIfBouncedHiddenView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
    goto :L10
  :L9
  .line 4571
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v4, v1, v3 }, Landroidx/recyclerview/widget/ViewInfoStore;->addToAppearedInPreLayoutHolders(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
  :L10
    add-int/lit8 v0, v0, 1
    goto :L6
  :L11
  .line 4576
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->clearOldPositions()V
    goto :L13
  :L12
  .line 4578
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->clearOldPositions()V
  :L13
  .line 4580
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onExitLayoutOrScroll()V
  .line 4581
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->stopInterceptRequestLayout(Z)V
  .line 4582
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v1, 2
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mLayoutStep:I
    return-void
.end method

.method private dispatchLayoutStep2()V
  .registers 5
  .line 4590
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->startInterceptRequestLayout()V
  .line 4591
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onEnterLayoutOrScroll()V
  .line 4592
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v1, 6
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$State;->assertLayoutStep(I)V
  .line 4593
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AdapterHelper;->consumeUpdatesInOnePass()V
  .line 4594
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mItemCount:I
  .line 4595
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v1, 0
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mDeletedInvisibleItemCountSincePreviousLayout:I
  .line 4596
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingSavedState:Landroidx/recyclerview/widget/RecyclerView$SavedState;
    if-eqz v0, :L1
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->canRestoreState()Z
    move-result v0
    if-eqz v0, :L1
  .line 4597
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingSavedState:Landroidx/recyclerview/widget/RecyclerView$SavedState;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$SavedState;->mLayoutState:Landroid/os/Parcelable;
    if-eqz v0, :L0
  .line 4598
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingSavedState:Landroidx/recyclerview/widget/RecyclerView$SavedState;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$SavedState;->mLayoutState:Landroid/os/Parcelable;
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  :L0
    const/4 v0, 0
  .line 4600
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingSavedState:Landroidx/recyclerview/widget/RecyclerView$SavedState;
  :L1
  .line 4603
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mInPreLayout:Z
  .line 4604
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, v2, v3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onLayoutChildren(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .line 4606
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mStructureChanged:Z
  .line 4609
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v2, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mRunSimpleAnimations:Z
    if-eqz v2, :L2
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz v2, :L2
    const/4 v2, 1
    goto :L3
  :L2
    move v2, v1
  :L3
    iput-boolean v2, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mRunSimpleAnimations:Z
  .line 4610
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v2, 4
    iput v2, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mLayoutStep:I
  .line 4611
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onExitLayoutOrScroll()V
  .line 4612
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->stopInterceptRequestLayout(Z)V
    return-void
.end method

.method private dispatchLayoutStep3()V
  .registers 12
  .line 4620
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$State;->assertLayoutStep(I)V
  .line 4621
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->startInterceptRequestLayout()V
  .line 4622
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onEnterLayoutOrScroll()V
  .line 4623
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v1, 1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mLayoutStep:I
  .line 4624
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mRunSimpleAnimations:Z
    if-eqz v0, :L8
  .line 4628
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    sub-int/2addr v0, v1
  :L0
    if-ltz v0, :L7
  .line 4629
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v2, v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-static { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v5
  .line 4630
    invoke-virtual { v5 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v2
    if-eqz v2, :L2
  :L1
    move-object v3, p0
    goto :L6
  :L2
  .line 4633
    invoke-virtual { p0, v5 }, Landroidx/recyclerview/widget/RecyclerView;->getChangedHolderKey(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)J
    move-result-wide v2
  .line 4634
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
  .line 4635
    invoke-virtual { v4, v6, v5 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->recordPostLayoutInformation(Landroidx/recyclerview/widget/RecyclerView$State;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;
    move-result-object v4
  .line 4636
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v6, v2, v3 }, Landroidx/recyclerview/widget/ViewInfoStore;->getFromOldChangeHolders(J)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v6
    if-eqz v6, :L5
  .line 4637
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v7
    if-nez v7, :L5
  .line 4648
    iget-object v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v7, v6 }, Landroidx/recyclerview/widget/ViewInfoStore;->isDisappearing(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    move-result v8
  .line 4650
    iget-object v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v7, v5 }, Landroidx/recyclerview/widget/ViewInfoStore;->isDisappearing(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
    move-result v9
    if-eqz v8, :L3
    if-ne v6, v5, :L3
  .line 4653
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v2, v5, v4 }, Landroidx/recyclerview/widget/ViewInfoStore;->addToPostLayout(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
    goto :L1
  :L3
  .line 4655
    iget-object v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v7, v6 }, Landroidx/recyclerview/widget/ViewInfoStore;->popFromPreLayout(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;
    move-result-object v7
  .line 4658
    iget-object v10, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v10, v5, v4 }, Landroidx/recyclerview/widget/ViewInfoStore;->addToPostLayout(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
  .line 4659
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v4, v5 }, Landroidx/recyclerview/widget/ViewInfoStore;->popFromPostLayout(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;
    move-result-object v4
    if-nez v7, :L4
  .line 4661
    invoke-direct { p0, v2, v3, v5, v6 }, Landroidx/recyclerview/widget/RecyclerView;->handleMissingPreInfoForChangeError(JLandroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    goto :L1
  :L4
    move-object v3, v7
    move-object v7, v4
    move-object v4, v6
    move-object v6, v3
    move-object v3, p0
  .line 4663
    invoke-direct/range { v3 .. v9 }, Landroidx/recyclerview/widget/RecyclerView;->animateChange(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;ZZ)V
    goto :L6
  :L5
    move-object v3, p0
  .line 4668
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v2, v5, v4 }, Landroidx/recyclerview/widget/ViewInfoStore;->addToPostLayout(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
  :L6
    add-int/lit8 v0, v0, -1
    goto :L0
  :L7
    move-object v3, p0
  .line 4673
    iget-object v0, v3, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoProcessCallback:Landroidx/recyclerview/widget/ViewInfoStore$ProcessCallback;
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/ViewInfoStore;->process(Landroidx/recyclerview/widget/ViewInfoStore$ProcessCallback;)V
    goto :L9
  :L8
    move-object v3, p0
  :L9
  .line 4676
    iget-object v0, v3, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->removeAndRecycleScrapInt(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .line 4677
    iget-object v0, v3, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget v2, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mItemCount:I
    iput v2, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mPreviousLayoutItemCount:I
    const/4 v0, 0
  .line 4678
    iput-boolean v0, v3, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
  .line 4679
    iput-boolean v0, v3, Landroidx/recyclerview/widget/RecyclerView;->mDispatchItemsChangedEvent:Z
  .line 4680
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v0, v2, Landroidx/recyclerview/widget/RecyclerView$State;->mRunSimpleAnimations:Z
  .line 4682
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v0, v2, Landroidx/recyclerview/widget/RecyclerView$State;->mRunPredictiveAnimations:Z
  .line 4683
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iput-boolean v0, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mRequestedSimpleAnimations:Z
  .line 4684
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    if-eqz v2, :L10
  .line 4685
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$Recycler;->mChangedScrap:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->clear()V
  :L10
  .line 4687
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-boolean v2, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mPrefetchMaxObservedInInitialPrefetch:Z
    if-eqz v2, :L11
  .line 4690
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iput v0, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mPrefetchMaxCountObserved:I
  .line 4691
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iput-boolean v0, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mPrefetchMaxObservedInInitialPrefetch:Z
  .line 4692
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->updateViewCacheSize()V
  :L11
  .line 4695
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v2, v4 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onLayoutCompleted(Landroidx/recyclerview/widget/RecyclerView$State;)V
  .line 4696
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onExitLayoutOrScroll()V
  .line 4697
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->stopInterceptRequestLayout(Z)V
  .line 4698
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/ViewInfoStore;->clear()V
  .line 4699
    iget-object v2, v3, Landroidx/recyclerview/widget/RecyclerView;->mMinMaxLayoutPositions:[I
    aget v4, v2, v0
    aget v1, v2, v1
    invoke-direct { p0, v4, v1 }, Landroidx/recyclerview/widget/RecyclerView;->didChildRangeChange(II)Z
    move-result v1
    if-eqz v1, :L12
  .line 4700
    invoke-virtual { p0, v0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchOnScrolled(II)V
  :L12
  .line 4702
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->recoverFocusFromState()V
  .line 4703
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->resetFocusInfo()V
    return-void
.end method

.method private dispatchToOnItemTouchListeners(Landroid/view/MotionEvent;)Z
  .registers 4
  .line 3509
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptingOnItemTouchListener:Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;
    if-nez v0, :L1
  .line 3510
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 3513
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->findInterceptingOnItemTouchListener(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L1
  .line 3515
    invoke-interface { v0, p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;->onTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)V
  .line 3516
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    const/4 v0, 3
    const/4 v1, 1
    if-eq p1, v0, :L2
    if-ne p1, v1, :L3
  :L2
    const/4 p1, 0
  .line 3518
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptingOnItemTouchListener:Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;
  :L3
    return v1
.end method

.method private findInterceptingOnItemTouchListener(Landroid/view/MotionEvent;)Z
  .registers 8
  .line 3538
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 3539
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnItemTouchListeners:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v1, :L2
  .line 3541
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnItemTouchListeners:Ljava/util/ArrayList;
    invoke-virtual { v4, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;
  .line 3542
    invoke-interface { v4, p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;->onInterceptTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z
    move-result v5
    if-eqz v5, :L1
    const/4 v5, 3
    if-eq v0, v5, :L1
  .line 3543
    iput-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptingOnItemTouchListener:Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;
    const/4 p1, 1
    return p1
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
    return v2
.end method

.method private findMinMaxChildLayoutPositions([I)V
  .registers 10
  .line 4770
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-nez v0, :L0
    const/4 v0, -1
  .line 4772
    aput v0, p1, v2
  .line 4773
    aput v0, p1, v1
    return-void
  :L0
    const v3, 2147483647
    const/high16 v4, -32768
    move v5, v2
  :L1
    if-ge v5, v0, :L5
  .line 4779
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v6, v5 }, Landroidx/recyclerview/widget/ChildHelper;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-static { v6 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v6
  .line 4780
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v7
    if-eqz v7, :L2
    goto :L4
  :L2
  .line 4783
    invoke-virtual { v6 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I
    move-result v6
    if-ge v6, v3, :L3
    move v3, v6
  :L3
    if-le v6, v4, :L4
    move v4, v6
  :L4
    add-int/lit8 v5, v5, 1
    goto :L1
  :L5
  .line 4791
    aput v3, p1, v2
  .line 4792
    aput v4, p1, v1
    return-void
.end method

.method static findNestedRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;
  .registers 5
  .line 6399
    instance-of v0, p0, Landroid/view/ViewGroup;
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 6402
    instance-of v0, p0, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v0, :L1
  .line 6403
    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;
    return-object p0
  :L1
  .line 6405
    check-cast p0, Landroid/view/ViewGroup;
  .line 6406
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v2, 0
  :L2
    if-ge v2, v0, :L4
  .line 6408
    invoke-virtual { p0, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 6409
    invoke-static { v3 }, Landroidx/recyclerview/widget/RecyclerView;->findNestedRecyclerView(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView;
    move-result-object v3
    if-eqz v3, :L3
    return-object v3
  :L3
    add-int/lit8 v2, v2, 1
    goto :L2
  :L4
    return-object v1
.end method

.method private findNextViewToFocus()Landroid/view/View;
  .registers 6
  .line 4367
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedItemPosition:I
    const/4 v1, -1
    if-eq v0, v1, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedItemPosition:I
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 4370
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$State;->getItemCount()I
    move-result v1
    move v2, v0
  :L2
    if-ge v2, v1, :L5
  .line 4372
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v3
    if-nez v3, :L3
    goto :L5
  :L3
  .line 4376
    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->hasFocusable()Z
    move-result v4
    if-eqz v4, :L4
  .line 4377
    iget-object v0, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    return-object v0
  :L4
    add-int/lit8 v2, v2, 1
    goto :L2
  :L5
  .line 4380
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L6
    const/4 v1, 0
    if-ltz v0, :L9
  .line 4382
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v2
    if-nez v2, :L7
    return-object v1
  :L7
  .line 4386
    iget-object v1, v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->hasFocusable()Z
    move-result v1
    if-eqz v1, :L8
  .line 4387
    iget-object v0, v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    return-object v0
  :L8
    add-int/lit8 v0, v0, -1
    goto :L6
  :L9
    return-object v1
.end method

.method static getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 5284
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p0
    check-cast p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    iget-object p0, p0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object p0
.end method

.method static getDecoratedBoundsWithMarginsInt(Landroid/view/View;Landroid/graphics/Rect;)V
  .registers 8
  .line 5565
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 5566
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mDecorInsets:Landroid/graphics/Rect;
  .line 5567
    invoke-virtual { p0 }, Landroid/view/View;->getLeft()I
    move-result v2
    iget v3, v1, Landroid/graphics/Rect;->left:I
    sub-int/2addr v2, v3
    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I
    sub-int/2addr v2, v3
  .line 5568
    invoke-virtual { p0 }, Landroid/view/View;->getTop()I
    move-result v3
    iget v4, v1, Landroid/graphics/Rect;->top:I
    sub-int/2addr v3, v4
    iget v4, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I
    sub-int/2addr v3, v4
  .line 5569
    invoke-virtual { p0 }, Landroid/view/View;->getRight()I
    move-result v4
    iget v5, v1, Landroid/graphics/Rect;->right:I
    add-int/2addr v4, v5
    iget v5, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->rightMargin:I
    add-int/2addr v4, v5
  .line 5570
    invoke-virtual { p0 }, Landroid/view/View;->getBottom()I
    move-result p0
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    add-int/2addr p0, v1
    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I
    add-int/2addr p0, v0
  .line 5567
    invoke-virtual { p1, v2, v3, v4, p0 }, Landroid/graphics/Rect;->set(IIII)V
    return-void
.end method

.method private getDeepestFocusedViewWithId(Landroid/view/View;)I
  .registers 5
  .line 4468
    invoke-virtual { p1 }, Landroid/view/View;->getId()I
    move-result v0
  :L0
  .line 4469
    invoke-virtual { p1 }, Landroid/view/View;->isFocused()Z
    move-result v1
    if-nez v1, :L1
    instance-of v1, p1, Landroid/view/ViewGroup;
    if-eqz v1, :L1
    invoke-virtual { p1 }, Landroid/view/View;->hasFocus()Z
    move-result v1
    if-eqz v1, :L1
  .line 4470
    check-cast p1, Landroid/view/ViewGroup;
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getFocusedChild()Landroid/view/View;
    move-result-object p1
  .line 4471
    invoke-virtual { p1 }, Landroid/view/View;->getId()I
    move-result v1
    const/4 v2, -1
    if-eq v1, v2, :L0
  .line 4473
    invoke-virtual { p1 }, Landroid/view/View;->getId()I
    move-result v0
    goto :L0
  :L1
    return v0
.end method

.method private getFullClassName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
  .registers 5
    const/4 v0, 0
  .line 899
    invoke-virtual { p2, v0 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    const/16 v1, 46
    if-ne v0, v1, :L0
  .line 900
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 902
    const-string p1, "."
    invoke-virtual { p2, p1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L1
    return-object p2
  :L1
  .line 905
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    const-class v0, Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Ljava/lang/Class;->getPackage()Ljava/lang/Package;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Package;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
  .registers 2
  .line 14358
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollingChildHelper:Landroidx/core/view/NestedScrollingChildHelper;
    if-nez v0, :L0
  .line 14359
    new-instance v0, Landroidx/core/view/NestedScrollingChildHelper;
    invoke-direct { v0, p0 }, Landroidx/core/view/NestedScrollingChildHelper;-><init>(Landroid/view/View;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollingChildHelper:Landroidx/core/view/NestedScrollingChildHelper;
  :L0
  .line 14361
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollingChildHelper:Landroidx/core/view/NestedScrollingChildHelper;
    return-object v0
.end method

.method private getSplineFlingDistance(I)F
  .registers 10
  .line 5670
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    int-to-float p1, p1
    const v0, 1051931443
    mul-float/2addr p1, v0
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPhysicalCoef:F
    const v1, 1014350479
    mul-float/2addr v0, v1
    div-float/2addr p1, v0
    float-to-double v2, p1
    invoke-static { v2, v3 }, Ljava/lang/Math;->log(D)D
    move-result-wide v2
  .line 5671
    sget p1, Landroidx/recyclerview/widget/RecyclerView;->DECELERATION_RATE:F
    float-to-double v4, p1
    const-wide/high16 v6, 16368
    sub-double/2addr v4, v6
  .line 5672
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPhysicalCoef:F
    mul-float/2addr v0, v1
    float-to-double v0, v0
    float-to-double v6, p1
    div-double/2addr v6, v4
    mul-double/2addr v6, v2
  .line 5673
    invoke-static { v6, v7 }, Ljava/lang/Math;->exp(D)D
    move-result-wide v2
    mul-double/2addr v0, v2
    double-to-float p1, v0
    return p1
.end method

.method private handleMissingPreInfoForChangeError(JLandroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 10
  .line 4724
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L4
  .line 4726
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/ChildHelper;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 4727
    invoke-static { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v2
    if-ne v2, p3, :L1
    goto :L3
  :L1
  .line 4731
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChangedHolderKey(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)J
    move-result-wide v3
    cmp-long v3, v3, p1
    if-nez v3, :L3
  .line 4733
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    const-string p2, " \n View Holder 2:"
    if-eqz p1, :L2
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result p1
    if-eqz p1, :L2
  .line 4734
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance p4, Ljava/lang/StringBuilder;
    const-string v0, "Two different ViewHolders have the same stable ID. Stable IDs in your adapter MUST BE unique and SHOULD NOT change.\n ViewHolder 1:"
    invoke-direct { p4, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p4
    invoke-virtual { p4, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 4737
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 4739
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance p4, Ljava/lang/StringBuilder;
    const-string v0, "Two different ViewHolders have the same change ID. This might happen due to inconsistent Adapter update events or if the LayoutManager lays out the same View multiple times.\n ViewHolder 1:"
    invoke-direct { p4, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p4
    invoke-virtual { p4, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 4743
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
    add-int/lit8 v1, v1, 1
    goto :L0
  :L4
  .line 4748
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p2, "Problem while matching changed view holders with the newones. The pre-layout information for the change holder "
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, " cannot be found but it is necessary for "
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 4750
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 4748
    const-string p2, "RecyclerView"
    invoke-static { p2, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method private hasUpdatedView()Z
  .registers 6
  .line 2074
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L3
  .line 2076
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/ChildHelper;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-static { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v3
    if-eqz v3, :L2
  .line 2077
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v4
    if-eqz v4, :L1
    goto :L2
  :L1
  .line 2080
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isUpdated()Z
    move-result v3
    if-eqz v3, :L2
    const/4 v0, 1
    return v0
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
    return v1
.end method

.method private initAutofill()V
  .registers 2
  .line 809
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getImportantForAutofill(Landroid/view/View;)I
    move-result v0
    if-nez v0, :L0
    const/16 v0, 8
  .line 810
    invoke-static { p0, v0 }, Landroidx/core/view/ViewCompat;->setImportantForAutofill(Landroid/view/View;I)V
  :L0
    return-void
.end method

.method private initChildrenHelper()V
  .registers 3
  .line 909
    new-instance v0, Landroidx/recyclerview/widget/ChildHelper;
    new-instance v1, Landroidx/recyclerview/widget/RecyclerView$5;
    invoke-direct { v1, p0 }, Landroidx/recyclerview/widget/RecyclerView$5;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/ChildHelper;-><init>(Landroidx/recyclerview/widget/ChildHelper$Callback;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    return-void
.end method

.method private isPreferredNextFocus(Landroid/view/View;Landroid/view/View;I)Z
  .registers 9
    const/4 v0, 0
    if-eqz p2, :L30
    if-eq p2, p0, :L30
    if-ne p2, p1, :L0
    goto/16 :L30
  :L0
  .line 3221
    invoke-virtual { p0, p2 }, Landroidx/recyclerview/widget/RecyclerView;->findContainingItemView(Landroid/view/View;)Landroid/view/View;
    move-result-object v1
    if-nez v1, :L1
    return v0
  :L1
    const/4 v1, 1
    if-nez p1, :L2
    return v1
  :L2
  .line 3228
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->findContainingItemView(Landroid/view/View;)Landroid/view/View;
    move-result-object v2
    if-nez v2, :L3
    return v1
  :L3
  .line 3232
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v3
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v4
    invoke-virtual { v2, v0, v0, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 3233
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    invoke-virtual { p2 }, Landroid/view/View;->getWidth()I
    move-result v3
    invoke-virtual { p2 }, Landroid/view/View;->getHeight()I
    move-result v4
    invoke-virtual { v2, v0, v0, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 3234
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 3235
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    invoke-virtual { p0, p2, p1 }, Landroidx/recyclerview/widget/RecyclerView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 3236
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getLayoutDirection()I
    move-result p1
    const/4 p2, -1
    if-ne p1, v1, :L4
    move p1, p2
    goto :L5
  :L4
    move p1, v1
  :L5
  .line 3238
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->left:I
    if-lt v2, v3, :L6
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->left:I
    if-gt v2, v3, :L7
  :L6
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->right:I
    if-ge v2, v3, :L7
    move v2, v1
    goto :L10
  :L7
  .line 3242
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->right:I
    if-gt v2, v3, :L8
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->right:I
    if-lt v2, v3, :L9
  :L8
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->left:I
    if-le v2, v3, :L9
    move v2, p2
    goto :L10
  :L9
    move v2, v0
  :L10
  .line 3248
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->top:I
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->top:I
    if-lt v3, v4, :L11
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->top:I
    if-gt v3, v4, :L12
  :L11
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->bottom:I
    if-ge v3, v4, :L12
    move p2, v1
    goto :L15
  :L12
  .line 3252
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->bottom:I
    if-gt v3, v4, :L13
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->top:I
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->bottom:I
    if-lt v3, v4, :L14
  :L13
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->top:I
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect2:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->top:I
    if-le v3, v4, :L14
    goto :L15
  :L14
    move p2, v0
  :L15
    if-eq p3, v1, :L27
    const/4 v3, 2
    if-eq p3, v3, :L24
    const/16 p1, 17
    if-eq p3, p1, :L22
    const/16 p1, 33
    if-eq p3, p1, :L20
    const/16 p1, 66
    if-eq p3, p1, :L18
    const/16 p1, 130
    if-ne p3, p1, :L17
    if-lez p2, :L16
    return v1
  :L16
    return v0
  :L17
  .line 3271
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "Invalid direction: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L18
    if-lez v2, :L19
    return v1
  :L19
    return v0
  :L20
    if-gez p2, :L21
    return v1
  :L21
    return v0
  :L22
    if-gez v2, :L23
    return v1
  :L23
    return v0
  :L24
    if-gtz p2, :L26
    if-nez p2, :L25
    mul-int/2addr v2, p1
    if-lez v2, :L25
    goto :L26
  :L25
    return v0
  :L26
    return v1
  :L27
    if-ltz p2, :L29
    if-nez p2, :L28
    mul-int/2addr v2, p1
    if-gez v2, :L28
    goto :L29
  :L28
    return v0
  :L29
    return v1
  :L30
    return v0
.end method

.method private nestedScrollByInternal(IILandroid/view/MotionEvent;I)V
  .registers 16
  .line 1938
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v0, :L0
  .line 1939
    const-string p1, "RecyclerView"
    const-string p2, "Cannot scroll without a LayoutManager set. Call setLayoutManager with a non-null argument."
    invoke-static { p1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 1943
    iget-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-eqz v1, :L1
    return-void
  :L1
  .line 1946
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    const/4 v2, 0
    aput v2, v1, v2
    const/4 v3, 1
  .line 1947
    aput v2, v1, v3
  .line 1948
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
  .line 1949
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v1
    if-eqz v1, :L2
    or-int/lit8 v4, v0, 2
    goto :L3
  :L2
    move v4, v0
  :L3
    const/high16 v5, 16384
    if-nez p3, :L4
  .line 1960
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v6
    int-to-float v6, v6
    div-float/2addr v6, v5
    goto :L5
  :L4
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getY()F
    move-result v6
  :L5
    if-nez p3, :L6
  .line 1961
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v7
    int-to-float v7, v7
    div-float/2addr v7, v5
    goto :L7
  :L6
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getX()F
    move-result v7
  :L7
  .line 1962
    invoke-direct { p0, p1, v6 }, Landroidx/recyclerview/widget/RecyclerView;->releaseHorizontalGlow(IF)I
    move-result v5
    sub-int/2addr p1, v5
  .line 1963
    invoke-direct { p0, p2, v7 }, Landroidx/recyclerview/widget/RecyclerView;->releaseVerticalGlow(IF)I
    move-result v5
    sub-int/2addr p2, v5
  .line 1964
    invoke-virtual { p0, v4, p4 }, Landroidx/recyclerview/widget/RecyclerView;->startNestedScroll(II)Z
    if-eqz v0, :L8
    move v6, p1
    goto :L9
  :L8
    move v6, v2
  :L9
    if-eqz v1, :L10
    move v7, p2
    goto :L11
  :L10
    move v7, v2
  :L11
  .line 1967
    iget-object v8, p0, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    iget-object v9, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollOffset:[I
    move-object v5, p0
    move v10, p4
  .line 1965
    invoke-virtual/range { v5 .. v10 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchNestedPreScroll(II[I[II)Z
    move-result p4
    if-eqz p4, :L12
  .line 1970
    iget-object p4, v5, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aget v4, p4, v2
    sub-int/2addr p1, v4
  .line 1971
    aget p4, p4, v3
    sub-int/2addr p2, p4
  :L12
    if-eqz v0, :L13
    move p4, p1
    goto :L14
  :L13
    move p4, v2
  :L14
    if-eqz v1, :L15
    move v2, p2
  :L15
  .line 1974
    invoke-virtual { p0, p4, v2, p3, v10 }, Landroidx/recyclerview/widget/RecyclerView;->scrollByInternal(IILandroid/view/MotionEvent;I)Z
  .line 1978
    iget-object p3, v5, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
    if-eqz p3, :L17
    if-nez p1, :L16
    if-eqz p2, :L17
  :L16
  .line 1979
    invoke-virtual { p3, p0, p1, p2 }, Landroidx/recyclerview/widget/GapWorker;->postFromTraversal(Landroidx/recyclerview/widget/RecyclerView;II)V
  :L17
  .line 1981
    invoke-virtual { p0, v10 }, Landroidx/recyclerview/widget/RecyclerView;->stopNestedScroll(I)V
    return-void
.end method

.method private onPointerUp(Landroid/view/MotionEvent;)V
  .registers 5
  .line 3887
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v0
  .line 3888
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iget v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
    if-ne v1, v2, :L2
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 3891
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
  .line 3892
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v1
    const/high16 v2, 16128
    add-float/2addr v1, v2
    float-to-int v1, v1
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchX:I
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchX:I
  .line 3893
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result p1
    add-float/2addr p1, v2
    float-to-int p1, p1
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchY:I
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchY:I
  :L2
    return-void
.end method

.method private predictiveItemAnimationsEnabled()Z
  .registers 2
  .line 4215
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->supportsPredictiveItemAnimations()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method private processAdapterUpdatesAndSetAnimationFlags()V
  .registers 6
  .line 4225
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
    if-eqz v0, :L0
  .line 4228
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AdapterHelper;->reset()V
  .line 4229
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mDispatchItemsChangedEvent:Z
    if-eqz v0, :L0
  .line 4230
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onItemsChanged(Landroidx/recyclerview/widget/RecyclerView;)V
  :L0
  .line 4236
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->predictiveItemAnimationsEnabled()Z
    move-result v0
    if-eqz v0, :L1
  .line 4237
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AdapterHelper;->preProcess()V
    goto :L2
  :L1
  .line 4239
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AdapterHelper;->consumeUpdatesInOnePass()V
  :L2
  .line 4241
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemsAddedOrRemoved:Z
    const/4 v1, 0
    const/4 v2, 1
    if-nez v0, :L4
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemsChanged:Z
    if-eqz v0, :L3
    goto :L4
  :L3
    move v0, v1
    goto :L5
  :L4
    move v0, v2
  :L5
  .line 4242
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mFirstLayoutComplete:Z
    if-eqz v4, :L8
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz v4, :L8
    iget-boolean v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
    if-nez v4, :L6
    if-nez v0, :L6
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-boolean v4, v4, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mRequestedSimpleAnimations:Z
    if-eqz v4, :L8
  :L6
    iget-boolean v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
    if-eqz v4, :L7
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .line 4248
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v4
    if-eqz v4, :L8
  :L7
    move v4, v2
    goto :L9
  :L8
    move v4, v1
  :L9
    iput-boolean v4, v3, Landroidx/recyclerview/widget/RecyclerView$State;->mRunSimpleAnimations:Z
  .line 4249
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v4, v3, Landroidx/recyclerview/widget/RecyclerView$State;->mRunSimpleAnimations:Z
    if-eqz v4, :L10
    if-eqz v0, :L10
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
    if-nez v0, :L10
  .line 4252
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->predictiveItemAnimationsEnabled()Z
    move-result v0
    if-eqz v0, :L10
    move v1, v2
  :L10
    iput-boolean v1, v3, Landroidx/recyclerview/widget/RecyclerView$State;->mRunPredictiveAnimations:Z
    return-void
.end method

.method private pullGlows(FFFF)V
  .registers 11
    const/4 v0, 0
    cmpg-float v1, p2, v0
    const/high16 v2, 16256
    const/4 v3, 1
    if-gez v1, :L1
  .line 2913
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->ensureLeftGlow()V
  .line 2914
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    neg-float v4, p2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v5
    int-to-float v5, v5
    div-float/2addr v4, v5
  .line 2915
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v5
    int-to-float v5, v5
    div-float/2addr p3, v5
    sub-float p3, v2, p3
  .line 2914
    invoke-static { v1, v4, p3 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
  :L0
    move p3, v3
    goto :L3
  :L1
    cmpl-float v1, p2, v0
    if-lez v1, :L2
  .line 2918
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->ensureRightGlow()V
  .line 2919
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v4
    int-to-float v4, v4
    div-float v4, p2, v4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v5
    int-to-float v5, v5
    div-float/2addr p3, v5
    invoke-static { v1, v4, p3 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    goto :L0
  :L2
    const/4 p3, 0
  :L3
    cmpg-float v1, p4, v0
    if-gez v1, :L4
  .line 2924
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->ensureTopGlow()V
  .line 2925
    iget-object p3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    neg-float v1, p4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v1, v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr p1, v2
    invoke-static { p3, v1, p1 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    goto :L6
  :L4
    cmpl-float v1, p4, v0
    if-lez v1, :L5
  .line 2928
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->ensureBottomGlow()V
  .line 2929
    iget-object p3, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v1
    int-to-float v1, v1
    div-float v1, p4, v1
  .line 2930
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v4
    int-to-float v4, v4
    div-float/2addr p1, v4
    sub-float/2addr v2, p1
  .line 2929
    invoke-static { p3, v1, v2 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    goto :L6
  :L5
    move v3, p3
  :L6
    if-nez v3, :L8
    cmpl-float p1, p2, v0
    if-nez p1, :L8
    cmpl-float p1, p4, v0
    if-eqz p1, :L7
    goto :L8
  :L7
    return-void
  :L8
  .line 2935
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
    return-void
.end method

.method private recoverFocusFromState()V
  .registers 7
  .line 4394
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPreserveFocusAfterLayout:Z
    if-eqz v0, :L10
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v0, :L10
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->hasFocus()Z
    move-result v0
    if-eqz v0, :L10
  .line 4395
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getDescendantFocusability()I
    move-result v0
    const/high16 v1, 6
    if-eq v0, v1, :L10
  .line 4396
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getDescendantFocusability()I
    move-result v0
    const/high16 v1, 2
    if-ne v0, v1, :L0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isFocused()Z
    move-result v0
    if-eqz v0, :L0
    goto/16 :L10
  :L0
  .line 4404
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isFocused()Z
    move-result v0
    if-nez v0, :L3
  .line 4405
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getFocusedChild()Landroid/view/View;
    move-result-object v0
  .line 4406
    sget-boolean v1, Landroidx/recyclerview/widget/RecyclerView;->IGNORE_DETACHED_FOCUSED_CHILD:Z
    if-eqz v1, :L2
  .line 4407
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    if-eqz v1, :L1
    invoke-virtual { v0 }, Landroid/view/View;->hasFocus()Z
    move-result v1
    if-nez v1, :L2
  :L1
  .line 4419
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    if-nez v0, :L3
  .line 4422
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestFocus()Z
    return-void
  :L2
  .line 4425
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v1, v0 }, Landroidx/recyclerview/widget/ChildHelper;->isHidden(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L3
    goto :L10
  :L3
  .line 4435
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-wide v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedItemId:J
    const-wide/16 v2, -1
    cmp-long v0, v0, v2
    const/4 v1, 0
    if-eqz v0, :L4
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v0
    if-eqz v0, :L4
  .line 4436
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-wide v4, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedItemId:J
    invoke-virtual { p0, v4, v5 }, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForItemId(J)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v0
    goto :L5
  :L4
    move-object v0, v1
  :L5
    if-eqz v0, :L7
  .line 4439
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    iget-object v5, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v4, v5 }, Landroidx/recyclerview/widget/ChildHelper;->isHidden(Landroid/view/View;)Z
    move-result v4
    if-nez v4, :L7
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
  .line 4440
    invoke-virtual { v4 }, Landroid/view/View;->hasFocusable()Z
    move-result v4
    if-nez v4, :L6
    goto :L7
  :L6
  .line 4453
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    goto :L8
  :L7
  .line 4441
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    if-lez v0, :L8
  .line 4448
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->findNextViewToFocus()Landroid/view/View;
    move-result-object v1
  :L8
    if-eqz v1, :L10
  .line 4457
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedSubChildId:I
    int-to-long v4, v0
    cmp-long v0, v4, v2
    if-eqz v0, :L9
  .line 4458
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedSubChildId:I
    invoke-virtual { v1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L9
  .line 4459
    invoke-virtual { v0 }, Landroid/view/View;->isFocusable()Z
    move-result v2
    if-eqz v2, :L9
    move-object v1, v0
  :L9
  .line 4463
    invoke-virtual { v1 }, Landroid/view/View;->requestFocus()Z
  :L10
    return-void
.end method

.method private releaseGlows()V
  .registers 3
  .line 2941
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L0
  .line 2942
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->onRelease()V
  .line 2943
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 2945
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    if-eqz v1, :L2
  .line 2946
    invoke-virtual { v1 }, Landroid/widget/EdgeEffect;->onRelease()V
  .line 2947
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v1 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v1
    or-int/2addr v0, v1
  :L2
  .line 2949
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    if-eqz v1, :L3
  .line 2950
    invoke-virtual { v1 }, Landroid/widget/EdgeEffect;->onRelease()V
  .line 2951
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v1 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v1
    or-int/2addr v0, v1
  :L3
  .line 2953
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    if-eqz v1, :L4
  .line 2954
    invoke-virtual { v1 }, Landroid/widget/EdgeEffect;->onRelease()V
  .line 2955
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v1 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v1
    or-int/2addr v0, v1
  :L4
    if-eqz v0, :L5
  .line 2958
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
  :L5
    return-void
.end method

.method private releaseHorizontalGlow(IF)I
  .registers 6
  .line 2160
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr p2, v0
    int-to-float p1, p1
  .line 2161
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr p1, v0
  .line 2162
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    const/4 v1, 0
    if-eqz v0, :L3
    invoke-static { v0 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v0
    cmpl-float v0, v0, v1
    if-eqz v0, :L3
    const/4 v0, -1
  .line 2163
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->canScrollHorizontally(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 2164
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->onRelease()V
    goto :L2
  :L0
  .line 2166
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    neg-float p1, p1
    const/high16 v2, 16256
    sub-float/2addr v2, p2
    invoke-static { v0, p1, v2 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    move-result p1
    neg-float p1, p1
  .line 2168
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    invoke-static { p2 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result p2
    cmpl-float p2, p2, v1
    if-nez p2, :L1
  .line 2169
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p2 }, Landroid/widget/EdgeEffect;->onRelease()V
  :L1
    move v1, p1
  :L2
  .line 2172
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
    goto :L7
  :L3
  .line 2173
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L7
    invoke-static { v0 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v0
    cmpl-float v0, v0, v1
    if-eqz v0, :L7
    const/4 v0, 1
  .line 2174
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->canScrollHorizontally(I)Z
    move-result v0
    if-eqz v0, :L4
  .line 2175
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->onRelease()V
    goto :L6
  :L4
  .line 2177
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-static { v0, p1, p2 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    move-result p1
  .line 2178
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-static { p2 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result p2
    cmpl-float p2, p2, v1
    if-nez p2, :L5
  .line 2179
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p2 }, Landroid/widget/EdgeEffect;->onRelease()V
  :L5
    move v1, p1
  :L6
  .line 2182
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
  :L7
  .line 2184
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result p1
    int-to-float p1, p1
    mul-float/2addr v1, p1
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    return p1
.end method

.method private releaseVerticalGlow(IF)I
  .registers 6
  .line 2200
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr p2, v0
    int-to-float p1, p1
  .line 2201
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr p1, v0
  .line 2202
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    const/4 v1, 0
    if-eqz v0, :L3
    invoke-static { v0 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v0
    cmpl-float v0, v0, v1
    if-eqz v0, :L3
    const/4 v0, -1
  .line 2203
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->canScrollVertically(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 2204
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->onRelease()V
    goto :L2
  :L0
  .line 2206
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    neg-float p1, p1
    invoke-static { v0, p1, p2 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    move-result p1
    neg-float p1, p1
  .line 2207
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    invoke-static { p2 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result p2
    cmpl-float p2, p2, v1
    if-nez p2, :L1
  .line 2208
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p2 }, Landroid/widget/EdgeEffect;->onRelease()V
  :L1
    move v1, p1
  :L2
  .line 2211
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
    goto :L7
  :L3
  .line 2212
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L7
    invoke-static { v0 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v0
    cmpl-float v0, v0, v1
    if-eqz v0, :L7
    const/4 v0, 1
  .line 2213
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->canScrollVertically(I)Z
    move-result v0
    if-eqz v0, :L4
  .line 2214
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->onRelease()V
    goto :L6
  :L4
  .line 2216
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    const/high16 v2, 16256
    sub-float/2addr v2, p2
    invoke-static { v0, p1, v2 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    move-result p1
  .line 2218
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-static { p2 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result p2
    cmpl-float p2, p2, v1
    if-nez p2, :L5
  .line 2219
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p2 }, Landroid/widget/EdgeEffect;->onRelease()V
  :L5
    move v1, p1
  :L6
  .line 2222
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
  :L7
  .line 2224
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result p1
    int-to-float p1, p1
    mul-float/2addr v1, p1
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    return p1
.end method

.method private requestChildOnScreen(Landroid/view/View;Landroid/view/View;)V
  .registers 14
    if-eqz p2, :L0
    move-object v0, p2
    goto :L1
  :L0
    move-object v0, p1
  :L1
  .line 3294
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v3
    const/4 v4, 0
    invoke-virtual { v1, v4, v4, v2, v3 }, Landroid/graphics/Rect;->set(IIII)V
  .line 3299
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 3300
    instance-of v1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    if-eqz v1, :L2
  .line 3302
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 3303
    iget-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
    if-nez v1, :L2
  .line 3304
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mDecorInsets:Landroid/graphics/Rect;
  .line 3305
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v1, Landroid/graphics/Rect;->left:I
    iget v3, v0, Landroid/graphics/Rect;->left:I
    sub-int/2addr v2, v3
    iput v2, v1, Landroid/graphics/Rect;->left:I
  .line 3306
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v1, Landroid/graphics/Rect;->right:I
    iget v3, v0, Landroid/graphics/Rect;->right:I
    add-int/2addr v2, v3
    iput v2, v1, Landroid/graphics/Rect;->right:I
  .line 3307
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v1, Landroid/graphics/Rect;->top:I
    iget v3, v0, Landroid/graphics/Rect;->top:I
    sub-int/2addr v2, v3
    iput v2, v1, Landroid/graphics/Rect;->top:I
  .line 3308
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v2, v1, Landroid/graphics/Rect;->bottom:I
    iget v0, v0, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v2, v0
    iput v2, v1, Landroid/graphics/Rect;->bottom:I
  :L2
    if-eqz p2, :L3
  .line 3313
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p2, v0 }, Landroidx/recyclerview/widget/RecyclerView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  .line 3314
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->offsetRectIntoDescendantCoords(Landroid/view/View;Landroid/graphics/Rect;)V
  :L3
  .line 3316
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v8, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mFirstLayoutComplete:Z
    const/4 v1, 1
    xor-int/lit8 v9, v0, 1
    if-nez p2, :L4
    move v10, v1
    goto :L5
  :L4
    move v10, v4
  :L5
    move-object v6, p0
    move-object v7, p1
    invoke-virtual/range { v5 .. v10 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->requestChildRectangleOnScreen(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/graphics/Rect;ZZ)Z
    return-void
.end method

.method private resetFocusInfo()V
  .registers 4
  .line 4351
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const-wide/16 v1, -1
    iput-wide v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedItemId:J
  .line 4352
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v1, -1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedItemPosition:I
  .line 4353
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedSubChildId:I
    return-void
.end method

.method private resetScroll()V
  .registers 2
  .line 3874
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L0
  .line 3875
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->clear()V
  :L0
    const/4 v0, 0
  .line 3877
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->stopNestedScroll(I)V
  .line 3878
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->releaseGlows()V
    return-void
.end method

.method private saveFocusInfo()V
  .registers 5
  .line 4331
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPreserveFocusAfterLayout:Z
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->hasFocus()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v0, :L0
  .line 4332
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getFocusedChild()Landroid/view/View;
    move-result-object v0
    goto :L1
  :L0
    move-object v0, v1
  :L1
    if-nez v0, :L2
    goto :L3
  :L2
  .line 4335
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->findContainingViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v1
  :L3
    if-nez v1, :L4
  .line 4337
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->resetFocusInfo()V
    return-void
  :L4
  .line 4339
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v2
    if-eqz v2, :L5
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemId()J
    move-result-wide v2
    goto :L6
  :L5
    const-wide/16 v2, -1
  :L6
    iput-wide v2, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedItemId:J
  .line 4343
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
    if-eqz v2, :L7
    const/4 v2, -1
    goto :L9
  :L7
  .line 4344
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v2
    if-eqz v2, :L8
    iget v2, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mOldPosition:I
    goto :L9
  :L8
  .line 4345
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAbsoluteAdapterPosition()I
    move-result v2
  :L9
    iput v2, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedItemPosition:I
  .line 4346
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-direct { p0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->getDeepestFocusedViewWithId(Landroid/view/View;)I
    move-result v1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mFocusedSubChildId:I
    return-void
.end method

.method private setAdapterInternal(Landroidx/recyclerview/widget/RecyclerView$Adapter;ZZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
      "*>;ZZ)V"
    }
  .end annotation
  .registers 6
  .line 1262
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v0, :L0
  .line 1263
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mObserver:Landroidx/recyclerview/widget/RecyclerView$RecyclerViewDataObserver;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->unregisterAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
  .line 1264
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onDetachedFromRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  :L0
    if-eqz p2, :L1
    if-eqz p3, :L2
  :L1
  .line 1267
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->removeAndRecycleViews()V
  :L2
  .line 1269
    iget-object p3, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { p3 }, Landroidx/recyclerview/widget/AdapterHelper;->reset()V
  .line 1270
    iget-object p3, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .line 1271
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz p1, :L3
  .line 1273
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mObserver:Landroidx/recyclerview/widget/RecyclerView$RecyclerViewDataObserver;
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V
  .line 1274
    invoke-virtual { p1, p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  :L3
  .line 1276
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz p1, :L4
  .line 1277
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { p1, p3, v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onAdapterChanged(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  :L4
  .line 1279
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { p1, p3, v0, p2 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->onAdapterChanged(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V
  .line 1280
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 p2, 1
    iput-boolean p2, p1, Landroidx/recyclerview/widget/RecyclerView$State;->mStructureChanged:Z
    return-void
.end method

.method private shouldAbsorb(Landroid/widget/EdgeEffect;II)Z
  .registers 5
    const/4 v0, 1
    if-lez p2, :L0
    return v0
  :L0
  .line 2800
    invoke-static { p1 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result p1
    int-to-float p3, p3
    mul-float/2addr p1, p3
    neg-int p2, p2
  .line 2803
    invoke-direct { p0, p2 }, Landroidx/recyclerview/widget/RecyclerView;->getSplineFlingDistance(I)F
    move-result p2
    cmpg-float p1, p2, p1
    if-gez p1, :L1
    return v0
  :L1
    const/4 p1, 0
    return p1
.end method

.method private stopGlowAnimations(Landroid/view/MotionEvent;)Z
  .registers 9
  .line 3675
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    const/high16 v1, 16256
    const/4 v2, -1
    const/4 v3, 1
    const/4 v4, 0
    if-eqz v0, :L0
    invoke-static { v0 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v0
    cmpl-float v0, v0, v4
    if-eqz v0, :L0
  .line 3676
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->canScrollHorizontally(I)Z
    move-result v0
    if-nez v0, :L0
  .line 3677
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v5
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v6
    int-to-float v6, v6
    div-float/2addr v5, v6
    sub-float v5, v1, v5
    invoke-static { v0, v4, v5 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    move v0, v3
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 3680
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    if-eqz v5, :L2
    invoke-static { v5 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v5
    cmpl-float v5, v5, v4
    if-eqz v5, :L2
  .line 3681
    invoke-virtual { p0, v3 }, Landroidx/recyclerview/widget/RecyclerView;->canScrollHorizontally(I)Z
    move-result v5
    if-nez v5, :L2
  .line 3682
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v5
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v6
    int-to-float v6, v6
    div-float/2addr v5, v6
    invoke-static { v0, v4, v5 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    move v0, v3
  :L2
  .line 3685
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    if-eqz v5, :L3
    invoke-static { v5 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v5
    cmpl-float v5, v5, v4
    if-eqz v5, :L3
  .line 3686
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->canScrollVertically(I)Z
    move-result v2
    if-nez v2, :L3
  .line 3687
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v5
    int-to-float v5, v5
    div-float/2addr v2, v5
    invoke-static { v0, v4, v2 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    move v0, v3
  :L3
  .line 3690
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    if-eqz v2, :L4
    invoke-static { v2 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v2
    cmpl-float v2, v2, v4
    if-eqz v2, :L4
  .line 3691
    invoke-virtual { p0, v3 }, Landroidx/recyclerview/widget/RecyclerView;->canScrollVertically(I)Z
    move-result v2
    if-nez v2, :L4
  .line 3692
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result p1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v2
    int-to-float v2, v2
    div-float/2addr p1, v2
    sub-float/2addr v1, p1
    invoke-static { v0, v4, v1 }, Landroidx/core/widget/EdgeEffectCompat;->onPullDistance(Landroid/widget/EdgeEffect;FF)F
    return v3
  :L4
    return v0
.end method

.method private stopScrollersInternal()V
  .registers 2
  .line 2882
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewFlinger:Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->stop()V
  .line 2883
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L0
  .line 2884
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->stopSmoothScroller()V
  :L0
    return-void
.end method

.method absorbGlows(II)V
  .registers 5
    if-gez p1, :L0
  .line 2987
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->ensureLeftGlow()V
  .line 2988
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    if-eqz v0, :L1
  .line 2989
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    neg-int v1, p1
    invoke-virtual { v0, v1 }, Landroid/widget/EdgeEffect;->onAbsorb(I)V
    goto :L1
  :L0
    if-lez p1, :L1
  .line 2992
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->ensureRightGlow()V
  .line 2993
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    if-eqz v0, :L1
  .line 2994
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v0, p1 }, Landroid/widget/EdgeEffect;->onAbsorb(I)V
  :L1
    if-gez p2, :L2
  .line 2999
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->ensureTopGlow()V
  .line 3000
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    if-eqz v0, :L3
  .line 3001
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    neg-int v1, p2
    invoke-virtual { v0, v1 }, Landroid/widget/EdgeEffect;->onAbsorb(I)V
    goto :L3
  :L2
    if-lez p2, :L3
  .line 3004
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->ensureBottomGlow()V
  .line 3005
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    if-eqz v0, :L3
  .line 3006
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v0, p2 }, Landroid/widget/EdgeEffect;->onAbsorb(I)V
  :L3
    if-nez p1, :L5
    if-eqz p2, :L4
    goto :L5
  :L4
    return-void
  :L5
  .line 3011
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
    return-void
.end method

.method public addFocusables(Ljava/util/ArrayList;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Landroid/view/View;",
      ">;II)V"
    }
  .end annotation
  .registers 5
  .line 3327
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L1
    invoke-virtual { v0, p0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onAddFocusables(Landroidx/recyclerview/widget/RecyclerView;Ljava/util/ArrayList;II)Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 3328
    invoke-super { p0, p1, p2, p3 }, Landroid/view/ViewGroup;->addFocusables(Ljava/util/ArrayList;II)V
    return-void
.end method

.method public addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
  .registers 3
    const/4 v0, -1
  .line 1696
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;I)V
    return-void
.end method

.method public addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;I)V
  .registers 5
  .line 1667
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L0
  .line 1668
    const-string v1, "Cannot add item decoration during a scroll  or layout"
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  :L0
  .line 1671
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 0
  .line 1672
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setWillNotDraw(Z)V
  :L1
    if-gez p2, :L2
  .line 1675
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { p2, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L3
  :L2
  .line 1677
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v0, p2, p1 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
  :L3
  .line 1679
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->markItemDecorInsetsDirty()V
  .line 1680
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method public addOnChildAttachStateChangeListener(Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;)V
  .registers 3
  .line 1366
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnChildAttachStateListeners:Ljava/util/List;
    if-nez v0, :L0
  .line 1367
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnChildAttachStateListeners:Ljava/util/List;
  :L0
  .line 1369
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnChildAttachStateListeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public addOnItemTouchListener(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V
  .registers 3
  .line 3469
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnItemTouchListeners:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V
  .registers 3
  .line 1804
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListeners:Ljava/util/List;
    if-nez v0, :L0
  .line 1805
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListeners:Ljava/util/List;
  :L0
  .line 1807
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public addRecyclerListener(Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;)V
  .registers 4
    if-eqz p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 1322
    const-string v1, "'listener' arg cannot be null."
    invoke-static { v0, v1 }, Landroidx/core/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V
  .line 1324
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecyclerListeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method animateAppearance(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
  .registers 5
    const/4 v0, 0
  .line 4832
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setIsRecyclable(Z)V
  .line 4833
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    invoke-virtual { v0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->animateAppearance(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z
    move-result p1
    if-eqz p1, :L0
  .line 4834
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->postAnimationRunner()V
  :L0
    return-void
.end method

.method animateDisappearance(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
  .registers 5
  .line 4840
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->addAnimatingView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    const/4 v0, 0
  .line 4841
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setIsRecyclable(Z)V
  .line 4842
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    invoke-virtual { v0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->animateDisappearance(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)Z
    move-result p1
    if-eqz p1, :L0
  .line 4843
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->postAnimationRunner()V
  :L0
    return-void
.end method

.method assertInLayoutOrScroll(Ljava/lang/String;)V
  .registers 4
  .line 3420
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isComputingLayout()Z
    move-result v0
    if-nez v0, :L1
    if-nez p1, :L0
  .line 3422
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Cannot call this method unless RecyclerView is computing a layout or scrolling"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 3423
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L0
  .line 3425
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    return-void
.end method

.method assertNotInLayoutOrScroll(Ljava/lang/String;)V
  .registers 4
  .line 3438
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isComputingLayout()Z
    move-result v0
    if-eqz v0, :L1
    if-nez p1, :L0
  .line 3440
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Cannot call this method while RecyclerView is computing a layout or scrolling"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 3441
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L0
  .line 3443
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 3445
    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mDispatchScrollCounter:I
    if-lez p1, :L2
  .line 3446
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, ""
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 3451
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
  .line 3446
    const-string v0, "RecyclerView"
    const-string v1, "Cannot call this method in a scroll callback. Scroll callbacks mightbe run during a measure & layout pass where you cannot change theRecyclerView data. Any method call that might change the structureof the RecyclerView or the adapter contents should be postponed tothe next frame."
    invoke-static { v0, v1, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L2
    return-void
.end method

.method canReuseUpdatedViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)Z
  .registers 4
  .line 5143
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz v0, :L1
  .line 5144
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getUnmodifiedPayloads()Ljava/util/List;
    move-result-object v1
  .line 5143
    invoke-virtual { v0, p1, v1 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->canReuseUpdatedViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Ljava/util/List;)Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    return p1
  :L1
    const/4 p1, 1
    return p1
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
  .registers 3
  .line 4969
    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->checkLayoutParams(Landroidx/recyclerview/widget/RecyclerView$LayoutParams;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method clearOldPositions()V
  .registers 5
  .line 5023
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
  .line 5025
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-static { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v2
  .line 5026
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v3
    if-nez v3, :L1
  .line 5027
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearOldPosition()V
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 5030
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->clearOldPositions()V
    return-void
.end method

.method public clearOnChildAttachStateChangeListeners()V
  .registers 2
  .line 1390
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnChildAttachStateListeners:Ljava/util/List;
    if-eqz v0, :L0
  .line 1391
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  :L0
    return-void
.end method

.method public clearOnScrollListeners()V
  .registers 2
  .line 1825
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListeners:Ljava/util/List;
    if-eqz v0, :L0
  .line 1826
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  :L0
    return-void
.end method

.method public computeHorizontalScrollExtent()I
  .registers 3
  .line 2272
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 2275
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->computeHorizontalScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result v0
    return v0
  :L1
    return v1
.end method

.method public computeHorizontalScrollOffset()I
  .registers 3
  .line 2247
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 2250
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->computeHorizontalScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result v0
    return v0
  :L1
    return v1
.end method

.method public computeHorizontalScrollRange()I
  .registers 3
  .line 2295
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 2298
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->computeHorizontalScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result v0
    return v0
  :L1
    return v1
.end method

.method public computeVerticalScrollExtent()I
  .registers 3
  .line 2344
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 2347
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->computeVerticalScrollExtent(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result v0
    return v0
  :L1
    return v1
.end method

.method public computeVerticalScrollOffset()I
  .registers 3
  .line 2320
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 2323
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->computeVerticalScrollOffset(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result v0
    return v0
  :L1
    return v1
.end method

.method public computeVerticalScrollRange()I
  .registers 3
  .line 2367
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 2370
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->computeVerticalScrollRange(Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result v0
    return v0
  :L1
    return v1
.end method

.method considerReleasingGlowsOnScroll(II)V
  .registers 5
  .line 2964
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L0
    if-lez p1, :L0
  .line 2965
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->onRelease()V
  .line 2966
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 2968
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    if-eqz v1, :L2
    invoke-virtual { v1 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v1
    if-nez v1, :L2
    if-gez p1, :L2
  .line 2969
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->onRelease()V
  .line 2970
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result p1
    or-int/2addr v0, p1
  :L2
  .line 2972
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    if-eqz p1, :L3
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result p1
    if-nez p1, :L3
    if-lez p2, :L3
  .line 2973
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->onRelease()V
  .line 2974
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result p1
    or-int/2addr v0, p1
  :L3
  .line 2976
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    if-eqz p1, :L4
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result p1
    if-nez p1, :L4
    if-gez p2, :L4
  .line 2977
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->onRelease()V
  .line 2978
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result p1
    or-int/2addr v0, p1
  :L4
    if-eqz v0, :L5
  .line 2981
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
  :L5
    return-void
.end method

.method consumeFlingInHorizontalStretch(I)I
  .registers 5
  .line 2817
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v2
    invoke-direct { p0, p1, v0, v1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->consumeFlingInStretch(ILandroid/widget/EdgeEffect;Landroid/widget/EdgeEffect;I)I
    move-result p1
    return p1
.end method

.method consumeFlingInVerticalStretch(I)I
  .registers 5
  .line 2829
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v2
    invoke-direct { p0, p1, v0, v1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->consumeFlingInStretch(ILandroid/widget/EdgeEffect;Landroid/widget/EdgeEffect;I)I
    move-result p1
    return p1
.end method

.method consumePendingUpdateOperations()V
  .registers 4
  .line 2033
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mFirstLayoutComplete:Z
    const-string v1, "RV FullInvalidate"
    if-eqz v0, :L6
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
    if-eqz v0, :L0
    goto :L6
  :L0
  .line 2039
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AdapterHelper;->hasPendingUpdates()Z
    move-result v0
    if-nez v0, :L1
    goto :L5
  :L1
  .line 2045
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    const/4 v2, 4
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->hasAnyUpdateTypes(I)Z
    move-result v0
    if-eqz v0, :L4
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    const/16 v2, 11
  .line 2046
    invoke-virtual { v0, v2 }, Landroidx/recyclerview/widget/AdapterHelper;->hasAnyUpdateTypes(I)Z
    move-result v0
    if-nez v0, :L4
  .line 2048
    const-string v0, "RV PartialInvalidate"
    invoke-static { v0 }, Landroidx/core/os/TraceCompat;->beginSection(Ljava/lang/String;)V
  .line 2049
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->startInterceptRequestLayout()V
  .line 2050
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onEnterLayoutOrScroll()V
  .line 2051
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AdapterHelper;->preProcess()V
  .line 2052
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutWasDefered:Z
    if-nez v0, :L3
  .line 2053
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->hasUpdatedView()Z
    move-result v0
    if-eqz v0, :L2
  .line 2054
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayout()V
    goto :L3
  :L2
  .line 2057
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AdapterHelper;->consumePostponedUpdates()V
  :L3
    const/4 v0, 1
  .line 2060
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->stopInterceptRequestLayout(Z)V
  .line 2061
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onExitLayoutOrScroll()V
  .line 2062
    invoke-static { }, Landroidx/core/os/TraceCompat;->endSection()V
    return-void
  :L4
  .line 2063
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AdapterHelper;->hasPendingUpdates()Z
    move-result v0
    if-eqz v0, :L5
  .line 2064
    invoke-static { v1 }, Landroidx/core/os/TraceCompat;->beginSection(Ljava/lang/String;)V
  .line 2065
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayout()V
  .line 2066
    invoke-static { }, Landroidx/core/os/TraceCompat;->endSection()V
  :L5
    return-void
  :L6
  .line 2034
    invoke-static { v1 }, Landroidx/core/os/TraceCompat;->beginSection(Ljava/lang/String;)V
  .line 2035
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayout()V
  .line 2036
    invoke-static { }, Landroidx/core/os/TraceCompat;->endSection()V
    return-void
.end method

.method defaultOnMeasure(II)V
  .registers 5
  .line 4051
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingLeft()I
    move-result v0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingRight()I
    move-result v1
    add-int/2addr v0, v1
  .line 4052
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getMinimumWidth(Landroid/view/View;)I
    move-result v1
  .line 4050
    invoke-static { p1, v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->chooseSize(III)I
    move-result p1
  .line 4054
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result v0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I
    move-result v1
    add-int/2addr v0, v1
  .line 4055
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getMinimumHeight(Landroid/view/View;)I
    move-result v1
  .line 4053
    invoke-static { p2, v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->chooseSize(III)I
    move-result p2
  .line 4057
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->setMeasuredDimension(II)V
    return-void
.end method

.method dispatchChildAttached(Landroid/view/View;)V
  .registers 4
  .line 8288
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v0
  .line 8289
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->onChildAttachedToWindow(Landroid/view/View;)V
  .line 8290
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v1, :L0
    if-eqz v0, :L0
  .line 8291
    invoke-virtual { v1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L0
  .line 8293
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnChildAttachStateListeners:Ljava/util/List;
    if-eqz v0, :L2
  .line 8294
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L1
    if-ltz v0, :L2
  .line 8296
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnChildAttachStateListeners:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;
    invoke-interface { v1, p1 }, Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;->onChildViewAttachedToWindow(Landroid/view/View;)V
    add-int/lit8 v0, v0, -1
    goto :L1
  :L2
    return-void
.end method

.method dispatchChildDetached(Landroid/view/View;)V
  .registers 4
  .line 8273
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v0
  .line 8274
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->onChildDetachedFromWindow(Landroid/view/View;)V
  .line 8275
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v1, :L0
    if-eqz v0, :L0
  .line 8276
    invoke-virtual { v1, v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L0
  .line 8278
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnChildAttachStateListeners:Ljava/util/List;
    if-eqz v0, :L2
  .line 8279
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L1
    if-ltz v0, :L2
  .line 8281
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnChildAttachStateListeners:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;
    invoke-interface { v1, p1 }, Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;->onChildViewDetachedFromWindow(Landroid/view/View;)V
    add-int/lit8 v0, v0, -1
    goto :L1
  :L2
    return-void
.end method

.method dispatchLayout()V
  .registers 5
  .line 4281
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    const-string v1, "RecyclerView"
    if-nez v0, :L0
  .line 4282
    const-string v0, "No adapter attached; skipping layout"
    invoke-static { v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 4286
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v0, :L1
  .line 4287
    const-string v0, "No layout manager attached; skipping layout"
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L1
  .line 4291
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v1, 0
    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mIsMeasuring:Z
  .line 4297
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureSkippedDueToExact:Z
    const/4 v2, 1
    if-eqz v0, :L3
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureNonExactMeasuredWidth:I
  .line 4298
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v3
    if-ne v0, v3, :L2
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureNonExactMeasuredHeight:I
  .line 4299
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v3
    if-eq v0, v3, :L3
  :L2
    move v0, v2
    goto :L4
  :L3
    move v0, v1
  :L4
  .line 4300
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureNonExactMeasuredWidth:I
  .line 4301
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureNonExactMeasuredHeight:I
  .line 4302
    iput-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureSkippedDueToExact:Z
  .line 4304
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget v1, v1, Landroidx/recyclerview/widget/RecyclerView$State;->mLayoutStep:I
    if-ne v1, v2, :L5
  .line 4305
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayoutStep1()V
  .line 4306
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->setExactMeasureSpecsFrom(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 4307
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayoutStep2()V
    goto :L8
  :L5
  .line 4308
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/AdapterHelper;->hasUpdates()Z
    move-result v1
    if-nez v1, :L7
    if-nez v0, :L7
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
  .line 4310
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v1
    if-ne v0, v1, :L7
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
  .line 4311
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v1
    if-eq v0, v1, :L6
    goto :L7
  :L6
  .line 4324
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->setExactMeasureSpecsFrom(Landroidx/recyclerview/widget/RecyclerView;)V
    goto :L8
  :L7
  .line 4320
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->setExactMeasureSpecsFrom(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 4321
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayoutStep2()V
  :L8
  .line 4326
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayoutStep3()V
    return-void
.end method

.method public dispatchNestedFling(FFZ)Z
  .registers 5
  .line 12414
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0, p1, p2, p3 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedFling(FFZ)Z
    move-result p1
    return p1
.end method

.method public dispatchNestedPreFling(FF)Z
  .registers 4
  .line 12419
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedPreFling(FF)Z
    move-result p1
    return p1
.end method

.method public dispatchNestedPreScroll(II[I[I)Z
  .registers 6
  .line 12402
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0, p1, p2, p3, p4 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedPreScroll(II[I[I)Z
    move-result p1
    return p1
.end method

.method public dispatchNestedPreScroll(II[I[II)Z
  .registers 12
  .line 12408
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    move v1, p1
    move v2, p2
    move-object v3, p3
    move-object v4, p4
    move v5, p5
    invoke-virtual/range { v0 .. v5 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedPreScroll(II[I[II)Z
    move-result p1
    return p1
.end method

.method public final dispatchNestedScroll(IIII[II[I)V
  .registers 16
  .line 12396
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    move-object v5, p5
    move v6, p6
    move-object v7, p7
    invoke-virtual/range { v0 .. v7 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedScroll(IIII[II[I)V
    return-void
.end method

.method public dispatchNestedScroll(IIII[I)Z
  .registers 12
  .line 12382
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    move-object v5, p5
    invoke-virtual/range { v0 .. v5 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedScroll(IIII[I)Z
    move-result p1
    return p1
.end method

.method public dispatchNestedScroll(IIII[II)Z
  .registers 14
  .line 12389
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    move-object v5, p5
    move v6, p6
    invoke-virtual/range { v0 .. v6 }, Landroidx/core/view/NestedScrollingChildHelper;->dispatchNestedScroll(IIII[II)Z
    move-result p1
    return p1
.end method

.method dispatchOnScrollStateChanged(I)V
  .registers 4
  .line 5679
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L0
  .line 5680
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onScrollStateChanged(I)V
  :L0
  .line 5685
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->onScrollStateChanged(I)V
  .line 5688
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
    if-eqz v0, :L1
  .line 5689
    invoke-virtual { v0, p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
  :L1
  .line 5691
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListeners:Ljava/util/List;
    if-eqz v0, :L3
  .line 5692
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L2
    if-ltz v0, :L3
  .line 5693
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListeners:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
    invoke-virtual { v1, p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    add-int/lit8 v0, v0, -1
    goto :L2
  :L3
    return-void
.end method

.method dispatchOnScrolled(II)V
  .registers 7
  .line 5623
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mDispatchScrollCounter:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mDispatchScrollCounter:I
  .line 5628
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollX()I
    move-result v0
  .line 5629
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollY()I
    move-result v1
    sub-int v2, v0, p1
    sub-int v3, v1, p2
  .line 5630
    invoke-virtual { p0, v0, v1, v2, v3 }, Landroidx/recyclerview/widget/RecyclerView;->onScrollChanged(IIII)V
  .line 5633
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->onScrolled(II)V
  .line 5637
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
    if-eqz v0, :L0
  .line 5638
    invoke-virtual { v0, p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
  :L0
  .line 5640
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListeners:Ljava/util/List;
    if-eqz v0, :L2
  .line 5641
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L1
    if-ltz v0, :L2
  .line 5642
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListeners:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
    invoke-virtual { v1, p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    add-int/lit8 v0, v0, -1
    goto :L1
  :L2
  .line 5645
    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mDispatchScrollCounter:I
    add-int/lit8 p1, p1, -1
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mDispatchScrollCounter:I
    return-void
.end method

.method dispatchPendingImportantForAccessibilityChanges()V
  .registers 6
  .line 12293
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingAccessibilityImportanceChange:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L3
  .line 12294
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingAccessibilityImportanceChange:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 12295
    iget-object v2, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    if-ne v2, p0, :L2
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v2
    if-eqz v2, :L1
    goto :L2
  :L1
  .line 12298
    iget v2, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPendingAccessibilityState:I
    const/4 v3, -1
    if-eq v2, v3, :L2
  .line 12301
    iget-object v4, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-static { v4, v2 }, Landroidx/core/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V
  .line 12302
    iput v3, v1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPendingAccessibilityState:I
  :L2
    add-int/lit8 v0, v0, -1
    goto :L0
  :L3
  .line 12306
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingAccessibilityImportanceChange:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    return-void
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
  .registers 2
  .line 4185
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->onPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    const/4 p1, 1
    return p1
.end method

.method protected dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/util/SparseArray<",
      "Landroid/os/Parcelable;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 1517
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchThawSelfOnly(Landroid/util/SparseArray;)V
    return-void
.end method

.method protected dispatchSaveInstanceState(Landroid/util/SparseArray;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/util/SparseArray<",
      "Landroid/os/Parcelable;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 1509
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchFreezeSelfOnly(Landroid/util/SparseArray;)V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 9
  .line 4898
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->draw(Landroid/graphics/Canvas;)V
  .line 4900
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L1
  .line 4902
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v3, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v3, p1, p0, v4 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->onDrawOver(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 4907
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    const/4 v2, 1
    if-eqz v0, :L6
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L6
  .line 4908
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v0
  .line 4909
    iget-boolean v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
    if-eqz v3, :L2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I
    move-result v3
    goto :L3
  :L2
    move v3, v1
  :L3
    const/high16 v4, 17287
  .line 4910
    invoke-virtual { p1, v4 }, Landroid/graphics/Canvas;->rotate(F)V
  .line 4911
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v4
    neg-int v4, v4
    add-int/2addr v4, v3
    int-to-float v3, v4
    const/4 v4, 0
    invoke-virtual { p1, v3, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 4912
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    if-eqz v3, :L4
    invoke-virtual { v3, p1 }, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z
    move-result v3
    if-eqz v3, :L4
    move v3, v2
    goto :L5
  :L4
    move v3, v1
  :L5
  .line 4913
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
    goto :L7
  :L6
    move v3, v1
  :L7
  .line 4915
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L11
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L11
  .line 4916
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v0
  .line 4917
    iget-boolean v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
    if-eqz v4, :L8
  .line 4918
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingLeft()I
    move-result v4
    int-to-float v4, v4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result v5
    int-to-float v5, v5
    invoke-virtual { p1, v4, v5 }, Landroid/graphics/Canvas;->translate(FF)V
  :L8
  .line 4920
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    if-eqz v4, :L9
    invoke-virtual { v4, p1 }, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z
    move-result v4
    if-eqz v4, :L9
    move v4, v2
    goto :L10
  :L9
    move v4, v1
  :L10
    or-int/2addr v3, v4
  .line 4921
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L11
  .line 4923
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L16
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L16
  .line 4924
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v0
  .line 4925
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v4
  .line 4926
    iget-boolean v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
    if-eqz v5, :L12
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result v5
    goto :L13
  :L12
    move v5, v1
  :L13
    const/high16 v6, 17076
  .line 4927
    invoke-virtual { p1, v6 }, Landroid/graphics/Canvas;->rotate(F)V
    int-to-float v5, v5
    neg-int v4, v4
    int-to-float v4, v4
  .line 4928
    invoke-virtual { p1, v5, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 4929
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    if-eqz v4, :L14
    invoke-virtual { v4, p1 }, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z
    move-result v4
    if-eqz v4, :L14
    move v4, v2
    goto :L15
  :L14
    move v4, v1
  :L15
    or-int/2addr v3, v4
  .line 4930
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L16
  .line 4932
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L20
    invoke-virtual { v0 }, Landroid/widget/EdgeEffect;->isFinished()Z
    move-result v0
    if-nez v0, :L20
  .line 4933
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v0
    const/high16 v4, 17204
  .line 4934
    invoke-virtual { p1, v4 }, Landroid/graphics/Canvas;->rotate(F)V
  .line 4935
    iget-boolean v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
    if-eqz v4, :L17
  .line 4936
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v4
    neg-int v4, v4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingRight()I
    move-result v5
    add-int/2addr v4, v5
    int-to-float v4, v4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v5
    neg-int v5, v5
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I
    move-result v6
    add-int/2addr v5, v6
    int-to-float v5, v5
    invoke-virtual { p1, v4, v5 }, Landroid/graphics/Canvas;->translate(FF)V
    goto :L18
  :L17
  .line 4938
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v4
    neg-int v4, v4
    int-to-float v4, v4
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v5
    neg-int v5, v5
    int-to-float v5, v5
    invoke-virtual { p1, v4, v5 }, Landroid/graphics/Canvas;->translate(FF)V
  :L18
  .line 4940
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    if-eqz v4, :L19
    invoke-virtual { v4, p1 }, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z
    move-result v4
    if-eqz v4, :L19
    move v1, v2
  :L19
    or-int/2addr v3, v1
  .line 4941
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L20
    if-nez v3, :L21
  .line 4947
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz p1, :L21
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    if-lez p1, :L21
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
  .line 4948
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->isRunning()Z
    move-result p1
    if-eqz p1, :L21
    goto :L22
  :L21
    move v2, v3
  :L22
    if-eqz v2, :L23
  .line 4953
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
  :L23
    return-void
.end method

.method public drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
  .registers 5
  .line 5499
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/ViewGroup;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result p1
    return p1
.end method

.method ensureBottomGlow()V
  .registers 5
  .line 3056
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L0
    return-void
  :L0
  .line 3059
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;
    const/4 v1, 3
    invoke-virtual { v0, p0, v1 }, Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;->createEdgeEffect(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/widget/EdgeEffect;
    move-result-object v0
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
  .line 3060
    iget-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
    if-eqz v1, :L1
  .line 3061
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result v1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingLeft()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingRight()I
    move-result v2
    sub-int/2addr v1, v2
  .line 3062
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
  .line 3061
    invoke-virtual { v0, v1, v2 }, Landroid/widget/EdgeEffect;->setSize(II)V
    return-void
  :L1
  .line 3064
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result v1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Landroid/widget/EdgeEffect;->setSize(II)V
    return-void
.end method

.method ensureLeftGlow()V
  .registers 5
  .line 3016
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L0
    return-void
  :L0
  .line 3019
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;
    const/4 v1, 0
    invoke-virtual { v0, p0, v1 }, Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;->createEdgeEffect(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/widget/EdgeEffect;
    move-result-object v0
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
  .line 3020
    iget-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
    if-eqz v1, :L1
  .line 3021
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result v1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
  .line 3022
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingLeft()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
  .line 3021
    invoke-virtual { v0, v1, v2 }, Landroid/widget/EdgeEffect;->setSize(II)V
    return-void
  :L1
  .line 3024
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result v1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Landroid/widget/EdgeEffect;->setSize(II)V
    return-void
.end method

.method ensureRightGlow()V
  .registers 5
  .line 3029
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L0
    return-void
  :L0
  .line 3032
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;
    const/4 v1, 2
    invoke-virtual { v0, p0, v1 }, Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;->createEdgeEffect(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/widget/EdgeEffect;
    move-result-object v0
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
  .line 3033
    iget-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
    if-eqz v1, :L1
  .line 3034
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result v1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
  .line 3035
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingLeft()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
  .line 3034
    invoke-virtual { v0, v1, v2 }, Landroid/widget/EdgeEffect;->setSize(II)V
    return-void
  :L1
  .line 3037
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result v1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Landroid/widget/EdgeEffect;->setSize(II)V
    return-void
.end method

.method ensureTopGlow()V
  .registers 5
  .line 3042
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    if-eqz v0, :L0
    return-void
  :L0
  .line 3045
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;
    const/4 v1, 1
    invoke-virtual { v0, p0, v1 }, Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;->createEdgeEffect(Landroidx/recyclerview/widget/RecyclerView;I)Landroid/widget/EdgeEffect;
    move-result-object v0
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
  .line 3046
    iget-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
    if-eqz v1, :L1
  .line 3047
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result v1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingLeft()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingRight()I
    move-result v2
    sub-int/2addr v1, v2
  .line 3048
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result v2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingTop()I
    move-result v3
    sub-int/2addr v2, v3
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getPaddingBottom()I
    move-result v3
    sub-int/2addr v2, v3
  .line 3047
    invoke-virtual { v0, v1, v2 }, Landroid/widget/EdgeEffect;->setSize(II)V
    return-void
  :L1
  .line 3050
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result v1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Landroid/widget/EdgeEffect;->setSize(II)V
    return-void
.end method

.method exceptionLabel()Ljava/lang/String;
  .registers 3
  .line 795
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, " "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-super { p0 }, Landroid/view/ViewGroup;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", adapter:"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", layout:"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", context:"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 798
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method final fillRemainingScrollValues(Landroidx/recyclerview/widget/RecyclerView$State;)V
  .registers 5
  .line 4480
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I
    move-result v0
    const/4 v1, 2
    if-ne v0, v1, :L0
  .line 4481
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewFlinger:Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->mOverScroller:Landroid/widget/OverScroller;
  .line 4482
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->getFinalX()I
    move-result v1
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->getCurrX()I
    move-result v2
    sub-int/2addr v1, v2
    iput v1, p1, Landroidx/recyclerview/widget/RecyclerView$State;->mRemainingScrollHorizontal:I
  .line 4483
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->getFinalY()I
    move-result v1
    invoke-virtual { v0 }, Landroid/widget/OverScroller;->getCurrY()I
    move-result v0
    sub-int/2addr v1, v0
    iput v1, p1, Landroidx/recyclerview/widget/RecyclerView$State;->mRemainingScrollVertical:I
    return-void
  :L0
    const/4 v0, 0
  .line 4485
    iput v0, p1, Landroidx/recyclerview/widget/RecyclerView$State;->mRemainingScrollHorizontal:I
  .line 4486
    iput v0, p1, Landroidx/recyclerview/widget/RecyclerView$State;->mRemainingScrollVertical:I
    return-void
.end method

.method public findChildViewUnder(FF)Landroid/view/View;
  .registers 8
  .line 5482
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L2
  .line 5484
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v1, v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 5485
    invoke-virtual { v1 }, Landroid/view/View;->getTranslationX()F
    move-result v2
  .line 5486
    invoke-virtual { v1 }, Landroid/view/View;->getTranslationY()F
    move-result v3
  .line 5487
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v4
    int-to-float v4, v4
    add-float/2addr v4, v2
    cmpl-float v4, p1, v4
    if-ltz v4, :L1
  .line 5488
    invoke-virtual { v1 }, Landroid/view/View;->getRight()I
    move-result v4
    int-to-float v4, v4
    add-float/2addr v4, v2
    cmpg-float v2, p1, v4
    if-gtz v2, :L1
  .line 5489
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v2, v3
    cmpl-float v2, p2, v2
    if-ltz v2, :L1
  .line 5490
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v2, v3
    cmpg-float v2, p2, v2
    if-gtz v2, :L1
    return-object v1
  :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method public findContainingItemView(Landroid/view/View;)Landroid/view/View;
  .registers 4
  .line 5258
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  :L0
    if-eqz v0, :L1
    if-eq v0, p0, :L1
  .line 5259
    instance-of v1, v0, Landroid/view/View;
    if-eqz v1, :L1
  .line 5260
    move-object p1, v0
    check-cast p1, Landroid/view/View;
  .line 5261
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    goto :L0
  :L1
    if-ne v0, p0, :L2
    return-object p1
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method public findContainingViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 2
  .line 5275
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->findContainingItemView(Landroid/view/View;)Landroid/view/View;
    move-result-object p1
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 5276
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    return-object p1
.end method

.method public findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 7
  .line 5393
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
    const/4 v1, 0
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 5396
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v0
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L4
  .line 5400
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-static { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v3
    if-eqz v3, :L3
  .line 5401
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v4
    if-nez v4, :L3
  .line 5402
    invoke-virtual { p0, v3 }, Landroidx/recyclerview/widget/RecyclerView;->getAdapterPositionInRecyclerView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
    move-result v4
    if-ne v4, p1, :L3
  .line 5403
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v1, v4 }, Landroidx/recyclerview/widget/ChildHelper;->isHidden(Landroid/view/View;)Z
    move-result v1
    if-eqz v1, :L2
    move-object v1, v3
    goto :L3
  :L2
    return-object v3
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-object v1
.end method

.method public findViewHolderForItemId(J)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 9
  .line 5455
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    const/4 v1, 0
    if-eqz v0, :L4
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v0
    if-nez v0, :L0
    goto :L4
  :L0
  .line 5458
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v0
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L4
  .line 5461
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-static { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v3
    if-eqz v3, :L3
  .line 5462
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v4
    if-nez v4, :L3
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemId()J
    move-result-wide v4
    cmp-long v4, v4, p1
    if-nez v4, :L3
  .line 5463
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v1, v4 }, Landroidx/recyclerview/widget/ChildHelper;->isHidden(Landroid/view/View;)Z
    move-result v1
    if-eqz v1, :L2
    move-object v1, v3
    goto :L3
  :L2
    return-object v3
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-object v1
.end method

.method public findViewHolderForLayoutPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 3
    const/4 v0, 0
  .line 5371
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForPosition(IZ)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    return-object p1
.end method

.method public findViewHolderForPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 5343
    invoke-virtual { p0, p1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForPosition(IZ)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    return-object p1
.end method

.method findViewHolderForPosition(IZ)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 8
  .line 5415
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L5
  .line 5418
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-static { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v3
    if-eqz v3, :L4
  .line 5419
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v4
    if-nez v4, :L4
    if-eqz p2, :L1
  .line 5421
    iget v4, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-eq v4, p1, :L2
    goto :L4
  :L1
  .line 5424
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I
    move-result v4
    if-eq v4, p1, :L2
    goto :L4
  :L2
  .line 5427
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-virtual { v1, v4 }, Landroidx/recyclerview/widget/ChildHelper;->isHidden(Landroid/view/View;)Z
    move-result v1
    if-eqz v1, :L3
    move-object v1, v3
    goto :L4
  :L3
    return-object v3
  :L4
    add-int/lit8 v2, v2, 1
    goto :L0
  :L5
    return-object v1
.end method

.method public fling(II)Z
  .registers 10
  .line 2688
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    const/4 v1, 0
    if-nez v0, :L0
  .line 2689
    const-string p1, "RecyclerView"
    const-string p2, "Cannot fling without a LayoutManager set. Call setLayoutManager with a non-null argument."
    invoke-static { p1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v1
  :L0
  .line 2693
    iget-boolean v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-eqz v2, :L1
    return v1
  :L1
  .line 2697
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
  .line 2698
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v2
    if-eqz v0, :L2
  .line 2700
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    iget v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mMinFlingVelocity:I
    if-ge v3, v4, :L3
  :L2
    move p1, v1
  :L3
    if-eqz v2, :L4
  .line 2703
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    iget v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mMinFlingVelocity:I
    if-ge v3, v4, :L5
  :L4
    move p2, v1
  :L5
    if-nez p1, :L6
    if-nez p2, :L6
    return v1
  :L6
    const/4 v3, 0
    if-eqz p1, :L10
  .line 2716
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    if-eqz v4, :L9
    invoke-static { v4 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v4
    cmpl-float v4, v4, v3
    if-eqz v4, :L9
  .line 2717
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    neg-int v5, p1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v6
    invoke-direct { p0, v4, v5, v6 }, Landroidx/recyclerview/widget/RecyclerView;->shouldAbsorb(Landroid/widget/EdgeEffect;II)Z
    move-result v4
    if-eqz v4, :L8
  .line 2718
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p1, v5 }, Landroid/widget/EdgeEffect;->onAbsorb(I)V
  :L7
    move p1, v1
  :L8
    move v4, p1
    move p1, v1
    goto :L11
  :L9
  .line 2723
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    if-eqz v4, :L10
    invoke-static { v4 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v4
    cmpl-float v4, v4, v3
    if-eqz v4, :L10
  .line 2724
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getWidth()I
    move-result v5
    invoke-direct { p0, v4, p1, v5 }, Landroidx/recyclerview/widget/RecyclerView;->shouldAbsorb(Landroid/widget/EdgeEffect;II)Z
    move-result v4
    if-eqz v4, :L8
  .line 2725
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v4, p1 }, Landroid/widget/EdgeEffect;->onAbsorb(I)V
    goto :L7
  :L10
    move v4, v1
  :L11
    if-eqz p2, :L15
  .line 2733
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    if-eqz v5, :L14
    invoke-static { v5 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v5
    cmpl-float v5, v5, v3
    if-eqz v5, :L14
  .line 2734
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    neg-int v5, p2
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v6
    invoke-direct { p0, v3, v5, v6 }, Landroidx/recyclerview/widget/RecyclerView;->shouldAbsorb(Landroid/widget/EdgeEffect;II)Z
    move-result v3
    if-eqz v3, :L13
  .line 2735
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p2, v5 }, Landroid/widget/EdgeEffect;->onAbsorb(I)V
  :L12
    move p2, v1
  :L13
    move v3, v1
    goto :L16
  :L14
  .line 2740
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    if-eqz v5, :L15
    invoke-static { v5 }, Landroidx/core/widget/EdgeEffectCompat;->getDistance(Landroid/widget/EdgeEffect;)F
    move-result v5
    cmpl-float v3, v5, v3
    if-eqz v3, :L15
  .line 2741
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I
    move-result v5
    invoke-direct { p0, v3, p2, v5 }, Landroidx/recyclerview/widget/RecyclerView;->shouldAbsorb(Landroid/widget/EdgeEffect;II)Z
    move-result v3
    if-eqz v3, :L13
  .line 2742
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    invoke-virtual { v3, p2 }, Landroid/widget/EdgeEffect;->onAbsorb(I)V
    goto :L12
  :L15
    move v3, p2
    move p2, v1
  :L16
    if-nez v4, :L17
    if-eqz p2, :L18
  :L17
  .line 2750
    iget v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mMaxFlingVelocity:I
    neg-int v6, v5
    invoke-static { v4, v5 }, Ljava/lang/Math;->min(II)I
    move-result v4
    invoke-static { v6, v4 }, Ljava/lang/Math;->max(II)I
    move-result v4
  .line 2751
    iget v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mMaxFlingVelocity:I
    neg-int v6, v5
    invoke-static { p2, v5 }, Ljava/lang/Math;->min(II)I
    move-result p2
    invoke-static { v6, p2 }, Ljava/lang/Math;->max(II)I
    move-result p2
  .line 2752
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewFlinger:Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;
    invoke-virtual { v5, v4, p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->fling(II)V
  :L18
    const/4 v5, 1
    if-nez p1, :L21
    if-nez v3, :L21
    if-nez v4, :L20
    if-eqz p2, :L19
    goto :L20
  :L19
    return v1
  :L20
    return v5
  :L21
    int-to-float p2, p1
    int-to-float v4, v3
  .line 2758
    invoke-virtual { p0, p2, v4 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchNestedPreFling(FF)Z
    move-result v6
    if-nez v6, :L27
    if-nez v0, :L23
    if-eqz v2, :L22
    goto :L23
  :L22
    move v6, v1
    goto :L24
  :L23
    move v6, v5
  :L24
  .line 2760
    invoke-virtual { p0, p2, v4, v6 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchNestedFling(FFZ)Z
  .line 2762
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnFlingListener:Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;
    if-eqz p2, :L25
    invoke-virtual { p2, p1, v3 }, Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;->onFling(II)Z
    move-result p2
    if-eqz p2, :L25
    return v5
  :L25
    if-eqz v6, :L27
    if-eqz v2, :L26
    or-int/lit8 v0, v0, 2
  :L26
  .line 2774
    invoke-virtual { p0, v0, v5 }, Landroidx/recyclerview/widget/RecyclerView;->startNestedScroll(II)Z
  .line 2776
    iget p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mMaxFlingVelocity:I
    neg-int v0, p2
    invoke-static { p1, p2 }, Ljava/lang/Math;->min(II)I
    move-result p1
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
  .line 2777
    iget p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mMaxFlingVelocity:I
    neg-int v0, p2
    invoke-static { v3, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    invoke-static { v0, p2 }, Ljava/lang/Math;->max(II)I
    move-result p2
  .line 2778
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewFlinger:Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->fling(II)V
    return v5
  :L27
    return v1
.end method

.method public focusSearch(Landroid/view/View;I)Landroid/view/View;
  .registers 11
  .line 3131
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onInterceptFocusSearch(Landroid/view/View;I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 3135
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L1
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L1
  .line 3136
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isComputingLayout()Z
    move-result v0
    if-nez v0, :L1
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-nez v0, :L1
    move v0, v1
    goto :L2
  :L1
    move v0, v2
  :L2
  .line 3138
    invoke-static { }, Landroid/view/FocusFinder;->getInstance()Landroid/view/FocusFinder;
    move-result-object v3
    const/4 v4, 0
    if-eqz v0, :L22
    const/4 v5, 2
    if-eq p2, v5, :L3
    if-ne p2, v1, :L22
  :L3
  .line 3144
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v0
    if-eqz v0, :L8
    if-ne p2, v5, :L4
    const/16 v0, 130
    goto :L5
  :L4
    const/16 v0, 33
  :L5
  .line 3147
    invoke-virtual { v3, p0, p1, v0 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v6
    if-nez v6, :L6
    move v6, v1
    goto :L7
  :L6
    move v6, v2
  :L7
  .line 3149
    sget-boolean v7, Landroidx/recyclerview/widget/RecyclerView;->FORCE_ABS_FOCUS_SEARCH_DIRECTION:Z
    if-eqz v7, :L9
    move p2, v0
    goto :L9
  :L8
    move v6, v2
  :L9
    if-nez v6, :L19
  .line 3154
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
    if-eqz v0, :L19
  .line 3155
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getLayoutDirection()I
    move-result v0
    if-ne v0, v1, :L10
    move v0, v1
    goto :L11
  :L10
    move v0, v2
  :L11
    if-ne p2, v5, :L12
    move v5, v1
    goto :L13
  :L12
    move v5, v2
  :L13
    xor-int/2addr v0, v5
    if-eqz v0, :L14
    const/16 v0, 66
    goto :L15
  :L14
    const/16 v0, 17
  :L15
  .line 3158
    invoke-virtual { v3, p0, p1, v0 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v5
    if-nez v5, :L16
    goto :L17
  :L16
    move v1, v2
  :L17
  .line 3160
    sget-boolean v5, Landroidx/recyclerview/widget/RecyclerView;->FORCE_ABS_FOCUS_SEARCH_DIRECTION:Z
    if-eqz v5, :L18
    move p2, v0
  :L18
    move v6, v1
  :L19
    if-eqz v6, :L21
  .line 3166
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->consumePendingUpdateOperations()V
  .line 3167
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->findContainingItemView(Landroid/view/View;)Landroid/view/View;
    move-result-object v0
    if-nez v0, :L20
    return-object v4
  :L20
  .line 3172
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->startInterceptRequestLayout()V
  .line 3173
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, p1, p2, v1, v5 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onFocusSearchFailed(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)Landroid/view/View;
  .line 3174
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->stopInterceptRequestLayout(Z)V
  :L21
  .line 3176
    invoke-virtual { v3, p0, p1, p2 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v0
    goto :L25
  :L22
  .line 3178
    invoke-virtual { v3, p0, p1, p2 }, Landroid/view/FocusFinder;->findNextFocus(Landroid/view/ViewGroup;Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    if-nez v1, :L24
    if-eqz v0, :L24
  .line 3180
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->consumePendingUpdateOperations()V
  .line 3181
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->findContainingItemView(Landroid/view/View;)Landroid/view/View;
    move-result-object v0
    if-nez v0, :L23
    return-object v4
  :L23
  .line 3186
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->startInterceptRequestLayout()V
  .line 3187
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, p1, p2, v1, v3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onFocusSearchFailed(Landroid/view/View;ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)Landroid/view/View;
    move-result-object v0
  .line 3188
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->stopInterceptRequestLayout(Z)V
    goto :L25
  :L24
    move-object v0, v1
  :L25
    if-eqz v0, :L27
  .line 3191
    invoke-virtual { v0 }, Landroid/view/View;->hasFocusable()Z
    move-result v1
    if-nez v1, :L27
  .line 3192
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getFocusedChild()Landroid/view/View;
    move-result-object v1
    if-nez v1, :L26
  .line 3195
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->focusSearch(Landroid/view/View;I)Landroid/view/View;
    move-result-object p1
    return-object p1
  :L26
  .line 3201
    invoke-direct { p0, v0, v4 }, Landroidx/recyclerview/widget/RecyclerView;->requestChildOnScreen(Landroid/view/View;Landroid/view/View;)V
    return-object p1
  :L27
  .line 3204
    invoke-direct { p0, p1, v0, p2 }, Landroidx/recyclerview/widget/RecyclerView;->isPreferredNextFocus(Landroid/view/View;Landroid/view/View;I)Z
    move-result v1
    if-eqz v1, :L28
    return-object v0
  :L28
  .line 3205
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->focusSearch(Landroid/view/View;I)Landroid/view/View;
    move-result-object p1
    return-object p1
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
  .registers 4
  .line 4974
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L0
  .line 4977
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->generateDefaultLayoutParams()Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    move-result-object v0
    return-object v0
  :L0
  .line 4975
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "RecyclerView has no LayoutManager"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .registers 4
  .line 4982
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L0
  .line 4985
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { v0, v1, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->generateLayoutParams(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    move-result-object p1
    return-object p1
  :L0
  .line 4983
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "RecyclerView has no LayoutManager"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
  .registers 4
  .line 4990
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L0
  .line 4993
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    move-result-object p1
    return-object p1
  :L0
  .line 4991
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "RecyclerView has no LayoutManager"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
  .registers 2
  .line 838
    const-string v0, "androidx.recyclerview.widget.RecyclerView"
    return-object v0
.end method

.method public getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;
  .registers 2
  .line 1291
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    return-object v0
.end method

.method getAdapterPositionInRecyclerView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)I
  .registers 3
    const/16 v0, 524
  .line 12310
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->hasAnyOfTheFlags(I)Z
    move-result v0
    if-nez v0, :L1
  .line 12312
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isBound()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 12315
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    iget p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/AdapterHelper;->applyPendingUpdatesToPosition(I)I
    move-result p1
    return p1
  :L1
    const/4 p1, -1
    return p1
.end method

.method public getBaseline()I
  .registers 2
  .line 1346
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L0
  .line 1347
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getBaseline()I
    move-result v0
    return v0
  :L0
  .line 1349
    invoke-super { p0 }, Landroid/view/ViewGroup;->getBaseline()I
    move-result v0
    return v0
.end method

.method getChangedHolderKey(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)J
  .registers 4
  .line 4827
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemId()J
    move-result-wide v0
    return-wide v0
  :L0
    iget p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    int-to-long v0, p1
    return-wide v0
.end method

.method public getChildAdapterPosition(Landroid/view/View;)I
  .registers 2
  .line 5303
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    if-eqz p1, :L0
  .line 5304
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAbsoluteAdapterPosition()I
    move-result p1
    return p1
  :L0
    const/4 p1, -1
    return p1
.end method

.method protected getChildDrawingOrder(II)I
  .registers 4
  .line 14329
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildDrawingOrderCallback:Landroidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback;
    if-nez v0, :L0
  .line 14330
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->getChildDrawingOrder(II)I
    move-result p1
    return p1
  :L0
  .line 14332
    invoke-interface { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback;->onGetChildDrawingOrder(II)I
    move-result p1
    return p1
.end method

.method public getChildItemId(Landroid/view/View;)J
  .registers 5
  .line 5329
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    const-wide/16 v1, -1
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->hasStableIds()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 5332
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    if-eqz p1, :L1
  .line 5333
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getItemId()J
    move-result-wide v0
    return-wide v0
  :L1
    return-wide v1
.end method

.method public getChildLayoutPosition(Landroid/view/View;)I
  .registers 2
  .line 5318
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    if-eqz p1, :L0
  .line 5319
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getLayoutPosition()I
    move-result p1
    return p1
  :L0
    const/4 p1, -1
    return p1
.end method

.method public getChildPosition(Landroid/view/View;)I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 5293
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildAdapterPosition(Landroid/view/View;)I
    move-result p1
    return p1
.end method

.method public getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 5
  .line 5237
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L1
    if-ne v0, p0, :L0
    goto :L1
  :L0
  .line 5239
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "View "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " is not a direct child of "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 5242
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
    return-object p1
.end method

.method public getClipToPadding()Z
  .registers 2
  .line 1162
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
    return v0
.end method

.method public getCompatAccessibilityDelegate()Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;
  .registers 2
  .line 822
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAccessibilityDelegate:Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;
    return-object v0
.end method

.method public getDecoratedBoundsWithMargins(Landroid/view/View;Landroid/graphics/Rect;)V
  .registers 3
  .line 5561
    invoke-static { p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->getDecoratedBoundsWithMarginsInt(Landroid/view/View;Landroid/graphics/Rect;)V
    return-void
.end method

.method public getEdgeEffectFactory()Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;
  .registers 2
  .line 3096
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;
    return-object v0
.end method

.method public getItemAnimator()Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
  .registers 2
  .line 4200
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    return-object v0
.end method

.method getItemDecorInsetsForChild(Landroid/view/View;)Landroid/graphics/Rect;
  .registers 10
  .line 5574
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 5575
    iget-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
    if-nez v1, :L0
  .line 5576
    iget-object p1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mDecorInsets:Landroid/graphics/Rect;
    return-object p1
  :L0
  .line 5579
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$State;->isPreLayout()Z
    move-result v1
    if-eqz v1, :L2
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->isItemChanged()Z
    move-result v1
    if-nez v1, :L1
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->isViewInvalid()Z
    move-result v1
    if-eqz v1, :L2
  :L1
  .line 5581
    iget-object p1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mDecorInsets:Landroid/graphics/Rect;
    return-object p1
  :L2
  .line 5583
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mDecorInsets:Landroid/graphics/Rect;
    const/4 v2, 0
  .line 5584
    invoke-virtual { v1, v2, v2, v2, v2 }, Landroid/graphics/Rect;->set(IIII)V
  .line 5585
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    move v4, v2
  :L3
    if-ge v4, v3, :L4
  .line 5587
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    invoke-virtual { v5, v2, v2, v2, v2 }, Landroid/graphics/Rect;->set(IIII)V
  .line 5588
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v5, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget-object v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v5, v6, p1, p0, v7 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
  .line 5589
    iget v5, v1, Landroid/graphics/Rect;->left:I
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v6, v6, Landroid/graphics/Rect;->left:I
    add-int/2addr v5, v6
    iput v5, v1, Landroid/graphics/Rect;->left:I
  .line 5590
    iget v5, v1, Landroid/graphics/Rect;->top:I
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v6, v6, Landroid/graphics/Rect;->top:I
    add-int/2addr v5, v6
    iput v5, v1, Landroid/graphics/Rect;->top:I
  .line 5591
    iget v5, v1, Landroid/graphics/Rect;->right:I
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v6, v6, Landroid/graphics/Rect;->right:I
    add-int/2addr v5, v6
    iput v5, v1, Landroid/graphics/Rect;->right:I
  .line 5592
    iget v5, v1, Landroid/graphics/Rect;->bottom:I
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mTempRect:Landroid/graphics/Rect;
    iget v6, v6, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v5, v6
    iput v5, v1, Landroid/graphics/Rect;->bottom:I
    add-int/lit8 v4, v4, 1
    goto :L3
  :L4
  .line 5594
    iput-boolean v2, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
    return-object v1
.end method

.method public getItemDecorationAt(I)Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
  .registers 5
  .line 1708
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I
    move-result v0
    if-ltz p1, :L0
    if-ge p1, v0, :L0
  .line 1713
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
    return-object p1
  :L0
  .line 1710
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v2, " is an invalid index for size "
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public getItemDecorationCount()I
  .registers 2
  .line 1722
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    return v0
.end method

.method public getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
  .registers 2
  .line 1574
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    return-object v0
.end method

.method public getMaxFlingVelocity()I
  .registers 2
  .line 2904
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mMaxFlingVelocity:I
    return v0
.end method

.method public getMinFlingVelocity()I
  .registers 2
  .line 2894
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mMinFlingVelocity:I
    return v0
.end method

.method getNanoTime()J
  .registers 3
  .line 6446
    sget-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z
    if-eqz v0, :L0
  .line 6447
    invoke-static { }, Ljava/lang/System;->nanoTime()J
    move-result-wide v0
    return-wide v0
  :L0
    const-wide/16 v0, 0
    return-wide v0
.end method

.method public getOnFlingListener()Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;
  .registers 2
  .line 1468
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnFlingListener:Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;
    return-object v0
.end method

.method public getPreserveFocusAfterLayout()Z
  .registers 2
  .line 5210
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPreserveFocusAfterLayout:Z
    return v0
.end method

.method public getRecycledViewPool()Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
  .registers 2
  .line 1587
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->getRecycledViewPool()Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;
    move-result-object v0
    return-object v0
.end method

.method public getScrollState()I
  .registers 2
  .line 1634
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollState:I
    return v0
.end method

.method public hasFixedSize()Z
  .registers 2
  .line 1134
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mHasFixedSize:Z
    return v0
.end method

.method public hasNestedScrollingParent()Z
  .registers 2
  .line 12371
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/core/view/NestedScrollingChildHelper;->hasNestedScrollingParent()Z
    move-result v0
    return v0
.end method

.method public hasNestedScrollingParent(I)Z
  .registers 3
  .line 12376
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroidx/core/view/NestedScrollingChildHelper;->hasNestedScrollingParent(I)Z
    move-result p1
    return p1
.end method

.method public hasPendingAdapterUpdates()Z
  .registers 2
  .line 5712
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mFirstLayoutComplete:Z
    if-eqz v0, :L1
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
    if-nez v0, :L1
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
  .line 5713
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AdapterHelper;->hasPendingUpdates()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    const/4 v0, 1
    return v0
.end method

.method initAdapterManager()V
  .registers 3
  .line 1032
    new-instance v0, Landroidx/recyclerview/widget/AdapterHelper;
    new-instance v1, Landroidx/recyclerview/widget/RecyclerView$6;
    invoke-direct { v1, p0 }, Landroidx/recyclerview/widget/RecyclerView$6;-><init>(Landroidx/recyclerview/widget/RecyclerView;)V
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/AdapterHelper;-><init>(Landroidx/recyclerview/widget/AdapterHelper$Callback;)V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    return-void
.end method

.method initFastScroller(Landroid/graphics/drawable/StateListDrawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/StateListDrawable;Landroid/graphics/drawable/Drawable;)V
  .registers 15
    if-eqz p1, :L0
    if-eqz p2, :L0
    if-eqz p3, :L0
    if-eqz p4, :L0
  .line 12329
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 12330
    new-instance v1, Landroidx/recyclerview/widget/FastScroller;
    sget v2, Landroidx/recyclerview/R$dimen;->fastscroll_default_thickness:I
  .line 12332
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v7
    sget v2, Landroidx/recyclerview/R$dimen;->fastscroll_minimum_range:I
  .line 12333
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v8
    sget v2, Landroidx/recyclerview/R$dimen;->fastscroll_margin:I
  .line 12334
    invoke-virtual { v0, v2 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result v9
    move-object v2, p0
    move-object v3, p1
    move-object v4, p2
    move-object v5, p3
    move-object v6, p4
    invoke-direct/range { v1 .. v9 }, Landroidx/recyclerview/widget/FastScroller;-><init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/graphics/drawable/StateListDrawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/StateListDrawable;Landroid/graphics/drawable/Drawable;III)V
    return-void
  :L0
  .line 12324
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "Trying to set fast scroller without both required drawables."
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 12326
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method invalidateGlows()V
  .registers 2
    const/4 v0, 0
  .line 3069
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mBottomGlow:Landroid/widget/EdgeEffect;
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mTopGlow:Landroid/widget/EdgeEffect;
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRightGlow:Landroid/widget/EdgeEffect;
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLeftGlow:Landroid/widget/EdgeEffect;
    return-void
.end method

.method public invalidateItemDecorations()V
  .registers 3
  .line 5188
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 5191
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L1
  .line 5192
    const-string v1, "Cannot invalidate item decorations during a scroll or layout"
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  :L1
  .line 5195
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->markItemDecorInsetsDirty()V
  .line 5196
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method isAccessibilityEnabled()Z
  .registers 2
  .line 4115
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isAnimating()Z
  .registers 2
  .line 5005
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isAttachedToWindow()Z
  .registers 2
  .line 3409
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mIsAttached:Z
    return v0
.end method

.method public isComputingLayout()Z
  .registers 2
  .line 4149
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutOrScrollCounter:I
    if-lez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isLayoutFrozen()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 2527
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isLayoutSuppressed()Z
    move-result v0
    return v0
.end method

.method public final isLayoutSuppressed()Z
  .registers 2
  .line 2490
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    return v0
.end method

.method public isNestedScrollingEnabled()Z
  .registers 2
  .line 12346
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/core/view/NestedScrollingChildHelper;->isNestedScrollingEnabled()Z
    move-result v0
    return v0
.end method

.method jumpToPositionForSmoothScroller(I)V
  .registers 3
  .line 1854
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v0, :L0
    return-void
  :L0
    const/4 v0, 2
  .line 1860
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollState(I)V
  .line 1861
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->scrollToPosition(I)V
  .line 1862
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->awakenScrollBars()Z
    return-void
.end method

.method markItemDecorInsetsDirty()V
  .registers 5
  .line 4888
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 4890
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 4891
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    const/4 v3, 1
    iput-boolean v3, v2, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 4893
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->markItemDecorInsetsDirty()V
    return-void
.end method

.method markKnownViewsInvalid()V
  .registers 5
  .line 5172
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
  .line 5174
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-static { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v2
    if-eqz v2, :L1
  .line 5175
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v3
    if-nez v3, :L1
    const/4 v3, 6
  .line 5176
    invoke-virtual { v2, v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 5179
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->markItemDecorInsetsDirty()V
  .line 5180
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->markKnownViewsInvalid()V
    return-void
.end method

.method public nestedScrollBy(II)V
  .registers 5
    const/4 v0, 0
    const/4 v1, 1
  .line 1923
    invoke-direct { p0, p1, p2, v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->nestedScrollByInternal(IILandroid/view/MotionEvent;I)V
    return-void
.end method

.method public offsetChildrenHorizontal(I)V
  .registers 5
  .line 5547
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 5549
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/ChildHelper;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2, p1 }, Landroid/view/View;->offsetLeftAndRight(I)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method public offsetChildrenVertical(I)V
  .registers 5
  .line 5509
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 5511
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/ChildHelper;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2, p1 }, Landroid/view/View;->offsetTopAndBottom(I)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method offsetPositionRecordsForInsert(II)V
  .registers 8
  .line 5068
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
  .line 5070
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-static { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v3
    if-eqz v3, :L1
  .line 5071
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v4
    if-nez v4, :L1
    iget v4, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-lt v4, p1, :L1
  .line 5076
    invoke-virtual { v3, p2, v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->offsetPosition(IZ)V
  .line 5077
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    const/4 v4, 1
    iput-boolean v4, v3, Landroidx/recyclerview/widget/RecyclerView$State;->mStructureChanged:Z
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
  .line 5080
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->offsetPositionRecordsForInsert(II)V
  .line 5081
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method offsetPositionRecordsForMove(II)V
  .registers 12
  .line 5034
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v0
    const/4 v1, 1
    if-ge p1, p2, :L0
    const/4 v2, -1
    move v3, p1
    move v4, p2
    goto :L1
  :L0
    move v4, p1
    move v3, p2
    move v2, v1
  :L1
    const/4 v5, 0
    move v6, v5
  :L2
    if-ge v6, v0, :L7
  .line 5047
    iget-object v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v7, v6 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v7
    invoke-static { v7 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v7
    if-eqz v7, :L6
  .line 5048
    iget v8, v7, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-lt v8, v3, :L6
    iget v8, v7, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-le v8, v4, :L3
    goto :L6
  :L3
  .line 5055
    iget v8, v7, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-ne v8, p1, :L4
    sub-int v8, p2, p1
  .line 5056
    invoke-virtual { v7, v8, v5 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->offsetPosition(IZ)V
    goto :L5
  :L4
  .line 5058
    invoke-virtual { v7, v2, v5 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->offsetPosition(IZ)V
  :L5
  .line 5061
    iget-object v7, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v1, v7, Landroidx/recyclerview/widget/RecyclerView$State;->mStructureChanged:Z
  :L6
    add-int/lit8 v6, v6, 1
    goto :L2
  :L7
  .line 5063
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->offsetPositionRecordsForMove(II)V
  .line 5064
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method offsetPositionRecordsForRemove(IIZ)V
  .registers 11
    add-int v0, p1, p2
  .line 5087
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v1
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L3
  .line 5089
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-static { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v3
    if-eqz v3, :L2
  .line 5090
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v4
    if-nez v4, :L2
  .line 5091
    iget v4, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    const/4 v5, 1
    if-lt v4, v0, :L1
    neg-int v4, p2
  .line 5097
    invoke-virtual { v3, v4, p3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->offsetPosition(IZ)V
  .line 5098
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v5, v3, Landroidx/recyclerview/widget/RecyclerView$State;->mStructureChanged:Z
    goto :L2
  :L1
  .line 5099
    iget v4, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-lt v4, p1, :L2
    add-int/lit8 v4, p1, -1
    neg-int v6, p2
  .line 5104
    invoke-virtual { v3, v4, v6, p3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->flagRemovedAndOffsetPosition(IIZ)V
  .line 5106
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v5, v3, Landroidx/recyclerview/widget/RecyclerView$State;->mStructureChanged:Z
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 5110
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->offsetPositionRecordsForRemove(IIZ)V
  .line 5111
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 5
  .line 3344
    invoke-super { p0 }, Landroid/view/ViewGroup;->onAttachedToWindow()V
    const/4 v0, 0
  .line 3345
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutOrScrollCounter:I
    const/4 v1, 1
  .line 3346
    iput-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mIsAttached:Z
  .line 3347
    iget-boolean v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mFirstLayoutComplete:Z
    if-eqz v2, :L0
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isLayoutRequested()Z
    move-result v2
    if-nez v2, :L0
    goto :L1
  :L0
    move v1, v0
  :L1
    iput-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mFirstLayoutComplete:Z
  .line 3349
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->onAttachedToWindow()V
  .line 3351
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v1, :L2
  .line 3352
    invoke-virtual { v1, p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->dispatchAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView;)V
  :L2
  .line 3354
    iput-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPostedAnimatorRunner:Z
  .line 3356
    sget-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z
    if-eqz v0, :L6
  .line 3358
    sget-object v0, Landroidx/recyclerview/widget/GapWorker;->sGapWorker:Ljava/lang/ThreadLocal;
    invoke-virtual { v0 }, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/GapWorker;
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
    if-nez v0, :L5
  .line 3360
    new-instance v0, Landroidx/recyclerview/widget/GapWorker;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/GapWorker;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
  .line 3364
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getDisplay(Landroid/view/View;)Landroid/view/Display;
    move-result-object v0
  .line 3366
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isInEditMode()Z
    move-result v1
    if-nez v1, :L3
    if-eqz v0, :L3
  .line 3367
    invoke-virtual { v0 }, Landroid/view/Display;->getRefreshRate()F
    move-result v0
    const/high16 v1, 16880
    cmpl-float v1, v0, v1
    if-ltz v1, :L3
    goto :L4
  :L3
    const/high16 v0, 17008
  :L4
  .line 3372
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
    const v2, 1315859240
    div-float/2addr v2, v0
    float-to-long v2, v2
    iput-wide v2, v1, Landroidx/recyclerview/widget/GapWorker;->mFrameIntervalNs:J
  .line 3373
    sget-object v0, Landroidx/recyclerview/widget/GapWorker;->sGapWorker:Ljava/lang/ThreadLocal;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
    invoke-virtual { v0, v1 }, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V
  :L5
  .line 3375
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/GapWorker;->add(Landroidx/recyclerview/widget/RecyclerView;)V
  :L6
    return-void
.end method

.method public onChildAttachedToWindow(Landroid/view/View;)V
  .registers 2
    return-void
.end method

.method public onChildDetachedFromWindow(Landroid/view/View;)V
  .registers 2
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .line 3381
    invoke-super { p0 }, Landroid/view/ViewGroup;->onDetachedFromWindow()V
  .line 3382
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz v0, :L0
  .line 3383
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->endAnimations()V
  :L0
  .line 3385
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->stopScroll()V
    const/4 v0, 0
  .line 3386
    iput-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mIsAttached:Z
  .line 3387
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L1
  .line 3388
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, p0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->dispatchDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  :L1
  .line 3390
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingAccessibilityImportanceChange:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 3391
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimatorRunner:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 3392
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ViewInfoStore;->onDetach()V
  .line 3393
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->onDetachedFromWindow()V
  .line 3395
    invoke-static { p0 }, Landroidx/customview/poolingcontainer/PoolingContainer;->callPoolingContainerOnReleaseForChildren(Landroid/view/ViewGroup;)V
  .line 3397
    sget-boolean v0, Landroidx/recyclerview/widget/RecyclerView;->ALLOW_THREAD_GAP_WORK:Z
    if-eqz v0, :L2
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
    if-eqz v0, :L2
  .line 3399
    invoke-virtual { v0, p0 }, Landroidx/recyclerview/widget/GapWorker;->remove(Landroidx/recyclerview/widget/RecyclerView;)V
    const/4 v0, 0
  .line 3400
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
  :L2
    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
  .registers 6
  .line 4959
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onDraw(Landroid/graphics/Canvas;)V
  .line 4961
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 4963
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v2, p1, p0, v3 }, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;->onDraw(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method onEnterLayoutOrScroll()V
  .registers 2
  .line 4092
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutOrScrollCounter:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutOrScrollCounter:I
    return-void
.end method

.method onExitLayoutOrScroll()V
  .registers 2
    const/4 v0, 1
  .line 4096
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->onExitLayoutOrScroll(Z)V
    return-void
.end method

.method onExitLayoutOrScroll(Z)V
  .registers 4
  .line 4100
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutOrScrollCounter:I
    const/4 v1, 1
    sub-int/2addr v0, v1
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutOrScrollCounter:I
    if-ge v0, v1, :L0
    const/4 v0, 0
  .line 4106
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutOrScrollCounter:I
    if-eqz p1, :L0
  .line 4108
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchContentChangedIfNecessary()V
  .line 4109
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchPendingImportantForAccessibilityChanges()V
  :L0
    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .line 3899
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 3902
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-eqz v0, :L1
    return v1
  :L1
  .line 3905
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const/16 v2, 8
    if-ne v0, v2, :L10
  .line 3907
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getSource()I
    move-result v0
    and-int/lit8 v0, v0, 2
    const/4 v2, 0
    if-eqz v0, :L5
  .line 3908
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v0
    if-eqz v0, :L2
    const/16 v0, 9
  .line 3911
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getAxisValue(I)F
    move-result v0
    neg-float v0, v0
    goto :L3
  :L2
    move v0, v2
  :L3
  .line 3915
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v3
    if-eqz v3, :L4
    const/16 v3, 10
  .line 3916
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getAxisValue(I)F
    move-result v3
    goto :L8
  :L4
    move v3, v2
    goto :L8
  :L5
  .line 3920
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getSource()I
    move-result v0
    const/high16 v3, 64
    and-int/2addr v0, v3
    if-eqz v0, :L7
    const/16 v0, 26
  .line 3921
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getAxisValue(I)F
    move-result v0
  .line 3922
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v3
    if-eqz v3, :L6
    neg-float v0, v0
    goto :L4
  :L6
  .line 3927
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v3
    if-eqz v3, :L7
    move v3, v0
    move v0, v2
    goto :L8
  :L7
    move v0, v2
    move v3, v0
  :L8
    cmpl-float v4, v0, v2
    if-nez v4, :L9
    cmpl-float v2, v3, v2
    if-eqz v2, :L10
  :L9
  .line 3940
    iget v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mScaledHorizontalScrollFactor:F
    mul-float/2addr v3, v2
    float-to-int v2, v3
    iget v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mScaledVerticalScrollFactor:F
    mul-float/2addr v0, v3
    float-to-int v0, v0
    const/4 v3, 1
    invoke-direct { p0, v2, v0, p1, v3 }, Landroidx/recyclerview/widget/RecyclerView;->nestedScrollByInternal(IILandroid/view/MotionEvent;I)V
  :L10
    return v1
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 10
  .line 3552
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
    const/4 v0, 0
  .line 3560
    iput-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptingOnItemTouchListener:Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;
  .line 3561
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->findInterceptingOnItemTouchListener(Landroid/view/MotionEvent;)Z
    move-result v0
    const/4 v2, 1
    if-eqz v0, :L1
  .line 3562
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->cancelScroll()V
    return v2
  :L1
  .line 3566
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v0, :L2
    return v1
  :L2
  .line 3570
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
  .line 3571
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v3
  .line 3573
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v4, :L3
  .line 3574
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v4
    iput-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L3
  .line 3576
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v4, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 3578
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v4
  .line 3579
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v5
    const/4 v6, 2
    const/high16 v7, 16128
    if-eqz v4, :L13
    if-eq v4, v2, :L12
    if-eq v4, v6, :L7
    const/4 v0, 3
    if-eq v4, v0, :L6
    const/4 v0, 5
    if-eq v4, v0, :L5
    const/4 v0, 6
    if-eq v4, v0, :L4
    goto/16 :L18
  :L4
  .line 3645
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->onPointerUp(Landroid/view/MotionEvent;)V
    goto/16 :L18
  :L5
  .line 3610
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
  .line 3611
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v0
    add-float/2addr v0, v7
    float-to-int v0, v0
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchX:I
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchX:I
  .line 3612
    invoke-virtual { p1, v5 }, Landroid/view/MotionEvent;->getY(I)F
    move-result p1
    add-float/2addr p1, v7
    float-to-int p1, p1
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchY:I
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchY:I
    goto/16 :L18
  :L6
  .line 3656
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->cancelScroll()V
    goto/16 :L18
  :L7
  .line 3616
    iget v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v4
    if-gez v4, :L8
  .line 3618
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "Error processing scroll; pointer index for id "
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " not found. Did any MotionEvents get skipped?"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v0, "RecyclerView"
    invoke-static { v0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v1
  :L8
  .line 3623
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v5
    add-float/2addr v5, v7
    float-to-int v5, v5
  .line 3624
    invoke-virtual { p1, v4 }, Landroid/view/MotionEvent;->getY(I)F
    move-result p1
    add-float/2addr p1, v7
    float-to-int p1, p1
  .line 3625
    iget v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollState:I
    if-eq v4, v2, :L18
  .line 3626
    iget v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchX:I
    sub-int v4, v5, v4
  .line 3627
    iget v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchY:I
    sub-int v6, p1, v6
    if-eqz v0, :L9
  .line 3629
    invoke-static { v4 }, Ljava/lang/Math;->abs(I)I
    move-result v0
    iget v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mTouchSlop:I
    if-le v0, v4, :L9
  .line 3630
    iput v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchX:I
    move v0, v2
    goto :L10
  :L9
    move v0, v1
  :L10
    if-eqz v3, :L11
  .line 3633
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    iget v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mTouchSlop:I
    if-le v3, v4, :L11
  .line 3634
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchY:I
    move v0, v2
  :L11
    if-eqz v0, :L18
  .line 3638
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollState(I)V
    goto :L18
  :L12
  .line 3650
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { p1 }, Landroid/view/VelocityTracker;->clear()V
  .line 3651
    invoke-virtual { p0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->stopNestedScroll(I)V
    goto :L18
  :L13
  .line 3583
    iget-boolean v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mIgnoreMotionEventTillDown:Z
    if-eqz v4, :L14
  .line 3584
    iput-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mIgnoreMotionEventTillDown:Z
  :L14
  .line 3586
    invoke-virtual { p1, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v4
    iput v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
  .line 3587
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v4
    add-float/2addr v4, v7
    float-to-int v4, v4
    iput v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchX:I
    iput v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchX:I
  .line 3588
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v4
    add-float/2addr v4, v7
    float-to-int v4, v4
    iput v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchY:I
    iput v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchY:I
  .line 3590
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->stopGlowAnimations(Landroid/view/MotionEvent;)Z
    move-result p1
    if-nez p1, :L15
    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollState:I
    if-ne p1, v6, :L16
  :L15
  .line 3591
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    invoke-interface { p1, v2 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  .line 3592
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollState(I)V
  .line 3593
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->stopNestedScroll(I)V
  :L16
  .line 3597
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mNestedOffsets:[I
    aput v1, p1, v2
    aput v1, p1, v1
    if-eqz v3, :L17
    or-int/lit8 v0, v0, 2
  :L17
  .line 3606
    invoke-virtual { p0, v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->startNestedScroll(II)Z
  :L18
  .line 3659
    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollState:I
    if-ne p1, v2, :L19
    return v2
  :L19
    return v1
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .line 4872
    const-string p1, "RV OnLayout"
    invoke-static { p1 }, Landroidx/core/os/TraceCompat;->beginSection(Ljava/lang/String;)V
  .line 4873
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayout()V
  .line 4874
    invoke-static { }, Landroidx/core/os/TraceCompat;->endSection()V
    const/4 p1, 1
  .line 4875
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mFirstLayoutComplete:Z
    return-void
.end method

.method protected onMeasure(II)V
  .registers 10
  .line 3949
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v0, :L0
  .line 3950
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->defaultOnMeasure(II)V
    return-void
  :L0
  .line 3953
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->isAutoMeasureEnabled()Z
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L6
  .line 3954
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
  .line 3955
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v3
  .line 3964
    iget-object v4, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v5, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v6, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v4, v5, v6, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onMeasure(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;II)V
    const/high16 v4, 16384
    if-ne v0, v4, :L1
    if-ne v3, v4, :L1
    move v2, v1
  :L1
  .line 3968
    iput-boolean v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureSkippedDueToExact:Z
    if-nez v2, :L5
  .line 3970
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-nez v0, :L2
    goto :L5
  :L2
  .line 3974
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mLayoutStep:I
    if-ne v0, v1, :L3
  .line 3975
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayoutStep1()V
  :L3
  .line 3979
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->setMeasureSpecs(II)V
  .line 3980
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mIsMeasuring:Z
  .line 3981
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayoutStep2()V
  .line 3984
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->setMeasuredDimensionFromChildren(II)V
  .line 3988
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->shouldMeasureTwice()Z
    move-result v0
    if-eqz v0, :L4
  .line 3989
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
  .line 3990
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result v2
    invoke-static { v2, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 3991
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result v3
    invoke-static { v3, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
  .line 3989
    invoke-virtual { v0, v2, v3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->setMeasureSpecs(II)V
  .line 3992
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mIsMeasuring:Z
  .line 3993
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayoutStep2()V
  .line 3995
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->setMeasuredDimensionFromChildren(II)V
  :L4
  .line 3998
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureNonExactMeasuredWidth:I
  .line 3999
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLastAutoMeasureNonExactMeasuredHeight:I
  :L5
    return-void
  :L6
  .line 4001
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mHasFixedSize:Z
    if-eqz v0, :L7
  .line 4002
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, v1, v2, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onMeasure(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;II)V
    return-void
  :L7
  .line 4006
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterUpdateDuringMeasure:Z
    if-eqz v0, :L10
  .line 4007
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->startInterceptRequestLayout()V
  .line 4008
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onEnterLayoutOrScroll()V
  .line 4009
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->processAdapterUpdatesAndSetAnimationFlags()V
  .line 4010
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onExitLayoutOrScroll()V
  .line 4012
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mRunPredictiveAnimations:Z
    if-eqz v0, :L8
  .line 4013
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mInPreLayout:Z
    goto :L9
  :L8
  .line 4016
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterHelper:Landroidx/recyclerview/widget/AdapterHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/AdapterHelper;->consumeUpdatesInOnePass()V
  .line 4017
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v2, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mInPreLayout:Z
  :L9
  .line 4019
    iput-boolean v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapterUpdateDuringMeasure:Z
  .line 4020
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->stopInterceptRequestLayout(Z)V
    goto :L11
  :L10
  .line 4021
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mRunPredictiveAnimations:Z
    if-eqz v0, :L11
  .line 4027
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I
    move-result p1
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->setMeasuredDimension(II)V
    return-void
  :L11
  .line 4031
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v0, :L12
  .line 4032
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I
    move-result v0
    iput v0, v1, Landroidx/recyclerview/widget/RecyclerView$State;->mItemCount:I
    goto :L13
  :L12
  .line 4034
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput v2, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mItemCount:I
  :L13
  .line 4036
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->startInterceptRequestLayout()V
  .line 4037
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, v1, v3, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onMeasure(Landroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;II)V
  .line 4038
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->stopInterceptRequestLayout(Z)V
  .line 4039
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iput-boolean v2, p1, Landroidx/recyclerview/widget/RecyclerView$State;->mInPreLayout:Z
    return-void
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
  .registers 4
  .line 3334
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isComputingLayout()Z
    move-result v0
    if-eqz v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 3339
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    move-result p1
    return p1
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 3
  .line 1487
    instance-of v0, p1, Landroidx/recyclerview/widget/RecyclerView$SavedState;
    if-nez v0, :L0
  .line 1488
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V
    return-void
  :L0
  .line 1492
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$SavedState;
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingSavedState:Landroidx/recyclerview/widget/RecyclerView$SavedState;
  .line 1493
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object p1
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  .line 1501
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
  .registers 3
  .line 1473
    new-instance v0, Landroidx/recyclerview/widget/RecyclerView$SavedState;
    invoke-super { p0 }, Landroid/view/ViewGroup;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$SavedState;-><init>(Landroid/os/Parcelable;)V
  .line 1474
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingSavedState:Landroidx/recyclerview/widget/RecyclerView$SavedState;
    if-eqz v1, :L0
  .line 1475
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$SavedState;->copyFrom(Landroidx/recyclerview/widget/RecyclerView$SavedState;)V
    return-object v0
  :L0
  .line 1476
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v1, :L1
  .line 1477
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v1
    iput-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$SavedState;->mLayoutState:Landroid/os/Parcelable;
    return-object v0
  :L1
    const/4 v1, 0
  .line 1479
    iput-object v1, v0, Landroidx/recyclerview/widget/RecyclerView$SavedState;->mLayoutState:Landroid/os/Parcelable;
    return-object v0
.end method

.method public onScrollStateChanged(I)V
  .registers 2
    return-void
.end method

.method public onScrolled(II)V
  .registers 3
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 5
  .line 4062
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/ViewGroup;->onSizeChanged(IIII)V
    if-ne p1, p3, :L1
    if-eq p2, p4, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 4064
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidateGlows()V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 18
    move-object/from16 v0, p0
    move-object/from16 v6, p1
  .line 3710
    iget-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    const/4 v7, 0
    if-nez v1, :L41
    iget-boolean v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mIgnoreMotionEventTillDown:Z
    if-eqz v1, :L0
    goto/16 :L41
  :L0
  .line 3713
    invoke-direct/range { p0 .. p1 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchToOnItemTouchListeners(Landroid/view/MotionEvent;)Z
    move-result v1
    const/4 v8, 1
    if-eqz v1, :L1
  .line 3714
    invoke-direct { v0 }, Landroidx/recyclerview/widget/RecyclerView;->cancelScroll()V
    return v8
  :L1
  .line 3718
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v1, :L2
    return v7
  :L2
  .line 3722
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v9
  .line 3723
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v10
  .line 3725
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-nez v1, :L3
  .line 3726
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v1
    iput-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
  :L3
  .line 3730
    invoke-virtual { v6 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
  .line 3731
    invoke-virtual { v6 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v2
    if-nez v1, :L4
  .line 3734
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mNestedOffsets:[I
    aput v7, v3, v8
    aput v7, v3, v7
  :L4
  .line 3736
    invoke-static { v6 }, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;
    move-result-object v11
  .line 3737
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mNestedOffsets:[I
    aget v4, v3, v7
    int-to-float v4, v4
    aget v3, v3, v8
    int-to-float v3, v3
    invoke-virtual { v11, v4, v3 }, Landroid/view/MotionEvent;->offsetLocation(FF)V
    const/high16 v3, 16128
    if-eqz v1, :L37
    if-eq v1, v8, :L29
    const/4 v4, 2
    if-eq v1, v4, :L8
    const/4 v4, 3
    if-eq v1, v4, :L7
    const/4 v4, 5
    if-eq v1, v4, :L6
    const/4 v2, 6
    if-eq v1, v2, :L5
    goto/16 :L39
  :L5
  .line 3840
    invoke-direct/range { p0 .. p1 }, Landroidx/recyclerview/widget/RecyclerView;->onPointerUp(Landroid/view/MotionEvent;)V
    goto/16 :L39
  :L6
  .line 3757
    invoke-virtual { v6, v2 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
  .line 3758
    invoke-virtual { v6, v2 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v1
    add-float/2addr v1, v3
    float-to-int v1, v1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchX:I
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchX:I
  .line 3759
    invoke-virtual { v6, v2 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    add-float/2addr v1, v3
    float-to-int v1, v1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchY:I
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchY:I
    goto/16 :L39
  :L7
  .line 3860
    invoke-direct { v0 }, Landroidx/recyclerview/widget/RecyclerView;->cancelScroll()V
    goto/16 :L39
  :L8
  .line 3764
    iget v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
    invoke-virtual { v6, v1 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v1
    if-gez v1, :L9
  .line 3766
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Error processing scroll; pointer index for id "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v2, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " not found. Did any MotionEvents get skipped?"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "RecyclerView"
    invoke-static { v2, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v7
  :L9
  .line 3771
    invoke-virtual { v6, v1 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v2
    add-float/2addr v2, v3
    float-to-int v12, v2
  .line 3772
    invoke-virtual { v6, v1 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    add-float/2addr v1, v3
    float-to-int v13, v1
  .line 3773
    iget v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchX:I
    sub-int/2addr v1, v12
  .line 3774
    iget v2, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchY:I
    sub-int/2addr v2, v13
  .line 3776
    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollState:I
    if-eq v3, v8, :L17
    if-eqz v9, :L12
    if-lez v1, :L10
  .line 3780
    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mTouchSlop:I
    sub-int/2addr v1, v3
    invoke-static { v7, v1 }, Ljava/lang/Math;->max(II)I
    move-result v1
    goto :L11
  :L10
  .line 3782
    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mTouchSlop:I
    add-int/2addr v1, v3
    invoke-static { v7, v1 }, Ljava/lang/Math;->min(II)I
    move-result v1
  :L11
    if-eqz v1, :L12
    move v3, v8
    goto :L13
  :L12
    move v3, v7
  :L13
    if-eqz v10, :L16
    if-lez v2, :L14
  .line 3790
    iget v4, v0, Landroidx/recyclerview/widget/RecyclerView;->mTouchSlop:I
    sub-int/2addr v2, v4
    invoke-static { v7, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
    goto :L15
  :L14
  .line 3792
    iget v4, v0, Landroidx/recyclerview/widget/RecyclerView;->mTouchSlop:I
    add-int/2addr v2, v4
    invoke-static { v7, v2 }, Ljava/lang/Math;->min(II)I
    move-result v2
  :L15
    if-eqz v2, :L16
    move v3, v8
  :L16
    if-eqz v3, :L17
  .line 3799
    invoke-virtual { v0, v8 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollState(I)V
  :L17
  .line 3803
    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollState:I
    if-ne v3, v8, :L39
  .line 3804
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aput v7, v3, v7
  .line 3805
    aput v7, v3, v8
  .line 3806
    invoke-virtual { v6 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    invoke-direct { v0, v1, v3 }, Landroidx/recyclerview/widget/RecyclerView;->releaseHorizontalGlow(IF)I
    move-result v3
    sub-int v14, v1, v3
  .line 3807
    invoke-virtual { v6 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-direct { v0, v2, v1 }, Landroidx/recyclerview/widget/RecyclerView;->releaseVerticalGlow(IF)I
    move-result v1
    sub-int v15, v2, v1
    if-eqz v9, :L18
    move v1, v14
    goto :L19
  :L18
    move v1, v7
  :L19
    if-eqz v10, :L20
    move v2, v15
    goto :L21
  :L20
    move v2, v7
  :L21
  .line 3811
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    iget-object v4, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollOffset:[I
    const/4 v5, 0
  .line 3809
    invoke-virtual/range { v0 .. v5 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchNestedPreScroll(II[I[II)Z
    move-result v1
    if-eqz v1, :L22
  .line 3814
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aget v2, v1, v7
    sub-int/2addr v14, v2
  .line 3815
    aget v1, v1, v8
    sub-int/2addr v15, v1
  .line 3817
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mNestedOffsets:[I
    aget v2, v1, v7
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollOffset:[I
    aget v4, v3, v7
    add-int/2addr v2, v4
    aput v2, v1, v7
  .line 3818
    aget v2, v1, v8
    aget v3, v3, v8
    add-int/2addr v2, v3
    aput v2, v1, v8
  .line 3820
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    invoke-interface { v1, v8 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L22
  .line 3823
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollOffset:[I
    aget v2, v1, v7
    sub-int/2addr v12, v2
    iput v12, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchX:I
  .line 3824
    aget v1, v1, v8
    sub-int/2addr v13, v1
    iput v13, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchY:I
    if-eqz v9, :L23
    move v1, v14
    goto :L24
  :L23
    move v1, v7
  :L24
    if-eqz v10, :L25
    move v2, v15
    goto :L26
  :L25
    move v2, v7
  :L26
  .line 3826
    invoke-virtual { v0, v1, v2, v6, v7 }, Landroidx/recyclerview/widget/RecyclerView;->scrollByInternal(IILandroid/view/MotionEvent;I)Z
    move-result v1
    if-eqz v1, :L27
  .line 3830
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    invoke-interface { v1, v8 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L27
  .line 3832
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mGapWorker:Landroidx/recyclerview/widget/GapWorker;
    if-eqz v1, :L39
    if-nez v14, :L28
    if-eqz v15, :L39
  :L28
  .line 3833
    invoke-virtual { v1, v0, v14, v15 }, Landroidx/recyclerview/widget/GapWorker;->postFromTraversal(Landroidx/recyclerview/widget/RecyclerView;II)V
    goto :L39
  :L29
  .line 3845
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v1, v11 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 3847
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
    iget v2, v0, Landroidx/recyclerview/widget/RecyclerView;->mMaxFlingVelocity:I
    int-to-float v2, v2
    const/16 v3, 1000
    invoke-virtual { v1, v3, v2 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V
    const/4 v1, 0
    if-eqz v9, :L30
  .line 3849
    iget-object v2, v0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
    iget v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
    invoke-virtual { v2, v3 }, Landroid/view/VelocityTracker;->getXVelocity(I)F
    move-result v2
    neg-float v2, v2
    goto :L31
  :L30
    move v2, v1
  :L31
    if-eqz v10, :L32
  .line 3851
    iget-object v3, v0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
    iget v4, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
    invoke-virtual { v3, v4 }, Landroid/view/VelocityTracker;->getYVelocity(I)F
    move-result v3
    neg-float v3, v3
    goto :L33
  :L32
    move v3, v1
  :L33
    cmpl-float v4, v2, v1
    if-nez v4, :L34
    cmpl-float v1, v3, v1
    if-eqz v1, :L35
  :L34
    float-to-int v1, v2
    float-to-int v2, v3
  .line 3852
    invoke-virtual { v0, v1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z
    move-result v1
    if-nez v1, :L36
  :L35
  .line 3853
    invoke-virtual { v0, v7 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollState(I)V
  :L36
  .line 3855
    invoke-direct { v0 }, Landroidx/recyclerview/widget/RecyclerView;->resetScroll()V
    goto :L40
  :L37
  .line 3741
    invoke-virtual { v6, v7 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollPointerId:I
  .line 3742
    invoke-virtual { v6 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    add-float/2addr v1, v3
    float-to-int v1, v1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchX:I
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchX:I
  .line 3743
    invoke-virtual { v6 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    add-float/2addr v1, v3
    float-to-int v1, v1
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchY:I
    iput v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mInitialTouchY:I
    if-eqz v10, :L38
    or-int/lit8 v9, v9, 2
  :L38
  .line 3752
    invoke-virtual { v0, v9, v7 }, Landroidx/recyclerview/widget/RecyclerView;->startNestedScroll(II)Z
  :L39
  .line 3866
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v1, v11 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  :L40
  .line 3868
    invoke-virtual { v11 }, Landroid/view/MotionEvent;->recycle()V
    return v8
  :L41
    return v7
.end method

.method postAnimationRunner()V
  .registers 2
  .line 4208
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPostedAnimatorRunner:Z
    if-nez v0, :L0
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mIsAttached:Z
    if-eqz v0, :L0
  .line 4209
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimatorRunner:Ljava/lang/Runnable;
    invoke-static { p0, v0 }, Landroidx/core/view/ViewCompat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V
    const/4 v0, 1
  .line 4210
    iput-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mPostedAnimatorRunner:Z
  :L0
    return-void
.end method

.method processDataSetCompletelyChanged(Z)V
  .registers 3
  .line 5162
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mDispatchItemsChangedEvent:Z
    or-int/2addr p1, v0
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mDispatchItemsChangedEvent:Z
    const/4 p1, 1
  .line 5163
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mDataSetHasChangedAfterLayout:Z
  .line 5164
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->markKnownViewsInvalid()V
    return-void
.end method

.method recordAnimationInfoIfBouncedHiddenView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
  .registers 6
    const/4 v0, 0
    const/16 v1, 8192
  .line 4760
    invoke-virtual { p1, v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->setFlags(II)V
  .line 4761
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    iget-boolean v0, v0, Landroidx/recyclerview/widget/RecyclerView$State;->mTrackOldChangeHolders:Z
    if-eqz v0, :L0
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isUpdated()Z
    move-result v0
    if-eqz v0, :L0
  .line 4762
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isRemoved()Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v0
    if-nez v0, :L0
  .line 4763
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChangedHolderKey(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)J
    move-result-wide v0
  .line 4764
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v2, v0, v1, p1 }, Landroidx/recyclerview/widget/ViewInfoStore;->addToOldChangeHolders(JLandroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L0
  .line 4766
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewInfoStore:Landroidx/recyclerview/widget/ViewInfoStore;
    invoke-virtual { v0, p1, p2 }, Landroidx/recyclerview/widget/ViewInfoStore;->addToPreLayout(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemHolderInfo;)V
    return-void
.end method

.method removeAndRecycleViews()V
  .registers 3
  .line 1235
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz v0, :L0
  .line 1236
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->endAnimations()V
  :L0
  .line 1242
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L1
  .line 1243
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->removeAndRecycleAllViews(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .line 1244
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->removeAndRecycleScrapInt(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  :L1
  .line 1247
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->clear()V
    return-void
.end method

.method removeAnimatingView(Landroid/view/View;)Z
  .registers 4
  .line 1551
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->startInterceptRequestLayout()V
  .line 1552
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/ChildHelper;->removeViewIfHidden(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1554
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object p1
  .line 1555
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->unscrapView(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 1556
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->recycleViewHolderInternal(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  :L0
    xor-int/lit8 p1, v0, 1
  .line 1562
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->stopInterceptRequestLayout(Z)V
    return v0
.end method

.method protected removeDetachedView(Landroid/view/View;Z)V
  .registers 5
  .line 4803
    invoke-static { p1 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v0
    if-eqz v0, :L2
  .line 4805
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->isTmpDetached()Z
    move-result v1
    if-eqz v1, :L0
  .line 4806
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->clearTmpDetachFlag()V
    goto :L2
  :L0
  .line 4807
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v1
    if-eqz v1, :L1
    goto :L2
  :L1
  .line 4808
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v1, "Called removeDetachedView with a view which is not flagged as tmp detached."
    invoke-direct { p2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
  .line 4809
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 4816
    invoke-virtual { p1 }, Landroid/view/View;->clearAnimation()V
  .line 4818
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchChildDetached(Landroid/view/View;)V
  .line 4819
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->removeDetachedView(Landroid/view/View;Z)V
    return-void
.end method

.method public removeItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
  .registers 4
  .line 1749
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L0
  .line 1750
    const-string v1, "Cannot remove item decoration during a scroll  or layout"
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
  :L0
  .line 1753
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 1754
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result p1
    if-eqz p1, :L3
  .line 1755
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getOverScrollMode()I
    move-result p1
    const/4 v0, 2
    if-ne p1, v0, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->setWillNotDraw(Z)V
  :L3
  .line 1757
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->markItemDecorInsetsDirty()V
  .line 1758
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method public removeItemDecorationAt(I)V
  .registers 5
  .line 1731
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationCount()I
    move-result v0
    if-ltz p1, :L0
    if-ge p1, v0, :L0
  .line 1736
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->getItemDecorationAt(I)Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
    return-void
  :L0
  .line 1733
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v2, " is an invalid index for size "
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public removeOnChildAttachStateChangeListener(Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;)V
  .registers 3
  .line 1379
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnChildAttachStateListeners:Ljava/util/List;
    if-nez v0, :L0
    return-void
  :L0
  .line 1382
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public removeOnItemTouchListener(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V
  .registers 3
  .line 3478
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnItemTouchListeners:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
  .line 3479
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptingOnItemTouchListener:Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;
    if-ne v0, p1, :L0
    const/4 p1, 0
  .line 3480
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptingOnItemTouchListener:Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;
  :L0
    return-void
.end method

.method public removeOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V
  .registers 3
  .line 1816
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListeners:Ljava/util/List;
    if-eqz v0, :L0
  .line 1817
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method public removeRecyclerListener(Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;)V
  .registers 3
  .line 1333
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecyclerListeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method repositionShadowingViews()V
  .registers 8
  .line 5991
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L3
  .line 5993
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/ChildHelper;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 5994
    invoke-virtual { p0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v3
    if-eqz v3, :L2
  .line 5995
    iget-object v4, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mShadowingHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    if-eqz v4, :L2
  .line 5996
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mShadowingHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
  .line 5997
    invoke-virtual { v2 }, Landroid/view/View;->getLeft()I
    move-result v4
  .line 5998
    invoke-virtual { v2 }, Landroid/view/View;->getTop()I
    move-result v2
  .line 5999
    invoke-virtual { v3 }, Landroid/view/View;->getLeft()I
    move-result v5
    if-ne v4, v5, :L1
    invoke-virtual { v3 }, Landroid/view/View;->getTop()I
    move-result v5
    if-eq v2, v5, :L2
  :L1
  .line 6001
    invoke-virtual { v3 }, Landroid/view/View;->getWidth()I
    move-result v5
    add-int/2addr v5, v4
  .line 6002
    invoke-virtual { v3 }, Landroid/view/View;->getHeight()I
    move-result v6
    add-int/2addr v6, v2
  .line 6000
    invoke-virtual { v3, v4, v2, v5, v6 }, Landroid/view/View;->layout(IIII)V
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    return-void
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .registers 5
  .line 3276
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, p0, v1, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->onRequestChildFocus(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;Landroid/view/View;Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L0
    if-eqz p2, :L0
  .line 3277
    invoke-direct { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->requestChildOnScreen(Landroid/view/View;Landroid/view/View;)V
  :L0
  .line 3279
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V
    return-void
.end method

.method public requestChildRectangleOnScreen(Landroid/view/View;Landroid/graphics/Rect;Z)Z
  .registers 5
  .line 3322
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, p0, p1, p2, p3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->requestChildRectangleOnScreen(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/View;Landroid/graphics/Rect;Z)Z
    move-result p1
    return p1
.end method

.method public requestDisallowInterceptTouchEvent(Z)V
  .registers 5
  .line 3700
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnItemTouchListeners:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 3702
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnItemTouchListeners:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;
  .line 3703
    invoke-interface { v2, p1 }, Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;->onRequestDisallowInterceptTouchEvent(Z)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 3705
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->requestDisallowInterceptTouchEvent(Z)V
    return-void
.end method

.method public requestLayout()V
  .registers 2
  .line 4880
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptRequestLayoutDepth:I
    if-nez v0, :L0
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-nez v0, :L0
  .line 4881
    invoke-super { p0 }, Landroid/view/ViewGroup;->requestLayout()V
    return-void
  :L0
    const/4 v0, 1
  .line 4883
    iput-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutWasDefered:Z
    return-void
.end method

.method saveOldPositions()V
  .registers 5
  .line 5009
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
  .line 5011
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v2, v1 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-static { v2 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v2
  .line 5016
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v3
    if-nez v3, :L1
  .line 5017
    invoke-virtual { v2 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->saveOldPosition()V
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return-void
.end method

.method public scrollBy(II)V
  .registers 6
  .line 1900
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v0, :L0
  .line 1901
    const-string p1, "RecyclerView"
    const-string p2, "Cannot scroll without a LayoutManager set. Call setLayoutManager with a non-null argument."
    invoke-static { p1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 1905
    iget-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-eqz v1, :L1
    goto :L2
  :L1
  .line 1908
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
  .line 1909
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v1
    if-nez v0, :L3
    if-eqz v1, :L2
    goto :L3
  :L2
    return-void
  :L3
    const/4 v2, 0
    if-eqz v0, :L4
    goto :L5
  :L4
    move p1, v2
  :L5
    if-eqz v1, :L6
    goto :L7
  :L6
    move p2, v2
  :L7
    const/4 v0, 0
  .line 1911
    invoke-virtual { p0, p1, p2, v0, v2 }, Landroidx/recyclerview/widget/RecyclerView;->scrollByInternal(IILandroid/view/MotionEvent;I)Z
    return-void
.end method

.method scrollByInternal(IILandroid/view/MotionEvent;I)Z
  .registers 21
    move-object/from16 v0, p0
    move/from16 v8, p1
    move/from16 v9, p2
    move-object/from16 v10, p3
  .line 2104
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->consumePendingUpdateOperations()V
  .line 2105
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    const/4 v11, 1
    const/4 v12, 0
    if-eqz v1, :L0
  .line 2106
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aput v12, v1, v12
  .line 2107
    aput v12, v1, v11
  .line 2108
    invoke-virtual { v0, v8, v9, v1 }, Landroidx/recyclerview/widget/RecyclerView;->scrollStep(II[I)V
  .line 2109
    iget-object v1, v0, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aget v2, v1, v12
  .line 2110
    aget v1, v1, v11
    sub-int v3, v8, v2
    sub-int v4, v9, v1
    move v15, v2
    move v2, v1
    move v1, v15
    goto :L1
  :L0
    move v1, v12
    move v2, v1
    move v3, v2
    move v4, v3
  :L1
  .line 2114
    iget-object v5, v0, Landroidx/recyclerview/widget/RecyclerView;->mItemDecorations:Ljava/util/ArrayList;
    invoke-virtual { v5 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v5
    if-nez v5, :L2
  .line 2115
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
  :L2
  .line 2118
    iget-object v7, v0, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aput v12, v7, v12
  .line 2119
    aput v12, v7, v11
  .line 2120
    iget-object v5, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollOffset:[I
    move/from16 v6, p4
    invoke-virtual/range { v0 .. v7 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchNestedScroll(IIII[II[I)V
  .line 2122
    iget-object v5, v0, Landroidx/recyclerview/widget/RecyclerView;->mReusableIntPair:[I
    aget v6, v5, v12
    sub-int/2addr v3, v6
  .line 2123
    aget v5, v5, v11
    sub-int/2addr v4, v5
    if-nez v6, :L4
    if-eqz v5, :L3
    goto :L4
  :L3
    move v5, v12
    goto :L5
  :L4
    move v5, v11
  :L5
  .line 2127
    iget v6, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchX:I
    iget-object v7, v0, Landroidx/recyclerview/widget/RecyclerView;->mScrollOffset:[I
    aget v13, v7, v12
    sub-int/2addr v6, v13
    iput v6, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchX:I
  .line 2128
    iget v6, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchY:I
    aget v7, v7, v11
    sub-int/2addr v6, v7
    iput v6, v0, Landroidx/recyclerview/widget/RecyclerView;->mLastTouchY:I
  .line 2129
    iget-object v6, v0, Landroidx/recyclerview/widget/RecyclerView;->mNestedOffsets:[I
    aget v14, v6, v12
    add-int/2addr v14, v13
    aput v14, v6, v12
  .line 2130
    aget v13, v6, v11
    add-int/2addr v13, v7
    aput v13, v6, v11
  .line 2132
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getOverScrollMode()I
    move-result v6
    const/4 v7, 2
    if-eq v6, v7, :L7
    if-eqz v10, :L6
    const/16 v6, 8194
  .line 2133
    invoke-static { v10, v6 }, Landroidx/core/view/MotionEventCompat;->isFromSource(Landroid/view/MotionEvent;I)Z
    move-result v6
    if-nez v6, :L6
  .line 2134
    invoke-virtual { v10 }, Landroid/view/MotionEvent;->getX()F
    move-result v6
    int-to-float v3, v3
    invoke-virtual { v10 }, Landroid/view/MotionEvent;->getY()F
    move-result v7
    int-to-float v4, v4
    invoke-direct { v0, v6, v3, v7, v4 }, Landroidx/recyclerview/widget/RecyclerView;->pullGlows(FFFF)V
  :L6
  .line 2136
    invoke-virtual/range { p0 .. p2 }, Landroidx/recyclerview/widget/RecyclerView;->considerReleasingGlowsOnScroll(II)V
  :L7
    if-nez v1, :L8
    if-eqz v2, :L9
  :L8
  .line 2139
    invoke-virtual { v0, v1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchOnScrolled(II)V
  :L9
  .line 2141
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->awakenScrollBars()Z
    move-result v3
    if-nez v3, :L10
  .line 2142
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidate()V
  :L10
    if-nez v5, :L12
    if-nez v1, :L12
    if-eqz v2, :L11
    goto :L12
  :L11
    return v12
  :L12
    return v11
.end method

.method scrollStep(II[I)V
  .registers 8
  .line 1997
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->startInterceptRequestLayout()V
  .line 1998
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onEnterLayoutOrScroll()V
  .line 2000
    const-string v0, "RV Scroll"
    invoke-static { v0 }, Landroidx/core/os/TraceCompat;->beginSection(Ljava/lang/String;)V
  .line 2001
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->fillRemainingScrollValues(Landroidx/recyclerview/widget/RecyclerView$State;)V
    const/4 v0, 0
    if-eqz p1, :L0
  .line 2006
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v1, p1, v2, v3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->scrollHorizontallyBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p1
    goto :L1
  :L0
    move p1, v0
  :L1
    if-eqz p2, :L2
  .line 2009
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v1, p2, v2, v3 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->scrollVerticallyBy(ILandroidx/recyclerview/widget/RecyclerView$Recycler;Landroidx/recyclerview/widget/RecyclerView$State;)I
    move-result p2
    goto :L3
  :L2
    move p2, v0
  :L3
  .line 2012
    invoke-static { }, Landroidx/core/os/TraceCompat;->endSection()V
  .line 2013
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->repositionShadowingViews()V
  .line 2015
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->onExitLayoutOrScroll()V
  .line 2016
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->stopInterceptRequestLayout(Z)V
    if-eqz p3, :L4
  .line 2019
    aput p1, p3, v0
    const/4 p1, 1
  .line 2020
    aput p2, p3, p1
  :L4
    return-void
.end method

.method public scrollTo(II)V
  .registers 3
  .line 1894
    const-string p1, "RecyclerView"
    const-string p2, "RecyclerView does not support scrolling to an absolute position. Use scrollToPosition instead"
    invoke-static { p1, p2 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public scrollToPosition(I)V
  .registers 3
  .line 1840
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 1843
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->stopScroll()V
  .line 1844
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v0, :L1
  .line 1845
    const-string p1, "RecyclerView"
    const-string v0, "Cannot scroll to position a LayoutManager set. Call setLayoutManager with a non-null argument."
    invoke-static { p1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L1
  .line 1849
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->scrollToPosition(I)V
  .line 1850
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->awakenScrollBars()Z
    return-void
.end method

.method public sendAccessibilityEventUnchecked(Landroid/view/accessibility/AccessibilityEvent;)V
  .registers 3
  .line 4177
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->shouldDeferAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 4180
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->sendAccessibilityEventUnchecked(Landroid/view/accessibility/AccessibilityEvent;)V
    return-void
.end method

.method public setAccessibilityDelegateCompat(Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;)V
  .registers 2
  .line 832
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mAccessibilityDelegate:Landroidx/recyclerview/widget/RecyclerViewAccessibilityDelegate;
  .line 833
    invoke-static { p0, p1 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
    return-void
.end method

.method public setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .registers 4
    const/4 v0, 0
  .line 1224
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutFrozen(Z)V
    const/4 v1, 1
  .line 1225
    invoke-direct { p0, p1, v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapterInternal(Landroidx/recyclerview/widget/RecyclerView$Adapter;ZZ)V
  .line 1226
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->processDataSetCompletelyChanged(Z)V
  .line 1227
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method public setChildDrawingOrderCallback(Landroidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback;)V
  .registers 3
  .line 1775
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildDrawingOrderCallback:Landroidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback;
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 1778
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildDrawingOrderCallback:Landroidx/recyclerview/widget/RecyclerView$ChildDrawingOrderCallback;
    if-eqz p1, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
  .line 1779
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->setChildrenDrawingOrderEnabled(Z)V
    return-void
.end method

.method setChildImportantForAccessibilityInternal(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Z
  .registers 4
  .line 12283
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isComputingLayout()Z
    move-result v0
    if-eqz v0, :L0
  .line 12284
    iput p2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPendingAccessibilityState:I
  .line 12285
    iget-object p2, p0, Landroidx/recyclerview/widget/RecyclerView;->mPendingAccessibilityImportanceChange:Ljava/util/List;
    invoke-interface { p2, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 p1, 0
    return p1
  :L0
  .line 12288
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    invoke-static { p1, p2 }, Landroidx/core/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V
    const/4 p1, 1
    return p1
.end method

.method public setClipToPadding(Z)V
  .registers 3
  .line 1139
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
    if-eq p1, v0, :L0
  .line 1140
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidateGlows()V
  :L0
  .line 1142
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mClipToPadding:Z
  .line 1143
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->setClipToPadding(Z)V
  .line 1144
    iget-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mFirstLayoutComplete:Z
    if-eqz p1, :L1
  .line 1145
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
  :L1
    return-void
.end method

.method public setEdgeEffectFactory(Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;)V
  .registers 2
  .line 3082
    invoke-static { p1 }, Landroidx/core/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 3083
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mEdgeEffectFactory:Landroidx/recyclerview/widget/RecyclerView$EdgeEffectFactory;
  .line 3084
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->invalidateGlows()V
    return-void
.end method

.method public setHasFixedSize(Z)V
  .registers 2
  .line 1126
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mHasFixedSize:Z
    return-void
.end method

.method public setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V
  .registers 4
  .line 4081
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz v0, :L0
  .line 4082
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->endAnimations()V
  .line 4083
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->setListener(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorListener;)V
  :L0
  .line 4085
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz p1, :L1
  .line 4087
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimatorListener:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorListener;
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->setListener(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator$ItemAnimatorListener;)V
  :L1
    return-void
.end method

.method public setItemViewCacheSize(I)V
  .registers 3
  .line 1624
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->setViewCacheSize(I)V
    return-void
.end method

.method public setLayoutFrozen(Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 2518
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->suppressLayout(Z)V
    return-void
.end method

.method public setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .registers 5
  .line 1408
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 1411
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->stopScroll()V
  .line 1414
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L3
  .line 1416
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mItemAnimator:Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    if-eqz v0, :L1
  .line 1417
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;->endAnimations()V
  :L1
  .line 1419
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->removeAndRecycleAllViews(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .line 1420
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->removeAndRecycleScrapInt(Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  .line 1421
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->clear()V
  .line 1423
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mIsAttached:Z
    if-eqz v0, :L2
  .line 1424
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, p0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->dispatchDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$Recycler;)V
  :L2
  .line 1426
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->setRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 1427
    iput-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    goto :L4
  :L3
  .line 1429
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->clear()V
  :L4
  .line 1432
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->removeAllViewsUnfiltered()V
  .line 1433
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz p1, :L6
  .line 1435
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    if-nez v0, :L5
  .line 1440
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { p1, p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->setRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
  .line 1441
    iget-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mIsAttached:Z
    if-eqz p1, :L6
  .line 1442
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { p1, p0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->dispatchAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView;)V
    goto :L6
  :L5
  .line 1436
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "LayoutManager "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " is already attached to a RecyclerView:"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 1438
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView;->exceptionLabel()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L6
  .line 1445
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->updateViewCacheSize()V
  .line 1446
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method public setLayoutTransition(Landroid/animation/LayoutTransition;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
    if-nez p1, :L0
    const/4 p1, 0
  .line 2557
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->setLayoutTransition(Landroid/animation/LayoutTransition;)V
    return-void
  :L0
  .line 2559
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Providing a LayoutTransition into RecyclerView is not supported. Please use setItemAnimator() instead for animating changes to the items in this RecyclerView"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setNestedScrollingEnabled(Z)V
  .registers 3
  .line 12341
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroidx/core/view/NestedScrollingChildHelper;->setNestedScrollingEnabled(Z)V
    return-void
.end method

.method public setOnFlingListener(Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;)V
  .registers 2
  .line 1458
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mOnFlingListener:Landroidx/recyclerview/widget/RecyclerView$OnFlingListener;
    return-void
.end method

.method public setOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1791
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
    return-void
.end method

.method public setPreserveFocusAfterLayout(Z)V
  .registers 2
  .line 5227
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mPreserveFocusAfterLayout:Z
    return-void
.end method

.method public setRecycledViewPool(Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;)V
  .registers 3
  .line 1599
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->setRecycledViewPool(Landroidx/recyclerview/widget/RecyclerView$RecycledViewPool;)V
    return-void
.end method

.method public setRecyclerListener(Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1308
    iput-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecyclerListener:Landroidx/recyclerview/widget/RecyclerView$RecyclerListener;
    return-void
.end method

.method setScrollState(I)V
  .registers 3
  .line 1638
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollState:I
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 1645
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mScrollState:I
    const/4 v0, 2
    if-eq p1, v0, :L1
  .line 1647
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->stopScrollersInternal()V
  :L1
  .line 1649
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchOnScrollStateChanged(I)V
    return-void
.end method

.method public setScrollingTouchSlop(I)V
  .registers 5
  .line 1175
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    if-eqz p1, :L1
    const/4 v1, 1
    if-eq p1, v1, :L0
  .line 1178
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "setScrollingTouchSlop(): bad argument constant "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "; using default value"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v1, "RecyclerView"
    invoke-static { v1, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L1
  :L0
  .line 1186
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledPagingTouchSlop()I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTouchSlop:I
    return-void
  :L1
  .line 1182
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result p1
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mTouchSlop:I
    return-void
.end method

.method public setViewCacheExtension(Landroidx/recyclerview/widget/RecyclerView$ViewCacheExtension;)V
  .registers 3
  .line 1609
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->setViewCacheExtension(Landroidx/recyclerview/widget/RecyclerView$ViewCacheExtension;)V
    return-void
.end method

.method shouldDeferAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
  .registers 4
  .line 4161
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->isComputingLayout()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L4
    if-eqz p1, :L0
  .line 4164
    invoke-static { p1 }, Landroidx/core/view/accessibility/AccessibilityEventCompat;->getContentChangeTypes(Landroid/view/accessibility/AccessibilityEvent;)I
    move-result p1
    goto :L1
  :L0
    move p1, v1
  :L1
    if-nez p1, :L2
    goto :L3
  :L2
    move v1, p1
  :L3
  .line 4169
    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mEatenAccessibilityChangeFlags:I
    or-int/2addr p1, v1
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mEatenAccessibilityChangeFlags:I
    const/4 p1, 1
    return p1
  :L4
    return v1
.end method

.method public smoothScrollBy(II)V
  .registers 4
    const/4 v0, 0
  .line 2572
    invoke-virtual { p0, p1, p2, v0 }, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(IILandroid/view/animation/Interpolator;)V
    return-void
.end method

.method public smoothScrollBy(IILandroid/view/animation/Interpolator;)V
  .registers 5
    const/high16 v0, -32768
  .line 2584
    invoke-virtual { p0, p1, p2, p3, v0 }, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(IILandroid/view/animation/Interpolator;I)V
    return-void
.end method

.method public smoothScrollBy(IILandroid/view/animation/Interpolator;I)V
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move-object v3, p3
    move v4, p4
  .line 2603
    invoke-virtual/range { v0 .. v5 }, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(IILandroid/view/animation/Interpolator;IZ)V
    return-void
.end method

.method smoothScrollBy(IILandroid/view/animation/Interpolator;IZ)V
  .registers 8
  .line 2641
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v0, :L0
  .line 2642
    const-string p1, "RecyclerView"
    const-string p2, "Cannot smooth scroll without a LayoutManager set. Call setLayoutManager with a non-null argument."
    invoke-static { p1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 2646
    iget-boolean v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-eqz v1, :L1
    goto :L4
  :L1
  .line 2649
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollHorizontally()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L2
    move p1, v1
  :L2
  .line 2652
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->canScrollVertically()Z
    move-result v0
    if-nez v0, :L3
    move p2, v1
  :L3
    if-nez p1, :L5
    if-eqz p2, :L4
    goto :L5
  :L4
    return-void
  :L5
    const/high16 v0, -32768
    if-eq p4, v0, :L7
    if-lez p4, :L6
    goto :L7
  :L6
  .line 2670
    invoke-virtual { p0, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V
    return-void
  :L7
    if-eqz p5, :L10
    const/4 p5, 1
    if-eqz p1, :L8
    move v1, p5
  :L8
    if-eqz p2, :L9
    or-int/lit8 v1, v1, 2
  :L9
  .line 2666
    invoke-virtual { p0, v1, p5 }, Landroidx/recyclerview/widget/RecyclerView;->startNestedScroll(II)Z
  :L10
  .line 2668
    iget-object p5, p0, Landroidx/recyclerview/widget/RecyclerView;->mViewFlinger:Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;
    invoke-virtual { p5, p1, p2, p4, p3 }, Landroidx/recyclerview/widget/RecyclerView$ViewFlinger;->smoothScrollBy(IIILandroid/view/animation/Interpolator;)V
    return-void
.end method

.method public smoothScrollToPosition(I)V
  .registers 4
  .line 1881
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 1884
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-nez v0, :L1
  .line 1885
    const-string p1, "RecyclerView"
    const-string v0, "Cannot smooth scroll without a LayoutManager set. Call setLayoutManager with a non-null argument."
    invoke-static { p1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L1
  .line 1889
    iget-object v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mState:Landroidx/recyclerview/widget/RecyclerView$State;
    invoke-virtual { v0, p0, v1, p1 }, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->smoothScrollToPosition(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;I)V
    return-void
.end method

.method startInterceptRequestLayout()V
  .registers 3
  .line 2385
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptRequestLayoutDepth:I
    const/4 v1, 1
    add-int/2addr v0, v1
    iput v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptRequestLayoutDepth:I
    if-ne v0, v1, :L0
  .line 2386
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-nez v0, :L0
    const/4 v0, 0
  .line 2387
    iput-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutWasDefered:Z
  :L0
    return-void
.end method

.method public startNestedScroll(I)Z
  .registers 3
  .line 12351
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroidx/core/view/NestedScrollingChildHelper;->startNestedScroll(I)Z
    move-result p1
    return p1
.end method

.method public startNestedScroll(II)Z
  .registers 4
  .line 12356
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Landroidx/core/view/NestedScrollingChildHelper;->startNestedScroll(II)Z
    move-result p1
    return p1
.end method

.method stopInterceptRequestLayout(Z)V
  .registers 5
  .line 2402
    iget v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptRequestLayoutDepth:I
    const/4 v1, 1
    if-ge v0, v1, :L0
  .line 2409
    iput v1, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptRequestLayoutDepth:I
  :L0
    const/4 v0, 0
    if-nez p1, :L1
  .line 2411
    iget-boolean v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-nez v2, :L1
  .line 2420
    iput-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutWasDefered:Z
  :L1
  .line 2422
    iget v2, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptRequestLayoutDepth:I
    if-ne v2, v1, :L3
    if-eqz p1, :L2
  .line 2424
    iget-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutWasDefered:Z
    if-eqz p1, :L2
    iget-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-nez p1, :L2
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz p1, :L2
    iget-object p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz p1, :L2
  .line 2426
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->dispatchLayout()V
  :L2
  .line 2428
    iget-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-nez p1, :L3
  .line 2429
    iput-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutWasDefered:Z
  :L3
  .line 2432
    iget p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptRequestLayoutDepth:I
    sub-int/2addr p1, v1
    iput p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mInterceptRequestLayoutDepth:I
    return-void
.end method

.method public stopNestedScroll()V
  .registers 2
  .line 12361
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/core/view/NestedScrollingChildHelper;->stopNestedScroll()V
    return-void
.end method

.method public stopNestedScroll(I)V
  .registers 3
  .line 12366
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->getScrollingChildHelper()Landroidx/core/view/NestedScrollingChildHelper;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroidx/core/view/NestedScrollingChildHelper;->stopNestedScroll(I)V
    return-void
.end method

.method public stopScroll()V
  .registers 2
    const/4 v0, 0
  .line 2874
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setScrollState(I)V
  .line 2875
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView;->stopScrollersInternal()V
    return-void
.end method

.method public final suppressLayout(Z)V
  .registers 11
  .line 2462
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
    if-eq p1, v0, :L2
  .line 2463
    const-string v0, "Do not suppressLayout in layout or scroll"
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->assertNotInLayoutOrScroll(Ljava/lang/String;)V
    if-nez p1, :L1
    const/4 p1, 0
  .line 2465
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
  .line 2466
    iget-boolean v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutWasDefered:Z
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayout:Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    if-eqz v0, :L0
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mAdapter:Landroidx/recyclerview/widget/RecyclerView$Adapter;
    if-eqz v0, :L0
  .line 2467
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
  :L0
  .line 2469
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutWasDefered:Z
    return-void
  :L1
  .line 2471
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    const/4 v7, 0
    const/4 v8, 0
    const/4 v5, 3
    const/4 v6, 0
    move-wide v3, v1
  .line 2472
    invoke-static/range { v1 .. v8 }, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;
    move-result-object p1
  .line 2474
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    const/4 p1, 1
  .line 2475
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mLayoutSuppressed:Z
  .line 2476
    iput-boolean p1, p0, Landroidx/recyclerview/widget/RecyclerView;->mIgnoreMotionEventTillDown:Z
  .line 2477
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->stopScroll()V
  :L2
    return-void
.end method

.method public swapAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;Z)V
  .registers 4
    const/4 v0, 0
  .line 1207
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutFrozen(Z)V
    const/4 v0, 1
  .line 1208
    invoke-direct { p0, p1, v0, p2 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapterInternal(Landroidx/recyclerview/widget/RecyclerView$Adapter;ZZ)V
  .line 1209
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/RecyclerView;->processDataSetCompletelyChanged(Z)V
  .line 1210
    invoke-virtual { p0 }, Landroidx/recyclerview/widget/RecyclerView;->requestLayout()V
    return-void
.end method

.method viewRangeUpdate(IILjava/lang/Object;)V
  .registers 10
  .line 5121
    iget-object v0, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildCount()I
    move-result v0
    add-int v1, p1, p2
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L3
  .line 5125
    iget-object v3, p0, Landroidx/recyclerview/widget/RecyclerView;->mChildHelper:Landroidx/recyclerview/widget/ChildHelper;
    invoke-virtual { v3, v2 }, Landroidx/recyclerview/widget/ChildHelper;->getUnfilteredChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 5126
    invoke-static { v3 }, Landroidx/recyclerview/widget/RecyclerView;->getChildViewHolderInt(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v4
    if-eqz v4, :L2
  .line 5127
    invoke-virtual { v4 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->shouldIgnore()Z
    move-result v5
    if-eqz v5, :L1
    goto :L2
  :L1
  .line 5130
    iget v5, v4, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-lt v5, p1, :L2
    iget v5, v4, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->mPosition:I
    if-ge v5, v1, :L2
    const/4 v5, 2
  .line 5133
    invoke-virtual { v4, v5 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addFlags(I)V
  .line 5134
    invoke-virtual { v4, p3 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->addChangePayload(Ljava/lang/Object;)V
  .line 5136
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
    const/4 v4, 1
    iput-boolean v4, v3, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->mInsetsDirty:Z
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 5139
    iget-object p3, p0, Landroidx/recyclerview/widget/RecyclerView;->mRecycler:Landroidx/recyclerview/widget/RecyclerView$Recycler;
    invoke-virtual { p3, p1, p2 }, Landroidx/recyclerview/widget/RecyclerView$Recycler;->viewRangeUpdate(II)V
    return-void
.end method
