.class public Lcom/google/android/material/behavior/SwipeDismissBehavior;
.super Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
.source "SwipeDismissBehavior.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;,
    Lcom/google/android/material/behavior/SwipeDismissBehavior$SettleRunnable;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<V:",
    "Landroid/view/View;",
    ">",
    "Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<",
    "TV;>;"
  }
.end annotation

.field private final static DEFAULT_ALPHA_END_DISTANCE:F = 0.5F

.field private final static DEFAULT_ALPHA_START_DISTANCE:F = 0.0F

.field private final static DEFAULT_DRAG_DISMISS_THRESHOLD:F = 0.5F

.field public final static STATE_DRAGGING:I = 1

.field public final static STATE_IDLE:I = 0

.field public final static STATE_SETTLING:I = 2

.field public final static SWIPE_DIRECTION_ANY:I = 2

.field public final static SWIPE_DIRECTION_END_TO_START:I = 1

.field public final static SWIPE_DIRECTION_START_TO_END:I

.field alphaEndSwipeDistance:F

.field alphaStartSwipeDistance:F

.field private final dragCallback:Landroidx/customview/widget/ViewDragHelper$Callback;

.field dragDismissThreshold:F

.field private interceptingEvents:Z

.field listener:Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;

.field private requestingDisallowInterceptTouchEvent:Z

.field private sensitivity:F

.field private sensitivitySet:Z

.field swipeDirection:I

.field viewDragHelper:Landroidx/customview/widget/ViewDragHelper;

.method public constructor <init>()V
  .registers 3
  .line 43
    invoke-direct { p0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;-><init>()V
    const/4 v0, 0
  .line 90
    iput v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->sensitivity:F
    const/4 v1, 2
  .line 93
    iput v1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->swipeDirection:I
    const/high16 v1, 16128
  .line 94
    iput v1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->dragDismissThreshold:F
  .line 95
    iput v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->alphaStartSwipeDistance:F
  .line 96
    iput v1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->alphaEndSwipeDistance:F
  .line 236
    new-instance v0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;
    invoke-direct { v0, p0 }, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;-><init>(Lcom/google/android/material/behavior/SwipeDismissBehavior;)V
    iput-object v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->dragCallback:Landroidx/customview/widget/ViewDragHelper$Callback;
    return-void
.end method

.method static synthetic access$002(Lcom/google/android/material/behavior/SwipeDismissBehavior;Z)Z
  .registers 2
  .line 43
    iput-boolean p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->requestingDisallowInterceptTouchEvent:Z
    return p1
.end method

.method static clamp(FFF)F
  .registers 3
  .line 447
    invoke-static { p0, p1 }, Ljava/lang/Math;->max(FF)F
    move-result p0
    invoke-static { p0, p2 }, Ljava/lang/Math;->min(FF)F
    move-result p0
    return p0
.end method

.method static clamp(III)I
  .registers 3
  .line 451
    invoke-static { p0, p1 }, Ljava/lang/Math;->max(II)I
    move-result p0
    invoke-static { p0, p2 }, Ljava/lang/Math;->min(II)I
    move-result p0
    return p0
.end method

.method private ensureViewDragHelper(Landroid/view/ViewGroup;)V
  .registers 4
  .line 388
    iget-object v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    if-nez v0, :L2
  .line 390
    iget-boolean v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->sensitivitySet:Z
    if-eqz v0, :L0
  .line 391
    iget v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->sensitivity:F
    iget-object v1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->dragCallback:Landroidx/customview/widget/ViewDragHelper$Callback;
    invoke-static { p1, v0, v1 }, Landroidx/customview/widget/ViewDragHelper;->create(Landroid/view/ViewGroup;FLandroidx/customview/widget/ViewDragHelper$Callback;)Landroidx/customview/widget/ViewDragHelper;
    move-result-object p1
    goto :L1
  :L0
  .line 392
    iget-object v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->dragCallback:Landroidx/customview/widget/ViewDragHelper$Callback;
    invoke-static { p1, v0 }, Landroidx/customview/widget/ViewDragHelper;->create(Landroid/view/ViewGroup;Landroidx/customview/widget/ViewDragHelper$Callback;)Landroidx/customview/widget/ViewDragHelper;
    move-result-object p1
  :L1
    iput-object p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
  :L2
    return-void
.end method

.method static fraction(FFF)F
  .registers 3
    sub-float/2addr p2, p0
    sub-float/2addr p1, p0
    div-float/2addr p2, p1
    return p2
.end method

.method private updateAccessibilityActions(Landroid/view/View;)V
  .registers 5
    const/high16 v0, 16
  .line 418
    invoke-static { p1, v0 }, Landroidx/core/view/ViewCompat;->removeAccessibilityAction(Landroid/view/View;I)V
  .line 419
    invoke-virtual { p0, p1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->canSwipeDismissView(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 420
    sget-object v0, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_DISMISS:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    new-instance v1, Lcom/google/android/material/behavior/SwipeDismissBehavior$2;
    invoke-direct { v1, p0 }, Lcom/google/android/material/behavior/SwipeDismissBehavior$2;-><init>(Lcom/google/android/material/behavior/SwipeDismissBehavior;)V
    const/4 v2, 0
    invoke-static { p1, v0, v2, v1 }, Landroidx/core/view/ViewCompat;->replaceAccessibilityAction(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;Ljava/lang/CharSequence;Landroidx/core/view/accessibility/AccessibilityViewCommand;)V
  :L0
    return-void
.end method

.method public canSwipeDismissView(Landroid/view/View;)Z
  .registers 2
    const/4 p1, 1
    return p1
.end method

.method public getDragState()I
  .registers 2
  .line 461
    iget-object v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroidx/customview/widget/ViewDragHelper;->getViewDragState()I
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getListener()Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
  .registers 2
  .line 124
    iget-object v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->listener:Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
    return-object v0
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
  .registers 8
  .line 190
    iget-boolean v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->interceptingEvents:Z
  .line 192
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v1
    const/4 v2, 1
    const/4 v3, 0
    if-eqz v1, :L1
    if-eq v1, v2, :L0
    const/4 p2, 3
    if-eq v1, p2, :L0
    goto :L2
  :L0
  .line 201
    iput-boolean v3, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->interceptingEvents:Z
    goto :L2
  :L1
  .line 195
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    float-to-int v1, v1
    invoke-virtual { p1, p2, v0, v1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->isPointInChildBounds(Landroid/view/View;II)Z
    move-result v0
    iput-boolean v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->interceptingEvents:Z
  :L2
    if-eqz v0, :L5
  .line 206
    invoke-direct { p0, p1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->ensureViewDragHelper(Landroid/view/ViewGroup;)V
  .line 207
    iget-boolean p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->requestingDisallowInterceptTouchEvent:Z
    if-nez p1, :L3
    iget-object p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
  .line 208
    invoke-virtual { p1, p3 }, Landroidx/customview/widget/ViewDragHelper;->shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-eqz p1, :L3
    goto :L4
  :L3
    move v2, v3
  :L4
    return v2
  :L5
    return v3
.end method

.method public onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;I)Z"
    }
  .end annotation
  .registers 4
  .line 179
    invoke-super { p0, p1, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
    move-result p1
  .line 180
    invoke-virtual { p2 }, Landroid/view/View;->getImportantForAccessibility()I
    move-result p3
    if-nez p3, :L0
    const/4 p3, 1
  .line 181
    invoke-virtual { p2, p3 }, Landroid/view/View;->setImportantForAccessibility(I)V
  .line 182
    invoke-direct { p0, p2 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->updateAccessibilityActions(Landroid/view/View;)V
  :L0
    return p1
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
  .registers 4
  .line 215
    iget-object p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    if-eqz p1, :L2
  .line 217
    iget-boolean p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->requestingDisallowInterceptTouchEvent:Z
    if-eqz p1, :L0
  .line 218
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result p1
    const/4 p2, 3
    if-eq p1, p2, :L1
  :L0
  .line 219
    iget-object p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { p1, p3 }, Landroidx/customview/widget/ViewDragHelper;->processTouchEvent(Landroid/view/MotionEvent;)V
  :L1
    const/4 p1, 1
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method public setDragDismissDistance(F)V
  .registers 4
    const/4 v0, 0
    const/high16 v1, 16256
  .line 143
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->clamp(FFF)F
    move-result p1
    iput p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->dragDismissThreshold:F
    return-void
.end method

.method public setEndAlphaSwipeDistance(F)V
  .registers 4
    const/4 v0, 0
    const/high16 v1, 16256
  .line 161
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->clamp(FFF)F
    move-result p1
    iput p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->alphaEndSwipeDistance:F
    return-void
.end method

.method public setListener(Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;)V
  .registers 2
  .line 118
    iput-object p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->listener:Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
    return-void
.end method

.method public setSensitivity(F)V
  .registers 2
  .line 172
    iput p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->sensitivity:F
    const/4 p1, 1
  .line 173
    iput-boolean p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->sensitivitySet:Z
    return-void
.end method

.method public setStartAlphaSwipeDistance(F)V
  .registers 4
    const/4 v0, 0
    const/high16 v1, 16256
  .line 152
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->clamp(FFF)F
    move-result p1
    iput p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->alphaStartSwipeDistance:F
    return-void
.end method

.method public setSwipeDirection(I)V
  .registers 2
  .line 134
    iput p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->swipeDirection:I
    return-void
.end method
