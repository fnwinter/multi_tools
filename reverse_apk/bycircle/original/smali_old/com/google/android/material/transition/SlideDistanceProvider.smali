.class public final Lcom/google/android/material/transition/SlideDistanceProvider;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/transition/VisibilityAnimatorProvider;
.source "SlideDistanceProvider.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/transition/SlideDistanceProvider$GravityFlag;
  }
.end annotation

.field private final static DEFAULT_DISTANCE:I = -1

.field private slideDistance:I

.field private slideEdge:I

.method public constructor <init>(I)V
  .registers 3
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 58
    iput v0, p0, Lcom/google/android/material/transition/SlideDistanceProvider;->slideDistance:I
  .line 61
    iput p1, p0, Lcom/google/android/material/transition/SlideDistanceProvider;->slideEdge:I
    return-void
.end method

.method private static createTranslationAppearAnimator(Landroid/view/View;Landroid/view/View;II)Landroid/animation/Animator;
  .registers 7
  .line 128
    invoke-virtual { p1 }, Landroid/view/View;->getTranslationX()F
    move-result v0
  .line 129
    invoke-virtual { p1 }, Landroid/view/View;->getTranslationY()F
    move-result v1
    const/4 v2, 3
    if-eq p2, v2, :L9
    const/4 v2, 5
    if-eq p2, v2, :L8
    const/16 v2, 48
    if-eq p2, v2, :L7
    const/16 v2, 80
    if-eq p2, v2, :L6
    const v1, 8388611
    if-eq p2, v1, :L3
    const v1, 8388613
    if-ne p2, v1, :L2
  .line 148
    invoke-static { p0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->isRtl(Landroid/view/View;)Z
    move-result p0
    if-eqz p0, :L0
    int-to-float p0, p3
    sub-float p0, v0, p0
    goto :L1
  :L0
    int-to-float p0, p3
    add-float/2addr p0, v0
  :L1
  .line 146
    invoke-static { p1, p0, v0, v0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L2
  .line 152
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p3, "Invalid slide direction: "
    invoke-direct { p1, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L3
  .line 142
    invoke-static { p0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->isRtl(Landroid/view/View;)Z
    move-result p0
    if-eqz p0, :L4
    int-to-float p0, p3
    add-float/2addr p0, v0
    goto :L5
  :L4
    int-to-float p0, p3
    sub-float p0, v0, p0
  :L5
  .line 140
    invoke-static { p1, p0, v0, v0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L6
    int-to-float p0, p3
    add-float/2addr p0, v1
  .line 138
    invoke-static { p1, p0, v1, v1 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationYAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L7
    int-to-float p0, p3
    sub-float p0, v1, p0
  .line 134
    invoke-static { p1, p0, v1, v1 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationYAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L8
    int-to-float p0, p3
    sub-float p0, v0, p0
  .line 136
    invoke-static { p1, p0, v0, v0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L9
    int-to-float p0, p3
    add-float/2addr p0, v0
  .line 132
    invoke-static { p1, p0, v0, v0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
.end method

.method private static createTranslationDisappearAnimator(Landroid/view/View;Landroid/view/View;II)Landroid/animation/Animator;
  .registers 7
  .line 158
    invoke-virtual { p1 }, Landroid/view/View;->getTranslationX()F
    move-result v0
  .line 159
    invoke-virtual { p1 }, Landroid/view/View;->getTranslationY()F
    move-result v1
    const/4 v2, 3
    if-eq p2, v2, :L9
    const/4 v2, 5
    if-eq p2, v2, :L8
    const/16 v2, 48
    if-eq p2, v2, :L7
    const/16 v2, 80
    if-eq p2, v2, :L6
    const v1, 8388611
    if-eq p2, v1, :L3
    const v1, 8388613
    if-ne p2, v1, :L2
  .line 179
    invoke-static { p0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->isRtl(Landroid/view/View;)Z
    move-result p0
    if-eqz p0, :L0
    int-to-float p0, p3
    add-float/2addr p0, v0
    goto :L1
  :L0
    int-to-float p0, p3
    sub-float p0, v0, p0
  :L1
  .line 176
    invoke-static { p1, v0, p0, v0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L2
  .line 182
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p3, "Invalid slide direction: "
    invoke-direct { p1, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L3
  .line 173
    invoke-static { p0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->isRtl(Landroid/view/View;)Z
    move-result p0
    if-eqz p0, :L4
    int-to-float p0, p3
    sub-float p0, v0, p0
    goto :L5
  :L4
    int-to-float p0, p3
    add-float/2addr p0, v0
  :L5
  .line 170
    invoke-static { p1, v0, p0, v0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L6
    int-to-float p0, p3
    sub-float p0, v1, p0
  .line 168
    invoke-static { p1, v1, p0, v1 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationYAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L7
    int-to-float p0, p3
    add-float/2addr p0, v1
  .line 164
    invoke-static { p1, v1, p0, v1 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationYAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L8
    int-to-float p0, p3
    add-float/2addr p0, v0
  .line 166
    invoke-static { p1, v0, p0, v0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L9
    int-to-float p0, p3
    sub-float p0, v0, p0
  .line 162
    invoke-static { p1, v0, p0, v0 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
.end method

.method private static createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
  .registers 9
    const/4 v0, 1
  .line 191
    new-array v1, v0, [Landroid/animation/PropertyValuesHolder;
    sget-object v2, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;
    const/4 v3, 2
    new-array v3, v3, [F
    const/4 v4, 0
    aput p1, v3, v4
    aput p2, v3, v0
  .line 194
    invoke-static { v2, v3 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object p1
    aput-object p1, v1, v4
  .line 192
    invoke-static { p0, v1 }, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 195
    new-instance p2, Lcom/google/android/material/transition/SlideDistanceProvider$1;
    invoke-direct { p2, p0, p3 }, Lcom/google/android/material/transition/SlideDistanceProvider$1;-><init>(Landroid/view/View;F)V
    invoke-virtual { p1, p2 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    return-object p1
.end method

.method private static createTranslationYAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
  .registers 9
    const/4 v0, 1
  .line 210
    new-array v1, v0, [Landroid/animation/PropertyValuesHolder;
    sget-object v2, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;
    const/4 v3, 2
    new-array v3, v3, [F
    const/4 v4, 0
    aput p1, v3, v4
    aput p2, v3, v0
  .line 213
    invoke-static { v2, v3 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object p1
    aput-object p1, v1, v4
  .line 211
    invoke-static { p0, v1 }, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 214
    new-instance p2, Lcom/google/android/material/transition/SlideDistanceProvider$2;
    invoke-direct { p2, p0, p3 }, Lcom/google/android/material/transition/SlideDistanceProvider$2;-><init>(Landroid/view/View;F)V
    invoke-virtual { p1, p2 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    return-object p1
.end method

.method private getSlideDistanceOrDefault(Landroid/content/Context;)I
  .registers 4
  .line 117
    iget v0, p0, Lcom/google/android/material/transition/SlideDistanceProvider;->slideDistance:I
    const/4 v1, -1
    if-eq v0, v1, :L0
    return v0
  :L0
  .line 122
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_transition_shared_axis_slide_distance:I
  .line 123
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    return p1
.end method

.method private static isRtl(Landroid/view/View;)Z
  .registers 2
  .line 225
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutDirection()I
    move-result p0
    const/4 v0, 1
    if-ne p0, v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public createAppear(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/animation/Animator;
  .registers 5
  .line 105
    iget v0, p0, Lcom/google/android/material/transition/SlideDistanceProvider;->slideEdge:I
  .line 106
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/google/android/material/transition/SlideDistanceProvider;->getSlideDistanceOrDefault(Landroid/content/Context;)I
    move-result v1
  .line 105
    invoke-static { p1, p2, v0, v1 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationAppearAnimator(Landroid/view/View;Landroid/view/View;II)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public createDisappear(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/animation/Animator;
  .registers 5
  .line 112
    iget v0, p0, Lcom/google/android/material/transition/SlideDistanceProvider;->slideEdge:I
  .line 113
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/google/android/material/transition/SlideDistanceProvider;->getSlideDistanceOrDefault(Landroid/content/Context;)I
    move-result v1
  .line 112
    invoke-static { p1, p2, v0, v1 }, Lcom/google/android/material/transition/SlideDistanceProvider;->createTranslationDisappearAnimator(Landroid/view/View;Landroid/view/View;II)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public getSlideDistance()I
  .registers 2
  .line 81
    iget v0, p0, Lcom/google/android/material/transition/SlideDistanceProvider;->slideDistance:I
    return v0
.end method

.method public getSlideEdge()I
  .registers 2
  .line 66
    iget v0, p0, Lcom/google/android/material/transition/SlideDistanceProvider;->slideEdge:I
    return v0
.end method

.method public setSlideDistance(I)V
  .registers 3
    if-ltz p1, :L0
  .line 99
    iput p1, p0, Lcom/google/android/material/transition/SlideDistanceProvider;->slideDistance:I
    return-void
  :L0
  .line 95
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Slide distance must be positive. If attempting to reverse the direction of the slide, use setSlideEdge(int) instead."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setSlideEdge(I)V
  .registers 2
  .line 70
    iput p1, p0, Lcom/google/android/material/transition/SlideDistanceProvider;->slideEdge:I
    return-void
.end method
