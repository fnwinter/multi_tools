.class public Lcom/google/android/material/internal/TextScale;
.super Landroidx/transition/Transition;
.source "TextScale.java"

.field private final static PROPNAME_SCALE:Ljava/lang/String; = "android:textscale:scale"

.method public constructor <init>()V
  .registers 1
  .line 34
    invoke-direct { p0 }, Landroidx/transition/Transition;-><init>()V
    return-void
.end method

.method private captureValues(Landroidx/transition/TransitionValues;)V
  .registers 4
  .line 48
    iget-object v0, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    instance-of v0, v0, Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 49
    iget-object v0, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    check-cast v0, Landroid/widget/TextView;
  .line 50
    iget-object p1, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getScaleX()F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    const-string v1, "android:textscale:scale"
    invoke-interface { p1, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    return-void
.end method

.method public captureEndValues(Landroidx/transition/TransitionValues;)V
  .registers 2
  .line 44
    invoke-direct { p0, p1 }, Lcom/google/android/material/internal/TextScale;->captureValues(Landroidx/transition/TransitionValues;)V
    return-void
.end method

.method public captureStartValues(Landroidx/transition/TransitionValues;)V
  .registers 2
  .line 39
    invoke-direct { p0, p1 }, Lcom/google/android/material/internal/TextScale;->captureValues(Landroidx/transition/TransitionValues;)V
    return-void
.end method

.method public createAnimator(Landroid/view/ViewGroup;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 8
    const/4 p1, 0
    if-eqz p2, :L5
    if-eqz p3, :L5
  .line 59
    iget-object v0, p2, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    instance-of v0, v0, Landroid/widget/TextView;
    if-eqz v0, :L5
    iget-object v0, p3, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    instance-of v0, v0, Landroid/widget/TextView;
    if-nez v0, :L0
    goto :L5
  :L0
  .line 65
    iget-object v0, p3, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    check-cast v0, Landroid/widget/TextView;
  .line 66
    iget-object p2, p2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
  .line 67
    iget-object p3, p3, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
  .line 69
    const-string v1, "android:textscale:scale"
    invoke-interface { p2, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    const/high16 v3, 16256
    if-eqz v2, :L1
    invoke-interface { p2, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/Float;
    invoke-virtual { p2 }, Ljava/lang/Float;->floatValue()F
    move-result p2
    goto :L2
  :L1
    move p2, v3
  :L2
  .line 71
    invoke-interface { p3, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    if-eqz v2, :L3
    invoke-interface { p3, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Ljava/lang/Float;
    invoke-virtual { p3 }, Ljava/lang/Float;->floatValue()F
    move-result v3
  :L3
    cmpl-float p3, p2, v3
    if-nez p3, :L4
    return-object p1
  :L4
    const/4 p1, 2
  .line 76
    new-array p1, p1, [F
    const/4 p3, 0
    aput p2, p1, p3
    const/4 p2, 1
    aput v3, p1, p2
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 78
    new-instance p2, Lcom/google/android/material/internal/TextScale$1;
    invoke-direct { p2, p0, v0 }, Lcom/google/android/material/internal/TextScale$1;-><init>(Lcom/google/android/material/internal/TextScale;Landroid/widget/TextView;)V
    invoke-virtual { p1, p2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  :L5
    return-object p1
.end method
