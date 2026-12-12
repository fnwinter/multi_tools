.class public abstract Lcom/google/android/material/progressindicator/BaseProgressIndicator;
.super Landroid/widget/ProgressBar;
.source "BaseProgressIndicator.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/progressindicator/BaseProgressIndicator$HideAnimationBehavior;,
    Lcom/google/android/material/progressindicator/BaseProgressIndicator$ShowAnimationBehavior;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<S:",
    "Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;",
    ">",
    "Landroid/widget/ProgressBar;"
  }
.end annotation

.field final static DEFAULT_OPACITY:F = 0.2F

.field final static DEF_STYLE_RES:I = 0

.field public final static HIDE_ESCAPE:I = 3

.field public final static HIDE_INWARD:I = 2

.field public final static HIDE_NONE:I = 0

.field public final static HIDE_OUTWARD:I = 1

.field final static MAX_ALPHA:I = 255

.field final static MAX_HIDE_DELAY:I = 1000

.field public final static SHOW_INWARD:I = 2

.field public final static SHOW_NONE:I = 0

.field public final static SHOW_OUTWARD:I = 1

.field animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;

.field private final delayedHide:Ljava/lang/Runnable;

.field private final delayedShow:Ljava/lang/Runnable;

.field private final hideAnimationCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;

.field initialized:Z

.field private isIndeterminateModeChangeRequested:Z

.field private isParentDoneInitializing:Z

.field private lastShowStartTime:J

.field private final minHideDelay:I

.field private final showDelay:I

.field spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TS;"
    }
  .end annotation
.end field

.field private storedProgress:I

.field private storedProgressAnimated:Z

.field private final switchIndeterminateModeCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;

.field private visibilityAfterHide:I

.method static constructor <clinit>()V
  .registers 1
  .line 83
    sget v0, Lcom/google/android/material/R$style;->Widget_MaterialComponents_ProgressIndicator:I
    sput v0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->DEF_STYLE_RES:I
    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 12
  .line 145
    sget v0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v0 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const-wide/16 v0, -1
  .line 125
    iput-wide v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->lastShowStartTime:J
    const/4 p1, 0
  .line 130
    iput-boolean p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminateModeChangeRequested:Z
    const/4 v0, 4
  .line 133
    iput v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->visibilityAfterHide:I
  .line 980
    new-instance v0, Lcom/google/android/material/progressindicator/BaseProgressIndicator$1;
    invoke-direct { v0, p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator$1;-><init>(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)V
    iput-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedShow:Ljava/lang/Runnable;
  .line 993
    new-instance v0, Lcom/google/android/material/progressindicator/BaseProgressIndicator$2;
    invoke-direct { v0, p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator$2;-><init>(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)V
    iput-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedHide:Ljava/lang/Runnable;
  .line 1008
    new-instance v0, Lcom/google/android/material/progressindicator/BaseProgressIndicator$3;
    invoke-direct { v0, p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator$3;-><init>(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)V
    iput-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->switchIndeterminateModeCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
  .line 1023
    new-instance v0, Lcom/google/android/material/progressindicator/BaseProgressIndicator$4;
    invoke-direct { v0, p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator$4;-><init>(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)V
    iput-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->hideAnimationCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
  .line 149
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getContext()Landroid/content/Context;
    move-result-object v1
  .line 151
    invoke-virtual { p0, v1, p2 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->createSpec(Landroid/content/Context;Landroid/util/AttributeSet;)Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
  .line 154
    sget-object v3, Lcom/google/android/material/R$styleable;->BaseProgressIndicator:[I
    new-array v6, p1, [I
    move-object v2, p2
    move v4, p3
    move v5, p4
  .line 155
    invoke-static/range { v1 .. v6 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 157
    sget p2, Lcom/google/android/material/R$styleable;->BaseProgressIndicator_showDelay:I
    const/4 p3, -1
    invoke-virtual { p1, p2, p3 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
    iput p2, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->showDelay:I
  .line 158
    sget p2, Lcom/google/android/material/R$styleable;->BaseProgressIndicator_minHideDelay:I
    invoke-virtual { p1, p2, p3 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
    const/16 p3, 1000
  .line 159
    invoke-static { p2, p3 }, Ljava/lang/Math;->min(II)I
    move-result p2
    iput p2, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->minHideDelay:I
  .line 160
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 162
    new-instance p1, Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
    invoke-direct { p1 }, Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
    const/4 p1, 1
  .line 163
    iput-boolean p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isParentDoneInitializing:Z
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)V
  .registers 1
  .line 72
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->internalShow()V
    return-void
.end method

.method static synthetic access$100(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)V
  .registers 1
  .line 72
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->internalHide()V
    return-void
.end method

.method static synthetic access$202(Lcom/google/android/material/progressindicator/BaseProgressIndicator;J)J
  .registers 3
  .line 72
    iput-wide p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->lastShowStartTime:J
    return-wide p1
.end method

.method static synthetic access$300(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)I
  .registers 1
  .line 72
    iget p0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->storedProgress:I
    return p0
.end method

.method static synthetic access$400(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)Z
  .registers 1
  .line 72
    iget-boolean p0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->storedProgressAnimated:Z
    return p0
.end method

.method static synthetic access$500(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)Z
  .registers 1
  .line 72
    iget-boolean p0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminateModeChangeRequested:Z
    return p0
.end method

.method static synthetic access$600(Lcom/google/android/material/progressindicator/BaseProgressIndicator;)I
  .registers 1
  .line 72
    iget p0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->visibilityAfterHide:I
    return p0
.end method

.method private getCurrentDrawingDelegate()Lcom/google/android/material/progressindicator/DrawingDelegate;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/android/material/progressindicator/DrawingDelegate<",
      "TS;>;"
    }
  .end annotation
  .registers 3
  .line 383
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminate()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L2
  .line 384
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 386
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->getDrawingDelegate()Lcom/google/android/material/progressindicator/DrawingDelegate;
    move-result-object v1
  :L1
    return-object v1
  :L2
  .line 388
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    if-nez v0, :L3
    goto :L4
  :L3
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->getDrawingDelegate()Lcom/google/android/material/progressindicator/DrawingDelegate;
    move-result-object v1
  :L4
    return-object v1
.end method

.method private internalHide()V
  .registers 4
  .line 261
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getCurrentDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;
    const/4 v1, 0
    const/4 v2, 1
  .line 262
    invoke-virtual { v0, v1, v1, v2 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisible(ZZZ)Z
  .line 264
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isNoLongerNeedToBeVisible()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 4
  .line 265
    invoke-virtual { p0, v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setVisibility(I)V
  :L0
    return-void
.end method

.method private internalShow()V
  .registers 3
  .line 225
    iget v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->minHideDelay:I
    if-lez v0, :L0
  .line 227
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->lastShowStartTime:J
  :L0
    const/4 v0, 0
  .line 229
    invoke-virtual { p0, v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setVisibility(I)V
    return-void
.end method

.method private isNoLongerNeedToBeVisible()Z
  .registers 2
  .line 501
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->isVisible()Z
    move-result v0
    if-nez v0, :L1
  :L0
  .line 502
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L2
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->isVisible()Z
    move-result v0
    if-nez v0, :L1
    goto :L2
  :L1
    const/4 v0, 0
    goto :L3
  :L2
    const/4 v0, 1
  :L3
    return v0
.end method

.method private registerAnimationCallbacks()V
  .registers 3
  .line 171
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->registerSwitchIndeterminateModeCallback()V
  .line 174
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 175
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->hideAnimationCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->registerAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
  :L0
  .line 178
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L1
  .line 179
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->hideAnimationCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->registerAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
  :L1
    return-void
.end method

.method private unregisterAnimationCallbacks()V
  .registers 3
  .line 194
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 195
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->hideAnimationCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->unregisterAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)Z
  .line 196
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->getAnimatorDelegate()Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;->unregisterAnimatorsCompleteCallback()V
  :L0
  .line 198
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L1
  .line 199
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->hideAnimationCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->unregisterAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)Z
  :L1
    return-void
.end method

.method protected applyNewVisibility(Z)V
  .registers 5
  .line 288
    iget-boolean v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isParentDoneInitializing:Z
    if-nez v0, :L0
    return-void
  :L0
  .line 292
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getCurrentDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;
  .line 293
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->visibleToUser()Z
    move-result v1
    const/4 v2, 0
    invoke-virtual { v0, v1, v2, p1 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisible(ZZZ)Z
    return-void
.end method

.method abstract createSpec(Landroid/content/Context;Landroid/util/AttributeSet;)Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Landroid/util/AttributeSet;",
      ")TS;"
    }
  .end annotation
.end method

.method public getCurrentDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 377
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminate()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
  :L1
    return-object v0
.end method

.method public getHideAnimationBehavior()I
  .registers 2
  .line 857
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->hideAnimationBehavior:I
    return v0
.end method

.method public bridge synthetic getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 72
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    return-object v0
.end method

.method public getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/android/material/progressindicator/IndeterminateDrawable<",
      "TS;>;"
    }
  .end annotation
  .registers 2
  .line 443
    invoke-super { p0 }, Landroid/widget/ProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    return-object v0
.end method

.method public getIndicatorColor()[I
  .registers 2
  .line 577
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget-object v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indicatorColors:[I
    return-object v0
.end method

.method public getIndicatorTrackGapSize()I
  .registers 2
  .line 696
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indicatorTrackGapSize:I
    return v0
.end method

.method public bridge synthetic getProgressDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 72
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    return-object v0
.end method

.method public getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/android/material/progressindicator/DeterminateDrawable<",
      "TS;>;"
    }
  .end annotation
  .registers 2
  .line 437
    invoke-super { p0 }, Landroid/widget/ProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/progressindicator/DeterminateDrawable;
    return-object v0
.end method

.method public getShowAnimationBehavior()I
  .registers 2
  .line 832
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->showAnimationBehavior:I
    return v0
.end method

.method public getTrackColor()I
  .registers 2
  .line 613
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackColor:I
    return v0
.end method

.method public getTrackCornerRadius()I
  .registers 2
  .line 640
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackCornerRadius:I
    return v0
.end method

.method public getTrackCornerRadiusFraction()F
  .registers 2
  .line 667
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackCornerRadiusFraction:F
    return v0
.end method

.method public getTrackThickness()I
  .registers 2
  .line 550
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackThickness:I
    return v0
.end method

.method public getWaveAmplitude()I
  .registers 2
  .line 722
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->waveAmplitude:I
    return v0
.end method

.method public getWaveSpeed()I
  .registers 2
  .line 809
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->waveSpeed:I
    return v0
.end method

.method public getWavelengthDeterminate()I
  .registers 2
  .line 746
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->wavelengthDeterminate:I
    return v0
.end method

.method public getWavelengthIndeterminate()I
  .registers 2
  .line 772
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->wavelengthIndeterminate:I
    return v0
.end method

.method public hide()V
  .registers 7
  .line 237
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getVisibility()I
    move-result v0
    if-eqz v0, :L0
  .line 239
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedShow:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->removeCallbacks(Ljava/lang/Runnable;)Z
    return-void
  :L0
  .line 243
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedHide:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 244
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->lastShowStartTime:J
    sub-long/2addr v0, v2
  .line 245
    iget v2, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->minHideDelay:I
    int-to-long v3, v2
    cmp-long v3, v0, v3
    if-ltz v3, :L1
  .line 247
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedHide:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
  :L1
  .line 250
    iget-object v3, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedHide:Ljava/lang/Runnable;
    int-to-long v4, v2
    sub-long/2addr v4, v0
    invoke-virtual { p0, v3, v4, v5 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public invalidate()V
  .registers 2
  .line 359
    invoke-super { p0 }, Landroid/widget/ProgressBar;->invalidate()V
  .line 360
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getCurrentDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 361
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getCurrentDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
  :L0
    return-void
.end method

.method isEffectivelyVisible()Z
  .registers 4
    move-object v0, p0
  :L0
  .line 482
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L1
    return v2
  :L1
  .line 485
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    const/4 v1, 1
    if-nez v0, :L3
  .line 487
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getWindowVisibility()I
    move-result v0
    if-nez v0, :L2
    move v2, v1
  :L2
    return v2
  :L3
  .line 489
    instance-of v2, v0, Landroid/view/View;
    if-nez v2, :L4
    return v1
  :L4
  .line 492
    check-cast v0, Landroid/view/View;
    goto :L0
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .line 298
    invoke-super { p0 }, Landroid/widget/ProgressBar;->onAttachedToWindow()V
  .line 299
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->registerAnimationCallbacks()V
  .line 301
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->visibleToUser()Z
    move-result v0
    if-eqz v0, :L0
  .line 302
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->internalShow()V
  :L0
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .line 309
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedHide:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 310
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedShow:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 311
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getCurrentDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideNow()Z
  .line 312
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->unregisterAnimationCallbacks()V
  .line 313
    invoke-super { p0 }, Landroid/widget/ProgressBar;->onDetachedFromWindow()V
    return-void
.end method

.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
  .catchall { :L0 .. :L5 } :L6
  .catchall { :L7 .. :L8 } :L6
  .registers 7
    monitor-enter p0
  :L0
  .line 320
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v0
  .line 321
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingLeft()I
    move-result v1
    if-nez v1, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingTop()I
    move-result v1
    if-eqz v1, :L2
  :L1
  .line 322
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingLeft()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingTop()I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { p1, v1, v2 }, Landroid/graphics/Canvas;->translate(FF)V
  :L2
  .line 324
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingRight()I
    move-result v1
    if-nez v1, :L3
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingBottom()I
    move-result v1
    if-eqz v1, :L4
  :L3
  .line 325
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getWidth()I
    move-result v1
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingLeft()I
    move-result v2
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingRight()I
    move-result v3
    add-int/2addr v2, v3
    sub-int/2addr v1, v2
  .line 326
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getHeight()I
    move-result v2
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingTop()I
    move-result v3
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingBottom()I
    move-result v4
    add-int/2addr v3, v4
    sub-int/2addr v2, v3
    const/4 v3, 0
  .line 327
    invoke-virtual { p1, v3, v3, v1, v2 }, Landroid/graphics/Canvas;->clipRect(IIII)Z
  :L4
  .line 331
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getCurrentDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 333
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  :L5
  .line 334
    monitor-exit p0
    return-void
  :L6
    move-exception p1
  :L7
    monitor-exit p0
  :L8
    throw p1
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .line 369
    invoke-super/range { p0 .. p5 }, Landroid/widget/ProgressBar;->onLayout(ZIIII)V
  .line 370
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getCurrentDrawingDelegate()Lcom/google/android/material/progressindicator/DrawingDelegate;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->invalidateCachedPaths()V
    return-void
.end method

.method protected declared-synchronized onMeasure(II)V
  .catchall { :L0 .. :L1 } :L8
  .catchall { :L2 .. :L7 } :L8
  .catchall { :L9 .. :L10 } :L8
  .registers 5
    monitor-enter p0
  :L0
  .line 338
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getCurrentDrawingDelegate()Lcom/google/android/material/progressindicator/DrawingDelegate;
    move-result-object v0
  :L1
    if-nez v0, :L2
  .line 340
    monitor-exit p0
    return-void
  :L2
  .line 347
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->getPreferredWidth()I
    move-result v1
    if-gez v1, :L3
  .line 348
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getSuggestedMinimumWidth()I
    move-result v1
    invoke-static { v1, p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getDefaultSize(II)I
    move-result p1
    goto :L4
  :L3
  .line 349
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->getPreferredWidth()I
    move-result p1
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingLeft()I
    move-result v1
    add-int/2addr p1, v1
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingRight()I
    move-result v1
    add-int/2addr p1, v1
  :L4
  .line 351
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->getPreferredHeight()I
    move-result v1
    if-gez v1, :L5
  .line 352
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getSuggestedMinimumHeight()I
    move-result v0
    invoke-static { v0, p2 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getDefaultSize(II)I
    move-result p2
    goto :L6
  :L5
  .line 353
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DrawingDelegate;->getPreferredHeight()I
    move-result p2
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingTop()I
    move-result v0
    add-int/2addr p2, v0
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getPaddingBottom()I
    move-result v0
    add-int/2addr p2, v0
  :L6
  .line 354
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setMeasuredDimension(II)V
  :L7
  .line 355
    monitor-exit p0
    return-void
  :L8
    move-exception p1
  :L9
    monitor-exit p0
  :L10
    throw p1
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
  .registers 3
  .line 271
    invoke-super { p0, p1, p2 }, Landroid/widget/ProgressBar;->onVisibilityChanged(Landroid/view/View;I)V
    if-nez p2, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 272
    invoke-virtual { p0, p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->applyNewVisibility(Z)V
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
  .registers 2
  .line 277
    invoke-super { p0, p1 }, Landroid/widget/ProgressBar;->onWindowVisibilityChanged(I)V
    const/4 p1, 0
  .line 278
    invoke-virtual { p0, p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->applyNewVisibility(Z)V
    return-void
.end method

.method registerSwitchIndeterminateModeCallback()V
  .registers 3
  .line 184
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 187
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
  .line 188
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->getAnimatorDelegate()Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->switchIndeterminateModeCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
  .line 189
    invoke-virtual { v0, v1 }, Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;->registerAnimatorsCompleteCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
  :L0
    return-void
.end method

.method public setAnimatorDurationScaleProvider(Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;)V
  .registers 3
  .line 964
    iput-object p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
  .line 965
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 966
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    iput-object p1, v0, Lcom/google/android/material/progressindicator/DeterminateDrawable;->animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
  :L0
  .line 968
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L1
  .line 969
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v0
    iput-object p1, v0, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
  :L1
    return-void
.end method

.method public setHideAnimationBehavior(I)V
  .registers 3
  .line 869
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->hideAnimationBehavior:I
  .line 870
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->invalidate()V
    return-void
.end method

.method public declared-synchronized setIndeterminate(Z)V
  .catchall { :L0 .. :L1 } :L7
  .catchall { :L2 .. :L6 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 4
    monitor-enter p0
  :L0
  .line 515
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminate()Z
    move-result v0
  :L1
    if-ne p1, v0, :L2
  .line 517
    monitor-exit p0
    return-void
  :L2
  .line 523
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getCurrentDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;
    if-eqz v0, :L3
  .line 525
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideNow()Z
  :L3
  .line 527
    invoke-super { p0, p1 }, Landroid/widget/ProgressBar;->setIndeterminate(Z)V
  .line 529
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getCurrentDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;
    const/4 v0, 0
    if-eqz p1, :L4
  .line 531
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->visibleToUser()Z
    move-result v1
    invoke-virtual { p1, v1, v0, v0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->setVisible(ZZZ)Z
  :L4
  .line 533
    instance-of v1, p1, Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    if-eqz v1, :L5
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->visibleToUser()Z
    move-result v1
    if-eqz v1, :L5
  .line 534
    check-cast p1, Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->getAnimatorDelegate()Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;->startAnimator()V
  :L5
  .line 538
    iput-boolean v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminateModeChangeRequested:Z
  :L6
  .line 539
    monitor-exit p0
    return-void
  :L7
    move-exception p1
  :L8
    monitor-exit p0
  :L9
    throw p1
.end method

.method public setIndeterminateAnimatorDurationScale(F)V
  .registers 3
  .line 953
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indeterminateAnimatorDurationScale:F
    cmpl-float v0, v0, p1
    if-eqz v0, :L0
  .line 954
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indeterminateAnimatorDurationScale:F
  .line 955
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->getAnimatorDelegate()Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;->invalidateSpecValues()V
  :L0
    return-void
.end method

.method public setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 423
    instance-of v0, p1, Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    if-eqz v0, :L0
  .line 424
    move-object v0, p1
    check-cast v0, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/DrawableWithAnimatedVisibilityChange;->hideNow()Z
  .line 425
    invoke-super { p0, p1 }, Landroid/widget/ProgressBar;->setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L1
  :L0
  .line 426
    iget-boolean v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->initialized:Z
    if-nez v0, :L2
  .line 427
    invoke-super { p0, p1 }, Landroid/widget/ProgressBar;->setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
    return-void
  :L2
  .line 429
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Cannot set framework drawable as indeterminate drawable."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public varargs setIndicatorColor([I)V
  .registers 5
  .line 589
    array-length v0, p1
    if-nez v0, :L0
    const/4 p1, 1
  .line 591
    new-array p1, p1, [I
  .line 594
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Landroidx/appcompat/R$attr;->colorPrimary:I
    const/4 v2, -1
  .line 593
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/content/Context;II)I
    move-result v0
    const/4 v1, 0
    aput v0, p1, v1
  :L0
  .line 597
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndicatorColor()[I
    move-result-object v0
    invoke-static { v0, p1 }, Ljava/util/Arrays;->equals([I[I)Z
    move-result v0
    if-nez v0, :L1
  .line 598
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iput-object p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indicatorColors:[I
  .line 599
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->getAnimatorDelegate()Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;->invalidateSpecValues()V
  .line 600
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->invalidate()V
  :L1
    return-void
.end method

.method public setIndicatorTrackGapSize(I)V
  .registers 3
  .line 708
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indicatorTrackGapSize:I
    if-eq v0, p1, :L0
  .line 709
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->indicatorTrackGapSize:I
  .line 710
    iget-object p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->validateSpec()V
  .line 711
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->invalidate()V
  :L0
    return-void
.end method

.method public declared-synchronized setProgress(I)V
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L3 .. :L4 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 3
    monitor-enter p0
  :L0
  .line 884
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminate()Z
    move-result v0
  :L1
    if-eqz v0, :L2
  .line 885
    monitor-exit p0
    return-void
  :L2
    const/4 v0, 0
  :L3
  .line 887
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setProgressCompat(IZ)V
  :L4
  .line 888
    monitor-exit p0
    return-void
  :L5
    move-exception p1
  :L6
    monitor-exit p0
  :L7
    throw p1
.end method

.method public setProgressCompat(IZ)V
  .registers 4
  .line 901
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminate()Z
    move-result v0
    if-eqz v0, :L2
  .line 902
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
    if-eqz v0, :L3
  .line 905
    iput p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->storedProgress:I
  .line 906
    iput-boolean p2, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->storedProgressAnimated:Z
    const/4 p1, 1
  .line 907
    iput-boolean p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminateModeChangeRequested:Z
  .line 909
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->isVisible()Z
    move-result p1
    if-eqz p1, :L1
    iget-object p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->animatorDurationScaleProvider:Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;
  .line 911
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p2
  .line 910
    invoke-virtual { p1, p2 }, Lcom/google/android/material/progressindicator/AnimatorDurationScaleProvider;->getSystemAnimatorDurationScale(Landroid/content/ContentResolver;)F
    move-result p1
    const/4 p2, 0
    cmpl-float p1, p1, p2
    if-nez p1, :L0
    goto :L1
  :L0
  .line 915
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->getAnimatorDelegate()Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;->requestCancelAnimatorAfterCurrentCycle()V
    goto :L3
  :L1
  .line 913
    iget-object p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->switchIndeterminateModeCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;->onAnimationEnd(Landroid/graphics/drawable/Drawable;)V
    goto :L3
  :L2
  .line 921
    invoke-super { p0, p1 }, Landroid/widget/ProgressBar;->setProgress(I)V
  .line 923
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object p1
    if-eqz p1, :L3
    if-nez p2, :L3
  .line 924
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->jumpToCurrentState()V
  :L3
    return-void
.end method

.method public setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 4
  .line 400
    instance-of v0, p1, Lcom/google/android/material/progressindicator/DeterminateDrawable;
    if-eqz v0, :L0
  .line 401
    check-cast p1, Lcom/google/android/material/progressindicator/DeterminateDrawable;
  .line 402
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->hideNow()Z
  .line 403
    invoke-super { p0, p1 }, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 407
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgress()I
    move-result v0
    int-to-float v0, v0
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getMax()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v0, v1
    invoke-virtual { p1, v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->setLevelByFraction(F)V
    goto :L1
  :L0
  .line 408
    iget-boolean v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->initialized:Z
    if-nez v0, :L2
  .line 409
    invoke-super { p0, p1 }, Landroid/widget/ProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
    return-void
  :L2
  .line 411
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Cannot set framework drawable as progress drawable."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setShowAnimationBehavior(I)V
  .registers 3
  .line 844
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->showAnimationBehavior:I
  .line 845
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->invalidate()V
    return-void
.end method

.method public setTrackColor(I)V
  .registers 3
  .line 625
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackColor:I
    if-eq v0, p1, :L0
  .line 626
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackColor:I
  .line 627
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->invalidate()V
  :L0
    return-void
.end method

.method public setTrackCornerRadius(I)V
  .registers 4
  .line 652
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackCornerRadius:I
    if-eq v0, p1, :L0
  .line 653
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackThickness:I
    div-int/lit8 v1, v1, 2
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackCornerRadius:I
  .line 654
    iget-object p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    const/4 v0, 0
    iput-boolean v0, p1, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->useRelativeTrackCornerRadius:Z
  .line 655
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->invalidate()V
  :L0
    return-void
.end method

.method public setTrackCornerRadiusFraction(F)V
  .registers 4
  .line 680
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackCornerRadiusFraction:F
    cmpl-float v0, v0, p1
    if-eqz v0, :L0
  .line 681
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    const/high16 v1, 16128
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackCornerRadiusFraction:F
  .line 682
    iget-object p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    const/4 v0, 1
    iput-boolean v0, p1, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->useRelativeTrackCornerRadius:Z
  .line 683
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->invalidate()V
  :L0
    return-void
.end method

.method public setTrackThickness(I)V
  .registers 3
  .line 562
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackThickness:I
    if-eq v0, p1, :L0
  .line 563
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->trackThickness:I
  .line 564
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->requestLayout()V
  :L0
    return-void
.end method

.method public setVisibilityAfterHide(I)V
  .registers 3
    if-eqz p1, :L1
    const/4 v0, 4
    if-eq p1, v0, :L1
    const/16 v0, 8
    if-ne p1, v0, :L0
    goto :L1
  :L0
  .line 936
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "The component's visibility must be one of VISIBLE, INVISIBLE, and GONE defined in View."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 940
    iput p1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->visibilityAfterHide:I
    return-void
.end method

.method public setWaveAmplitude(I)V
  .registers 3
  .line 732
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->waveAmplitude:I
    if-eq v0, p1, :L0
  .line 733
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->waveAmplitude:I
  .line 734
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->requestLayout()V
  :L0
    return-void
.end method

.method public setWaveSpeed(I)V
  .registers 3
  .line 819
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->waveSpeed:I
  .line 820
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object p1
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->waveSpeed:I
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    invoke-virtual { p1, v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->setEnforcedDrawing(Z)V
    return-void
.end method

.method public setWavelength(I)V
  .registers 2
  .line 798
    invoke-virtual { p0, p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setWavelengthDeterminate(I)V
  .line 799
    invoke-virtual { p0, p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setWavelengthIndeterminate(I)V
    return-void
.end method

.method public setWavelengthDeterminate(I)V
  .registers 3
  .line 756
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->wavelengthDeterminate:I
    if-eq v0, p1, :L0
  .line 757
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->wavelengthDeterminate:I
  .line 758
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminate()Z
    move-result p1
    if-nez p1, :L0
  .line 759
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->requestLayout()V
  :L0
    return-void
.end method

.method public setWavelengthIndeterminate(I)V
  .registers 3
  .line 782
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->wavelengthIndeterminate:I
    if-eq v0, p1, :L0
  .line 783
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
    iput p1, v0, Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;->wavelengthIndeterminate:I
  .line 784
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isIndeterminate()Z
    move-result p1
    if-eqz p1, :L0
  .line 785
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->requestLayout()V
  :L0
    return-void
.end method

.method public show()V
  .registers 4
  .line 210
    iget v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->showDelay:I
    if-lez v0, :L0
  .line 211
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedShow:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 212
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedShow:Ljava/lang/Runnable;
    iget v1, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->showDelay:I
    int-to-long v1, v1
    invoke-virtual { p0, v0, v1, v2 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L1
  :L0
  .line 214
    iget-object v0, p0, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->delayedShow:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  :L1
    return-void
.end method

.method visibleToUser()Z
  .registers 2
  .line 451
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isAttachedToWindow()Z
    move-result v0
    if-eqz v0, :L0
  .line 452
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->getWindowVisibility()I
    move-result v0
    if-nez v0, :L0
  .line 453
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->isEffectivelyVisible()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method
