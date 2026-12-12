.class public Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;
.super Landroid/graphics/drawable/Drawable;
.implements Landroid/graphics/drawable/Animatable;
.source "CircularProgressDrawable.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;,
    Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$ProgressDrawableSize;
  }
.end annotation

.field private final static ANIMATION_DURATION:I = 1332

.field private final static ARROW_HEIGHT:I = 5

.field private final static ARROW_HEIGHT_LARGE:I = 6

.field private final static ARROW_WIDTH:I = 10

.field private final static ARROW_WIDTH_LARGE:I = 12

.field private final static CENTER_RADIUS:F = 7.5F

.field private final static CENTER_RADIUS_LARGE:F = 11.0F

.field private final static COLORS:[I

.field private final static COLOR_CHANGE_OFFSET:F = 0.75F

.field public final static DEFAULT:I = 1

.field private final static GROUP_FULL_ROTATION:F = 216.0F

.field public final static LARGE:I = 0

.field private final static LINEAR_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private final static MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private final static MAX_PROGRESS_ARC:F = 0.8F

.field private final static MIN_PROGRESS_ARC:F = 0.01F

.field private final static RING_ROTATION:F = 0.20999998F

.field private final static SHRINK_OFFSET:F = 0.5F

.field private final static STROKE_WIDTH:F = 2.5F

.field private final static STROKE_WIDTH_LARGE:F = 3.0F

.field private mAnimator:Landroid/animation/Animator;

.field mFinishing:Z

.field private mResources:Landroid/content/res/Resources;

.field private final mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;

.field private mRotation:F

.field mRotationCount:F

.method static constructor <clinit>()V
  .registers 1
  .line 67
    new-instance v0, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    sput-object v0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->LINEAR_INTERPOLATOR:Landroid/view/animation/Interpolator;
  .line 68
    new-instance v0, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v0 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
    sput-object v0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;
    const/high16 v0, -256
  .line 97
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->COLORS:[I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .line 138
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 139
    invoke-static { p1 }, Landroidx/core/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/content/Context;
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    iput-object p1, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mResources:Landroid/content/res/Resources;
  .line 141
    new-instance p1, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-direct { p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;-><init>()V
    iput-object p1, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
  .line 142
    sget-object v0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->COLORS:[I
    invoke-virtual { p1, v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setColors([I)V
    const/high16 p1, 16416
  .line 144
    invoke-virtual { p0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->setStrokeWidth(F)V
  .line 145
    invoke-direct { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->setupAnimators()V
    return-void
.end method

.method private applyFinishTranslation(FLandroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;)V
  .registers 7
  .line 516
    invoke-virtual { p0, p1, p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->updateRingColor(FLandroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;)V
  .line 517
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingRotation()F
    move-result v0
    const v1, 1061997773
    div-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v0
    const-wide/high16 v2, 16368
    add-double/2addr v0, v2
    double-to-float v0, v0
  .line 519
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingStartTrim()F
    move-result v1
  .line 520
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingEndTrim()F
    move-result v2
    const v3, 1008981770
    sub-float/2addr v2, v3
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingStartTrim()F
    move-result v3
    sub-float/2addr v2, v3
    mul-float/2addr v2, p1
    add-float/2addr v1, v2
  .line 522
    invoke-virtual { p2, v1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setStartTrim(F)V
  .line 523
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingEndTrim()F
    move-result v1
    invoke-virtual { p2, v1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setEndTrim(F)V
  .line 524
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingRotation()F
    move-result v1
  .line 525
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingRotation()F
    move-result v2
    sub-float/2addr v0, v2
    mul-float/2addr v0, p1
    add-float/2addr v1, v0
  .line 526
    invoke-virtual { p2, v1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setRotation(F)V
    return-void
.end method

.method private evaluateColorChange(FII)I
  .registers 10
    shr-int/lit8 v0, p2, 24
    and-int/lit16 v0, v0, 255
    shr-int/lit8 v1, p2, 16
    and-int/lit16 v1, v1, 255
    shr-int/lit8 v2, p2, 8
    and-int/lit16 v2, v2, 255
    and-int/lit16 p2, p2, 255
    shr-int/lit8 v3, p3, 24
    and-int/lit16 v3, v3, 255
    shr-int/lit8 v4, p3, 16
    and-int/lit16 v4, v4, 255
    shr-int/lit8 v5, p3, 8
    and-int/lit16 v5, v5, 255
    and-int/lit16 p3, p3, 255
    sub-int/2addr v3, v0
    int-to-float v3, v3
    mul-float/2addr v3, p1
    float-to-int v3, v3
    add-int/2addr v0, v3
    shl-int/lit8 v0, v0, 24
    sub-int/2addr v4, v1
    int-to-float v3, v4
    mul-float/2addr v3, p1
    float-to-int v3, v3
    add-int/2addr v1, v3
    shl-int/lit8 v1, v1, 16
    or-int/2addr v0, v1
    sub-int/2addr v5, v2
    int-to-float v1, v5
    mul-float/2addr v1, p1
    float-to-int v1, v1
    add-int/2addr v2, v1
    shl-int/lit8 v1, v2, 8
    or-int/2addr v0, v1
    sub-int/2addr p3, p2
    int-to-float p3, p3
    mul-float/2addr p1, p3
    float-to-int p1, p1
    add-int/2addr p2, p1
    or-int p1, v0, p2
    return p1
.end method

.method private getRotation()F
  .registers 2
  .line 428
    iget v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRotation:F
    return v0
.end method

.method private setRotation(F)V
  .registers 2
  .line 424
    iput p1, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRotation:F
    return-void
.end method

.method private setSizeParameters(FFFF)V
  .registers 7
  .line 151
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
  .line 152
    iget-object v1, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mResources:Landroid/content/res/Resources;
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
  .line 153
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p2, v1
  .line 155
    invoke-virtual { v0, p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setStrokeWidth(F)V
    mul-float/2addr p1, v1
  .line 156
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setCenterRadius(F)V
    const/4 p1, 0
  .line 157
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setColorIndex(I)V
    mul-float/2addr p3, v1
    mul-float/2addr p4, v1
  .line 158
    invoke-virtual { v0, p3, p4 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setArrowDimensions(FF)V
    return-void
.end method

.method private setupAnimators()V
  .registers 4
  .line 566
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    const/4 v1, 2
  .line 567
    new-array v1, v1, [F
    fill-array-data v1, :L0
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 568
    new-instance v2, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$1;
    invoke-direct { v2, p0, v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$1;-><init>(Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    const/4 v2, -1
  .line 577
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
    const/4 v2, 1
  .line 578
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setRepeatMode(I)V
  .line 579
    sget-object v2, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->LINEAR_INTERPOLATOR:Landroid/view/animation/Interpolator;
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 580
    new-instance v2, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$2;
    invoke-direct { v2, p0, v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$2;-><init>(Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 615
    iput-object v1, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mAnimator:Landroid/animation/Animator;
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method applyTransformation(FLandroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;Z)V
  .registers 11
  .line 534
    iget-boolean v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mFinishing:Z
    if-eqz v0, :L0
  .line 535
    invoke-direct { p0, p1, p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->applyFinishTranslation(FLandroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;)V
    return-void
  :L0
    const/high16 v0, 16256
    cmpl-float v1, p1, v0
    if-nez v1, :L2
    if-eqz p3, :L1
    goto :L2
  :L1
    return-void
  :L2
  .line 539
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingRotation()F
    move-result p3
    const/high16 v1, 16128
    cmpg-float v2, p1, v1
    const v3, 1008981770
    const v4, 1061830001
    if-gez v2, :L3
    div-float v0, p1, v1
  .line 544
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingStartTrim()F
    move-result v1
  .line 545
    sget-object v2, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;
  .line 546
    invoke-interface { v2, v0 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v0
    mul-float/2addr v0, v4
    add-float/2addr v0, v3
    add-float/2addr v0, v1
    goto :L4
  :L3
    sub-float v2, p1, v1
    div-float/2addr v2, v1
  .line 549
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingStartTrim()F
    move-result v1
    add-float/2addr v1, v4
  .line 550
    sget-object v5, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;
  .line 551
    invoke-interface { v5, v2 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v2
    sub-float/2addr v0, v2
    mul-float/2addr v0, v4
    add-float/2addr v0, v3
    sub-float v0, v1, v0
    move v6, v1
    move v1, v0
    move v0, v6
  :L4
    const v2, 1045891644
    mul-float/2addr v2, p1
    add-float/2addr p3, v2
  .line 556
    iget v2, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRotationCount:F
    add-float/2addr p1, v2
    const/high16 v2, 17240
    mul-float/2addr p1, v2
  .line 558
    invoke-virtual { p2, v1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setStartTrim(F)V
  .line 559
    invoke-virtual { p2, v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setEndTrim(F)V
  .line 560
    invoke-virtual { p2, p3 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setRotation(F)V
  .line 561
    invoke-direct { p0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->setRotation(F)V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 6
  .line 399
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
  .line 400
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 401
    iget v1, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRotation:F
    invoke-virtual { v0 }, Landroid/graphics/Rect;->exactCenterX()F
    move-result v2
    invoke-virtual { v0 }, Landroid/graphics/Rect;->exactCenterY()F
    move-result v3
    invoke-virtual { p1, v1, v2, v3 }, Landroid/graphics/Canvas;->rotate(FFF)V
  .line 402
    iget-object v1, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v1, p1, v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->draw(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V
  .line 403
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    return-void
.end method

.method public getAlpha()I
  .registers 2
  .line 414
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getAlpha()I
    move-result v0
    return v0
.end method

.method public getArrowEnabled()Z
  .registers 2
  .line 271
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getShowArrow()Z
    move-result v0
    return v0
.end method

.method public getArrowHeight()F
  .registers 2
  .line 251
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getArrowHeight()F
    move-result v0
    return v0
.end method

.method public getArrowScale()F
  .registers 2
  .line 290
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getArrowScale()F
    move-result v0
    return v0
.end method

.method public getArrowWidth()F
  .registers 2
  .line 242
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getArrowWidth()F
    move-result v0
    return v0
.end method

.method public getBackgroundColor()I
  .registers 2
  .line 360
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getBackgroundColor()I
    move-result v0
    return v0
.end method

.method public getCenterRadius()F
  .registers 2
  .line 202
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getCenterRadius()F
    move-result v0
    return v0
.end method

.method public getColorSchemeColors()[I
  .registers 2
  .line 382
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getColors()[I
    move-result-object v0
    return-object v0
.end method

.method public getEndTrim()F
  .registers 2
  .line 318
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getEndTrim()F
    move-result v0
    return v0
.end method

.method public getOpacity()I
  .registers 2
    const/4 v0, -3
    return v0
.end method

.method public getProgressRotation()F
  .registers 2
  .line 341
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getRotation()F
    move-result v0
    return v0
.end method

.method public getStartTrim()F
  .registers 2
  .line 309
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartTrim()F
    move-result v0
    return v0
.end method

.method public getStrokeCap()Landroid/graphics/Paint$Cap;
  .registers 2
  .line 233
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStrokeCap()Landroid/graphics/Paint$Cap;
    move-result-object v0
    return-object v0
.end method

.method public getStrokeWidth()F
  .registers 2
  .line 183
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStrokeWidth()F
    move-result v0
    return v0
.end method

.method public isRunning()Z
  .registers 2
  .line 438
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->isRunning()Z
    move-result v0
    return v0
.end method

.method public setAlpha(I)V
  .registers 3
  .line 408
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setAlpha(I)V
  .line 409
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setArrowDimensions(FF)V
  .registers 4
  .line 261
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1, p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setArrowDimensions(FF)V
  .line 262
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setArrowEnabled(Z)V
  .registers 3
  .line 280
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setShowArrow(Z)V
  .line 281
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setArrowScale(F)V
  .registers 3
  .line 299
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setArrowScale(F)V
  .line 300
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setBackgroundColor(I)V
  .registers 3
  .line 371
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setBackgroundColor(I)V
  .line 372
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setCenterRadius(F)V
  .registers 3
  .line 212
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setCenterRadius(F)V
  .line 213
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .line 419
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setColorFilter(Landroid/graphics/ColorFilter;)V
  .line 420
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public varargs setColorSchemeColors([I)V
  .registers 3
  .line 392
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setColors([I)V
  .line 393
    iget-object p1, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setColorIndex(I)V
  .line 394
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setProgressRotation(F)V
  .registers 3
  .line 350
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setRotation(F)V
  .line 351
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setStartEndTrim(FF)V
  .registers 4
  .line 330
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setStartTrim(F)V
  .line 331
    iget-object p1, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { p1, p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setEndTrim(F)V
  .line 332
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .registers 3
  .line 222
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 223
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setStrokeWidth(F)V
  .registers 3
  .line 192
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setStrokeWidth(F)V
  .line 193
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public setStyle(I)V
  .registers 5
    if-nez p1, :L0
    const/high16 p1, 16704
    const/high16 v0, 16576
    const/high16 v1, 16688
    const/high16 v2, 16448
  .line 169
    invoke-direct { p0, v1, v2, p1, v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->setSizeParameters(FFFF)V
    goto :L1
  :L0
    const/high16 p1, 16672
    const/high16 v0, 16544
    const/high16 v1, 16624
    const/high16 v2, 16416
  .line 172
    invoke-direct { p0, v1, v2, p1, v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->setSizeParameters(FFFF)V
  :L1
  .line 174
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method public start()V
  .registers 4
  .line 446
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->cancel()V
  .line 447
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->storeOriginals()V
  .line 449
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getEndTrim()F
    move-result v0
    iget-object v1, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartTrim()F
    move-result v1
    cmpl-float v0, v0, v1
    if-eqz v0, :L0
    const/4 v0, 1
  .line 450
    iput-boolean v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mFinishing:Z
  .line 451
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mAnimator:Landroid/animation/Animator;
    const-wide/16 v1, 666
    invoke-virtual { v0, v1, v2 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 452
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
    return-void
  :L0
  .line 454
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setColorIndex(I)V
  .line 455
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->resetOriginals()V
  .line 456
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mAnimator:Landroid/animation/Animator;
    const-wide/16 v1, 1332
    invoke-virtual { v0, v1, v2 }, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;
  .line 457
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->start()V
    return-void
.end method

.method public stop()V
  .registers 3
  .line 466
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mAnimator:Landroid/animation/Animator;
    invoke-virtual { v0 }, Landroid/animation/Animator;->cancel()V
    const/4 v0, 0
  .line 467
    invoke-direct { p0, v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->setRotation(F)V
  .line 468
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setShowArrow(Z)V
  .line 469
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0, v1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setColorIndex(I)V
  .line 470
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->mRing:Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;
    invoke-virtual { v0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->resetOriginals()V
  .line 471
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->invalidateSelf()V
    return-void
.end method

.method updateRingColor(FLandroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;)V
  .registers 5
    const/high16 v0, 16192
    cmpl-float v1, p1, v0
    if-lez v1, :L0
    sub-float/2addr p1, v0
    const/high16 v0, 16000
    div-float/2addr p1, v0
  .line 501
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingColor()I
    move-result v0
  .line 502
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getNextColor()I
    move-result v1
  .line 500
    invoke-direct { p0, p1, v0, v1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable;->evaluateColorChange(FII)I
    move-result p1
    invoke-virtual { p2, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setColor(I)V
    return-void
  :L0
  .line 504
    invoke-virtual { p2 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->getStartingColor()I
    move-result p1
    invoke-virtual { p2, p1 }, Landroidx/swiperefreshlayout/widget/CircularProgressDrawable$Ring;->setColor(I)V
    return-void
.end method
