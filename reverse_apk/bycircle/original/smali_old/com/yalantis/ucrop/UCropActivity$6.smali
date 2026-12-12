.class Lcom/yalantis/ucrop/UCropActivity$6;
.super Ljava/lang/Object;
.implements Lcom/yalantis/ucrop/view/widget/HorizontalProgressWheelView$ScrollingListener;
.source "UCropActivity.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/yalantis/ucrop/UCropActivity;->setupScaleWidget()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/yalantis/ucrop/UCropActivity;

.method constructor <init>(Lcom/yalantis/ucrop/UCropActivity;)V
  .registers 2
  .line 566
    iput-object p1, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onScroll(FF)V
  .registers 7
    const/4 p2, 0
    cmpl-float p2, p1, p2
    const v0, 1181376512
    if-lez p2, :L0
  .line 570
    iget-object p2, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { p2 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object p2
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v1 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getCurrentScale()F
    move-result v1
    iget-object v2, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
  .line 571
    invoke-static { v2 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getMaxScale()F
    move-result v2
    iget-object v3, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v3 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getMinScale()F
    move-result v3
    sub-float/2addr v2, v3
    div-float/2addr v2, v0
    mul-float/2addr p1, v2
    add-float/2addr v1, p1
  .line 570
    invoke-virtual { p2, v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->zoomInImage(F)V
    goto :L1
  :L0
  .line 573
    iget-object p2, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { p2 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object p2
    iget-object v1, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v1 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getCurrentScale()F
    move-result v1
    iget-object v2, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
  .line 574
    invoke-static { v2 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getMaxScale()F
    move-result v2
    iget-object v3, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v3 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->getMinScale()F
    move-result v3
    sub-float/2addr v2, v3
    div-float/2addr v2, v0
    mul-float/2addr p1, v2
    add-float/2addr v1, p1
  .line 573
    invoke-virtual { p2, v1 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->zoomOutImage(F)V
  :L1
    return-void
.end method

.method public onScrollEnd()V
  .registers 2
  .line 580
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->setImageToWrapCropBounds()V
    return-void
.end method

.method public onScrollStart()V
  .registers 2
  .line 585
    iget-object v0, p0, Lcom/yalantis/ucrop/UCropActivity$6;->this$0:Lcom/yalantis/ucrop/UCropActivity;
    invoke-static { v0 }, Lcom/yalantis/ucrop/UCropActivity;->access$500(Lcom/yalantis/ucrop/UCropActivity;)Lcom/yalantis/ucrop/view/GestureCropImageView;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/GestureCropImageView;->cancelAllAnimations()V
    return-void
.end method
