.class Lcom/yalantis/ucrop/view/OverlayView$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "OverlayView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/yalantis/ucrop/view/OverlayView;->smoothToCenter()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/yalantis/ucrop/view/OverlayView;

.method constructor <init>(Lcom/yalantis/ucrop/view/OverlayView;)V
  .registers 2
  .line 632
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView$1;->this$0:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
  .line 635
    iget-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView$1;->this$0:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-static { p1 }, Lcom/yalantis/ucrop/view/OverlayView;->access$000(Lcom/yalantis/ucrop/view/OverlayView;)Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;
    move-result-object p1
    if-eqz p1, :L0
  .line 636
    iget-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView$1;->this$0:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-static { p1 }, Lcom/yalantis/ucrop/view/OverlayView;->access$000(Lcom/yalantis/ucrop/view/OverlayView;)Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;
    move-result-object p1
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView$1;->this$0:Lcom/yalantis/ucrop/view/OverlayView;
    invoke-static { v0 }, Lcom/yalantis/ucrop/view/OverlayView;->access$100(Lcom/yalantis/ucrop/view/OverlayView;)Landroid/graphics/RectF;
    move-result-object v0
    invoke-interface { p1, v0 }, Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;->onCropRectUpdated(Landroid/graphics/RectF;)V
  :L0
    return-void
.end method
