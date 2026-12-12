.class public Lcom/kongzue/dialogx/util/views/ProgressView;
.super Landroid/view/View;
.implements Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
.source "ProgressView.java"

.field public static PROGRESSING_ANIMATOR_DURATION:J = 1000L

.field public final static STATUS_ERROR:I = 3

.field public final static STATUS_LOADING:I = 0

.field public final static STATUS_PROGRESSING:I = 4

.field public final static STATUS_SUCCESS:I = 1

.field public final static STATUS_WARNING:I = 2

.field public static TIP_ANIMATOR_DURATION:J = 300L

.field private color:I

.field private currentRotateDegrees:F

.field private followAnimator:Landroid/animation/ValueAnimator;

.field private followRotateDegrees:F

.field private halfSweepA:F

.field private halfSweepAMaxValue:F

.field private halfSweepAMinValue:F

.field private interpolator:Landroid/view/animation/Interpolator;

.field private isInited:Z

.field private line1X:I

.field private line1Y:I

.field private line2X:I

.field private line2Y:I

.field private mCenterX:F

.field private mCenterY:F

.field mPaint:Landroid/graphics/Paint;

.field private mRadius:F

.field private noShowLoading:Z

.field private nowLoadingProgressEndAngle:F

.field private nowLoadingProgressValue:F

.field private oval:Landroid/graphics/RectF;

.field private rotateAnimator:Landroid/animation/ValueAnimator;

.field private status:I

.field private successStep:I

.field private tickAnimator:Landroid/animation/ValueAnimator;

.field private tickAnimatorValue:F

.field private tickShowRunnable:Ljava/lang/Runnable;

.field waitArticulationAnimationRunnable:Ljava/lang/Runnable;

.field private width:I

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 58
    invoke-direct { p0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 52
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    const/high16 v0, 16384
  .line 54
    invoke-direct { p0, v0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->dip2px(F)I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->width:I
    const/4 v0, -1
  .line 55
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->color:I
    const/high16 v0, 17204
  .line 79
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepAMaxValue:F
    const/high16 v0, 17056
  .line 80
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepAMinValue:F
  .line 84
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
  .line 86
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->isInited:Z
    const/high16 v0, 17096
  .line 144
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mRadius:F
  .line 156
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->successStep:I
  .line 270
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1X:I
  .line 271
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1Y:I
  .line 272
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2X:I
  .line 273
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2Y:I
    const/4 p1, 0
  .line 59
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/util/views/ProgressView;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 4
  .line 63
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 0
  .line 52
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    const/high16 v0, 16384
  .line 54
    invoke-direct { p0, v0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->dip2px(F)I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->width:I
    const/4 v0, -1
  .line 55
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->color:I
    const/high16 v0, 17204
  .line 79
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepAMaxValue:F
    const/high16 v0, 17056
  .line 80
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepAMinValue:F
  .line 84
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
  .line 86
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->isInited:Z
    const/high16 v0, 17096
  .line 144
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mRadius:F
  .line 156
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->successStep:I
  .line 270
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1X:I
  .line 271
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1Y:I
  .line 272
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2X:I
  .line 273
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2Y:I
  .line 64
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/ProgressView;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyleAttr"
    }
  .end annotation
  .registers 4
  .line 68
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 0
  .line 52
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    const/high16 p3, 16384
  .line 54
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/util/views/ProgressView;->dip2px(F)I
    move-result p3
    iput p3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->width:I
    const/4 p3, -1
  .line 55
    iput p3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->color:I
    const/high16 p3, 17204
  .line 79
    iput p3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepAMaxValue:F
    const/high16 p3, 17056
  .line 80
    iput p3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepAMinValue:F
  .line 84
    new-instance p3, Landroid/graphics/Paint;
    invoke-direct { p3 }, Landroid/graphics/Paint;-><init>()V
    iput-object p3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
  .line 86
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->isInited:Z
    const/high16 p3, 17096
  .line 144
    iput p3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mRadius:F
  .line 156
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->successStep:I
  .line 270
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1X:I
  .line 271
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1Y:I
  .line 272
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2X:I
  .line 273
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2Y:I
  .line 69
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/ProgressView;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$002(Lcom/kongzue/dialogx/util/views/ProgressView;F)F
  .registers 2
  .line 39
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->currentRotateDegrees:F
    return p1
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/util/views/ProgressView;F)F
  .registers 2
  .line 39
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->followRotateDegrees:F
    return p1
.end method

.method static synthetic access$200(Lcom/kongzue/dialogx/util/views/ProgressView;ILandroid/view/animation/Interpolator;)V
  .registers 3
  .line 39
    invoke-direct { p0, p1, p2 }, Lcom/kongzue/dialogx/util/views/ProgressView;->initTipAnimator(ILandroid/view/animation/Interpolator;)V
    return-void
.end method

.method static synthetic access$300(Lcom/kongzue/dialogx/util/views/ProgressView;)I
  .registers 1
  .line 39
    iget p0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    return p0
.end method

.method static synthetic access$400(Lcom/kongzue/dialogx/util/views/ProgressView;)Landroid/view/animation/Interpolator;
  .registers 1
  .line 39
    iget-object p0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->interpolator:Landroid/view/animation/Interpolator;
    return-object p0
.end method

.method static synthetic access$502(Lcom/kongzue/dialogx/util/views/ProgressView;F)F
  .registers 2
  .line 39
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimatorValue:F
    return p1
.end method

.method private dip2px(F)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dpValue"
    }
  .end annotation
  .registers 3
  .line 500
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p1, v0
    const/high16 v0, 16128
    add-float/2addr p1, v0
    float-to-int p1, p1
    return p1
.end method

.method private drawDoneMark(ILandroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "status",
      "canvas"
    }
  .end annotation
  .registers 10
  .line 225
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->getInterpolator()Landroid/animation/TimeInterpolator;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->interpolator:Landroid/view/animation/Interpolator;
    if-eq v0, v1, :L0
  .line 226
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  :L0
  .line 228
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickShowRunnable:Ljava/lang/Runnable;
    const/4 v1, 2
    const/4 v2, 1
    const/4 v3, 3
    if-eqz v0, :L4
  .line 229
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    const/4 v0, 0
  .line 230
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickShowRunnable:Ljava/lang/Runnable;
  .line 232
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->useHaptic:Z
    if-eqz v0, :L4
    if-eq p1, v2, :L3
    if-eq p1, v1, :L2
    if-eq p1, v3, :L1
    goto :L4
  :L1
  .line 246
    invoke-virtual { p0, v3 }, Lcom/kongzue/dialogx/util/views/ProgressView;->performHapticFeedback(I)Z
  .line 247
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v4
    invoke-direct { v0, v4 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v4, Lcom/kongzue/dialogx/util/views/ProgressView$4;
    invoke-direct { v4, p0 }, Lcom/kongzue/dialogx/util/views/ProgressView$4;-><init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
    sget-wide v5, Lcom/kongzue/dialogx/util/views/ProgressView;->TIP_ANIMATOR_DURATION:J
    long-to-float v5, v5
    const/high16 v6, 16128
    mul-float/2addr v5, v6
    float-to-long v5, v5
    invoke-virtual { v0, v4, v5, v6 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L4
  :L2
  .line 238
    new-instance v0, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v4
    invoke-direct { v0, v4 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v4, Lcom/kongzue/dialogx/util/views/ProgressView$3;
    invoke-direct { v4, p0 }, Lcom/kongzue/dialogx/util/views/ProgressView$3;-><init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
    sget-wide v5, Lcom/kongzue/dialogx/util/views/ProgressView;->TIP_ANIMATOR_DURATION:J
    long-to-float v5, v5
    const v6, 1061997773
    mul-float/2addr v5, v6
    float-to-long v5, v5
    invoke-virtual { v0, v4, v5, v6 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L4
  :L3
  .line 235
    invoke-virtual { p0, v3 }, Lcom/kongzue/dialogx/util/views/ProgressView;->performHapticFeedback(I)Z
  :L4
    if-eq p1, v2, :L7
    if-eq p1, v1, :L6
    if-eq p1, v3, :L5
    goto :L8
  :L5
  .line 265
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/ProgressView;->showErrorTick(Landroid/graphics/Canvas;)V
    goto :L8
  :L6
  .line 262
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/ProgressView;->showWarningTick(Landroid/graphics/Canvas;)V
    goto :L8
  :L7
  .line 259
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/ProgressView;->showSuccessTick(Landroid/graphics/Canvas;)V
  :L8
    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "attrs"
    }
  .end annotation
  .catchall { :L0 .. :L5 } :L4
  .registers 7
  .line 89
    const-class v0, Lcom/kongzue/dialogx/util/views/ProgressView;
    monitor-enter v0
  :L0
  .line 90
    iget-boolean v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->isInited:Z
    if-eqz v1, :L1
  .line 91
    monitor-exit v0
    return-void
  :L1
    const/4 v1, 1
  .line 93
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->isInited:Z
    const/high16 v2, 16384
    if-eqz p1, :L2
  .line 95
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->getContext()Landroid/content/Context;
    move-result-object v3
    sget-object v4, Lcom/kongzue/dialogx/R$styleable;->ProgressView:[I
    invoke-virtual { v3, p1, v4 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 96
    sget v3, Lcom/kongzue/dialogx/R$styleable;->ProgressView_progressStrokeWidth:I
    invoke-direct { p0, v2 }, Lcom/kongzue/dialogx/util/views/ProgressView;->dip2px(F)I
    move-result v4
    invoke-virtual { p1, v3, v4 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v3
    iput v3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->width:I
  .line 97
    sget v3, Lcom/kongzue/dialogx/R$styleable;->ProgressView_progressStrokeColor:I
    iget v4, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->color:I
    invoke-virtual { p1, v3, v4 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v3
    iput v3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->color:I
  .line 99
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  :L2
  .line 102
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 103
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 104
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->width:I
    int-to-float v1, v1
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 105
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 106
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->color:I
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 108
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->isInEditMode()Z
    move-result p1
    if-nez p1, :L3
  .line 109
    iget p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepAMaxValue:F
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepAMinValue:F
    sub-float/2addr p1, v1
    div-float/2addr p1, v2
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepA:F
    const/4 p1, 2
  .line 111
    new-array v1, p1, [F
    fill-array-data v1, :L6
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 1000
  .line 112
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 113
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    new-instance v2, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v2 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 114
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    const/4 v2, -1
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
  .line 115
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    new-instance v3, Lcom/kongzue/dialogx/util/views/ProgressView$1;
    invoke-direct { v3, p0 }, Lcom/kongzue/dialogx/util/views/ProgressView$1;-><init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
    invoke-virtual { v1, v3 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 123
    new-array p1, p1, [F
    fill-array-data p1, :L7
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v3, 1500
  .line 124
    invoke-virtual { p1, v3, v4 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 125
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 126
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1, v2 }, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
  .line 127
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/kongzue/dialogx/util/views/ProgressView$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/util/views/ProgressView$2;-><init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 134
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  .line 135
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  :L3
  .line 137
    monitor-exit v0
    return-void
  :L4
    move-exception p1
    monitor-exit v0
  :L5
    throw p1
  :L6
  .array-data 4
    0t 0t 0t 0t
    0t -128t -74t 67t
  .end array-data
  :L7
  .array-data 4
    0t 0t 0t 0t
    0t -128t -74t 67t
  .end array-data
.end method

.method private initTipAnimator(ILandroid/view/animation/Interpolator;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "s",
      "i"
    }
  .end annotation
  .registers 5
  .line 387
    iput-object p2, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->interpolator:Landroid/view/animation/Interpolator;
  .line 388
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
  .line 389
    iget p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->successStep:I
    if-nez p1, :L0
  .line 390
    new-instance p1, Lcom/kongzue/dialogx/util/views/ProgressView$8;
    invoke-direct { p1, p0 }, Lcom/kongzue/dialogx/util/views/ProgressView$8;-><init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->waitArticulationAnimationRunnable:Ljava/lang/Runnable;
    return-void
  :L0
  .line 399
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimator:Landroid/animation/ValueAnimator;
    if-eqz p1, :L1
  .line 400
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->cancel()V
    const/4 p1, 0
  .line 401
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimator:Landroid/animation/ValueAnimator;
  :L1
    const/4 p1, 0
  .line 403
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimatorValue:F
    const/4 p1, 2
  .line 404
    new-array p1, p1, [F
    fill-array-data p1, :L2
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimator:Landroid/animation/ValueAnimator;
  .line 405
    sget-wide v0, Lcom/kongzue/dialogx/util/views/ProgressView;->TIP_ANIMATOR_DURATION:J
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 406
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimator:Landroid/animation/ValueAnimator;
    new-instance p2, Lcom/kongzue/dialogx/util/views/ProgressView$9;
    invoke-direct { p2, p0 }, Lcom/kongzue/dialogx/util/views/ProgressView$9;-><init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
    invoke-virtual { p1, p2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 413
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L2
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method private showErrorTick(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 21
    move-object/from16 v0, p0
  .line 322
    iget v1, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->mCenterY:F
    iget v2, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->mRadius:F
    const/high16 v3, 16512
    mul-float v4, v2, v3
    const/high16 v5, 16672
    div-float/2addr v4, v5
    sub-float/2addr v1, v4
    float-to-int v1, v1
  .line 323
    iget v4, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->mCenterX:F
    mul-float/2addr v2, v3
    div-float/2addr v2, v5
    add-float/2addr v4, v2
    float-to-int v2, v4
  .line 325
    iget v3, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimatorValue:F
    const/high16 v4, 16128
    cmpg-float v5, v3, v4
    const/high16 v6, 16384
    if-gez v5, :L0
    int-to-float v9, v1
    mul-float v4, v3, v6
    sub-int/2addr v2, v1
    int-to-float v1, v2
    mul-float/2addr v4, v1
    add-float/2addr v4, v9
    float-to-int v2, v4
  .line 326
    iput v2, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1X:I
    mul-float/2addr v3, v6
    mul-float/2addr v3, v1
    add-float/2addr v3, v9
    float-to-int v1, v3
  .line 327
    iput v1, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1Y:I
    int-to-float v10, v2
    int-to-float v11, v1
  .line 328
    iget-object v12, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    move-object/from16 v7, p1
    move v8, v9
    invoke-virtual/range { v7 .. v12 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto :L1
  :L0
    int-to-float v5, v1
    mul-float v7, v3, v6
    sub-int v1, v2, v1
    int-to-float v1, v1
    mul-float/2addr v7, v1
    add-float/2addr v7, v5
    float-to-int v7, v7
  .line 330
    iput v7, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1X:I
    mul-float/2addr v3, v6
    mul-float/2addr v3, v1
    add-float/2addr v3, v5
    float-to-int v3, v3
  .line 331
    iput v3, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1Y:I
    int-to-float v2, v2
  .line 332
    iget-object v3, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    move-object/from16 v13, p1
    move v14, v5
    move v15, v5
    move/from16 v16, v2
    move/from16 v17, v2
    move-object/from16 v18, v3
    invoke-virtual/range { v13 .. v18 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 334
    iget v3, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimatorValue:F
    sub-float v7, v3, v4
    mul-float/2addr v7, v6
    mul-float/2addr v7, v1
    sub-float v7, v2, v7
    float-to-int v7, v7
    iput v7, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2X:I
    sub-float/2addr v3, v4
    mul-float/2addr v3, v6
    mul-float/2addr v3, v1
    add-float/2addr v3, v5
    float-to-int v1, v3
  .line 335
    iput v1, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2Y:I
    int-to-float v4, v7
    int-to-float v6, v1
  .line 336
    iget-object v7, v0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    move-object/from16 v1, p1
    move v3, v5
    move v5, v6
    move-object v6, v7
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  :L1
    return-void
.end method

.method private showSuccessTick(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 9
  .line 280
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mRadius:F
    const/high16 v1, 16800
    div-float v1, v0, v1
    float-to-int v1, v1
  .line 281
    iget v2, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mCenterX:F
    const/high16 v3, 16672
    div-float v3, v0, v3
    sub-float v3, v2, v3
    int-to-float v1, v1
    sub-float/2addr v3, v1
    float-to-int v3, v3
    const/high16 v4, 16384
    div-float v5, v0, v4
    sub-float v5, v2, v5
    float-to-int v5, v5
  .line 283
    iget v6, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mCenterY:F
    add-float/2addr v6, v1
    float-to-int v1, v6
    div-float/2addr v0, v4
    add-float/2addr v2, v0
    float-to-int v0, v2
    int-to-float v2, v5
    sub-int/2addr v0, v5
    int-to-float v0, v0
  .line 285
    iget v4, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimatorValue:F
    mul-float/2addr v0, v4
    add-float/2addr v0, v2
    float-to-int v0, v0
  .line 287
    new-instance v4, Landroid/graphics/Path;
    invoke-direct { v4 }, Landroid/graphics/Path;-><init>()V
    int-to-float v6, v1
  .line 288
    invoke-virtual { v4, v2, v6 }, Landroid/graphics/Path;->moveTo(FF)V
    if-ge v0, v3, :L0
  .line 290
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1X:I
    sub-int v2, v0, v5
    add-int/2addr v1, v2
  .line 291
    iput v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1Y:I
    int-to-float v0, v0
    int-to-float v1, v1
  .line 292
    invoke-virtual { v4, v0, v1 }, Landroid/graphics/Path;->lineTo(FF)V
    goto :L1
  :L0
  .line 294
    iput v3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1X:I
    sub-int v2, v3, v5
    add-int/2addr v1, v2
  .line 295
    iput v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1Y:I
    int-to-float v2, v3
    int-to-float v1, v1
  .line 296
    invoke-virtual { v4, v2, v1 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 298
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2X:I
  .line 299
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1Y:I
    iget v2, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1X:I
    sub-int v2, v0, v2
    sub-int/2addr v1, v2
    iput v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2Y:I
    int-to-float v0, v0
    int-to-float v1, v1
  .line 300
    invoke-virtual { v4, v0, v1 }, Landroid/graphics/Path;->lineTo(FF)V
  :L1
  .line 302
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v4, v0 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    return-void
.end method

.method private showWarningTick(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 14
  .line 307
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mCenterX:F
    float-to-int v0, v0
  .line 308
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mCenterY:F
    iget v2, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mRadius:F
    const/high16 v3, 16256
    mul-float v4, v2, v3
    const/high16 v5, 16384
    div-float/2addr v4, v5
    sub-float v4, v1, v4
    float-to-int v4, v4
    mul-float/2addr v3, v2
    const/high16 v5, 16640
    div-float/2addr v3, v5
    add-float/2addr v3, v1
    float-to-int v3, v3
    const/high16 v5, 16448
    mul-float/2addr v2, v5
    const/high16 v5, 16608
    div-float/2addr v2, v5
    add-float/2addr v1, v2
    float-to-int v1, v1
  .line 312
    iget v2, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickAnimatorValue:F
    const v5, 1063675494
    cmpg-float v5, v2, v5
    if-gez v5, :L0
    int-to-float v9, v0
    int-to-float v8, v4
    sub-int/2addr v3, v4
    int-to-float v0, v3
    mul-float/2addr v0, v2
    add-float v10, v8, v0
  .line 313
    iget-object v11, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    move-object v6, p1
    move v7, v9
    invoke-virtual/range { v6 .. v11 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto :L1
  :L0
    int-to-float v8, v0
    int-to-float v4, v4
    int-to-float v6, v3
  .line 315
    iget-object v7, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    move-object v2, p1
    move v3, v8
    move v5, v8
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    int-to-float v2, v1
    add-int/lit8 v1, v1, 1
    int-to-float v4, v1
  .line 316
    iget-object v5, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    move-object v0, p1
    move v1, v8
    invoke-virtual/range { v0 .. v5 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  :L1
    return-void
.end method

.method public error()V
  .registers 3
  .line 371
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    const/4 v1, 4
    if-ne v0, v1, :L0
    const/high16 v0, 16256
  .line 372
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->progress(F)V
  .line 373
    new-instance v0, Lcom/kongzue/dialogx/util/views/ProgressView$7;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/ProgressView$7;-><init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->waitArticulationAnimationRunnable:Ljava/lang/Runnable;
    return-void
  :L0
  .line 381
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v1, 16384
    invoke-direct { v0, v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    const/4 v1, 3
    invoke-direct { p0, v1, v0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->initTipAnimator(ILandroid/view/animation/Interpolator;)V
    return-void
.end method

.method public getColor()I
  .registers 2
  .line 484
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->color:I
    return v0
.end method

.method public getStatus()I
  .registers 2
  .line 459
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    return v0
.end method

.method public getStrokeWidth()I
  .registers 2
  .line 474
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->width:I
    return v0
.end method

.method public loading()V
  .registers 3
    const/4 v0, 0
  .line 445
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->noShowLoading:Z
  .line 446
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->successStep:I
  .line 447
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1X:I
  .line 448
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line1Y:I
  .line 449
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2X:I
  .line 450
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->line2Y:I
  .line 451
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
  .line 452
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    if-eqz v1, :L0
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 453
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    if-eqz v1, :L1
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
  .line 454
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->isInited:Z
    const/4 v0, 0
  .line 455
    invoke-direct { p0, v0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public noLoading()V
  .registers 2
    const/4 v0, 1
  .line 496
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->noShowLoading:Z
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .line 464
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 465
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 467
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L1
  .line 468
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
  .line 470
    invoke-super { p0 }, Landroid/view/View;->onDetachedFromWindow()V
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 13
  .line 162
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->isInEditMode()Z
    move-result v0
    if-eqz v0, :L0
  .line 163
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->oval:Landroid/graphics/RectF;
    const/4 v5, 0
    iget-object v6, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    const/4 v3, 0
    const v4, 1136033792
    move-object v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    return-void
  :L0
  .line 166
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->noShowLoading:Z
    const/4 v1, 2
    if-eqz v0, :L1
  .line 167
    iget-object v3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->oval:Landroid/graphics/RectF;
    const/4 v6, 0
    iget-object v7, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    const/4 v4, 0
    const v5, 1136033792
    move-object v2, p1
    invoke-virtual/range { v2 .. v7 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 168
    iput v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->successStep:I
  .line 169
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    invoke-direct { p0, v0, p1 }, Lcom/kongzue/dialogx/util/views/ProgressView;->drawDoneMark(ILandroid/graphics/Canvas;)V
    return-void
  :L1
  .line 173
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    const/high16 v2, 17332
    if-eqz v0, :L8
    const/4 v3, 0
    const/4 v4, 1
    if-eq v0, v4, :L5
    if-eq v0, v1, :L5
    const/4 v1, 3
    if-eq v0, v1, :L5
    const/4 v1, 4
    if-eq v0, v1, :L2
    goto/16 :L10
  :L2
  .line 205
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->successStep:I
    if-eqz v0, :L4
    if-eq v0, v4, :L3
    goto/16 :L10
  :L3
  .line 217
    iget-object v6, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->oval:Landroid/graphics/RectF;
    const/4 v9, 0
    iget-object v10, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    const/4 v7, 0
    const/high16 v8, 17332
    move-object v5, p1
    invoke-virtual/range { v5 .. v10 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 218
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    invoke-direct { p0, v0, p1 }, Lcom/kongzue/dialogx/util/views/ProgressView;->drawDoneMark(ILandroid/graphics/Canvas;)V
    goto/16 :L10
  :L4
  .line 207
    iget-object v6, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->oval:Landroid/graphics/RectF;
    iget v8, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->currentRotateDegrees:F
    const/4 v9, 0
    iget-object v10, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    const/high16 v7, -15692
    move-object v5, p1
    invoke-virtual/range { v5 .. v10 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 208
    iget p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->currentRotateDegrees:F
    const v0, 1136033792
    cmpl-float p1, p1, v0
    if-nez p1, :L10
  .line 209
    iput v4, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->successStep:I
  .line 210
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->waitArticulationAnimationRunnable:Ljava/lang/Runnable;
    if-eqz p1, :L10
  .line 211
    invoke-interface { p1 }, Ljava/lang/Runnable;->run()V
  .line 212
    iput-object v3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->waitArticulationAnimationRunnable:Ljava/lang/Runnable;
    goto/16 :L10
  :L5
  .line 186
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->successStep:I
    if-eqz v0, :L7
    if-eq v0, v4, :L6
    goto :L10
  :L6
  .line 199
    iget-object v6, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->oval:Landroid/graphics/RectF;
    const/4 v9, 0
    iget-object v10, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    const/4 v7, 0
    const/high16 v8, 17332
    move-object v5, p1
    invoke-virtual/range { v5 .. v10 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 200
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    invoke-direct { p0, v0, p1 }, Lcom/kongzue/dialogx/util/views/ProgressView;->drawDoneMark(ILandroid/graphics/Canvas;)V
    goto :L10
  :L7
  .line 188
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->nowLoadingProgressEndAngle:F
    const/high16 v1, 16544
    add-float v8, v0, v1
    iput v8, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->nowLoadingProgressEndAngle:F
  .line 189
    iget-object v6, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->oval:Landroid/graphics/RectF;
    iget v7, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->nowLoadingProgressValue:F
    const/4 v9, 0
    iget-object v10, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    move-object v5, p1
    invoke-virtual/range { v5 .. v10 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 190
    iget p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->nowLoadingProgressEndAngle:F
    sub-float/2addr p1, v2
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->nowLoadingProgressValue:F
    cmpl-float p1, p1, v0
    if-ltz p1, :L10
  .line 191
    iput v4, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->successStep:I
  .line 192
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->waitArticulationAnimationRunnable:Ljava/lang/Runnable;
    if-eqz p1, :L10
  .line 193
    invoke-interface { p1 }, Ljava/lang/Runnable;->run()V
  .line 194
    iput-object v3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->waitArticulationAnimationRunnable:Ljava/lang/Runnable;
    goto :L10
  :L8
  .line 175
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepA:F
    float-to-double v0, v0
    iget v3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->followRotateDegrees:F
    float-to-double v3, v3
    invoke-static { v3, v4 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v3
    mul-double/2addr v0, v3
    double-to-float v0, v0
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepA:F
    add-float/2addr v0, v1
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->halfSweepAMinValue:F
    const/high16 v3, 16384
    div-float/2addr v1, v3
    add-float/2addr v0, v1
  .line 176
    iget v5, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->currentRotateDegrees:F
    sub-float v1, v5, v0
    iput v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->nowLoadingProgressValue:F
    const/4 v3, 0
    cmpg-float v3, v1, v3
    if-gez v3, :L9
    add-float/2addr v1, v2
  .line 178
    iput v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->nowLoadingProgressValue:F
  :L9
  .line 180
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->nowLoadingProgressEndAngle:F
  .line 181
    iget-object v4, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->oval:Landroid/graphics/RectF;
    neg-float v6, v0
    const/4 v7, 0
    iget-object v8, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    move-object v3, p1
    invoke-virtual/range { v3 .. v8 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  :L10
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "w",
      "h",
      "oldw",
      "oldh"
    }
  .end annotation
  .registers 7
  .line 149
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/View;->onSizeChanged(IIII)V
    int-to-float p1, p1
    const/high16 p3, 16256
    mul-float/2addr p1, p3
    const/high16 p4, 16384
    div-float/2addr p1, p4
  .line 150
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mCenterX:F
    int-to-float p1, p2
    mul-float/2addr p1, p3
    div-float/2addr p1, p4
  .line 151
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mCenterY:F
  .line 152
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->getWidth()I
    move-result p1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->getHeight()I
    move-result p2
    invoke-static { p1, p2 }, Ljava/lang/Math;->min(II)I
    move-result p1
    div-int/lit8 p1, p1, 2
    iget p2, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->width:I
    div-int/lit8 p2, p2, 2
    sub-int/2addr p1, p2
    int-to-float p1, p1
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mRadius:F
  .line 153
    new-instance p1, Landroid/graphics/RectF;
    iget p2, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mCenterX:F
    iget p3, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mRadius:F
    sub-float p4, p2, p3
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mCenterY:F
    sub-float v1, v0, p3
    add-float/2addr p2, p3
    add-float/2addr v0, p3
    invoke-direct { p1, p4, v1, p2, v0 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->oval:Landroid/graphics/RectF;
    return-void
.end method

.method public progress(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "progress"
    }
  .end annotation
  .registers 8
  .line 417
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 418
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
  .line 419
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    const/4 v1, 4
    if-eq v0, v1, :L2
    const/4 v0, 0
  .line 420
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->currentRotateDegrees:F
  :L2
  .line 422
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->currentRotateDegrees:F
    const v2, 1136033792
    mul-float/2addr p1, v2
    const/4 v2, 2
    new-array v2, v2, [F
    const/4 v3, 0
    aput v0, v2, v3
    const/4 v0, 1
    aput p1, v2, v0
    invoke-static { v2 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
  .line 423
    sget-wide v4, Lcom/kongzue/dialogx/util/views/ProgressView;->PROGRESSING_ANIMATOR_DURATION:J
    invoke-virtual { p1, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 424
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v2, 16384
    invoke-direct { v0, v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 425
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1, v3 }, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
  .line 426
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    new-instance v0, Lcom/kongzue/dialogx/util/views/ProgressView$10;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/ProgressView$10;-><init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 433
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  .line 434
    iput v1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    return-void
.end method

.method public bridge synthetic setColor(I)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "color"
    }
  .end annotation
  .registers 2
  .line 39
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/ProgressView;->setColor(I)Lcom/kongzue/dialogx/util/views/ProgressView;
    move-result-object p1
    return-object p1
.end method

.method public setColor(I)Lcom/kongzue/dialogx/util/views/ProgressView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "color"
    }
  .end annotation
  .registers 3
  .line 488
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->color:I
  .line 489
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  :L0
    return-object p0
.end method

.method public setStrokeWidth(I)Lcom/kongzue/dialogx/util/views/ProgressView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "width"
    }
  .end annotation
  .registers 3
  .line 478
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->width:I
  .line 479
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->mPaint:Landroid/graphics/Paint;
    if-eqz v0, :L0
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  :L0
    return-object p0
.end method

.method public success()V
  .registers 3
  .line 343
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    const/4 v1, 4
    if-ne v0, v1, :L0
    const/high16 v0, 16256
  .line 344
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->progress(F)V
  .line 345
    new-instance v0, Lcom/kongzue/dialogx/util/views/ProgressView$5;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/ProgressView$5;-><init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->waitArticulationAnimationRunnable:Ljava/lang/Runnable;
    return-void
  :L0
  .line 353
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V
    const/4 v1, 1
    invoke-direct { p0, v1, v0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->initTipAnimator(ILandroid/view/animation/Interpolator;)V
    return-void
.end method

.method public warning()V
  .registers 3
  .line 357
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->status:I
    const/4 v1, 4
    if-ne v0, v1, :L0
    const/high16 v0, 16256
  .line 358
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->progress(F)V
  .line 359
    new-instance v0, Lcom/kongzue/dialogx/util/views/ProgressView$6;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/ProgressView$6;-><init>(Lcom/kongzue/dialogx/util/views/ProgressView;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->waitArticulationAnimationRunnable:Ljava/lang/Runnable;
    return-void
  :L0
  .line 367
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    const/high16 v1, 16384
    invoke-direct { v0, v1 }, Landroid/view/animation/AccelerateInterpolator;-><init>(F)V
    const/4 v1, 2
    invoke-direct { p0, v1, v0 }, Lcom/kongzue/dialogx/util/views/ProgressView;->initTipAnimator(ILandroid/view/animation/Interpolator;)V
    return-void
.end method

.method public bridge synthetic whenShowTick(Ljava/lang/Runnable;)Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "runnable"
    }
  .end annotation
  .registers 2
  .line 39
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/ProgressView;->whenShowTick(Ljava/lang/Runnable;)Lcom/kongzue/dialogx/util/views/ProgressView;
    move-result-object p1
    return-object p1
.end method

.method public whenShowTick(Ljava/lang/Runnable;)Lcom/kongzue/dialogx/util/views/ProgressView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "runnable"
    }
  .end annotation
  .registers 2
  .line 440
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/ProgressView;->tickShowRunnable:Ljava/lang/Runnable;
    return-object p0
.end method
