.class public final Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DslTabLayout.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2;->invoke()Landroidx/core/view/GestureDetectorCompat;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J*\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0008H\u0016J*\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u00082\u0006\u0010\u000c\u001a\u00020\u0008H\u0016\u00a8\u0006\r"
  }
  d2 = {
    "com/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1",
    "Landroid/view/GestureDetector$SimpleOnGestureListener;",
    "onFling",
    "",
    "e1",
    "Landroid/view/MotionEvent;",
    "e2",
    "velocityX",
    "",
    "velocityY",
    "onScroll",
    "distanceX",
    "distanceY",
    "TabLayout_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/angcyo/tablayout/DslTabLayout;

.method constructor <init>(Lcom/angcyo/tablayout/DslTabLayout;)V
  .registers 2
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
  .line 1492
    invoke-direct { p0 }, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V
    return-void
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
  .registers 5
    const-string p1, "e2"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1499
    iget-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslTabLayout;->isHorizontal()Z
    move-result p1
    if-eqz p1, :L0
  .line 1500
    invoke-static { p3 }, Ljava/lang/Math;->abs(F)F
    move-result p1
  .line 1501
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayout;->get_minFlingVelocity()I
    move-result p2
    int-to-float p2, p2
    cmpl-float p1, p1, p2
    if-lez p1, :L1
  .line 1502
    iget-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p1, p3 }, Lcom/angcyo/tablayout/DslTabLayout;->onFlingChange(F)V
    goto :L1
  :L0
  .line 1505
    invoke-static { p4 }, Ljava/lang/Math;->abs(F)F
    move-result p1
  .line 1506
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayout;->get_minFlingVelocity()I
    move-result p2
    int-to-float p2, p2
    cmpl-float p1, p1, p2
    if-lez p1, :L1
  .line 1507
    iget-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p1, p4 }, Lcom/angcyo/tablayout/DslTabLayout;->onFlingChange(F)V
  :L1
    const/4 p1, 1
    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
  .registers 5
    const-string p1, "e2"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 1521
    iget-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslTabLayout;->isHorizontal()Z
    move-result p1
    if-eqz p1, :L0
  .line 1522
    invoke-static { p3 }, Ljava/lang/Math;->abs(F)F
    move-result p1
  .line 1523
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayout;->get_touchSlop()I
    move-result p2
    int-to-float p2, p2
    cmpl-float p1, p1, p2
    if-lez p1, :L1
  .line 1524
    iget-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p1, p3 }, Lcom/angcyo/tablayout/DslTabLayout;->onScrollChange(F)Z
    move-result p1
    goto :L2
  :L0
  .line 1527
    invoke-static { p4 }, Ljava/lang/Math;->abs(F)F
    move-result p1
  .line 1528
    iget-object p2, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayout;->get_touchSlop()I
    move-result p2
    int-to-float p2, p2
    cmpl-float p1, p1, p2
    if-lez p1, :L1
  .line 1529
    iget-object p1, p0, Lcom/angcyo/tablayout/DslTabLayout$_gestureDetector$2$1;->this$0:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p1, p4 }, Lcom/angcyo/tablayout/DslTabLayout;->onScrollChange(F)Z
    move-result p1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    return p1
.end method
