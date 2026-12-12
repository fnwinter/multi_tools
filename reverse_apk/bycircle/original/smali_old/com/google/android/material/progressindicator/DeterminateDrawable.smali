.class public final Lcom/google/android/material/progressindicator/DeterminateDrawable;
.super Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;
.source "DeterminateDrawable.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<S:",
    "Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;",
    ">",
    "Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;"
  }
.end annotation

.field private final static AMPLITUDE_ANIMATION_DURATION_MS:I = 500

.field private final static FULL_AMPLITUDE_FRACTION_MAX:F = 0.9F

.field private final static FULL_AMPLITUDE_FRACTION_MIN:F = 0.1F

.field final static GAP_RAMP_DOWN_THRESHOLD:F = 0.01F

.field private final static INDICATOR_LENGTH_IN_LEVEL:Landroidx/dynamicanimation/animation/FloatPropertyCompat;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/dynamicanimation/animation/FloatPropertyCompat<",
      "Lcom/google/android/material/progressindicator/DeterminateDrawable<",
      "*>;>;"
    }
  .end annotation
.end field

.field private final static MAX_DRAWABLE_LEVEL:I = 10000

.field private final static PHASE_ANIMATION_DURATION_MS:I = 1000

.field private final static SPRING_FORCE_STIFFNESS:F = 50.0F

.field private final activeIndicator:Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;

.field private amplitudeAnimator:Landroid/animation/ValueAnimator;

.field private amplitudeInterpolator:Landroid/animation/TimeInterpolator;

.field private amplitudeOffInterpolator:Landroid/animation/TimeInterpolator;

.field private amplitudeOnInterpolator:Landroid/animation/TimeInterpolator;

.field private drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/android/material/progressindicator/DrawingDelegate<",
      "TS;>;"
    }
  .end annotation
.end field

.field private final phaseAnimator:Landroid/animation/ValueAnimator;

.field private skipAnimationOnLevelChange:Z

.field private final springAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;

.field private final springForce:Landroidx/dynamicanimation/animation/SpringForce;

.field private targetAmplitudeFraction:F

.method static constructor <clinit>()V
  .registers 2
  .line 408
    new-instance v0, Lcom/google/android/material/progressindicator/DeterminateDrawable$1;
    const-string v1, "indicatorLevel"
    invoke-direct { v0, v1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable$1;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->INDICATOR_LENGTH_IN_LEVEL:Landroidx/dynamicanimation/animation/FloatPropertyCompat;
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;Lcom/google/android/material/progressindicator/DrawingDelegate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;",
      "Lcom/google/android/material/progressindicator/DrawingDelegate<",
      "TS;>;)V"
    }
  .end annotation
  .registers 7
  .line 79
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;-><init>(Landroid/content/Context;Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;)V
    const/4 p1, 0
  .line 67
    iput-boolean p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->skipAnimationOnLevelChange:Z
  .line 81
    invoke-virtual { p0, p3 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->setDrawingDelegate(Lcom/google/android/material/progressindicator/DrawingDelegate;)V
  .line 82
    new-instance p1, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;
    invoke-direct { p1 }, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->activeIndicator:Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;
    const/4 p3, 1
  .line 83
    iput-boolean p3, p1, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;->isDeterminate:Z
  .line 86
    new-instance p1, Landroidx/dynamicanimation/animation/SpringForce;
    invoke-direct { p1 }, Landroidx/dynamicanimation/animation/SpringForce;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->springForce:Landroidx/dynamicanimation/animation/SpringForce;
    const/high16 v0, 16256
  .line 88
    invoke-virtual { p1, v0 }, Landroidx/dynamicanimation/animation/SpringForce;->setDampingRatio(F)Landroidx/dynamicanimation/animation/SpringForce;
    const/high16 v1, 16968
  .line 89
    invoke-virtual { p1, v1 }, Landroidx/dynamicanimation/animation/SpringForce;->setStiffness(F)Landroidx/dynamicanimation/animation/SpringForce;
  .line 91
    new-instance v1, Landroidx/dynamicanimation/animation/SpringAnimation;
    sget-object v2, Lcom/google/android/material/progressindicator/DeterminateDrawable;->INDICATOR_LENGTH_IN_LEVEL:Landroidx/dynamicanimation/animation/FloatPropertyCompat;
    invoke-direct { v1, p0, v2 }, Landroidx/dynamicanimation/animation/SpringAnimation;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/FloatPropertyCompat;)V
    iput-object v1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->springAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;
  .line 92
    invoke-virtual { v1, p1 }, Landroidx/dynamicanimation/animation/SpringAnimation;->setSpring(Landroidx/dynamicanimation/animation/SpringForce;)Landroidx/dynamicanimation/animation/SpringAnimation;
  .line 95
    new-instance p1, Landroid/animation/ValueAnimator;
    invoke-direct { p1 }, Landroid/animation/ValueAnimator;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->phaseAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v1, 1000
  .line 96
    invoke-virtual { p1, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    const/4 v1, 2
  .line 97
    new-array v1, v1, [F
    fill-array-data v1, :L1
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
    const/4 v1, -1
  .line 98
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
  .line 99
    new-instance v1, Lcom/google/android/material/progressindicator/DeterminateDrawable$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0, p2 }, Lcom/google/android/material/progressindicator/DeterminateDrawable$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/material/progressindicator/DeterminateDrawable;Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;)V
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 107
    invoke-virtual { p2, p3 }, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->hasWavyEffect(Z)Z
    move-result p3
    if-eqz p3, :L0
    iget p2, p2, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->waveSpeed:I
    if-eqz p2, :L0
  .line 108
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  :L0
  .line 111
    invoke-virtual { p0, v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->setGrowFraction(F)V
    return-void
  :L1
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method static synthetic access$000(Lcom/google/android/material/progressindicator/DeterminateDrawable;)F
  .registers 1
  .line 38
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getIndicatorFraction()F
    move-result p0
    return p0
.end method

.method static synthetic access$100(Lcom/google/android/material/progressindicator/DeterminateDrawable;F)V
  .registers 2
  .line 38
    invoke-direct { p0, p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->setIndicatorFraction(F)V
    return-void
.end method

.method static synthetic access$200(Lcom/google/android/material/progressindicator/DeterminateDrawable;I)V
  .registers 2
  .line 38
    invoke-direct { p0, p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->maybeStartAmplitudeAnimator(I)V
    return-void
.end method

.method public static createCircularDrawable(Landroid/content/Context;Lcom/google/android/material/progressindicator/CircularProgressIndicatorSpec;)Lcom/google/android/material/progressindicator/DeterminateDrawable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/google/android/material/progressindicator/CircularProgressIndicatorSpec;",
      ")",
      "Lcom/google/android/material/progressindicator/DeterminateDrawable<",
      "Lcom/google/android/material/progressindicator/CircularProgressIndicatorSpec;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 177
    new-instance v0, Lcom/google/android/material/progressindicator/CircularDrawingDelegate;
    invoke-direct { v0, p1 }, Lcom/google/android/material/progressindicator/CircularDrawingDelegate;-><init>(Lcom/google/android/material/progressindicator/CircularProgressIndicatorSpec;)V
    invoke-static { p0, p1, v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->createCircularDrawable(Landroid/content/Context;Lcom/google/android/material/progressindicator/CircularProgressIndicatorSpec;Lcom/google/android/material/progressindicator/CircularDrawingDelegate;)Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object p0
    return-object p0
.end method

.method static createCircularDrawable(Landroid/content/Context;Lcom/google/android/material/progressindicator/CircularProgressIndicatorSpec;Lcom/google/android/material/progressindicator/CircularDrawingDelegate;)Lcom/google/android/material/progressindicator/DeterminateDrawable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/google/android/material/progressindicator/CircularProgressIndicatorSpec;",
      "Lcom/google/android/material/progressindicator/CircularDrawingDelegate;",
      ")",
      "Lcom/google/android/material/progressindicator/DeterminateDrawable<",
      "Lcom/google/android/material/progressindicator/CircularProgressIndicatorSpec;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 193
    new-instance v0, Lcom/google/android/material/progressindicator/DeterminateDrawable;
    invoke-direct { v0, p0, p1, p2 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;-><init>(Landroid/content/Context;Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;Lcom/google/android/material/progressindicator/DrawingDelegate;)V
    return-object v0
.end method

.method public static createLinearDrawable(Landroid/content/Context;Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;)Lcom/google/android/material/progressindicator/DeterminateDrawable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;",
      ")",
      "Lcom/google/android/material/progressindicator/DeterminateDrawable<",
      "Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 148
    new-instance v0, Lcom/google/android/material/progressindicator/LinearDrawingDelegate;
    invoke-direct { v0, p1 }, Lcom/google/android/material/progressindicator/LinearDrawingDelegate;-><init>(Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;)V
    invoke-static { p0, p1, v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->createLinearDrawable(Landroid/content/Context;Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;Lcom/google/android/material/progressindicator/LinearDrawingDelegate;)Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object p0
    return-object p0
.end method

.method static createLinearDrawable(Landroid/content/Context;Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;Lcom/google/android/material/progressindicator/LinearDrawingDelegate;)Lcom/google/android/material/progressindicator/DeterminateDrawable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;",
      "Lcom/google/android/material/progressindicator/LinearDrawingDelegate;",
      ")",
      "Lcom/google/android/material/progressindicator/DeterminateDrawable<",
      "Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 164
    new-instance v0, Lcom/google/android/material/progressindicator/DeterminateDrawable;
    invoke-direct { v0, p0, p1, p2 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;-><init>(Landroid/content/Context;Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;Lcom/google/android/material/progressindicator/DrawingDelegate;)V
    return-object v0
.end method

.method private getAmplitudeFractionFromLevel(I)F
  .registers 3
    int-to-float p1, p1
    const/high16 v0, 17530
    cmpl-float v0, p1, v0
    if-ltz v0, :L0
    const v0, 1175232512
    cmpg-float p1, p1, v0
    if-gtz p1, :L0
    const/high16 p1, 16256
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private getIndicatorFraction()F
  .registers 2
  .line 376
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->activeIndicator:Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;
    iget v0, v0, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;->endFraction:F
    return v0
.end method

.method private maybeInitializeAmplitudeAnimator()V
  .registers 4
  .line 115
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    return-void
  :L0
  .line 119
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->context:Landroid/content/Context;
    sget v1, Lcom/google/android/material/R$attr;->motionEasingStandardInterpolator:I
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 120
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeOnInterpolator:Landroid/animation/TimeInterpolator;
  .line 122
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->context:Landroid/content/Context;
    sget v1, Lcom/google/android/material/R$attr;->motionEasingEmphasizedAccelerateInterpolator:I
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 123
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeOffInterpolator:Landroid/animation/TimeInterpolator;
  .line 127
    new-instance v0, Landroid/animation/ValueAnimator;
    invoke-direct { v0 }, Landroid/animation/ValueAnimator;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v1, 500
  .line 128
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 129
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
    const/4 v1, 2
    new-array v1, v1, [F
    fill-array-data v1, :L1
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
  .line 130
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 131
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/google/android/material/progressindicator/DeterminateDrawable$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/progressindicator/DeterminateDrawable;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    return-void
  :L1
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method private maybeStartAmplitudeAnimator(I)V
  .registers 4
  .line 298
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->hasWavyEffect(Z)Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 301
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->maybeInitializeAmplitudeAnimator()V
  .line 302
    invoke-direct { p0, p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getAmplitudeFractionFromLevel(I)F
    move-result p1
  .line 303
    iget v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->targetAmplitudeFraction:F
    cmpl-float v0, p1, v0
    if-eqz v0, :L3
  .line 304
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L1
  .line 305
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
  .line 307
    iput p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->targetAmplitudeFraction:F
    const/high16 v0, 16256
    cmpl-float p1, p1, v0
    if-nez p1, :L2
  .line 309
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeOnInterpolator:Landroid/animation/TimeInterpolator;
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeInterpolator:Landroid/animation/TimeInterpolator;
  .line 310
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    goto :L4
  :L2
  .line 312
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeOffInterpolator:Landroid/animation/TimeInterpolator;
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeInterpolator:Landroid/animation/TimeInterpolator;
  .line 313
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->reverse()V
    goto :L4
  :L3
  .line 315
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-nez v0, :L4
  .line 316
    invoke-direct { p0, p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->setAmplitudeFraction(F)V
  :L4
    return-void
.end method

.method private setAmplitudeFraction(F)V
  .registers 3
  .line 385
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->activeIndicator:Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;
    iput p1, v0, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;->amplitudeFraction:F
  .line 386
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->invalidateSelf()V
    return-void
.end method

.method private setIndicatorFraction(F)V
  .registers 3
  .line 380
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->activeIndicator:Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;
    iput p1, v0, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;->endFraction:F
  .line 381
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->invalidateSelf()V
    return-void
.end method

.method public addSpringAnimationEndListener(Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;)V
  .registers 3
  .line 198
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->springAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;
    invoke-virtual { v0, p1 }, Landroidx/dynamicanimation/animation/SpringAnimation;->addEndListener(Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;)Landroidx/dynamicanimation/animation/DynamicAnimation;
    return-void
.end method

.method public bridge synthetic clearAnimationCallbacks()V
  .registers 1
  .line 38
    invoke-super { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->clearAnimationCallbacks()V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 11
  .line 324
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/Rect;->isEmpty()Z
    move-result v0
    if-nez v0, :L5
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->isVisible()Z
    move-result v0
    if-eqz v0, :L5
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->clipBounds:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z
    move-result v0
    if-nez v0, :L0
    goto/16 :L5
  :L0
  .line 329
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 330
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
  .line 331
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getGrowFraction()F
    move-result v3
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->isShowing()Z
    move-result v4
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->isHiding()Z
    move-result v5
    move-object v1, p1
  .line 330
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->validateSpecAndAdjustCanvas(Landroid/graphics/Canvas;Landroid/graphics/Rect;FZZ)V
  .line 333
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->activeIndicator:Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getPhaseFraction()F
    move-result v1
    iput v1, v0, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;->phaseFraction:F
  .line 335
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->paint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 336
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->paint:Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 338
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->activeIndicator:Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;
    iget-object v1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget-object v1, v1, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indicatorColors:[I
    const/4 v8, 0
    aget v1, v1, v8
    iput v1, v0, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;->color:I
  .line 339
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indicatorTrackGapSize:I
    if-lez v0, :L3
  .line 344
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
    instance-of v0, v0, Lcom/google/android/material/progressindicator/LinearDrawingDelegate;
    if-eqz v0, :L1
  .line 345
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indicatorTrackGapSize:I
    goto :L2
  :L1
  .line 346
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indicatorTrackGapSize:I
    int-to-float v0, v0
  .line 348
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getIndicatorFraction()F
    move-result v1
    const/4 v2, 0
    const v3, 1008981770
    invoke-static { v1, v2, v3 }, Landroidx/core/math/MathUtils;->clamp(FFF)F
    move-result v1
    mul-float/2addr v0, v1
    div-float/2addr v0, v3
    float-to-int v0, v0
  :L2
    move v7, v0
  .line 350
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
    iget-object v2, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->paint:Landroid/graphics/Paint;
  .line 353
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getIndicatorFraction()F
    move-result v3
    iget-object v1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v5, v1, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackColor:I
  .line 356
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getAlpha()I
    move-result v6
    const/high16 v4, 16256
    move-object v1, p1
  .line 350
    invoke-virtual/range { v0 .. v7 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->fillTrack(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFIII)V
    goto :L4
  :L3
  .line 359
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
    iget-object v2, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->paint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v5, v1, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackColor:I
  .line 365
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getAlpha()I
    move-result v6
    const/4 v7, 0
    const/4 v3, 0
    const/high16 v4, 16256
    move-object v1, p1
  .line 359
    invoke-virtual/range { v0 .. v7 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->fillTrack(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFIII)V
  :L4
  .line 368
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
    iget-object v1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->paint:Landroid/graphics/Paint;
    iget-object v2, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->activeIndicator:Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getAlpha()I
    move-result v3
    invoke-virtual { v0, p1, v1, v2, v3 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->fillIndicator(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;I)V
  .line 369
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
    iget-object v1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->paint:Landroid/graphics/Paint;
    iget-object v2, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->baseSpec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget-object v2, v2, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indicatorColors:[I
    aget v2, v2, v8
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getAlpha()I
    move-result v3
    invoke-virtual { v0, p1, v1, v2, v3 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->drawStopIndicator(Landroid/graphics/Canvas;Landroid/graphics/Paint;II)V
  .line 370
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  :L5
    return-void
.end method

.method public bridge synthetic getAlpha()I
  .registers 2
  .line 38
    invoke-super { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->getAlpha()I
    move-result v0
    return v0
.end method

.method getDrawingDelegate()Lcom/google/android/material/progressindicator/DrawingDelegate;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/android/material/progressindicator/DrawingDelegate<",
      "TS;>;"
    }
  .end annotation
  .registers 2
  .line 391
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
    return-object v0
.end method

.method public getIntrinsicHeight()I
  .registers 2
  .line 276
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->getPreferredHeight()I
    move-result v0
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 2
  .line 271
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->getPreferredWidth()I
    move-result v0
    return v0
.end method

.method public bridge synthetic getOpacity()I
  .registers 2
  .line 38
    invoke-super { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->getOpacity()I
    move-result v0
    return v0
.end method

.method public bridge synthetic hideNow()Z
  .registers 2
  .line 38
    invoke-super { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideNow()Z
    move-result v0
    return v0
.end method

.method public bridge synthetic isHiding()Z
  .registers 2
  .line 38
    invoke-super { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->isHiding()Z
    move-result v0
    return v0
.end method

.method public bridge synthetic isRunning()Z
  .registers 2
  .line 38
    invoke-super { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->isRunning()Z
    move-result v0
    return v0
.end method

.method public bridge synthetic isShowing()Z
  .registers 2
  .line 38
    invoke-super { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->isShowing()Z
    move-result v0
    return v0
.end method

.method public jumpToCurrentState()V
  .registers 3
  .line 245
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->springAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;
    invoke-virtual { v0 }, Landroidx/dynamicanimation/animation/SpringAnimation;->skipToEnd()V
  .line 246
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getLevel()I
    move-result v0
    int-to-float v0, v0
    const v1, 1176256512
    div-float/2addr v0, v1
    invoke-direct { p0, v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->setIndicatorFraction(F)V
    return-void
.end method

.method synthetic lambda$maybeInitializeAmplitudeAnimator$1$com\u002dgoogle\u002dandroid\u002dmaterial\u002dprogressindicator\u002dDeterminateDrawable(Landroid/animation/ValueAnimator;)V
  .registers 4
  .line 133
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->activeIndicator:Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeInterpolator:Landroid/animation/TimeInterpolator;
    iget-object v1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->amplitudeAnimator:Landroid/animation/ValueAnimator;
  .line 134
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->getAnimatedFraction()F
    move-result v1
    invoke-interface { v0, v1 }, Landroid/animation/TimeInterpolator;->getInterpolation(F)F
    move-result v0
    iput v0, p1, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;->amplitudeFraction:F
    return-void
.end method

.method synthetic lambda$new$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dprogressindicator\u002dDeterminateDrawable(Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 0
    const/4 p2, 1
  .line 101
    invoke-virtual { p1, p2 }, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->hasWavyEffect(Z)Z
    move-result p2
    if-eqz p2, :L0
    iget p1, p1, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->waveSpeed:I
    if-eqz p1, :L0
  .line 103
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->isVisible()Z
    move-result p1
    if-eqz p1, :L0
  .line 104
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->invalidateSelf()V
  :L0
    return-void
.end method

.method protected onLevelChange(I)Z
  .registers 5
  .line 257
    invoke-direct { p0, p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getAmplitudeFractionFromLevel(I)F
    move-result v0
  .line 258
    iget-boolean v1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->skipAnimationOnLevelChange:Z
    const v2, 1176256512
    if-eqz v1, :L0
  .line 259
    iget-object v1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->springAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;
    invoke-virtual { v1 }, Landroidx/dynamicanimation/animation/SpringAnimation;->skipToEnd()V
    int-to-float p1, p1
    div-float/2addr p1, v2
  .line 260
    invoke-direct { p0, p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->setIndicatorFraction(F)V
  .line 261
    invoke-direct { p0, v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->setAmplitudeFraction(F)V
    goto :L1
  :L0
  .line 263
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->springAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getIndicatorFraction()F
    move-result v1
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1 }, Landroidx/dynamicanimation/animation/SpringAnimation;->setStartValue(F)Landroidx/dynamicanimation/animation/DynamicAnimation;
  .line 264
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->springAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroidx/dynamicanimation/animation/SpringAnimation;->animateToFinalPosition(F)V
  :L1
    const/4 p1, 1
    return p1
.end method

.method public bridge synthetic registerAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 38
    invoke-super { p0, p1 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->registerAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
    return-void
.end method

.method public removeSpringAnimationEndListener(Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;)V
  .registers 3
  .line 203
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->springAnimation:Landroidx/dynamicanimation/animation/SpringAnimation;
    invoke-virtual { v0, p1 }, Landroidx/dynamicanimation/animation/SpringAnimation;->removeEndListener(Landroidx/dynamicanimation/animation/DynamicAnimation$OnAnimationEndListener;)V
    return-void
.end method

.method public bridge synthetic setAlpha(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 38
    invoke-super { p0, p1 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setAlpha(I)V
    return-void
.end method

.method public bridge synthetic setColorFilter(Landroid/graphics/ColorFilter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 38
    invoke-super { p0, p1 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setColorFilter(Landroid/graphics/ColorFilter;)V
    return-void
.end method

.method setDrawingDelegate(Lcom/google/android/material/progressindicator/DrawingDelegate;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/progressindicator/DrawingDelegate<",
      "TS;>;)V"
    }
  .end annotation
  .registers 2
  .line 395
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->drawingDelegate:Lcom/google/android/material/progressindicator/DrawingDelegate;
    return-void
.end method

.method setEnforcedDrawing(Z)V
  .registers 3
    if-eqz p1, :L0
  .line 399
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->phaseAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-nez v0, :L0
  .line 400
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->phaseAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    goto :L1
  :L0
    if-nez p1, :L1
  .line 401
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->phaseAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result p1
    if-eqz p1, :L1
  .line 402
    iget-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->phaseAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
    return-void
.end method

.method setLevelByFraction(F)V
  .registers 3
    const v0, 1176256512
    mul-float/2addr p1, v0
    float-to-int p1, p1
  .line 287
    invoke-virtual { p0, p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->setLevel(I)Z
    return-void
.end method

.method public bridge synthetic setVisible(ZZ)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 38
    invoke-super { p0, p1, p2 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisible(ZZ)Z
    move-result p1
    return p1
.end method

.method public bridge synthetic setVisible(ZZZ)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null
    }
  .end annotation
  .registers 4
  .line 38
    invoke-super { p0, p1, p2, p3 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisible(ZZZ)Z
    move-result p1
    return p1
.end method

.method setVisibleInternal(ZZZ)Z
  .registers 5
  .line 226
    invoke-super { p0, p1, p2, p3 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisibleInternal(ZZZ)Z
    move-result p1
  .line 228
    iget-object p2, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
    iget-object p3, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->context:Landroid/content/Context;
  .line 229
    invoke-virtual { p3 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p3
    invoke-virtual { p2, p3 }, Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;->getSystemAnimatorDurationScale(Landroid/content/ContentResolver;)F
    move-result p2
    const/4 p3, 0
    cmpl-float p3, p2, p3
    if-nez p3, :L0
    const/4 p2, 1
  .line 231
    iput-boolean p2, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->skipAnimationOnLevelChange:Z
    goto :L1
  :L0
    const/4 p3, 0
  .line 233
    iput-boolean p3, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->skipAnimationOnLevelChange:Z
  .line 234
    iget-object p3, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->springForce:Landroidx/dynamicanimation/animation/SpringForce;
    const/high16 v0, 16968
    div-float/2addr v0, p2
    invoke-virtual { p3, v0 }, Landroidx/dynamicanimation/animation/SpringForce;->setStiffness(F)Landroidx/dynamicanimation/animation/SpringForce;
  :L1
    return p1
.end method

.method public bridge synthetic start()V
  .registers 1
  .line 38
    invoke-super { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->start()V
    return-void
.end method

.method public bridge synthetic stop()V
  .registers 1
  .line 38
    invoke-super { p0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->stop()V
    return-void
.end method

.method public bridge synthetic unregisterAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 38
    invoke-super { p0, p1 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->unregisterAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)Z
    move-result p1
    return p1
.end method
