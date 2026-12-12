.class public Lcom/lxj/xpopup/animator/EmptyAnimator;
.super Lcom/lxj/xpopup/animator/PopupAnimator;
.source "EmptyAnimator.java"

.method public constructor <init>(Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "target",
      "animationDuration"
    }
  .end annotation
  .registers 3
  .line 11
    invoke-direct { p0, p1, p2 }, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>(Landroid/view/View;I)V
    return-void
.end method

.method public animateDismiss()V
  .registers 4
  .line 26
    iget-boolean v0, p0, Lcom/lxj/xpopup/animator/EmptyAnimator;->animating:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 27
    iget-object v0, p0, Lcom/lxj/xpopup/animator/EmptyAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/EmptyAnimator;->animationDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/animator/EmptyAnimator;->observerAnimator(Landroid/view/ViewPropertyAnimator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 28
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method public animateShow()V
  .registers 4
  .line 20
    iget-object v0, p0, Lcom/lxj/xpopup/animator/EmptyAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 16256
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/EmptyAnimator;->animationDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 21
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method public initAnimator()V
  .registers 3
  .line 15
    iget-object v0, p0, Lcom/lxj/xpopup/animator/EmptyAnimator;->targetView:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
    return-void
.end method
