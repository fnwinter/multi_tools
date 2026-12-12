.class public Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
.super Landroid/view/View;
.implements Lcom/kongzue/dialogx/interfaces/ProgressViewInterface;
.source "NoArticulatedProgressView.java"

.field public final static STATUS_ERROR:I = 3

.field public final static STATUS_LOADING:I = 0

.field public final static STATUS_PROGRESSING:I = 4

.field public final static STATUS_SUCCESS:I = 1

.field public final static STATUS_WARNING:I = 2

.field private color:I

.field private currentRotateDegrees:F

.field private followAnimator:Landroid/animation/ValueAnimator;

.field private followRotateDegrees:F

.field private halfSweepA:F

.field private halfSweepAMaxValue:F

.field private halfSweepAMinValue:F

.field private interpolator:Landroid/animation/TimeInterpolator;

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

.field protected oldAnimAngle:F

.field private oval:Landroid/graphics/RectF;

.field private rotateAnimator:Landroid/animation/ValueAnimator;

.field private status:I

.field private successStep:I

.field private tickShowRunnable:Ljava/lang/Runnable;

.field private tickStep:I

.field private waitProgressingRunnable:Ljava/lang/Runnable;

.field private width:I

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
  .line 45
    invoke-direct { p0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 39
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    const/high16 v0, 16384
  .line 41
    invoke-direct { p0, v0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->dip2px(F)I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->width:I
    const/4 v0, -1
  .line 42
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->color:I
    const/high16 v0, 17204
  .line 71
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMaxValue:F
    const/high16 v0, 17056
  .line 72
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMinValue:F
  .line 76
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
  .line 78
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->isInited:Z
    const/high16 v0, 17096
  .line 136
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mRadius:F
  .line 149
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->successStep:I
  .line 207
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
  .line 208
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
  .line 209
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
  .line 210
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
  .line 212
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
    const/4 p1, 0
  .line 46
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->init(Landroid/util/AttributeSet;)V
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
  .line 50
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 0
  .line 39
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    const/high16 v0, 16384
  .line 41
    invoke-direct { p0, v0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->dip2px(F)I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->width:I
    const/4 v0, -1
  .line 42
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->color:I
    const/high16 v0, 17204
  .line 71
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMaxValue:F
    const/high16 v0, 17056
  .line 72
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMinValue:F
  .line 76
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
  .line 78
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->isInited:Z
    const/high16 v0, 17096
  .line 136
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mRadius:F
  .line 149
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->successStep:I
  .line 207
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
  .line 208
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
  .line 209
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
  .line 210
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
  .line 212
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
  .line 51
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->init(Landroid/util/AttributeSet;)V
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
  .line 55
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 0
  .line 39
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    const/high16 p3, 16384
  .line 41
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->dip2px(F)I
    move-result p3
    iput p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->width:I
    const/4 p3, -1
  .line 42
    iput p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->color:I
    const/high16 p3, 17204
  .line 71
    iput p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMaxValue:F
    const/high16 p3, 17056
  .line 72
    iput p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMinValue:F
  .line 76
    new-instance p3, Landroid/graphics/Paint;
    invoke-direct { p3 }, Landroid/graphics/Paint;-><init>()V
    iput-object p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
  .line 78
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->isInited:Z
    const/high16 p3, 17096
  .line 136
    iput p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mRadius:F
  .line 149
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->successStep:I
  .line 207
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
  .line 208
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
  .line 209
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
  .line 210
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
  .line 212
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
  .line 56
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyleAttr",
      "defStyleRes"
    }
  .end annotation
  .registers 5
  .line 60
    invoke-direct { p0, p1, p2, p3, p4 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    const/4 p1, 0
  .line 39
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    const/high16 p3, 16384
  .line 41
    invoke-direct { p0, p3 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->dip2px(F)I
    move-result p3
    iput p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->width:I
    const/4 p3, -1
  .line 42
    iput p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->color:I
    const/high16 p3, 17204
  .line 71
    iput p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMaxValue:F
    const/high16 p3, 17056
  .line 72
    iput p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMinValue:F
  .line 76
    new-instance p3, Landroid/graphics/Paint;
    invoke-direct { p3 }, Landroid/graphics/Paint;-><init>()V
    iput-object p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
  .line 78
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->isInited:Z
    const/high16 p3, 17096
  .line 136
    iput p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mRadius:F
  .line 149
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->successStep:I
  .line 207
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
  .line 208
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
  .line 209
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
  .line 210
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
  .line 212
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
  .line 61
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$002(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;F)F
  .registers 2
  .line 32
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->currentRotateDegrees:F
    return p1
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;F)F
  .registers 2
  .line 32
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->followRotateDegrees:F
    return p1
.end method

.method static synthetic access$202(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;I)I
  .registers 2
  .line 32
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
    return p1
.end method

.method static synthetic access$302(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;I)I
  .registers 2
  .line 32
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->successStep:I
    return p1
.end method

.method static synthetic access$402(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;Landroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
  .registers 2
  .line 32
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->interpolator:Landroid/animation/TimeInterpolator;
    return-object p1
.end method

.method static synthetic access$502(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;I)I
  .registers 2
  .line 32
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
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
  .line 449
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
  .registers 5
  .line 186
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->getInterpolator()Landroid/animation/TimeInterpolator;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->interpolator:Landroid/animation/TimeInterpolator;
    if-eq v0, v1, :L0
  .line 187
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  :L0
  .line 189
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickShowRunnable:Ljava/lang/Runnable;
    if-eqz v0, :L2
  .line 190
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
  .line 191
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->useHaptic:Z
    if-eqz v0, :L1
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->performHapticFeedback(I)Z
  :L1
    const/4 v0, 0
  .line 192
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickShowRunnable:Ljava/lang/Runnable;
  :L2
    const/4 v0, 1
    if-eq p1, v0, :L5
    const/4 v0, 2
    if-eq p1, v0, :L4
    const/4 v0, 3
    if-eq p1, v0, :L3
    return-void
  :L3
  .line 202
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->showErrorTick(Landroid/graphics/Canvas;)V
    return-void
  :L4
  .line 199
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->showWarningTick(Landroid/graphics/Canvas;)V
    return-void
  :L5
  .line 196
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->showSuccessTick(Landroid/graphics/Canvas;)V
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
  .line 81
    const-class v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
    monitor-enter v0
  :L0
  .line 82
    iget-boolean v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->isInited:Z
    if-eqz v1, :L1
  .line 83
    monitor-exit v0
    return-void
  :L1
    const/4 v1, 1
  .line 85
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->isInited:Z
    const/high16 v2, 16384
    if-eqz p1, :L2
  .line 87
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->getContext()Landroid/content/Context;
    move-result-object v3
    sget-object v4, Lcom/kongzue/dialogx/R$styleable;->ProgressView:[I
    invoke-virtual { v3, p1, v4 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 88
    sget v3, Lcom/kongzue/dialogx/R$styleable;->ProgressView_progressStrokeWidth:I
    invoke-direct { p0, v2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->dip2px(F)I
    move-result v4
    invoke-virtual { p1, v3, v4 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v3
    iput v3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->width:I
  .line 89
    sget v3, Lcom/kongzue/dialogx/R$styleable;->ProgressView_progressStrokeColor:I
    iget v4, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->color:I
    invoke-virtual { p1, v3, v4 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v3
    iput v3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->color:I
  .line 91
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  :L2
  .line 94
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 95
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 96
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->width:I
    int-to-float v1, v1
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 97
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 98
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->color:I
    invoke-virtual { p1, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 100
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->isInEditMode()Z
    move-result p1
    if-nez p1, :L3
  .line 101
    iget p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMaxValue:F
    iget v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMinValue:F
    sub-float/2addr p1, v1
    div-float/2addr p1, v2
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepA:F
    const/4 p1, 2
  .line 103
    new-array v1, p1, [F
    fill-array-data v1, :L6
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v2, 1000
  .line 104
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 105
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    new-instance v2, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v2 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 106
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    const/4 v2, -1
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
  .line 107
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    new-instance v3, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$1;
    invoke-direct { v3, p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$1;-><init>(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;)V
    invoke-virtual { v1, v3 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 115
    new-array p1, p1, [F
    fill-array-data p1, :L7
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v3, 1500
  .line 116
    invoke-virtual { p1, v3, v4 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 117
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Landroid/view/animation/LinearInterpolator;
    invoke-direct { v1 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 118
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1, v2 }, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
  .line 119
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$2;-><init>(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;)V
    invoke-virtual { p1, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 126
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  .line 127
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  :L3
  .line 129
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

.method private showErrorTick(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 19
    move-object/from16 v0, p0
  .line 272
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterX:F
    iget v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mRadius:F
    const/high16 v3, 16512
    mul-float v4, v2, v3
    const/high16 v5, 16672
    div-float/2addr v4, v5
    sub-float v4, v1, v4
    float-to-int v4, v4
    mul-float v6, v2, v3
    div-float/2addr v6, v5
    add-float/2addr v1, v6
    float-to-int v1, v1
  .line 274
    iget v6, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterY:F
    mul-float/2addr v2, v3
    div-float/2addr v2, v5
    sub-float/2addr v6, v2
    float-to-int v2, v6
  .line 277
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
    const/4 v5, 1
    if-eqz v3, :L2
    if-eq v3, v5, :L0
    goto :L3
  :L0
  .line 290
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
    add-int v5, v4, v3
    if-ge v5, v1, :L1
    add-int/lit8 v3, v3, 4
  .line 291
    iput v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
  .line 292
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
    add-int/lit8 v3, v3, 4
    iput v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
  :L1
    int-to-float v6, v4
    int-to-float v7, v2
  .line 294
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
    add-int/2addr v4, v3
    int-to-float v8, v4
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
    add-int/2addr v3, v2
    int-to-float v9, v3
    iget-object v10, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    move-object/from16 v5, p1
    invoke-virtual/range { v5 .. v10 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto :L3
  :L2
  .line 279
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
    sub-int v6, v1, v3
    if-le v6, v4, :L4
    add-int/lit8 v3, v3, 4
  .line 280
    iput v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
  .line 281
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    add-int/lit8 v3, v3, 4
    iput v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
  :L3
    int-to-float v12, v1
    int-to-float v13, v2
  .line 297
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
    sub-int/2addr v1, v3
    int-to-float v14, v1
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    add-int/2addr v2, v1
    int-to-float v15, v2
    iget-object v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    move-object/from16 v11, p1
    move-object/from16 v16, v1
    invoke-virtual/range { v11 .. v16 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const-wide/16 v1, 1
  .line 298
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->postInvalidateDelayed(J)V
    return-void
  :L4
  .line 283
    iput v5, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
    int-to-float v12, v1
    int-to-float v13, v2
    sub-int/2addr v1, v3
    int-to-float v14, v1
  .line 284
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    add-int/2addr v2, v1
    int-to-float v15, v2
    iget-object v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    move-object/from16 v11, p1
    move-object/from16 v16, v1
    invoke-virtual/range { v11 .. v16 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const-wide/16 v1, 150
  .line 285
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->postInvalidateDelayed(J)V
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
  .registers 20
    move-object/from16 v0, p0
  .line 216
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterX:F
    iget v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mRadius:F
    const/high16 v3, 16256
    mul-float/2addr v3, v2
    const/high16 v4, 16384
    div-float/2addr v3, v4
    sub-float v3, v1, v3
    float-to-int v3, v3
    const/high16 v4, 16672
    div-float v4, v2, v4
    sub-float/2addr v1, v4
    float-to-int v1, v1
    const v4, 1065185444
    mul-float/2addr v2, v4
    float-to-int v2, v2
  .line 220
    iget v4, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
    const/4 v5, 1
    if-eqz v4, :L1
    if-eq v4, v5, :L0
    goto :L3
  :L0
  .line 232
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
    if-ge v1, v2, :L3
    add-int/lit8 v1, v1, 4
  .line 233
    iput v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
  .line 234
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
    add-int/lit8 v1, v1, -5
    iput v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
    goto :L3
  :L1
  .line 222
    iget v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
    add-int v4, v3, v2
    if-ge v4, v1, :L2
    add-int/lit8 v2, v2, 2
  .line 223
    iput v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
  .line 224
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    add-int/lit8 v1, v1, 2
    iput v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    goto :L3
  :L2
  .line 226
    iput v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
  .line 227
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    iput v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
  .line 228
    iput v5, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
  :L3
    int-to-float v7, v3
  .line 238
    iget v8, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterY:F
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
    add-int/2addr v1, v3
    int-to-float v9, v1
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    int-to-float v1, v1
    add-float v10, v8, v1
    iget-object v11, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    move-object/from16 v6, p1
    invoke-virtual/range { v6 .. v11 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 239
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
    add-int/2addr v1, v3
    int-to-float v13, v1
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterY:F
    iget v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    int-to-float v2, v2
    add-float v14, v1, v2
    iget v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
    add-int/2addr v3, v2
    int-to-float v15, v3
    iget v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
    int-to-float v2, v2
    add-float v16, v1, v2
    iget-object v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    move-object/from16 v12, p1
    move-object/from16 v17, v1
    invoke-virtual/range { v12 .. v17 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    const-wide/16 v1, 1
  .line 241
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->postInvalidateDelayed(J)V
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
  .registers 21
    move-object/from16 v0, p0
  .line 246
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterX:F
    float-to-int v1, v1
  .line 247
    iget v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterY:F
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mRadius:F
    const/high16 v4, 16256
    mul-float v5, v3, v4
    const/high16 v6, 16384
    div-float/2addr v5, v6
    sub-float v5, v2, v5
    float-to-int v5, v5
    mul-float/2addr v4, v3
    const/high16 v6, 16640
    div-float/2addr v4, v6
    add-float/2addr v4, v2
    float-to-int v4, v4
    const/high16 v6, 16448
    mul-float/2addr v3, v6
    const/high16 v6, 16608
    div-float/2addr v3, v6
    add-float/2addr v2, v3
    float-to-int v2, v2
  .line 251
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
    const/4 v6, 1
    if-eqz v3, :L1
    if-eq v3, v6, :L0
    goto :L3
  :L0
  .line 261
    iget v3, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
    if-eq v3, v2, :L3
    int-to-float v8, v1
    int-to-float v9, v2
    add-int/2addr v2, v6
    int-to-float v11, v2
  .line 262
    iget-object v12, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    move v10, v8
    move-object/from16 v7, p1
    invoke-virtual/range { v7 .. v12 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto :L3
  :L1
  .line 253
    iget v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    sub-int/2addr v4, v5
    if-ge v2, v4, :L2
    add-int/lit8 v2, v2, 4
  .line 254
    iput v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    goto :L3
  :L2
  .line 256
    iput v4, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
  .line 257
    iput v6, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
  :L3
    int-to-float v14, v1
    int-to-float v15, v5
  .line 266
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
    add-int/2addr v5, v1
    int-to-float v1, v5
    iget-object v2, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    move/from16 v16, v14
    move-object/from16 v13, p1
    move/from16 v17, v1
    move-object/from16 v18, v2
    invoke-virtual/range { v13 .. v18 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 267
    iget v1, v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
    if-ne v1, v6, :L4
    const-wide/16 v1, 100
    goto :L5
  :L4
    const-wide/16 v1, 1
  :L5
    invoke-virtual { v0, v1, v2 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->postInvalidateDelayed(J)V
    return-void
.end method

.method public error()V
  .registers 3
  .line 345
    iget v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    const/4 v1, 4
    if-ne v0, v1, :L0
    const/high16 v0, 16256
  .line 346
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->progress(F)V
  .line 347
    new-instance v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$5;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$5;-><init>(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->waitProgressingRunnable:Ljava/lang/Runnable;
    return-void
  :L0
    const/4 v0, 0
  .line 358
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
  .line 359
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v1, 16384
    invoke-direct { v0, v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->interpolator:Landroid/animation/TimeInterpolator;
    const/4 v0, 3
  .line 360
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
  .line 361
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->invalidate()V
    return-void
.end method

.method public getColor()I
  .registers 2
  .line 433
    iget v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->color:I
    return v0
.end method

.method public getStatus()I
  .registers 2
  .line 408
    iget v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    return v0
.end method

.method public getStrokeWidth()I
  .registers 2
  .line 423
    iget v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->width:I
    return v0
.end method

.method public loading()V
  .registers 3
    const/4 v0, 0
  .line 393
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->noShowLoading:Z
    const/4 v1, 0
  .line 394
    iput v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->oldAnimAngle:F
  .line 395
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->successStep:I
  .line 396
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1X:I
  .line 397
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line1Y:I
  .line 398
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2X:I
  .line 399
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->line2Y:I
  .line 400
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
  .line 401
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    if-eqz v1, :L0
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 402
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    if-eqz v1, :L1
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
  .line 403
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->isInited:Z
    const/4 v0, 0
  .line 404
    invoke-direct { p0, v0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public noLoading()V
  .registers 2
    const/4 v0, 1
  .line 445
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->noShowLoading:Z
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .line 413
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 414
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 416
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L1
  .line 417
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
  .line 419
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
  .registers 15
  .line 153
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->isInEditMode()Z
    move-result v0
    if-eqz v0, :L0
  .line 154
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->oval:Landroid/graphics/RectF;
    const/4 v5, 0
    iget-object v6, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    const/4 v3, 0
    const v4, 1136033792
    move-object v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    return-void
  :L0
    move-object v7, p1
  .line 157
    iget-boolean p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->noShowLoading:Z
    const/4 v0, 2
    if-eqz p1, :L1
  .line 158
    iget-object v8, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->oval:Landroid/graphics/RectF;
    const/4 v11, 0
    iget-object v12, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    const/4 v9, 0
    const v10, 1136033792
    invoke-virtual/range { v7 .. v12 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 159
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->successStep:I
  .line 160
    iget p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    invoke-direct { p0, p1, v7 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->drawDoneMark(ILandroid/graphics/Canvas;)V
    return-void
  :L1
  .line 164
    iget p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepA:F
    float-to-double v1, p1
    iget p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->followRotateDegrees:F
    float-to-double v3, p1
    invoke-static { v3, v4 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v3
    mul-double/2addr v1, v3
    double-to-float p1, v1
    iget v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepA:F
    add-float/2addr p1, v1
    iget v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->halfSweepAMinValue:F
    const/high16 v2, 16384
    div-float/2addr v1, v2
    add-float/2addr p1, v1
  .line 165
    iget v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    if-eqz v1, :L5
    const/4 p1, 1
    if-eq v1, p1, :L4
    if-eq v1, v0, :L4
    const/4 p1, 3
    if-eq v1, p1, :L4
    const/4 p1, 4
    if-eq v1, p1, :L2
    goto :L3
  :L2
  .line 176
    iget-object v8, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->oval:Landroid/graphics/RectF;
    iget v10, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->currentRotateDegrees:F
    const/4 v11, 0
    iget-object v12, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    const/high16 v9, -15692
    invoke-virtual/range { v7 .. v12 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 177
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->waitProgressingRunnable:Ljava/lang/Runnable;
    if-eqz p1, :L3
  .line 178
    invoke-interface { p1 }, Ljava/lang/Runnable;->run()V
    const/4 p1, 0
  .line 179
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->waitProgressingRunnable:Ljava/lang/Runnable;
  :L3
    return-void
  :L4
  .line 172
    iget-object v8, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->oval:Landroid/graphics/RectF;
    const/4 v11, 0
    iget-object v12, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    const/4 v9, 0
    const/high16 v10, 17332
    invoke-virtual/range { v7 .. v12 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 173
    iget p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    invoke-direct { p0, p1, v7 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->drawDoneMark(ILandroid/graphics/Canvas;)V
    return-void
  :L5
  .line 167
    iget-object v8, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->oval:Landroid/graphics/RectF;
    iget v9, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->currentRotateDegrees:F
    neg-float v10, p1
    const/4 v11, 0
    iget-object v12, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    invoke-virtual/range { v7 .. v12 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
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
  .line 141
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/View;->onSizeChanged(IIII)V
    int-to-float p1, p1
    const/high16 p3, 16256
    mul-float/2addr p1, p3
    const/high16 p4, 16384
    div-float/2addr p1, p4
  .line 142
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterX:F
    int-to-float p1, p2
    mul-float/2addr p1, p3
    div-float/2addr p1, p4
  .line 143
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterY:F
  .line 144
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->getWidth()I
    move-result p1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->getHeight()I
    move-result p2
    invoke-static { p1, p2 }, Ljava/lang/Math;->min(II)I
    move-result p1
    div-int/lit8 p1, p1, 2
    iget p2, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->width:I
    div-int/lit8 p2, p2, 2
    sub-int/2addr p1, p2
    int-to-float p1, p1
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mRadius:F
  .line 145
    new-instance p1, Landroid/graphics/RectF;
    iget p2, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterX:F
    iget p3, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mRadius:F
    sub-float p4, p2, p3
    iget v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mCenterY:F
    sub-float v1, v0, p3
    add-float/2addr p2, p3
    add-float/2addr v0, p3
    invoke-direct { p1, p4, v1, p2, v0 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->oval:Landroid/graphics/RectF;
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
  .line 365
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 366
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->followAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
  .line 367
    iget v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    const/4 v1, 4
    if-eq v0, v1, :L2
    const/4 v0, 0
  .line 368
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->currentRotateDegrees:F
  :L2
  .line 370
    iget v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->currentRotateDegrees:F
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
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v4, 1000
  .line 371
    invoke-virtual { p1, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 372
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v2, 16384
    invoke-direct { v0, v2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 373
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1, v3 }, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
  .line 374
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    new-instance v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$6;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$6;-><init>(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 381
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->rotateAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
  .line 382
    iput v1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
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
  .line 32
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->setColor(I)Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
    move-result-object p1
    return-object p1
.end method

.method public setColor(I)Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "color"
    }
  .end annotation
  .registers 3
  .line 437
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->color:I
  .line 438
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    if-eqz v0, :L0
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  :L0
    return-object p0
.end method

.method public setStrokeWidth(I)Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "width"
    }
  .end annotation
  .registers 3
  .line 427
    iput p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->width:I
  .line 428
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->mPaint:Landroid/graphics/Paint;
    if-eqz v0, :L0
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  :L0
    return-object p0
.end method

.method public success()V
  .registers 3
  .line 305
    iget v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    const/4 v1, 4
    if-ne v0, v1, :L0
    const/high16 v0, 16256
  .line 306
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->progress(F)V
  .line 307
    new-instance v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$3;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$3;-><init>(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->waitProgressingRunnable:Ljava/lang/Runnable;
    return-void
  :L0
    const/4 v0, 0
  .line 318
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
  .line 319
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->interpolator:Landroid/animation/TimeInterpolator;
    const/4 v0, 1
  .line 320
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
  .line 321
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->invalidate()V
    return-void
.end method

.method public warning()V
  .registers 3
  .line 325
    iget v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
    const/4 v1, 4
    if-ne v0, v1, :L0
    const/high16 v0, 16256
  .line 326
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->progress(F)V
  .line 327
    new-instance v0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$4;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView$4;-><init>(Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->waitProgressingRunnable:Ljava/lang/Runnable;
    return-void
  :L0
    const/4 v0, 0
  .line 338
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickStep:I
  .line 339
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    const/high16 v1, 16384
    invoke-direct { v0, v1 }, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->interpolator:Landroid/animation/TimeInterpolator;
    const/4 v0, 2
  .line 340
    iput v0, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->status:I
  .line 341
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->invalidate()V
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
  .line 32
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->whenShowTick(Ljava/lang/Runnable;)Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
    move-result-object p1
    return-object p1
.end method

.method public whenShowTick(Ljava/lang/Runnable;)Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "runnable"
    }
  .end annotation
  .registers 2
  .line 388
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/NoArticulatedProgressView;->tickShowRunnable:Ljava/lang/Runnable;
    return-object p0
.end method
