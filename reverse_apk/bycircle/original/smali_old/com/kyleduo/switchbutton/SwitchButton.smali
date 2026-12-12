.class public Lcom/kyleduo/switchbutton/SwitchButton;
.super Landroid/widget/CompoundButton;
.source "SwitchButton.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;,
    Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
  }
.end annotation

.field private final static CHECKED_PRESSED_STATE:[I

.field public final static DEFAULT_ANIMATION_DURATION:I = 250

.field public final static DEFAULT_THUMB_MARGIN_DP:I = 2

.field public final static DEFAULT_THUMB_RANGE_RATIO:F = 1.8F

.field public final static DEFAULT_THUMB_SIZE_DP:I = 20

.field public final static DEFAULT_TINT_COLOR:I = 3309506

.field private final static UNCHECKED_PRESSED_STATE:[I

.field private mAnimationDuration:J

.field private mBackColor:Landroid/content/res/ColorStateList;

.field private mBackDrawable:Landroid/graphics/drawable/Drawable;

.field private mBackHeight:I

.field private mBackRadius:F

.field private mBackRectF:Landroid/graphics/RectF;

.field private mBackWidth:I

.field private mCatch:Z

.field private mChildOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private mClickTimeout:I

.field private mCurrBackColor:I

.field private mCurrThumbColor:I

.field private mCurrentBackDrawable:Landroid/graphics/drawable/Drawable;

.field private mDrawDebugRect:Z

.field private mFadeBack:Z

.field private mIsBackUseDrawable:Z

.field private mIsThumbUseDrawable:Z

.field private mLastX:F

.field private mNextBackColor:I

.field private mNextBackDrawable:Landroid/graphics/drawable/Drawable;

.field private mOffLayout:Landroid/text/Layout;

.field private mOffTextColor:I

.field private mOnLayout:Landroid/text/Layout;

.field private mOnTextColor:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPresentThumbRectF:Landroid/graphics/RectF;

.field private mProgress:F

.field private mProgressAnimator:Landroid/animation/ValueAnimator;

.field private mReady:Z

.field private mRectPaint:Landroid/graphics/Paint;

.field private mRestoring:Z

.field private mSafeRectF:Landroid/graphics/RectF;

.field private mStartX:F

.field private mStartY:F

.field private mTextAdjust:I

.field private mTextExtra:I

.field private mTextHeight:F

.field private mTextOff:Ljava/lang/CharSequence;

.field private mTextOffRectF:Landroid/graphics/RectF;

.field private mTextOn:Ljava/lang/CharSequence;

.field private mTextOnRectF:Landroid/graphics/RectF;

.field private mTextPaint:Landroid/text/TextPaint;

.field private mTextThumbInset:I

.field private mTextWidth:F

.field private mThumbColor:Landroid/content/res/ColorStateList;

.field private mThumbDrawable:Landroid/graphics/drawable/Drawable;

.field private mThumbHeight:I

.field private mThumbMargin:Landroid/graphics/RectF;

.field private mThumbRadius:F

.field private mThumbRangeRatio:F

.field private mThumbRectF:Landroid/graphics/RectF;

.field private mThumbWidth:I

.field private mTintColor:I

.field private mTouchSlop:I

.field private mUnsetPressedState:Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;

.method static constructor <clinit>()V
  .registers 3
    const v0, 16842912
    const v1, 16842910
    const v2, 16842919
  .line 48
    filled-new-array { v0, v1, v2 }, [I
    move-result-object v0
    sput-object v0, Lcom/kyleduo/switchbutton/SwitchButton;->CHECKED_PRESSED_STATE:[I
    const v0, -16842912
  .line 49
    filled-new-array { v0, v1, v2 }, [I
    move-result-object v0
    sput-object v0, Lcom/kyleduo/switchbutton/SwitchButton;->UNCHECKED_PRESSED_STATE:[I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 111
    invoke-direct { p0, p1 }, Landroid/widget/CompoundButton;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 71
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mDrawDebugRect:Z
  .line 93
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRestoring:Z
  .line 94
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 95
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCatch:Z
    const/4 p1, 0
  .line 112
    invoke-direct { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 106
    invoke-direct { p0, p1, p2 }, Landroid/widget/CompoundButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 0
  .line 71
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mDrawDebugRect:Z
  .line 93
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRestoring:Z
  .line 94
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 95
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCatch:Z
  .line 107
    invoke-direct { p0, p2 }, Lcom/kyleduo/switchbutton/SwitchButton;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 101
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/CompoundButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 0
  .line 71
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mDrawDebugRect:Z
  .line 93
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRestoring:Z
  .line 94
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 95
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCatch:Z
  .line 102
    invoke-direct { p0, p2 }, Lcom/kyleduo/switchbutton/SwitchButton;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$000(Lcom/kyleduo/switchbutton/SwitchButton;F)V
  .registers 2
  .line 41
    invoke-direct { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setProgress(F)V
    return-void
.end method

.method private catchView()V
  .registers 3
  .line 805
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    const/4 v1, 1
    if-eqz v0, :L0
  .line 807
    invoke-interface { v0, v1 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L0
  .line 809
    iput-boolean v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCatch:Z
    return-void
.end method

.method private ceil(D)I
  .registers 3
  .line 486
    invoke-static { p1, p2 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide p1
    double-to-int p1, p1
    return p1
.end method

.method private getColorStateListCompat(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
  .registers 3
  .line 1154
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    return-object p1
.end method

.method private getDrawableCompat(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
  .registers 3
  .line 1137
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    return-object p1
.end method

.method private getProgress()F
  .registers 2
  .line 764
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgress:F
    return v0
.end method

.method private getStatusBasedOnPos()Z
  .registers 3
  .line 760
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v0
    const/high16 v1, 16128
    cmpl-float v0, v0, v1
    if-lez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private static getThemeAccentColorOrDefault(Landroid/content/Context;I)I
  .registers 5
  .line 273
    new-instance v0, Landroid/util/TypedValue;
    invoke-direct { v0 }, Landroid/util/TypedValue;-><init>()V
  .line 274
    invoke-virtual { p0 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object p0
    const/4 v1, 1
    const v2, 16843829
    invoke-virtual { p0, v2, v0, v1 }, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
    move-result p0
    if-eqz p0, :L0
  .line 275
    iget p1, v0, Landroid/util/TypedValue;->data:I
  :L0
    return p1
.end method

.method private init(Landroid/util/AttributeSet;)V
  .registers 30
    move-object/from16 v0, p0
    move-object/from16 v1, p1
  .line 116
    invoke-virtual/range { p0 .. p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result v2
    iput v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTouchSlop:I
  .line 117
    invoke-static { }, Landroid/view/ViewConfiguration;->getPressedStateDuration()I
    move-result v2
    invoke-static { }, Landroid/view/ViewConfiguration;->getTapTimeout()I
    move-result v3
    add-int/2addr v2, v3
    iput v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mClickTimeout:I
  .line 119
    new-instance v2, Landroid/graphics/Paint;
    const/4 v3, 1
    invoke-direct { v2, v3 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mPaint:Landroid/graphics/Paint;
  .line 120
    new-instance v2, Landroid/graphics/Paint;
    invoke-direct { v2, v3 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mRectPaint:Landroid/graphics/Paint;
  .line 121
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v2, v4 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 122
    iget-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mRectPaint:Landroid/graphics/Paint;
    invoke-virtual/range { p0 .. p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v4
    iget v4, v4, Landroid/util/DisplayMetrics;->density:F
    invoke-virtual { v2, v4 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 124
    invoke-virtual/range { p0 .. p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaint()Landroid/text/TextPaint;
    move-result-object v2
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextPaint:Landroid/text/TextPaint;
  .line 126
    new-instance v2, Landroid/graphics/RectF;
    invoke-direct { v2 }, Landroid/graphics/RectF;-><init>()V
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRectF:Landroid/graphics/RectF;
  .line 127
    new-instance v2, Landroid/graphics/RectF;
    invoke-direct { v2 }, Landroid/graphics/RectF;-><init>()V
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
  .line 128
    new-instance v2, Landroid/graphics/RectF;
    invoke-direct { v2 }, Landroid/graphics/RectF;-><init>()V
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mSafeRectF:Landroid/graphics/RectF;
  .line 129
    new-instance v2, Landroid/graphics/RectF;
    invoke-direct { v2 }, Landroid/graphics/RectF;-><init>()V
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
  .line 130
    new-instance v2, Landroid/graphics/RectF;
    invoke-direct { v2 }, Landroid/graphics/RectF;-><init>()V
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOnRectF:Landroid/graphics/RectF;
  .line 131
    new-instance v2, Landroid/graphics/RectF;
    invoke-direct { v2 }, Landroid/graphics/RectF;-><init>()V
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOffRectF:Landroid/graphics/RectF;
    const/4 v2, 2
  .line 133
    new-array v2, v2, [F
    fill-array-data v2, :L18
    invoke-static { v2 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v2
    const-wide/16 v4, 250
    invoke-virtual { v2, v4, v5 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    move-result-object v2
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
  .line 134
    new-instance v4, Landroid/view/animation/AccelerateDecelerateInterpolator;
    invoke-direct { v4 }, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V
    invoke-virtual { v2, v4 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 135
    iget-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
    new-instance v4, Lcom/kyleduo/switchbutton/SwitchButton$1;
    invoke-direct { v4, v0 }, Lcom/kyleduo/switchbutton/SwitchButton$1;-><init>(Lcom/kyleduo/switchbutton/SwitchButton;)V
    invoke-virtual { v2, v4 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 142
    new-instance v2, Landroid/graphics/RectF;
    invoke-direct { v2 }, Landroid/graphics/RectF;-><init>()V
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mPresentThumbRectF:Landroid/graphics/RectF;
  .line 144
    invoke-virtual/range { p0 .. p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getResources()Landroid/content/res/Resources;
    move-result-object v2
  .line 145
    invoke-virtual { v2 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v2
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F
    const/high16 v4, 16384
    mul-float/2addr v2, v4
    if-nez v1, :L0
    const/4 v5, 0
    goto :L1
  :L0
  .line 170
    invoke-virtual/range { p0 .. p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getContext()Landroid/content/Context;
    move-result-object v5
    sget-object v6, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton:[I
    invoke-virtual { v5, v1, v6 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v5
  :L1
    const/4 v6, 0
    const/high16 v7, -16512
    const v8, 1072064102
    if-eqz v5, :L2
  .line 172
    sget v11, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbDrawable:I
    invoke-virtual { v5, v11 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v11
  .line 173
    sget v12, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbColor:I
    invoke-virtual { v5, v12 }, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v12
  .line 174
    sget v13, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbMargin:I
    invoke-virtual { v5, v13, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v2
  .line 175
    sget v13, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbMarginLeft:I
    invoke-virtual { v5, v13, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v13
  .line 176
    sget v14, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbMarginRight:I
    invoke-virtual { v5, v14, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v14
  .line 177
    sget v15, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbMarginTop:I
    invoke-virtual { v5, v15, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v15
  .line 178
    sget v4, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbMarginBottom:I
    invoke-virtual { v5, v4, v2 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v2
  .line 179
    sget v4, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbWidth:I
    invoke-virtual { v5, v4, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v4
  .line 180
    sget v10, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbHeight:I
    invoke-virtual { v5, v10, v6 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v10
  .line 181
    sget v6, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbRadius:I
    invoke-virtual { v5, v6, v7 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v6
  .line 182
    sget v3, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswBackRadius:I
    invoke-virtual { v5, v3, v7 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v7
  .line 183
    sget v3, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswBackDrawable:I
    invoke-virtual { v5, v3 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v3
  .line 184
    sget v9, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswBackColor:I
    invoke-virtual { v5, v9 }, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v9
    move/from16 v18, v2
  .line 185
    sget v2, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswThumbRangeRatio:I
    invoke-virtual { v5, v2, v8 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result v8
  .line 186
    sget v2, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswAnimationDuration:I
    move-object/from16 v19, v3
    const/16 v3, 250
    invoke-virtual { v5, v2, v3 }, Landroid/content/res/TypedArray;->getInteger(II)I
    move-result v2
  .line 187
    sget v3, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswFadeBack:I
    move/from16 v17, v2
    const/4 v2, 1
    invoke-virtual { v5, v3, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v3
  .line 188
    sget v2, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswTintColor:I
    move/from16 v20, v3
    const/4 v3, 0
    invoke-virtual { v5, v2, v3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v2
  .line 189
    sget v3, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswTextOn:I
    invoke-virtual { v5, v3 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v3
    move/from16 v21, v2
  .line 190
    sget v2, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswTextOff:I
    invoke-virtual { v5, v2 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v2
    move-object/from16 v22, v2
  .line 191
    sget v2, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswTextThumbInset:I
    move-object/from16 v23, v3
    const/4 v3, 0
    invoke-virtual { v5, v2, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v2
    move/from16 v24, v2
  .line 192
    sget v2, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswTextExtra:I
    invoke-virtual { v5, v2, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v2
    move/from16 v25, v2
  .line 193
    sget v2, Lcom/kyleduo/switchbutton/R$styleable;->SwitchButton_kswTextAdjust:I
    invoke-virtual { v5, v2, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v2
  .line 194
    invoke-virtual { v5 }, Landroid/content/res/TypedArray;->recycle()V
    move/from16 v26, v14
    move/from16 v27, v15
    move/from16 v3, v18
    move-object/from16 v5, v23
    move-object v15, v9
    move v14, v13
    move/from16 v18, v17
    move/from16 v17, v20
    move/from16 v9, v21
    move/from16 v20, v6
    move/from16 v21, v8
    move-object v13, v11
    move/from16 v6, v24
    move v8, v2
    move v11, v4
    move v4, v10
    move-object/from16 v10, v19
    move-object/from16 v2, v22
    move/from16 v19, v7
    move/from16 v7, v25
    goto :L3
  :L2
    const/16 v3, 250
    move/from16 v18, v3
    move/from16 v19, v7
    move/from16 v20, v19
    move/from16 v21, v8
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const/4 v5, 0
    const/4 v6, 0
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    const/4 v10, 0
    const/4 v11, 0
    const/4 v12, 0
    const/4 v13, 0
    const/4 v14, 0
    const/4 v15, 0
    const/16 v17, 1
    const/16 v26, 0
    const/16 v27, 0
  :L3
    move/from16 v16, v3
    if-nez v1, :L4
    move/from16 v22, v14
    move-object/from16 v23, v15
    const/4 v1, 0
    goto :L5
  :L4
  .line 198
    invoke-virtual/range { p0 .. p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getContext()Landroid/content/Context;
    move-result-object v3
    move/from16 v22, v14
    const v14, 16842970
    move-object/from16 v23, v15
    const v15, 16842981
    filled-new-array { v14, v15 }, [I
    move-result-object v14
    invoke-virtual { v3, v1, v14 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v1
  :L5
    if-eqz v1, :L6
    const/4 v3, 1
    const/4 v14, 0
  .line 200
    invoke-virtual { v1, v14, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v15
  .line 203
    invoke-virtual { v1, v3, v15 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v14
  .line 204
    invoke-virtual { v0, v15 }, Lcom/kyleduo/switchbutton/SwitchButton;->setFocusable(Z)V
  .line 205
    invoke-virtual { v0, v14 }, Lcom/kyleduo/switchbutton/SwitchButton;->setClickable(Z)V
  .line 206
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->recycle()V
    goto :L7
  :L6
    const/4 v3, 1
  .line 208
    invoke-virtual { v0, v3 }, Lcom/kyleduo/switchbutton/SwitchButton;->setFocusable(Z)V
  .line 209
    invoke-virtual { v0, v3 }, Lcom/kyleduo/switchbutton/SwitchButton;->setClickable(Z)V
  :L7
  .line 213
    iput-object v5, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOn:Ljava/lang/CharSequence;
  .line 214
    iput-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOff:Ljava/lang/CharSequence;
  .line 215
    iput v6, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextThumbInset:I
  .line 216
    iput v7, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextExtra:I
  .line 217
    iput v8, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextAdjust:I
  .line 220
    iput-object v13, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;
  .line 221
    iput-object v12, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbColor:Landroid/content/res/ColorStateList;
    if-eqz v13, :L8
    move v2, v3
    goto :L9
  :L8
    const/4 v2, 0
  :L9
  .line 222
    iput-boolean v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsThumbUseDrawable:Z
  .line 223
    iput v9, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTintColor:I
    if-nez v9, :L10
  .line 225
    invoke-virtual/range { p0 .. p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getContext()Landroid/content/Context;
    move-result-object v1
    const v2, 3309506
    invoke-static { v1, v2 }, Lcom/kyleduo/switchbutton/SwitchButton;->getThemeAccentColorOrDefault(Landroid/content/Context;I)I
    move-result v1
    iput v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTintColor:I
  :L10
  .line 227
    iget-boolean v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsThumbUseDrawable:Z
    if-nez v1, :L11
    iget-object v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbColor:Landroid/content/res/ColorStateList;
    if-nez v1, :L11
  .line 228
    iget v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTintColor:I
    invoke-static { v1 }, Lcom/kyleduo/switchbutton/ColorUtils;->generateThumbColorWithTintColor(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    iput-object v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbColor:Landroid/content/res/ColorStateList;
  .line 229
    invoke-virtual { v1 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v1
    iput v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrThumbColor:I
  :L11
    float-to-double v1, v11
  .line 233
    invoke-direct { v0, v1, v2 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v1
    iput v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    float-to-double v1, v4
  .line 234
    invoke-direct { v0, v1, v2 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v1
    iput v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
  .line 237
    iput-object v10, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackDrawable:Landroid/graphics/drawable/Drawable;
    move-object/from16 v9, v23
  .line 238
    iput-object v9, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackColor:Landroid/content/res/ColorStateList;
    if-eqz v10, :L12
    goto :L13
  :L12
    const/4 v3, 0
  :L13
  .line 239
    iput-boolean v3, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsBackUseDrawable:Z
    if-nez v3, :L14
    if-nez v9, :L14
  .line 241
    iget v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mTintColor:I
    invoke-static { v1 }, Lcom/kyleduo/switchbutton/ColorUtils;->generateBackColorWithTintColor(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    iput-object v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackColor:Landroid/content/res/ColorStateList;
  .line 242
    invoke-virtual { v1 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v1
    iput v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrBackColor:I
  .line 243
    iget-object v2, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackColor:Landroid/content/res/ColorStateList;
    sget-object v3, Lcom/kyleduo/switchbutton/SwitchButton;->CHECKED_PRESSED_STATE:[I
    invoke-virtual { v2, v3, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v1
    iput v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mNextBackColor:I
  :L14
  .line 247
    iget-object v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    move/from16 v2, v16
    move/from16 v13, v22
    move/from16 v14, v26
    move/from16 v15, v27
    invoke-virtual { v1, v13, v15, v14, v2 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 250
    iget-object v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v1
    const/4 v2, 0
    cmpl-float v1, v1, v2
    const/high16 v2, 16256
    move/from16 v8, v21
    if-ltz v1, :L15
    invoke-static { v8, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v14
    goto :L16
  :L15
    move v14, v8
  :L16
    iput v14, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRangeRatio:F
    move/from16 v6, v20
  .line 252
    iput v6, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRadius:F
    move/from16 v7, v19
  .line 253
    iput v7, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRadius:F
    move/from16 v3, v18
    int-to-long v3, v3
  .line 254
    iput-wide v3, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mAnimationDuration:J
    move/from16 v1, v17
  .line 255
    iput-boolean v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mFadeBack:Z
  .line 257
    iget-object v1, v0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v1, v3, v4 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 260
    invoke-virtual/range { p0 .. p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isChecked()Z
    move-result v1
    if-eqz v1, :L17
  .line 261
    invoke-direct { v0, v2 }, Lcom/kyleduo/switchbutton/SwitchButton;->setProgress(F)V
  :L17
    return-void
  :L18
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
  .end array-data
.end method

.method private makeLayout(Ljava/lang/CharSequence;)Landroid/text/Layout;
  .registers 11
  .line 279
    new-instance v8, Landroid/text/StaticLayout;
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextPaint:Landroid/text/TextPaint;
    invoke-static { p1, v2 }, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;Landroid/text/TextPaint;)F
    move-result v0
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v3, v0
    sget-object v4, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;
    const/4 v6, 0
    const/4 v7, 0
    const/high16 v5, 16256
    move-object v0, v8
    move-object v1, p1
    invoke-direct/range { v0 .. v7 }, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V
    return-object v8
.end method

.method private measureHeight(I)I
  .registers 7
  .line 417
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 418
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result p1
  .line 421
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    if-nez v1, :L0
    iget-boolean v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsThumbUseDrawable:Z
    if-eqz v1, :L0
  .line 422
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    iput v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
  :L0
    const/high16 v1, 16384
    const/4 v2, 0
    if-ne p1, v1, :L4
  .line 427
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    const/4 v1, 0
    if-eqz p1, :L1
    int-to-float p1, p1
  .line 431
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->top:F
    add-float/2addr p1, v3
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->bottom:F
    add-float/2addr p1, v3
    float-to-double v3, p1
    invoke-direct { p0, v3, v4 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
    int-to-float p1, p1
  .line 432
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextHeight:F
    invoke-static { p1, v3 }, Ljava/lang/Math;->max(FF)F
    move-result p1
    float-to-double v3, p1
    invoke-direct { p0, v3, v4 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
  .line 433
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingTop()I
    move-result v3
    add-int/2addr p1, v3
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingBottom()I
    move-result v3
    add-int/2addr p1, v3
    int-to-float p1, p1
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->top:F
    invoke-static { v1, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    sub-float/2addr p1, v3
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->bottom:F
    invoke-static { v1, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    sub-float/2addr p1, v3
    int-to-float v3, v0
    cmpl-float p1, p1, v3
    if-lez p1, :L1
  .line 435
    iput v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
  :L1
  .line 439
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    if-nez p1, :L3
  .line 440
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingTop()I
    move-result p1
    sub-int p1, v0, p1
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingBottom()I
    move-result v3
    sub-int/2addr p1, v3
    int-to-float p1, p1
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->top:F
    invoke-static { v1, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    add-float/2addr p1, v3
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->bottom:F
    invoke-static { v1, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    add-float/2addr p1, v1
    float-to-double v3, p1
    invoke-direct { p0, v3, v4 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
    if-gez p1, :L2
  .line 442
    iput v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
  .line 443
    iput v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    return v0
  :L2
    int-to-float p1, p1
  .line 446
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->top:F
    sub-float/2addr p1, v1
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr p1, v1
    float-to-double v3, p1
    invoke-direct { p0, v3, v4 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
  :L3
  .line 448
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    if-gez p1, :L8
  .line 449
    iput v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
  .line 450
    iput v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    return v0
  :L4
  .line 454
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    if-nez p1, :L5
  .line 455
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F
    const/high16 v1, 16800
    mul-float/2addr p1, v1
    float-to-double v3, p1
    invoke-direct { p0, v3, v4 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
  :L5
  .line 457
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    int-to-float p1, p1
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->top:F
    add-float/2addr p1, v1
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->bottom:F
    add-float/2addr p1, v1
    float-to-double v3, p1
    invoke-direct { p0, v3, v4 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
    if-gez p1, :L6
  .line 459
    iput v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
  .line 460
    iput v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    return v0
  :L6
  .line 463
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextHeight:F
    int-to-float p1, p1
    sub-float/2addr v0, p1
    float-to-double v0, v0
    invoke-direct { p0, v0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
    if-lez p1, :L7
  .line 465
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
    add-int/2addr v0, p1
    iput v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
  .line 466
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    add-int/2addr v0, p1
    iput v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
  :L7
  .line 468
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(II)I
    move-result p1
  .line 470
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingTop()I
    move-result v0
    add-int/2addr v0, p1
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingBottom()I
    move-result v1
    add-int/2addr v0, v1
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(II)I
    move-result p1
  .line 471
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getSuggestedMinimumHeight()I
    move-result v0
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L8
    return v0
.end method

.method private measureWidth(I)I
  .registers 11
  .line 326
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 327
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result p1
  .line 330
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    if-nez v1, :L0
    iget-boolean v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsThumbUseDrawable:Z
    if-eqz v1, :L0
  .line 331
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    iput v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  :L0
  .line 335
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextWidth:F
    float-to-double v1, v1
    invoke-direct { p0, v1, v2 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v1
  .line 340
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRangeRatio:F
    const/4 v3, 0
    cmpl-float v2, v2, v3
    const v4, 1072064102
    if-nez v2, :L1
  .line 341
    iput v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRangeRatio:F
  :L1
    const/high16 v2, 16384
    const/4 v5, 0
    if-ne p1, v2, :L7
  .line 345
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingLeft()I
    move-result p1
    sub-int p1, v0, p1
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingRight()I
    move-result v2
    sub-int/2addr p1, v2
  .line 347
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    if-eqz v2, :L3
    int-to-float v2, v2
  .line 348
    iget v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRangeRatio:F
    mul-float/2addr v2, v4
    float-to-double v6, v2
    invoke-direct { p0, v6, v7 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v2
  .line 349
    iget v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextExtra:I
    add-int/2addr v4, v1
    iget v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    sub-int v6, v2, v6
    iget-object v7, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v7, v7, Landroid/graphics/RectF;->left:F
    iget-object v8, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v8, v8, Landroid/graphics/RectF;->right:F
    invoke-static { v7, v8 }, Ljava/lang/Math;->max(FF)F
    move-result v7
    float-to-double v7, v7
    invoke-direct { p0, v7, v8 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v7
    add-int/2addr v6, v7
    sub-int/2addr v4, v6
    int-to-float v2, v2
  .line 350
    iget-object v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->left:F
    add-float/2addr v6, v2
    iget-object v7, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v7, v7, Landroid/graphics/RectF;->right:F
    add-float/2addr v6, v7
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v7
    int-to-float v7, v7
    add-float/2addr v6, v7
    float-to-double v6, v6
    invoke-direct { p0, v6, v7 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v6
    iput v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    if-gez v6, :L2
  .line 352
    iput v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  :L2
  .line 354
    iget-object v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->left:F
    invoke-static { v6, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v6
    add-float/2addr v2, v6
    iget-object v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->right:F
    invoke-static { v6, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v6
    add-float/2addr v2, v6
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    int-to-float v4, v4
    add-float/2addr v2, v4
    int-to-float p1, p1
    cmpl-float p1, v2, p1
    if-lez p1, :L3
  .line 355
    iput v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  :L3
  .line 359
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    if-nez p1, :L11
  .line 360
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingLeft()I
    move-result p1
    sub-int p1, v0, p1
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingRight()I
    move-result v2
    sub-int/2addr p1, v2
    int-to-float p1, p1
  .line 361
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    sub-float/2addr p1, v2
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->right:F
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    sub-float/2addr p1, v2
    float-to-double v2, p1
    invoke-direct { p0, v2, v3 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
    if-gez p1, :L4
  .line 363
    iput v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  .line 364
    iput v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    return v0
  :L4
    int-to-float v2, p1
  .line 367
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRangeRatio:F
    div-float v3, v2, v3
    float-to-double v3, v3
    invoke-direct { p0, v3, v4 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v3
    iput v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  .line 368
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->left:F
    add-float/2addr v2, v3
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->right:F
    add-float/2addr v2, v3
    float-to-double v2, v2
    invoke-direct { p0, v2, v3 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v2
    iput v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    if-gez v2, :L5
  .line 370
    iput v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  .line 371
    iput v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    return v0
  :L5
  .line 374
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextExtra:I
    add-int/2addr v1, v2
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    sub-int/2addr p1, v2
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->right:F
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    float-to-double v2, v2
    invoke-direct { p0, v2, v3 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v2
    add-int/2addr p1, v2
    sub-int/2addr v1, p1
    if-lez v1, :L6
  .line 377
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    sub-int/2addr p1, v1
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  :L6
  .line 379
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    if-gez p1, :L11
  .line 380
    iput v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  .line 381
    iput v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    return v0
  :L7
  .line 391
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    if-nez p1, :L8
  .line 395
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F
    const/high16 v2, 16800
    mul-float/2addr p1, v2
    float-to-double v6, p1
    invoke-direct { p0, v6, v7 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  :L8
  .line 397
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRangeRatio:F
    cmpl-float p1, p1, v3
    if-nez p1, :L9
  .line 398
    iput v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRangeRatio:F
  :L9
  .line 401
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    int-to-float p1, p1
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRangeRatio:F
    mul-float/2addr p1, v2
    float-to-double v6, p1
    invoke-direct { p0, v6, v7 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
  .line 402
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextExtra:I
    add-int/2addr v1, v2
    int-to-float v1, v1
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    sub-int v2, p1, v2
    int-to-float v2, v2
    iget-object v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->left:F
    iget-object v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->right:F
    invoke-static { v4, v6 }, Ljava/lang/Math;->max(FF)F
    move-result v4
    add-float/2addr v2, v4
    iget v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextThumbInset:I
    int-to-float v4, v4
    add-float/2addr v2, v4
    sub-float/2addr v1, v2
    float-to-double v1, v1
    invoke-direct { p0, v1, v2 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v1
    int-to-float p1, p1
  .line 403
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
    add-float/2addr v2, p1
    iget-object v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->right:F
    add-float/2addr v2, v4
    invoke-static { v5, v1 }, Ljava/lang/Math;->max(II)I
    move-result v4
    int-to-float v4, v4
    add-float/2addr v2, v4
    float-to-double v6, v2
    invoke-direct { p0, v6, v7 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v2
    iput v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    if-gez v2, :L10
  .line 405
    iput v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  .line 406
    iput v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    return v0
  :L10
  .line 409
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->left:F
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    add-float/2addr p1, v0
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->right:F
    invoke-static { v3, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    add-float/2addr p1, v0
    invoke-static { v5, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
    int-to-float v0, v0
    add-float/2addr p1, v0
    float-to-double v0, p1
    invoke-direct { p0, v0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result p1
  .line 411
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingLeft()I
    move-result v0
    add-int/2addr v0, p1
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingRight()I
    move-result v1
    add-int/2addr v0, v1
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L11
    return v0
.end method

.method private setDrawableState(Landroid/graphics/drawable/Drawable;)V
  .registers 3
    if-eqz p1, :L0
  .line 886
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getDrawableState()[I
    move-result-object v0
  .line 887
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setState([I)Z
  .line 888
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
  :L0
    return-void
.end method

.method private setProgress(F)V
  .registers 4
    const/high16 v0, 16256
    cmpl-float v1, p1, v0
    if-lez v1, :L1
  :L0
    move p1, v0
    goto :L2
  :L1
    const/4 v0, 0
    cmpg-float v1, p1, v0
    if-gez v1, :L2
    goto :L0
  :L2
  .line 774
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgress:F
  .line 775
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method private setup()V
  .registers 10
  .line 493
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    if-eqz v0, :L10
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    if-eqz v1, :L10
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    if-eqz v2, :L10
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
    if-nez v2, :L0
    goto/16 :L10
  :L0
  .line 497
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRadius:F
    const/high16 v3, -16512
    cmpl-float v2, v2, v3
    const/high16 v4, 16384
    if-nez v2, :L1
  .line 498
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    int-to-float v0, v0
    div-float/2addr v0, v4
    iput v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRadius:F
  :L1
  .line 500
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRadius:F
    cmpl-float v0, v0, v3
    if-nez v0, :L2
  .line 501
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    int-to-float v0, v0
    div-float/2addr v0, v4
    iput v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRadius:F
  :L2
  .line 504
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getMeasuredWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingLeft()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
  .line 505
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getMeasuredHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingTop()I
    move-result v2
    sub-int/2addr v1, v2
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingBottom()I
    move-result v2
    sub-int/2addr v1, v2
  .line 508
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    int-to-float v2, v2
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->left:F
    const/4 v5, 0
    invoke-static { v5, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    sub-float/2addr v2, v3
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->right:F
    invoke-static { v5, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    sub-float/2addr v2, v3
    float-to-double v2, v2
    invoke-direct { p0, v2, v3 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v2
  .line 509
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
    int-to-float v3, v3
    iget-object v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->top:F
    invoke-static { v5, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v6
    sub-float/2addr v3, v6
    iget-object v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v6, v6, Landroid/graphics/RectF;->bottom:F
    invoke-static { v5, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v6
    sub-float/2addr v3, v6
    float-to-double v6, v3
    invoke-direct { p0, v6, v7 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v3
    const/4 v6, 1
    if-gt v1, v3, :L3
  .line 513
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingTop()I
    move-result v1
    int-to-float v1, v1
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->top:F
    invoke-static { v5, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    add-float/2addr v1, v3
    goto :L4
  :L3
  .line 516
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingTop()I
    move-result v7
    int-to-float v7, v7
    iget-object v8, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v8, v8, Landroid/graphics/RectF;->top:F
    invoke-static { v5, v8 }, Ljava/lang/Math;->max(FF)F
    move-result v8
    add-float/2addr v7, v8
    sub-int/2addr v1, v3
    add-int/2addr v1, v6
    int-to-float v1, v1
    div-float/2addr v1, v4
    add-float/2addr v1, v7
  :L4
  .line 520
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    if-gt v0, v3, :L5
  .line 521
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingLeft()I
    move-result v0
    int-to-float v0, v0
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
    invoke-static { v5, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    add-float/2addr v0, v2
    goto :L6
  :L5
  .line 523
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getPaddingLeft()I
    move-result v3
    int-to-float v3, v3
    iget-object v7, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v7, v7, Landroid/graphics/RectF;->left:F
    invoke-static { v5, v7 }, Ljava/lang/Math;->max(FF)F
    move-result v7
    add-float/2addr v3, v7
    sub-int/2addr v0, v2
    add-int/2addr v0, v6
    int-to-float v0, v0
    div-float/2addr v0, v4
    add-float/2addr v0, v3
  :L6
  .line 526
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRectF:Landroid/graphics/RectF;
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    int-to-float v3, v3
    add-float/2addr v3, v0
    iget v7, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    int-to-float v7, v7
    add-float/2addr v7, v1
    invoke-virtual { v2, v0, v1, v3, v7 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 528
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRectF:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->left:F
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->left:F
    sub-float/2addr v0, v1
  .line 529
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRectF:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->top:F
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->top:F
    sub-float/2addr v2, v3
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackWidth:I
    int-to-float v3, v3
    add-float/2addr v3, v0
    iget-object v7, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRectF:Landroid/graphics/RectF;
    iget v7, v7, Landroid/graphics/RectF;->top:F
    iget-object v8, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v8, v8, Landroid/graphics/RectF;->top:F
    sub-float/2addr v7, v8
    iget v8, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackHeight:I
    int-to-float v8, v8
    add-float/2addr v7, v8
    invoke-virtual { v1, v0, v2, v3, v7 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 534
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mSafeRectF:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRectF:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->left:F
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->right:F
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->right:F
    sub-float/2addr v2, v3
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRectF:Landroid/graphics/RectF;
    invoke-virtual { v3 }, Landroid/graphics/RectF;->width()F
    move-result v3
    sub-float/2addr v2, v3
    invoke-virtual { v0, v1, v5, v2, v5 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 536
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->width()F
    move-result v0
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->height()F
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    div-float/2addr v0, v4
  .line 537
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRadius:F
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRadius:F
  .line 539
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L7
  .line 540
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->left:F
    float-to-int v1, v1
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->top:F
    float-to-int v2, v2
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->right:F
    float-to-double v7, v3
    invoke-direct { p0, v7, v8 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v3
    iget-object v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->bottom:F
    float-to-double v7, v5
    invoke-direct { p0, v7, v8 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v5
    invoke-virtual { v0, v1, v2, v3, v5 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L7
  .line 543
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
    if-eqz v0, :L8
  .line 544
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->left:F
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v1
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextThumbInset:I
    int-to-float v2, v2
    add-float/2addr v1, v2
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    int-to-float v2, v2
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->right:F
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
    invoke-virtual { v2 }, Landroid/text/Layout;->getWidth()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    div-float/2addr v1, v4
    add-float/2addr v0, v1
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextAdjust:I
    int-to-float v1, v1
    sub-float/2addr v0, v1
  .line 545
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->top:F
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->height()F
    move-result v2
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
    invoke-virtual { v3 }, Landroid/text/Layout;->getHeight()I
    move-result v3
    int-to-float v3, v3
    sub-float/2addr v2, v3
    div-float/2addr v2, v4
    add-float/2addr v1, v2
  .line 546
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOnRectF:Landroid/graphics/RectF;
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
    invoke-virtual { v3 }, Landroid/text/Layout;->getWidth()I
    move-result v3
    int-to-float v3, v3
    add-float/2addr v3, v0
    iget-object v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
    invoke-virtual { v5 }, Landroid/text/Layout;->getHeight()I
    move-result v5
    int-to-float v5, v5
    add-float/2addr v5, v1
    invoke-virtual { v2, v0, v1, v3, v5 }, Landroid/graphics/RectF;->set(FFFF)V
  :L8
  .line 549
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
    if-eqz v0, :L9
  .line 550
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->right:F
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v1
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextThumbInset:I
    int-to-float v2, v2
    add-float/2addr v1, v2
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    int-to-float v2, v2
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
    sub-float/2addr v1, v2
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
    invoke-virtual { v2 }, Landroid/text/Layout;->getWidth()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    div-float/2addr v1, v4
    sub-float/2addr v0, v1
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
    invoke-virtual { v1 }, Landroid/text/Layout;->getWidth()I
    move-result v1
    int-to-float v1, v1
    sub-float/2addr v0, v1
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextAdjust:I
    int-to-float v1, v1
    add-float/2addr v0, v1
  .line 551
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->top:F
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->height()F
    move-result v2
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
    invoke-virtual { v3 }, Landroid/text/Layout;->getHeight()I
    move-result v3
    int-to-float v3, v3
    sub-float/2addr v2, v3
    div-float/2addr v2, v4
    add-float/2addr v1, v2
  .line 552
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOffRectF:Landroid/graphics/RectF;
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
    invoke-virtual { v3 }, Landroid/text/Layout;->getWidth()I
    move-result v3
    int-to-float v3, v3
    add-float/2addr v3, v0
    iget-object v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
    invoke-virtual { v4 }, Landroid/text/Layout;->getHeight()I
    move-result v4
    int-to-float v4, v4
    add-float/2addr v4, v1
    invoke-virtual { v2, v0, v1, v3, v4 }, Landroid/graphics/RectF;->set(FFFF)V
  :L9
  .line 555
    iput-boolean v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  :L10
    return-void
.end method

.method protected animateToState(Z)V
  .registers 6
  .line 789
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L0
    return-void
  :L0
  .line 792
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L1
  .line 793
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L1
  .line 795
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
    iget-wide v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mAnimationDuration:J
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    const/4 v0, 1
    const/4 v1, 0
    const/4 v2, 2
    if-eqz p1, :L2
  .line 797
    iget-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgress:F
    new-array v2, v2, [F
    aput v3, v2, v1
    const/high16 v1, 16256
    aput v1, v2, v0
    invoke-virtual { p1, v2 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
    goto :L3
  :L2
  .line 799
    iget-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgress:F
    new-array v2, v2, [F
    aput v3, v2, v1
    const/4 v1, 0
    aput v1, v2, v0
    invoke-virtual { p1, v2 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
  :L3
  .line 801
    iget-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method protected drawableStateChanged()V
  .registers 5
  .line 657
    invoke-super { p0 }, Landroid/widget/CompoundButton;->drawableStateChanged()V
  .line 659
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsThumbUseDrawable:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbColor:Landroid/content/res/ColorStateList;
    if-eqz v0, :L0
  .line 660
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getDrawableState()[I
    move-result-object v1
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrThumbColor:I
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v0
    iput v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrThumbColor:I
    goto :L1
  :L0
  .line 662
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;
    invoke-direct { p0, v0 }, Lcom/kyleduo/switchbutton/SwitchButton;->setDrawableState(Landroid/graphics/drawable/Drawable;)V
  :L1
  .line 665
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isChecked()Z
    move-result v0
    if-eqz v0, :L2
    sget-object v0, Lcom/kyleduo/switchbutton/SwitchButton;->UNCHECKED_PRESSED_STATE:[I
    goto :L3
  :L2
    sget-object v0, Lcom/kyleduo/switchbutton/SwitchButton;->CHECKED_PRESSED_STATE:[I
  :L3
  .line 666
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v1
    if-eqz v1, :L4
  .line 668
    invoke-virtual { v1 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v2
  .line 669
    sget-object v3, Lcom/kyleduo/switchbutton/SwitchButton;->CHECKED_PRESSED_STATE:[I
    invoke-virtual { v1, v3, v2 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v3
    iput v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnTextColor:I
  .line 670
    sget-object v3, Lcom/kyleduo/switchbutton/SwitchButton;->UNCHECKED_PRESSED_STATE:[I
    invoke-virtual { v1, v3, v2 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v1
    iput v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffTextColor:I
  :L4
  .line 672
    iget-boolean v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsBackUseDrawable:Z
    if-nez v1, :L5
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackColor:Landroid/content/res/ColorStateList;
    if-eqz v1, :L5
  .line 673
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getDrawableState()[I
    move-result-object v2
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrBackColor:I
    invoke-virtual { v1, v2, v3 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v1
    iput v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrBackColor:I
  .line 674
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v2, v0, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v0
    iput v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mNextBackColor:I
    goto :L8
  :L5
  .line 676
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackDrawable:Landroid/graphics/drawable/Drawable;
    instance-of v2, v1, Landroid/graphics/drawable/StateListDrawable;
    if-eqz v2, :L6
    iget-boolean v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mFadeBack:Z
    if-eqz v2, :L6
  .line 677
    invoke-virtual { v1, v0 }, Landroid/graphics/drawable/Drawable;->setState([I)Z
  .line 678
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mNextBackDrawable:Landroid/graphics/drawable/Drawable;
    goto :L7
  :L6
    const/4 v0, 0
  .line 680
    iput-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mNextBackDrawable:Landroid/graphics/drawable/Drawable;
  :L7
  .line 682
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackDrawable:Landroid/graphics/drawable/Drawable;
    invoke-direct { p0, v0 }, Lcom/kyleduo/switchbutton/SwitchButton;->setDrawableState(Landroid/graphics/drawable/Drawable;)V
  .line 683
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L8
  .line 684
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrentBackDrawable:Landroid/graphics/drawable/Drawable;
  :L8
    return-void
.end method

.method public getAnimationDuration()J
  .registers 3
  .line 902
    iget-wide v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mAnimationDuration:J
    return-wide v0
.end method

.method public getBackColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 944
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getBackDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 927
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getBackRadius()F
  .registers 2
  .line 1035
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRadius:F
    return v0
.end method

.method public getBackSizeF()Landroid/graphics/PointF;
  .registers 4
  .line 1031
    new-instance v0, Landroid/graphics/PointF;
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v1
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->height()F
    move-result v2
    invoke-direct { v0, v1, v2 }, Landroid/graphics/PointF;-><init>(FF)V
    return-object v0
.end method

.method public getTextOff()Ljava/lang/CharSequence;
  .registers 2
  .line 1085
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOff:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getTextOn()Ljava/lang/CharSequence;
  .registers 2
  .line 1081
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOn:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public getThumbColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 960
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getThumbDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 910
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getThumbHeight()F
  .registers 2
  .line 1016
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    int-to-float v0, v0
    return v0
.end method

.method public getThumbMargin()Landroid/graphics/RectF;
  .registers 2
  .line 987
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    return-object v0
.end method

.method public getThumbRadius()F
  .registers 2
  .line 1020
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRadius:F
    return v0
.end method

.method public getThumbRangeRatio()F
  .registers 2
  .line 976
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRangeRatio:F
    return v0
.end method

.method public getThumbWidth()F
  .registers 2
  .line 1012
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
    int-to-float v0, v0
    return v0
.end method

.method public getTintColor()I
  .registers 2
  .line 1054
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTintColor:I
    return v0
.end method

.method public isDrawDebugRect()Z
  .registers 2
  .line 893
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mDrawDebugRect:Z
    return v0
.end method

.method public isFadeBack()Z
  .registers 2
  .line 1046
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mFadeBack:Z
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 15
  .line 560
    invoke-super { p0, p1 }, Landroid/widget/CompoundButton;->onDraw(Landroid/graphics/Canvas;)V
  .line 562
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
    if-nez v0, :L0
  .line 563
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->setup()V
  :L0
  .line 565
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
    if-nez v0, :L1
    return-void
  :L1
  .line 570
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsBackUseDrawable:Z
    const/high16 v1, 17279
    const/16 v2, 255
    if-eqz v0, :L7
  .line 571
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mFadeBack:Z
    if-eqz v0, :L6
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrentBackDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L6
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mNextBackDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L6
  .line 574
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isChecked()Z
    move-result v0
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrentBackDrawable:Landroid/graphics/drawable/Drawable;
    goto :L3
  :L2
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mNextBackDrawable:Landroid/graphics/drawable/Drawable;
  :L3
  .line 575
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isChecked()Z
    move-result v3
    if-eqz v3, :L4
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mNextBackDrawable:Landroid/graphics/drawable/Drawable;
    goto :L5
  :L4
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrentBackDrawable:Landroid/graphics/drawable/Drawable;
  :L5
  .line 577
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v4
    mul-float/2addr v4, v1
    float-to-int v4, v4
  .line 578
    invoke-virtual { v0, v4 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 579
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    rsub-int v0, v4, 255
  .line 581
    invoke-virtual { v3, v0 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 582
    invoke-virtual { v3, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    goto/16 :L13
  :L6
  .line 584
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 585
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    goto/16 :L13
  :L7
  .line 588
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mFadeBack:Z
    if-eqz v0, :L12
  .line 593
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isChecked()Z
    move-result v0
    if-eqz v0, :L8
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrBackColor:I
    goto :L9
  :L8
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mNextBackColor:I
  :L9
  .line 594
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isChecked()Z
    move-result v3
    if-eqz v3, :L10
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mNextBackColor:I
    goto :L11
  :L10
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrBackColor:I
  :L11
  .line 597
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v4
    mul-float/2addr v4, v1
    float-to-int v4, v4
  .line 598
    invoke-static { v0 }, Landroid/graphics/Color;->alpha(I)I
    move-result v5
    mul-int/2addr v5, v4
  .line 599
    div-int/2addr v5, v2
  .line 600
    iget-object v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPaint:Landroid/graphics/Paint;
    invoke-static { v0 }, Landroid/graphics/Color;->red(I)I
    move-result v7
    invoke-static { v0 }, Landroid/graphics/Color;->green(I)I
    move-result v8
    invoke-static { v0 }, Landroid/graphics/Color;->blue(I)I
    move-result v0
    invoke-virtual { v6, v5, v7, v8, v0 }, Landroid/graphics/Paint;->setARGB(IIII)V
  .line 601
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRadius:F
    iget-object v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v5, v5, v6 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    rsub-int v0, v4, 255
  .line 605
    invoke-static { v3 }, Landroid/graphics/Color;->alpha(I)I
    move-result v4
    mul-int/2addr v4, v0
  .line 606
    div-int/2addr v4, v2
  .line 607
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPaint:Landroid/graphics/Paint;
    invoke-static { v3 }, Landroid/graphics/Color;->red(I)I
    move-result v5
    invoke-static { v3 }, Landroid/graphics/Color;->green(I)I
    move-result v6
    invoke-static { v3 }, Landroid/graphics/Color;->blue(I)I
    move-result v3
    invoke-virtual { v0, v4, v5, v6, v3 }, Landroid/graphics/Paint;->setARGB(IIII)V
  .line 608
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRadius:F
    iget-object v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v3, v3, v4 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 610
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setAlpha(I)V
    goto :L13
  :L12
  .line 612
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPaint:Landroid/graphics/Paint;
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrBackColor:I
    invoke-virtual { v0, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 613
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRadius:F
    iget-object v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v3, v3, v4 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  :L13
  .line 618
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v0
    float-to-double v3, v0
    const-wide/high16 v5, 16352
    cmpl-double v0, v3, v5
    if-lez v0, :L14
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
    goto :L15
  :L14
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
  :L15
  .line 619
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v3
    float-to-double v3, v3
    cmpl-double v3, v3, v5
    if-lez v3, :L16
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOnRectF:Landroid/graphics/RectF;
    goto :L17
  :L16
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOffRectF:Landroid/graphics/RectF;
  :L17
    const/4 v4, 0
    if-eqz v0, :L23
    if-eqz v3, :L23
  .line 621
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v7
    float-to-double v7, v7
    const-wide/high16 v9, 16360
    cmpl-double v7, v7, v9
    const/high16 v8, 16512
    if-ltz v7, :L18
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v7
    mul-float/2addr v7, v8
    const/high16 v8, 16448
    sub-float/2addr v7, v8
    goto :L20
  :L18
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v7
    float-to-double v9, v7
    const-wide/high16 v11, 16336
    cmpg-double v7, v9, v11
    if-gez v7, :L19
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v7
    mul-float/2addr v7, v8
    const/high16 v8, 16256
    sub-float v7, v8, v7
    goto :L20
  :L19
    move v7, v4
  :L20
    mul-float/2addr v7, v1
    float-to-int v1, v7
  .line 622
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v7
    float-to-double v7, v7
    cmpl-double v7, v7, v5
    if-lez v7, :L21
    iget v7, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnTextColor:I
    goto :L22
  :L21
    iget v7, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffTextColor:I
  :L22
  .line 623
    invoke-static { v7 }, Landroid/graphics/Color;->alpha(I)I
    move-result v8
    mul-int/2addr v8, v1
  .line 624
    div-int/2addr v8, v2
  .line 625
    invoke-virtual { v0 }, Landroid/text/Layout;->getPaint()Landroid/text/TextPaint;
    move-result-object v1
    invoke-static { v7 }, Landroid/graphics/Color;->red(I)I
    move-result v2
    invoke-static { v7 }, Landroid/graphics/Color;->green(I)I
    move-result v9
    invoke-static { v7 }, Landroid/graphics/Color;->blue(I)I
    move-result v7
    invoke-virtual { v1, v8, v2, v9, v7 }, Landroid/text/TextPaint;->setARGB(IIII)V
  .line 626
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 627
    iget v1, v3, Landroid/graphics/RectF;->left:F
    iget v2, v3, Landroid/graphics/RectF;->top:F
    invoke-virtual { p1, v1, v2 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 628
    invoke-virtual { v0, p1 }, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V
  .line 629
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  :L23
  .line 633
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPresentThumbRectF:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRectF:Landroid/graphics/RectF;
    invoke-virtual { v0, v1 }, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V
  .line 634
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPresentThumbRectF:Landroid/graphics/RectF;
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgress:F
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mSafeRectF:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->width()F
    move-result v2
    mul-float/2addr v1, v2
    invoke-virtual { v0, v1, v4 }, Landroid/graphics/RectF;->offset(FF)V
  .line 635
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsThumbUseDrawable:Z
    if-eqz v0, :L24
  .line 636
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPresentThumbRectF:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->left:F
    float-to-int v1, v1
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPresentThumbRectF:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->top:F
    float-to-int v2, v2
    iget-object v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPresentThumbRectF:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->right:F
    float-to-double v3, v3
    invoke-direct { p0, v3, v4 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v3
    iget-object v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPresentThumbRectF:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->bottom:F
    float-to-double v7, v4
    invoke-direct { p0, v7, v8 }, Lcom/kyleduo/switchbutton/SwitchButton;->ceil(D)I
    move-result v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 637
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    goto :L25
  :L24
  .line 639
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCurrThumbColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 640
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPresentThumbRectF:Landroid/graphics/RectF;
    iget v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRadius:F
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v1, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  :L25
  .line 643
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mDrawDebugRect:Z
    if-eqz v0, :L28
  .line 644
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRectPaint:Landroid/graphics/Paint;
    const-string v1, "#AA0000"
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 645
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRectF:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRectPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 646
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRectPaint:Landroid/graphics/Paint;
    const-string v1, "#0000FF"
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 647
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mPresentThumbRectF:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRectPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 648
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRectPaint:Landroid/graphics/Paint;
    const-string v1, "#000000"
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 649
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mSafeRectF:Landroid/graphics/RectF;
    iget v8, v0, Landroid/graphics/RectF;->left:F
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRectF:Landroid/graphics/RectF;
    iget v9, v0, Landroid/graphics/RectF;->top:F
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mSafeRectF:Landroid/graphics/RectF;
    iget v10, v0, Landroid/graphics/RectF;->right:F
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRectF:Landroid/graphics/RectF;
    iget v11, v0, Landroid/graphics/RectF;->top:F
    iget-object v12, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRectPaint:Landroid/graphics/Paint;
    move-object v7, p1
    invoke-virtual/range { v7 .. v12 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 650
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRectPaint:Landroid/graphics/Paint;
    const-string v1, "#00CC00"
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 651
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v0
    float-to-double v0, v0
    cmpl-double v0, v0, v5
    if-lez v0, :L26
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOnRectF:Landroid/graphics/RectF;
    goto :L27
  :L26
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOffRectF:Landroid/graphics/RectF;
  :L27
    iget-object v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRectPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  :L28
    return-void
.end method

.method protected onMeasure(II)V
  .registers 7
  .line 287
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOn:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
  .line 288
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOn:Ljava/lang/CharSequence;
    invoke-direct { p0, v0 }, Lcom/kyleduo/switchbutton/SwitchButton;->makeLayout(Ljava/lang/CharSequence;)Landroid/text/Layout;
    move-result-object v0
    iput-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
  :L0
  .line 290
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
    if-nez v0, :L1
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOff:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L1
  .line 291
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOff:Ljava/lang/CharSequence;
    invoke-direct { p0, v0 }, Lcom/kyleduo/switchbutton/SwitchButton;->makeLayout(Ljava/lang/CharSequence;)Landroid/text/Layout;
    move-result-object v0
    iput-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
  :L1
  .line 294
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
    const/4 v1, 0
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/text/Layout;->getWidth()I
    move-result v0
    int-to-float v0, v0
    goto :L3
  :L2
    move v0, v1
  :L3
  .line 295
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
    if-eqz v2, :L4
    invoke-virtual { v2 }, Landroid/text/Layout;->getWidth()I
    move-result v2
    int-to-float v2, v2
    goto :L5
  :L4
    move v2, v1
  :L5
    cmpl-float v3, v0, v1
    if-nez v3, :L7
    cmpl-float v3, v2, v1
    if-eqz v3, :L6
    goto :L7
  :L6
  .line 299
    iput v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextWidth:F
    goto :L8
  :L7
  .line 297
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextWidth:F
  :L8
  .line 302
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
    if-eqz v0, :L9
    invoke-virtual { v0 }, Landroid/text/Layout;->getHeight()I
    move-result v0
    int-to-float v0, v0
    goto :L10
  :L9
    move v0, v1
  :L10
  .line 303
    iget-object v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
    if-eqz v2, :L11
    invoke-virtual { v2 }, Landroid/text/Layout;->getHeight()I
    move-result v2
    int-to-float v2, v2
    goto :L12
  :L11
    move v2, v1
  :L12
    cmpl-float v3, v0, v1
    if-nez v3, :L14
    cmpl-float v3, v2, v1
    if-eqz v3, :L13
    goto :L14
  :L13
  .line 307
    iput v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextHeight:F
    goto :L15
  :L14
  .line 305
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iput v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextHeight:F
  :L15
  .line 310
    invoke-direct { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->measureWidth(I)I
    move-result p1
    invoke-direct { p0, p2 }, Lcom/kyleduo/switchbutton/SwitchButton;->measureHeight(I)I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/kyleduo/switchbutton/SwitchButton;->setMeasuredDimension(II)V
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 4
  .line 1120
    check-cast p1, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
  .line 1121
    iget-object v0, p1, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;->onText:Ljava/lang/CharSequence;
    iget-object v1, p1, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;->offText:Ljava/lang/CharSequence;
    invoke-virtual { p0, v0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    const/4 v0, 1
  .line 1122
    iput-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRestoring:Z
  .line 1123
    invoke-virtual { p1 }, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object p1
    invoke-super { p0, p1 }, Landroid/widget/CompoundButton;->onRestoreInstanceState(Landroid/os/Parcelable;)V
    const/4 p1, 0
  .line 1124
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRestoring:Z
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
  .registers 3
  .line 1111
    invoke-super { p0 }, Landroid/widget/CompoundButton;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v0
  .line 1112
    new-instance v1, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;
    invoke-direct { v1, v0 }, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;-><init>(Landroid/os/Parcelable;)V
  .line 1113
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOn:Ljava/lang/CharSequence;
    iput-object v0, v1, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;->onText:Ljava/lang/CharSequence;
  .line 1114
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOff:Ljava/lang/CharSequence;
    iput-object v0, v1, Lcom/kyleduo/switchbutton/SwitchButton$SavedState;->offText:Ljava/lang/CharSequence;
    return-object v1
.end method

.method protected onSizeChanged(IIII)V
  .registers 5
  .line 479
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/widget/CompoundButton;->onSizeChanged(IIII)V
    if-ne p1, p3, :L0
    if-eq p2, p4, :L1
  :L0
  .line 481
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->setup()V
  :L1
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 11
  .line 692
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isEnabled()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L12
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isClickable()Z
    move-result v0
    if-eqz v0, :L12
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isFocusable()Z
    move-result v0
    if-eqz v0, :L12
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
    if-nez v0, :L0
    goto/16 :L12
  :L0
  .line 696
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 698
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    iget v3, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mStartX:F
    sub-float/2addr v2, v3
  .line 699
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    iget v4, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mStartY:F
    sub-float/2addr v3, v4
    const/4 v4, 1
    if-eqz v0, :L10
    if-eq v0, v4, :L5
    const/4 v5, 2
    if-eq v0, v5, :L1
    const/4 v5, 3
    if-eq v0, v5, :L5
    goto/16 :L11
  :L1
  .line 710
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result p1
  .line 711
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getProgress()F
    move-result v0
    iget v5, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mLastX:F
    sub-float v5, p1, v5
    iget-object v6, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mSafeRectF:Landroid/graphics/RectF;
    invoke-virtual { v6 }, Landroid/graphics/RectF;->width()F
    move-result v6
    div-float/2addr v5, v6
    add-float/2addr v0, v5
    invoke-direct { p0, v0 }, Lcom/kyleduo/switchbutton/SwitchButton;->setProgress(F)V
  .line 712
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mLastX:F
  .line 713
    iget-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCatch:Z
    if-nez p1, :L11
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTouchSlop:I
    int-to-float v0, v0
    const/high16 v5, 16384
    div-float/2addr v0, v5
    cmpl-float p1, p1, v0
    if-gtz p1, :L2
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTouchSlop:I
    int-to-float v0, v0
    div-float/2addr v0, v5
    cmpl-float p1, p1, v0
    if-lez p1, :L11
  :L2
    const/4 p1, 0
    cmpl-float p1, v3, p1
    if-eqz p1, :L4
  .line 714
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpl-float p1, p1, v0
    if-lez p1, :L3
    goto :L4
  :L3
  .line 716
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpl-float p1, p1, v0
    if-lez p1, :L11
    return v1
  :L4
  .line 715
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->catchView()V
    goto/16 :L11
  :L5
  .line 724
    iput-boolean v1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mCatch:Z
  .line 725
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getEventTime()J
    move-result-wide v5
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getDownTime()J
    move-result-wide v7
    sub-long/2addr v5, v7
    long-to-float p1, v5
  .line 726
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTouchSlop:I
    int-to-float v2, v2
    cmpg-float v0, v0, v2
    if-gez v0, :L6
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTouchSlop:I
    int-to-float v2, v2
    cmpg-float v0, v0, v2
    if-gez v0, :L6
    iget v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mClickTimeout:I
    int-to-float v0, v0
    cmpg-float p1, p1, v0
    if-gez p1, :L6
  .line 727
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->performClick()Z
    goto :L8
  :L6
  .line 729
    invoke-direct { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getStatusBasedOnPos()Z
    move-result p1
  .line 730
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isChecked()Z
    move-result v0
    if-eq p1, v0, :L7
  .line 731
    invoke-virtual { p0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->playSoundEffect(I)V
  .line 732
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setChecked(Z)V
    goto :L8
  :L7
  .line 734
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->animateToState(Z)V
  :L8
  .line 737
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isPressed()Z
    move-result p1
    if-eqz p1, :L11
  .line 738
    iget-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mUnsetPressedState:Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;
    if-nez p1, :L9
  .line 739
    new-instance p1, Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;
    const/4 v0, 0
    invoke-direct { p1, p0, v0 }, Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;-><init>(Lcom/kyleduo/switchbutton/SwitchButton;Lcom/kyleduo/switchbutton/SwitchButton$1;)V
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mUnsetPressedState:Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;
  :L9
  .line 741
    iget-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mUnsetPressedState:Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->post(Ljava/lang/Runnable;)Z
    move-result p1
    if-nez p1, :L11
  .line 742
    iget-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mUnsetPressedState:Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;
    invoke-virtual { p1 }, Lcom/kyleduo/switchbutton/SwitchButton$UnsetPressedState;->run()V
    goto :L11
  :L10
  .line 703
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    iput v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mStartX:F
  .line 704
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mStartY:F
  .line 705
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mStartX:F
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mLastX:F
  .line 706
    invoke-virtual { p0, v4 }, Lcom/kyleduo/switchbutton/SwitchButton;->setPressed(Z)V
  :L11
    return v4
  :L12
    return v1
.end method

.method public performClick()Z
  .registers 2
  .line 780
    invoke-super { p0 }, Landroid/widget/CompoundButton;->performClick()Z
    move-result v0
    return v0
.end method

.method public setAnimationDuration(J)V
  .registers 3
  .line 906
    iput-wide p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mAnimationDuration:J
    return-void
.end method

.method public setBackColor(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 948
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackColor:Landroid/content/res/ColorStateList;
    if-eqz p1, :L0
    const/4 p1, 0
  .line 950
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setBackDrawable(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 952
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public setBackColorRes(I)V
  .registers 3
  .line 956
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->getColorStateListCompat(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setBackColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setBackDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 931
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackDrawable:Landroid/graphics/drawable/Drawable;
    const/4 v0, 0
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    move p1, v0
  :L1
  .line 932
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsBackUseDrawable:Z
  .line 933
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->refreshDrawableState()V
  .line 934
    iput-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 935
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->requestLayout()V
  .line 936
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public setBackDrawableRes(I)V
  .registers 3
  .line 940
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->getDrawableCompat(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setBackDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setBackRadius(F)V
  .registers 2
  .line 1039
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackRadius:F
  .line 1040
    iget-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsBackUseDrawable:Z
    if-nez p1, :L0
  .line 1041
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
  :L0
    return-void
.end method

.method public setChecked(Z)V
  .registers 3
  .line 815
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isChecked()Z
    move-result v0
    if-eq v0, p1, :L0
  .line 816
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->animateToState(Z)V
  :L0
  .line 818
    iget-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mRestoring:Z
    if-eqz v0, :L1
  .line 819
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setCheckedImmediatelyNoEvent(Z)V
    goto :L2
  :L1
  .line 821
    invoke-super { p0, p1 }, Landroid/widget/CompoundButton;->setChecked(Z)V
  :L2
    return-void
.end method

.method public setCheckedImmediately(Z)V
  .registers 3
  .line 872
    invoke-super { p0, p1 }, Landroid/widget/CompoundButton;->setChecked(Z)V
  .line 873
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
  .line 874
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mProgressAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
    if-eqz p1, :L1
    const/high16 p1, 16256
    goto :L2
  :L1
    const/4 p1, 0
  :L2
  .line 876
    invoke-direct { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setProgress(F)V
  .line 877
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public setCheckedImmediatelyNoEvent(Z)V
  .registers 3
  .line 836
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mChildOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    if-nez v0, :L0
  .line 837
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setCheckedImmediately(Z)V
    goto :L1
  :L0
    const/4 v0, 0
  .line 839
    invoke-super { p0, v0 }, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 840
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setCheckedImmediately(Z)V
  .line 841
    iget-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mChildOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    invoke-super { p0, p1 }, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  :L1
    return-void
.end method

.method public setCheckedNoEvent(Z)V
  .registers 3
  .line 826
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mChildOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    if-nez v0, :L0
  .line 827
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setChecked(Z)V
    goto :L1
  :L0
    const/4 v0, 0
  .line 829
    invoke-super { p0, v0 }, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 830
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setChecked(Z)V
  .line 831
    iget-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mChildOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    invoke-super { p0, p1 }, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  :L1
    return-void
.end method

.method public setDrawDebugRect(Z)V
  .registers 2
  .line 897
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mDrawDebugRect:Z
  .line 898
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public setFadeBack(Z)V
  .registers 2
  .line 1050
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mFadeBack:Z
    return-void
.end method

.method public setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .registers 2
  .line 867
    invoke-super { p0, p1 }, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 868
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mChildOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    return-void
.end method

.method public setText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
  .registers 3
  .line 1069
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOn:Ljava/lang/CharSequence;
  .line 1070
    iput-object p2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextOff:Ljava/lang/CharSequence;
    const/4 p1, 0
  .line 1072
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOnLayout:Landroid/text/Layout;
  .line 1073
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mOffLayout:Landroid/text/Layout;
    const/4 p1, 0
  .line 1075
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 1076
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->requestLayout()V
  .line 1077
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public setTextAdjust(I)V
  .registers 2
  .line 1103
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextAdjust:I
    const/4 p1, 0
  .line 1104
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 1105
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->requestLayout()V
  .line 1106
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public setTextExtra(I)V
  .registers 2
  .line 1096
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextExtra:I
    const/4 p1, 0
  .line 1097
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 1098
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->requestLayout()V
  .line 1099
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public setTextThumbInset(I)V
  .registers 2
  .line 1089
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTextThumbInset:I
    const/4 p1, 0
  .line 1090
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 1091
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->requestLayout()V
  .line 1092
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public setThumbColor(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 964
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbColor:Landroid/content/res/ColorStateList;
    if-eqz p1, :L0
    const/4 p1, 0
  .line 966
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 968
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public setThumbColorRes(I)V
  .registers 3
  .line 972
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->getColorStateListCompat(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setThumbDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 914
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbDrawable:Landroid/graphics/drawable/Drawable;
    const/4 v0, 0
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    move p1, v0
  :L1
  .line 915
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsThumbUseDrawable:Z
  .line 916
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->refreshDrawableState()V
  .line 917
    iput-boolean v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 918
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->requestLayout()V
  .line 919
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public setThumbDrawableRes(I)V
  .registers 3
  .line 923
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->getDrawableCompat(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setThumbMargin(FFFF)V
  .registers 6
  .line 999
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbMargin:Landroid/graphics/RectF;
    invoke-virtual { v0, p1, p2, p3, p4 }, Landroid/graphics/RectF;->set(FFFF)V
    const/4 p1, 0
  .line 1000
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 1001
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->requestLayout()V
    return-void
.end method

.method public setThumbMargin(Landroid/graphics/RectF;)V
  .registers 5
    if-nez p1, :L0
    const/4 p1, 0
  .line 992
    invoke-virtual { p0, p1, p1, p1, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbMargin(FFFF)V
    goto :L1
  :L0
  .line 994
    iget v0, p1, Landroid/graphics/RectF;->left:F
    iget v1, p1, Landroid/graphics/RectF;->top:F
    iget v2, p1, Landroid/graphics/RectF;->right:F
    iget p1, p1, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { p0, v0, v1, v2, p1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbMargin(FFFF)V
  :L1
    return-void
.end method

.method public setThumbRadius(F)V
  .registers 2
  .line 1024
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRadius:F
  .line 1025
    iget-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsThumbUseDrawable:Z
    if-nez p1, :L0
  .line 1026
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
  :L0
    return-void
.end method

.method public setThumbRangeRatio(F)V
  .registers 2
  .line 980
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbRangeRatio:F
    const/4 p1, 0
  .line 982
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 983
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->requestLayout()V
    return-void
.end method

.method public setThumbSize(II)V
  .registers 3
  .line 1005
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbWidth:I
  .line 1006
    iput p2, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbHeight:I
    const/4 p1, 0
  .line 1007
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mReady:Z
  .line 1008
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->requestLayout()V
    return-void
.end method

.method public setTintColor(I)V
  .registers 2
  .line 1058
    iput p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTintColor:I
  .line 1059
    invoke-static { p1 }, Lcom/kyleduo/switchbutton/ColorUtils;->generateThumbColorWithTintColor(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mThumbColor:Landroid/content/res/ColorStateList;
  .line 1060
    iget p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mTintColor:I
    invoke-static { p1 }, Lcom/kyleduo/switchbutton/ColorUtils;->generateBackColorWithTintColor(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    iput-object p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mBackColor:Landroid/content/res/ColorStateList;
    const/4 p1, 0
  .line 1061
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsBackUseDrawable:Z
  .line 1062
    iput-boolean p1, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mIsThumbUseDrawable:Z
  .line 1064
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->refreshDrawableState()V
  .line 1065
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->invalidate()V
    return-void
.end method

.method public toggleImmediately()V
  .registers 2
  .line 881
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->isChecked()Z
    move-result v0
    xor-int/lit8 v0, v0, 1
    invoke-virtual { p0, v0 }, Lcom/kyleduo/switchbutton/SwitchButton;->setCheckedImmediately(Z)V
    return-void
.end method

.method public toggleImmediatelyNoEvent()V
  .registers 2
  .line 856
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mChildOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    if-nez v0, :L0
  .line 857
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->toggleImmediately()V
    goto :L1
  :L0
    const/4 v0, 0
  .line 859
    invoke-super { p0, v0 }, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 860
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->toggleImmediately()V
  .line 861
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mChildOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    invoke-super { p0, v0 }, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  :L1
    return-void
.end method

.method public toggleNoEvent()V
  .registers 2
  .line 846
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mChildOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    if-nez v0, :L0
  .line 847
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->toggle()V
    goto :L1
  :L0
    const/4 v0, 0
  .line 849
    invoke-super { p0, v0 }, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .line 850
    invoke-virtual { p0 }, Lcom/kyleduo/switchbutton/SwitchButton;->toggle()V
  .line 851
    iget-object v0, p0, Lcom/kyleduo/switchbutton/SwitchButton;->mChildOnCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    invoke-super { p0, v0 }, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  :L1
    return-void
.end method
