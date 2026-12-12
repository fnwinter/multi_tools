.class Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "PhotoViewAttacher.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/photoview/PhotoViewAttacher;-><init>(Landroid/widget/ImageView;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

.method constructor <init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 182
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-direct { p0 }, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V
    return-void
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
  .registers 8
  .line 194
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnSingleFlingListener;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L2
  .line 195
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F
    move-result v0
    invoke-static { }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1700()F
    move-result v2
    cmpl-float v0, v0, v2
    if-lez v0, :L0
    return v1
  :L0
  .line 198
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    invoke-static { }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1800()I
    move-result v2
    if-gt v0, v2, :L2
  .line 199
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    invoke-static { }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1800()I
    move-result v2
    if-le v0, v2, :L1
    goto :L2
  :L1
  .line 202
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnSingleFlingListener;
    move-result-object v0
    invoke-interface { v0, p1, p2, p3, p4 }, Lcom/lxj/xpopup/photoview/OnSingleFlingListener;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    move-result p1
    return p1
  :L2
    return v1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "e"
    }
  .end annotation
  .registers 3
  .line 186
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;
    move-result-object p1
    if-eqz p1, :L0
  .line 187
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;
    move-result-object p1
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-interface { p1, v0 }, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z
  :L0
    return-void
.end method
