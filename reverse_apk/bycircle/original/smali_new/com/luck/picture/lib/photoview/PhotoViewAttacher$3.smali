.class Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;
.super Ljava/lang/Object;
.implements Landroid/view/GestureDetector$OnDoubleTapListener;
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
  .line 185
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
  .catch Ljava/lang/ArrayIndexOutOfBoundsException; { :L0 .. :L3 } :L3
  .registers 6
    const/4 v0, 1
  :L0
  .line 219
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getScale()F
    move-result v1
  .line 220
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
  .line 221
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
  .line 222
    iget-object v3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getMediumScale()F
    move-result v3
    cmpg-float v3, v1, v3
    if-gez v3, :L1
  .line 223
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getMediumScale()F
    move-result v3
    invoke-virtual { v1, v3, v2, p1, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setScale(FFFZ)V
    goto :L3
  :L1
  .line 224
    iget-object v3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getMediumScale()F
    move-result v3
    cmpl-float v3, v1, v3
    if-ltz v3, :L2
    iget-object v3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getMaximumScale()F
    move-result v3
    cmpg-float v1, v1, v3
    if-gez v1, :L2
  .line 225
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getMaximumScale()F
    move-result v3
    invoke-virtual { v1, v3, v2, p1, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setScale(FFFZ)V
    goto :L3
  :L2
  .line 227
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getMinimumScale()F
    move-result v3
    invoke-virtual { v1, v3, v2, p1, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setScale(FFFZ)V
  :L3
    return v0
.end method

.method public onDoubleTapEvent(Landroid/view/MotionEvent;)Z
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
  .registers 6
  .line 188
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1600(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/view/View$OnClickListener;
    move-result-object v0
    if-eqz v0, :L0
  .line 189
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1600(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/view/View$OnClickListener;
    move-result-object v0
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v1
    invoke-interface { v0, v1 }, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V
  :L0
  .line 191
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;
    move-result-object v0
  .line 192
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
  .line 193
    iget-object v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1700(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnViewTapListener;
    move-result-object v2
    if-eqz v2, :L1
  .line 194
    iget-object v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1700(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnViewTapListener;
    move-result-object v2
    iget-object v3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v3 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v3
    invoke-interface { v2, v3, v1, p1 }, Lcom/luck/picture/lib/photoview/OnViewTapListener;->onViewTap(Landroid/view/View;FF)V
  :L1
    if-eqz v0, :L4
  .line 198
    invoke-virtual { v0, v1, p1 }, Landroid/graphics/RectF;->contains(FF)Z
    move-result v2
    if-eqz v2, :L3
  .line 199
    iget v2, v0, Landroid/graphics/RectF;->left:F
    sub-float/2addr v1, v2
  .line 200
    invoke-virtual { v0 }, Landroid/graphics/RectF;->width()F
    move-result v2
    div-float/2addr v1, v2
  .line 201
    iget v2, v0, Landroid/graphics/RectF;->top:F
    sub-float/2addr p1, v2
  .line 202
    invoke-virtual { v0 }, Landroid/graphics/RectF;->height()F
    move-result v0
    div-float/2addr p1, v0
  .line 203
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1800(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnPhotoTapListener;
    move-result-object v0
    if-eqz v0, :L2
  .line 204
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1800(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnPhotoTapListener;
    move-result-object v0
    iget-object v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v2
    invoke-interface { v0, v2, v1, p1 }, Lcom/luck/picture/lib/photoview/OnPhotoTapListener;->onPhotoTap(Landroid/widget/ImageView;FF)V
  :L2
    const/4 p1, 1
    return p1
  :L3
  .line 208
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1900(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnOutsidePhotoTapListener;
    move-result-object p1
    if-eqz p1, :L4
  .line 209
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$1900(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnOutsidePhotoTapListener;
    move-result-object p1
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;->this$0:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-interface { p1, v0 }, Lcom/luck/picture/lib/photoview/OnOutsidePhotoTapListener;->onOutsidePhotoTap(Landroid/widget/ImageView;)V
  :L4
    const/4 p1, 0
    return p1
.end method
