.class Lcom/google/android/material/behavior/SwipeDismissBehavior$2;
.super Ljava/lang/Object;
.implements Landroidx/core/view/accessibility/AccessibilityViewCommand;
.source "SwipeDismissBehavior.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/behavior/SwipeDismissBehavior;->updateAccessibilityActions(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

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
  .line 424
    iput-object p1, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$2;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public perform(Landroid/view/View;Landroidx/core/view/accessibility/AccessibilityViewCommand$CommandArguments;)Z
  .registers 5
  .line 427
    iget-object p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$2;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    invoke-virtual { p2, p1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->canSwipeDismissView(Landroid/view/View;)Z
    move-result p2
    const/4 v0, 0
    if-eqz p2, :L6
  .line 428
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutDirection()I
    move-result p2
    const/4 v1, 1
    if-ne p2, v1, :L0
    move v0, v1
  :L0
  .line 429
    iget-object p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$2;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget p2, p2, Lcom/google/android/material/behavior/SwipeDismissBehavior;->swipeDirection:I
    if-nez p2, :L1
    if-nez v0, :L2
  :L1
    iget-object p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$2;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget p2, p2, Lcom/google/android/material/behavior/SwipeDismissBehavior;->swipeDirection:I
    if-ne p2, v1, :L3
    if-nez v0, :L3
  :L2
  .line 432
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p2
    neg-int p2, p2
    goto :L4
  :L3
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p2
  :L4
  .line 433
    invoke-static { p1, p2 }, Landroidx/core/view/ViewCompat;->offsetLeftAndRight(Landroid/view/View;I)V
    const/4 p2, 0
  .line 434
    invoke-virtual { p1, p2 }, Landroid/view/View;->setAlpha(F)V
  .line 435
    iget-object p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$2;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget-object p2, p2, Lcom/google/android/material/behavior/SwipeDismissBehavior;->listener:Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
    if-eqz p2, :L5
  .line 436
    iget-object p2, p0, Lcom/google/android/material/behavior/SwipeDismissBehavior$2;->this$0:Lcom/google/android/material/behavior/SwipeDismissBehavior;
    iget-object p2, p2, Lcom/google/android/material/behavior/SwipeDismissBehavior;->listener:Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;
    invoke-interface { p2, p1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;->onDismiss(Landroid/view/View;)V
  :L5
    return v1
  :L6
    return v0
.end method
