.class Lcom/previewlibrary/wight/SmoothImageView$4;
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
  .line 309
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$4;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 312
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
  .line 313
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$4;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-virtual { v0, p1 }, Lcom/previewlibrary/wight/SmoothImageView;->setScaleX(F)V
  .line 314
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$4;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-virtual { v0, p1 }, Lcom/previewlibrary/wight/SmoothImageView;->setScaleY(F)V
    return-void
.end method
