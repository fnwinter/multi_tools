.class final Lcom/lxj/xpopup/XPopup$1;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "XPopup.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/XPopup;->fixLongClick(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 140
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
  .registers 6
  .line 143
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    if-nez v0, :L0
  .line 144
    new-instance v0, Landroid/graphics/PointF;
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawX()F
    move-result v1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getRawY()F
    move-result v2
    invoke-direct { v0, v1, v2 }, Landroid/graphics/PointF;-><init>(FF)V
    sput-object v0, Lcom/lxj/xpopup/XPopup;->longClickPoint:Landroid/graphics/PointF;
  :L0
  .line 146
    const-string/jumbo v0, "xpopup"
    invoke-virtual { p1 }, Landroid/view/View;->getTag()Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L1
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const/4 v2, 2
    if-ne v0, v2, :L1
  .line 148
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    invoke-interface { v0, v1 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L1
  .line 150
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result p2
    const/4 v0, 0
    if-ne p2, v1, :L2
  .line 152
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p2
    invoke-interface { p2, v0 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
    const/4 p2, 0
  .line 153
    invoke-virtual { p1, p2 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  :L2
    return v0
.end method
