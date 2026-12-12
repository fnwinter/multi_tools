.class Lcom/lxj/xpopup/photoview/CustomGestureDetector;
.super Ljava/lang/Object;
.source "CustomGestureDetector.java"

.field private final static INVALID_POINTER_ID:I = -1

.field private mActivePointerId:I

.field private mActivePointerIndex:I

.field private final mDetector:Landroid/view/ScaleGestureDetector;

.field private mIsDragging:Z

.field private mLastTouchX:F

.field private mLastTouchY:F

.field private mListener:Lcom/lxj/xpopup/photoview/OnGestureListener;

.field private final mMinimumVelocity:F

.field private final mTouchSlop:F

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.method constructor <init>(Landroid/content/Context;Lcom/lxj/xpopup/photoview/OnGestureListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "listener"
    }
  .end annotation
  .registers 5
  .line 43
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 31
    iput v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerId:I
    const/4 v0, 0
  .line 32
    iput v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerIndex:I
  .line 45
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
  .line 46
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I
    move-result v1
    int-to-float v1, v1
    iput v1, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mMinimumVelocity:F
  .line 47
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    int-to-float v0, v0
    iput v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mTouchSlop:F
  .line 49
    iput-object p2, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mListener:Lcom/lxj/xpopup/photoview/OnGestureListener;
  .line 50
    new-instance p2, Lcom/lxj/xpopup/photoview/CustomGestureDetector$1;
    invoke-direct { p2, p0 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector$1;-><init>(Lcom/lxj/xpopup/photoview/CustomGestureDetector;)V
  .line 74
    new-instance v0, Landroid/view/ScaleGestureDetector;
    invoke-direct { v0, p1, p2 }, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V
    iput-object v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mDetector:Landroid/view/ScaleGestureDetector;
    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/photoview/CustomGestureDetector;)Lcom/lxj/xpopup/photoview/OnGestureListener;
  .registers 1
  .line 27
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mListener:Lcom/lxj/xpopup/photoview/OnGestureListener;
    return-object p0
.end method

.method private getActiveX(Landroid/view/MotionEvent;)F
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 79
    iget v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerIndex:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result p1
  :L1
    return p1
  :L2
  .line 81
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result p1
    return p1
.end method

.method private getActiveY(Landroid/view/MotionEvent;)F
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 87
    iget v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerIndex:I
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result p1
  :L1
    return p1
  :L2
  .line 89
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    return p1
.end method

.method private processTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .registers 13
  .line 113
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    and-int/lit16 v0, v0, 255
    const/4 v1, -1
    const/4 v2, 1
    const/4 v3, 0
    if-eqz v0, :L10
    const/4 v4, 0
    if-eq v0, v2, :L8
    const/4 v5, 2
    if-eq v0, v5, :L4
    const/4 v5, 3
    if-eq v0, v5, :L3
    const/4 v4, 6
    if-eq v0, v4, :L0
    goto/16 :L12
  :L0
  .line 186
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/Util;->getPointerIndex(I)I
    move-result v0
  .line 187
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v4
  .line 188
    iget v5, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerId:I
    if-ne v4, v5, :L12
    if-nez v0, :L1
    move v0, v2
    goto :L2
  :L1
    move v0, v3
  :L2
  .line 192
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v4
    iput v4, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerId:I
  .line 193
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getX(I)F
    move-result v4
    iput v4, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchX:F
  .line 194
    invoke-virtual { p1, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchY:F
    goto/16 :L12
  :L3
  .line 149
    iput v1, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerId:I
  .line 151
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L12
  .line 152
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 153
    iput-object v4, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
    goto/16 :L12
  :L4
  .line 128
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->getActiveX(Landroid/view/MotionEvent;)F
    move-result v0
  .line 129
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->getActiveY(Landroid/view/MotionEvent;)F
    move-result v4
  .line 130
    iget v5, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchX:F
    sub-float v5, v0, v5
    iget v6, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchY:F
    sub-float v6, v4, v6
  .line 132
    iget-boolean v7, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mIsDragging:Z
    if-nez v7, :L7
    mul-float v7, v5, v5
    mul-float v8, v6, v6
    add-float/2addr v7, v8
    float-to-double v7, v7
  .line 135
    invoke-static { v7, v8 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v7
    iget v9, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mTouchSlop:F
    float-to-double v9, v9
    cmpl-double v7, v7, v9
    if-ltz v7, :L5
    move v7, v2
    goto :L6
  :L5
    move v7, v3
  :L6
    iput-boolean v7, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mIsDragging:Z
  :L7
  .line 138
    iget-boolean v7, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mIsDragging:Z
    if-eqz v7, :L12
  .line 139
    iget-object v7, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mListener:Lcom/lxj/xpopup/photoview/OnGestureListener;
    invoke-interface { v7, v5, v6 }, Lcom/lxj/xpopup/photoview/OnGestureListener;->onDrag(FF)V
  .line 140
    iput v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchX:F
  .line 141
    iput v4, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchY:F
  .line 143
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L12
  .line 144
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
    goto :L12
  :L8
  .line 157
    iput v1, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerId:I
  .line 158
    iget-boolean v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mIsDragging:Z
    if-eqz v0, :L9
  .line 159
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L9
  .line 160
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->getActiveX(Landroid/view/MotionEvent;)F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchX:F
  .line 161
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->getActiveY(Landroid/view/MotionEvent;)F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchY:F
  .line 164
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 165
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
    const/16 v5, 1000
    invoke-virtual { v0, v5 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 167
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->getXVelocity()F
    move-result v0
    iget-object v5, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
  .line 168
    invoke-virtual { v5 }, Landroid/view/VelocityTracker;->getYVelocity()F
    move-result v5
  .line 172
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v7
    invoke-static { v6, v7 }, Ljava/lang/Math;->max(FF)F
    move-result v6
    iget v7, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mMinimumVelocity:F
    cmpl-float v6, v6, v7
    if-ltz v6, :L9
  .line 173
    iget-object v6, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mListener:Lcom/lxj/xpopup/photoview/OnGestureListener;
    iget v7, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchX:F
    iget v8, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchY:F
    neg-float v0, v0
    neg-float v5, v5
    invoke-interface { v6, v7, v8, v0, v5 }, Lcom/lxj/xpopup/photoview/OnGestureListener;->onFling(FFFF)V
  :L9
  .line 180
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L12
  .line 181
    invoke-virtual { v0 }, Landroid/view/VelocityTracker;->recycle()V
  .line 182
    iput-object v4, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
    goto :L12
  :L10
  .line 116
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerId:I
  .line 118
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mVelocityTracker:Landroid/view/VelocityTracker;
    if-eqz v0, :L11
  .line 120
    invoke-virtual { v0, p1 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  :L11
  .line 123
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->getActiveX(Landroid/view/MotionEvent;)F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchX:F
  .line 124
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->getActiveY(Landroid/view/MotionEvent;)F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mLastTouchY:F
  .line 125
    iput-boolean v3, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mIsDragging:Z
  :L12
  .line 199
    iget v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerId:I
    if-eq v0, v1, :L13
    move v3, v0
  :L13
  .line 200
    invoke-virtual { p1, v3 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result p1
    iput p1, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mActivePointerIndex:I
    return v2
.end method

.method public isDragging()Z
  .registers 2
  .line 98
    iget-boolean v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mIsDragging:Z
    return v0
.end method

.method public isScaling()Z
  .registers 2
  .line 94
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mDetector:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v0 }, Landroid/view/ScaleGestureDetector;->isInProgress()Z
    move-result v0
    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .catch Ljava/lang/IllegalArgumentException; { :L0 .. :L2 } :L3
  .registers 4
    const/4 v0, 1
  :L0
  .line 103
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v1
    if-le v1, v0, :L1
  .line 104
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->mDetector:Landroid/view/ScaleGestureDetector;
    invoke-virtual { v1, p1 }, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
  :L1
  .line 105
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->processTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
  :L2
    return p1
  :L3
    return v0
.end method
