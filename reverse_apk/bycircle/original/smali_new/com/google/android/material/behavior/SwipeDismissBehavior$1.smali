.class Lcom/google/android/material/behavior/SwipeDismissBehavior$1;
.super Landroidx/customview/widget/ViewDragHelper$Callback;
.source "SwipeDismissBehavior.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/behavior/SwipeDismissBehavior;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field private final static INVALID_POINTER_ID:I = -1

.field private activePointerId:I

.field private originalCapturedViewLeft:I

.field final synthetic this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;

.method constructor <init>(Lcom/google/android/material/behavior/SwipeDismissBehavior;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 237
    iput-object p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    invoke-direct { p0 }, Landroidx/customview/widget/ViewDragHelper$Callback;-><init>()V
    const/4 p1, -1
  .line 241
    iput p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->activePointerId:I
    return-void
.end method

.method private shouldDismiss(Landroid/view/View;F)Z
  .registers 9
    const/4 v0, 0
    cmpl-float v1, p2, v0
    const/4 v2, 0
    const/4 v3, 1
    if-eqz v1, :L10
  .line 304
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutDirection()I
    move-result p1
    if-ne p1, v3, :L0
    move p1, v3
    goto :L1
  :L0
    move p1, v2
  :L1
  .line 306
    iget-object v4, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget v4, v4, Lcom/google/android/material/behavior/SwipeDismissBehavior;->swipeDirection:I
    const/4 v5, 2
    if-ne v4, v5, :L2
    return v3
  :L2
  .line 309
    iget-object v4, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget v4, v4, Lcom/google/android/material/behavior/SwipeDismissBehavior;->swipeDirection:I
    if-nez v4, :L6
    if-eqz p1, :L4
    cmpg-float p1, p2, v0
    if-gez p1, :L3
    return v3
  :L3
    return v2
  :L4
    if-lez v1, :L5
    return v3
  :L5
    return v2
  :L6
  .line 313
    iget-object v4, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget v4, v4, Lcom/google/android/material/behavior/SwipeDismissBehavior;->swipeDirection:I
    if-ne v4, v3, :L9
    if-eqz p1, :L8
    if-lez v1, :L7
    return v3
  :L7
    return v2
  :L8
    cmpg-float p1, p2, v0
    if-gez p1, :L9
    return v3
  :L9
    return v2
  :L10
  .line 319
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p2
    iget v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    sub-int/2addr p2, v0
  .line 320
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
    int-to-float p1, p1
    iget-object v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget v0, v0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->dragDismissThreshold:F
    mul-float/2addr p1, v0
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
  .line 321
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    if-lt p2, p1, :L11
    return v3
  :L11
    return v2
.end method

.method public clampViewPositionHorizontal(Landroid/view/View;II)I
  .registers 6
  .line 334
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutDirection()I
    move-result p3
    const/4 v0, 1
    if-ne p3, v0, :L0
    move p3, v0
    goto :L1
  :L0
    const/4 p3, 0
  :L1
  .line 338
    iget-object v1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget v1, v1, Lcom/google/android/material/behavior/SwipeDismissBehavior;->swipeDirection:I
    if-nez v1, :L4
    if-eqz p3, :L2
  .line 340
    iget p3, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
    sub-int/2addr p3, p1
  .line 341
    iget p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    goto :L7
  :L2
  .line 343
    iget p3, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
  .line 344
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
  :L3
    add-int/2addr p1, p3
    goto :L7
  :L4
  .line 346
    iget-object v1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget v1, v1, Lcom/google/android/material/behavior/SwipeDismissBehavior;->swipeDirection:I
    if-ne v1, v0, :L6
    if-eqz p3, :L5
  .line 348
    iget p3, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
  .line 349
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
    goto :L3
  :L5
  .line 351
    iget p3, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
    sub-int/2addr p3, p1
  .line 352
    iget p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    goto :L7
  :L6
  .line 355
    iget p3, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
    sub-int/2addr p3, v0
  .line 356
    iget v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
    add-int/2addr p1, v0
  :L7
  .line 359
    invoke-static { p3, p2, p1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->clamp(III)I
    move-result p1
    return p1
.end method

.method public clampViewPositionVertical(Landroid/view/View;II)I
  .registers 4
  .line 364
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    return p1
.end method

.method public getViewHorizontalDragRange(Landroid/view/View;)I
  .registers 2
  .line 329
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
    return p1
.end method

.method public onViewCaptured(Landroid/view/View;I)V
  .registers 4
  .line 252
    iput p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->activePointerId:I
  .line 253
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p2
    iput p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
  .line 257
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    if-eqz p1, :L0
  .line 262
    iget-object p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    const/4 v0, 1
    invoke-static { p2, v0 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->access$002(Lcom/google/android/material/behavior/SwipeDismissBehavior;Z)Z
  .line 263
    invoke-interface { p1, v0 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  .line 264
    iget-object p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    const/4 p2, 0
    invoke-static { p1, p2 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->access$002(Lcom/google/android/material/behavior/SwipeDismissBehavior;Z)Z
  :L0
    return-void
.end method

.method public onViewDragStateChanged(I)V
  .registers 3
  .line 270
    iget-object v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget-object v0, v0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->listener:Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
    if-eqz v0, :L0
  .line 271
    iget-object v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget-object v0, v0, Lcom/google/android/material/behavior/SwipeDismissBehavior;->listener:Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
    invoke-interface { v0, p1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;->onDragStateChanged(I)V
  :L0
    return-void
.end method

.method public onViewPositionChanged(Landroid/view/View;IIII)V
  .registers 8
  .line 370
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p3
    int-to-float p3, p3
    iget-object p4, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget p4, p4, Lcom/google/android/material/behavior/SwipeDismissBehavior;->alphaStartSwipeDistance:F
    mul-float/2addr p3, p4
  .line 372
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p4
    int-to-float p4, p4
    iget-object p5, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget p5, p5, Lcom/google/android/material/behavior/SwipeDismissBehavior;->alphaEndSwipeDistance:F
    mul-float/2addr p4, p5
  .line 373
    iget p5, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    sub-int/2addr p2, p5
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    int-to-float p2, p2
    cmpg-float p5, p2, p3
    const/high16 v0, 16256
    if-gtz p5, :L0
  .line 376
    invoke-virtual { p1, v0 }, Landroid/view/View;->setAlpha(F)V
    return-void
  :L0
    cmpl-float p5, p2, p4
    const/4 v1, 0
    if-ltz p5, :L1
  .line 378
    invoke-virtual { p1, v1 }, Landroid/view/View;->setAlpha(F)V
    return-void
  :L1
  .line 381
    invoke-static { p3, p4, p2 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->fraction(FFF)F
    move-result p2
    sub-float p2, v0, p2
  .line 382
    invoke-static { v1, p2, v0 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->clamp(FFF)F
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/view/View;->setAlpha(F)V
    return-void
.end method

.method public onViewReleased(Landroid/view/View;FF)V
  .registers 6
    const/4 p3, -1
  .line 278
    iput p3, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->activePointerId:I
  .line 280
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p3
  .line 284
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->shouldDismiss(Landroid/view/View;F)Z
    move-result v0
    if-eqz v0, :L3
    const/4 v0, 0
    cmpg-float p2, p2, v0
    if-ltz p2, :L1
  .line 286
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result p2
    iget v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    if-ge p2, v0, :L0
    goto :L1
  :L0
    add-int/2addr v0, p3
    goto :L2
  :L1
  .line 287
    iget p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    sub-int v0, p2, p3
  :L2
    const/4 p2, 1
    goto :L4
  :L3
  .line 292
    iget v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->originalCapturedViewLeft:I
    const/4 p2, 0
  :L4
  .line 295
    iget-object p3, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget-object p3, p3, Lcom/google/android/material/behavior/SwipeDismissBehavior;->viewDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v1
    invoke-virtual { p3, v0, v1 }, Landroidx/customview/widget/ViewDragHelper;->settleCapturedViewAt(II)Z
    move-result p3
    if-eqz p3, :L5
  .line 296
    new-instance p3, Lcom/google/android/material/behavior/SwipeDismissBehavior$SettleRunnable;
    iget-object v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    invoke-direct { p3, v0, p1, p2 }, Lcom/google/android/material/behavior/SwipeDismissBehavior$SettleRunnable;-><init>(Lcom/google/android/material/behavior/SwipeDismissBehavior;Landroid/view/View;Z)V
    invoke-virtual { p1, p3 }, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V
    return-void
  :L5
    if-eqz p2, :L6
  .line 297
    iget-object p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget-object p2, p2, Lcom/google/android/material/behavior/SwipeDismissBehavior;->listener:Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
    if-eqz p2, :L6
  .line 298
    iget-object p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget-object p2, p2, Lcom/google/android/material/behavior/SwipeDismissBehavior;->listener:Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
    invoke-interface { p2, p1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;->onDismiss(Landroid/view/View;)V
  :L6
    return-void
.end method

.method public tryCaptureView(Landroid/view/View;I)Z
  .registers 5
  .line 246
    iget v0, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->activePointerId:I
    const/4 v1, -1
    if-eq v0, v1, :L0
    if-ne v0, p2, :L1
  :L0
    iget-object p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$1;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
  .line 247
    invoke-virtual { p2, p1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->canSwipeDismissView(Landroid/view/View;)Z
    move-result p1
    if-eqz p1, :L1
    const/4 p1, 1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method
