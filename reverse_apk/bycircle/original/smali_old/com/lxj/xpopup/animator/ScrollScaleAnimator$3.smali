.class Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "ScrollScaleAnimator.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->animateDismiss()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/animator/ScrollScaleAnimator;

.method constructor <init>(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 148
    iput-object p1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;->this$0:Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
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
  .registers 8
  .line 151
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedFraction()F
    move-result p1
  .line 152
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;->this$0:Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
    iget-object v0, v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    const/high16 v1, 16256
    sub-float/2addr v1, p1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 153
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;->this$0:Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
    iget-object v0, v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v2, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;->this$0:Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
    invoke-static { v2 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->access$300(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)Landroid/animation/IntEvaluator;
    move-result-object v2
    const/4 v3, 0
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    iget-object v4, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;->this$0:Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
    invoke-static { v4 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->access$100(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v2, p1, v3, v4 }, Landroid/animation/IntEvaluator;->evaluate(FLjava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    iget-object v4, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;->this$0:Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
  .line 154
    invoke-static { v4 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->access$300(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)Landroid/animation/IntEvaluator;
    move-result-object v4
    iget-object v5, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;->this$0:Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
    invoke-static { v5 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->access$200(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)I
    move-result v5
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual { v4, p1, v3, v5 }, Landroid/animation/IntEvaluator;->evaluate(FLjava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  .line 153
    invoke-virtual { v0, v2, p1 }, Landroid/view/View;->scrollTo(II)V
  .line 155
    iget-object p1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;->this$0:Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
    invoke-static { p1, v1 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->access$400(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;F)V
    return-void
.end method
