.class Lcom/yalantis/ucrop/UCropFragment$6;
.super Ljava/lang/Object;
.implements Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView$ScrollingListener;
.source "UCropFragment.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/yalantis/ucrop/UCropFragment;->setupScaleWidget(Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/yalantis/ucrop/UCropFragment;

.method constructor <init>(Lcom/yalantis/ucrop/UCropFragment;)V
  .registers 2
  .line 441
    iput-object p1, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onScroll(FF)V
  .registers 7
    const/4 p2, 0
    cmpl-float p2, p1, p2
    const v0, 1181376512
    if-lez p2, :L0
  .line 445
    iget-object p2, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { p2 }, Lcom/yalantis/ucrop/UCropFragment;->access$500(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object p2
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v1 }, Lcom/yalantis/ucrop/UCropFragment;->access$500(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getCurrentScale()F
    move-result v1
    iget-object v2, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
  .line 446
    invoke-static { v2 }, Lcom/yalantis/ucrop/UCropFragment;->access$500(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getMaxScale()F
    move-result v2
    iget-object v3, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v3 }, Lcom/yalantis/ucrop/UCropFragment;->access$500(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getMinScale()F
    move-result v3
    sub-float/2addr v2, v3
    div-float/2addr v2, v0
    mul-float/2addr p1, v2
    add-float/2addr v1, p1
  .line 445
    invoke-virtual { p2, v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->zoomInImage(F)V
    goto :L1
  :L0
  .line 448
    iget-object p2, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { p2 }, Lcom/yalantis/ucrop/UCropFragment;->access$500(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object p2
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v1 }, Lcom/yalantis/ucrop/UCropFragment;->access$500(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getCurrentScale()F
    move-result v1
    iget-object v2, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
  .line 449
    invoke-static { v2 }, Lcom/yalantis/ucrop/UCropFragment;->access$500(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getMaxScale()F
    move-result v2
    iget-object v3, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v3 }, Lcom/yalantis/ucrop/UCropFragment;->access$500(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getMinScale()F
    move-result v3
    sub-float/2addr v2, v3
    div-float/2addr v2, v0
    mul-float/2addr p1, v2
    add-float/2addr v1, p1
  .line 448
    invoke-virtual { p2, v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->zoomOutImage(F)V
  :L1
    return-void
.end method

.method public onScrollEnd()V
  .registers 2
  .line 455
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropFragment;->access$500(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setImageToWrapCropBounds()V
    return-void
.end method

.method public onScrollStart()V
  .registers 2
  .line 460
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropFragment$6;->this$0:Lcom/yalantis/ucrop/UCropFragment;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropFragment;->access$500(Lcom/yalantis/ucrop/UCropFragment;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->cancelAllAnimations()V
    return-void
.end method
