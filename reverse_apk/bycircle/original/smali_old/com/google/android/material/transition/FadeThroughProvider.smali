.class public final Lcom/google/android/material/transition/FadeThroughProvider;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/transition/VisibilityAnimatorProvider;
.source "FadeThroughProvider.java"

.field final static FADE_THROUGH_THRESHOLD:F = 0.35F

.field private progressThreshold:F

.method public constructor <init>()V
  .registers 2
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const v0, 1051931443
  .line 40
    iput v0, p0, Lcom/google/android/material/transition/FadeThroughProvider;->progressThreshold:F
    return-void
.end method

.method private static createFadeThroughAnimator(Landroid/view/View;FFFFF)Landroid/animation/Animator;
  .registers 14
    const/4 v0, 2
  .line 95
    new-array v0, v0, [F
    fill-array-data v0, :L0
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 96
    new-instance v7, Lcom/google/android/material/transition/FadeThroughProvider$1;
    move-object v1, v7
    move-object v2, p0
    move v3, p1
    move v4, p2
    move v5, p3
    move v6, p4
    invoke-direct/range { v1 .. v6 }, Lcom/google/android/material/transition/FadeThroughProvider$1;-><init>(Landroid/view/View;FFFF)V
    invoke-virtual { v0, v7 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 104
    new-instance p1, Lcom/google/android/material/transition/FadeThroughProvider$2;
    invoke-direct { p1, p0, p5 }, Lcom/google/android/material/transition/FadeThroughProvider$2;-><init>(Landroid/view/View;F)V
    invoke-virtual { v0, p1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    return-object v0
  :L0
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method public createAppear(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/animation/Animator;
  .registers 9
  .line 65
    invoke-virtual { p2 }, Landroid/view/View;->getAlpha()F
    move-result p1
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-nez p1, :L0
    const/high16 p1, 16256
    goto :L1
  :L0
    invoke-virtual { p2 }, Landroid/view/View;->getAlpha()F
    move-result p1
  :L1
    move v5, p1
  .line 66
    iget v3, p0, Lcom/google/android/material/transition/FadeThroughProvider;->progressThreshold:F
    const/high16 v4, 16256
    const/4 v1, 0
    move-object v0, p2
    move v2, v5
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/transition/FadeThroughProvider;->createFadeThroughAnimator(Landroid/view/View;FFFFF)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public createDisappear(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/animation/Animator;
  .registers 9
  .line 78
    invoke-virtual { p2 }, Landroid/view/View;->getAlpha()F
    move-result p1
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-nez p1, :L0
    const/high16 p1, 16256
    goto :L1
  :L0
    invoke-virtual { p2 }, Landroid/view/View;->getAlpha()F
    move-result p1
  :L1
    move v5, p1
    const/4 v3, 0
  .line 79
    iget v4, p0, Lcom/google/android/material/transition/FadeThroughProvider;->progressThreshold:F
    const/4 v2, 0
    move-object v0, p2
    move v1, v5
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/transition/FadeThroughProvider;->createFadeThroughAnimator(Landroid/view/View;FFFFF)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public getProgressThreshold()F
  .registers 2
  .line 49
    iget v0, p0, Lcom/google/android/material/transition/FadeThroughProvider;->progressThreshold:F
    return v0
.end method

.method public setProgressThreshold(F)V
  .registers 2
  .line 59
    iput p1, p0, Lcom/google/android/material/transition/FadeThroughProvider;->progressThreshold:F
    return-void
.end method
