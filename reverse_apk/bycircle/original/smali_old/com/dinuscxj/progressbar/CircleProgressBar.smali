.class public Lcom/dinuscxj/progressbar/CircleProgressBar;
.super Landroid/view/View;
.source "CircleProgressBar.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;,
    Lcom/dinuscxj/progressbar/CircleProgressBar$DefaultProgressFormatter;,
    Lcom/dinuscxj/progressbar/CircleProgressBar$ProgressFormatter;
  }
.end annotation

.field private final static COLOR_FFD3D3D5:Ljava/lang/String; = "#ffe3e3e5"

.field private final static COLOR_FFF2A670:Ljava/lang/String; = "#fff2a670"

.field private final static DEFAULT_LINE_COUNT:I = 45

.field private final static DEFAULT_LINE_WIDTH:F = 4.0F

.field private final static DEFAULT_MAX:I = 100

.field private final static DEFAULT_PROGRESS_STROKE_WIDTH:F = 1.0F

.field private final static DEFAULT_PROGRESS_TEXT_SIZE:F = 11.0F

.field private final static DEFAULT_START_DEGREE:I = -90

.field public final static LINE:I = 0

.field public final static LINEAR:I = 0

.field private final static LINEAR_START_DEGREE:F = 90.0F

.field private final static MAX_DEGREE:F = 360.0F

.field public final static RADIAL:I = 1

.field public final static SOLID:I = 1

.field public final static SOLID_LINE:I = 2

.field public final static SWEEP:I = 2

.field private mBlurRadius:I

.field private mBlurStyle:Landroid/graphics/BlurMaskFilter$Blur;

.field private final mBoundsRectF:Landroid/graphics/RectF;

.field private mCap:Landroid/graphics/Paint$Cap;

.field private mCenterX:F

.field private mCenterY:F

.field private mDrawBackgroundOutsideProgress:Z

.field private mLineCount:I

.field private mLineWidth:F

.field private mMax:I

.field private mProgress:I

.field private mProgressBackgroundColor:I

.field private final mProgressBackgroundPaint:Landroid/graphics/Paint;

.field private mProgressEndColor:I

.field private mProgressFormatter:Lcom/dinuscxj/progressbar/CircleProgressBar$ProgressFormatter;

.field private final mProgressPaint:Landroid/graphics/Paint;

.field private final mProgressRectF:Landroid/graphics/RectF;

.field private mProgressStartColor:I

.field private mProgressStrokeWidth:F

.field private mProgressTextColor:I

.field private final mProgressTextPaint:Landroid/graphics/Paint;

.field private final mProgressTextRect:Landroid/graphics/Rect;

.field private mProgressTextSize:F

.field private mRadius:F

.field private mShader:I

.field private mStartDegree:I

.field private mStyle:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 111
    invoke-direct { p0, p1, v0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .line 115
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 52
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
  .line 53
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
  .line 54
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextRect:Landroid/graphics/Rect;
  .line 56
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
  .line 57
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
  .line 59
    new-instance v0, Landroid/text/TextPaint;
    invoke-direct { v0, v1 }, Landroid/text/TextPaint;-><init>(I)V
    iput-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextPaint:Landroid/graphics/Paint;
    const/16 v0, 100
  .line 66
    iput v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mMax:I
  .line 95
    new-instance v0, Lcom/dinuscxj/progressbar/CircleProgressBar$DefaultProgressFormatter;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/dinuscxj/progressbar/CircleProgressBar$DefaultProgressFormatter;-><init>(Lcom/dinuscxj/progressbar/CircleProgressBar$1;)V
    iput-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressFormatter:Lcom/dinuscxj/progressbar/CircleProgressBar$ProgressFormatter;
  .line 116
    invoke-direct { p0, p1, p2 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->initFromAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 117
    invoke-direct { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->initPaint()V
    return-void
.end method

.method private static dip2px(Landroid/content/Context;F)I
  .registers 2
  .line 121
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p1, p0
    const/high16 p0, 16128
    add-float/2addr p1, p0
    float-to-int p0, p1
    return p0
.end method

.method private drawLineProgress(Landroid/graphics/Canvas;)V
  .registers 19
    move-object/from16 v0, p0
  .line 295
    iget v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mLineCount:I
    int-to-double v2, v1
    const-wide v4, 4618760256179416344L
    div-double/2addr v4, v2
    double-to-float v2, v4
  .line 296
    iget v3, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mRadius:F
  .line 297
    iget v4, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mLineWidth:F
    sub-float v4, v3, v4
  .line 299
    iget v5, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgress:I
    int-to-float v5, v5
    iget v6, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mMax:I
    int-to-float v6, v6
    div-float/2addr v5, v6
    int-to-float v1, v1
    mul-float/2addr v5, v1
    float-to-int v1, v5
    const/4 v5, 0
  :L0
  .line 301
    iget v6, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mLineCount:I
    if-ge v5, v6, :L4
    int-to-float v6, v5
    neg-float v7, v2
    mul-float/2addr v6, v7
  .line 304
    iget v7, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterX:F
    float-to-double v8, v6
    invoke-static { v8, v9 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v10
    double-to-float v6, v10
    mul-float/2addr v6, v4
    add-float/2addr v6, v7
  .line 305
    iget v7, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterY:F
    invoke-static { v8, v9 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v10
    double-to-float v10, v10
    mul-float/2addr v10, v4
    sub-float/2addr v7, v10
  .line 307
    iget v10, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterX:F
    invoke-static { v8, v9 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v11
    double-to-float v11, v11
    mul-float/2addr v11, v3
    add-float v16, v10, v11
  .line 308
    iget v10, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterY:F
    invoke-static { v8, v9 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v8
    double-to-float v8, v8
    mul-float/2addr v8, v3
    sub-float v8, v10, v8
  .line 310
    iget-boolean v9, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mDrawBackgroundOutsideProgress:Z
    if-eqz v9, :L1
    if-lt v5, v1, :L2
  .line 312
    iget-object v15, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    move-object/from16 v10, p1
    move v11, v6
    move v12, v7
    move/from16 v13, v16
    move v14, v8
    invoke-virtual/range { v10 .. v15 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    goto :L2
  :L1
  .line 315
    iget-object v15, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    move-object/from16 v10, p1
    move v11, v6
    move v12, v7
    move/from16 v13, v16
    move v14, v8
    invoke-virtual/range { v10 .. v15 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  :L2
    if-ge v5, v1, :L3
  .line 319
    iget-object v15, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    move-object/from16 v10, p1
    move v11, v6
    move v12, v7
    move/from16 v13, v16
    move v14, v8
    invoke-virtual/range { v10 .. v15 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  :L3
    add-int/lit8 v5, v5, 1
    goto :L0
  :L4
    return-void
.end method

.method private drawProgress(Landroid/graphics/Canvas;)V
  .registers 4
  .line 277
    iget v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mStyle:I
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v1, 2
    if-eq v0, v1, :L0
  .line 286
    invoke-direct { p0, p1 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->drawLineProgress(Landroid/graphics/Canvas;)V
    goto :L2
  :L0
  .line 282
    invoke-direct { p0, p1 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->drawSolidLineProgress(Landroid/graphics/Canvas;)V
    goto :L2
  :L1
  .line 279
    invoke-direct { p0, p1 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->drawSolidProgress(Landroid/graphics/Canvas;)V
  :L2
    return-void
.end method

.method private drawProgressText(Landroid/graphics/Canvas;)V
  .registers 12
  .line 259
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressFormatter:Lcom/dinuscxj/progressbar/CircleProgressBar$ProgressFormatter;
    if-nez v0, :L0
    return-void
  :L0
  .line 263
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgress:I
    iget v2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mMax:I
    invoke-interface { v0, v1, v2 }, Lcom/dinuscxj/progressbar/CircleProgressBar$ProgressFormatter;->format(II)Ljava/lang/CharSequence;
    move-result-object v4
  .line 265
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
    return-void
  :L1
  .line 269
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextSize:F
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 270
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 272
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextPaint:Landroid/graphics/Paint;
    invoke-static { v4 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-interface { v4 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    iget-object v3, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextRect:Landroid/graphics/Rect;
    const/4 v5, 0
    invoke-virtual { v0, v1, v5, v2, v3 }, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V
  .line 273
    invoke-interface { v4 }, Ljava/lang/CharSequence;->length()I
    move-result v6
    iget v7, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterX:F
    iget v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterY:F
    iget-object v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextRect:Landroid/graphics/Rect;
    invoke-virtual { v1 }, Landroid/graphics/Rect;->height()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    add-float v8, v0, v1
    iget-object v9, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextPaint:Landroid/graphics/Paint;
    move-object v3, p1
    invoke-virtual/range { v3 .. v9 }, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V
    return-void
.end method

.method private drawSolidLineProgress(Landroid/graphics/Canvas;)V
  .registers 18
    move-object/from16 v0, p0
  .line 342
    iget-boolean v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mDrawBackgroundOutsideProgress:Z
    const/high16 v2, 17332
    if-eqz v1, :L0
  .line 343
    iget v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgress:I
    int-to-float v1, v1
    mul-float/2addr v1, v2
    iget v3, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mMax:I
    int-to-float v3, v3
    div-float v6, v1, v3
    sub-float v7, v2, v6
  .line 345
    iget-object v5, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    const/4 v8, 0
    iget-object v9, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    move-object/from16 v4, p1
    invoke-virtual/range { v4 .. v9 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    goto :L1
  :L0
  .line 347
    iget-object v11, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    const/4 v14, 0
    iget-object v15, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    const/4 v12, 0
    const/high16 v13, 17332
    move-object/from16 v10, p1
    invoke-virtual/range { v10 .. v15 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  :L1
  .line 349
    iget-object v4, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    iget v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgress:I
    int-to-float v1, v1
    mul-float/2addr v1, v2
    iget v2, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mMax:I
    int-to-float v2, v2
    div-float v6, v1, v2
    const/4 v7, 0
    iget-object v8, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    const/4 v5, 0
    move-object/from16 v3, p1
    invoke-virtual/range { v3 .. v8 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    return-void
.end method

.method private drawSolidProgress(Landroid/graphics/Canvas;)V
  .registers 18
    move-object/from16 v0, p0
  .line 328
    iget-boolean v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mDrawBackgroundOutsideProgress:Z
    const/high16 v2, 17332
    if-eqz v1, :L0
  .line 329
    iget v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgress:I
    int-to-float v1, v1
    mul-float/2addr v1, v2
    iget v3, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mMax:I
    int-to-float v3, v3
    div-float v6, v1, v3
    sub-float v7, v2, v6
  .line 331
    iget-object v5, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    const/4 v8, 1
    iget-object v9, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    move-object/from16 v4, p1
    invoke-virtual/range { v4 .. v9 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    goto :L1
  :L0
  .line 333
    iget-object v11, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    const/4 v14, 1
    iget-object v15, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    const/4 v12, 0
    const/high16 v13, 17332
    move-object/from16 v10, p1
    invoke-virtual/range { v10 .. v15 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  :L1
  .line 335
    iget-object v4, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    iget v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgress:I
    int-to-float v1, v1
    mul-float/2addr v1, v2
    iget v2, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mMax:I
    int-to-float v2, v2
    div-float v6, v1, v2
    const/4 v7, 1
    iget-object v8, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    const/4 v5, 0
    move-object/from16 v3, p1
    invoke-virtual/range { v3 .. v8 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
    return-void
.end method

.method private initFromAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 6
  .line 130
    sget-object v0, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 132
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_line_count:I
    const/16 v0, 45
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mLineCount:I
  .line 134
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_style:I
    const/4 v0, 0
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mStyle:I
  .line 135
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_shader:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mShader:I
  .line 136
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_stroke_cap:I
    invoke-virtual { p1, p2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p2
    if-eqz p2, :L0
  .line 137
    invoke-static { }, Landroid/graphics/Paint$Cap;->values()[Landroid/graphics/Paint$Cap;
    move-result-object p2
    sget v1, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_stroke_cap:I
    invoke-virtual { p1, v1, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    aget-object p2, p2, v1
    goto :L1
  :L0
    sget-object p2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;
  :L1
    iput-object p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCap:Landroid/graphics/Paint$Cap;
  .line 139
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_line_width:I
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->getContext()Landroid/content/Context;
    move-result-object v1
    const/high16 v2, 16512
    invoke-static { v1, v2 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->dip2px(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { p1, p2, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    int-to-float p2, p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mLineWidth:F
  .line 140
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_text_size:I
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->getContext()Landroid/content/Context;
    move-result-object v1
    const/high16 v2, 16688
    invoke-static { v1, v2 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->dip2px(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { p1, p2, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    int-to-float p2, p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextSize:F
  .line 141
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_stroke_width:I
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->getContext()Landroid/content/Context;
    move-result-object v1
    const/high16 v2, 16256
    invoke-static { v1, v2 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->dip2px(Landroid/content/Context;F)I
    move-result v1
    invoke-virtual { p1, p2, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    int-to-float p2, p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStrokeWidth:F
  .line 143
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_start_color:I
    const-string v1, "#fff2a670"
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { p1, p2, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStartColor:I
  .line 144
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_end_color:I
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { p1, p2, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressEndColor:I
  .line 145
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_text_color:I
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { p1, p2, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextColor:I
  .line 146
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_background_color:I
    const-string v1, "#ffe3e3e5"
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { p1, p2, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundColor:I
  .line 148
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_start_degree:I
    const/16 v1, -90
    invoke-virtual { p1, p2, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mStartDegree:I
  .line 149
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_drawBackgroundOutsideProgress:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
    iput-boolean p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mDrawBackgroundOutsideProgress:Z
  .line 151
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_blur_radius:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p2
    iput p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurRadius:I
  .line 152
    sget p2, Lcom/dinuscxj/progressbar/R$styleable;->CircleProgressBar_progress_blur_style:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
    const/4 v0, 1
    if-eq p2, v0, :L4
    const/4 v0, 2
    if-eq p2, v0, :L3
    const/4 v0, 3
    if-eq p2, v0, :L2
  .line 164
    sget-object p2, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;
    iput-object p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurStyle:Landroid/graphics/BlurMaskFilter$Blur;
    goto :L5
  :L2
  .line 161
    sget-object p2, Landroid/graphics/BlurMaskFilter$Blur;->INNER:Landroid/graphics/BlurMaskFilter$Blur;
    iput-object p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurStyle:Landroid/graphics/BlurMaskFilter$Blur;
    goto :L5
  :L3
  .line 158
    sget-object p2, Landroid/graphics/BlurMaskFilter$Blur;->OUTER:Landroid/graphics/BlurMaskFilter$Blur;
    iput-object p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurStyle:Landroid/graphics/BlurMaskFilter$Blur;
    goto :L5
  :L4
  .line 155
    sget-object p2, Landroid/graphics/BlurMaskFilter$Blur;->SOLID:Landroid/graphics/BlurMaskFilter$Blur;
    iput-object p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurStyle:Landroid/graphics/BlurMaskFilter$Blur;
  :L5
  .line 168
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method private initPaint()V
  .registers 4
  .line 175
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextPaint:Landroid/graphics/Paint;
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V
  .line 176
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextSize:F
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setTextSize(F)V
  .line 178
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mStyle:I
    const/4 v2, 1
    if-ne v1, v2, :L0
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    goto :L1
  :L0
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
  :L1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 179
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStrokeWidth:F
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 180
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStartColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 181
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCap:Landroid/graphics/Paint$Cap;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 182
    invoke-direct { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->updateMaskBlurFilter()V
  .line 184
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mStyle:I
    if-ne v1, v2, :L2
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    goto :L3
  :L2
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
  :L3
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 185
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStrokeWidth:F
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 186
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 187
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCap:Landroid/graphics/Paint$Cap;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
    return-void
.end method

.method private updateMaskBlurFilter()V
  .registers 5
  .line 192
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurStyle:Landroid/graphics/BlurMaskFilter$Blur;
    if-eqz v0, :L0
    iget v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurRadius:I
    if-lez v0, :L0
    const/4 v0, 1
  .line 193
    iget-object v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    invoke-virtual { p0, v0, v1 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->setLayerType(ILandroid/graphics/Paint;)V
  .line 194
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    new-instance v1, Landroid/graphics/BlurMaskFilter;
    iget v2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurRadius:I
    int-to-float v2, v2
    iget-object v3, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurStyle:Landroid/graphics/BlurMaskFilter$Blur;
    invoke-direct { v1, v2, v3 }, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;
    goto :L1
  :L0
  .line 196
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;
  :L1
    return-void
.end method

.method private updateProgressShader()V
  .registers 22
    move-object/from16 v0, p0
  .line 205
    iget v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStartColor:I
    iget v2, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressEndColor:I
    const/4 v3, 0
    if-eq v1, v2, :L6
  .line 207
    iget v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mShader:I
    if-eqz v1, :L4
    const/4 v2, 1
    if-eq v1, v2, :L3
    const/4 v2, 2
    if-eq v1, v2, :L0
    goto/16 :L5
  :L0
  .line 224
    iget v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStrokeWidth:F
    float-to-double v3, v1
    const-wide v5, 4614256656552045848L
    div-double/2addr v3, v5
    const-wide/high16 v5, 16384
    mul-double/2addr v3, v5
    iget v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mRadius:F
    float-to-double v5, v1
    div-double/2addr v3, v5
    double-to-float v1, v3
  .line 225
    iget-object v3, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCap:Landroid/graphics/Paint$Cap;
    sget-object v4, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;
    if-ne v3, v4, :L1
    iget v3, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mStyle:I
    if-ne v3, v2, :L1
    const-wide/16 v3, 0
    goto :L2
  :L1
    float-to-double v3, v1
  .line 226
    invoke-static { v3, v4 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v3
  :L2
    neg-double v3, v3
    double-to-float v1, v3
  .line 228
    new-instance v3, Landroid/graphics/SweepGradient;
    iget v4, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterX:F
    iget v5, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterY:F
    iget v6, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStartColor:I
    iget v7, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressEndColor:I
    filled-new-array { v6, v7 }, [I
    move-result-object v6
    new-array v2, v2, [F
    fill-array-data v2, :L8
    invoke-direct { v3, v4, v5, v6, v2 }, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V
  .line 230
    new-instance v2, Landroid/graphics/Matrix;
    invoke-direct { v2 }, Landroid/graphics/Matrix;-><init>()V
  .line 231
    iget v4, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterX:F
    iget v5, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterY:F
    invoke-virtual { v2, v1, v4, v5 }, Landroid/graphics/Matrix;->setRotate(FFF)V
  .line 232
    invoke-virtual { v3, v2 }, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V
    goto :L5
  :L3
  .line 218
    new-instance v3, Landroid/graphics/RadialGradient;
    iget v7, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterX:F
    iget v8, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterY:F
    iget v9, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mRadius:F
    iget v10, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStartColor:I
    iget v11, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressEndColor:I
    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    move-object v6, v3
    invoke-direct/range { v6 .. v12 }, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V
    goto :L5
  :L4
  .line 209
    new-instance v3, Landroid/graphics/LinearGradient;
    iget-object v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    iget v14, v1, Landroid/graphics/RectF;->left:F
    iget-object v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    iget v15, v1, Landroid/graphics/RectF;->top:F
    iget-object v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->left:F
    iget-object v2, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->bottom:F
    iget v4, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStartColor:I
    iget v5, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressEndColor:I
    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    move-object v13, v3
    move/from16 v16, v1
    move/from16 v17, v2
    move/from16 v18, v4
    move/from16 v19, v5
    invoke-direct/range { v13 .. v20 }, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V
  .line 212
    new-instance v1, Landroid/graphics/Matrix;
    invoke-direct { v1 }, Landroid/graphics/Matrix;-><init>()V
  .line 213
    iget v2, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterX:F
    iget v4, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterY:F
    const/high16 v5, 17076
    invoke-virtual { v1, v5, v2, v4 }, Landroid/graphics/Matrix;->setRotate(FFF)V
  .line 214
    invoke-virtual { v3, v1 }, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V
  :L5
  .line 239
    iget-object v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
    goto :L7
  :L6
  .line 241
    iget-object v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 242
    iget-object v1, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    iget v2, v0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStartColor:I
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setColor(I)V
  :L7
    return-void
  :L8
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method public getMax()I
  .registers 2
  .line 503
    iget v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mMax:I
    return v0
.end method

.method public getProgress()I
  .registers 2
  .line 494
    iget v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgress:I
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 5
  .line 248
    invoke-super { p0, p1 }, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
  .line 250
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 251
    iget v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mStartDegree:I
    int-to-float v0, v0
    iget v1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterX:F
    iget v2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterY:F
    invoke-virtual { p1, v0, v1, v2 }, Landroid/graphics/Canvas;->rotate(FFF)V
  .line 252
    invoke-direct { p0, p1 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->drawProgress(Landroid/graphics/Canvas;)V
  .line 253
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  .line 255
    invoke-direct { p0, p1 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->drawProgressText(Landroid/graphics/Canvas;)V
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 3
  .line 389
    check-cast p1, Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;
  .line 390
    invoke-virtual { p1 }, Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  .line 392
    iget p1, p1, Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;->progress:I
    invoke-virtual { p0, p1 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->setProgress(I)V
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
  .registers 3
  .line 379
    invoke-super { p0 }, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v0
  .line 380
    new-instance v1, Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;
    invoke-direct { v1, v0 }, Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;-><init>(Landroid/os/Parcelable;)V
  .line 382
    iget v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgress:I
    iput v0, v1, Lcom/dinuscxj/progressbar/CircleProgressBar$SavedState;->progress:I
    return-object v1
.end method

.method protected onSizeChanged(IIII)V
  .registers 5
  .line 357
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/View;->onSizeChanged(IIII)V
  .line 358
    iget-object p3, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->getPaddingLeft()I
    move-result p4
    int-to-float p4, p4
    iput p4, p3, Landroid/graphics/RectF;->left:F
  .line 359
    iget-object p3, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->getPaddingTop()I
    move-result p4
    int-to-float p4, p4
    iput p4, p3, Landroid/graphics/RectF;->top:F
  .line 360
    iget-object p3, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->getPaddingRight()I
    move-result p4
    sub-int/2addr p1, p4
    int-to-float p1, p1
    iput p1, p3, Landroid/graphics/RectF;->right:F
  .line 361
    iget-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->getPaddingBottom()I
    move-result p3
    sub-int/2addr p2, p3
    int-to-float p2, p2
    iput p2, p1, Landroid/graphics/RectF;->bottom:F
  .line 363
    iget-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
    invoke-virtual { p1 }, Landroid/graphics/RectF;->centerX()F
    move-result p1
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterX:F
  .line 364
    iget-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
    invoke-virtual { p1 }, Landroid/graphics/RectF;->centerY()F
    move-result p1
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCenterY:F
  .line 366
    iget-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
    invoke-virtual { p1 }, Landroid/graphics/RectF;->width()F
    move-result p1
    iget-object p2, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
    invoke-virtual { p2 }, Landroid/graphics/RectF;->height()F
    move-result p2
    invoke-static { p1, p2 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    const/high16 p2, 16384
    div-float/2addr p1, p2
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mRadius:F
  .line 368
    iget-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    iget-object p3, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
    invoke-virtual { p1, p3 }, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V
  .line 370
    invoke-direct { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->updateProgressShader()V
  .line 372
    iget-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    iget p3, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStrokeWidth:F
    div-float p4, p3, p2
    div-float/2addr p3, p2
    invoke-virtual { p1, p4, p3 }, Landroid/graphics/RectF;->inset(FF)V
    return-void
.end method

.method public setBlurRadius(I)V
  .registers 2
  .line 459
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurRadius:I
  .line 460
    invoke-direct { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->updateMaskBlurFilter()V
  .line 461
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setBlurStyle(Landroid/graphics/BlurMaskFilter$Blur;)V
  .registers 2
  .line 465
    iput-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBlurStyle:Landroid/graphics/BlurMaskFilter$Blur;
  .line 466
    invoke-direct { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->updateMaskBlurFilter()V
  .line 467
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setCap(Landroid/graphics/Paint$Cap;)V
  .registers 3
  .line 477
    iput-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mCap:Landroid/graphics/Paint$Cap;
  .line 478
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 479
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 480
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setDrawBackgroundOutsideProgress(Z)V
  .registers 2
  .line 489
    iput-boolean p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mDrawBackgroundOutsideProgress:Z
  .line 490
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setLineCount(I)V
  .registers 2
  .line 442
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mLineCount:I
  .line 443
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setLineWidth(F)V
  .registers 2
  .line 447
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mLineWidth:F
  .line 448
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setMax(I)V
  .registers 2
  .line 507
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mMax:I
  .line 508
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setProgress(I)V
  .registers 2
  .line 498
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgress:I
  .line 499
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setProgressBackgroundColor(I)V
  .registers 3
  .line 436
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundColor:I
  .line 437
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 438
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setProgressEndColor(I)V
  .registers 2
  .line 425
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressEndColor:I
  .line 426
    invoke-direct { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->updateProgressShader()V
  .line 427
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setProgressFormatter(Lcom/dinuscxj/progressbar/CircleProgressBar$ProgressFormatter;)V
  .registers 2
  .line 397
    iput-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressFormatter:Lcom/dinuscxj/progressbar/CircleProgressBar$ProgressFormatter;
  .line 398
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setProgressStartColor(I)V
  .registers 2
  .line 419
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStartColor:I
  .line 420
    invoke-direct { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->updateProgressShader()V
  .line 421
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setProgressStrokeWidth(F)V
  .registers 5
  .line 402
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStrokeWidth:F
  .line 404
    iget-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mBoundsRectF:Landroid/graphics/RectF;
    invoke-virtual { p1, v0 }, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V
  .line 406
    invoke-direct { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->updateProgressShader()V
  .line 408
    iget-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressRectF:Landroid/graphics/RectF;
    iget v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressStrokeWidth:F
    const/high16 v1, 16384
    div-float v2, v0, v1
    div-float/2addr v0, v1
    invoke-virtual { p1, v2, v0 }, Landroid/graphics/RectF;->inset(FF)V
  .line 410
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setProgressTextColor(I)V
  .registers 2
  .line 431
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextColor:I
  .line 432
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setProgressTextSize(F)V
  .registers 2
  .line 414
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressTextSize:F
  .line 415
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setShader(I)V
  .registers 2
  .line 471
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mShader:I
  .line 472
    invoke-direct { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->updateProgressShader()V
  .line 473
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setStartDegree(I)V
  .registers 2
  .line 484
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mStartDegree:I
  .line 485
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method

.method public setStyle(I)V
  .registers 4
  .line 452
    iput p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mStyle:I
  .line 453
    iget-object v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressPaint:Landroid/graphics/Paint;
    const/4 v1, 1
    if-ne p1, v1, :L0
    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    goto :L1
  :L0
    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
  :L1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 454
    iget-object p1, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mProgressBackgroundPaint:Landroid/graphics/Paint;
    iget v0, p0, Lcom/dinuscxj/progressbar/CircleProgressBar;->mStyle:I
    if-ne v0, v1, :L2
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    goto :L3
  :L2
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
  :L3
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 455
    invoke-virtual { p0 }, Lcom/dinuscxj/progressbar/CircleProgressBar;->invalidate()V
    return-void
.end method
