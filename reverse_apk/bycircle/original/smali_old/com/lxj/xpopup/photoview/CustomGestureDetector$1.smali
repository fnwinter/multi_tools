.class Lcom/lxj/xpopup/photoview/CustomGestureDetector$1;
.super Ljava/lang/Object;
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;
.source "CustomGestureDetector.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/photoview/CustomGestureDetector;-><init>(Landroid/content/Context;Lcom/lxj/xpopup/photoview/OnGestureListener;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

.method constructor <init>(Lcom/lxj/xpopup/photoview/CustomGestureDetector;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 50
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector$1;->this$0:Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onScale(Landroid/view/ScaleGestureDetector;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "detector"
    }
  .end annotation
  .registers 5
  .line 54
    invoke-virtual { p1 }, Landroid/view/ScaleGestureDetector;->getScaleFactor()F
    move-result v0
  .line 55
    invoke-static { v0 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v1
    if-nez v1, :L2
    invoke-static { v0 }, Ljava/lang/Float;->isInfinite(F)Z
    move-result v1
    if-eqz v1, :L0
    goto :L2
  :L0
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-ltz v1, :L1
  .line 58
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/CustomGestureDetector$1;->this$0:Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->access$000(Lcom/lxj/xpopup/photoview/CustomGestureDetector;)Lcom/lxj/xpopup/photoview/OnGestureListener;
    move-result-object v1
  .line 59
    invoke-virtual { p1 }, Landroid/view/ScaleGestureDetector;->getFocusX()F
    move-result v2
    invoke-virtual { p1 }, Landroid/view/ScaleGestureDetector;->getFocusY()F
    move-result p1
  .line 58
    invoke-interface { v1, v0, v2, p1 }, Lcom/lxj/xpopup/photoview/OnGestureListener;->onScale(FFF)V
  :L1
    const/4 p1, 1
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "detector"
    }
  .end annotation
  .registers 2
    const/4 p1, 1
    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "detector"
    }
  .end annotation
  .registers 2
    return-void
.end method
