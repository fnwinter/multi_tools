.class public Landroidx/transition/Fade;
.super Landroidx/transition/Visibility;
.source "Fade.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/Fade$FadeAnimatorListener;
  }
.end annotation

.field public final static IN:I = 1

.field private final static LOG_TAG:Ljava/lang/String; = "Fade"

.field public final static OUT:I = 2

.field private final static PROPNAME_TRANSITION_ALPHA:Ljava/lang/String; = "android:fade:transitionAlpha"

.method public constructor <init>()V
  .registers 1
  .line 97
    invoke-direct { p0 }, Landroidx/transition/Visibility;-><init>()V
    return-void
.end method

.method public constructor <init>(I)V
  .registers 2
  .line 90
    invoke-direct { p0 }, Landroidx/transition/Visibility;-><init>()V
  .line 91
    invoke-virtual { p0, p1 }, Landroidx/transition/Fade;->setMode(I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 6
  .line 101
    invoke-direct { p0, p1, p2 }, Landroidx/transition/Visibility;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 102
    sget-object v0, Landroidx/transition/Styleable;->FADE:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 104
    check-cast p2, Landroid/content/res/XmlResourceParser;
    const/4 v0, 0
  .line 105
    invoke-virtual { p0 }, Landroidx/transition/Fade;->getMode()I
    move-result v1
  .line 104
    const-string v2, "fadingMode"
    invoke-static { p1, p2, v2, v0, v1 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedInt(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result p2
  .line 106
    invoke-virtual { p0, p2 }, Landroidx/transition/Fade;->setMode(I)V
  .line 107
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method private createAnimation(Landroid/view/View;FF)Landroid/animation/Animator;
  .registers 6
    cmpl-float v0, p2, p3
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 136
    invoke-static { p1, p2 }, Landroidx/transition/ViewUtils;->setTransitionAlpha(Landroid/view/View;F)V
  .line 137
    sget-object p2, Landroidx/transition/ViewUtils;->TRANSITION_ALPHA:Landroid/util/Property;
    const/4 v0, 1
    new-array v0, v0, [F
    const/4 v1, 0
    aput p3, v0, v1
    invoke-static { p1, p2, v0 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object p2
  .line 142
    new-instance p3, Landroidx/transition/Fade$FadeAnimatorListener;
    invoke-direct { p3, p1 }, Landroidx/transition/Fade$FadeAnimatorListener;-><init>(Landroid/view/View;)V
  .line 143
    invoke-virtual { p2, p3 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 144
    invoke-virtual { p0 }, Landroidx/transition/Fade;->getRootTransition()Landroidx/transition/Transition;
    move-result-object p1
    invoke-virtual { p1, p3 }, Landroidx/transition/Transition;->addListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/Transition;
    return-object p2
.end method

.method private static getStartAlpha(Landroidx/transition/TransitionValues;F)F
  .registers 3
    if-eqz p0, :L0
  .line 178
    iget-object p0, p0, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v0, "android:fade:transitionAlpha"
    invoke-interface { p0, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/Float;
    if-eqz p0, :L0
  .line 180
    invoke-virtual { p0 }, Ljava/lang/Float;->floatValue()F
    move-result p0
    return p0
  :L0
    return p1
.end method

.method public captureStartValues(Landroidx/transition/TransitionValues;)V
  .registers 4
  .line 112
    invoke-super { p0, p1 }, Landroidx/transition/Visibility;->captureStartValues(Landroidx/transition/TransitionValues;)V
  .line 113
    iget-object v0, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    sget v1, Landroidx/transition/R$id;->transition_pause_alpha:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    if-nez v0, :L1
  .line 115
    iget-object v0, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-nez v0, :L0
  .line 116
    iget-object v0, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    invoke-static { v0 }, Landroidx/transition/ViewUtils;->getTransitionAlpha(Landroid/view/View;)F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  .line 118
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
  :L1
  .line 121
    iget-object p1, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v1, "android:fade:transitionAlpha"
    invoke-interface { p1, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public isSeekingSupported()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public onAppear(Landroid/view/ViewGroup;Landroid/view/View;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 5
  .line 157
    invoke-static { p2 }, Landroidx/transition/ViewUtils;->saveNonTransitionAlpha(Landroid/view/View;)V
    const/4 p1, 0
  .line 158
    invoke-static { p3, p1 }, Landroidx/transition/Fade;->getStartAlpha(Landroidx/transition/TransitionValues;F)F
    move-result p1
    const/high16 p3, 16256
  .line 159
    invoke-direct { p0, p2, p1, p3 }, Landroidx/transition/Fade;->createAnimation(Landroid/view/View;FF)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public onDisappear(Landroid/view/ViewGroup;Landroid/view/View;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 6
  .line 166
    invoke-static { p2 }, Landroidx/transition/ViewUtils;->saveNonTransitionAlpha(Landroid/view/View;)V
    const/high16 p1, 16256
  .line 167
    invoke-static { p3, p1 }, Landroidx/transition/Fade;->getStartAlpha(Landroidx/transition/TransitionValues;F)F
    move-result p3
    const/4 v0, 0
  .line 168
    invoke-direct { p0, p2, p3, v0 }, Landroidx/transition/Fade;->createAnimation(Landroid/view/View;FF)Landroid/animation/Animator;
    move-result-object p3
    if-nez p3, :L0
  .line 170
    invoke-static { p4, p1 }, Landroidx/transition/Fade;->getStartAlpha(Landroidx/transition/TransitionValues;F)F
    move-result p1
    invoke-static { p2, p1 }, Landroidx/transition/ViewUtils;->setTransitionAlpha(Landroid/view/View;F)V
  :L0
    return-object p3
.end method
