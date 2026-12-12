.class Lcom/lxj/xpopup/core/ImageViewerPopupView$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "ImageViewerPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/core/ImageViewerPopupView;->doShowAnimation()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;

.method constructor <init>(Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 180
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 5
  .line 183
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/photoview/PhotoView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
    new-instance v1, Landroidx/transition/TransitionSet;
    invoke-direct { v1 }, Landroidx/transition/TransitionSet;-><init>()V
    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
  .line 184
    invoke-virtual { v2 }, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getAnimationDuration()I
    move-result v2
    int-to-long v2, v2
    invoke-virtual { v1, v2, v3 }, Landroidx/transition/TransitionSet;->setDuration(J)Landroidx/transition/TransitionSet;
    move-result-object v1
    new-instance v2, Landroidx/transition/ChangeBounds;
    invoke-direct { v2 }, Landroidx/transition/ChangeBounds;-><init>()V
  .line 185
    invoke-virtual { v1, v2 }, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;
    move-result-object v1
    new-instance v2, Landroidx/transition/ChangeTransform;
    invoke-direct { v2 }, Landroidx/transition/ChangeTransform;-><init>()V
  .line 186
    invoke-virtual { v1, v2 }, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;
    move-result-object v1
    new-instance v2, Landroidx/transition/ChangeImageTransform;
    invoke-direct { v2 }, Landroidx/transition/ChangeImageTransform;-><init>()V
  .line 187
    invoke-virtual { v1, v2 }, Landroidx/transition/TransitionSet;->addTransition(Landroidx/transition/Transition;)Landroidx/transition/TransitionSet;
    move-result-object v1
    new-instance v2, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v2 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
  .line 188
    invoke-virtual { v1, v2 }, Landroidx/transition/TransitionSet;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroidx/transition/TransitionSet;
    move-result-object v1
    new-instance v2, Lcom/lxj/xpopup/core/ImageViewerPopupView$1$1;
    invoke-direct { v2, p0 }, Lcom/lxj/xpopup/core/ImageViewerPopupView$1$1;-><init>(Lcom/lxj/xpopup/core/ImageViewerPopupView$1;)V
  .line 189
    invoke-virtual { v1, v2 }, Landroidx/transition/TransitionSet;->addListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/TransitionSet;
    move-result-object v1
  .line 183
    invoke-static { v0, v1 }, Landroidx/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroidx/transition/Transition;)V
  .line 198
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/photoview/PhotoView;->setTranslationY(F)V
  .line 199
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/photoview/PhotoView;->setTranslationX(F)V
  .line 200
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 201
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/widget/PhotoViewContainer;->getWidth()I
    move-result v1
    iget-object v2, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v2, v2, Lcom/lxj/xpopup/core/ImageViewerPopupView;->photoViewContainer:Lcom/lxj/xpopup/widget/PhotoViewContainer;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/widget/PhotoViewContainer;->getHeight()I
    move-result v2
    invoke-static { v0, v1, v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->setWidthHeight(Landroid/view/View;II)V
  .line 204
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget v1, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->bgColor:I
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/core/ImageViewerPopupView;->access$100(Lcom/lxj/xpopup/core/ImageViewerPopupView;I)V
  .line 205
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;
    if-eqz v0, :L0
  .line 206
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->customView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 16256
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$1;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getAnimationDuration()I
    move-result v1
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L0
    return-void
.end method
