.class Lcom/lxj/xpopup/animator/PopupAnimator$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "PopupAnimator.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/animator/PopupAnimator;->observerAnimator(Landroid/view/ViewPropertyAnimator;)Landroid/view/ViewPropertyAnimator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/animator/PopupAnimator;

.method constructor <init>(Lcom/lxj/xpopup/animator/PopupAnimator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 55
    iput-object p1, p0, Lcom/lxj/xpopup/animator/PopupAnimator$2;->this$0:Lcom/lxj/xpopup/animator/PopupAnimator;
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
  .line 63
    invoke-super { p0, p1 }, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V
  .line 64
    iget-object p1, p0, Lcom/lxj/xpopup/animator/PopupAnimator$2;->this$0:Lcom/lxj/xpopup/animator/PopupAnimator;
    const/4 v0, 0
    iput-boolean v0, p1, Lcom/lxj/xpopup/animator/PopupAnimator;->animating:Z
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "animation"
    }
  .end annotation
  .registers 3
  .line 58
    invoke-super { p0, p1 }, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V
  .line 59
    iget-object p1, p0, Lcom/lxj/xpopup/animator/PopupAnimator$2;->this$0:Lcom/lxj/xpopup/animator/PopupAnimator;
    const/4 v0, 1
    iput-boolean v0, p1, Lcom/lxj/xpopup/animator/PopupAnimator;->animating:Z
    return-void
.end method
