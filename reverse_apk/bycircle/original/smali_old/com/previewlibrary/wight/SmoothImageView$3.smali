.class Lcom/previewlibrary/wight/SmoothImageView$3;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "SmoothImageView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/wight/SmoothImageView;->moveToOldPosition()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/wight/SmoothImageView;

.method constructor <init>(Lcom/previewlibrary/wight/SmoothImageView;)V
  .registers 2
  .line 299
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$3;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 302
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$3;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { v0 }, Lcom/previewlibrary/wight/SmoothImageView;->access$000(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;
    move-result-object v0
    if-eqz v0, :L0
  .line 303
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$3;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { v0 }, Lcom/previewlibrary/wight/SmoothImageView;->access$000(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;
    move-result-object v0
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    invoke-interface { v0, p1 }, Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;->onAlphaChange(I)V
  :L0
    return-void
.end method
