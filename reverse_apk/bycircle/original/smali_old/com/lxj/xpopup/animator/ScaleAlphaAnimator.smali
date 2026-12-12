.class public Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;
.super Lcom/lxj/xpopup/animator/PopupAnimator;
.source "ScaleAlphaAnimator.java"

.field startScale:F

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
  .line 14
    invoke-direct { p0, p1, p2, p3 }, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
    const p1, 1064514355
  .line 17
    iput p1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->startScale:F
    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;)V
  .registers 1
  .line 12
    invoke-direct { p0 }, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->applyPivot()V
    return-void
.end method

.method private applyPivot()V
  .registers 4
  .line 37
    sget-object v0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$3;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L4
    const/4 v1, 2
    const/4 v2, 0
    if-eq v0, v1, :L3
    const/4 v1, 3
    if-eq v0, v1, :L2
    const/4 v1, 4
    if-eq v0, v1, :L1
    const/4 v1, 5
    if-eq v0, v1, :L0
    goto :L5
  :L0
  .line 55
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
    goto :L5
  :L1
  .line 51
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, v2 }, Landroid/view/View;->setPivotX(F)V
  .line 52
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
    goto :L5
  :L2
  .line 47
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 48
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, v2 }, Landroid/view/View;->setPivotY(F)V
    goto :L5
  :L3
  .line 43
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, v2 }, Landroid/view/View;->setPivotX(F)V
  .line 44
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, v2 }, Landroid/view/View;->setPivotY(F)V
    goto :L5
  :L4
  .line 39
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    int-to-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 40
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
  :L5
    return-void
.end method

.method public animateDismiss()V
  .registers 4
  .line 78
    iget-boolean v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->animating:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 79
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    iget v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->animationDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v1 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
  .line 80
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 79
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->observerAnimator(Landroid/view/ViewPropertyAnimator;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 82
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method public animateShow()V
  .registers 3
  .line 64
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    new-instance v1, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$2;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$2;-><init>(Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public initAnimator()V
  .registers 3
  .line 20
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleX(F)V
  .line 21
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleY(F)V
  .line 22
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 25
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;->targetView:Landroid/view/View;
    new-instance v1, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$1;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/animator/ScaleAlphaAnimator$1;-><init>(Lcom/lxj/xpopup/animator/ScaleAlphaAnimator;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method
