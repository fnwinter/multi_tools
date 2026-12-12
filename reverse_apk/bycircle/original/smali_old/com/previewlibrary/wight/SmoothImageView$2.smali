.class Lcom/previewlibrary/wight/SmoothImageView$2;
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

.field startValue:I

.field final synthetic this$0:Lcom/previewlibrary/wight/SmoothImageView;

.method constructor <init>(Lcom/previewlibrary/wight/SmoothImageView;)V
  .registers 2
  .line 285
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$2;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 p1, 0
  .line 286
    iput p1, p0, Lcom/previewlibrary/wight/SmoothImageView$2;->startValue:I
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .line 290
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  .line 291
    iget v0, p0, Lcom/previewlibrary/wight/SmoothImageView$2;->startValue:I
    if-eqz v0, :L0
  .line 292
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView$2;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    sub-int v0, p1, v0
    invoke-virtual { v1, v0 }, Lcom/previewlibrary/wight/SmoothImageView;->offsetLeftAndRight(I)V
  :L0
  .line 294
    iput p1, p0, Lcom/previewlibrary/wight/SmoothImageView$2;->startValue:I
    return-void
.end method
