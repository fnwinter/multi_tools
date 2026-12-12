.class Lcom/luck/picture/lib/photoview/PhotoViewAttacher$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "PhotoViewAttacher.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/luck/picture/lib/photoview/PhotoViewAttacher;-><init>(Landroid/widget/ImageView;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;

.method constructor <init>(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)V
  .registers 2
  .line 159
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$2;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-direct { p0 }, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V
    return-void
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
  .registers 8
  .line 172
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$2;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1500(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnSingleFlingListener;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L2
  .line 173
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$2;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getScale()F
    move-result v0
    const/high16 v2, 16256
    cmpl-float v0, v0, v2
    if-lez v0, :L0
    return v1
  :L0
  .line 176
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    const/4 v2, 1
    if-gt v0, v2, :L2
  .line 177
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    if-le v0, v2, :L1
    goto :L2
  :L1
  .line 180
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$2;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1500(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnSingleFlingListener;
    move-result-object v0
    invoke-interface { v0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/photoview/OnSingleFlingListener;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    move-result p1
    return p1
  :L2
    return v1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
  .registers 3
  .line 164
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$2;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;
    move-result-object p1
    if-eqz p1, :L0
  .line 165
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$2;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;
    move-result-object p1
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$2;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-interface { p1, v0 }, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z
  :L0
    return-void
.end method
