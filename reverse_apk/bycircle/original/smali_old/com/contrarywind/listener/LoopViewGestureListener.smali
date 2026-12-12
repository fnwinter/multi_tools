.class public final Lcom/contrarywind/listener/LoopViewGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "LoopViewGestureListener.java"

.field private final wheelView:Lcom/contrarywind/view/WheelView;

.method public constructor <init>(Lcom/contrarywind/view/WheelView;)V
  .registers 2
  .line 16
    invoke-direct { p0 }, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V
  .line 17
    iput-object p1, p0, Lcom/contrarywind/listener/LoopViewGestureListener;->wheelView:Lcom/contrarywind/view/WheelView;
    return-void
.end method

.method public final onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
  .registers 5
  .line 22
    iget-object p1, p0, Lcom/contrarywind/listener/LoopViewGestureListener;->wheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1, p4 }, Lcom/contrarywind/view/WheelView;->scrollBy(F)V
    const/4 p1, 1
    return p1
.end method
