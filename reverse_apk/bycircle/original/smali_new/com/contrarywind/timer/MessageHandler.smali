.class public final Lcom/contrarywind/timer/MessageHandler;
.super Landroid/os/Handler;
.source "MessageHandler.java"

.field public final static WHAT_INVALIDATE_LOOP_VIEW:I = 1000

.field public final static WHAT_ITEM_SELECTED:I = 3000

.field public final static WHAT_SMOOTH_SCROLL:I = 2000

.field private final wheelView:Lcom/contrarywind/view/WheelView;

.method public constructor <init>(Lcom/contrarywind/view/WheelView;)V
  .registers 2
  .line 21
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
  .line 22
    iput-object p1, p0, Lcom/contrarywind/timer/MessageHandler;->wheelView:Lcom/contrarywind/view/WheelView;
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)V
  .registers 3
  .line 27
    iget p1, p1, Landroid/os/Message;->what:I
    const/16 v0, 1000
    if-eq p1, v0, :L2
    const/16 v0, 2000
    if-eq p1, v0, :L1
    const/16 v0, 3000
    if-eq p1, v0, :L0
    return-void
  :L0
  .line 37
    iget-object p1, p0, Lcom/contrarywind/timer/MessageHandler;->wheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1 }, Lcom/contrarywind/view/WheelView;->onItemSelected()V
    return-void
  :L1
  .line 33
    iget-object p1, p0, Lcom/contrarywind/timer/MessageHandler;->wheelView:Lcom/contrarywind/view/WheelView;
    sget-object v0, Lcom/contrarywind/view/WheelView$ACTION;->FLING:Lcom/contrarywind/view/WheelView$ACTION;
    invoke-virtual { p1, v0 }, Lcom/contrarywind/view/WheelView;->smoothScroll(Lcom/contrarywind/view/WheelView$ACTION;)V
    return-void
  :L2
  .line 29
    iget-object p1, p0, Lcom/contrarywind/timer/MessageHandler;->wheelView:Lcom/contrarywind/view/WheelView;
    invoke-virtual { p1 }, Lcom/contrarywind/view/WheelView;->invalidate()V
    return-void
.end method
