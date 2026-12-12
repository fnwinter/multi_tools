.class public Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;
.super Ljava/lang/Object;
.source "VisibilityAnimationManager.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$Builder;,
    Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$AbsBuilder;
  }
.end annotation

.field protected hideAnimator:Landroid/animation/AnimatorSet;

.field private pivotXRelative:F

.field private pivotYRelative:F

.field protected showAnimator:Landroid/animation/AnimatorSet;

.field protected final view:Landroid/view/View;

.method protected constructor <init>(Landroid/view/View;IIFFI)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "view",
      "showAnimator",
      "hideAnimator",
      "pivotXRelative",
      "pivotYRelative",
      "hideDelay"
    }
  .end annotation
  .registers 7
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 29
    iput-object p1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->view:Landroid/view/View;
  .line 30
    iput p4, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->pivotXRelative:F
  .line 31
    iput p5, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->pivotYRelative:F
  .line 32
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p4
    invoke-static { p4, p3 }, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;
    move-result-object p3
    check-cast p3, Landroid/animation/AnimatorSet;
    iput-object p3, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->hideAnimator:Landroid/animation/AnimatorSet;
    int-to-long p4, p6
  .line 33
    invoke-virtual { p3, p4, p5 }, Landroid/animation/AnimatorSet;->setStartDelay(J)V
  .line 34
    iget-object p3, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->hideAnimator:Landroid/animation/AnimatorSet;
    invoke-virtual { p3, p1 }, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V
  .line 35
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p3
    invoke-static { p3, p2 }, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;
    move-result-object p2
    check-cast p2, Landroid/animation/AnimatorSet;
    iput-object p2, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->showAnimator:Landroid/animation/AnimatorSet;
  .line 36
    invoke-virtual { p2, p1 }, Landroid/animation/AnimatorSet;->setTarget(Ljava/lang/Object;)V
  .line 37
    iget-object p2, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->hideAnimator:Landroid/animation/AnimatorSet;
    new-instance p3, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$1;
    invoke-direct { p3, p0, p1 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager$1;-><init>(Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;Landroid/view/View;)V
    invoke-virtual { p2, p3 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 56
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->updatePivot()V
    return-void
.end method

.method public hide()V
  .registers 2
  .line 69
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->updatePivot()V
  .line 70
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->hideAnimator:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->start()V
    return-void
.end method

.method public show()V
  .registers 3
  .line 60
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->hideAnimator:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->cancel()V
  .line 61
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    const/4 v1, 4
    if-ne v0, v1, :L0
  .line 62
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->view:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 63
    invoke-virtual { p0 }, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->updatePivot()V
  .line 64
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->showAnimator:Landroid/animation/AnimatorSet;
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->start()V
  :L0
    return-void
.end method

.method protected updatePivot()V
  .registers 4
  .line 74
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->view:Landroid/view/View;
    iget v1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->pivotXRelative:F
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 75
    iget-object v0, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->view:Landroid/view/View;
    iget v1, p0, Lcom/futuremind/recyclerviewfastscroll/viewprovider/VisibilityAnimationManager;->pivotYRelative:F
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
    return-void
.end method
