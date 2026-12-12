.class public Lcom/google/android/material/snackbar/BaseTransientBottomBar$BehaviorDelegate;
.super Ljava/lang/Object;
.source "BaseTransientBottomBar.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/snackbar/BaseTransientBottomBar;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "BehaviorDelegate"
.end annotation

.field private managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;

.method public constructor <init>(Lcom/google/android/material/behavior/SwipeDismissBehavior;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/behavior/SwipeDismissBehavior<",
      "*>;)V"
    }
  .end annotation
  .registers 3
  .line 1404
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const v0, 1036831949
  .line 1405
    invoke-virtual { p1, v0 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->setStartAlphaSwipeDistance(F)V
    const v0, 1058642330
  .line 1406
    invoke-virtual { p1, v0 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->setEndAlphaSwipeDistance(F)V
    const/4 v0, 0
  .line 1407
    invoke-virtual { p1, v0 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->setSwipeDirection(I)V
    return-void
.end method

.method public canSwipeDismissView(Landroid/view/View;)Z
  .registers 2
  .line 1416
    instance-of p1, p1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    return p1
.end method

.method public onInterceptTouchEvent(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/MotionEvent;)V
  .registers 5
  .line 1421
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-eqz v0, :L1
    const/4 p1, 1
    if-eq v0, p1, :L0
    const/4 p1, 3
    if-eq v0, p1, :L0
    goto :L2
  :L0
  .line 1431
    invoke-static { }, Lcom/google/android/material/snackbar/SnackbarManager;->getInstance()Lcom/google/android/material/snackbar/SnackbarManager;
    move-result-object p1
    iget-object p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$BehaviorDelegate;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    invoke-virtual { p1, p2 }, Lcom/google/android/material/snackbar/SnackbarManager;->restoreTimeoutIfPaused(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)V
    return-void
  :L1
  .line 1425
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
    invoke-virtual { p3 }, Landroid/view/MotionEvent;->getY()F
    move-result p3
    float-to-int p3, p3
    invoke-virtual { p1, p2, v0, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->isPointInChildBounds(Landroid/view/View;II)Z
    move-result p1
    if-eqz p1, :L2
  .line 1426
    invoke-static { }, Lcom/google/android/material/snackbar/SnackbarManager;->getInstance()Lcom/google/android/material/snackbar/SnackbarManager;
    move-result-object p1
    iget-object p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$BehaviorDelegate;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    invoke-virtual { p1, p2 }, Lcom/google/android/material/snackbar/SnackbarManager;->pauseTimeout(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)V
  :L2
    return-void
.end method

.method public setBaseTransientBottomBar(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/snackbar/BaseTransientBottomBar<",
      "*>;)V"
    }
  .end annotation
  .registers 2
  .line 1412
    iget-object p1, p1, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    iput-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$BehaviorDelegate;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    return-void
.end method
