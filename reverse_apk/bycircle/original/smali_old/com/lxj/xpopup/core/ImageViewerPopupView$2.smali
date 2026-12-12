.class Lcom/lxj/xpopup/core/ImageViewerPopupView$2;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "ImageViewerPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/ImageViewerPopupView;->animateShadowBg(I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

.field final synthetic val$endColor:I

.field final synthetic val$start:I

.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112,
      4112
    }
    names = {
      "this$0",
      "val$endColor",
      "val$start"
    }
  .end annotation
  .registers 4
  .line 215
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iput p2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->val$start:I
    iput p3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->val$endColor:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 6
  .line 218
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;
    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->argbEvaluator:Landroid/animation/ArgbEvaluator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedFraction()F
    move-result p1
    iget v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->val$start:I
  .line 219
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    iget v3, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$2;->val$endColor:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
  .line 218
    invoke-virtual { v1, p1, v2, v3 }, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/widget/PhotoViewContainer;->setBackgroundColor(I)V
    return-void
.end method
