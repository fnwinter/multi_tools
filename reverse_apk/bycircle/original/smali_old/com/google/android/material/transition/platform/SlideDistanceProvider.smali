.class public final Lcom/google/android/material/transition/platform/SlideDistanceProvider;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/transition/platform/VisibilityAnimatorProvider;
.source "SlideDistanceProvider.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/transition/platform/SlideDistanceProvider$GravityFlag;
  }
.end annotation

.field private final static DEFAULT_DISTANCE:I = -1

.field private slideDistance:I

.field private slideEdge:I

.method public constructor <init>(I)V
  .registers 3
  .line 65
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 63
    iput v0, p0, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->slideDistance:I
  .line 66
    iput p1, p0, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->slideEdge:I
    return-void
.end method

.method private static createTranslationAppearAnimator(Landroid/view/View;Landroid/view/View;II)Landroid/animation/Animator;
  .registers 7
  .line 133
    invoke-virtual { p1 }, Landroid/view/View;->getTranslationX()F
    move-result v0
  .line 134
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
  .line 153
    invoke-static { p0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->isRtl(Landroid/view/View;)Z
    move-result p0
    if-eqz p0, :L0
    int-to-float p0, p3
    sub-float p0, v0, p0
    goto :L1
  :L0
    int-to-float p0, p3
    add-float/2addr p0, v0
  :L1
  .line 151
    invoke-static { p1, p0, v0, v0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L2
  .line 157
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
  .line 147
    invoke-static { p0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->isRtl(Landroid/view/View;)Z
    move-result p0
    if-eqz p0, :L4
    int-to-float p0, p3
    add-float/2addr p0, v0
    goto :L5
  :L4
    int-to-float p0, p3
    sub-float p0, v0, p0
  :L5
  .line 145
    invoke-static { p1, p0, v0, v0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L6
    int-to-float p0, p3
    add-float/2addr p0, v1
  .line 143
    invoke-static { p1, p0, v1, v1 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationYAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L7
    int-to-float p0, p3
    sub-float p0, v1, p0
  .line 139
    invoke-static { p1, p0, v1, v1 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationYAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L8
    int-to-float p0, p3
    sub-float p0, v0, p0
  .line 141
    invoke-static { p1, p0, v0, v0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L9
    int-to-float p0, p3
    add-float/2addr p0, v0
  .line 137
    invoke-static { p1, p0, v0, v0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
.end method

.method private static createTranslationDisappearAnimator(Landroid/view/View;Landroid/view/View;II)Landroid/animation/Animator;
  .registers 7
  .line 163
    invoke-virtual { p1 }, Landroid/view/View;->getTranslationX()F
    move-result v0
  .line 164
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
  .line 184
    invoke-static { p0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->isRtl(Landroid/view/View;)Z
    move-result p0
    if-eqz p0, :L0
    int-to-float p0, p3
    add-float/2addr p0, v0
    goto :L1
  :L0
    int-to-float p0, p3
    sub-float p0, v0, p0
  :L1
  .line 181
    invoke-static { p1, v0, p0, v0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L2
  .line 187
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
  .line 178
    invoke-static { p0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->isRtl(Landroid/view/View;)Z
    move-result p0
    if-eqz p0, :L4
    int-to-float p0, p3
    sub-float p0, v0, p0
    goto :L5
  :L4
    int-to-float p0, p3
    add-float/2addr p0, v0
  :L5
  .line 175
    invoke-static { p1, v0, p0, v0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L6
    int-to-float p0, p3
    sub-float p0, v1, p0
  .line 173
    invoke-static { p1, v1, p0, v1 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationYAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L7
    int-to-float p0, p3
    add-float/2addr p0, v1
  .line 169
    invoke-static { p1, v1, p0, v1 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationYAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L8
    int-to-float p0, p3
    add-float/2addr p0, v0
  .line 171
    invoke-static { p1, v0, p0, v0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
  :L9
    int-to-float p0, p3
    sub-float p0, v0, p0
  .line 167
    invoke-static { p1, v0, p0, v0 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
.end method

.method private static createTranslationXAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
  .registers 9
    const/4 v0, 1
  .line 196
    new-array v1, v0, [Landroid/animation/PropertyValuesHolder;
    sget-object v2, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;
    const/4 v3, 2
    new-array v3, v3, [F
    const/4 v4, 0
    aput p1, v3, v4
    aput p2, v3, v0
  .line 199
    invoke-static { v2, v3 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object p1
    aput-object p1, v1, v4
  .line 197
    invoke-static { p0, v1 }, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 200
    new-instance p2, Lcom/google/android/material/transition/platform/SlideDistanceProvider$1;
    invoke-direct { p2, p0, p3 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider$1;-><init>(Landroid/view/View;F)V
    invoke-virtual { p1, p2 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    return-object p1
.end method

.method private static createTranslationYAnimator(Landroid/view/View;FFF)Landroid/animation/Animator;
  .registers 9
    const/4 v0, 1
  .line 215
    new-array v1, v0, [Landroid/animation/PropertyValuesHolder;
    sget-object v2, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;
    const/4 v3, 2
    new-array v3, v3, [F
    const/4 v4, 0
    aput p1, v3, v4
    aput p2, v3, v0
  .line 218
    invoke-static { v2, v3 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object p1
    aput-object p1, v1, v4
  .line 216
    invoke-static { p0, v1 }, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 219
    new-instance p2, Lcom/google/android/material/transition/platform/SlideDistanceProvider$2;
    invoke-direct { p2, p0, p3 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider$2;-><init>(Landroid/view/View;F)V
    invoke-virtual { p1, p2 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    return-object p1
.end method

.method private getSlideDistanceOrDefault(Landroid/content/Context;)I
  .registers 4
  .line 122
    iget v0, p0, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->slideDistance:I
    const/4 v1, -1
    if-eq v0, v1, :L0
    return v0
  :L0
  .line 127
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_transition_shared_axis_slide_distance:I
  .line 128
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    return p1
.end method

.method private static isRtl(Landroid/view/View;)Z
  .registers 2
  .line 230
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
  .line 110
    iget v0, p0, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->slideEdge:I
  .line 111
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->getSlideDistanceOrDefault(Landroid/content/Context;)I
    move-result v1
  .line 110
    invoke-static { p1, p2, v0, v1 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationAppearAnimator(Landroid/view/View;Landroid/view/View;II)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public createDisappear(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/animation/Animator;
  .registers 5
  .line 117
    iget v0, p0, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->slideEdge:I
  .line 118
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->getSlideDistanceOrDefault(Landroid/content/Context;)I
    move-result v1
  .line 117
    invoke-static { p1, p2, v0, v1 }, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->createTranslationDisappearAnimator(Landroid/view/View;Landroid/view/View;II)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public getSlideDistance()I
  .registers 2
  .line 86
    iget v0, p0, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->slideDistance:I
    return v0
.end method

.method public getSlideEdge()I
  .registers 2
  .line 71
    iget v0, p0, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->slideEdge:I
    return v0
.end method

.method public setSlideDistance(I)V
  .registers 3
    if-ltz p1, :L0
  .line 104
    iput p1, p0, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->slideDistance:I
    return-void
  :L0
  .line 100
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Slide distance must be positive. If attempting to reverse the direction of the slide, use setSlideEdge(int) instead."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setSlideEdge(I)V
  .registers 2
  .line 75
    iput p1, p0, Lcom/google/android/material/transition/platform/SlideDistanceProvider;->slideEdge:I
    return-void
.end method
