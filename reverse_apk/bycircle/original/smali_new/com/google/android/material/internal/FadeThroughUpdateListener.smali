.class public Lcom/google/android/material/internal/FadeThroughUpdateListener;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "FadeThroughUpdateListener.java"

.field private final alphas:[F

.field private final fadeInView:Landroid/view/View;

.field private final fadeOutView:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;Landroid/view/View;)V
  .registers 3
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    iput-object p1, p0, Lcom/google/android/material/internal/FadeThroughUpdateListener;->fadeOutView:Landroid/view/View;
  .line 42
    iput-object p2, p0, Lcom/google/android/material/internal/FadeThroughUpdateListener;->fadeInView:Landroid/view/View;
    const/4 p1, 2
  .line 43
    new-array p1, p1, [F
    iput-object p1, p0, Lcom/google/android/material/internal/FadeThroughUpdateListener;->alphas:[F
    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 4
  .line 48
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
  .line 49
    iget-object v0, p0, Lcom/google/android/material/internal/FadeThroughUpdateListener;->alphas:[F
    invoke-static { p1, v0 }, Lcom/google/android/material/internal/FadeThroughUtils;->calculateFadeOutAndInAlphas(F[F)V
  .line 50
    iget-object p1, p0, Lcom/google/android/material/internal/FadeThroughUpdateListener;->fadeOutView:Landroid/view/View;
    if-eqz p1, :L0
  .line 51
    iget-object v0, p0, Lcom/google/android/material/internal/FadeThroughUpdateListener;->alphas:[F
    const/4 v1, 0
    aget v0, v0, v1
    invoke-virtual { p1, v0 }, Landroid/view/View;->setAlpha(F)V
  :L0
  .line 53
    iget-object p1, p0, Lcom/google/android/material/internal/FadeThroughUpdateListener;->fadeInView:Landroid/view/View;
    if-eqz p1, :L1
  .line 54
    iget-object v0, p0, Lcom/google/android/material/internal/FadeThroughUpdateListener;->alphas:[F
    const/4 v1, 1
    aget v0, v0, v1
    invoke-virtual { p1, v0 }, Landroid/view/View;->setAlpha(F)V
  :L1
    return-void
.end method
