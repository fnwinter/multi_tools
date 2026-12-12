.class abstract Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;
.super Landroid/graphics/drawable/Drawable;
.implements Landroidx/vectordrawable/graphics/drawable/Animatable2Compat;
.source "DrawableWithAnimatedVisibilityChange.java"

.field private final static DEFAULT_DRAWABLE_RESTART:Z = false

.field private final static DEFAULT_MOCK_PHASE_FRACTION:F = -1.0F

.field private final static GROW_DURATION:I = 500

.field private final static GROW_FRACTION:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;",
      "Ljava/lang/Float;",
      ">;"
    }
  .end annotation
.end field

.field private animationCallbacks:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;",
      ">;"
    }
  .end annotation
.end field

.field animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;

.field final baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;

.field clipBounds:Landroid/graphics/Rect;

.field final context:Landroid/content/Context;

.field private growFraction:F

.field private hideAnimator:Landroid/animation/ValueAnimator;

.field private ignoreCallbacks:Z

.field private internalAnimationCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;

.field private mockGrowFraction:F

.field private mockHideAnimationRunning:Z

.field private mockPhaseFraction:F

.field private mockShowAnimationRunning:Z

.field final paint:Landroid/graphics/Paint;

.field private showAnimator:Landroid/animation/ValueAnimator;

.field private totalAlpha:I

.method static constructor <clinit>()V
  .registers 3
  .line 486
    new-instance v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange$3;
    const-class v1, Ljava/lang/Float;
    const-string v2, "growFraction"
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange$3;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->GROW_FRACTION:Landroid/util/Property;
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;)V
  .registers 4
  .line 94
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
    const/high16 v0, -16512
  .line 71
    iput v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockPhaseFraction:F
  .line 83
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->paint:Landroid/graphics/Paint;
  .line 95
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->context:Landroid/content/Context;
  .line 96
    iput-object p2, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
  .line 97
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->clipBounds:Landroid/graphics/Rect;
  .line 98
    new-instance p1, Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
    invoke-direct { p1 }, Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
    const/16 p1, 255
  .line 100
    invoke-virtual { p0, p1 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setAlpha(I)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;)V
  .registers 1
  .line 44
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->dispatchAnimationStart()V
    return-void
.end method

.method static synthetic access$101(Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;ZZ)Z
  .registers 3
  .line 44
    invoke-super { p0, p1, p2 }, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z
    move-result p0
    return p0
.end method

.method static synthetic access$200(Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;)V
  .registers 1
  .line 44
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->dispatchAnimationEnd()V
    return-void
.end method

.method private varargs cancelAnimatorsWithoutCallbacks([Landroid/animation/ValueAnimator;)V
  .registers 6
  .line 318
    iget-boolean v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->ignoreCallbacks:Z
    const/4 v1, 1
  .line 319
    iput-boolean v1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->ignoreCallbacks:Z
  .line 320
    array-length v1, p1
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L1
    aget-object v3, p1, v2
  .line 321
    invoke-virtual { v3 }, Landroid/animation/ValueAnimator;->cancel()V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 323
    iput-boolean v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->ignoreCallbacks:Z
    return-void
.end method

.method private dispatchAnimationEnd()V
  .registers 3
  .line 190
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->internalAnimationCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    if-eqz v0, :L0
  .line 191
    invoke-virtual { v0, p0 }, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;->onAnimationEnd(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 193
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
    if-eqz v0, :L2
    iget-boolean v1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->ignoreCallbacks:Z
    if-nez v1, :L2
  .line 194
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
  .line 195
    invoke-virtual { v1, p0 }, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;->onAnimationEnd(Landroid/graphics/drawable/Drawable;)V
    goto :L1
  :L2
    return-void
.end method

.method private dispatchAnimationStart()V
  .registers 3
  .line 178
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->internalAnimationCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    if-eqz v0, :L0
  .line 179
    invoke-virtual { v0, p0 }, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;->onAnimationStart(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 181
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
    if-eqz v0, :L2
    iget-boolean v1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->ignoreCallbacks:Z
    if-nez v1, :L2
  .line 182
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
  .line 183
    invoke-virtual { v1, p0 }, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;->onAnimationStart(Landroid/graphics/drawable/Drawable;)V
    goto :L1
  :L2
    return-void
.end method

.method private varargs endAnimatorsWithoutCallbacks([Landroid/animation/ValueAnimator;)V
  .registers 6
  .line 327
    iget-boolean v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->ignoreCallbacks:Z
    const/4 v1, 1
  .line 328
    iput-boolean v1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->ignoreCallbacks:Z
  .line 329
    array-length v1, p1
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L1
    aget-object v3, p1, v2
  .line 330
    invoke-virtual { v3 }, Landroid/animation/ValueAnimator;->end()V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 332
    iput-boolean v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->ignoreCallbacks:Z
    return-void
.end method

.method private isDeterminateDrawable()Z
  .registers 2
  .line 481
    instance-of v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;
    return v0
.end method

.method private maybeInitializeAnimators()V
  .registers 6
  .line 106
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->showAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v1, 500
    const/4 v3, 2
    if-nez v0, :L0
  .line 107
    sget-object v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->GROW_FRACTION:Landroid/util/Property;
    new-array v4, v3, [F
    fill-array-data v4, :L2
    invoke-static { p0, v0, v4 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->showAnimator:Landroid/animation/ValueAnimator;
  .line 108
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 109
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->showAnimator:Landroid/animation/ValueAnimator;
    sget-object v4, Lcom/google/android/material/animation/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    invoke-virtual { v0, v4 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 110
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->showAnimator:Landroid/animation/ValueAnimator;
    invoke-direct { p0, v0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setShowAnimator(Landroid/animation/ValueAnimator;)V
  :L0
  .line 112
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L1
  .line 113
    sget-object v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->GROW_FRACTION:Landroid/util/Property;
    new-array v3, v3, [F
    fill-array-data v3, :L3
    invoke-static { p0, v0, v3 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideAnimator:Landroid/animation/ValueAnimator;
  .line 114
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 115
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideAnimator:Landroid/animation/ValueAnimator;
    sget-object v1, Lcom/google/android/material/animation/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 116
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideAnimator:Landroid/animation/ValueAnimator;
    invoke-direct { p0, v0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setHideAnimator(Landroid/animation/ValueAnimator;)V
  :L1
    return-void
  :L2
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
  :L3
  .array-data 4
    0t 0t -128t 63t
    0t 0t 0t 0t
  .end array-data
.end method

.method private setHideAnimator(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 396
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 397
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Cannot set hideAnimator while the current hideAnimator is running."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 401
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideAnimator:Landroid/animation/ValueAnimator;
  .line 404
    new-instance v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange$2;
    invoke-direct { v0, p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange$2;-><init>(Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method private setShowAnimator(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 366
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->showAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 367
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Cannot set showAnimator while the current showAnimator is running."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 370
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->showAnimator:Landroid/animation/ValueAnimator;
  .line 373
    new-instance v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange$1;
    invoke-direct { v0, p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange$1;-><init>(Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method public clearAnimationCallbacks()V
  .registers 2
  .line 163
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    const/4 v0, 0
  .line 164
    iput-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
    return-void
.end method

.method public getAlpha()I
  .registers 2
  .line 345
    iget v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->totalAlpha:I
    return v0
.end method

.method getGrowFraction()F
  .registers 2
  .line 419
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->isShowAnimationEnabled()Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->isHideAnimationEnabled()Z
    move-result v0
    if-nez v0, :L0
    const/high16 v0, 16256
    return v0
  :L0
  .line 423
    iget-boolean v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockHideAnimationRunning:Z
    if-nez v0, :L2
    iget-boolean v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockShowAnimationRunning:Z
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 426
    iget v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->growFraction:F
    return v0
  :L2
  .line 424
    iget v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockGrowFraction:F
    return v0
.end method

.method getHideAnimator()Landroid/animation/ValueAnimator;
  .registers 2
  .line 386
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideAnimator:Landroid/animation/ValueAnimator;
    return-object v0
.end method

.method public getOpacity()I
  .registers 2
    const/4 v0, -3
    return v0
.end method

.method getPhaseFraction()F
  .registers 7
  .line 456
    iget v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockPhaseFraction:F
    const/4 v1, 0
    cmpl-float v2, v0, v1
    if-lez v2, :L0
    return v0
  :L0
  .line 461
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->isDeterminateDrawable()Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->hasWavyEffect(Z)Z
    move-result v0
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->waveSpeed:I
    if-eqz v0, :L4
  .line 462
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
    iget-object v2, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->context:Landroid/content/Context;
  .line 464
    invoke-virtual { v2 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
  .line 463
    invoke-virtual { v0, v2 }, Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;->getSystemAnimatorDurationScale(Landroid/content/ContentResolver;)F
    move-result v0
    cmpl-float v2, v0, v1
    if-lez v2, :L4
  .line 467
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->isDeterminateDrawable()Z
    move-result v2
    if-eqz v2, :L1
  .line 468
    iget-object v2, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v2, v2, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->wavelengthDeterminate:I
    goto :L2
  :L1
  .line 469
    iget-object v2, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v2, v2, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->wavelengthIndeterminate:I
  :L2
    const/high16 v3, 17530
    int-to-float v2, v2
    mul-float/2addr v2, v3
  .line 470
    iget-object v3, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v3, v3, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->waveSpeed:I
    int-to-float v3, v3
    div-float/2addr v2, v3
    mul-float/2addr v2, v0
    float-to-int v0, v2
  .line 471
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
    int-to-long v4, v0
    rem-long/2addr v2, v4
    long-to-float v2, v2
    int-to-float v0, v0
    div-float/2addr v2, v0
    cmpg-float v0, v2, v1
    if-gez v0, :L3
    const/high16 v0, 16256
    rem-float/2addr v2, v0
    add-float v1, v2, v0
    goto :L4
  :L3
    move v1, v2
  :L4
    return v1
.end method

.method public hideNow()Z
  .registers 2
    const/4 v0, 0
  .line 229
    invoke-virtual { p0, v0, v0, v0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisible(ZZZ)Z
    move-result v0
    return v0
.end method

.method public isHiding()Z
  .registers 2
  .line 224
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-nez v0, :L1
  :L0
    iget-boolean v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockHideAnimationRunning:Z
    if-eqz v0, :L2
  :L1
    const/4 v0, 1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    return v0
.end method

.method public isRunning()Z
  .registers 2
  .line 216
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->isShowing()Z
    move-result v0
    if-nez v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->isHiding()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    return v0
.end method

.method public isShowing()Z
  .registers 2
  .line 220
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->showAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-nez v0, :L1
  :L0
    iget-boolean v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockShowAnimationRunning:Z
    if-eqz v0, :L2
  :L1
    const/4 v0, 1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    return v0
.end method

.method public registerAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
  .registers 3
  .line 134
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
    if-nez v0, :L0
  .line 135
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
  :L0
  .line 137
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  .line 138
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
    return-void
.end method

.method public setAlpha(I)V
  .registers 2
  .line 339
    iput p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->totalAlpha:I
  .line 340
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->invalidateSelf()V
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .line 350
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->paint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
  .line 351
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->invalidateSelf()V
    return-void
.end method

.method setGrowFraction(F)V
  .registers 3
  .line 430
    iget v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->growFraction:F
    cmpl-float v0, v0, p1
    if-eqz v0, :L0
  .line 431
    iput p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->growFraction:F
  .line 432
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->invalidateSelf()V
  :L0
    return-void
.end method

.method setInternalAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
  .registers 2
  .line 173
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->internalAnimationCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    return-void
.end method

.method setMockHideAnimationRunning(ZF)V
  .registers 3
  .line 446
    iput-boolean p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockHideAnimationRunning:Z
  .line 447
    iput p2, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockGrowFraction:F
    return-void
.end method

.method setMockPhaseFraction(F)V
  .registers 2
  .line 452
    iput p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockPhaseFraction:F
    return-void
.end method

.method setMockShowAnimationRunning(ZF)V
  .registers 3
  .line 439
    iput-boolean p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockShowAnimationRunning:Z
  .line 440
    iput p2, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->mockGrowFraction:F
    return-void
.end method

.method public setVisible(ZZ)Z
  .registers 4
    const/4 v0, 1
  .line 234
    invoke-virtual { p0, p1, p2, v0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisible(ZZZ)Z
    move-result p1
    return p1
.end method

.method public setVisible(ZZZ)Z
  .registers 6
  .line 247
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
    iget-object v1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->context:Landroid/content/Context;
  .line 248
    invoke-virtual { v1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;->getSystemAnimatorDurationScale(Landroid/content/ContentResolver;)F
    move-result v0
    if-eqz p3, :L0
    const/4 p3, 0
    cmpl-float p3, v0, p3
    if-lez p3, :L0
    const/4 p3, 1
    goto :L1
  :L0
    const/4 p3, 0
  :L1
  .line 251
    invoke-virtual { p0, p1, p2, p3 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisibleInternal(ZZZ)Z
    move-result p1
    return p1
.end method

.method setVisibleInternal(ZZZ)Z
  .registers 8
  .line 264
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->maybeInitializeAnimators()V
  .line 265
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->isVisible()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    if-nez p1, :L0
    return v1
  :L0
    if-eqz p1, :L1
  .line 270
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->showAnimator:Landroid/animation/ValueAnimator;
    goto :L2
  :L1
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideAnimator:Landroid/animation/ValueAnimator;
  :L2
    if-eqz p1, :L3
  .line 271
    iget-object v2, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideAnimator:Landroid/animation/ValueAnimator;
    goto :L4
  :L3
    iget-object v2, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->showAnimator:Landroid/animation/ValueAnimator;
  :L4
    const/4 v3, 1
    if-nez p3, :L8
  .line 275
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result p2
    if-eqz p2, :L5
  .line 278
    new-array p2, v3, [Landroid/animation/ValueAnimator;
    aput-object v2, p2, v1
    invoke-direct { p0, p2 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->cancelAnimatorsWithoutCallbacks([Landroid/animation/ValueAnimator;)V
  :L5
  .line 282
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result p2
    if-eqz p2, :L6
  .line 283
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->end()V
    goto :L7
  :L6
  .line 285
    new-array p2, v3, [Landroid/animation/ValueAnimator;
    aput-object v0, p2, v1
    invoke-direct { p0, p2 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->endAnimatorsWithoutCallbacks([Landroid/animation/ValueAnimator;)V
  :L7
  .line 289
    invoke-super { p0, p1, v1 }, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z
    move-result p1
    return p1
  :L8
  .line 292
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result p3
    if-eqz p3, :L9
    return v1
  :L9
    if-eqz p1, :L11
  .line 299
    invoke-super { p0, p1, v1 }, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z
    move-result p3
    if-eqz p3, :L10
    goto :L11
  :L10
    move p3, v1
    goto :L12
  :L11
    move p3, v3
  :L12
    if-eqz p1, :L13
  .line 301
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->isShowAnimationEnabled()Z
    move-result p1
    goto :L14
  :L13
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->isHideAnimationEnabled()Z
    move-result p1
  :L14
    if-nez p1, :L15
  .line 304
    new-array p1, v3, [Landroid/animation/ValueAnimator;
    aput-object v0, p1, v1
    invoke-direct { p0, p1 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->endAnimatorsWithoutCallbacks([Landroid/animation/ValueAnimator;)V
    return p3
  :L15
    if-nez p2, :L17
  .line 308
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isPaused()Z
    move-result p1
    if-nez p1, :L16
    goto :L17
  :L16
  .line 312
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->resume()V
    goto :L18
  :L17
  .line 310
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  :L18
    return p3
.end method

.method public start()V
  .registers 3
    const/4 v0, 1
    const/4 v1, 0
  .line 205
    invoke-virtual { p0, v0, v0, v1 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisibleInternal(ZZZ)Z
    return-void
.end method

.method public stop()V
  .registers 3
    const/4 v0, 0
    const/4 v1, 1
  .line 211
    invoke-virtual { p0, v0, v1, v0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisibleInternal(ZZZ)Z
    return-void
.end method

.method public unregisterAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)Z
  .registers 3
  .line 150
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
    if-eqz v0, :L1
    invoke-interface { v0, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 151
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 152
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 0
  .line 153
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->animationCallbacks:Ljava/util/List;
  :L0
    const/4 p1, 1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method
