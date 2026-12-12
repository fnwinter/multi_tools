.class public Lcom/ltwoo/estep/view/SwipeRevealLayout;
.super Landroid/view/ViewGroup;
.source "SwipeRevealLayout.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;,
    Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;,
    Lcom/ltwoo/estep/view/SwipeRevealLayout$SimpleSwipeListener;
  }
.end annotation

.field private final static DEFAULT_MIN_DIST_REQUEST_DISALLOW_PARENT:I = 1

.field private final static DEFAULT_MIN_FLING_VELOCITY:I = 300

.field public final static DRAG_EDGE_BOTTOM:I = 8

.field public final static DRAG_EDGE_LEFT:I = 1

.field public final static DRAG_EDGE_RIGHT:I = 2

.field public final static DRAG_EDGE_TOP:I = 4

.field public final static MODE_NORMAL:I = 0

.field public final static MODE_SAME_LEVEL:I = 1

.field protected final static STATE_CLOSE:I = 0

.field protected final static STATE_CLOSING:I = 1

.field protected final static STATE_DRAGGING:I = 4

.field protected final static STATE_OPEN:I = 2

.field protected final static STATE_OPENING:I = 3

.field private volatile mAborted:Z

.field private mDragDist:F

.field private mDragEdge:I

.field private mDragHelper:Landroidx/customview/widget/ViewDragHelper;

.field private final mDragHelperCallback:Landroidx/customview/widget/ViewDragHelper$Callback;

.field private mDragStateChangeListener:Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;

.field private mGestureDetector:Landroidx/core/view/GestureDetectorCompat;

.field private final mGestureListener:Landroid/view/GestureDetector$OnGestureListener;

.field private mIsOpenBeforeInit:Z

.field private volatile mIsScrolling:Z

.field private mLastMainLeft:I

.field private mLastMainTop:I

.field private volatile mLockDrag:Z

.field private mMainView:Landroid/view/View;

.field private mMinDistRequestDisallowParent:I

.field private mMinFlingVelocity:I

.field private mMode:I

.field private mOnLayoutCount:I

.field private mPrevX:F

.field private mPrevY:F

.field private mRectMainClose:Landroid/graphics/Rect;

.field private mRectMainOpen:Landroid/graphics/Rect;

.field private mRectSecClose:Landroid/graphics/Rect;

.field private mRectSecOpen:Landroid/graphics/Rect;

.field private mSecondaryView:Landroid/view/View;

.field private mState:I

.field private mSwipeListener:Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;

.method static bridge synthetic \u002d$$Nest$fgetmAborted(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Z
  .registers 1
    iget-boolean p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mAborted:Z
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmDragEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
  .registers 1
    iget p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmDragHelper(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroidx/customview/widget/ViewDragHelper;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmDragStateChangeListener(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragStateChangeListener:Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmLastMainLeft(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
  .registers 1
    iget p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainLeft:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmLastMainTop(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
  .registers 1
    iget p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainTop:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmLockDrag(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Z
  .registers 1
    iget-boolean p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLockDrag:Z
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmMainView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmMinDistRequestDisallowParent(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
  .registers 1
    iget p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinDistRequestDisallowParent:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmMinFlingVelocity(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
  .registers 1
    iget p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinFlingVelocity:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmMode(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
  .registers 1
    iget p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMode:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmRectMainClose(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmRectMainOpen(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/graphics/Rect;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmSecondaryView(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Landroid/view/View;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmState(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
  .registers 1
    iget p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$fgetmSwipeListener(Lcom/ltwoo/estep/view/SwipeRevealLayout;)Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSwipeListener:Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$fputmAborted(Lcom/ltwoo/estep/view/SwipeRevealLayout;Z)V
  .registers 2
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mAborted:Z
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$fputmIsScrolling(Lcom/ltwoo/estep/view/SwipeRevealLayout;Z)V
  .registers 2
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsScrolling:Z
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$fputmLastMainLeft(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)V
  .registers 2
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainLeft:I
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$fputmLastMainTop(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)V
  .registers 2
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainTop:I
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$fputmState(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)V
  .registers 2
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$mgetDistToClosestEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getDistToClosestEdge()I
    move-result p0
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$mgetHalfwayPivotHorizontal(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getHalfwayPivotHorizontal()I
    move-result p0
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$mgetHalfwayPivotVertical(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
  .registers 1
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getHalfwayPivotVertical()I
    move-result p0
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$mpxToDp(Lcom/ltwoo/estep/view/SwipeRevealLayout;I)I
  .registers 2
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->pxToDp(I)I
    move-result p0
    return p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 4
  .line 176
    invoke-direct { p0, p1 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V
  .line 86
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
  .line 91
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
  .line 96
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
  .line 101
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecOpen:Landroid/graphics/Rect;
    const/4 v0, 0
  .line 107
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinDistRequestDisallowParent:I
  .line 109
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsOpenBeforeInit:Z
  .line 110
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mAborted:Z
  .line 111
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsScrolling:Z
  .line 112
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLockDrag:Z
    const/16 v1, 300
  .line 114
    iput v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinFlingVelocity:I
  .line 115
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
  .line 116
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMode:I
  .line 118
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainLeft:I
  .line 119
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainTop:I
    const/4 v1, 1
  .line 121
    iput v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    const/4 v1, 0
  .line 123
    iput v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragDist:F
    const/high16 v1, -16512
  .line 124
    iput v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mPrevX:F
  .line 125
    iput v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mPrevY:F
  .line 133
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mOnLayoutCount:I
  .line 767
    new-instance v0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;-><init>(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mGestureListener:Landroid/view/GestureDetector$OnGestureListener;
  .line 862
    new-instance v0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;-><init>(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelperCallback:Landroidx/customview/widget/ViewDragHelper$Callback;
    const/4 v0, 0
  .line 177
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 5
  .line 181
    invoke-direct { p0, p1, p2 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 86
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
  .line 91
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
  .line 96
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
  .line 101
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecOpen:Landroid/graphics/Rect;
    const/4 v0, 0
  .line 107
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinDistRequestDisallowParent:I
  .line 109
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsOpenBeforeInit:Z
  .line 110
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mAborted:Z
  .line 111
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsScrolling:Z
  .line 112
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLockDrag:Z
    const/16 v1, 300
  .line 114
    iput v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinFlingVelocity:I
  .line 115
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
  .line 116
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMode:I
  .line 118
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainLeft:I
  .line 119
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainTop:I
    const/4 v1, 1
  .line 121
    iput v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    const/4 v1, 0
  .line 123
    iput v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragDist:F
    const/high16 v1, -16512
  .line 124
    iput v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mPrevX:F
  .line 125
    iput v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mPrevY:F
  .line 133
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mOnLayoutCount:I
  .line 767
    new-instance v0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;-><init>(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mGestureListener:Landroid/view/GestureDetector$OnGestureListener;
  .line 862
    new-instance v0, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;-><init>(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelperCallback:Landroidx/customview/widget/ViewDragHelper$Callback;
  .line 182
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyleAttr"
    }
  .end annotation
  .registers 4
  .line 186
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 86
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
  .line 91
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
  .line 96
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
  .line 101
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecOpen:Landroid/graphics/Rect;
    const/4 p1, 0
  .line 107
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinDistRequestDisallowParent:I
  .line 109
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsOpenBeforeInit:Z
  .line 110
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mAborted:Z
  .line 111
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsScrolling:Z
  .line 112
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLockDrag:Z
    const/16 p2, 300
  .line 114
    iput p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinFlingVelocity:I
  .line 115
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
  .line 116
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMode:I
  .line 118
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainLeft:I
  .line 119
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainTop:I
    const/4 p2, 1
  .line 121
    iput p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    const/4 p2, 0
  .line 123
    iput p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragDist:F
    const/high16 p2, -16512
  .line 124
    iput p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mPrevX:F
  .line 125
    iput p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mPrevY:F
  .line 133
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mOnLayoutCount:I
  .line 767
    new-instance p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;
    invoke-direct { p1, p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;-><init>(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
    iput-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mGestureListener:Landroid/view/GestureDetector$OnGestureListener;
  .line 862
    new-instance p1, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;
    invoke-direct { p1, p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$2;-><init>(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
    iput-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelperCallback:Landroidx/customview/widget/ViewDragHelper$Callback;
    return-void
.end method

.method private accumulateDragDist(Landroid/view/MotionEvent;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 4
  .line 724
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
  .line 726
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragDist:F
    return-void
  :L0
  .line 730
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getDragEdge()I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L2
  .line 731
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getDragEdge()I
    move-result v0
    const/4 v1, 2
    if-ne v0, v1, :L1
    goto :L2
  :L1
  .line 737
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mPrevY:F
    sub-float/2addr p1, v0
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    goto :L3
  :L2
  .line 735
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result p1
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mPrevX:F
    sub-float/2addr p1, v0
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
  :L3
  .line 740
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragDist:F
    add-float/2addr v0, p1
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragDist:F
    return-void
.end method

.method private couldBecomeClick(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 2
  .line 705
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->isInMainView(Landroid/view/MotionEvent;)Z
    move-result p1
    if-eqz p1, :L0
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->shouldInitiateADrag()Z
    move-result p1
    if-nez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private dpToPx(I)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dp"
    }
  .end annotation
  .registers 4
  .line 1123
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 1124
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    int-to-float p1, p1
  .line 1125
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I
    int-to-float v0, v0
    const/high16 v1, 17184
    div-float/2addr v0, v1
    mul-float/2addr p1, v0
    float-to-int p1, p1
    return p1
.end method

.method private getDistToClosestEdge()I
  .registers 4
  .line 809
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 4
    if-eq v0, v1, :L1
    const/16 v1, 8
    if-eq v0, v1, :L0
    const/4 v0, 0
    return v0
  :L0
  .line 835
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->bottom:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    sub-int/2addr v0, v1
  .line 837
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 838
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v2
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 839
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v2
    sub-int/2addr v2, v0
  .line 837
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v0
    return v0
  :L1
  .line 827
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    add-int/2addr v0, v1
  .line 829
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 830
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v1
    sub-int/2addr v1, v0
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 831
    invoke-virtual { v2 }, Landroid/view/View;->getTop()I
    move-result v2
    sub-int/2addr v0, v2
  .line 829
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    return v0
  :L2
  .line 819
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->right:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    sub-int/2addr v0, v1
  .line 821
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 822
    invoke-virtual { v1 }, Landroid/view/View;->getRight()I
    move-result v1
    sub-int/2addr v1, v0
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->right:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 823
    invoke-virtual { v2 }, Landroid/view/View;->getRight()I
    move-result v2
    sub-int/2addr v0, v2
  .line 821
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    return v0
  :L3
  .line 811
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    add-int/2addr v0, v1
  .line 813
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 814
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v1
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    sub-int/2addr v1, v2
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 815
    invoke-virtual { v2 }, Landroid/view/View;->getLeft()I
    move-result v2
    sub-int/2addr v0, v2
  .line 813
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    return v0
.end method

.method private getHalfwayPivotHorizontal()I
  .registers 3
  .line 847
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 848
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    add-int/2addr v0, v1
    return v0
  :L0
  .line 850
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->right:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    sub-int/2addr v0, v1
    return v0
.end method

.method private getHalfwayPivotVertical()I
  .registers 3
  .line 855
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    const/4 v1, 4
    if-ne v0, v1, :L0
  .line 856
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    add-int/2addr v0, v1
    return v0
  :L0
  .line 858
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->bottom:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    sub-int/2addr v0, v1
    return v0
.end method

.method private getMainOpenLeft()I
  .registers 3
  .line 609
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 4
    if-eq v0, v1, :L1
    const/16 v1, 8
    if-eq v0, v1, :L0
    const/4 v0, 0
    return v0
  :L0
  .line 620
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    return v0
  :L1
  .line 617
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    return v0
  :L2
  .line 614
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    sub-int/2addr v0, v1
    return v0
  :L3
  .line 611
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method private getMainOpenTop()I
  .registers 3
  .line 628
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 4
    if-eq v0, v1, :L1
    const/16 v1, 8
    if-eq v0, v1, :L0
    const/4 v0, 0
    return v0
  :L0
  .line 639
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    sub-int/2addr v0, v1
    return v0
  :L1
  .line 636
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    add-int/2addr v0, v1
    return v0
  :L2
  .line 633
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    return v0
  :L3
  .line 630
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    return v0
.end method

.method private getSecOpenLeft()I
  .registers 3
  .line 647
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMode:I
    if-eqz v0, :L2
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    const/16 v1, 8
    if-eq v0, v1, :L2
    const/4 v1, 4
    if-ne v0, v1, :L0
    goto :L2
  :L0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 652
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    add-int/2addr v0, v1
    return v0
  :L1
  .line 654
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
    sub-int/2addr v0, v1
    return v0
  :L2
  .line 648
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    return v0
.end method

.method private getSecOpenTop()I
  .registers 3
  .line 659
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMode:I
    if-eqz v0, :L2
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    const/4 v1, 1
    if-eq v0, v1, :L2
    const/4 v1, 2
    if-ne v0, v1, :L0
    goto :L2
  :L0
    const/4 v1, 4
    if-ne v0, v1, :L1
  .line 664
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    add-int/2addr v0, v1
    return v0
  :L1
  .line 666
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v1
    sub-int/2addr v0, v1
    return v0
  :L2
  .line 660
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    return v0
.end method

.method public static getStateString(I)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "state"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L4
    const/4 v0, 1
    if-eq p0, v0, :L3
    const/4 v0, 2
    if-eq p0, v0, :L2
    const/4 v0, 3
    if-eq p0, v0, :L1
    const/4 v0, 4
    if-eq p0, v0, :L0
  .line 1112
    const-string p0, "undefined"
    return-object p0
  :L0
  .line 1109
    const-string p0, "state_dragging"
    return-object p0
  :L1
  .line 1106
    const-string p0, "state_opening"
    return-object p0
  :L2
  .line 1103
    const-string p0, "state_open"
    return-object p0
  :L3
  .line 1100
    const-string p0, "state_closing"
    return-object p0
  :L4
  .line 1097
    const-string p0, "state_close"
    return-object p0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 7
    if-eqz p2, :L0
    if-eqz p1, :L0
  .line 745
    invoke-virtual { p1 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/R$styleable;->SwipeRevealLayout:[I
    const/4 v2, 0
    invoke-virtual { v0, p2, v1, v2, v2 }, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 751
    sget v0, Lcom/ltwoo/estep/R$styleable;->SwipeRevealLayout_dragEdge:I
    const/4 v1, 1
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getInteger(II)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
  .line 752
    sget v0, Lcom/ltwoo/estep/R$styleable;->SwipeRevealLayout_flingVelocity:I
    const/16 v3, 300
    invoke-virtual { p2, v0, v3 }, Landroid/content/res/TypedArray;->getInteger(II)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinFlingVelocity:I
  .line 753
    sget v0, Lcom/ltwoo/estep/R$styleable;->SwipeRevealLayout_mode:I
    invoke-virtual { p2, v0, v2 }, Landroid/content/res/TypedArray;->getInteger(II)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMode:I
  .line 755
    sget v0, Lcom/ltwoo/estep/R$styleable;->SwipeRevealLayout_minDistRequestDisallowParent:I
  .line 757
    invoke-direct { p0, v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->dpToPx(I)I
    move-result v1
  .line 755
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinDistRequestDisallowParent:I
  :L0
    const/high16 p2, 16256
  .line 761
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelperCallback:Landroidx/customview/widget/ViewDragHelper$Callback;
    invoke-static { p0, p2, v0 }, Landroidx/customview/widget/ViewDragHelper;->create(Landroid/view/ViewGroup;FLandroidx/customview/widget/ViewDragHelper$Callback;)Landroidx/customview/widget/ViewDragHelper;
    move-result-object p2
    iput-object p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    const/16 v0, 15
  .line 762
    invoke-virtual { p2, v0 }, Landroidx/customview/widget/ViewDragHelper;->setEdgeTrackingEnabled(I)V
  .line 764
    new-instance p2, Landroidx/core/view/GestureDetectorCompat;
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mGestureListener:Landroid/view/GestureDetector$OnGestureListener;
    invoke-direct { p2, p1, v0 }, Landroidx/core/view/GestureDetectorCompat;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    iput-object p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mGestureDetector:Landroidx/core/view/GestureDetectorCompat;
    return-void
.end method

.method private initRects()V
  .registers 7
  .line 672
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 673
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v1
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 674
    invoke-virtual { v2 }, Landroid/view/View;->getTop()I
    move-result v2
    iget-object v3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 675
    invoke-virtual { v3 }, Landroid/view/View;->getRight()I
    move-result v3
    iget-object v4, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  .line 676
    invoke-virtual { v4 }, Landroid/view/View;->getBottom()I
    move-result v4
  .line 672
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 680
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
  .line 681
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v1
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
  .line 682
    invoke-virtual { v2 }, Landroid/view/View;->getTop()I
    move-result v2
    iget-object v3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
  .line 683
    invoke-virtual { v3 }, Landroid/view/View;->getRight()I
    move-result v3
    iget-object v4, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
  .line 684
    invoke-virtual { v4 }, Landroid/view/View;->getBottom()I
    move-result v4
  .line 680
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 688
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
  .line 689
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getMainOpenLeft()I
    move-result v1
  .line 690
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getMainOpenTop()I
    move-result v2
  .line 691
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getMainOpenLeft()I
    move-result v3
    iget-object v4, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getWidth()I
    move-result v4
    add-int/2addr v3, v4
  .line 692
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getMainOpenTop()I
    move-result v4
    iget-object v5, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getHeight()I
    move-result v5
    add-int/2addr v4, v5
  .line 688
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 696
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecOpen:Landroid/graphics/Rect;
  .line 697
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getSecOpenLeft()I
    move-result v1
  .line 698
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getSecOpenTop()I
    move-result v2
  .line 699
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getSecOpenLeft()I
    move-result v3
    iget-object v4, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getWidth()I
    move-result v4
    add-int/2addr v3, v4
  .line 700
    invoke-direct { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getSecOpenTop()I
    move-result v4
    iget-object v5, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getHeight()I
    move-result v5
    add-int/2addr v4, v5
  .line 696
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
    return-void
.end method

.method private isInMainView(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 6
  .line 709
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 710
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
  .line 712
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v1
    int-to-float v1, v1
    cmpg-float v1, v1, p1
    const/4 v2, 1
    const/4 v3, 0
    if-gtz v1, :L0
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v1
    int-to-float v1, v1
    cmpg-float p1, p1, v1
    if-gtz p1, :L0
    move p1, v2
    goto :L1
  :L0
    move p1, v3
  :L1
  .line 713
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v1
    int-to-float v1, v1
    cmpg-float v1, v1, v0
    if-gtz v1, :L2
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getRight()I
    move-result v1
    int-to-float v1, v1
    cmpg-float v0, v0, v1
    if-gtz v0, :L2
    move v0, v2
    goto :L3
  :L2
    move v0, v3
  :L3
    if-eqz p1, :L4
    if-eqz v0, :L4
    goto :L5
  :L4
    move v2, v3
  :L5
    return v2
.end method

.method private pxToDp(I)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "px"
    }
  .end annotation
  .registers 4
  .line 1117
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 1118
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    int-to-float p1, p1
  .line 1119
    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I
    int-to-float v0, v0
    const/high16 v1, 17184
    div-float/2addr v0, v1
    div-float/2addr p1, v0
    float-to-int p1, p1
    return p1
.end method

.method private shouldInitiateADrag()Z
  .registers 3
  .line 719
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0 }, Landroidx/customview/widget/ViewDragHelper;->getTouchSlop()I
    move-result v0
    int-to-float v0, v0
  .line 720
    iget v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragDist:F
    cmpl-float v0, v1, v0
    if-ltz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method protected abort()V
  .registers 2
    const/4 v0, 1
  .line 594
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mAborted:Z
  .line 595
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0 }, Landroidx/customview/widget/ViewDragHelper;->abort()V
    return-void
.end method

.method public close(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 6
    const/4 v0, 0
  .line 478
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsOpenBeforeInit:Z
  .line 479
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mAborted:Z
    if-eqz p1, :L0
    const/4 p1, 1
  .line 482
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
  .line 483
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    invoke-virtual { p1, v0, v1, v2 }, Landroidx/customview/widget/ViewDragHelper;->smoothSlideViewTo(Landroid/view/View;II)Z
  .line 485
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragStateChangeListener:Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;
    if-eqz p1, :L1
  .line 486
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;->onDragStateChanged(I)V
    goto :L1
  :L0
  .line 490
    iput v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
  .line 491
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { p1 }, Landroidx/customview/widget/ViewDragHelper;->abort()V
  .line 493
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    iget-object v3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainClose:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/view/View;->layout(IIII)V
  .line 500
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    iget-object v3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecClose:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/view/View;->layout(IIII)V
  :L1
  .line 508
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
    return-void
.end method

.method public computeScroll()V
  .registers 3
  .line 429
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroidx/customview/widget/ViewDragHelper;->continueSettling(Z)Z
    move-result v0
    if-eqz v0, :L0
  .line 430
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
  :L0
    return-void
.end method

.method public getDragEdge()I
  .registers 2
  .line 552
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    return v0
.end method

.method public getMinFlingVelocity()I
  .registers 2
  .line 524
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinFlingVelocity:I
    return v0
.end method

.method public isClosed()Z
  .registers 2
  .line 584
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isDragLocked()Z
  .registers 2
  .line 570
    iget-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLockDrag:Z
    return v0
.end method

.method public isOpened()Z
  .registers 3
  .line 577
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
    const/4 v1, 2
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method protected onFinishInflate()V
  .registers 5
  .line 221
    invoke-super { p0 }, Landroid/view/ViewGroup;->onFinishInflate()V
  .line 224
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildCount()I
    move-result v0
    const/4 v1, 2
    const/4 v2, 0
    const/4 v3, 1
    if-lt v0, v1, :L0
  .line 225
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
  .line 226
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    goto :L1
  :L0
  .line 228
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildCount()I
    move-result v0
    if-ne v0, v3, :L1
  .line 229
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
  :L1
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 8
  .line 198
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->isDragLocked()Z
    move-result v0
    if-eqz v0, :L0
  .line 199
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L0
  .line 202
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0, p1 }, Landroidx/customview/widget/ViewDragHelper;->processTouchEvent(Landroid/view/MotionEvent;)V
  .line 203
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mGestureDetector:Landroidx/core/view/GestureDetectorCompat;
    invoke-virtual { v0, p1 }, Landroidx/core/view/GestureDetectorCompat;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 204
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->accumulateDragDist(Landroid/view/MotionEvent;)V
  .line 206
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->couldBecomeClick(Landroid/view/MotionEvent;)Z
    move-result v0
  .line 207
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v1 }, Landroidx/customview/widget/ViewDragHelper;->getViewDragState()I
    move-result v1
    const/4 v2, 2
    const/4 v3, 1
    const/4 v4, 0
    if-ne v1, v2, :L1
    move v1, v3
    goto :L2
  :L1
    move v1, v4
  :L2
  .line 208
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v2 }, Landroidx/customview/widget/ViewDragHelper;->getViewDragState()I
    move-result v2
    if-nez v2, :L3
    iget-boolean v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsScrolling:Z
    if-eqz v2, :L3
    move v2, v3
    goto :L4
  :L3
    move v2, v4
  :L4
  .line 212
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v5
    iput v5, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mPrevX:F
  .line 213
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mPrevY:F
    if-nez v0, :L5
    if-nez v1, :L6
    if-eqz v2, :L5
    goto :L6
  :L5
    move v3, v4
  :L6
    return v3
.end method

.method protected onLayout(ZIIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "changed",
      "l",
      "t",
      "r",
      "b"
    }
  .end annotation
  .registers 22
    move-object/from16 v0, p0
    const/4 v1, 0
  .line 239
    iput-boolean v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mAborted:Z
    move v2, v1
  :L0
  .line 241
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildCount()I
    move-result v3
    const/4 v5, 4
    const/4 v6, 2
    const/4 v7, 1
    if-ge v2, v3, :L15
  .line 242
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 247
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingLeft()I
    move-result v8
  .line 248
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingRight()I
    move-result v9
    sub-int v9, p4, v9
    sub-int v9, v9, p2
    invoke-static { v9, v1 }, Ljava/lang/Math;->max(II)I
    move-result v9
  .line 249
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingTop()I
    move-result v10
  .line 250
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingBottom()I
    move-result v11
    sub-int v11, p5, v11
    sub-int v11, v11, p3
    invoke-static { v11, v1 }, Ljava/lang/Math;->max(II)I
    move-result v11
  .line 252
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v12
  .line 253
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v13
  .line 256
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v14
    if-eqz v14, :L6
  .line 261
    iget v15, v14, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/4 v1, -1
    if-eq v15, v1, :L2
    iget v15, v14, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-ne v15, v1, :L1
    goto :L2
  :L1
    const/4 v15, 0
    goto :L3
  :L2
    move v15, v7
  :L3
  .line 263
    iget v4, v14, Landroid/view/ViewGroup$LayoutParams;->width:I
    if-eq v4, v1, :L5
    iget v4, v14, Landroid/view/ViewGroup$LayoutParams;->width:I
    if-ne v4, v1, :L4
    goto :L5
  :L4
    const/4 v1, 0
    goto :L7
  :L5
    move v1, v7
    goto :L7
  :L6
    const/4 v1, 0
    const/4 v15, 0
  :L7
    if-eqz v15, :L8
    sub-int v12, v11, v10
  .line 269
    iput v12, v14, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L8
    if-eqz v1, :L9
    sub-int v13, v9, v8
  .line 274
    iput v13, v14, Landroid/view/ViewGroup$LayoutParams;->width:I
  :L9
  .line 277
    iget v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    if-eq v1, v7, :L13
    if-eq v1, v6, :L12
    if-eq v1, v5, :L11
    const/16 v4, 8
    if-eq v1, v4, :L10
    const/4 v1, 0
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 0
    goto/16 :L14
  :L10
  .line 300
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingLeft()I
    move-result v1
    invoke-static { v1, v9 }, Ljava/lang/Math;->min(II)I
    move-result v1
    sub-int v4, p5, v12
  .line 301
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingBottom()I
    move-result v5
    sub-int/2addr v4, v5
    sub-int v4, v4, p3
    invoke-static { v4, v10 }, Ljava/lang/Math;->max(II)I
    move-result v4
  .line 302
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingLeft()I
    move-result v5
    add-int/2addr v13, v5
    invoke-static { v13, v9 }, Ljava/lang/Math;->min(II)I
    move-result v5
  .line 303
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingBottom()I
    move-result v6
    sub-int v6, p5, v6
    sub-int v6, v6, p3
    invoke-static { v6, v10 }, Ljava/lang/Math;->max(II)I
    move-result v6
    goto :L14
  :L11
  .line 293
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingLeft()I
    move-result v1
    invoke-static { v1, v9 }, Ljava/lang/Math;->min(II)I
    move-result v1
  .line 294
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingTop()I
    move-result v4
    invoke-static { v4, v11 }, Ljava/lang/Math;->min(II)I
    move-result v4
  .line 295
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingLeft()I
    move-result v5
    add-int/2addr v13, v5
    invoke-static { v13, v9 }, Ljava/lang/Math;->min(II)I
    move-result v5
  .line 296
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingTop()I
    move-result v6
    add-int/2addr v12, v6
    invoke-static { v12, v11 }, Ljava/lang/Math;->min(II)I
    move-result v6
    goto :L14
  :L12
    sub-int v1, p4, v13
  .line 279
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingRight()I
    move-result v4
    sub-int/2addr v1, v4
    sub-int v1, v1, p2
    invoke-static { v1, v8 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 280
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingTop()I
    move-result v4
    invoke-static { v4, v11 }, Ljava/lang/Math;->min(II)I
    move-result v4
  .line 281
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingRight()I
    move-result v5
    sub-int v5, p4, v5
    sub-int v5, v5, p2
    invoke-static { v5, v8 }, Ljava/lang/Math;->max(II)I
    move-result v5
  .line 282
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingTop()I
    move-result v6
    add-int/2addr v12, v6
    invoke-static { v12, v11 }, Ljava/lang/Math;->min(II)I
    move-result v6
    goto :L14
  :L13
  .line 286
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingLeft()I
    move-result v1
    invoke-static { v1, v9 }, Ljava/lang/Math;->min(II)I
    move-result v1
  .line 287
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingTop()I
    move-result v4
    invoke-static { v4, v11 }, Ljava/lang/Math;->min(II)I
    move-result v4
  .line 288
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingLeft()I
    move-result v5
    add-int/2addr v13, v5
    invoke-static { v13, v9 }, Ljava/lang/Math;->min(II)I
    move-result v5
  .line 289
    invoke-virtual/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingTop()I
    move-result v6
    add-int/2addr v12, v6
    invoke-static { v12, v11 }, Ljava/lang/Math;->min(II)I
    move-result v6
  :L14
  .line 307
    invoke-virtual { v3, v1, v4, v5, v6 }, Landroid/view/View;->layout(IIII)V
    add-int/lit8 v2, v2, 1
    const/4 v1, 0
    goto/16 :L0
  :L15
  .line 311
    iget v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMode:I
    if-ne v1, v7, :L20
  .line 312
    iget v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    if-eq v1, v7, :L19
    if-eq v1, v6, :L18
    if-eq v1, v5, :L17
    const/16 v2, 8
    if-eq v1, v2, :L16
    goto :L20
  :L16
  .line 326
    iget-object v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/view/View;->offsetTopAndBottom(I)V
    goto :L20
  :L17
  .line 322
    iget-object v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getHeight()I
    move-result v2
    neg-int v2, v2
    invoke-virtual { v1, v2 }, Landroid/view/View;->offsetTopAndBottom(I)V
    goto :L20
  :L18
  .line 318
    iget-object v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/view/View;->offsetLeftAndRight(I)V
    goto :L20
  :L19
  .line 314
    iget-object v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v2
    neg-int v2, v2
    invoke-virtual { v1, v2 }, Landroid/view/View;->offsetLeftAndRight(I)V
  :L20
  .line 330
    invoke-direct/range { p0 .. p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->initRects()V
  .line 332
    iget-boolean v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsOpenBeforeInit:Z
    if-eqz v1, :L21
    const/4 v1, 0
  .line 333
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->open(Z)V
    goto :L22
  :L21
    const/4 v1, 0
  .line 335
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->close(Z)V
  :L22
  .line 338
    iget-object v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v1
    iput v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainLeft:I
  .line 339
    iget-object v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v1
    iput v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLastMainTop:I
  .line 341
    iget v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mOnLayoutCount:I
    add-int/2addr v1, v7
    iput v1, v0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mOnLayoutCount:I
    return-void
.end method

.method protected onMeasure(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "widthMeasureSpec",
      "heightMeasureSpec"
    }
  .end annotation
  .registers 15
  .line 349
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildCount()I
    move-result v0
    const/4 v1, 2
    if-lt v0, v1, :L14
  .line 353
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 355
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
  .line 356
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v2
    const/4 v3, 0
    move v4, v3
    move v5, v4
    move v6, v5
  :L0
  .line 362
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildCount()I
    move-result v7
    if-ge v4, v7, :L1
  .line 363
    invoke-virtual { p0, v4 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v7
  .line 364
    invoke-virtual { p0, v7, p1, p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->measureChild(Landroid/view/View;II)V
  .line 365
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v8
    invoke-static { v8, v5 }, Ljava/lang/Math;->max(II)I
    move-result v5
  .line 366
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v7
    invoke-static { v7, v6 }, Ljava/lang/Math;->max(II)I
    move-result v6
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
  .line 369
    invoke-static { v5, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
  .line 370
    invoke-static { v6, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
  .line 372
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v4
  .line 373
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v7
  :L2
  .line 375
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildCount()I
    move-result v8
    const/4 v9, -1
    if-ge v3, v8, :L5
  .line 376
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v8
  .line 377
    invoke-virtual { v8 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v10
    if-eqz v10, :L4
  .line 380
    iget v11, v10, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-ne v11, v9, :L3
  .line 381
    invoke-virtual { v8, v7 }, Landroid/view/View;->setMinimumHeight(I)V
  :L3
  .line 384
    iget v10, v10, Landroid/view/ViewGroup$LayoutParams;->width:I
    if-ne v10, v9, :L4
  .line 385
    invoke-virtual { v8, v4 }, Landroid/view/View;->setMinimumWidth(I)V
  :L4
  .line 389
    invoke-virtual { p0, v8, p1, p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->measureChild(Landroid/view/View;II)V
  .line 390
    invoke-virtual { v8 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v9
    invoke-static { v9, v5 }, Ljava/lang/Math;->max(II)I
    move-result v5
  .line 391
    invoke-virtual { v8 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v8
    invoke-static { v8, v6 }, Ljava/lang/Math;->max(II)I
    move-result v6
    add-int/lit8 v3, v3, 1
    goto :L2
  :L5
  .line 395
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingLeft()I
    move-result p1
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingRight()I
    move-result p2
    add-int/2addr p1, p2
    add-int/2addr v5, p1
  .line 396
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingTop()I
    move-result p1
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getPaddingBottom()I
    move-result p2
    add-int/2addr p1, p2
    add-int/2addr v6, p1
    const/high16 p1, -32768
    const/high16 p2, 16384
    if-ne v1, p2, :L6
    goto :L9
  :L6
  .line 402
    iget v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
    if-ne v3, v9, :L7
    move v5, v4
  :L7
    if-ne v1, p1, :L8
    if-le v5, v4, :L8
    goto :L9
  :L8
    move v4, v5
  :L9
    if-ne v2, p2, :L10
    goto :L13
  :L10
  .line 415
    iget p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-ne p2, v9, :L11
    move v6, v7
  :L11
    if-ne v2, p1, :L12
    if-le v6, v7, :L12
    goto :L13
  :L12
    move v7, v6
  :L13
  .line 424
    invoke-virtual { p0, v4, v7 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->setMeasuredDimension(II)V
    return-void
  :L14
  .line 350
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "Layout must have two children"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "event"
    }
  .end annotation
  .registers 3
  .line 191
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mGestureDetector:Landroidx/core/view/GestureDetectorCompat;
    invoke-virtual { v0, p1 }, Landroidx/core/view/GestureDetectorCompat;->onTouchEvent(Landroid/view/MotionEvent;)Z
  .line 192
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0, p1 }, Landroidx/customview/widget/ViewDragHelper;->processTouchEvent(Landroid/view/MotionEvent;)V
    const/4 p1, 1
    return p1
.end method

.method public open(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 6
    const/4 v0, 1
  .line 440
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mIsOpenBeforeInit:Z
    const/4 v0, 0
  .line 441
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mAborted:Z
    if-eqz p1, :L0
    const/4 p1, 3
  .line 444
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
  .line 445
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->left:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    invoke-virtual { p1, v0, v1, v2 }, Landroidx/customview/widget/ViewDragHelper;->smoothSlideViewTo(Landroid/view/View;II)Z
  .line 447
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragStateChangeListener:Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;
    if-eqz p1, :L1
  .line 448
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;->onDragStateChanged(I)V
    goto :L1
  :L0
    const/4 p1, 2
  .line 451
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mState:I
  .line 452
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { p1 }, Landroidx/customview/widget/ViewDragHelper;->abort()V
  .line 454
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMainView:Landroid/view/View;
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    iget-object v3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectMainOpen:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/view/View;->layout(IIII)V
  .line 461
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSecondaryView:Landroid/view/View;
    iget-object v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecOpen:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecOpen:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    iget-object v2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecOpen:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    iget-object v3, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mRectSecOpen:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/view/View;->layout(IIII)V
  :L1
  .line 469
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
    return-void
.end method

.method public setDragEdge(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dragEdge"
    }
  .end annotation
  .registers 2
  .line 538
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragEdge:I
    return-void
.end method

.method setDragStateChangeListener(Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "listener"
    }
  .end annotation
  .registers 2
  .line 589
    iput-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mDragStateChangeListener:Lcom/ltwoo/estep/view/SwipeRevealLayout$DragStateChangeListener;
    return-void
.end method

.method public setLockDrag(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "lock"
    }
  .end annotation
  .registers 2
  .line 563
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mLockDrag:Z
    return-void
.end method

.method public setMinFlingVelocity(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "velocity"
    }
  .end annotation
  .registers 2
  .line 516
    iput p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mMinFlingVelocity:I
    return-void
.end method

.method public setSwipeListener(Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "listener"
    }
  .end annotation
  .registers 2
  .line 556
    iput-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mSwipeListener:Lcom/ltwoo/estep/view/SwipeRevealLayout$SwipeListener;
    return-void
.end method

.method protected shouldRequestLayout()Z
  .registers 3
  .line 604
    iget v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout;->mOnLayoutCount:I
    const/4 v1, 2
    if-ge v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method
