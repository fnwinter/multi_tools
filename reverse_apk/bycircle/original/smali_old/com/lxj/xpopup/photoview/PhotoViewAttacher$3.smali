.class Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;
.super Ljava/lang/Object;
.implements Landroid/view/GestureDetector$OnDoubleTapListener;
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
  .line 207
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ev"
    }
  .end annotation
  .catch Ljava/lang/ArrayIndexOutOfBoundsException; { :L0 .. :L3 } :L3
  .registers 6
    const/4 v0, 1
  :L0
  .line 241
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F
    move-result v1
  .line 242
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
  .line 243
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
  .line 244
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v3 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMediumScale()F
    move-result v3
    cmpg-float v3, v1, v3
    if-gez v3, :L1
  .line 245
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMediumScale()F
    move-result v3
    invoke-virtual { v1, v3, v2, p1, v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FFFZ)V
    goto :L3
  :L1
  .line 246
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v3 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMediumScale()F
    move-result v3
    cmpl-float v3, v1, v3
    if-ltz v3, :L2
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v3 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMaximumScale()F
    move-result v3
    cmpg-float v1, v1, v3
    if-gez v1, :L2
  .line 247
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMaximumScale()F
    move-result v3
    invoke-virtual { v1, v3, v2, p1, v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FFFZ)V
    goto :L3
  :L2
  .line 249
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getMinimumScale()F
    move-result v3
    invoke-virtual { v1, v3, v2, p1, v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FFFZ)V
  :L3
    return v0
.end method

.method public onDoubleTapEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "e"
    }
  .end annotation
  .registers 2
    const/4 p1, 1
    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "e"
    }
  .end annotation
  .registers 6
  .line 210
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnClickListener;
    move-result-object v0
    if-eqz v0, :L0
  .line 211
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$1900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnClickListener;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-interface { v0, v1 }, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V
  :L0
  .line 213
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;
    move-result-object v0
  .line 214
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
  .line 215
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v2 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewTapListener;
    move-result-object v2
    if-eqz v2, :L1
  .line 216
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v2 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewTapListener;
    move-result-object v2
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v3 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v3
    invoke-interface { v2, v3, v1, p1 }, Lcom/lxj/xpopup/photoview/OnViewTapListener;->onViewTap(Landroid/view/View;FF)V
  :L1
    if-eqz v0, :L4
  .line 220
    invoke-virtual { v0, v1, p1 }, Landroid/graphics/RectF;->contains(FF)Z
    move-result v2
    if-eqz v2, :L3
  .line 221
    iget v2, v0, Landroid/graphics/RectF;->left:F
    sub-float/2addr v1, v2
  .line 222
    invoke-virtual { v0 }, Landroid/graphics/RectF;->width()F
    move-result v2
    div-float/2addr v1, v2
  .line 223
    iget v2, v0, Landroid/graphics/RectF;->top:F
    sub-float/2addr p1, v2
  .line 224
    invoke-virtual { v0 }, Landroid/graphics/RectF;->height()F
    move-result v0
    div-float/2addr p1, v0
  .line 225
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnPhotoTapListener;
    move-result-object v0
    if-eqz v0, :L2
  .line 226
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnPhotoTapListener;
    move-result-object v0
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v2 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v2
    invoke-interface { v0, v2, v1, p1 }, Lcom/lxj/xpopup/photoview/OnPhotoTapListener;->onPhotoTap(Landroid/widget/ImageView;FF)V
  :L2
    const/4 p1, 1
    return p1
  :L3
  .line 230
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;
    move-result-object p1
    if-eqz p1, :L4
  .line 231
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;
    move-result-object p1
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-interface { p1, v0 }, Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;->onOutsidePhotoTap(Landroid/widget/ImageView;)V
  :L4
    const/4 p1, 0
    return p1
.end method
