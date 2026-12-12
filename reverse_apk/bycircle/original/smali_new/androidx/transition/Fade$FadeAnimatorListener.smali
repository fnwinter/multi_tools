.class Landroidx/transition/Fade$FadeAnimatorListener;
.super Landroid/animation/AnimatorListenerAdapter;
.implements Landroidx/transition/Transition$TransitionListener;
.source "Fade.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/Fade;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "FadeAnimatorListener"
.end annotation

.field private mLayerTypeChanged:Z

.field private final mView:Landroid/view/View;

.method constructor <init>(Landroid/view/View;)V
  .registers 3
  .line 192
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    const/4 v0, 0
  .line 190
    iput-boolean v0, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mLayerTypeChanged:Z
  .line 193
    iput-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 3
  .line 223
    iget-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    const/high16 v0, 16256
    invoke-static { p1, v0 }, Landroidx/transition/ViewUtils;->setTransitionAlpha(Landroid/view/View;F)V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
  .registers 3
    const/4 v0, 0
  .line 207
    invoke-virtual { p0, p1, v0 }, Landroidx/transition/Fade$FadeAnimatorListener;->onAnimationEnd(Landroid/animation/Animator;Z)V
    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;Z)V
  .registers 5
  .line 212
    iget-boolean p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mLayerTypeChanged:Z
    if-eqz p1, :L0
  .line 213
    iget-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    const/4 v0, 0
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  :L0
    if-nez p2, :L1
  .line 216
    iget-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    const/high16 p2, 16256
    invoke-static { p1, p2 }, Landroidx/transition/ViewUtils;->setTransitionAlpha(Landroid/view/View;F)V
  .line 217
    iget-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    invoke-static { p1 }, Landroidx/transition/ViewUtils;->clearNonTransitionAlpha(Landroid/view/View;)V
  :L1
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
  .registers 4
  .line 198
    iget-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->hasOverlappingRendering()Z
    move-result p1
    if-eqz p1, :L0
    iget-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
  .line 199
    invoke-virtual { p1 }, Landroid/view/View;->getLayerType()I
    move-result p1
    if-nez p1, :L0
    const/4 p1, 1
  .line 200
    iput-boolean p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mLayerTypeChanged:Z
  .line 201
    iget-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    const/4 v0, 2
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V
  :L0
    return-void
.end method

.method public onTransitionCancel(Landroidx/transition/Transition;)V
  .registers 2
    return-void
.end method

.method public onTransitionEnd(Landroidx/transition/Transition;)V
  .registers 2
    return-void
.end method

.method public onTransitionPause(Landroidx/transition/Transition;)V
  .registers 4
  .line 244
    iget-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result p1
    if-nez p1, :L0
  .line 245
    iget-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    invoke-static { p1 }, Landroidx/transition/ViewUtils;->getTransitionAlpha(Landroid/view/View;)F
    move-result p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 246
    iget-object v0, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    sget v1, Landroidx/transition/R$id;->transition_pause_alpha:I
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    return-void
.end method

.method public onTransitionResume(Landroidx/transition/Transition;)V
  .registers 4
  .line 251
    iget-object p1, p0, Landroidx/transition/Fade$FadeAnimatorListener;->mView:Landroid/view/View;
    sget v0, Landroidx/transition/R$id;->transition_pause_alpha:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
    return-void
.end method

.method public onTransitionStart(Landroidx/transition/Transition;)V
  .registers 2
    return-void
.end method

.method public onTransitionStart(Landroidx/transition/Transition;Z)V
  .registers 3
    return-void
.end method
