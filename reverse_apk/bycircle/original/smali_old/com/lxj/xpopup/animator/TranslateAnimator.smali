.class public Lcom/lxj/xpopup/animator/TranslateAnimator;
.super Lcom/lxj/xpopup/animator/PopupAnimator;
.source "TranslateAnimator.java"

.field public endTranslationX:F

.field public endTranslationY:F

.field public startTranslationX:F

.field public startTranslationY:F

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
  .line 18
    invoke-direct { p0, p1, p2, p3 }, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
    return-void
.end method

.method private applyTranslation()V
  .registers 4
  .line 34
    sget-object v0, Lcom/lxj/xpopup/animator/TranslateAnimator$1;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;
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
  .line 45
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    iget-object v2, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getTop()I
    move-result v2
    sub-int/2addr v1, v2
    int-to-float v1, v1
    iget-object v2, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getTranslationY()F
    move-result v2
    add-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
    goto :L4
  :L1
  .line 42
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    iget-object v2, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getLeft()I
    move-result v2
    sub-int/2addr v1, v2
    int-to-float v1, v1
    iget-object v2, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getTranslationX()F
    move-result v2
    add-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
    goto :L4
  :L2
  .line 39
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v1
    neg-int v1, v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getTranslationY()F
    move-result v2
    add-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationY(F)V
    goto :L4
  :L3
  .line 36
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getRight()I
    move-result v1
    neg-int v1, v1
    int-to-float v1, v1
    iget-object v2, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getTranslationX()F
    move-result v2
    add-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTranslationX(F)V
  :L4
    return-void
.end method

.method public animateDismiss()V
  .registers 6
  .line 72
    iget-boolean v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->animating:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 74
    sget-object v0, Lcom/lxj/xpopup/animator/TranslateAnimator$1;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L4
    const/4 v1, 2
    if-eq v0, v1, :L3
    const/4 v1, 3
    if-eq v0, v1, :L2
    const/4 v1, 4
    if-eq v0, v1, :L1
    const/4 v0, 0
    goto :L5
  :L1
  .line 88
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v1
    sub-int/2addr v0, v1
    int-to-float v0, v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationY:F
  .line 89
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationY:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    goto :L5
  :L2
  .line 84
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v1
    sub-int/2addr v0, v1
    int-to-float v0, v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationX:F
  .line 85
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationX:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    goto :L5
  :L3
  .line 80
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
    neg-int v0, v0
    int-to-float v0, v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationY:F
  .line 81
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationY:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    goto :L5
  :L4
  .line 76
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getRight()I
    move-result v0
    neg-int v0, v0
    int-to-float v0, v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationX:F
  .line 77
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationX:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  :L5
    if-eqz v0, :L6
  .line 93
    new-instance v1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v1 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->animationDuration:I
    int-to-double v1, v1
    const-wide v3, 4605380978949069210L
    mul-double/2addr v1, v3
    double-to-long v1, v1
  .line 94
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 95
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 93
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/animator/TranslateAnimator;->observerAnimator(Landroid/view/ViewPropertyAnimator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 96
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L6
    return-void
.end method

.method public animateShow()V
  .registers 4
  .line 53
    sget-object v0, Lcom/lxj/xpopup/animator/TranslateAnimator$1;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v1, 2
    if-eq v0, v1, :L0
    const/4 v1, 3
    if-eq v0, v1, :L1
    const/4 v1, 4
    if-eq v0, v1, :L0
    const/4 v0, 0
    goto :L2
  :L0
  .line 60
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->endTranslationY:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    goto :L2
  :L1
  .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->endTranslationX:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  :L2
    if-eqz v0, :L3
  .line 63
    new-instance v1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v1 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->animationDuration:I
    int-to-long v1, v1
  .line 64
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 65
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 66
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L3
  .line 67
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "start: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getTranslationY()F
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "  endy: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->endTranslationY:F
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "part"
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public initAnimator()V
  .registers 2
  .line 23
    iget-boolean v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->hasInit:Z
    if-nez v0, :L0
  .line 24
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationX()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->endTranslationX:F
  .line 25
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->endTranslationY:F
  .line 27
    invoke-direct { p0 }, Lcom/lxj/xpopup/animator/TranslateAnimator;->applyTranslation()V
  .line 28
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationX()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationX:F
  .line 29
    iget-object v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/TranslateAnimator;->startTranslationY:F
  :L0
    return-void
.end method
