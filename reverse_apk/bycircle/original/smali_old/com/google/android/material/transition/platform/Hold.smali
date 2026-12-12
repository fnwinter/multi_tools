.class public final Lcom/google/android/material/transition/platform/Hold;
.super Landroid/transition/Visibility;
.source "Hold.java"

.method public constructor <init>()V
  .registers 1
  .line 37
    invoke-direct { p0 }, Landroid/transition/Visibility;-><init>()V
    return-void
.end method

.method public onAppear(Landroid/view/ViewGroup;Landroid/view/View;Landroid/transition/TransitionValues;Landroid/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 5
    const/4 p1, 1
  .line 46
    new-array p1, p1, [F
    const/4 p2, 0
    const/4 p3, 0
    aput p2, p1, p3
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
    return-object p1
.end method

.method public onDisappear(Landroid/view/ViewGroup;Landroid/view/View;Landroid/transition/TransitionValues;Landroid/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 5
    const/4 p1, 1
  .line 56
    new-array p1, p1, [F
    const/4 p2, 0
    const/4 p3, 0
    aput p2, p1, p3
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
    return-object p1
.end method
