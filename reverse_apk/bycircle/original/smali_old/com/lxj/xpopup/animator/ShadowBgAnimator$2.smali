.class Lcom/lxj/xpopup/animator/ShadowBgAnimator$2;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "ShadowBgAnimator.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/animator/ShadowBgAnimator;->animateDismiss()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/animator/ShadowBgAnimator;

.method constructor <init>(Lcom/lxj/xpopup/animator/ShadowBgAnimator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 45
    iput-object p1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator$2;->this$0:Lcom/lxj/xpopup/animator/ShadowBgAnimator;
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
  .registers 3
  .line 48
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator$2;->this$0:Lcom/lxj/xpopup/animator/ShadowBgAnimator;
    iget-object v0, v0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->targetView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/view/View;->setBackgroundColor(I)V
    return-void
.end method
