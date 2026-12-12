.class public Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;
.super Lcom/lxj/xpopup/animator/PopupAnimator;
.source "TranslateAlphaAnimator.java"

.field private defTranslationX:F

.field private defTranslationY:F

.field private startTranslationX:F

.field private startTranslationY:F

.method public constructor <init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "target",
      "animationDuration",
      "popupAnimation"
    }
  .end annotation
  .registers 4
  .line 17
    invoke-direct { p0, p1, p2, p3 }, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
    return-void
.end method

.method private applyTranslation()V
  .registers 3
  .line 33
    sget-object v0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator$1;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-eq v0, v1, :L1
    const/4 v1, 4
    if-eq v0, v1, :L0
    goto :L4
  :L0
  .line 44
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
    goto :L4
  :L1
  .line 41
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
    goto :L4
  :L2
  .line 38
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    neg-int v1, v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
    goto :L4
  :L3
  .line 35
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    neg-int v1, v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  :L4
    return-void
.end method

.method public animateDismiss()V
  .registers 4
  .line 60
    iget-boolean v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->animating:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 61
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->startTranslationX:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->startTranslationY:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v1 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
  .line 62
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->animationDuration:I
    int-to-long v1, v1
  .line 63
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 64
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 61
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->observerAnimator(Landroid/view/ViewPropertyAnimator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 65
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method public animateShow()V
  .registers 4
  .line 51
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->defTranslationX:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->defTranslationY:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 16256
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v1 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
  .line 52
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->animationDuration:I
    int-to-long v1, v1
  .line 53
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 54
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 55
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method public initAnimator()V
  .registers 3
  .line 22
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationX()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->defTranslationX:F
  .line 23
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->defTranslationY:F
  .line 25
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 27
    invoke-direct { p0 }, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->applyTranslation()V
  .line 28
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationX()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->startTranslationX:F
  .line 29
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAlphaAnimator;->startTranslationY:F
    return-void
.end method
