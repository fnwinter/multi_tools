.class Lcom/google/android/material/navigationrail/LabelMoveTransition;
.super Landroidx/transition/Transition;
.source "LabelMoveTransition.java"

.field private final static HORIZONTAL_DISTANCE:F = -30.0F

.field private final static LABEL_VISIBILITY:Ljava/lang/String; = "NavigationRailLabelVisibility"

.method constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Landroidx/transition/Transition;-><init>()V
    return-void
.end method

.method static synthetic lambda$createAnimator$0(Landroid/view/View;Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 66
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedFraction()F
    move-result p1
    const/high16 v0, 16256
    sub-float/2addr v0, p1
    const/high16 p1, -15888
    mul-float/2addr v0, p1
  .line 67
    invoke-virtual { p0, v0 }, Landroid/view/View;->setTranslationX(F)V
    return-void
.end method

.method public captureEndValues(Landroidx/transition/TransitionValues;)V
  .registers 4
  .line 44
    iget-object v0, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    iget-object p1, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    const-string v1, "NavigationRailLabelVisibility"
    invoke-interface { v0, v1, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public captureStartValues(Landroidx/transition/TransitionValues;)V
  .registers 4
  .line 39
    iget-object v0, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    iget-object p1, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    const-string v1, "NavigationRailLabelVisibility"
    invoke-interface { v0, v1, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public createAnimator(Landroid/view/ViewGroup;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 7
    if-eqz p2, :L3
    if-eqz p3, :L3
  .line 52
    iget-object v0, p2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
  .line 53
    const-string v1, "NavigationRailLabelVisibility"
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L3
    iget-object v0, p3, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
  .line 54
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 58
    iget-object v0, p2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v2, 8
    if-ne v0, v2, :L2
    iget-object v0, p3, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
  .line 59
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 62
    iget-object p1, p3, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    const/4 p2, 2
  .line 63
    new-array p2, p2, [F
    fill-array-data p2, :L4
    invoke-static { p2 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p2
  .line 64
    new-instance p3, Lcom/google/android/material/navigationrail/LabelMoveTransition$$ExternalSyntheticLambda0;
    invoke-direct { p3, p1 }, Lcom/google/android/material/navigationrail/LabelMoveTransition$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V
    invoke-virtual { p2, p3 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    return-object p2
  :L2
  .line 60
    invoke-super { p0, p1, p2, p3 }, Landroidx/transition/Transition;->createAnimator(Landroid/view/ViewGroup;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
  :L3
  .line 55
    invoke-super { p0, p1, p2, p3 }, Landroidx/transition/Transition;->createAnimator(Landroid/view/ViewGroup;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
  :L4
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method
