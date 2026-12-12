.class Lcom/lxj/xpopup/core/ImageViewerPopupView$3$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ImageViewerPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;

.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$3;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 284
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$2;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 3
  .line 287
    invoke-super { p0, p1 }, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V
  .line 288
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$2;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$2;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;
    const/4 v0, 4
    invoke-virtual { p1, v0 }, Landroid/view/View;->setVisibility(I)V
  :L0
    return-void
.end method
