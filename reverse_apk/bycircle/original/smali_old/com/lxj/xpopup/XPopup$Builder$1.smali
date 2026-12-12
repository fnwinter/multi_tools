.class Lcom/lxj/xpopup/XPopup$Builder$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "XPopup.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/XPopup$Builder;->watchView(Landroid/view/View;)Lcom/lxj/xpopup/XPopup$Builder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/XPopup$Builder;

.method constructor <init>(Lcom/lxj/xpopup/XPopup$Builder;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 252
    iput-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder$1;->this$0:Lcom/lxj/xpopup/XPopup$Builder;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "v",
      "event"
    }
  .end annotation
  .registers 5
  .line 255
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    if-nez p1, :L0
  .line 256
    iget-object p1, p0, Lcom/lxj/xpopup/XPopup$Builder$1;->this$0:Lcom/lxj/xpopup/XPopup$Builder;
    invoke-static { p1 }, Lcom/lxj/xpopup/XPopup$Builder;->access$000(Lcom/lxj/xpopup/XPopup$Builder;)Lcom/lxj/xpopup/core/PopupInfo;
    move-result-object p1
    new-instance v0, Landroid/graphics/PointF;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result p2
    invoke-direct { v0, v1, p2 }, Landroid/graphics/PointF;-><init>(FF)V
    iput-object v0, p1, Lcom/lxj/xpopup/core/PopupInfo;->touchPoint:Landroid/graphics/PointF;
  :L0
    const/4 p1, 0
    return p1
.end method
