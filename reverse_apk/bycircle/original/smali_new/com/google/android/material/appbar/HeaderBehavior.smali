.class abstract Lcom/google/android/material/appbar/HeaderBehavior;
.super Lcom/google/android/material/appbar/ViewOffsetBehavior;
.source "HeaderBehavior.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/appbar/HeaderBehavior$FlingRunnable;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<V:",
    "Landroid/view/View;",
    ">",
    "Lcom/google/android/material/appbar/ViewOffsetBehavior<",
    "TV;>;"
  }
.end annotation

.field private final static INVALID_POINTER:I = -1

.field private activePointerId:I

.field private flingRunnable:Ljava/lang/Runnable;

.field private isBeingDragged:Z

.field private lastMotionY:I

.field scroller:Landroid/widget/OverScroller;

.field private touchSlop:I

.field private velocityTracker:Landroid/view/VelocityTracker;

.method public constructor <init>()V
  .registers 2
  .line 49
    invoke-direct { p0 }, Lcom/google/android/material/appbar/ViewOffsetBehavior;-><init>()V
    const/4 v0, -1
  .line 44
    iput v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->activePointerId:I
  .line 46
    iput v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->touchSlop:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 52
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/appbar/ViewOffsetBehavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, -1
  .line 44
    iput p1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->activePointerId:I
  .line 46
    iput p1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->touchSlop:I
    return-void
.end method

.method private ensureVelocityTracker()V
  .registers 2
  .line 253
    iget-object v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    if-nez v0, :L0
  .line 254
    invoke-static { }, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->velocityTracker:Landroid/view/VelocityTracker;
  :L0
    return-void
.end method

.method canDragView(Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;)Z"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method final fling(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;IIF)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;IIF)Z"
    }
  .end annotation
  .registers 17
  .line 201
    iget-object v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->flingRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L0
  .line 202
    invoke-virtual { p2, v0 }, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z
    const/4 v0, 0
  .line 203
    iput-object v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->flingRunnable:Ljava/lang/Runnable;
  :L0
  .line 206
    iget-object v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->scroller:Landroid/widget/OverScroller;
    if-nez v0, :L1
  .line 207
    new-instance v0, Landroid/widget/OverScroller;
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->scroller:Landroid/widget/OverScroller;
  :L1
  .line 210
    iget-object v2, p0, Lcom/google/android/material/appbar/HeaderBehavior;->scroller:Landroid/widget/OverScroller;
  .line 212
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/HeaderBehavior;->getTopAndBottomOffset()I
    move-result v4
  .line 214
    invoke-static/range { p5 .. p5 }, Ljava/lang/Math;->round(F)I
    move-result v6
    const/4 v7, 0
    const/4 v8, 0
    const/4 v3, 0
    const/4 v5, 0
    move v9, p3
    move v10, p4
  .line 210
    invoke-virtual/range { v2 .. v10 }, Landroid/widget/OverScroller;->fling(IIIIIIII)V
  .line 220
    iget-object p3, p0, Lcom/google/android/material/appbar/HeaderBehavior;->scroller:Landroid/widget/OverScroller;
    invoke-virtual { p3 }, Landroid/widget/OverScroller;->computeScrollOffset()Z
    move-result p3
    if-eqz p3, :L2
  .line 221
    new-instance p3, Lcom/google/android/material/appbar/HeaderBehavior$FlingRunnable;
    invoke-direct { p3, p0, p1, p2 }, Lcom/google/android/material/appbar/HeaderBehavior$FlingRunnable;-><init>(Lcom/google/android/material/appbar/HeaderBehavior;Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)V
    iput-object p3, p0, Lcom/google/android/material/appbar/HeaderBehavior;->flingRunnable:Ljava/lang/Runnable;
  .line 222
    invoke-virtual { p2, p3 }, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V
    const/4 p1, 1
    return p1
  :L2
  .line 225
    invoke-virtual/range { p0 .. p2 }, Lcom/google/android/material/appbar/HeaderBehavior;->onFlingFinished(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)V
    const/4 p1, 0
    return p1
.end method

.method getMaxDragOffset(Landroid/view/View;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;)I"
    }
  .end annotation
  .registers 2
  .line 245
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result p1
    neg-int p1, p1
    return p1
.end method

.method getScrollRangeForDragFling(Landroid/view/View;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;)I"
    }
  .end annotation
  .registers 2
  .line 249
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result p1
    return p1
.end method

.method getTopBottomOffsetForScrollingSibling()I
  .registers 2
  .line 182
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/HeaderBehavior;->getTopAndBottomOffset()I
    move-result v0
    return v0
.end method

.method onFlingFinished(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;)V"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public onInterceptTouchEvent(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/MotionEvent;",
      ")Z"
    }
  .end annotation
  .registers 10
  .line 58
    iget v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->touchSlop:I
    if-gez v0, :L0
  .line 59
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v0
    iput v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->touchSlop:I
  :L0
  .line 63
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v1, 2
    const/4 v2, 1
    const/4 v3, -1
    const/4 v4, 0
    if-ne v0, v1, :L3
    iget-boolean v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->isBeingDragged:Z
    if-eqz v0, :L3
  .line 64
    iget v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->activePointerId:I
    if-ne v0, v3, :L1
    return v4
  :L1
  .line 68
    invoke-virtual { p3, v0 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v0
    if-ne v0, v3, :L2
    return v4
  :L2
  .line 73
    invoke-virtual { p3, v0 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v0
    float-to-int v0, v0
  .line 74
    iget v1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->lastMotionY:I
    sub-int v1, v0, v1
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
  .line 75
    iget v5, p0, Lcom/google/android/material/appbar/HeaderBehavior;->touchSlop:I
    if-le v1, v5, :L3
  .line 76
    iput v0, p0, Lcom/google/android/material/appbar/HeaderBehavior;->lastMotionY:I
    return v2
  :L3
  .line 81
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L6
  .line 82
    iput v3, p0, Lcom/google/android/material/appbar/HeaderBehavior;->activePointerId:I
  .line 84
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
  .line 85
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    float-to-int v1, v1
  .line 86
    invoke-virtual { p0, p2 }, Lcom/google/android/material/appbar/HeaderBehavior;->canDragView(Landroid/view/View;)Z
    move-result v3
    if-eqz v3, :L4
    invoke-virtual { p1, p2, v0, v1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->isPointInChildBounds(Landroid/view/View;II)Z
    move-result p1
    if-eqz p1, :L4
    move p1, v2
    goto :L5
  :L4
    move p1, v4
  :L5
    iput-boolean p1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->isBeingDragged:Z
    if-eqz p1, :L6
  .line 88
    iput v1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->lastMotionY:I
  .line 89
    invoke-virtual { p3, v4 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->activePointerId:I
  .line 90
    invoke-direct { p0 }, Lcom/google/android/material/appbar/HeaderBehavior;->ensureVelocityTracker()V
  .line 93
    iget-object p1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->scroller:Landroid/widget/OverScroller;
    if-eqz p1, :L6
    invoke-virtual { p1 }, Landroid/widget/OverScroller;->isFinished()Z
    move-result p1
    if-nez p1, :L6
  .line 94
    iget-object p1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->scroller:Landroid/widget/OverScroller;
    invoke-virtual { p1 }, Landroid/widget/OverScroller;->abortAnimation()V
    return v2
  :L6
  .line 100
    iget-object p1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    if-eqz p1, :L7
  .line 101
    invoke-virtual { p1, p3 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  :L7
    return v4
.end method

.method public onTouchEvent(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/MotionEvent;",
      ")Z"
    }
  .end annotation
  .registers 13
  .line 111
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    const/4 v6, -1
    const/4 v7, 1
    const/4 v8, 0
    if-eq v1, v7, :L6
    const/4 v3, 2
    if-eq v1, v3, :L3
    const/4 v2, 3
    if-eq v1, v2, :L7
    const/4 v2, 6
    if-eq v1, v2, :L0
    goto :L5
  :L0
  .line 125
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionIndex()I
    move-result v1
    if-nez v1, :L1
    move v1, v7
    goto :L2
  :L1
    move v1, v8
  :L2
  .line 126
    invoke-virtual { p3, v1 }, Landroid/view/MotionEvent;->getPointerId(I)I
    move-result v2
    iput v2, p0, Lcom/google/android/material/appbar/HeaderBehavior;->activePointerId:I
  .line 127
    invoke-virtual { p3, v1 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    const/high16 v2, 16128
    add-float/2addr v1, v2
    float-to-int v1, v1
    iput v1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->lastMotionY:I
    goto :L5
  :L3
  .line 113
    iget v1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->activePointerId:I
    invoke-virtual { p3, v1 }, Landroid/view/MotionEvent;->findPointerIndex(I)I
    move-result v1
    if-ne v1, v6, :L4
    return v8
  :L4
  .line 118
    invoke-virtual { p3, v1 }, Landroid/view/MotionEvent;->getY(I)F
    move-result v1
    float-to-int v1, v1
  .line 119
    iget v3, p0, Lcom/google/android/material/appbar/HeaderBehavior;->lastMotionY:I
    sub-int/2addr v3, v1
  .line 120
    iput v1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->lastMotionY:I
  .line 122
    invoke-virtual { p0, p2 }, Lcom/google/android/material/appbar/HeaderBehavior;->getMaxDragOffset(Landroid/view/View;)I
    move-result v4
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/appbar/HeaderBehavior;->scroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I
  :L5
    move v1, v8
    goto :L9
  :L6
  .line 130
    iget-object v1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    if-eqz v1, :L7
  .line 132
    invoke-virtual { v1, p3 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  .line 133
    iget-object v1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    const/16 v3, 1000
    invoke-virtual { v1, v3 }, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V
  .line 134
    iget-object v1, p0, Lcom/google/android/material/appbar/HeaderBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    iget v3, p0, Lcom/google/android/material/appbar/HeaderBehavior;->activePointerId:I
    invoke-virtual { v1, v3 }, Landroid/view/VelocityTracker;->getYVelocity(I)F
    move-result v5
  .line 135
    invoke-virtual { p0, p2 }, Lcom/google/android/material/appbar/HeaderBehavior;->getScrollRangeForDragFling(Landroid/view/View;)I
    move-result v1
    neg-int v3, v1
    const/4 v4, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/appbar/HeaderBehavior;->fling(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;IIF)Z
    move v1, v7
    goto :L8
  :L7
    move v1, v8
  :L8
  .line 140
    iput-boolean v8, p0, Lcom/google/android/material/appbar/HeaderBehavior;->isBeingDragged:Z
  .line 141
    iput v6, p0, Lcom/google/android/material/appbar/HeaderBehavior;->activePointerId:I
  .line 142
    iget-object v2, p0, Lcom/google/android/material/appbar/HeaderBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    if-eqz v2, :L9
  .line 143
    invoke-virtual { v2 }, Landroid/view/VelocityTracker;->recycle()V
    const/4 v2, 0
  .line 144
    iput-object v2, p0, Lcom/google/android/material/appbar/HeaderBehavior;->velocityTracker:Landroid/view/VelocityTracker;
  :L9
  .line 149
    iget-object v2, p0, Lcom/google/android/material/appbar/HeaderBehavior;->velocityTracker:Landroid/view/VelocityTracker;
    if-eqz v2, :L10
  .line 150
    invoke-virtual { v2, p3 }, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V
  :L10
  .line 153
    iget-boolean v2, p0, Lcom/google/android/material/appbar/HeaderBehavior;->isBeingDragged:Z
    if-nez v2, :L12
    if-eqz v1, :L11
    goto :L12
  :L11
    return v8
  :L12
    return v7
.end method

.method final scroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;III)I"
    }
  .end annotation
  .registers 13
  .line 190
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/HeaderBehavior;->getTopBottomOffsetForScrollingSibling()I
    move-result v0
    sub-int v4, v0, p3
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move v5, p4
    move v6, p5
  .line 187
    invoke-virtual/range { v1 .. v6 }, Lcom/google/android/material/appbar/HeaderBehavior;->setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I
    move-result p1
    return p1
.end method

.method setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;I)I"
    }
  .end annotation
  .registers 10
    const/high16 v4, -32768
    const v5, 2147483647
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p3
  .line 157
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/appbar/HeaderBehavior;->setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I
    move-result p1
    return p1
.end method

.method setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;III)I"
    }
  .end annotation
  .registers 6
  .line 163
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/HeaderBehavior;->getTopAndBottomOffset()I
    move-result p1
    if-eqz p4, :L0
    if-lt p1, p4, :L0
    if-gt p1, p5, :L0
  .line 169
    invoke-static { p3, p4, p5 }, Landroidx/core/math/MathUtils;->clamp(III)I
    move-result p2
    if-eq p1, p2, :L0
  .line 172
    invoke-virtual { p0, p2 }, Lcom/google/android/material/appbar/HeaderBehavior;->setTopAndBottomOffset(I)Z
    sub-int/2addr p1, p2
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method
