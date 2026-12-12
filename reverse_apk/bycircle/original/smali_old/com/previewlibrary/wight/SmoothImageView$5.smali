.class Lcom/previewlibrary/wight/SmoothImageView$5;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "SmoothImageView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/previewlibrary/wight/SmoothImageView;->startTransform()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/previewlibrary/wight/SmoothImageView;

.method constructor <init>(Lcom/previewlibrary/wight/SmoothImageView;)V
  .registers 2
  .line 391
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$5;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .line 394
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$5;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { v0 }, Lcom/previewlibrary/wight/SmoothImageView;->access$100(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
    const-string v1, "animAlpha"
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->alpha:I
  .line 395
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$5;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { v0 }, Lcom/previewlibrary/wight/SmoothImageView;->access$100(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
    const-string v1, "animScale"
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
  .line 396
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$5;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { v0 }, Lcom/previewlibrary/wight/SmoothImageView;->access$100(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
    const-string v1, "animLeft"
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->left:F
  .line 397
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$5;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { v0 }, Lcom/previewlibrary/wight/SmoothImageView;->access$100(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
    const-string v1, "animTop"
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
  .line 398
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$5;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { v0 }, Lcom/previewlibrary/wight/SmoothImageView;->access$100(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
    const-string v1, "animWidth"
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->width:F
  .line 399
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView$5;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-static { v0 }, Lcom/previewlibrary/wight/SmoothImageView;->access$100(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
    const-string v1, "animHeight"
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->getAnimatedValue(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    iput p1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
  .line 400
    iget-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView$5;->this$0:Lcom/previewlibrary/wight/SmoothImageView;
    invoke-virtual { p1 }, Lcom/previewlibrary/wight/SmoothImageView;->invalidate()V
    return-void
.end method
