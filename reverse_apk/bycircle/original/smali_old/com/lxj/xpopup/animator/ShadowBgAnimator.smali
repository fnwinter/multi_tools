.class public Lcom/lxj/xpopup/animator/ShadowBgAnimator;
.super Lcom/lxj/xpopup/animator/PopupAnimator;
.source "ShadowBgAnimator.java"

.field public argbEvaluator:Landroid/animation/ArgbEvaluator;

.field public isZeroDuration:Z

.field public shadowColor:I

.field public startColor:I

.method public constructor <init>()V
  .registers 2
  .line 22
    invoke-direct { p0 }, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>()V
  .line 14
    new-instance v0, Landroid/animation/ArgbEvaluator;
    invoke-direct { v0 }, Landroid/animation/ArgbEvaluator;-><init>()V
    iput-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->argbEvaluator:Landroid/animation/ArgbEvaluator;
    const/4 v0, 0
  .line 15
    iput v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I
  .line 16
    iput-boolean v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->isZeroDuration:Z
    return-void
.end method

.method public constructor <init>(Landroid/view/View;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "target",
      "animationDuration",
      "shadowColor"
    }
  .end annotation
  .registers 4
  .line 19
    invoke-direct { p0, p1, p2 }, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>(Landroid/view/View;I)V
  .line 14
    new-instance p1, Landroid/animation/ArgbEvaluator;
    invoke-direct { p1 }, Landroid/animation/ArgbEvaluator;-><init>()V
    iput-object p1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->argbEvaluator:Landroid/animation/ArgbEvaluator;
    const/4 p1, 0
  .line 15
    iput p1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I
  .line 16
    iput-boolean p1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->isZeroDuration:Z
  .line 20
    iput p3, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->shadowColor:I
    return-void
.end method

.method public animateDismiss()V
  .registers 4
  .line 43
    iget-boolean v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->animating:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 44
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->argbEvaluator:Landroid/animation/ArgbEvaluator;
    iget v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->shadowColor:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    iget v2, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v1, v2 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 45
    new-instance v1, Lcom/lxj/xpopup/animator/ShadowBgAnimator$2;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/animator/ShadowBgAnimator$2;-><init>(Lcom/lxj/xpopup/animator/ShadowBgAnimator;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 51
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->observerAnimator(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .line 52
    new-instance v1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v1 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 53
    iget-boolean v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->isZeroDuration:Z
    if-eqz v1, :L1
    const-wide/16 v1, 0
    goto :L2
  :L1
    iget v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->animationDuration:I
    int-to-long v1, v1
  :L2
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method public animateShow()V
  .registers 4
  .line 30
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->argbEvaluator:Landroid/animation/ArgbEvaluator;
    iget v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    iget v2, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->shadowColor:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v1, v2 }, [Ljava/lang/Object;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 31
    new-instance v1, Lcom/lxj/xpopup/animator/ShadowBgAnimator$1;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/animator/ShadowBgAnimator$1;-><init>(Lcom/lxj/xpopup/animator/ShadowBgAnimator;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 37
    new-instance v1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v1 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 38
    iget-boolean v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->isZeroDuration:Z
    if-eqz v1, :L0
    const-wide/16 v1, 0
    goto :L1
  :L0
    iget v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->animationDuration:I
    int-to-long v1, v1
  :L1
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method public applyColorValue(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "val"
    }
  .end annotation
  .registers 3
  .line 57
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->targetView:Landroid/view/View;
    invoke-virtual { p0, p1 }, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->calculateBgColor(F)I
    move-result p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/view/View;->setBackgroundColor(I)V
    return-void
.end method

.method public calculateBgColor(F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fraction"
    }
  .end annotation
  .registers 5
  .line 61
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->argbEvaluator:Landroid/animation/ArgbEvaluator;
    iget v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    iget v2, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->shadowColor:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v0, p1, v1, v2 }, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    return p1
.end method

.method public initAnimator()V
  .registers 3
  .line 25
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
    return-void
.end method
