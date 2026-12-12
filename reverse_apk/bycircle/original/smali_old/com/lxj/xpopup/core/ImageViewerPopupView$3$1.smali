.class Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;
.super Landroidx/transition/TransitionListenerAdapter;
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
  .line 254
    iput-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    invoke-direct { p0 }, Landroidx/transition/TransitionListenerAdapter;-><init>()V
    return-void
.end method

.method public onTransitionEnd(Landroidx/transition/Transition;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "transition"
    }
  .end annotation
  .registers 4
  .line 262
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;
    const/high16 v0, 16256
    invoke-virtual { p1, v0 }, Lcom/lxj/xpopup/widget/HackyViewPager;->setScaleX(F)V
  .line 263
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->pager:Lcom/lxj/xpopup/widget/HackyViewPager;
    invoke-virtual { p1, v0 }, Lcom/lxj/xpopup/widget/HackyViewPager;->setScaleY(F)V
  .line 264
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { p1, v0 }, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleX(F)V
  .line 265
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { p1, v0 }, Lcom/lxj/xpopup/photoview/PhotoView;->setScaleY(F)V
  .line 266
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->placeholderView:Lcom/lxj/xpopup/widget/BlankView;
    const/4 v0, 4
    invoke-virtual { p1, v0 }, Lcom/lxj/xpopup/widget/BlankView;->setVisibility(I)V
  .line 267
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Lcom/lxj/xpopup/photoview/PhotoView;->setTranslationX(F)V
  .line 268
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->top:I
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Lcom/lxj/xpopup/photoview/PhotoView;->setTranslationY(F)V
  .line 269
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    iget-object v0, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    iget-object v1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object v1, v1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->rect:Landroid/graphics/Rect;
    invoke-virtual { v1 }, Landroid/graphics/Rect;->height()I
    move-result v1
    invoke-static { p1, v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->setWidthHeight(Landroid/view/View;II)V
    return-void
.end method

.method public onTransitionStart(Landroidx/transition/Transition;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "transition"
    }
  .end annotation
  .registers 2
  .line 257
    invoke-super { p0, p1 }, Landroidx/transition/TransitionListenerAdapter;->onTransitionStart(Landroidx/transition/Transition;)V
  .line 258
    iget-object p1, p0, Lcom/lxj/xpopup/core/ImageViewerPopupView$3$1;->this$1:Lcom/lxj/xpopup/core/ImageViewerPopupView$3;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView$3;->this$0:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/ImageViewerPopupView;->doAfterDismiss()V
    return-void
.end method
