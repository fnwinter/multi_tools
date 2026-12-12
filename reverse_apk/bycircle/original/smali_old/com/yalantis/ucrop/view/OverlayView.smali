.class public Lcom/yalantis/ucrop/view/OverlayView;
.super Landroid/view/View;
.source "OverlayView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/yalantis/ucrop/view/OverlayView$FreestyleMode;
  }
.end annotation

.field public final static DEFAULT_CIRCLE_DIMMED_LAYER:Z = false

.field public final static DEFAULT_CROP_GRID_COLUMN_COUNT:I = 2

.field public final static DEFAULT_CROP_GRID_ROW_COUNT:I = 2

.field public final static DEFAULT_FREESTYLE_CROP_MODE:I = 0

.field public final static DEFAULT_SHOW_CROP_FRAME:Z = true

.field public final static DEFAULT_SHOW_CROP_GRID:Z = true

.field public final static FREESTYLE_CROP_MODE_DISABLE:I = 0

.field public final static FREESTYLE_CROP_MODE_ENABLE:I = 1

.field public final static FREESTYLE_CROP_MODE_ENABLE_WITH_PASS_THROUGH:I = 2

.field private final static SMOOTH_CENTER_DURATION:J = 1000L

.field private isDragCenter:Z

.field private mCallback:Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;

.field private mCircleDimmedLayer:Z

.field private mCircularPath:Landroid/graphics/Path;

.field private mCropFrameCornersPaint:Landroid/graphics/Paint;

.field private mCropFramePaint:Landroid/graphics/Paint;

.field protected mCropGridCenter:[F

.field private mCropGridColumnCount:I

.field protected mCropGridCorners:[F

.field private mCropGridPaint:Landroid/graphics/Paint;

.field private mCropGridRowCount:I

.field private mCropRectCornerTouchAreaLineLength:I

.field private mCropRectMinSize:I

.field private final mCropViewRect:Landroid/graphics/RectF;

.field private mCurrentTouchCornerIndex:I

.field private mDimmedColor:I

.field private mDimmedStrokePaint:Landroid/graphics/Paint;

.field private mFreestyleCropMode:I

.field private mGridPoints:[F

.field private mPreviousTouchX:F

.field private mPreviousTouchY:F

.field private mShouldSetupCropBounds:Z

.field private mShowCropFrame:Z

.field private mShowCropGrid:Z

.field private mTargetAspectRatio:F

.field private final mTempRect:Landroid/graphics/RectF;

.field protected mThisHeight:I

.field protected mThisWidth:I

.field private mTouchPointThreshold:I

.field private smoothAnimator:Landroid/animation/ValueAnimator;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 89
    invoke-direct { p0, p1, v0 }, Lcom/yalantis/ucrop/view/OverlayView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 93
    invoke-direct { p0, p1, p2, v0 }, Lcom/yalantis/ucrop/view/OverlayView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 97
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 52
    new-instance p1, Landroid/graphics/RectF;
    invoke-direct { p1 }, Landroid/graphics/RectF;-><init>()V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
  .line 53
    new-instance p1, Landroid/graphics/RectF;
    invoke-direct { p1 }, Landroid/graphics/RectF;-><init>()V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    const/4 p1, 0
  .line 61
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
  .line 65
    new-instance p1, Landroid/graphics/Path;
    invoke-direct { p1 }, Landroid/graphics/Path;-><init>()V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCircularPath:Landroid/graphics/Path;
  .line 66
    new-instance p1, Landroid/graphics/Paint;
    const/4 p2, 1
    invoke-direct { p1, p2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mDimmedStrokePaint:Landroid/graphics/Paint;
  .line 67
    new-instance p1, Landroid/graphics/Paint;
    invoke-direct { p1, p2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridPaint:Landroid/graphics/Paint;
  .line 68
    new-instance p1, Landroid/graphics/Paint;
    invoke-direct { p1, p2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFramePaint:Landroid/graphics/Paint;
  .line 69
    new-instance p1, Landroid/graphics/Paint;
    invoke-direct { p1, p2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFrameCornersPaint:Landroid/graphics/Paint;
    const/4 p1, 0
  .line 70
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mFreestyleCropMode:I
    const/high16 p1, -16512
  .line 72
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchX:F
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchY:F
    const/4 p1, -1
  .line 73
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCurrentTouchCornerIndex:I
  .line 83
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget p2, Lcom/yalantis/ucrop/R$dimen;->ucrop_default_crop_rect_corner_touch_threshold:I
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTouchPointThreshold:I
  .line 84
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget p2, Lcom/yalantis/ucrop/R$dimen;->ucrop_default_crop_rect_min_size:I
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropRectMinSize:I
  .line 85
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget p2, Lcom/yalantis/ucrop/R$dimen;->ucrop_default_crop_rect_corner_touch_area_line_length:I
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropRectCornerTouchAreaLineLength:I
  .line 98
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->init()V
    return-void
.end method

.method static synthetic access$000(Lcom/yalantis/ucrop/view/OverlayView;)Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;
  .registers 1
  .line 39
    iget-object p0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCallback:Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;
    return-object p0
.end method

.method static synthetic access$100(Lcom/yalantis/ucrop/view/OverlayView;)Landroid/graphics/RectF;
  .registers 1
  .line 39
    iget-object p0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    return-object p0
.end method

.method static synthetic access$200(Lcom/yalantis/ucrop/view/OverlayView;)V
  .registers 1
  .line 39
    invoke-direct { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->updateGridPoints()V
    return-void
.end method

.method private getCurrentTouchIndex(FF)I
  .registers 13
  .line 449
    iget v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTouchPointThreshold:I
    int-to-double v0, v0
    const/4 v2, -1
    const/4 v3, 0
  :L0
    const/16 v4, 8
    if-ge v3, v4, :L2
  .line 451
    iget-object v4, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridCorners:[F
    aget v4, v4, v3
    sub-float v4, p1, v4
    float-to-double v4, v4
    const-wide/high16 v6, 16384
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    iget-object v8, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridCorners:[F
    add-int/lit8 v9, v3, 1
    aget v8, v8, v9
    sub-float v8, p2, v8
    float-to-double v8, v8
  .line 452
    invoke-static { v8, v9, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v6
    add-double/2addr v4, v6
  .line 451
    invoke-static { v4, v5 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v4
    cmpg-double v6, v4, v0
    if-gez v6, :L1
  .line 455
    div-int/lit8 v0, v3, 2
    move v2, v0
    move-wide v0, v4
  :L1
    add-int/lit8 v3, v3, 2
    goto :L0
  :L2
  .line 459
    iget v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mFreestyleCropMode:I
    const/4 v1, 1
    if-ne v0, v1, :L3
    if-gez v2, :L3
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/RectF;->contains(FF)Z
    move-result p1
    if-eqz p1, :L3
    const/4 p1, 4
    return p1
  :L3
    return v2
.end method

.method private initCropFrameStyle(Landroid/content/res/TypedArray;)V
  .registers 6
  .line 581
    sget v0, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_frame_stroke_size:I
  .line 582
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/yalantis/ucrop/R$dimen;->ucrop_default_crop_frame_stoke_width:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 581
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
  .line 583
    sget v1, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_frame_color:I
  .line 584
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/yalantis/ucrop/R$color;->ucrop_color_default_crop_frame:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
  .line 583
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p1
  .line 585
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFramePaint:Landroid/graphics/Paint;
    int-to-float v2, v0
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 586
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFramePaint:Landroid/graphics/Paint;
    invoke-virtual { v1, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 587
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFramePaint:Landroid/graphics/Paint;
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 589
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFrameCornersPaint:Landroid/graphics/Paint;
    mul-int/lit8 v0, v0, 3
    int-to-float v0, v0
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 590
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFrameCornersPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 591
    iget-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFrameCornersPaint:Landroid/graphics/Paint;
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    return-void
.end method

.method private initCropGridStyle(Landroid/content/res/TypedArray;)V
  .registers 6
  .line 599
    sget v0, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_grid_stroke_size:I
  .line 600
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/yalantis/ucrop/R$dimen;->ucrop_default_crop_grid_stoke_width:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 599
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
  .line 601
    sget v1, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_grid_color:I
  .line 602
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/yalantis/ucrop/R$color;->ucrop_color_default_crop_grid:I
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v2
  .line 601
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
  .line 603
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridPaint:Landroid/graphics/Paint;
    int-to-float v0, v0
    invoke-virtual { v2, v0 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 604
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 606
    sget v0, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_grid_row_count:I
    const/4 v1, 2
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridRowCount:I
  .line 607
    sget v0, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_grid_column_count:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridColumnCount:I
    return-void
.end method

.method private smoothToCenter()V
  .registers 8
  .line 620
    new-instance v0, Landroid/graphics/Point;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getRight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getLeft()I
    move-result v2
    add-int/2addr v1, v2
    const/4 v2, 2
    div-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getTop()I
    move-result v3
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getBottom()I
    move-result v4
    add-int/2addr v3, v4
    div-int/2addr v3, v2
    invoke-direct { v0, v1, v3 }, Landroid/graphics/Point;-><init>(II)V
  .line 621
    iget v1, v0, Landroid/graphics/Point;->y:I
    int-to-float v1, v1
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v3 }, Landroid/graphics/RectF;->centerY()F
    move-result v3
    sub-float/2addr v1, v3
    float-to-int v1, v1
  .line 622
    iget v0, v0, Landroid/graphics/Point;->x:I
    int-to-float v0, v0
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v3 }, Landroid/graphics/RectF;->centerX()F
    move-result v3
    sub-float/2addr v0, v3
    float-to-int v0, v0
  .line 623
    new-instance v3, Landroid/graphics/RectF;
    iget-object v4, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-direct { v3, v4 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
  .line 624
    new-instance v4, Landroid/graphics/RectF;
    iget-object v5, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-direct { v4, v5 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
    int-to-float v5, v0
    int-to-float v6, v1
  .line 625
    invoke-virtual { v4, v5, v6 }, Landroid/graphics/RectF;->offset(FF)V
  .line 626
    iget-object v4, p0, Lcom/yalantis/ucrop/view/OverlayView;->smoothAnimator:Landroid/animation/ValueAnimator;
    if-eqz v4, :L0
  .line 627
    invoke-virtual { v4 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 629
    new-array v2, v2, [F
    fill-array-data v2, :L1
    invoke-static { v2 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v2
    iput-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->smoothAnimator:Landroid/animation/ValueAnimator;
    const-wide/16 v4, 1000
  .line 630
    invoke-virtual { v2, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 631
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->smoothAnimator:Landroid/animation/ValueAnimator;
    new-instance v4, Landroid/view/animation/OvershootInterpolator;
    const/high16 v5, 16256
    invoke-direct { v4, v5 }, Landroid/view/animation/OvershootInterpolator;-><init>(F)V
    invoke-virtual { v2, v4 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 632
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->smoothAnimator:Landroid/animation/ValueAnimator;
    new-instance v4, Lcom/yalantis/ucrop/view/OverlayView$1;
    invoke-direct { v4, p0 }, Lcom/yalantis/ucrop/view/OverlayView$1;-><init>(Lcom/yalantis/ucrop/view/OverlayView;)V
    invoke-virtual { v2, v4 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 641
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->smoothAnimator:Landroid/animation/ValueAnimator;
    new-instance v4, Lcom/yalantis/ucrop/view/OverlayView$2;
    invoke-direct { v4, p0, v0, v1, v3 }, Lcom/yalantis/ucrop/view/OverlayView$2;-><init>(Lcom/yalantis/ucrop/view/OverlayView;IILandroid/graphics/RectF;)V
    invoke-virtual { v2, v4 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 665
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->smoothAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L1
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method private updateCropViewRect(FF)V
  .registers 8
  .line 395
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v0, v1 }, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V
  .line 397
    iget v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCurrentTouchCornerIndex:I
    const/4 v1, 1
    if-eqz v0, :L5
    if-eq v0, v1, :L4
    const/4 v2, 2
    if-eq v0, v2, :L3
    const/4 v2, 3
    if-eq v0, v2, :L2
    const/4 v2, 4
    if-eq v0, v2, :L0
    goto/16 :L6
  :L0
  .line 413
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchX:F
    sub-float/2addr p1, v1
    iget v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchY:F
    sub-float/2addr p2, v1
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/RectF;->offset(FF)V
  .line 414
    iget-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget p1, p1, Landroid/graphics/RectF;->left:F
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getLeft()I
    move-result p2
    int-to-float p2, p2
    cmpl-float p1, p1, p2
    if-lez p1, :L1
    iget-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget p1, p1, Landroid/graphics/RectF;->top:F
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getTop()I
    move-result p2
    int-to-float p2, p2
    cmpl-float p1, p1, p2
    if-lez p1, :L1
    iget-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget p1, p1, Landroid/graphics/RectF;->right:F
  .line 415
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getRight()I
    move-result p2
    int-to-float p2, p2
    cmpg-float p1, p1, p2
    if-gez p1, :L1
    iget-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget p1, p1, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getBottom()I
    move-result p2
    int-to-float p2, p2
    cmpg-float p1, p1, p2
    if-gez p1, :L1
  .line 416
    iget-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget-object p2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    invoke-virtual { p1, p2 }, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V
  .line 417
    invoke-direct { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->updateGridPoints()V
  .line 418
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->postInvalidate()V
  :L1
    return-void
  :L2
  .line 409
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->top:F
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->right:F
    invoke-virtual { v0, p1, v2, v3, p2 }, Landroid/graphics/RectF;->set(FFFF)V
    goto :L6
  :L3
  .line 406
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->top:F
    invoke-virtual { v0, v2, v3, p1, p2 }, Landroid/graphics/RectF;->set(FFFF)V
    goto :L6
  :L4
  .line 403
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { v0, v2, p2, p1, v3 }, Landroid/graphics/RectF;->set(FFFF)V
    goto :L6
  :L5
  .line 400
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->right:F
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { v0, p1, p2, v2, v3 }, Landroid/graphics/RectF;->set(FFFF)V
  :L6
  .line 423
    iget-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    invoke-virtual { p1 }, Landroid/graphics/RectF;->height()F
    move-result p1
    iget p2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropRectMinSize:I
    int-to-float p2, p2
    cmpl-float p1, p1, p2
    const/4 p2, 0
    if-ltz p1, :L7
    move p1, v1
    goto :L8
  :L7
    move p1, p2
  :L8
  .line 424
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->width()F
    move-result v0
    iget v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropRectMinSize:I
    int-to-float v2, v2
    cmpl-float v0, v0, v2
    if-ltz v0, :L9
    goto :L10
  :L9
    move v1, p2
  :L10
  .line 425
    iget-object p2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    if-eqz v1, :L11
  .line 426
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->left:F
    goto :L12
  :L11
    iget v0, p2, Landroid/graphics/RectF;->left:F
  :L12
    if-eqz p1, :L13
  .line 427
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    goto :L14
  :L13
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
  :L14
    iget v2, v2, Landroid/graphics/RectF;->top:F
    if-eqz v1, :L15
  .line 428
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    goto :L16
  :L15
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
  :L16
    iget v3, v3, Landroid/graphics/RectF;->right:F
    if-eqz p1, :L17
  .line 429
    iget-object v4, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    goto :L18
  :L17
    iget-object v4, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
  :L18
    iget v4, v4, Landroid/graphics/RectF;->bottom:F
  .line 425
    invoke-virtual { p2, v0, v2, v3, v4 }, Landroid/graphics/RectF;->set(FFFF)V
    if-nez p1, :L19
    if-eqz v1, :L20
  :L19
  .line 432
    invoke-direct { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->updateGridPoints()V
  .line 433
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->postInvalidate()V
  :L20
    return-void
.end method

.method private updateGridPoints()V
  .registers 6
  .line 289
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/RectUtils;->getCornersFromRect(Landroid/graphics/RectF;)[F
    move-result-object v0
    iput-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridCorners:[F
  .line 290
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/RectUtils;->getCenterFromRect(Landroid/graphics/RectF;)[F
    move-result-object v0
    iput-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridCenter:[F
    const/4 v0, 0
  .line 292
    iput-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
  .line 293
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCircularPath:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->reset()V
  .line 294
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCircularPath:Landroid/graphics/Path;
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->centerX()F
    move-result v1
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->centerY()F
    move-result v2
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
  .line 295
    invoke-virtual { v3 }, Landroid/graphics/RectF;->width()F
    move-result v3
    iget-object v4, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v4 }, Landroid/graphics/RectF;->height()F
    move-result v4
    invoke-static { v3, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    const/high16 v4, 16384
    div-float/2addr v3, v4
    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
  .line 294
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V
    return-void
.end method

.method protected drawCropGrid(Landroid/graphics/Canvas;)V
  .registers 11
  .line 509
    iget-boolean v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mShowCropGrid:Z
    if-eqz v0, :L3
  .line 510
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    if-nez v0, :L2
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
  .line 512
    iget v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridRowCount:I
    mul-int/lit8 v0, v0, 4
    iget v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridColumnCount:I
    mul-int/lit8 v1, v1, 4
    add-int/2addr v0, v1
    new-array v0, v0, [F
    iput-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
  .line 515
    iget v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridRowCount:I
    const/high16 v4, 16256
    if-ge v1, v3, :L1
  .line 516
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    add-int/lit8 v5, v2, 1
    iget-object v6, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->left:F
    aput v6, v3, v2
  .line 517
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    add-int/lit8 v6, v2, 2
    iget-object v7, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v7 }, Landroid/graphics/RectF;->height()F
    move-result v7
    int-to-float v8, v1
    add-float/2addr v8, v4
    iget v4, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridRowCount:I
    add-int/lit8 v4, v4, 1
    int-to-float v4, v4
    div-float v4, v8, v4
    mul-float/2addr v7, v4
    iget-object v4, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->top:F
    add-float/2addr v7, v4
    aput v7, v3, v5
  .line 518
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    add-int/lit8 v4, v2, 3
    iget-object v5, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->right:F
    aput v5, v3, v6
  .line 519
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    add-int/lit8 v2, v2, 4
    iget-object v5, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v5 }, Landroid/graphics/RectF;->height()F
    move-result v5
    iget v6, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridRowCount:I
    add-int/lit8 v6, v6, 1
    int-to-float v6, v6
    div-float/2addr v8, v6
    mul-float/2addr v5, v8
    iget-object v6, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    add-float/2addr v5, v6
    aput v5, v3, v4
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 522
    iget v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridColumnCount:I
    if-ge v0, v1, :L2
  .line 523
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    add-int/lit8 v3, v2, 1
    iget-object v5, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v5 }, Landroid/graphics/RectF;->width()F
    move-result v5
    int-to-float v6, v0
    add-float/2addr v6, v4
    iget v7, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridColumnCount:I
    add-int/lit8 v7, v7, 1
    int-to-float v7, v7
    div-float v7, v6, v7
    mul-float/2addr v5, v7
    iget-object v7, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v7, v7, Landroid/graphics/RectF;->left:F
    add-float/2addr v5, v7
    aput v5, v1, v2
  .line 524
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    add-int/lit8 v5, v2, 2
    iget-object v7, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v7, v7, Landroid/graphics/RectF;->top:F
    aput v7, v1, v3
  .line 525
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    add-int/lit8 v3, v2, 3
    iget-object v7, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v7 }, Landroid/graphics/RectF;->width()F
    move-result v7
    iget v8, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridColumnCount:I
    add-int/lit8 v8, v8, 1
    int-to-float v8, v8
    div-float/2addr v6, v8
    mul-float/2addr v7, v6
    iget-object v6, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->left:F
    add-float/2addr v7, v6
    aput v7, v1, v5
  .line 526
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    add-int/lit8 v2, v2, 4
    iget-object v5, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->bottom:F
    aput v5, v1, v3
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 530
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    if-eqz v0, :L3
  .line 531
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawLines([FLandroid/graphics/Paint;)V
  :L3
  .line 535
    iget-boolean v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mShowCropFrame:Z
    if-eqz v0, :L4
  .line 536
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFramePaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  :L4
  .line 539
    iget v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mFreestyleCropMode:I
    if-eqz v0, :L5
  .line 540
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 542
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v0, v1 }, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V
  .line 543
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropRectCornerTouchAreaLineLength:I
    int-to-float v2, v1
    neg-int v1, v1
    int-to-float v1, v1
    invoke-virtual { v0, v2, v1 }, Landroid/graphics/RectF;->inset(FF)V
  .line 544
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z
  .line 546
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v0, v1 }, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V
  .line 547
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    iget v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropRectCornerTouchAreaLineLength:I
    neg-int v2, v1
    int-to-float v2, v2
    int-to-float v1, v1
    invoke-virtual { v0, v2, v1 }, Landroid/graphics/RectF;->inset(FF)V
  .line 548
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTempRect:Landroid/graphics/RectF;
    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z
  .line 550
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFrameCornersPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 552
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  :L5
    return-void
.end method

.method protected drawDimmedLayer(Landroid/graphics/Canvas;)V
  .registers 6
  .line 487
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 488
    iget-boolean v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCircleDimmedLayer:Z
    if-eqz v0, :L0
  .line 489
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCircularPath:Landroid/graphics/Path;
    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z
    goto :L1
  :L0
  .line 491
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z
  :L1
  .line 493
    iget v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mDimmedColor:I
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->drawColor(I)V
  .line 494
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 496
    iget-boolean v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCircleDimmedLayer:Z
    if-eqz v0, :L2
  .line 497
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->centerX()F
    move-result v0
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->centerY()F
    move-result v1
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
  .line 498
    invoke-virtual { v2 }, Landroid/graphics/RectF;->width()F
    move-result v2
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v3 }, Landroid/graphics/RectF;->height()F
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    const/high16 v3, 16384
    div-float/2addr v2, v3
    iget-object v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mDimmedStrokePaint:Landroid/graphics/Paint;
  .line 497
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L2
    return-void
.end method

.method public getCropViewRect()Landroid/graphics/RectF;
  .registers 2
  .line 111
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    return-object v0
.end method

.method public getFreestyleCropMode()I
  .registers 2
  .line 141
    iget v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mFreestyleCropMode:I
    return v0
.end method

.method public getOverlayViewChangeListener()Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;
  .registers 2
  .line 102
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCallback:Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;
    return-object v0
.end method

.method protected init()V
  .registers 1
    return-void
.end method

.method public isFreestyleCropEnabled()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 119
    iget v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mFreestyleCropMode:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 2
  .line 327
    invoke-super { p0, p1 }, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
  .line 328
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/view/OverlayView;->drawDimmedLayer(Landroid/graphics/Canvas;)V
  .line 329
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/view/OverlayView;->drawCropGrid(Landroid/graphics/Canvas;)V
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .line 306
    invoke-super/range { p0 .. p5 }, Landroid/view/View;->onLayout(ZIIII)V
    if-eqz p1, :L0
  .line 308
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingLeft()I
    move-result p1
  .line 309
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingTop()I
    move-result p2
  .line 310
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getWidth()I
    move-result p3
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingRight()I
    move-result p4
    sub-int/2addr p3, p4
  .line 311
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getHeight()I
    move-result p4
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingBottom()I
    move-result p5
    sub-int/2addr p4, p5
    sub-int/2addr p3, p1
  .line 312
    iput p3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mThisWidth:I
    sub-int/2addr p4, p2
  .line 313
    iput p4, p0, Lcom/yalantis/ucrop/view/OverlayView;->mThisHeight:I
  .line 315
    iget-boolean p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mShouldSetupCropBounds:Z
    if-eqz p1, :L0
    const/4 p1, 0
  .line 316
    iput-boolean p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mShouldSetupCropBounds:Z
  .line 317
    iget p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTargetAspectRatio:F
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/view/OverlayView;->setTargetAspectRatio(F)V
  :L0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 10
  .line 334
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->isEmpty()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L7
    iget v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mFreestyleCropMode:I
    if-nez v0, :L0
    goto/16 :L7
  :L0
  .line 338
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 339
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
  .line 341
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v3
    and-int/lit16 v3, v3, 255
    const/4 v4, -1
    const/high16 v5, -16512
    const/4 v6, 1
    if-nez v3, :L4
  .line 342
    invoke-direct { p0, v0, v2 }, Lcom/yalantis/ucrop/view/OverlayView;->getCurrentTouchIndex(FF)I
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCurrentTouchCornerIndex:I
    if-eq p1, v4, :L1
    move v1, v6
  :L1
    if-nez v1, :L2
  .line 345
    iput v5, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchX:F
  .line 346
    iput v5, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchY:F
    goto :L3
  :L2
  .line 347
    iget p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchX:F
    const/4 v3, 0
    cmpg-float p1, p1, v3
    if-gez p1, :L3
  .line 348
    iput v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchX:F
  .line 349
    iput v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchY:F
  :L3
    return v1
  :L4
  .line 354
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v3
    and-int/lit16 v3, v3, 255
    const/4 v7, 2
    if-ne v3, v7, :L5
  .line 355
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v3
    if-ne v3, v6, :L5
    iget v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCurrentTouchCornerIndex:I
    if-eq v3, v4, :L5
  .line 357
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingLeft()I
    move-result p1
    int-to-float p1, p1
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(FF)F
    move-result p1
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
    int-to-float v0, v0
    invoke-static { p1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result p1
  .line 358
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingTop()I
    move-result v0
    int-to-float v0, v0
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
    int-to-float v1, v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 360
    invoke-direct { p0, p1, v0 }, Lcom/yalantis/ucrop/view/OverlayView;->updateCropViewRect(FF)V
  .line 362
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchX:F
  .line 363
    iput v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchY:F
    return v6
  :L5
  .line 369
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result p1
    and-int/lit16 p1, p1, 255
    if-ne p1, v6, :L7
  .line 370
    iput v5, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchX:F
  .line 371
    iput v5, p0, Lcom/yalantis/ucrop/view/OverlayView;->mPreviousTouchY:F
  .line 372
    iput v4, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCurrentTouchCornerIndex:I
  .line 374
    iget-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCallback:Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;
    if-eqz p1, :L6
  .line 375
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-interface { p1, v0 }, Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;->onCropRectUpdated(Landroid/graphics/RectF;)V
  :L6
  .line 378
    iget-boolean p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->isDragCenter:Z
    if-eqz p1, :L7
  .line 379
    invoke-direct { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->smoothToCenter()V
  :L7
    return v1
.end method

.method protected processStyledAttributes(Landroid/content/res/TypedArray;)V
  .registers 5
  .line 562
    sget v0, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_circle_dimmed_layer:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    iput-boolean v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCircleDimmedLayer:Z
  .line 563
    sget v0, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_dimmed_color:I
  .line 564
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/yalantis/ucrop/R$color;->ucrop_color_default_dimmed:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
  .line 563
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mDimmedColor:I
  .line 565
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mDimmedStrokePaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 566
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mDimmedStrokePaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 567
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mDimmedStrokePaint:Landroid/graphics/Paint;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getContext()Landroid/content/Context;
    move-result-object v1
    const/high16 v2, 16256
    invoke-static { v1, v2 }, Lcom/yalantis/ucrop/util/DensityUtil;->dip2px(Landroid/content/Context;F)I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 569
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/view/OverlayView;->initCropFrameStyle(Landroid/content/res/TypedArray;)V
  .line 570
    sget v0, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_show_frame:I
    const/4 v1, 1
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    iput-boolean v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mShowCropFrame:Z
  .line 572
    invoke-direct { p0, p1 }, Lcom/yalantis/ucrop/view/OverlayView;->initCropGridStyle(Landroid/content/res/TypedArray;)V
  .line 573
    sget v0, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_show_grid:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mShowCropGrid:Z
    return-void
.end method

.method public setCircleDimmedLayer(Z)V
  .registers 2
  .line 155
    iput-boolean p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCircleDimmedLayer:Z
    return-void
.end method

.method public setCircleStrokeColor(I)V
  .registers 3
  .line 209
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mDimmedStrokePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method public setCropFrameColor(I)V
  .registers 3
  .line 239
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFramePaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method public setCropFrameStrokeWidth(I)V
  .registers 3
  .line 216
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropFramePaint:Landroid/graphics/Paint;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    return-void
.end method

.method public setCropGridColor(I)V
  .registers 3
  .line 246
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method public setCropGridColumnCount(I)V
  .registers 2
  .line 172
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridColumnCount:I
    const/4 p1, 0
  .line 173
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    return-void
.end method

.method public setCropGridRowCount(I)V
  .registers 2
  .line 163
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridRowCount:I
    const/4 p1, 0
  .line 164
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mGridPoints:[F
    return-void
.end method

.method public setCropGridStrokeWidth(I)V
  .registers 3
  .line 223
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropGridPaint:Landroid/graphics/Paint;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    return-void
.end method

.method public setDimmedColor(I)V
  .registers 2
  .line 200
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mDimmedColor:I
    return-void
.end method

.method public setDimmedStrokeWidth(I)V
  .registers 3
  .line 232
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mDimmedStrokePaint:Landroid/graphics/Paint;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    return-void
.end method

.method public setDragSmoothToCenter(Z)V
  .registers 2
  .line 128
    iput-boolean p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->isDragCenter:Z
    return-void
.end method

.method public setFreestyleCropEnabled(Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 136
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mFreestyleCropMode:I
    return-void
.end method

.method public setFreestyleCropMode(I)V
  .registers 2
  .line 145
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mFreestyleCropMode:I
  .line 146
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->postInvalidate()V
    return-void
.end method

.method public setOverlayViewChangeListener(Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;)V
  .registers 2
  .line 106
    iput-object p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCallback:Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;
    return-void
.end method

.method public setShowCropFrame(Z)V
  .registers 2
  .line 182
    iput-boolean p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mShowCropFrame:Z
    return-void
.end method

.method public setShowCropGrid(Z)V
  .registers 2
  .line 191
    iput-boolean p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mShowCropGrid:Z
    return-void
.end method

.method public setTargetAspectRatio(F)V
  .registers 2
  .line 255
    iput p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTargetAspectRatio:F
  .line 256
    iget p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mThisWidth:I
    if-lez p1, :L0
  .line 257
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->setupCropBounds()V
  .line 258
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->postInvalidate()V
    goto :L1
  :L0
    const/4 p1, 1
  .line 260
    iput-boolean p1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mShouldSetupCropBounds:Z
  :L1
    return-void
.end method

.method public setupCropBounds()V
  .registers 8
  .line 269
    iget v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mThisWidth:I
    int-to-float v1, v0
    iget v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mTargetAspectRatio:F
    div-float/2addr v1, v2
    float-to-int v1, v1
  .line 270
    iget v3, p0, Lcom/yalantis/ucrop/view/OverlayView;->mThisHeight:I
    if-le v1, v3, :L0
    int-to-float v1, v3
    mul-float/2addr v1, v2
    float-to-int v1, v1
    sub-int/2addr v0, v1
  .line 272
    div-int/lit8 v0, v0, 2
  .line 273
    iget-object v2, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingLeft()I
    move-result v3
    add-int/2addr v3, v0
    int-to-float v3, v3
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingTop()I
    move-result v4
    int-to-float v4, v4
  .line 274
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingLeft()I
    move-result v5
    add-int/2addr v5, v1
    add-int/2addr v5, v0
    int-to-float v0, v5
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingTop()I
    move-result v1
    iget v5, p0, Lcom/yalantis/ucrop/view/OverlayView;->mThisHeight:I
    add-int/2addr v1, v5
    int-to-float v1, v1
  .line 273
    invoke-virtual { v2, v3, v4, v0, v1 }, Landroid/graphics/RectF;->set(FFFF)V
    goto :L1
  :L0
    sub-int/2addr v3, v1
  .line 276
    div-int/lit8 v3, v3, 2
  .line 277
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingLeft()I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingTop()I
    move-result v4
    add-int/2addr v4, v3
    int-to-float v4, v4
  .line 278
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingLeft()I
    move-result v5
    iget v6, p0, Lcom/yalantis/ucrop/view/OverlayView;->mThisWidth:I
    add-int/2addr v5, v6
    int-to-float v5, v5
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->getPaddingTop()I
    move-result v6
    add-int/2addr v6, v1
    add-int/2addr v6, v3
    int-to-float v1, v6
  .line 277
    invoke-virtual { v0, v2, v4, v5, v1 }, Landroid/graphics/RectF;->set(FFFF)V
  :L1
  .line 281
    iget-object v0, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCallback:Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;
    if-eqz v0, :L2
  .line 282
    iget-object v1, p0, Lcom/yalantis/ucrop/view/OverlayView;->mCropViewRect:Landroid/graphics/RectF;
    invoke-interface { v0, v1 }, Lcom/yalantis/ucrop/callback/OverlayViewChangeListener;->onCropRectUpdated(Landroid/graphics/RectF;)V
  :L2
  .line 285
    invoke-direct { p0 }, Lcom/yalantis/ucrop/view/OverlayView;->updateGridPoints()V
    return-void
.end method
