.class Lcom/ltwoo/estep/view/SwipeRevealLayout$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SwipeRevealLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/view/SwipeRevealLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field hasDisallowed:Z

.field final synthetic this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;

.method constructor <init>(Lcom/ltwoo/estep/view/SwipeRevealLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 767
    iput-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-direct { p0 }, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V
    const/4 p1, 0
  .line 768
    iput-boolean p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->hasDisallowed:Z
    return-void
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "e"
    }
  .end annotation
  .registers 3
  .line 772
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    const/4 v0, 0
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmIsScrolling(Lcom/ltwoo/estep/view/SwipeRevealLayout;Z)V
  .line 773
    iput-boolean v0, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->hasDisallowed:Z
    const/4 p1, 1
    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "e1",
      "e2",
      "velocityX",
      "velocityY"
    }
  .end annotation
  .registers 5
  .line 779
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    const/4 p2, 1
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmIsScrolling(Lcom/ltwoo/estep/view/SwipeRevealLayout;Z)V
    const/4 p1, 0
    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "e1",
      "e2",
      "distanceX",
      "distanceY"
    }
  .end annotation
  .registers 5
  .line 785
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    const/4 p2, 1
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fputmIsScrolling(Lcom/ltwoo/estep/view/SwipeRevealLayout;Z)V
  .line 787
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    const/4 p3, 0
    if-eqz p1, :L4
  .line 790
    iget-boolean p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->hasDisallowed:Z
    if-nez p1, :L3
  .line 791
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$mgetDistToClosestEdge(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p1
    iget-object p4, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-static { p4 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->\u002d$$Nest$fgetmMinDistRequestDisallowParent(Lcom/ltwoo/estep/view/SwipeRevealLayout;)I
    move-result p4
    if-lt p1, p4, :L0
    move p1, p2
    goto :L1
  :L0
    move p1, p3
  :L1
    if-eqz p1, :L2
  .line 793
    iput-boolean p2, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->hasDisallowed:Z
  :L2
    move p2, p1
  :L3
  .line 801
    iget-object p1, p0, Lcom/ltwoo/estep/view/SwipeRevealLayout$1;->this$0:Lcom/ltwoo/estep/view/SwipeRevealLayout;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/view/SwipeRevealLayout;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    invoke-interface { p1, p2 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L4
    return p3
.end method
