.class abstract Lcom/google/android/material/slider/BaseSlider;
.super Landroid/view/View;
.source "BaseSlider.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;,
    Lcom/google/android/material/slider/BaseSlider$AccessibilityEventSender;,
    Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;,
    Lcom/google/android/material/slider/BaseSlider$SliderState;,
    Lcom/google/android/material/slider/BaseSlider$Orientation;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<S:",
    "Lcom/google/android/material/slider/BaseSlider<",
    "TS;T",
    "L;",
    "TT;>;",
    "L::Lcom/google/android/material/slider/BaseOnChangeListener<",
    "TS;>;T::",
    "Lcom/google/android/material/slider/BaseOnSliderTouchListener<",
    "TS;>;>",
    "Landroid/view/View;"
  }
.end annotation

.field private final static DEFAULT_LABEL_ANIMATION_ENTER_DURATION:I = 83

.field private final static DEFAULT_LABEL_ANIMATION_EXIT_DURATION:I = 117

.field final static DEF_STYLE_RES:I = 0

.field private final static EXCEPTION_ILLEGAL_DISCRETE_VALUE:Ljava/lang/String; = "Value(%s) must be equal to valueFrom(%s) plus a multiple of stepSize(%s) when using stepSize(%s)"

.field private final static EXCEPTION_ILLEGAL_MIN_SEPARATION:Ljava/lang/String; = "minSeparation(%s) must be greater or equal to 0"

.field private final static EXCEPTION_ILLEGAL_MIN_SEPARATION_STEP_SIZE:Ljava/lang/String; = "minSeparation(%s) must be greater or equal and a multiple of stepSize(%s) when using stepSize(%s)"

.field private final static EXCEPTION_ILLEGAL_MIN_SEPARATION_STEP_SIZE_UNIT:Ljava/lang/String; = "minSeparation(%s) cannot be set as a dimension when using stepSize(%s)"

.field private final static EXCEPTION_ILLEGAL_STEP_SIZE:Ljava/lang/String; = "The stepSize(%s) must be 0, or a factor of the valueFrom(%s)-valueTo(%s) range"

.field private final static EXCEPTION_ILLEGAL_VALUE:Ljava/lang/String; = "Slider value(%s) must be greater or equal to valueFrom(%s), and lower or equal to valueTo(%s)"

.field private final static EXCEPTION_ILLEGAL_VALUE_FROM:Ljava/lang/String; = "valueFrom(%s) must be smaller than valueTo(%s)"

.field private final static HALO_ALPHA:I = 63

.field private final static LABEL_ANIMATION_ENTER_DURATION_ATTR:I = 0

.field private final static LABEL_ANIMATION_ENTER_EASING_ATTR:I = 0

.field private final static LABEL_ANIMATION_EXIT_DURATION_ATTR:I = 0

.field private final static LABEL_ANIMATION_EXIT_EASING_ATTR:I = 0

.field private final static LEFT_LABEL_PIVOT_X:F = 1.2F

.field private final static LEFT_LABEL_PIVOT_Y:F = 0.5F

.field private final static MAX_TIMEOUT_TOOLTIP_WITH_ACCESSIBILITY:I = 120000

.field private final static MIN_TIMEOUT_TOOLTIP_WITH_ACCESSIBILITY:I = 10000

.field private final static RIGHT_LABEL_PIVOT_X:F = -0.2F

.field private final static RIGHT_LABEL_PIVOT_Y:F = 0.5F

.field private final static TAG:Ljava/lang/String; = "BaseSlider"

.field private final static THRESHOLD:D = 1.0E-4D

.field private final static THUMB_WIDTH_PRESSED_RATIO:F = 0.5F

.field private final static TIMEOUT_SEND_ACCESSIBILITY_EVENT:I = 200

.field private final static TOP_LABEL_PIVOT_X:F = 0.5F

.field private final static TOP_LABEL_PIVOT_Y:F = 1.2F

.field private final static TOUCH_SLOP_RATIO:F = 0.8F

.field private final static TRACK_CORNER_SIZE_UNSET:I = -1

.field final static UNIT_PX:I = 0

.field final static UNIT_VALUE:I = 1

.field private final static WARNING_FLOATING_POINT_ERROR:Ljava/lang/String; = "Floating point value used for %s(%s). Using floats can have rounding errors which may result in incorrect values. Instead, consider using integers with a custom LabelFormatter to display the value correctly."

.field private final static WARNING_PARSE_ERROR:Ljava/lang/String; = "Error parsing value(%s), valueFrom(%s), and valueTo(%s) into a float."

.field private accessibilityEventSender:Lcom/google/android/material/slider/BaseSlider$AccessibilityEventSender;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/android/material/slider/BaseSlider<",
      "TS;T",
      "L;",
      "TT;>.AccessibilityEventSender;"
    }
  .end annotation
.end field

.field private final accessibilityHelper:Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;

.field private final accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field private activeThumbIdx:I

.field private final activeTicksPaint:Landroid/graphics/Paint;

.field private final activeTrackPaint:Landroid/graphics/Paint;

.field private final activeTrackRect:Landroid/graphics/RectF;

.field private centered:Z

.field private final changeListeners:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "T",
      "L;",
      ">;"
    }
  .end annotation
.end field

.field private final cornerRect:Landroid/graphics/RectF;

.field private customThumbDrawable:Landroid/graphics/drawable/Drawable;

.field private customThumbDrawablesForValues:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroid/graphics/drawable/Drawable;",
      ">;"
    }
  .end annotation
.end field

.field private final defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;

.field private defaultThumbRadius:I

.field private defaultThumbTrackGapSize:I

.field private defaultThumbWidth:I

.field private defaultTickActiveRadius:I

.field private defaultTickInactiveRadius:I

.field private defaultTrackThickness:I

.field private dirtyConfig:Z

.field private focusedThumbIdx:I

.field private forceDrawCompatHalo:Z

.field private formatter:Lcom/google/android/material/slider/LabelFormatter;

.field private haloColor:Landroid/content/res/ColorStateList;

.field private final haloPaint:Landroid/graphics/Paint;

.field private haloRadius:I

.field private final iconRect:Landroid/graphics/Rect;

.field private final iconRectF:Landroid/graphics/RectF;

.field private final inactiveTicksPaint:Landroid/graphics/Paint;

.field private final inactiveTrackLeftRect:Landroid/graphics/RectF;

.field private final inactiveTrackPaint:Landroid/graphics/Paint;

.field private final inactiveTrackRightRect:Landroid/graphics/RectF;

.field private isLongPress:Z

.field private labelBehavior:I

.field private labelPadding:I

.field private final labelRect:Landroid/graphics/Rect;

.field private labelStyle:I

.field private final labels:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/android/material/tooltip/TooltipDrawable;",
      ">;"
    }
  .end annotation
.end field

.field private labelsAreAnimatedIn:Z

.field private labelsInAnimator:Landroid/animation/ValueAnimator;

.field private labelsOutAnimator:Landroid/animation/ValueAnimator;

.field private lastEvent:Landroid/view/MotionEvent;

.field private minTickSpacing:I

.field private minTouchTargetSize:I

.field private minTrackSidePadding:I

.field private minWidgetThickness:I

.field private final onGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private final onScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;

.field private final resetActiveThumbIndex:Ljava/lang/Runnable;

.field private final rotationMatrix:Landroid/graphics/Matrix;

.field private final scaledTouchSlop:I

.field private separationUnit:I

.field private stepSize:F

.field private final stopIndicatorPaint:Landroid/graphics/Paint;

.field private thisAndAncestorsVisible:Z

.field private thumbHeight:I

.field private thumbIsPressed:Z

.field private final thumbPaint:Landroid/graphics/Paint;

.field private thumbTrackGapSize:I

.field private thumbWidth:I

.field private tickActiveRadius:I

.field private tickColorActive:Landroid/content/res/ColorStateList;

.field private tickColorInactive:Landroid/content/res/ColorStateList;

.field private tickInactiveRadius:I

.field private tickVisibilityMode:I

.field private ticksCoordinates:[F

.field private final tooltipTimeoutMillis:I

.field private touchDownAxis1:F

.field private touchDownAxis2:F

.field private final touchListeners:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "TT;>;"
    }
  .end annotation
.end field

.field private touchPosition:F

.field private trackColorActive:Landroid/content/res/ColorStateList;

.field private trackColorInactive:Landroid/content/res/ColorStateList;

.field private trackCornerSize:I

.field private trackIconActiveColor:Landroid/content/res/ColorStateList;

.field private trackIconActiveEnd:Landroid/graphics/drawable/Drawable;

.field private trackIconActiveEndMutated:Z

.field private trackIconActiveStart:Landroid/graphics/drawable/Drawable;

.field private trackIconActiveStartMutated:Z

.field private trackIconInactiveColor:Landroid/content/res/ColorStateList;

.field private trackIconInactiveEnd:Landroid/graphics/drawable/Drawable;

.field private trackIconInactiveEndMutated:Z

.field private trackIconInactiveStart:Landroid/graphics/drawable/Drawable;

.field private trackIconInactiveStartMutated:Z

.field private trackIconPadding:I

.field private trackIconSize:I

.field private trackInsideCornerSize:I

.field private final trackPath:Landroid/graphics/Path;

.field private trackSidePadding:I

.field private trackStopIndicatorSize:I

.field private trackThickness:I

.field private trackWidth:I

.field private valueFrom:F

.field private valueTo:F

.field private values:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Ljava/lang/Float;",
      ">;"
    }
  .end annotation
.end field

.field private widgetOrientation:I

.field private widgetThickness:I

.method public static synthetic $r8$lambda$WXiNVeXFM7RTh57Z9Tr5jBbN9l4(Lcom/google/android/material/slider/BaseSlider;)V
  .registers 1
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateLabels()V
    return-void
.end method

.method public static synthetic $r8$lambda$wmOcrqvwfn0H\u002dXDxTA4SeazLUmI(Lcom/google/android/material/slider/BaseSlider;)V
  .registers 1
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateLabels()V
    return-void
.end method

.method static constructor <clinit>()V
  .registers 1
  .line 276
    sget v0, Lcom/google/android/material/R$style;->Widget_MaterialComponents_Slider:I
    sput v0, Lcom/google/android/material/slider/BaseSlider;->DEF_STYLE_RES:I
  .line 282
    sget v0, Lcom/google/android/material/R$attr;->motionDurationMedium4:I
    sput v0, Lcom/google/android/material/slider/BaseSlider;->LABEL_ANIMATION_ENTER_DURATION_ATTR:I
  .line 283
    sget v0, Lcom/google/android/material/R$attr;->motionDurationShort3:I
    sput v0, Lcom/google/android/material/slider/BaseSlider;->LABEL_ANIMATION_EXIT_DURATION_ATTR:I
  .line 284
    sget v0, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sput v0, Lcom/google/android/material/slider/BaseSlider;->LABEL_ANIMATION_ENTER_EASING_ATTR:I
  .line 286
    sget v0, Lcom/google/android/material/R$attr;->motionEasingEmphasizedAccelerateInterpolator:I
    sput v0, Lcom/google/android/material/slider/BaseSlider;->LABEL_ANIMATION_EXIT_EASING_ATTR:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 450
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/slider/BaseSlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 454
    sget v0, Lcom/google/android/material/R$attr;->sliderStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/slider/BaseSlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 9
  .line 459
    sget v0, Lcom/google/android/material/slider/BaseSlider;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v0 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 310
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
  .line 311
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->changeListeners:Ljava/util/List;
  .line 312
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->touchListeners:Ljava/util/List;
    const/4 p1, 0
  .line 315
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->labelsAreAnimatedIn:Z
    const/4 v0, -1
  .line 340
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbWidth:I
  .line 341
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbTrackGapSize:I
  .line 345
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->centered:Z
  .line 347
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStartMutated:Z
  .line 349
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEndMutated:Z
  .line 352
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStartMutated:Z
  .line 354
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEndMutated:Z
  .line 363
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbIsPressed:Z
  .line 368
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
  .line 370
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
  .line 372
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    const/4 v0, 0
  .line 373
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
  .line 380
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->isLongPress:Z
  .line 389
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackPath:Landroid/graphics/Path;
  .line 390
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeTrackRect:Landroid/graphics/RectF;
  .line 391
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackLeftRect:Landroid/graphics/RectF;
  .line 392
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackRightRect:Landroid/graphics/RectF;
  .line 393
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->cornerRect:Landroid/graphics/RectF;
  .line 394
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelRect:Landroid/graphics/Rect;
  .line 395
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->iconRectF:Landroid/graphics/RectF;
  .line 396
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->iconRect:Landroid/graphics/Rect;
  .line 397
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
  .line 398
    new-instance v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 400
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v1
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawablesForValues:Ljava/util/List;
  .line 403
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->separationUnit:I
  .line 407
    new-instance p1, Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda1;
    invoke-direct { p1, p0 }, Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda1;-><init>(Lcom/google/android/material/slider/BaseSlider;)V
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->onScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;
  .line 411
    new-instance p1, Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda2;
    invoke-direct { p1, p0 }, Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda2;-><init>(Lcom/google/android/material/slider/BaseSlider;)V
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->onGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
  .line 414
    new-instance p1, Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda3;
    invoke-direct { p1, p0 }, Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda3;-><init>(Lcom/google/android/material/slider/BaseSlider;)V
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->resetActiveThumbIndex:Ljava/lang/Runnable;
  .line 461
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object p1
  .line 464
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isShown()Z
    move-result v1
    iput-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->thisAndAncestorsVisible:Z
  .line 466
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1 }, Landroid/graphics/Paint;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackPaint:Landroid/graphics/Paint;
  .line 467
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1 }, Landroid/graphics/Paint;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->activeTrackPaint:Landroid/graphics/Paint;
  .line 469
    new-instance v1, Landroid/graphics/Paint;
    const/4 v2, 1
    invoke-direct { v1, v2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbPaint:Landroid/graphics/Paint;
  .line 470
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 471
    new-instance v3, Landroid/graphics/PorterDuffXfermode;
    sget-object v4, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;
    invoke-direct { v3, v4 }, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;
  .line 473
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1, v2 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->haloPaint:Landroid/graphics/Paint;
  .line 474
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 476
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1 }, Landroid/graphics/Paint;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTicksPaint:Landroid/graphics/Paint;
  .line 477
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 478
    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 480
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1 }, Landroid/graphics/Paint;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->activeTicksPaint:Landroid/graphics/Paint;
  .line 481
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 482
    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 484
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1 }, Landroid/graphics/Paint;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->stopIndicatorPaint:Landroid/graphics/Paint;
  .line 485
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 486
    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v1, v3 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 488
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->loadResources(Landroid/content/res/Resources;)V
  .line 489
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/android/material/slider/BaseSlider;->processAttributes(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 491
    invoke-virtual { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->setFocusable(Z)V
  .line 492
    invoke-virtual { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->setClickable(Z)V
    const/4 p2, 2
  .line 495
    invoke-virtual { v0, p2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShadowCompatibilityMode(I)V
  .line 498
    invoke-static { p1 }, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->scaledTouchSlop:I
  .line 500
    new-instance p1, Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;
    invoke-direct { p1, p0 }, Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;-><init>(Lcom/google/android/material/slider/BaseSlider;)V
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityHelper:Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;
  .line 501
    invoke-static { p0, p1 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
  .line 504
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object p1
    const-string p2, "accessibility"
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/accessibility/AccessibilityManager;
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
  .line 505
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 p3, 29
    if-lt p2, p3, :L0
    const/16 p2, 10000
    const/4 p3, 6
  .line 507
    invoke-virtual { p1, p2, p3 }, Landroid/view/accessibility/AccessibilityManager;->getRecommendedTimeoutMillis(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->tooltipTimeoutMillis:I
    goto :L1
  :L0
    const p1, 120000
  .line 510
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->tooltipTimeoutMillis:I
  :L1
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/slider/BaseSlider;)Landroid/view/ViewOverlay;
  .registers 1
  .line 236
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContentViewOverlay()Landroid/view/ViewOverlay;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$100(Lcom/google/android/material/slider/BaseSlider;)Ljava/util/List;
  .registers 1
  .line 236
    iget-object p0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    return-object p0
.end method

.method static synthetic access$300(Lcom/google/android/material/slider/BaseSlider;)Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;
  .registers 1
  .line 236
    iget-object p0, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityHelper:Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;
    return-object p0
.end method

.method static synthetic access$500()Ljava/lang/String;
  .registers 1
  .line 236
    sget-object v0, Lcom/google/android/material/slider/BaseSlider;->TAG:Ljava/lang/String;
    return-object v0
.end method

.method static synthetic access$600(Lcom/google/android/material/slider/BaseSlider;F)Ljava/lang/String;
  .registers 2
  .line 236
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->formatValue(F)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$700(Lcom/google/android/material/slider/BaseSlider;IF)Z
  .registers 3
  .line 236
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/slider/BaseSlider;->snapThumbToValue(IF)Z
    move-result p0
    return p0
.end method

.method static synthetic access$800(Lcom/google/android/material/slider/BaseSlider;)V
  .registers 1
  .line 236
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateHaloHotspot()V
    return-void
.end method

.method static synthetic access$900(Lcom/google/android/material/slider/BaseSlider;I)F
  .registers 2
  .line 236
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->calculateStepIncrement(I)F
    move-result p0
    return p0
.end method

.method private adjustCustomThumbDrawableBounds(Landroid/graphics/drawable/Drawable;)V
  .registers 7
  .line 1058
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
  .line 1059
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    const/4 v2, 0
    const/4 v3, -1
    if-ne v0, v3, :L0
    if-ne v1, v3, :L0
  .line 1061
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
    invoke-virtual { p1, v2, v2, v0, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
    goto :L1
  :L0
  .line 1063
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v3
    int-to-float v3, v3
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v4
    int-to-float v4, v4
    div-float/2addr v3, v4
    int-to-float v0, v0
    mul-float/2addr v0, v3
    float-to-int v0, v0
    int-to-float v1, v1
    mul-float/2addr v1, v3
    float-to-int v1, v1
  .line 1064
    invoke-virtual { p1, v2, v2, v0, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L1
    return-void
.end method

.method private attachLabelToContentView(Lcom/google/android/material/tooltip/TooltipDrawable;)V
  .registers 3
  .line 2445
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->getContentView(Landroid/view/View;)Landroid/view/ViewGroup;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/tooltip/TooltipDrawable;->setRelativeToView(Landroid/view/View;)V
    return-void
.end method

.method private calculateBoundsAndDrawTrackIcon(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;Z)V
  .registers 11
    if-eqz p3, :L0
  .line 2810
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->iconRectF:Landroid/graphics/RectF;
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconSize:I
    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconPadding:I
    move-object v0, p0
    move-object v1, p2
    move v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/google/android/material/slider/BaseSlider;->calculateTrackIconBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;IIZ)V
  .line 2811
    iget-object p2, p0, Lcom/google/android/material/slider/BaseSlider;->iconRectF:Landroid/graphics/RectF;
    invoke-virtual { p2 }, Landroid/graphics/RectF;->isEmpty()Z
    move-result p2
    if-nez p2, :L0
  .line 2812
    iget-object p2, p0, Lcom/google/android/material/slider/BaseSlider;->iconRectF:Landroid/graphics/RectF;
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/android/material/slider/BaseSlider;->drawTrackIcon(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;)V
  :L0
    return-void
.end method

.method private calculateEndTrackCornerSize(F)F
  .registers 5
  .line 2766
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L4
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->hasGapBetweenThumbAndTrack()Z
    move-result v0
    if-nez v0, :L0
    goto :L4
  :L0
  .line 2769
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v0
    if-nez v0, :L2
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
  .line 2770
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->valueToX(F)F
    move-result v0
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v1, v1
    sub-float/2addr v0, v1
  .line 2771
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    int-to-float v2, v1
    sub-float/2addr v2, p1
    cmpl-float v2, v0, v2
    if-lez v2, :L4
    int-to-float p1, v1
    sub-float/2addr p1, v0
  .line 2772
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackInsideCornerSize:I
    int-to-float v0, v0
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result p1
  :L4
    return p1
.end method

.method private calculateIncrementForKey(I)Ljava/lang/Float;
  .registers 4
  .line 3894
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->isLongPress:Z
    if-eqz v0, :L0
    const/16 v0, 20
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->calculateStepIncrement(I)F
    move-result v0
    goto :L1
  :L0
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateStepIncrement()F
    move-result v0
  :L1
    const/16 v1, 69
    if-eq p1, v1, :L12
    const/16 v1, 70
    if-eq p1, v1, :L11
    const/16 v1, 81
    if-eq p1, v1, :L11
    const/4 v1, 0
    packed-switch p1, :L13
    return-object v1
  :L2
  .line 3903
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result p1
    if-eqz p1, :L3
    neg-float v0, v0
  :L3
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    return-object p1
  :L4
  .line 3901
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result p1
    if-eqz p1, :L5
    goto :L6
  :L5
    neg-float v0, v0
  :L6
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    return-object p1
  :L7
  .line 3899
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result p1
    if-eqz p1, :L8
    neg-float p1, v0
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
  :L8
    return-object v1
  :L9
  .line 3897
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result p1
    if-eqz p1, :L10
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
  :L10
    return-object v1
  :L11
  .line 3909
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    return-object p1
  :L12
    neg-float p1, v0
  .line 3905
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    return-object p1
  :L13
  .packed-switch 19
    :L9
    :L7
    :L4
    :L2
  .end packed-switch
.end method

.method private calculateLabelBounds(Lcom/google/android/material/tooltip/TooltipDrawable;F)V
  .registers 8
  .line 3606
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L1
  .line 3607
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
  .line 3609
    invoke-direct { p0, p2 }, Lcom/google/android/material/slider/BaseSlider;->normalizeValue(F)F
    move-result p2
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    int-to-float v1, v1
    mul-float/2addr p2, v1
    float-to-int p2, p2
    add-int/2addr v0, p2
  .line 3610
    invoke-virtual { p1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->getIntrinsicHeight()I
    move-result p2
    div-int/lit8 p2, p2, 2
    sub-int/2addr v0, p2
  .line 3611
    invoke-virtual { p1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->getIntrinsicHeight()I
    move-result p2
    add-int/2addr p2, v0
  .line 3612
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v1
    if-eqz v1, :L0
  .line 3613
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateTrackCenter()I
    move-result v1
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->labelPadding:I
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
    div-int/lit8 v3, v3, 2
    add-int/2addr v2, v3
    sub-int/2addr v1, v2
  .line 3614
    invoke-virtual { p1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->getIntrinsicWidth()I
    move-result p1
    goto :L2
  :L0
  .line 3616
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateTrackCenter()I
    move-result v1
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->labelPadding:I
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
    div-int/lit8 v3, v3, 2
    add-int/2addr v2, v3
    add-int/2addr v1, v2
  .line 3617
    invoke-virtual { p1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->getIntrinsicWidth()I
    move-result p1
    add-int/2addr p1, v1
    move v4, v1
    move v1, p1
    move p1, v4
    goto :L3
  :L1
  .line 3620
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
  .line 3622
    invoke-direct { p0, p2 }, Lcom/google/android/material/slider/BaseSlider;->normalizeValue(F)F
    move-result p2
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    int-to-float v1, v1
    mul-float/2addr p2, v1
    float-to-int p2, p2
    add-int/2addr v0, p2
  .line 3623
    invoke-virtual { p1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->getIntrinsicWidth()I
    move-result p2
    div-int/lit8 p2, p2, 2
    sub-int/2addr v0, p2
  .line 3624
    invoke-virtual { p1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->getIntrinsicWidth()I
    move-result p2
    add-int/2addr p2, v0
  .line 3625
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateTrackCenter()I
    move-result v1
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->labelPadding:I
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
    div-int/lit8 v3, v3, 2
    add-int/2addr v2, v3
    sub-int/2addr v1, v2
  .line 3626
    invoke-virtual { p1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->getIntrinsicHeight()I
    move-result p1
  :L2
    sub-int p1, v1, p1
  :L3
  .line 3628
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->labelRect:Landroid/graphics/Rect;
    invoke-virtual { v2, v0, p1, p2, v1 }, Landroid/graphics/Rect;->set(IIII)V
    return-void
.end method

.method private calculateStartTrackCornerSize(F)F
  .registers 4
  .line 2754
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L4
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->hasGapBetweenThumbAndTrack()Z
    move-result v0
    if-nez v0, :L0
    goto :L4
  :L0
  .line 2757
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v0
    if-nez v0, :L2
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
    const/4 v0, 0
    goto :L3
  :L2
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L3
  .line 2758
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->valueToX(F)F
    move-result v0
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v1, v1
    sub-float/2addr v0, v1
    cmpg-float v1, v0, p1
    if-gez v1, :L4
  .line 2760
    iget p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackInsideCornerSize:I
    int-to-float p1, p1
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(FF)F
    move-result p1
  :L4
    return p1
.end method

.method private calculateStepIncrement()F
  .registers 3
  .line 3917
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-nez v1, :L0
    const/high16 v0, 16256
  :L0
    return v0
.end method

.method private calculateStepIncrement(I)F
  .registers 5
  .line 3925
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateStepIncrement()F
    move-result v0
  .line 3926
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    sub-float/2addr v1, v2
    div-float/2addr v1, v0
    int-to-float p1, p1
    cmpg-float v2, v1, p1
    if-gtz v2, :L0
    return v0
  :L0
    div-float/2addr v1, p1
  .line 3931
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    int-to-float p1, p1
    mul-float/2addr p1, v0
    return p1
.end method

.method private calculateTrackCenter()I
  .registers 5
  .line 2577
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->widgetThickness:I
    div-int/lit8 v0, v0, 2
  .line 2578
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->labelBehavior:I
    const/4 v2, 1
    const/4 v3, 0
    if-eq v1, v2, :L0
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->shouldAlwaysShowLabel()Z
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 2579
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v1, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tooltip/TooltipDrawable;
    invoke-virtual { v1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->getIntrinsicHeight()I
    move-result v3
  :L1
    add-int/2addr v0, v3
    return v0
.end method

.method private calculateTrackIconBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;IIZ)V
  .registers 8
  .line 2833
    iget v0, p1, Landroid/graphics/RectF;->right:F
    iget v1, p1, Landroid/graphics/RectF;->left:F
    sub-float/2addr v0, v1
    mul-int/lit8 v1, p4, 2
    add-int/2addr v1, p3
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-ltz v0, :L5
  .line 2835
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v0
    if-nez v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    xor-int/2addr p5, v0
    if-eqz p5, :L3
  .line 2836
    iget p1, p1, Landroid/graphics/RectF;->left:F
    int-to-float p4, p4
    add-float/2addr p1, p4
    goto :L4
  :L3
  .line 2837
    iget p1, p1, Landroid/graphics/RectF;->right:F
    int-to-float p4, p4
    sub-float/2addr p1, p4
    int-to-float p4, p3
    sub-float/2addr p1, p4
  :L4
  .line 2838
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateTrackCenter()I
    move-result p4
    int-to-float p4, p4
    int-to-float p3, p3
    const/high16 p5, 16384
    div-float p5, p3, p5
    sub-float/2addr p4, p5
    add-float p5, p1, p3
    add-float/2addr p3, p4
  .line 2841
    invoke-virtual { p2, p1, p4, p5, p3 }, Landroid/graphics/RectF;->set(FFFF)V
    goto :L6
  :L5
  .line 2844
    invoke-virtual { p2 }, Landroid/graphics/RectF;->setEmpty()V
  :L6
    return-void
.end method

.method private convertToTickVisibilityMode(Z)I
  .registers 2
    if-eqz p1, :L0
    const/4 p1, 0
    goto :L1
  :L0
    const/4 p1, 2
  :L1
    return p1
.end method

.method private createLabelAnimator(Z)Landroid/animation/ValueAnimator;
  .registers 6
    const/4 v0, 0
    const/high16 v1, 16256
    if-eqz p1, :L0
    move v2, v0
    goto :L1
  :L0
    move v2, v1
  :L1
    if-eqz p1, :L2
  .line 3392
    iget-object v3, p0, Lcom/google/android/material/slider/BaseSlider;->labelsOutAnimator:Landroid/animation/ValueAnimator;
    goto :L3
  :L2
    iget-object v3, p0, Lcom/google/android/material/slider/BaseSlider;->labelsInAnimator:Landroid/animation/ValueAnimator;
  :L3
  .line 3391
    invoke-static { v3, v2 }, Lcom/google/android/material/slider/BaseSlider;->getAnimatorCurrentValueOrDefault(Landroid/animation/ValueAnimator;F)F
    move-result v2
    if-eqz p1, :L4
    move v0, v1
  :L4
    const/4 v1, 2
  .line 3394
    new-array v1, v1, [F
    const/4 v3, 0
    aput v2, v1, v3
    const/4 v2, 1
    aput v0, v1, v2
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
    if-eqz p1, :L5
  .line 3400
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object p1
    sget v1, Lcom/google/android/material/slider/BaseSlider;->LABEL_ANIMATION_ENTER_DURATION_ATTR:I
    const/16 v2, 83
  .line 3399
    invoke-static { p1, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result p1
  .line 3405
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/google/android/material/slider/BaseSlider;->LABEL_ANIMATION_ENTER_EASING_ATTR:I
    sget-object v3, Lcom/google/android/material/animation/AnimationUtils;->DECELERATE_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 3404
    invoke-static { v1, v2, v3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object v1
    goto :L6
  :L5
  .line 3411
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object p1
    sget v1, Lcom/google/android/material/slider/BaseSlider;->LABEL_ANIMATION_EXIT_DURATION_ATTR:I
    const/16 v2, 117
  .line 3410
    invoke-static { p1, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result p1
  .line 3416
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/google/android/material/slider/BaseSlider;->LABEL_ANIMATION_EXIT_EASING_ATTR:I
    sget-object v3, Lcom/google/android/material/animation/AnimationUtils;->FAST_OUT_LINEAR_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 3415
    invoke-static { v1, v2, v3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object v1
  :L6
    int-to-long v2, p1
  .line 3420
    invoke-virtual { v0, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 3421
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 3422
    new-instance p1, Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda0;
    invoke-direct { p1, p0 }, Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/slider/BaseSlider;)V
    invoke-virtual { v0, p1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    return-object v0
.end method

.method private createLabelPool()V
  .registers 5
  .line 908
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-le v0, v1, :L2
  .line 909
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v2
    invoke-interface { v0, v1, v2 }, Ljava/util/List;->subList(II)Ljava/util/List;
    move-result-object v0
  .line 910
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/tooltip/TooltipDrawable;
  .line 911
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isAttachedToWindow()Z
    move-result v3
    if-eqz v3, :L0
  .line 912
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->detachLabelFromContentView(Lcom/google/android/material/tooltip/TooltipDrawable;)V
    goto :L0
  :L1
  .line 915
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  :L2
  .line 919
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 0
    if-ge v0, v1, :L3
  .line 923
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object v0
    const/4 v1, 0
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->labelStyle:I
    invoke-static { v0, v1, v2, v3 }, Lcom/google/android/material/tooltip/TooltipDrawable;->createFromAttributes(Landroid/content/Context;Landroid/util/AttributeSet;II)Lcom/google/android/material/tooltip/TooltipDrawable;
    move-result-object v0
  .line 924
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 925
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isAttachedToWindow()Z
    move-result v1
    if-eqz v1, :L2
  .line 926
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->attachLabelToContentView(Lcom/google/android/material/tooltip/TooltipDrawable;)V
    goto :L2
  :L3
  .line 931
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L4
    goto :L5
  :L4
    move v2, v1
  :L5
  .line 932
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L6
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L7
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tooltip/TooltipDrawable;
    int-to-float v3, v2
  .line 933
    invoke-virtual { v1, v3 }, Lcom/google/android/material/tooltip/TooltipDrawable;->setStrokeWidth(F)V
    goto :L6
  :L7
    return-void
.end method

.method private detachLabelFromContentView(Lcom/google/android/material/tooltip/TooltipDrawable;)V
  .registers 4
  .line 2464
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->getContentView(Landroid/view/View;)Landroid/view/ViewGroup;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 2469
    invoke-virtual { v0 }, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V
  .line 2470
    invoke-virtual { p1, v0 }, Lcom/google/android/material/tooltip/TooltipDrawable;->detachView(Landroid/view/View;)V
    return-void
.end method

.method private dimenToValue(F)F
  .registers 4
    const/4 v0, 0
    cmpl-float v1, p1, v0
    if-nez v1, :L0
    return v0
  :L0
  .line 3335
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v0, v0
    sub-float/2addr p1, v0
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    int-to-float v0, v0
    div-float/2addr p1, v0
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    sub-float v1, v0, v1
    mul-float/2addr p1, v1
    add-float/2addr p1, v0
    return p1
.end method

.method private dispatchOnChangedFromUser(I)V
  .registers 6
  .line 3693
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->changeListeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/slider/BaseOnChangeListener;
  .line 3694
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Float;
    invoke-virtual { v2 }, Ljava/lang/Float;->floatValue()F
    move-result v2
    const/4 v3, 1
    invoke-interface { v1, p0, v2, v3 }, Lcom/google/android/material/slider/BaseOnChangeListener;->onValueChange(Ljava/lang/Object;FZ)V
    goto :L0
  :L1
  .line 3696
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-eqz v0, :L2
  .line 3697
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->scheduleAccessibilityEventSender(I)V
  :L2
    return-void
.end method

.method private dispatchOnChangedProgrammatically()V
  .registers 6
  .line 3684
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->changeListeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/slider/BaseOnChangeListener;
  .line 3685
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Float;
  .line 3686
    invoke-virtual { v3 }, Ljava/lang/Float;->floatValue()F
    move-result v3
    const/4 v4, 0
    invoke-interface { v1, p0, v3, v4 }, Lcom/google/android/material/slider/BaseOnChangeListener;->onValueChange(Ljava/lang/Object;FZ)V
    goto :L1
  :L2
    return-void
.end method

.method private drawActiveTracks(Landroid/graphics/Canvas;II)V
  .registers 20
    move-object/from16 v6, p0
  .line 2691
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/slider/BaseSlider;->getActiveRange()[F
    move-result-object v7
  .line 2692
    iget v0, v6, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v1, v0
    const/4 v8, 1
    aget v2, v7, v8
    move/from16 v3, p2
    int-to-float v3, v3
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    int-to-float v0, v0
    const/4 v9, 0
  .line 2693
    aget v2, v7, v9
    mul-float/2addr v2, v3
    add-float/2addr v0, v2
    cmpl-float v2, v0, v1
    if-ltz v2, :L0
  .line 2695
    iget-object v0, v6, Lcom/google/android/material/slider/BaseSlider;->activeTrackRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->setEmpty()V
    return-void
  :L0
  .line 2699
    sget-object v2, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->NONE:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
  .line 2700
    iget-object v3, v6, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ne v3, v8, :L3
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/slider/BaseSlider;->isCentered()Z
    move-result v3
    if-nez v3, :L3
  .line 2701
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v2
    if-nez v2, :L2
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v2
    if-eqz v2, :L1
    goto :L2
  :L1
    sget-object v2, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->LEFT:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    goto :L3
  :L2
    sget-object v2, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->RIGHT:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
  :L3
    move-object v10, v2
    move v11, v9
  :L4
  .line 2704
    iget-object v2, v6, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v11, v2, :L18
  .line 2705
    iget-object v2, v6, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-le v2, v8, :L7
    if-lez v11, :L5
  .line 2707
    iget-object v0, v6, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    add-int/lit8 v1, v11, -1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    invoke-direct { v6, v0 }, Lcom/google/android/material/slider/BaseSlider;->valueToX(F)F
    move-result v0
  :L5
  .line 2709
    iget-object v1, v6, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v1, v11 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    invoke-direct { v6, v1 }, Lcom/google/android/material/slider/BaseSlider;->valueToX(F)F
    move-result v1
  .line 2710
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v2
    if-nez v2, :L6
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v2
    if-eqz v2, :L7
  :L6
    move v15, v1
    move v1, v0
    move v0, v15
  :L7
  .line 2717
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackCornerSize()I
    move-result v2
  .line 2718
    invoke-virtual { v10 }, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->ordinal()I
    move-result v3
    if-eq v3, v8, :L13
    const/4 v4, 2
    if-eq v3, v4, :L12
    const/4 v4, 3
    if-eq v3, v4, :L8
    goto :L11
  :L8
  .line 2720
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/slider/BaseSlider;->isCentered()Z
    move-result v3
    if-nez v3, :L9
  .line 2721
    iget v3, v6, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    int-to-float v4, v3
    add-float/2addr v0, v4
    goto :L14
  :L9
  .line 2723
    aget v3, v7, v8
    const/high16 v4, 16128
    cmpl-float v3, v3, v4
    if-nez v3, :L10
  .line 2724
    iget v3, v6, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    int-to-float v3, v3
    add-float/2addr v0, v3
    goto :L11
  :L10
  .line 2725
    aget v3, v7, v9
    cmpl-float v3, v3, v4
    if-nez v3, :L11
  .line 2726
    iget v3, v6, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    goto :L14
  :L11
    move v12, v0
    move v13, v1
    goto :L15
  :L12
  .line 2734
    iget v3, v6, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    int-to-float v3, v3
    add-float/2addr v0, v3
    int-to-float v3, v2
    add-float/2addr v1, v3
    goto :L11
  :L13
    int-to-float v3, v2
    sub-float/2addr v0, v3
  .line 2731
    iget v3, v6, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
  :L14
    int-to-float v3, v3
    sub-float/2addr v1, v3
    goto :L11
  :L15
    cmpl-float v0, v12, v13
    if-ltz v0, :L16
  .line 2743
    iget-object v0, v6, Lcom/google/android/material/slider/BaseSlider;->activeTrackRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->setEmpty()V
    move/from16 v14, p3
    goto :L17
  :L16
  .line 2747
    iget-object v0, v6, Lcom/google/android/material/slider/BaseSlider;->activeTrackRect:Landroid/graphics/RectF;
    move/from16 v14, p3
    int-to-float v1, v14
    iget v3, v6, Lcom/google/android/material/slider/BaseSlider;->trackThickness:I
    int-to-float v4, v3
    const/high16 v5, 16384
    div-float/2addr v4, v5
    sub-float v4, v1, v4
    int-to-float v3, v3
    div-float/2addr v3, v5
    add-float/2addr v1, v3
    invoke-virtual { v0, v12, v4, v13, v1 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 2749
    iget-object v3, v6, Lcom/google/android/material/slider/BaseSlider;->activeTrackPaint:Landroid/graphics/Paint;
    iget-object v4, v6, Lcom/google/android/material/slider/BaseSlider;->activeTrackRect:Landroid/graphics/RectF;
    int-to-float v5, v2
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object v2, v3
    move-object v3, v4
    move v4, v5
    move-object v5, v10
    invoke-direct/range { v0 .. v5 }, Lcom/google/android/material/slider/BaseSlider;->updateTrack(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FLcom/google/android/material/slider/BaseSlider$FullCornerDirection;)V
  :L17
    add-int/lit8 v11, v11, 1
    move v0, v12
    move v1, v13
    goto/16 :L4
  :L18
    return-void
.end method

.method private drawInactiveTrackSection(FFFFLandroid/graphics/Canvas;Landroid/graphics/RectF;Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;)V
  .registers 15
    sub-float v0, p2, p1
  .line 2670
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackCornerSize()I
    move-result v1
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    sub-int/2addr v1, v2
    int-to-float v1, v1
    cmpl-float v0, v0, v1
    if-lez v0, :L0
  .line 2671
    invoke-virtual { p6, p1, p3, p2, p4 }, Landroid/graphics/RectF;->set(FFFF)V
    goto :L1
  :L0
  .line 2673
    invoke-virtual { p6 }, Landroid/graphics/RectF;->setEmpty()V
  :L1
  .line 2675
    iget-object v3, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackPaint:Landroid/graphics/Paint;
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackCornerSize()I
    move-result p1
    int-to-float v5, p1
    move-object v1, p0
    move-object v2, p5
    move-object v4, p6
    move-object v6, p7
    invoke-direct/range { v1 .. v6 }, Lcom/google/android/material/slider/BaseSlider;->updateTrack(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FLcom/google/android/material/slider/BaseSlider$FullCornerDirection;)V
    return-void
.end method

.method private drawInactiveTracks(Landroid/graphics/Canvas;II)V
  .registers 18
    move-object v8, p0
    move/from16 v9, p2
  .line 2640
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getActiveRange()[F
    move-result-object v10
    move/from16 v0, p3
    int-to-float v0, v0
  .line 2641
    iget v1, v8, Lcom/google/android/material/slider/BaseSlider;->trackThickness:I
    int-to-float v2, v1
    const/high16 v3, 16384
    div-float/2addr v2, v3
    sub-float v11, v0, v2
    int-to-float v1, v1
    div-float/2addr v1, v3
    add-float v12, v0, v1
  .line 2644
    iget v0, v8, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
  .line 2645
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackCornerSize()I
    move-result v1
    sub-int/2addr v0, v1
    int-to-float v1, v0
    iget v0, v8, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v0, v0
    const/4 v2, 0
    aget v2, v10, v2
    int-to-float v13, v9
    mul-float/2addr v2, v13
    add-float/2addr v0, v2
    iget v2, v8, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    int-to-float v2, v2
    sub-float v2, v0, v2
    iget-object v6, v8, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackLeftRect:Landroid/graphics/RectF;
    sget-object v7, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->LEFT:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    move-object v0, p0
    move v3, v11
    move v4, v12
    move-object v5, p1
  .line 2644
    invoke-direct/range { v0 .. v7 }, Lcom/google/android/material/slider/BaseSlider;->drawInactiveTrackSection(FFFFLandroid/graphics/Canvas;Landroid/graphics/RectF;Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;)V
  .line 2652
    iget v0, v8, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v1, v0
    const/4 v2, 1
    aget v2, v10, v2
    mul-float/2addr v2, v13
    add-float/2addr v1, v2
    iget v2, v8, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    int-to-float v2, v2
    add-float/2addr v1, v2
    add-int/2addr v0, v9
  .line 2654
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getTrackCornerSize()I
    move-result v2
    add-int/2addr v0, v2
    int-to-float v2, v0
    iget-object v6, v8, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackRightRect:Landroid/graphics/RectF;
    sget-object v7, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->RIGHT:Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;
    move-object v0, p0
  .line 2652
    invoke-direct/range { v0 .. v7 }, Lcom/google/android/material/slider/BaseSlider;->drawInactiveTrackSection(FFFFLandroid/graphics/Canvas;Landroid/graphics/RectF;Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;)V
    return-void
.end method

.method private drawStopIndicator(Landroid/graphics/Canvas;FF)V
  .registers 9
  .line 3022
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
  .line 3023
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->valueToX(F)F
    move-result v1
  .line 3024
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    int-to-float v2, v2
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    int-to-float v3, v3
    const/high16 v4, 16384
    div-float/2addr v3, v4
    add-float/2addr v2, v3
    sub-float v3, v1, v2
    cmpl-float v3, p2, v3
    if-ltz v3, :L0
    add-float/2addr v1, v2
    cmpg-float v1, p2, v1
    if-gtz v1, :L0
    return-void
  :L1
  .line 3029
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L2
  .line 3030
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->stopIndicatorPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, p3, p2, v0 }, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V
    goto :L3
  :L2
  .line 3032
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->stopIndicatorPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, p2, p3, v0 }, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V
  :L3
    return-void
.end method

.method private drawThumbDrawable(Landroid/graphics/Canvas;IIFLandroid/graphics/drawable/Drawable;)V
  .registers 7
  .line 3060
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 3061
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L0
  .line 3062
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V
  :L0
  .line 3064
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
  .line 3066
    invoke-direct { p0, p4 }, Lcom/google/android/material/slider/BaseSlider;->normalizeValue(F)F
    move-result p4
    int-to-float p2, p2
    mul-float/2addr p4, p2
    float-to-int p2, p4
    add-int/2addr v0, p2
    int-to-float p2, v0
  .line 3067
    invoke-virtual { p5 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object p4
    invoke-virtual { p4 }, Landroid/graphics/Rect;->width()I
    move-result p4
    int-to-float p4, p4
    const/high16 v0, 16384
    div-float/2addr p4, v0
    sub-float/2addr p2, p4
    int-to-float p3, p3
  .line 3068
    invoke-virtual { p5 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object p4
    invoke-virtual { p4 }, Landroid/graphics/Rect;->height()I
    move-result p4
    int-to-float p4, p4
    div-float/2addr p4, v0
    sub-float/2addr p3, p4
  .line 3064
    invoke-virtual { p1, p2, p3 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 3069
    invoke-virtual { p5, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 3070
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    return-void
.end method

.method private drawThumbs(Landroid/graphics/Canvas;II)V
  .registers 12
    const/4 v0, 0
  :L0
  .line 3037
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ge v0, v1, :L5
  .line 3038
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v6
  .line 3039
    iget-object v7, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v7, :L1
    move-object v2, p0
    move-object v3, p1
    move v4, p2
    move v5, p3
  .line 3040
    invoke-direct/range { v2 .. v7 }, Lcom/google/android/material/slider/BaseSlider;->drawThumbDrawable(Landroid/graphics/Canvas;IIFLandroid/graphics/drawable/Drawable;)V
    goto :L4
  :L1
  .line 3041
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawablesForValues:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L2
  .line 3042
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawablesForValues:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    move-object v7, v1
    check-cast v7, Landroid/graphics/drawable/Drawable;
    move-object v2, p0
    move-object v3, p1
    move v4, p2
    move v5, p3
    invoke-direct/range { v2 .. v7 }, Lcom/google/android/material/slider/BaseSlider;->drawThumbDrawable(Landroid/graphics/Canvas;IIFLandroid/graphics/drawable/Drawable;)V
    goto :L4
  :L2
  .line 3046
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isEnabled()Z
    move-result v1
    if-nez v1, :L3
  .line 3047
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v1, v1
  .line 3048
    invoke-direct { p0, v6 }, Lcom/google/android/material/slider/BaseSlider;->normalizeValue(F)F
    move-result v2
    int-to-float v3, p2
    mul-float/2addr v2, v3
    add-float/2addr v1, v2
    int-to-float v2, p3
  .line 3050
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getThumbRadius()I
    move-result v3
    int-to-float v3, v3
    iget-object v4, p0, Lcom/google/android/material/slider/BaseSlider;->thumbPaint:Landroid/graphics/Paint;
  .line 3047
    invoke-virtual { p1, v1, v2, v3, v4 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L3
  .line 3053
    iget-object v7, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-object v2, p0
    move-object v3, p1
    move v4, p2
    move v5, p3
    invoke-direct/range { v2 .. v7 }, Lcom/google/android/material/slider/BaseSlider;->drawThumbDrawable(Landroid/graphics/Canvas;IIFLandroid/graphics/drawable/Drawable;)V
  :L4
    add-int/lit8 v0, v0, 1
    goto :L0
  :L5
    return-void
.end method

.method private drawTicks(IILandroid/graphics/Canvas;Landroid/graphics/Paint;)V
  .registers 8
  :L0
    if-ge p1, p2, :L5
  .line 2981
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    add-int/lit8 v1, p1, 1
    aget v0, v0, v1
    goto :L2
  :L1
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    aget v0, v0, p1
  :L2
  .line 2982
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->isOverlappingThumb(F)Z
    move-result v1
    if-nez v1, :L4
  .line 2983
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isCentered()Z
    move-result v1
    if-eqz v1, :L3
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->isOverlappingCenterGap(F)Z
    move-result v0
    if-eqz v0, :L3
    goto :L4
  :L3
  .line 2986
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    aget v1, v0, p1
    add-int/lit8 v2, p1, 1
    aget v0, v0, v2
    invoke-virtual { p3, v1, v0, p4 }, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V
  :L4
    add-int/lit8 p1, p1, 2
    goto :L0
  :L5
    return-void
.end method

.method private drawTrackIcon(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;)V
  .registers 5
  .line 2819
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L0
  .line 2820
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, p2 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  :L0
  .line 2822
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->iconRect:Landroid/graphics/Rect;
    invoke-virtual { p2, v0 }, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V
  .line 2823
    iget-object p2, p0, Lcom/google/android/material/slider/BaseSlider;->iconRect:Landroid/graphics/Rect;
    invoke-virtual { p3, p2 }, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
  .line 2824
    invoke-virtual { p3, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    return-void
.end method

.method private drawTrackIcons(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;)V
  .registers 7
  .line 2781
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->hasTrackIcons()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 2785
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 1
    if-le v0, v1, :L1
  .line 2786
    sget-object v0, Lcom/google/android/material/slider/BaseSlider;->TAG:Ljava/lang/String;
    const-string v2, "Track icons can only be used when only 1 thumb is present."
    invoke-static { v0, v2 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 2790
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStart:Landroid/graphics/drawable/Drawable;
    invoke-direct { p0, p1, p2, v0, v1 }, Lcom/google/android/material/slider/BaseSlider;->calculateBoundsAndDrawTrackIcon(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;Z)V
  .line 2791
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStart:Landroid/graphics/drawable/Drawable;
    invoke-direct { p0, p1, p3, v0, v1 }, Lcom/google/android/material/slider/BaseSlider;->calculateBoundsAndDrawTrackIcon(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;Z)V
  .line 2793
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEnd:Landroid/graphics/drawable/Drawable;
    const/4 v1, 0
    invoke-direct { p0, p1, p2, v0, v1 }, Lcom/google/android/material/slider/BaseSlider;->calculateBoundsAndDrawTrackIcon(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;Z)V
  .line 2794
    iget-object p2, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEnd:Landroid/graphics/drawable/Drawable;
    invoke-direct { p0, p1, p3, p2, v1 }, Lcom/google/android/material/slider/BaseSlider;->calculateBoundsAndDrawTrackIcon(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/drawable/Drawable;Z)V
    return-void
.end method

.method private ensureLabelsAdded()V
  .registers 5
  .line 3540
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelsAreAnimatedIn:Z
    if-nez v0, :L0
    const/4 v0, 1
  .line 3541
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelsAreAnimatedIn:Z
  .line 3542
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->createLabelAnimator(Z)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelsInAnimator:Landroid/animation/ValueAnimator;
    const/4 v1, 0
  .line 3543
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->labelsOutAnimator:Landroid/animation/ValueAnimator;
  .line 3544
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  :L0
  .line 3547
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
  :L1
  .line 3549
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v1, v2, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
  .line 3550
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    if-ne v1, v2, :L2
    goto :L3
  :L2
  .line 3555
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/tooltip/TooltipDrawable;
    iget-object v3, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v3, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Float;
    invoke-virtual { v3 }, Ljava/lang/Float;->floatValue()F
    move-result v3
    invoke-direct { p0, v2, v3 }, Lcom/google/android/material/slider/BaseSlider;->setValueForLabel(Lcom/google/android/material/tooltip/TooltipDrawable;F)V
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
  .line 3558
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L5
  .line 3565
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/tooltip/TooltipDrawable;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setValueForLabel(Lcom/google/android/material/tooltip/TooltipDrawable;F)V
    return-void
  :L5
  .line 3559
    new-instance v0, Ljava/lang/IllegalStateException;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
  .line 3561
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v1, v2 }, [Ljava/lang/Object;
    move-result-object v1
  .line 3560
    const-string v2, "Not enough labels(%d) to display all the values(%d)"
    invoke-static { v2, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private ensureLabelsRemoved()V
  .registers 3
  .line 3513
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelsAreAnimatedIn:Z
    if-eqz v0, :L0
    const/4 v0, 0
  .line 3514
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelsAreAnimatedIn:Z
  .line 3515
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->createLabelAnimator(Z)Landroid/animation/ValueAnimator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelsOutAnimator:Landroid/animation/ValueAnimator;
    const/4 v1, 0
  .line 3516
    iput-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->labelsInAnimator:Landroid/animation/ValueAnimator;
  .line 3517
    new-instance v1, Lcom/google/android/material/slider/BaseSlider$1;
    invoke-direct { v1, p0 }, Lcom/google/android/material/slider/BaseSlider$1;-><init>(Lcom/google/android/material/slider/BaseSlider;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 3532
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelsOutAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  :L0
    return-void
.end method

.method private focusThumbOnFocusGained(I)V
  .registers 5
    const/4 v0, 1
    const v1, 2147483647
    if-eq p1, v0, :L3
    const/4 v0, 2
    const/high16 v2, -32768
    if-eq p1, v0, :L2
    const/16 v0, 17
    if-eq p1, v0, :L1
    const/16 v0, 66
    if-eq p1, v0, :L0
    goto :L4
  :L0
  .line 3959
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->moveFocusInAbsoluteDirection(I)Z
    goto :L4
  :L1
  .line 3953
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->moveFocusInAbsoluteDirection(I)Z
    goto :L4
  :L2
  .line 3956
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->moveFocus(I)Z
    goto :L4
  :L3
  .line 3950
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->moveFocus(I)Z
  :L4
    return-void
.end method

.method private formatValue(F)Ljava/lang/String;
  .registers 3
  .line 3569
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->hasLabelFormatter()Z
    move-result v0
    if-eqz v0, :L0
  .line 3570
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->formatter:Lcom/google/android/material/slider/LabelFormatter;
    invoke-interface { v0, p1 }, Lcom/google/android/material/slider/LabelFormatter;->getFormattedValue(F)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
    float-to-int v0, p1
    int-to-float v0, v0
    cmpl-float v0, v0, p1
    if-nez v0, :L1
  .line 3573
    const-string v0, "%.0f"
    goto :L2
  :L1
    const-string v0, "%.2f"
  :L2
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { v0, p1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private getActiveRange()[F
  .registers 7
  .line 2622
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
  .line 2623
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 1
    sub-int/2addr v3, v4
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Float;
    invoke-virtual { v2 }, Ljava/lang/Float;->floatValue()F
    move-result v2
  .line 2624
    iget-object v3, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ne v3, v4, :L0
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
  :L0
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->normalizeValue(F)F
    move-result v0
  .line 2625
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->normalizeValue(F)F
    move-result v2
  .line 2628
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isCentered()Z
    move-result v3
    if-eqz v3, :L1
    const/high16 v0, 16128
  .line 2629
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v3
  .line 2630
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    move v0, v3
  :L1
  .line 2634
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isCentered()Z
    move-result v3
    const/4 v5, 2
    if-nez v3, :L3
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v3
    if-nez v3, :L2
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v3
    if-eqz v3, :L3
  :L2
  .line 2635
    new-array v3, v5, [F
    aput v2, v3, v1
    aput v0, v3, v4
    goto :L4
  :L3
  .line 2636
    new-array v3, v5, [F
    aput v0, v3, v1
    aput v2, v3, v4
  :L4
    return-object v3
.end method

.method private static getAnimatorCurrentValueOrDefault(Landroid/animation/ValueAnimator;F)F
  .registers 3
    if-eqz p0, :L0
  .line 3370
    invoke-virtual { p0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
  .line 3371
    invoke-virtual { p0 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
  .line 3372
    invoke-virtual { p0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
    return p1
.end method

.method private getClampedValue(IF)F
  .registers 6
  .line 3320
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getMinSeparation()F
    move-result v0
  .line 3321
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->separationUnit:I
    if-nez v1, :L0
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->dimenToValue(F)F
    move-result v0
  :L0
  .line 3322
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v1
    if-nez v1, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v1
    if-eqz v1, :L2
  :L1
    neg-float v0, v0
  :L2
    add-int/lit8 v1, p1, 1
  .line 3326
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-lt v1, v2, :L3
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    goto :L4
  :L3
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    sub-float/2addr v1, v0
  :L4
    add-int/lit8 p1, p1, -1
    if-gez p1, :L5
  .line 3327
    iget p1, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    goto :L6
  :L5
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    add-float/2addr p1, v0
  :L6
  .line 3328
    invoke-static { p2, p1, v1 }, Landroidx/core/math/MathUtils;->clamp(FFF)F
    move-result p1
    return p1
.end method

.method private getColorForState(Landroid/content/res/ColorStateList;)I
  .registers 4
  .line 3738
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getDrawableState()[I
    move-result-object v0
    invoke-virtual { p1 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result p1
    return p1
.end method

.method private getContentViewOverlay()Landroid/view/ViewOverlay;
  .registers 2
  .line 2385
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->getContentView(Landroid/view/View;)Landroid/view/ViewGroup;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
  .line 2386
    invoke-virtual { v0 }, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;
    move-result-object v0
  :L1
    return-object v0
.end method

.method private getCornerRadii(FF)[F
  .registers 13
  .line 2933
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    const/4 v1, 7
    const/4 v2, 6
    const/4 v3, 5
    const/4 v4, 4
    const/4 v5, 3
    const/4 v6, 2
    const/4 v7, 1
    const/4 v8, 0
    const/16 v9, 8
    if-eqz v0, :L0
  .line 2934
    new-array v0, v9, [F
    aput p1, v0, v8
    aput p1, v0, v7
    aput p1, v0, v6
    aput p1, v0, v5
    aput p2, v0, v4
    aput p2, v0, v3
    aput p2, v0, v2
    aput p2, v0, v1
    return-object v0
  :L0
  .line 2938
    new-array v0, v9, [F
    aput p1, v0, v8
    aput p1, v0, v7
    aput p2, v0, v6
    aput p2, v0, v5
    aput p2, v0, v4
    aput p2, v0, v3
    aput p1, v0, v2
    aput p1, v0, v1
    return-object v0
.end method

.method private getDesiredTickCount()I
  .registers 3
  .line 2544
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    sub-float/2addr v0, v1
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    div-float/2addr v0, v1
    const/high16 v1, 16256
    add-float/2addr v0, v1
    float-to-int v0, v0
    return v0
.end method

.method private getMaxTickCount()I
  .registers 3
  .line 2548
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->minTickSpacing:I
    div-int/2addr v0, v1
    add-int/lit8 v0, v0, 1
    return v0
.end method

.method private getValueOfTouchPosition()F
  .registers 7
  .line 3349
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->touchPosition:F
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->snapPosition(F)D
    move-result-wide v0
  .line 3352
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v2
    if-nez v2, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v2
    if-eqz v2, :L1
  :L0
    const-wide/high16 v2, 16368
    sub-double v0, v2, v0
  :L1
  .line 3355
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    sub-float/2addr v2, v3
    float-to-double v4, v2
    mul-double/2addr v0, v4
    float-to-double v2, v3
    add-double/2addr v0, v2
    double-to-float v0, v0
    return v0
.end method

.method private getValueOfTouchPositionAbsolute()F
  .registers 4
  .line 3281
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->touchPosition:F
  .line 3282
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v1
    if-nez v1, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v1
    if-eqz v1, :L1
  :L0
    const/high16 v1, 16256
    sub-float v0, v1, v0
  :L1
  .line 3285
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    sub-float/2addr v1, v2
    mul-float/2addr v0, v1
    add-float/2addr v0, v2
    return v0
.end method

.method private hasGapBetweenThumbAndTrack()Z
  .registers 2
  .line 2849
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    if-lez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private hasTrackIcons()Z
  .registers 2
  .line 2798
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStart:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L1
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEnd:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L1
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStart:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L1
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEnd:Landroid/graphics/drawable/Drawable;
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

.method private initializeCustomThumbDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1052
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 1053
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->adjustCustomThumbDrawableBounds(Landroid/graphics/drawable/Drawable;)V
    return-object p1
.end method

.method private invalidateTrack()V
  .registers 3
  .line 3632
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackThickness:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 3633
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeTrackPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackThickness:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    return-void
.end method

.method private isInHorizontalScrollingContainer()Z
  .registers 5
  .line 3657
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  :L0
  .line 3658
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :L3
  .line 3659
    move-object v1, v0
    check-cast v1, Landroid/view/ViewGroup;
    const/4 v2, 1
  .line 3661
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->canScrollHorizontally(I)Z
    move-result v3
    if-nez v3, :L1
    const/4 v3, -1
    invoke-virtual { v1, v3 }, Landroid/view/ViewGroup;->canScrollHorizontally(I)Z
    move-result v3
    if-eqz v3, :L2
  :L1
  .line 3662
    invoke-virtual { v1 }, Landroid/view/ViewGroup;->shouldDelayChildPressedState()Z
    move-result v1
    if-eqz v1, :L2
    return v2
  :L2
  .line 3665
    invoke-interface { v0 }, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    goto :L0
  :L3
    const/4 v0, 0
    return v0
.end method

.method private isInVerticalScrollingContainer()Z
  .registers 5
  .line 3644
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  :L0
  .line 3645
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :L3
  .line 3646
    move-object v1, v0
    check-cast v1, Landroid/view/ViewGroup;
    const/4 v2, 1
  .line 3647
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->canScrollVertically(I)Z
    move-result v3
    if-nez v3, :L1
    const/4 v3, -1
    invoke-virtual { v1, v3 }, Landroid/view/ViewGroup;->canScrollVertically(I)Z
    move-result v3
    if-eqz v3, :L2
  :L1
  .line 3648
    invoke-virtual { v1 }, Landroid/view/ViewGroup;->shouldDelayChildPressedState()Z
    move-result v1
    if-eqz v1, :L2
    return v2
  :L2
  .line 3651
    invoke-interface { v0 }, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    goto :L0
  :L3
    const/4 v0, 0
    return v0
.end method

.method private static isMouseEvent(Landroid/view/MotionEvent;)Z
  .registers 3
    const/4 v0, 0
  .line 3671
    invoke-virtual { p0, v0 }, Landroid/view/MotionEvent;->getToolType(I)I
    move-result p0
    const/4 v1, 3
    if-ne p0, v1, :L0
    const/4 v0, 1
  :L0
    return v0
.end method

.method private isMultipleOfStepSize(D)Z
  .registers 5
  .line 694
    new-instance v0, Ljava/math/BigDecimal;
  .line 695
    invoke-static { p1, p2 }, Ljava/lang/Double;->toString(D)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V
    new-instance p1, Ljava/math/BigDecimal;
    iget p2, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
  .line 696
    invoke-static { p2 }, Ljava/lang/Float;->toString(F)Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V
    sget-object p2, Ljava/math/MathContext;->DECIMAL64:Ljava/math/MathContext;
    invoke-virtual { v0, p1, p2 }, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;
    move-result-object p1
  .line 697
    invoke-virtual { p1 }, Ljava/math/BigDecimal;->doubleValue()D
    move-result-wide p1
  .line 700
    invoke-static { p1, p2 }, Ljava/lang/Math;->round(D)J
    move-result-wide v0
    long-to-double v0, v0
    sub-double/2addr v0, p1
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide p1
    const-wide v0, 4547007122018943789L
    cmpg-double p1, p1, v0
    if-gez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private isOverlappingCenterGap(F)Z
  .registers 6
  .line 3000
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    int-to-float v0, v0
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    int-to-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    add-float/2addr v0, v1
  .line 3001
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    mul-int/lit8 v3, v3, 2
    add-int/2addr v1, v3
    int-to-float v1, v1
    div-float/2addr v1, v2
    sub-float v2, v1, v0
    cmpl-float v2, p1, v2
    if-ltz v2, :L0
    add-float/2addr v1, v0
    cmpg-float p1, p1, v1
    if-gtz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private isOverlappingThumb(F)Z
  .registers 6
  .line 2991
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    int-to-float v0, v0
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    int-to-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    add-float/2addr v0, v1
  .line 2992
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    const/4 v3, 0
    if-eqz v2, :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
  .line 2993
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->valueToX(F)F
    move-result v1
    sub-float v2, v1, v0
    cmpl-float v2, p1, v2
    if-ltz v2, :L0
    add-float/2addr v1, v0
    cmpg-float p1, p1, v1
    if-gtz p1, :L0
    const/4 v3, 1
  :L0
    return v3
.end method

.method private isPotentialHorizontalScroll(Landroid/view/MotionEvent;)Z
  .registers 2
  .line 3679
    invoke-static { p1 }, Lcom/google/android/material/slider/BaseSlider;->isMouseEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-nez p1, :L0
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->isInHorizontalScrollingContainer()Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private isPotentialVerticalScroll(Landroid/view/MotionEvent;)Z
  .registers 2
  .line 3675
    invoke-static { p1 }, Lcom/google/android/material/slider/BaseSlider;->isMouseEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-nez p1, :L0
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->isInVerticalScrollingContainer()Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private isSliderVisibleOnScreen()Z
  .registers 3
  .line 3485
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
  .line 3486
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->getContentView(Landroid/view/View;)Landroid/view/ViewGroup;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/ViewGroup;->getHitRect(Landroid/graphics/Rect;)V
  .line 3487
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->getLocalVisibleRect(Landroid/graphics/Rect;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->isThisAndAncestorsVisible()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private isThisAndAncestorsVisible()Z
  .registers 2
  .line 3493
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->thisAndAncestorsVisible:Z
    return v0
.end method

.method private loadResources(Landroid/content/res/Resources;)V
  .registers 3
  .line 515
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_slider_widget_height:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->minWidgetThickness:I
  .line 517
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_slider_track_side_padding:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->minTrackSidePadding:I
  .line 518
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
  .line 520
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_slider_thumb_radius:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbRadius:I
  .line 521
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_slider_track_height:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultTrackThickness:I
  .line 523
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_slider_tick_radius:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultTickActiveRadius:I
  .line 524
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_slider_tick_radius:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultTickInactiveRadius:I
  .line 525
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_slider_tick_min_spacing:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->minTickSpacing:I
  .line 527
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_slider_label_padding:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelPadding:I
  .line 529
    sget v0, Lcom/google/android/material/R$dimen;->m3_slider_track_icon_padding:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconPadding:I
    return-void
.end method

.method private maybeDrawCompatHalo(Landroid/graphics/Canvas;II)V
  .registers 14
  .line 3075
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->shouldDrawCompatHalo()Z
    move-result v0
    if-eqz v0, :L2
  .line 3076
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v0, v0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->normalizeValue(F)F
    move-result v1
    int-to-float p2, p2
    mul-float/2addr v1, p2
    add-float/2addr v0, v1
    int-to-float p2, p3
    const/4 p3, 2
  .line 3077
    new-array p3, p3, [F
    const/4 v1, 0
    aput v0, p3, v1
    const/4 v0, 1
    aput p2, p3, v0
  .line 3078
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result p2
    if-eqz p2, :L0
  .line 3079
    iget-object p2, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p2, p3 }, Landroid/graphics/Matrix;->mapPoints([F)V
  :L0
  .line 3081
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 28
    if-ge p2, v2, :L1
  .line 3083
    aget p2, p3, v1
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->haloRadius:I
    int-to-float v3, v2
    sub-float v5, p2, v3
    aget v3, p3, v0
    int-to-float v4, v2
    sub-float v6, v3, v4
    int-to-float v4, v2
    add-float v7, p2, v4
    int-to-float p2, v2
    add-float v8, v3, p2
    sget-object v9, Landroid/graphics/Region$Op;->UNION:Landroid/graphics/Region$Op;
    move-object v4, p1
    invoke-virtual/range { v4 .. v9 }, Landroid/graphics/Canvas;->clipRect(FFFFLandroid/graphics/Region$Op;)Z
  :L1
  .line 3090
    aget p2, p3, v1
    aget p3, p3, v0
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->haloRadius:I
    int-to-float v0, v0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->haloPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, p2, p3, v0, v1 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L2
    return-void
.end method

.method private maybeDrawStopIndicator(Landroid/graphics/Canvas;I)V
  .registers 6
  .line 3006
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackStopIndicatorSize:I
    if-lez v0, :L3
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L3
  :L0
  .line 3011
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v1
    const/4 v2, 1
    sub-int/2addr v1, v2
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    cmpg-float v0, v0, v1
    if-gez v0, :L1
  .line 3012
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->valueToX(F)F
    move-result v0
    int-to-float v1, p2
    invoke-direct { p0, p1, v0, v1 }, Lcom/google/android/material/slider/BaseSlider;->drawStopIndicator(Landroid/graphics/Canvas;FF)V
  :L1
  .line 3015
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isCentered()Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-le v0, v2, :L3
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    cmpl-float v0, v0, v1
    if-lez v0, :L3
  :L2
  .line 3016
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->valueToX(F)F
    move-result v0
    int-to-float p2, p2
    invoke-direct { p0, p1, v0, p2 }, Lcom/google/android/material/slider/BaseSlider;->drawStopIndicator(Landroid/graphics/Canvas;FF)V
  :L3
    return-void
.end method

.method private maybeDrawTicks(Landroid/graphics/Canvas;)V
  .registers 9
  .line 2948
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    if-eqz v0, :L3
    array-length v0, v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 2952
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getActiveRange()[F
    move-result-object v0
    const/4 v1, 0
  .line 2955
    aget v2, v0, v1
    iget-object v3, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    array-length v3, v3
    int-to-float v3, v3
    const/high16 v4, 16384
    div-float/2addr v3, v4
    const/high16 v5, 16256
    sub-float/2addr v3, v5
    mul-float/2addr v2, v3
    float-to-double v2, v2
  .line 2956
    invoke-static { v2, v3 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v2
    double-to-int v2, v2
    const/4 v3, 1
  .line 2959
    aget v0, v0, v3
    iget-object v6, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    array-length v6, v6
    int-to-float v6, v6
    div-float/2addr v6, v4
    sub-float/2addr v6, v5
    mul-float/2addr v0, v6
    float-to-double v4, v0
  .line 2960
    invoke-static { v4, v5 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v4
    double-to-int v0, v4
    if-lez v2, :L1
    mul-int/lit8 v4, v2, 2
  .line 2964
    iget-object v5, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTicksPaint:Landroid/graphics/Paint;
    invoke-direct { p0, v1, v4, p1, v5 }, Lcom/google/android/material/slider/BaseSlider;->drawTicks(IILandroid/graphics/Canvas;Landroid/graphics/Paint;)V
  :L1
    if-gt v2, v0, :L2
    mul-int/lit8 v2, v2, 2
    add-int/lit8 v1, v0, 1
    mul-int/lit8 v1, v1, 2
  .line 2969
    iget-object v4, p0, Lcom/google/android/material/slider/BaseSlider;->activeTicksPaint:Landroid/graphics/Paint;
    invoke-direct { p0, v2, v1, p1, v4 }, Lcom/google/android/material/slider/BaseSlider;->drawTicks(IILandroid/graphics/Canvas;Landroid/graphics/Paint;)V
  :L2
    add-int/2addr v0, v3
    mul-int/lit8 v0, v0, 2
  .line 2973
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    array-length v2, v1
    if-ge v0, v2, :L3
  .line 2974
    array-length v1, v1
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTicksPaint:Landroid/graphics/Paint;
    invoke-direct { p0, v0, v1, p1, v2 }, Lcom/google/android/material/slider/BaseSlider;->drawTicks(IILandroid/graphics/Canvas;Landroid/graphics/Paint;)V
  :L3
    return-void
.end method

.method private maybeIncreaseTrackSidePadding()Z
  .registers 7
  .line 663
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    div-int/lit8 v0, v0, 2
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbRadius:I
    sub-int/2addr v0, v1
    const/4 v1, 0
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 664
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->trackThickness:I
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->defaultTrackThickness:I
    sub-int/2addr v2, v3
    div-int/lit8 v2, v2, 2
    invoke-static { v2, v1 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 665
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->tickActiveRadius:I
    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->defaultTickActiveRadius:I
    sub-int/2addr v3, v4
    invoke-static { v3, v1 }, Ljava/lang/Math;->max(II)I
    move-result v3
  .line 666
    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->tickInactiveRadius:I
    iget v5, p0, Lcom/google/android/material/slider/BaseSlider;->defaultTickInactiveRadius:I
    sub-int/2addr v4, v5
    invoke-static { v4, v1 }, Ljava/lang/Math;->max(II)I
    move-result v4
  .line 667
    iget v5, p0, Lcom/google/android/material/slider/BaseSlider;->minTrackSidePadding:I
  .line 670
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 671
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 669
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(II)I
    move-result v0
    add-int/2addr v5, v0
  .line 673
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    if-ne v0, v5, :L0
    return v1
  :L0
  .line 676
    iput v5, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
  .line 677
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isLaidOut()Z
    move-result v0
    if-eqz v0, :L3
  .line 678
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getHeight()I
    move-result v0
    goto :L2
  :L1
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getWidth()I
    move-result v0
  :L2
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->updateTrackWidth(I)V
  :L3
    const/4 v0, 1
    return v0
.end method

.method private maybeIncreaseWidgetThickness()Z
  .registers 4
  .line 1608
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L0
  .line 1609
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getPaddingLeft()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getPaddingRight()I
    move-result v1
    goto :L1
  :L0
  .line 1611
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getPaddingTop()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getPaddingBottom()I
    move-result v1
  :L1
    add-int/2addr v0, v1
  .line 1613
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackThickness:I
    add-int/2addr v1, v0
  .line 1614
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
    add-int/2addr v2, v0
  .line 1616
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->minWidgetThickness:I
  .line 1617
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 1618
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->widgetThickness:I
    if-ne v0, v1, :L2
    const/4 v0, 0
    return v0
  :L2
  .line 1621
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->widgetThickness:I
    const/4 v0, 1
    return v0
.end method

.method private moveFocus(I)Z
  .registers 13
  .line 3859
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    int-to-long v1, v0
    int-to-long v3, p1
    add-long v5, v1, v3
  .line 3862
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    const/4 v1, 1
    sub-int/2addr p1, v1
    int-to-long v9, p1
    const-wide/16 v7, 0
    invoke-static/range { v5 .. v10 }, Landroidx/core/math/MathUtils;->clamp(JJJ)J
    move-result-wide v2
    long-to-int p1, v2
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    if-ne p1, v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 3867
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    const/4 v2, -1
    if-eq v0, v2, :L1
  .line 3868
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
  :L1
  .line 3870
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateHaloHotspot()V
  .line 3871
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return v1
.end method

.method private moveFocusInAbsoluteDirection(I)Z
  .registers 3
  .line 3883
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L2
  :L0
    const/high16 v0, -32768
    if-ne p1, v0, :L1
    const p1, 2147483647
    goto :L2
  :L1
    neg-int p1, p1
  :L2
  .line 3887
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->moveFocus(I)Z
    move-result p1
    return p1
.end method

.method private normalizeValue(F)F
  .registers 4
  .line 2683
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    sub-float/2addr p1, v0
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    sub-float/2addr v1, v0
    div-float/2addr p1, v1
  .line 2684
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v0
    if-nez v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    return p1
  :L1
    const/high16 v0, 16256
    sub-float/2addr v0, p1
    return v0
.end method

.method private onKeyDownNoActiveThumb(ILandroid/view/KeyEvent;)Ljava/lang/Boolean;
  .registers 6
    const/16 v0, 61
    const/4 v1, -1
    const/4 v2, 1
    if-eq p1, v0, :L5
    const/16 p2, 66
    if-eq p1, p2, :L4
    const/16 p2, 81
    if-eq p1, p2, :L3
    const/16 p2, 69
    if-eq p1, p2, :L2
    const/16 p2, 70
    if-eq p1, p2, :L3
    packed-switch p1, :L8
    const/4 p1, 0
    return-object p1
  :L0
  .line 3813
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->moveFocusInAbsoluteDirection(I)Z
  .line 3814
    invoke-static { v2 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
  :L1
  .line 3807
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->moveFocusInAbsoluteDirection(I)Z
  .line 3808
    invoke-static { v2 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
  :L2
  .line 3810
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->moveFocus(I)Z
  .line 3811
    invoke-static { v2 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
  :L3
  .line 3818
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->moveFocus(I)Z
  .line 3819
    invoke-static { v2 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
  :L4
  .line 3822
    iget p1, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
  .line 3823
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
  .line 3824
    invoke-static { v2 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
  :L5
  .line 3798
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->hasNoModifiers()Z
    move-result p1
    if-eqz p1, :L6
  .line 3799
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->moveFocus(I)Z
    move-result p1
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
  :L6
  .line 3802
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->isShiftPressed()Z
    move-result p1
    if-eqz p1, :L7
  .line 3803
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->moveFocus(I)Z
    move-result p1
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
  :L7
    const/4 p1, 0
  .line 3805
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    return-object p1
  :L8
  .packed-switch 21
    :L1
    :L0
    :L4
  .end packed-switch
.end method

.method private onStartTrackingTouch()V
  .registers 3
  .line 3703
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->touchListeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/slider/BaseOnSliderTouchListener;
  .line 3704
    invoke-interface { v1, p0 }, Lcom/google/android/material/slider/BaseOnSliderTouchListener;->onStartTrackingTouch(Ljava/lang/Object;)V
    goto :L0
  :L1
    return-void
.end method

.method private onStopTrackingTouch()V
  .registers 3
  .line 3710
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->touchListeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/slider/BaseOnSliderTouchListener;
  .line 3711
    invoke-interface { v1, p0 }, Lcom/google/android/material/slider/BaseOnSliderTouchListener;->onStopTrackingTouch(Ljava/lang/Object;)V
    goto :L0
  :L1
    return-void
.end method

.method private positionLabel(Lcom/google/android/material/tooltip/TooltipDrawable;F)V
  .registers 4
  .line 3590
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/slider/BaseSlider;->calculateLabelBounds(Lcom/google/android/material/tooltip/TooltipDrawable;F)V
  .line 3591
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result p2
    if-eqz p2, :L0
  .line 3592
    new-instance p2, Landroid/graphics/RectF;
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelRect:Landroid/graphics/Rect;
    invoke-direct { p2, v0 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V
  .line 3593
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, p2 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  .line 3594
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelRect:Landroid/graphics/Rect;
    invoke-virtual { p2, v0 }, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V
  :L0
  .line 3596
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->getContentView(Landroid/view/View;)Landroid/view/ViewGroup;
    move-result-object p2
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelRect:Landroid/graphics/Rect;
    invoke-static { p2, p0, v0 }, Lcom/google/android/material/internal/DescendantOffsetUtils;->offsetDescendantRect(Landroid/view/ViewGroup;Landroid/view/View;Landroid/graphics/Rect;)V
  .line 3597
    iget-object p2, p0, Lcom/google/android/material/slider/BaseSlider;->labelRect:Landroid/graphics/Rect;
    invoke-virtual { p1, p2 }, Lcom/google/android/material/tooltip/TooltipDrawable;->setBounds(Landroid/graphics/Rect;)V
    return-void
.end method

.method private processAttributes(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 11
  .line 533
    sget-object v2, Lcom/google/android/material/R$styleable;->Slider:[I
    sget v4, Lcom/google/android/material/slider/BaseSlider;->DEF_STYLE_RES:I
    const/4 v6, 0
    new-array v5, v6, [I
    move-object v0, p1
    move-object v1, p2
    move v3, p3
  .line 534
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 537
    sget p3, Lcom/google/android/material/R$styleable;->Slider_android_orientation:I
    invoke-virtual { p2, p3, v6 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p3
    invoke-virtual { p0, p3 }, Lcom/google/android/material/slider/BaseSlider;->setOrientation(I)V
  .line 539
    sget p3, Lcom/google/android/material/R$styleable;->Slider_labelStyle:I
    sget v0, Lcom/google/android/material/R$style;->Widget_MaterialComponents_Tooltip:I
  .line 540
    invoke-virtual { p2, p3, v0 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/slider/BaseSlider;->labelStyle:I
  .line 542
    sget p3, Lcom/google/android/material/R$styleable;->Slider_android_valueFrom:I
    const/4 v0, 0
    invoke-virtual { p2, p3, v0 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p3
    iput p3, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
  .line 543
    sget p3, Lcom/google/android/material/R$styleable;->Slider_android_valueTo:I
    const/high16 v1, 16256
    invoke-virtual { p2, p3, v1 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p3
    iput p3, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    const/4 p3, 1
  .line 544
    new-array v1, p3, [Ljava/lang/Float;
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    aput-object v2, v1, v6
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setValues([Ljava/lang/Float;)V
  .line 545
    sget v1, Lcom/google/android/material/R$styleable;->Slider_centered:I
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setCentered(Z)V
  .line 546
    sget v1, Lcom/google/android/material/R$styleable;->Slider_android_stepSize:I
    invoke-virtual { p2, v1, v0 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result v1
    iput v1, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
  .line 548
    invoke-static { p1 }, Lcom/google/android/material/resources/MaterialAttributes;->resolveMinimumAccessibleTouchTarget(Landroid/content/Context;)I
    move-result v1
    int-to-float v1, v1
  .line 549
    sget v2, Lcom/google/android/material/R$styleable;->Slider_minTouchTargetSize:I
  .line 552
    invoke-virtual { p2, v2, v1 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    float-to-double v1, v1
  .line 551
    invoke-static { v1, v2 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v1
    double-to-int v1, v1
    iput v1, p0, Lcom/google/android/material/slider/BaseSlider;->minTouchTargetSize:I
  .line 554
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackColor:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L0
  .line 557
    sget v2, Lcom/google/android/material/R$styleable;->Slider_trackColor:I
    goto :L1
  :L0
    sget v2, Lcom/google/android/material/R$styleable;->Slider_trackColorInactive:I
  :L1
    if-eqz v1, :L2
  .line 559
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackColor:I
    goto :L3
  :L2
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackColorActive:I
  :L3
  .line 562
    invoke-static { p1, p2, v2 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :L4
    goto :L5
  :L4
  .line 566
    sget v2, Lcom/google/android/material/R$color;->material_slider_inactive_track_color:I
    invoke-static { p1, v2 }, Landroidx/appcompat/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object v2
  :L5
  .line 563
    invoke-virtual { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->setTrackInactiveTintList(Landroid/content/res/ColorStateList;)V
  .line 569
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v1
    if-eqz v1, :L6
    goto :L7
  :L6
  .line 573
    sget v1, Lcom/google/android/material/R$color;->material_slider_active_track_color:I
    invoke-static { p1, v1 }, Landroidx/appcompat/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object v1
  :L7
  .line 570
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackActiveTintList(Landroid/content/res/ColorStateList;)V
  .line 575
    sget v1, Lcom/google/android/material/R$styleable;->Slider_thumbColor:I
  .line 576
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v1
  .line 577
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v2, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
  .line 579
    sget v1, Lcom/google/android/material/R$styleable;->Slider_thumbStrokeColor:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L8
  .line 580
    sget v1, Lcom/google/android/material/R$styleable;->Slider_thumbStrokeColor:I
  .line 581
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v1
  .line 580
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbStrokeColor(Landroid/content/res/ColorStateList;)V
  :L8
  .line 583
    sget v1, Lcom/google/android/material/R$styleable;->Slider_thumbStrokeWidth:I
    invoke-virtual { p2, v1, v0 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbStrokeWidth(F)V
  .line 585
    sget v1, Lcom/google/android/material/R$styleable;->Slider_haloColor:I
  .line 586
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v1
    if-eqz v1, :L9
    goto :L10
  :L9
  .line 590
    sget v1, Lcom/google/android/material/R$color;->material_slider_halo_color:I
    invoke-static { p1, v1 }, Landroidx/appcompat/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object v1
  :L10
  .line 587
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setHaloTintList(Landroid/content/res/ColorStateList;)V
  .line 593
    sget v1, Lcom/google/android/material/R$styleable;->Slider_tickVisibilityMode:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    const/4 v2, -1
    if-eqz v1, :L11
  .line 594
    sget v1, Lcom/google/android/material/R$styleable;->Slider_tickVisibilityMode:I
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    goto :L12
  :L11
  .line 595
    sget v1, Lcom/google/android/material/R$styleable;->Slider_tickVisible:I
    invoke-virtual { p2, v1, p3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->convertToTickVisibilityMode(Z)I
    move-result v1
  :L12
    iput v1, p0, Lcom/google/android/material/slider/BaseSlider;->tickVisibilityMode:I
  .line 597
    sget v1, Lcom/google/android/material/R$styleable;->Slider_tickColor:I
    invoke-virtual { p2, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L13
  .line 599
    sget v3, Lcom/google/android/material/R$styleable;->Slider_tickColor:I
    goto :L14
  :L13
    sget v3, Lcom/google/android/material/R$styleable;->Slider_tickColorInactive:I
  :L14
    if-eqz v1, :L15
  .line 601
    sget v1, Lcom/google/android/material/R$styleable;->Slider_tickColor:I
    goto :L16
  :L15
    sget v1, Lcom/google/android/material/R$styleable;->Slider_tickColorActive:I
  :L16
  .line 603
    invoke-static { p1, p2, v3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v3
    if-eqz v3, :L17
    goto :L18
  :L17
  .line 607
    sget v3, Lcom/google/android/material/R$color;->material_slider_inactive_tick_marks_color:I
    invoke-static { p1, v3 }, Landroidx/appcompat/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object v3
  :L18
  .line 604
    invoke-virtual { p0, v3 }, Lcom/google/android/material/slider/BaseSlider;->setTickInactiveTintList(Landroid/content/res/ColorStateList;)V
  .line 610
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v1
    if-eqz v1, :L19
    goto :L20
  :L19
  .line 614
    sget v1, Lcom/google/android/material/R$color;->material_slider_active_tick_marks_color:I
    invoke-static { p1, v1 }, Landroidx/appcompat/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object v1
  :L20
  .line 611
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setTickActiveTintList(Landroid/content/res/ColorStateList;)V
  .line 617
    sget v1, Lcom/google/android/material/R$styleable;->Slider_thumbTrackGapSize:I
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbTrackGapSize(I)V
  .line 618
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackStopIndicatorSize:I
  .line 619
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
  .line 618
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackStopIndicatorSize(I)V
  .line 620
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackCornerSize:I
  .line 621
    invoke-virtual { p2, v1, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
  .line 620
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackCornerSize(I)V
  .line 622
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackInsideCornerSize:I
    invoke-virtual { p2, v1, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackInsideCornerSize(I)V
  .line 623
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackIconActiveStart:I
  .line 624
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 623
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveStart(Landroid/graphics/drawable/Drawable;)V
  .line 625
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackIconActiveEnd:I
  .line 626
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 625
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveEnd(Landroid/graphics/drawable/Drawable;)V
  .line 627
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackIconActiveColor:I
  .line 628
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v1
  .line 627
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveColor(Landroid/content/res/ColorStateList;)V
  .line 629
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackIconInactiveStart:I
  .line 630
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 629
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveStart(Landroid/graphics/drawable/Drawable;)V
  .line 631
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackIconInactiveEnd:I
  .line 632
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 631
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveEnd(Landroid/graphics/drawable/Drawable;)V
  .line 633
    sget v1, Lcom/google/android/material/R$styleable;->Slider_trackIconInactiveColor:I
  .line 634
    invoke-static { p1, p2, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p1
  .line 633
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveColor(Landroid/content/res/ColorStateList;)V
  .line 635
    sget p1, Lcom/google/android/material/R$styleable;->Slider_trackIconSize:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconSize(I)V
  .line 637
    sget p1, Lcom/google/android/material/R$styleable;->Slider_thumbRadius:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
  .line 638
    sget v1, Lcom/google/android/material/R$styleable;->Slider_thumbWidth:I
    mul-int/lit8 p1, p1, 2
    invoke-virtual { p2, v1, p1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v1
  .line 639
    sget v2, Lcom/google/android/material/R$styleable;->Slider_thumbHeight:I
    invoke-virtual { p2, v2, p1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
  .line 640
    invoke-virtual { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbWidth(I)V
  .line 641
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbHeight(I)V
  .line 642
    sget p1, Lcom/google/android/material/R$styleable;->Slider_haloRadius:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setHaloRadius(I)V
  .line 644
    sget p1, Lcom/google/android/material/R$styleable;->Slider_thumbElevation:I
    invoke-virtual { p2, p1, v0 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbElevation(F)V
  .line 646
    sget p1, Lcom/google/android/material/R$styleable;->Slider_trackHeight:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackHeight(I)V
  .line 648
    sget p1, Lcom/google/android/material/R$styleable;->Slider_tickRadiusActive:I
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackStopIndicatorSize:I
    div-int/lit8 v0, v0, 2
  .line 649
    invoke-virtual { p2, p1, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
  .line 648
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickActiveRadius(I)V
  .line 650
    sget p1, Lcom/google/android/material/R$styleable;->Slider_tickRadiusInactive:I
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackStopIndicatorSize:I
    div-int/lit8 v0, v0, 2
  .line 651
    invoke-virtual { p2, p1, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
  .line 650
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickInactiveRadius(I)V
  .line 653
    sget p1, Lcom/google/android/material/R$styleable;->Slider_labelBehavior:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setLabelBehavior(I)V
  .line 655
    sget p1, Lcom/google/android/material/R$styleable;->Slider_android_enabled:I
    invoke-virtual { p2, p1, p3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    if-nez p1, :L21
  .line 656
    invoke-virtual { p0, v6 }, Lcom/google/android/material/slider/BaseSlider;->setEnabled(Z)V
  :L21
  .line 659
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method private scheduleAccessibilityEventSender(I)V
  .registers 4
  .line 3997
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityEventSender:Lcom/google/android/material/slider/BaseSlider$AccessibilityEventSender;
    if-nez v0, :L0
  .line 3998
    new-instance v0, Lcom/google/android/material/slider/BaseSlider$AccessibilityEventSender;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lcom/google/android/material/slider/BaseSlider$AccessibilityEventSender;-><init>(Lcom/google/android/material/slider/BaseSlider;Lcom/google/android/material/slider/BaseSlider$1;)V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityEventSender:Lcom/google/android/material/slider/BaseSlider$AccessibilityEventSender;
    goto :L1
  :L0
  .line 4000
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->removeCallbacks(Ljava/lang/Runnable;)Z
  :L1
  .line 4002
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityEventSender:Lcom/google/android/material/slider/BaseSlider$AccessibilityEventSender;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/slider/BaseSlider$AccessibilityEventSender;->setVirtualViewId(I)V
  .line 4003
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityEventSender:Lcom/google/android/material/slider/BaseSlider$AccessibilityEventSender;
    const-wide/16 v0, 200
    invoke-virtual { p0, p1, v0, v1 }, Lcom/google/android/material/slider/BaseSlider;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method private setValueForLabel(Lcom/google/android/material/tooltip/TooltipDrawable;F)V
  .registers 4
  .line 3577
    invoke-direct { p0, p2 }, Lcom/google/android/material/slider/BaseSlider;->formatValue(F)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/tooltip/TooltipDrawable;->setText(Ljava/lang/CharSequence;)V
  .line 3578
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/slider/BaseSlider;->positionLabel(Lcom/google/android/material/tooltip/TooltipDrawable;F)V
  .line 3579
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContentViewOverlay()Landroid/view/ViewOverlay;
    move-result-object p2
    if-nez p2, :L0
    return-void
  :L0
  .line 3584
    invoke-virtual { p2, p1 }, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method private setValuesInternal(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 884
    invoke-virtual { p1 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
  .line 888
    invoke-static { p1 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
  .line 890
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result v1
    if-ne v0, v1, :L0
  .line 891
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 896
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    const/4 p1, 1
  .line 897
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->dirtyConfig:Z
    const/4 p1, 0
  .line 899
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
  .line 900
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateHaloHotspot()V
  .line 901
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->createLabelPool()V
  .line 902
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->dispatchOnChangedProgrammatically()V
  .line 903
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return-void
  :L1
  .line 885
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "At least one value must be set"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private shouldAlwaysShowLabel()Z
  .registers 3
  .line 1503
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelBehavior:I
    const/4 v1, 3
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private shouldDrawCompatHalo()Z
  .registers 2
  .line 3095
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->forceDrawCompatHalo:Z
    if-nez v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v0, v0, Landroid/graphics/drawable/RippleDrawable;
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    return v0
.end method

.method private snapActiveThumbToValue(F)Z
  .registers 3
  .line 3299
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/slider/BaseSlider;->snapThumbToValue(IF)Z
    move-result p1
    return p1
.end method

.method private snapPosition(F)D
  .registers 7
  .line 3224
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-lez v1, :L0
  .line 3225
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    sub-float/2addr v1, v2
    div-float/2addr v1, v0
    float-to-int v0, v1
    int-to-float v1, v0
    mul-float/2addr p1, v1
  .line 3226
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    int-to-double v1, p1
    int-to-double v3, v0
    div-double/2addr v1, v3
    return-wide v1
  :L0
    float-to-double v0, p1
    return-wide v0
.end method

.method private snapThumbToValue(IF)Z
  .registers 7
  .line 3303
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
  .line 3306
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
    sub-float v0, p2, v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    float-to-double v0, v0
    const-wide v2, 4547007122018943789L
    cmpg-double v0, v0, v2
    if-gez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 3310
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/slider/BaseSlider;->getClampedValue(IF)F
    move-result p2
  .line 3312
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-static { p2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p2
    invoke-virtual { v0, p1, p2 }, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;
  .line 3314
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->dispatchOnChangedFromUser(I)V
    const/4 p1, 1
    return p1
.end method

.method private snapTouchPosition()Z
  .registers 2
  .line 3295
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getValueOfTouchPosition()F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->snapActiveThumbToValue(F)Z
    move-result v0
    return v0
.end method

.method private updateHaloHotspot()V
  .registers 8
  .line 2561
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->shouldDrawCompatHalo()Z
    move-result v0
    if-nez v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getMeasuredWidth()I
    move-result v0
    if-lez v0, :L1
  .line 2562
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 2563
    instance-of v1, v0, Landroid/graphics/drawable/RippleDrawable;
    if-eqz v1, :L1
  .line 2564
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    invoke-virtual { v1, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->normalizeValue(F)F
    move-result v1
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    int-to-float v2, v2
    mul-float/2addr v1, v2
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v2, v2
    add-float/2addr v1, v2
  .line 2565
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateTrackCenter()I
    move-result v2
  .line 2566
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->haloRadius:I
    int-to-float v4, v3
    sub-float v4, v1, v4
    sub-int v5, v2, v3
    int-to-float v5, v5
    int-to-float v6, v3
    add-float/2addr v1, v6
    add-int/2addr v2, v3
    int-to-float v2, v2
    const/4 v3, 4
    new-array v3, v3, [F
    const/4 v6, 0
    aput v4, v3, v6
    const/4 v4, 1
    aput v5, v3, v4
    const/4 v5, 2
    aput v1, v3, v5
    const/4 v1, 3
    aput v2, v3, v1
  .line 2567
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v2
    if-eqz v2, :L0
  .line 2568
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v2, v3 }, Landroid/graphics/Matrix;->mapPoints([F)V
  :L0
  .line 2570
    aget v2, v3, v6
    float-to-int v2, v2
    aget v4, v3, v4
    float-to-int v4, v4
    aget v5, v3, v5
    float-to-int v5, v5
    aget v1, v3, v1
    float-to-int v1, v1
    invoke-virtual { v0, v2, v4, v5, v1 }, Landroid/graphics/drawable/Drawable;->setHotspotBounds(IIII)V
  :L1
    return-void
.end method

.method private updateLabelPivots()V
  .registers 6
  .line 3466
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
  .line 3467
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v1
    const/high16 v2, 16128
    if-eqz v0, :L0
    if-eqz v1, :L0
    const v0, -1102263091
    move v1, v2
    move v2, v0
    goto :L1
  :L0
    const v1, 1067030938
    if-eqz v0, :L1
    move v4, v2
    move v2, v1
    move v1, v4
  :L1
  .line 3479
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/android/material/tooltip/TooltipDrawable;
  .line 3480
    invoke-virtual { v3, v2, v1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->setPivots(FF)V
    goto :L2
  :L3
    return-void
.end method

.method private updateLabels()V
  .registers 4
  .line 3435
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateLabelPivots()V
  .line 3437
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelBehavior:I
    if-eqz v0, :L3
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-ne v0, v1, :L1
  .line 3442
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->isSliderVisibleOnScreen()Z
    move-result v0
    if-eqz v0, :L0
  .line 3443
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->ensureLabelsAdded()V
    goto :L5
  :L0
  .line 3445
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->ensureLabelsRemoved()V
    goto :L5
  :L1
  .line 3457
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unexpected labelBehavior: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->labelBehavior:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
  .line 3439
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->ensureLabelsRemoved()V
    goto :L5
  :L3
  .line 3450
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    const/4 v1, -1
    if-eq v0, v1, :L4
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isEnabled()Z
    move-result v0
    if-eqz v0, :L4
  .line 3451
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->ensureLabelsAdded()V
    goto :L5
  :L4
  .line 3453
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->ensureLabelsRemoved()V
  :L5
    return-void
.end method

.method private updateRotationMatrix()V
  .registers 4
  .line 1626
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateTrackCenter()I
    move-result v0
    int-to-float v0, v0
  .line 1627
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v1 }, Landroid/graphics/Matrix;->reset()V
  .line 1628
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    const/high16 v2, 17076
    invoke-virtual { v1, v2, v0, v0 }, Landroid/graphics/Matrix;->setRotate(FFF)V
    return-void
.end method

.method private updateThumbWidthWhenPressed()V
  .registers 3
  .line 3213
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->hasGapBetweenThumbAndTrack()Z
    move-result v0
    if-eqz v0, :L0
  .line 3214
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbWidth:I
  .line 3215
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    iput v1, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbTrackGapSize:I
    int-to-float v0, v0
    const/high16 v1, 16128
    mul-float/2addr v0, v1
  .line 3216
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
  .line 3217
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    sub-int/2addr v1, v0
  .line 3218
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->setThumbWidth(I)V
  .line 3219
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    div-int/lit8 v1, v1, 2
    sub-int/2addr v0, v1
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->setThumbTrackGapSize(I)V
  :L0
    return-void
.end method

.method private updateTicksCoordinates()V
  .registers 4
  .line 2494
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->validateConfigurationIfDirty()V
  .line 2496
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    const/4 v1, 0
    cmpg-float v0, v0, v1
    const/4 v1, 0
    if-gtz v0, :L0
  .line 2497
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->updateTicksCoordinates(I)V
    return-void
  :L0
  .line 2502
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickVisibilityMode:I
    if-eqz v0, :L3
    const/4 v2, 1
    if-eq v0, v2, :L2
    const/4 v2, 2
    if-ne v0, v2, :L1
    goto :L4
  :L1
  .line 2514
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unexpected tickVisibilityMode: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->tickVisibilityMode:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
  .line 2507
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getDesiredTickCount()I
    move-result v0
  .line 2508
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getMaxTickCount()I
    move-result v2
    if-gt v0, v2, :L4
    move v1, v0
    goto :L4
  :L3
  .line 2504
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getDesiredTickCount()I
    move-result v0
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getMaxTickCount()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v1
  :L4
  .line 2517
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->updateTicksCoordinates(I)V
    return-void
.end method

.method private updateTicksCoordinates(I)V
  .registers 9
    if-nez p1, :L0
    const/4 p1, 0
  .line 2522
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    return-void
  :L0
  .line 2526
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    if-eqz v0, :L1
    array-length v0, v0
    mul-int/lit8 v1, p1, 2
    if-eq v0, v1, :L2
  :L1
    mul-int/lit8 v0, p1, 2
  .line 2527
    new-array v0, v0, [F
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
  :L2
  .line 2530
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    int-to-float v0, v0
    add-int/lit8 v1, p1, -1
    int-to-float v1, v1
    div-float/2addr v0, v1
  .line 2531
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateTrackCenter()I
    move-result v1
    int-to-float v1, v1
    const/4 v2, 0
  :L3
    mul-int/lit8 v3, p1, 2
    if-ge v2, v3, :L4
  .line 2534
    iget-object v3, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v4, v4
    int-to-float v5, v2
    const/high16 v6, 16384
    div-float/2addr v5, v6
    mul-float/2addr v5, v0
    add-float/2addr v4, v5
    aput v4, v3, v2
    add-int/lit8 v4, v2, 1
  .line 2535
    aput v1, v3, v4
    add-int/lit8 v2, v2, 2
    goto :L3
  :L4
  .line 2538
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result p1
    if-eqz p1, :L5
  .line 2539
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->ticksCoordinates:[F
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->mapPoints([F)V
  :L5
    return-void
.end method

.method private updateTrack(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FLcom/google/android/material/slider/BaseSlider$FullCornerDirection;)V
  .registers 12
  .line 2862
    invoke-virtual { p3 }, Landroid/graphics/RectF;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 2866
    invoke-direct { p0, p4 }, Lcom/google/android/material/slider/BaseSlider;->calculateStartTrackCornerSize(F)F
    move-result v0
  .line 2867
    invoke-direct { p0, p4 }, Lcom/google/android/material/slider/BaseSlider;->calculateEndTrackCornerSize(F)F
    move-result p4
  .line 2868
    invoke-virtual { p5 }, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->ordinal()I
    move-result v1
    const/4 v2, 2
    const/4 v3, 1
    if-eq v1, v3, :L3
    if-eq v1, v2, :L2
    const/4 v4, 3
    if-eq v1, v4, :L1
    goto :L5
  :L1
  .line 2878
    iget p4, p0, Lcom/google/android/material/slider/BaseSlider;->trackInsideCornerSize:I
    int-to-float v0, p4
    goto :L4
  :L2
  .line 2875
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackInsideCornerSize:I
    int-to-float v0, v0
    goto :L5
  :L3
  .line 2872
    iget p4, p0, Lcom/google/android/material/slider/BaseSlider;->trackInsideCornerSize:I
  :L4
    int-to-float p4, p4
  :L5
  .line 2883
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { p2, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 2884
    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;
    invoke-virtual { p2, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 2886
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->hasGapBetweenThumbAndTrack()Z
    move-result v1
    if-eqz v1, :L6
  .line 2887
    invoke-virtual { p2, v3 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  :L6
  .line 2890
    new-instance v1, Landroid/graphics/RectF;
    invoke-direct { v1, p3 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
  .line 2891
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v4
    if-eqz v4, :L7
  .line 2892
    iget-object v4, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v4, v1 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  :L7
  .line 2895
    iget-object v4, p0, Lcom/google/android/material/slider/BaseSlider;->trackPath:Landroid/graphics/Path;
    invoke-virtual { v4 }, Landroid/graphics/Path;->reset()V
  .line 2896
    invoke-virtual { p3 }, Landroid/graphics/RectF;->width()F
    move-result v4
    add-float v5, v0, p4
    cmpl-float v4, v4, v5
    if-ltz v4, :L8
  .line 2898
    iget-object p3, p0, Lcom/google/android/material/slider/BaseSlider;->trackPath:Landroid/graphics/Path;
  .line 2899
    invoke-direct { p0, v0, p4 }, Lcom/google/android/material/slider/BaseSlider;->getCornerRadii(FF)[F
    move-result-object p4
    sget-object p5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
  .line 2898
    invoke-virtual { p3, v1, p4, p5 }, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;[FLandroid/graphics/Path$Direction;)V
  .line 2900
    iget-object p3, p0, Lcom/google/android/material/slider/BaseSlider;->trackPath:Landroid/graphics/Path;
    invoke-virtual { p1, p3, p2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    goto :L13
  :L8
  .line 2903
    invoke-static { v0, p4 }, Ljava/lang/Math;->min(FF)F
    move-result v4
  .line 2904
    invoke-static { v0, p4 }, Ljava/lang/Math;->max(FF)F
    move-result p4
  .line 2905
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 2907
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackPath:Landroid/graphics/Path;
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual { v0, v1, v4, v4, v5 }, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V
  .line 2908
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackPath:Landroid/graphics/Path;
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
  .line 2910
    invoke-virtual { p5 }, Lcom/google/android/material/slider/BaseSlider$FullCornerDirection;->ordinal()I
    move-result p5
    const/high16 v0, 16384
    if-eq p5, v3, :L10
    if-eq p5, v2, :L9
  .line 2918
    iget-object p5, p0, Lcom/google/android/material/slider/BaseSlider;->cornerRect:Landroid/graphics/RectF;
  .line 2919
    invoke-virtual { p3 }, Landroid/graphics/RectF;->centerX()F
    move-result v0
    sub-float/2addr v0, p4
    iget v1, p3, Landroid/graphics/RectF;->top:F
  .line 2921
    invoke-virtual { p3 }, Landroid/graphics/RectF;->centerX()F
    move-result v2
    add-float/2addr v2, p4
    iget p3, p3, Landroid/graphics/RectF;->bottom:F
  .line 2918
    invoke-virtual { p5, v0, v1, v2, p3 }, Landroid/graphics/RectF;->set(FFFF)V
    goto :L11
  :L9
  .line 2915
    iget-object p5, p0, Lcom/google/android/material/slider/BaseSlider;->cornerRect:Landroid/graphics/RectF;
    iget v1, p3, Landroid/graphics/RectF;->right:F
    mul-float/2addr v0, p4
    sub-float/2addr v1, v0
    iget v0, p3, Landroid/graphics/RectF;->top:F
    iget v2, p3, Landroid/graphics/RectF;->right:F
    iget p3, p3, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { p5, v1, v0, v2, p3 }, Landroid/graphics/RectF;->set(FFFF)V
    goto :L11
  :L10
  .line 2912
    iget-object p5, p0, Lcom/google/android/material/slider/BaseSlider;->cornerRect:Landroid/graphics/RectF;
    iget v1, p3, Landroid/graphics/RectF;->left:F
    iget v2, p3, Landroid/graphics/RectF;->top:F
    iget v3, p3, Landroid/graphics/RectF;->left:F
    mul-float/2addr v0, p4
    add-float/2addr v3, v0
    iget p3, p3, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { p5, v1, v2, v3, p3 }, Landroid/graphics/RectF;->set(FFFF)V
  :L11
  .line 2924
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result p3
    if-eqz p3, :L12
  .line 2925
    iget-object p3, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    iget-object p5, p0, Lcom/google/android/material/slider/BaseSlider;->cornerRect:Landroid/graphics/RectF;
    invoke-virtual { p3, p5 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  :L12
  .line 2927
    iget-object p3, p0, Lcom/google/android/material/slider/BaseSlider;->cornerRect:Landroid/graphics/RectF;
    invoke-virtual { p1, p3, p4, p4, p2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
  .line 2928
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  :L13
    return-void
.end method

.method private updateTrackIconActiveEnd()V
  .registers 3
  .line 2118
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEnd:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
  .line 2119
    iget-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEndMutated:Z
    if-nez v1, :L0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveColor:Landroid/content/res/ColorStateList;
    if-eqz v1, :L0
  .line 2120
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEnd:Landroid/graphics/drawable/Drawable;
    const/4 v0, 1
  .line 2121
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEndMutated:Z
  :L0
  .line 2124
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEndMutated:Z
    if-eqz v0, :L1
  .line 2125
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEnd:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L1
    return-void
.end method

.method private updateTrackIconActiveStart()V
  .registers 3
  .line 2057
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStart:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
  .line 2058
    iget-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStartMutated:Z
    if-nez v1, :L0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveColor:Landroid/content/res/ColorStateList;
    if-eqz v1, :L0
  .line 2059
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStart:Landroid/graphics/drawable/Drawable;
    const/4 v0, 1
  .line 2060
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStartMutated:Z
  :L0
  .line 2063
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStartMutated:Z
    if-eqz v0, :L1
  .line 2064
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStart:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L1
    return-void
.end method

.method private updateTrackIconInactiveEnd()V
  .registers 3
  .line 2296
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEnd:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
  .line 2297
    iget-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEndMutated:Z
    if-nez v1, :L0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveColor:Landroid/content/res/ColorStateList;
    if-eqz v1, :L0
  .line 2298
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEnd:Landroid/graphics/drawable/Drawable;
    const/4 v0, 1
  .line 2299
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEndMutated:Z
  :L0
  .line 2302
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEndMutated:Z
    if-eqz v0, :L1
  .line 2303
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEnd:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L1
    return-void
.end method

.method private updateTrackIconInactiveStart()V
  .registers 3
  .line 2235
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStart:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
  .line 2236
    iget-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStartMutated:Z
    if-nez v1, :L0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveColor:Landroid/content/res/ColorStateList;
    if-eqz v1, :L0
  .line 2237
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStart:Landroid/graphics/drawable/Drawable;
    const/4 v0, 1
  .line 2238
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStartMutated:Z
  :L0
  .line 2241
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStartMutated:Z
    if-eqz v0, :L1
  .line 2242
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStart:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L1
    return-void
.end method

.method private updateTrackWidth(I)V
  .registers 3
  .line 2553
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    mul-int/lit8 v0, v0, 2
    sub-int/2addr p1, v0
    const/4 v0, 0
    invoke-static { p1, v0 }, Ljava/lang/Math;->max(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
  .line 2556
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateTicksCoordinates()V
    return-void
.end method

.method private updateWidgetLayout(Z)V
  .registers 5
  .line 1594
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->maybeIncreaseWidgetThickness()Z
    move-result v0
  .line 1595
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->maybeIncreaseTrackSidePadding()Z
    move-result v1
  .line 1596
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v2
    if-eqz v2, :L0
  .line 1597
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateRotationMatrix()V
  :L0
    if-nez v0, :L2
    if-eqz p1, :L1
    goto :L2
  :L1
    if-eqz v1, :L3
  .line 1602
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    goto :L3
  :L2
  .line 1600
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->requestLayout()V
  :L3
    return-void
.end method

.method private validateConfigurationIfDirty()V
  .registers 2
  .line 768
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->dirtyConfig:Z
    if-eqz v0, :L0
  .line 769
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->validateValues()V
  .line 770
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->validateStepSize()V
  .line 771
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->validateMinSeparation()V
  .line 772
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->warnAboutFloatingPointError()V
    const/4 v0, 0
  .line 773
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->dirtyConfig:Z
  :L0
    return-void
.end method

.method private validateMinSeparation()V
  .registers 5
  .line 729
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getMinSeparation()F
    move-result v0
    const/4 v1, 0
    cmpg-float v2, v0, v1
    if-ltz v2, :L3
  .line 734
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    cmpl-float v3, v2, v1
    if-lez v3, :L2
    cmpl-float v1, v0, v1
    if-lez v1, :L2
  .line 735
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->separationUnit:I
    const/4 v3, 1
    if-ne v1, v3, :L1
    cmpg-float v1, v0, v2
    if-ltz v1, :L0
    float-to-double v1, v0
  .line 740
    invoke-direct { p0, v1, v2 }, Lcom/google/android/material/slider/BaseSlider;->isMultipleOfStepSize(D)Z
    move-result v1
    if-eqz v1, :L0
    goto :L2
  :L0
  .line 741
    new-instance v1, Ljava/lang/IllegalStateException;
  .line 743
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v3
    filled-new-array { v0, v2, v3 }, [Ljava/lang/Object;
    move-result-object v0
  .line 742
    const-string v2, "minSeparation(%s) must be greater or equal and a multiple of stepSize(%s) when using stepSize(%s)"
    invoke-static { v2, v0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L1
  .line 736
    new-instance v1, Ljava/lang/IllegalStateException;
  .line 738
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    filled-new-array { v0, v2 }, [Ljava/lang/Object;
    move-result-object v0
  .line 737
    const-string v2, "minSeparation(%s) cannot be set as a dimension when using stepSize(%s)"
    invoke-static { v2, v0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L2
    return-void
  :L3
  .line 731
    new-instance v1, Ljava/lang/IllegalStateException;
  .line 732
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v2, "minSeparation(%s) must be greater or equal to 0"
    invoke-static { v2, v0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method private validateStepSize()V
  .registers 5
  .line 704
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L1
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->valueLandsOnTick(F)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 705
    new-instance v0, Ljava/lang/IllegalStateException;
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
  .line 706
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v3
    filled-new-array { v1, v2, v3 }, [Ljava/lang/Object;
    move-result-object v1
    const-string v2, "The stepSize(%s) must be 0, or a factor of the valueFrom(%s)-valueTo(%s) range"
    invoke-static { v2, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
    return-void
.end method

.method private validateValues()V
  .registers 6
  .line 711
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    cmpl-float v0, v0, v1
    if-gez v0, :L4
  .line 716
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
  .line 717
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v2
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    cmpg-float v2, v2, v3
    if-ltz v2, :L2
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v2
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    cmpl-float v2, v2, v3
    if-gtz v2, :L2
  .line 721
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    const/4 v3, 0
    cmpl-float v2, v2, v3
    if-lez v2, :L0
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v2
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->valueLandsOnTick(F)Z
    move-result v2
    if-eqz v2, :L1
    goto :L0
  :L1
  .line 722
    new-instance v0, Ljava/lang/IllegalStateException;
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
  .line 723
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v3
    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    invoke-static { v4 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
    filled-new-array { v1, v2, v3, v4 }, [Ljava/lang/Object;
    move-result-object v1
    const-string v2, "Value(%s) must be equal to valueFrom(%s) plus a multiple of stepSize(%s) when using stepSize(%s)"
    invoke-static { v2, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
  .line 718
    new-instance v0, Ljava/lang/IllegalStateException;
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
  .line 719
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    invoke-static { v3 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v3
    filled-new-array { v1, v2, v3 }, [Ljava/lang/Object;
    move-result-object v1
    const-string v2, "Slider value(%s) must be greater or equal to valueFrom(%s), and lower or equal to valueTo(%s)"
    invoke-static { v2, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
    return-void
  :L4
  .line 712
    new-instance v0, Ljava/lang/IllegalStateException;
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
  .line 713
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    filled-new-array { v1, v2 }, [Ljava/lang/Object;
    move-result-object v1
    const-string v2, "valueFrom(%s) must be smaller than valueTo(%s)"
    invoke-static { v2, v1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private valueLandsOnTick(F)Z
  .registers 4
  .line 685
    new-instance v0, Ljava/math/BigDecimal;
  .line 686
    invoke-static { p1 }, Ljava/lang/Float;->toString(F)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V
    new-instance p1, Ljava/math/BigDecimal;
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
  .line 687
    invoke-static { v1 }, Ljava/lang/Float;->toString(F)Ljava/lang/String;
    move-result-object v1
    invoke-direct { p1, v1 }, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V
    sget-object v1, Ljava/math/MathContext;->DECIMAL64:Ljava/math/MathContext;
    invoke-virtual { v0, p1, v1 }, Ljava/math/BigDecimal;->subtract(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;
    move-result-object p1
  .line 688
    invoke-virtual { p1 }, Ljava/math/BigDecimal;->doubleValue()D
    move-result-wide v0
  .line 689
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/slider/BaseSlider;->isMultipleOfStepSize(D)Z
    move-result p1
    return p1
.end method

.method private valueToX(F)F
  .registers 3
  .line 3359
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->normalizeValue(F)F
    move-result p1
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    int-to-float v0, v0
    mul-float/2addr p1, v0
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v0, v0
    add-float/2addr p1, v0
    return p1
.end method

.method private warnAboutFloatingPointError()V
  .registers 5
  .line 749
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    const/4 v1, 0
    cmpl-float v1, v0, v1
    if-nez v1, :L0
    return-void
  :L0
    float-to-int v1, v0
    int-to-float v1, v1
    cmpl-float v1, v1, v0
  .line 754
    const-string v2, "Floating point value used for %s(%s). Using floats can have rounding errors which may result in incorrect values. Instead, consider using integers with a custom LabelFormatter to display the value correctly."
    if-eqz v1, :L1
  .line 755
    sget-object v1, Lcom/google/android/material/slider/BaseSlider;->TAG:Ljava/lang/String;
    const-string v3, "stepSize"
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    filled-new-array { v3, v0 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-static { v2, v0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 758
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    float-to-int v1, v0
    int-to-float v1, v1
    cmpl-float v1, v1, v0
    if-eqz v1, :L2
  .line 759
    sget-object v1, Lcom/google/android/material/slider/BaseSlider;->TAG:Ljava/lang/String;
    const-string v3, "valueFrom"
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    filled-new-array { v3, v0 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-static { v2, v0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L2
  .line 762
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    float-to-int v1, v0
    int-to-float v1, v1
    cmpl-float v1, v1, v0
    if-eqz v1, :L3
  .line 763
    sget-object v1, Lcom/google/android/material/slider/BaseSlider;->TAG:Ljava/lang/String;
    const-string v3, "valueTo"
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    filled-new-array { v3, v0 }, [Ljava/lang/Object;
    move-result-object v0
    invoke-static { v2, v0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    return-void
.end method

.method public addOnChangeListener(Lcom/google/android/material/slider/BaseOnChangeListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(T",
      "L;",
      ")V"
    }
  .end annotation
  .registers 3
  .line 1100
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->changeListeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public addOnSliderTouchListener(Lcom/google/android/material/slider/BaseOnSliderTouchListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 3
  .line 1123
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->touchListeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public clearOnChangeListeners()V
  .registers 2
  .line 1114
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->changeListeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    return-void
.end method

.method public clearOnSliderTouchListeners()V
  .registers 2
  .line 1137
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->touchListeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    return-void
.end method

.method public dispatchHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .line 3981
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityHelper:Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-nez v0, :L1
    invoke-super { p0, p1 }, Landroid/view/View;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
  .registers 2
  .line 3988
    invoke-super { p0, p1 }, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method protected drawableStateChanged()V
  .registers 4
  .line 3717
    invoke-super { p0 }, Landroid/view/View;->drawableStateChanged()V
  .line 3719
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorInactive:Landroid/content/res/ColorStateList;
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 3720
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeTrackPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorActive:Landroid/content/res/ColorStateList;
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 3721
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTicksPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorInactive:Landroid/content/res/ColorStateList;
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 3722
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeTicksPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorActive:Landroid/content/res/ColorStateList;
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 3723
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->stopIndicatorPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorInactive:Landroid/content/res/ColorStateList;
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 3724
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tooltip/TooltipDrawable;
  .line 3725
    invoke-virtual { v1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->isStateful()Z
    move-result v2
    if-eqz v2, :L0
  .line 3726
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getDrawableState()[I
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/google/android/material/tooltip/TooltipDrawable;->setState([I)Z
    goto :L0
  :L1
  .line 3729
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->isStateful()Z
    move-result v0
    if-eqz v0, :L2
  .line 3730
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getDrawableState()[I
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setState([I)Z
  :L2
  .line 3732
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->haloPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->haloColor:Landroid/content/res/ColorStateList;
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 3733
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->haloPaint:Landroid/graphics/Paint;
    const/16 v1, 63
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
    return-void
.end method

.method forceDrawCompatHalo(Z)V
  .registers 2
  .line 3743
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->forceDrawCompatHalo:Z
    return-void
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
  .registers 2
  .line 3976
    const-class v0, Landroid/widget/SeekBar;
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method final getAccessibilityFocusedVirtualViewId()I
  .registers 2
  .line 3970
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityHelper:Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;->getAccessibilityFocusedVirtualViewId()I
    move-result v0
    return v0
.end method

.method public getActiveThumbIndex()I
  .registers 2
  .line 1090
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    return v0
.end method

.method public getFocusedThumbIndex()I
  .registers 2
  .line 1071
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    return v0
.end method

.method public getHaloRadius()I
  .registers 2
  .line 1437
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->haloRadius:I
    return v0
.end method

.method public getHaloTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1639
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->haloColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getLabelBehavior()I
  .registers 2
  .line 1479
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelBehavior:I
    return v0
.end method

.method protected getMinSeparation()F
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public getStepSize()F
  .registers 2
  .line 947
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    return v0
.end method

.method public getThumbElevation()F
  .registers 2
  .line 1166
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getElevation()F
    move-result v0
    return v0
.end method

.method public getThumbHeight()I
  .registers 2
  .line 1301
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
    return v0
.end method

.method public getThumbRadius()I
  .registers 2
  .line 1201
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    div-int/lit8 v0, v0, 2
    return v0
.end method

.method public getThumbStrokeColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1384
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getStrokeColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getThumbStrokeWidth()F
  .registers 2
  .line 1425
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getStrokeWidth()F
    move-result v0
    return v0
.end method

.method public getThumbTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1673
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getFillColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getThumbTrackGapSize()I
  .registers 2
  .line 1943
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    return v0
.end method

.method public getThumbWidth()I
  .registers 2
  .line 1243
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    return v0
.end method

.method public getTickActiveRadius()I
  .registers 2
  .line 1551
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickActiveRadius:I
    return v0
.end method

.method public getTickActiveTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1736
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorActive:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getTickInactiveRadius()I
  .registers 2
  .line 1576
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickInactiveRadius:I
    return v0
.end method

.method public getTickInactiveTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1765
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorInactive:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getTickTintList()Landroid/content/res/ColorStateList;
  .registers 3
  .line 1705
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorInactive:Landroid/content/res/ColorStateList;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorActive:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1710
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorActive:Landroid/content/res/ColorStateList;
    return-object v0
  :L0
  .line 1706
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "The inactive and active ticks are different colors. Use the getTickColorInactive() and getTickColorActive() methods instead."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getTickVisibilityMode()I
  .registers 2
  .line 1827
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickVisibilityMode:I
    return v0
.end method

.method public getTrackActiveTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1888
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorActive:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getTrackCornerSize()I
  .registers 3
  .line 1993
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackCornerSize:I
    const/4 v1, -1
    if-ne v0, v1, :L0
  .line 1994
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackThickness:I
    div-int/lit8 v0, v0, 2
  :L0
    return v0
.end method

.method public getTrackHeight()I
  .registers 2
  .line 1526
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackThickness:I
    return v0
.end method

.method public getTrackIconActiveColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 2212
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getTrackIconActiveEnd()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 2156
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEnd:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getTrackIconActiveStart()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 2095
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStart:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getTrackIconInactiveColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 2364
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getTrackIconInactiveEnd()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 2334
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEnd:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getTrackIconInactiveStart()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 2273
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStart:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getTrackIconSize()I
  .registers 2
  .line 2182
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconSize:I
    return v0
.end method

.method public getTrackInactiveTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1917
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorInactive:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getTrackInsideCornerSize()I
  .registers 2
  .line 2020
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackInsideCornerSize:I
    return v0
.end method

.method public getTrackSidePadding()I
  .registers 2
  .line 1509
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    return v0
.end method

.method public getTrackStopIndicatorSize()I
  .registers 2
  .line 1967
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackStopIndicatorSize:I
    return v0
.end method

.method public getTrackTintList()Landroid/content/res/ColorStateList;
  .registers 3
  .line 1857
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorInactive:Landroid/content/res/ColorStateList;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorActive:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1862
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorActive:Landroid/content/res/ColorStateList;
    return-object v0
  :L0
  .line 1858
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "The inactive and active parts of the track are different colors. Use the getInactiveTrackColor() and getActiveTrackColor() methods instead."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getTrackWidth()I
  .registers 2
  .line 1515
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    return v0
.end method

.method public getValueFrom()F
  .registers 2
  .line 789
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    return v0
.end method

.method public getValueTo()F
  .registers 2
  .line 815
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    return v0
.end method

.method getValues()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Float;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 836
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    return-object v0
.end method

.method public hasLabelFormatter()Z
  .registers 2
  .line 1145
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->formatter:Lcom/google/android/material/slider/LabelFormatter;
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isCentered()Z
  .registers 2
  .line 3847
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->centered:Z
    return v0
.end method

.method final isRtl()Z
  .registers 3
  .line 3839
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getLayoutDirection()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method public isTickVisible()Z
  .registers 5
  .line 1790
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickVisibilityMode:I
    const/4 v1, 1
    if-eqz v0, :L3
    const/4 v2, 0
    if-eq v0, v1, :L1
    const/4 v1, 2
    if-ne v0, v1, :L0
    return v2
  :L0
  .line 1798
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unexpected tickVisibilityMode: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->tickVisibilityMode:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 1794
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getDesiredTickCount()I
    move-result v0
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getMaxTickCount()I
    move-result v3
    if-gt v0, v3, :L2
    goto :L3
  :L2
    move v1, v2
  :L3
    return v1
.end method

.method public isVertical()Z
  .registers 3
  .line 3843
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->widgetOrientation:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method synthetic lambda$createLabelAnimator$1$com\u002dgoogle\u002dandroid\u002dmaterial\u002dslider\u002dBaseSlider(Landroid/animation/ValueAnimator;)V
  .registers 4
  .line 3424
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
  .line 3425
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tooltip/TooltipDrawable;
  .line 3426
    invoke-virtual { v1, p1 }, Lcom/google/android/material/tooltip/TooltipDrawable;->setRevealFraction(F)V
    goto :L0
  :L1
  .line 3429
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidateOnAnimation()V
    return-void
.end method

.method synthetic lambda$new$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dslider\u002dBaseSlider()V
  .registers 2
  .line 0
    const/4 v0, -1
  .line 417
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->setActiveThumbIndex(I)V
  .line 418
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .line 2431
    invoke-super { p0 }, Landroid/view/View;->onAttachedToWindow()V
  .line 2434
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isShown()Z
    move-result v0
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->thisAndAncestorsVisible:Z
  .line 2436
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->onScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V
  .line 2437
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->onGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 2439
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tooltip/TooltipDrawable;
  .line 2440
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->attachLabelToContentView(Lcom/google/android/material/tooltip/TooltipDrawable;)V
    goto :L0
  :L1
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .line 2450
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityEventSender:Lcom/google/android/material/slider/BaseSlider$AccessibilityEventSender;
    if-eqz v0, :L0
  .line 2451
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->removeCallbacks(Ljava/lang/Runnable;)Z
  :L0
    const/4 v0, 0
  .line 2454
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelsAreAnimatedIn:Z
  .line 2455
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tooltip/TooltipDrawable;
  .line 2456
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->detachLabelFromContentView(Lcom/google/android/material/tooltip/TooltipDrawable;)V
    goto :L1
  :L2
  .line 2458
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->onScrollChangedListener:Landroid/view/ViewTreeObserver$OnScrollChangedListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V
  .line 2459
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->onGlobalLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 2460
    invoke-super { p0 }, Landroid/view/View;->onDetachedFromWindow()V
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 5
  .line 2585
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->dirtyConfig:Z
    if-eqz v0, :L0
  .line 2586
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->validateConfigurationIfDirty()V
  .line 2589
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateTicksCoordinates()V
  :L0
  .line 2592
    invoke-super { p0, p1 }, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
  .line 2594
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateTrackCenter()I
    move-result v0
  .line 2596
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    invoke-direct { p0, p1, v1, v0 }, Lcom/google/android/material/slider/BaseSlider;->drawInactiveTracks(Landroid/graphics/Canvas;II)V
  .line 2597
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    invoke-direct { p0, p1, v1, v0 }, Lcom/google/android/material/slider/BaseSlider;->drawActiveTracks(Landroid/graphics/Canvas;II)V
  .line 2599
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v1
    if-nez v1, :L2
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v1
    if-eqz v1, :L1
    goto :L2
  :L1
  .line 2602
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->activeTrackRect:Landroid/graphics/RectF;
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackRightRect:Landroid/graphics/RectF;
    invoke-direct { p0, p1, v1, v2 }, Lcom/google/android/material/slider/BaseSlider;->drawTrackIcons(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    goto :L3
  :L2
  .line 2600
    iget-object v1, p0, Lcom/google/android/material/slider/BaseSlider;->activeTrackRect:Landroid/graphics/RectF;
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackLeftRect:Landroid/graphics/RectF;
    invoke-direct { p0, p1, v1, v2 }, Lcom/google/android/material/slider/BaseSlider;->drawTrackIcons(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;)V
  :L3
  .line 2605
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->maybeDrawTicks(Landroid/graphics/Canvas;)V
  .line 2606
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/slider/BaseSlider;->maybeDrawStopIndicator(Landroid/graphics/Canvas;I)V
  .line 2608
    iget-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbIsPressed:Z
    if-nez v1, :L4
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isFocused()Z
    move-result v1
    if-eqz v1, :L5
  :L4
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isEnabled()Z
    move-result v1
    if-eqz v1, :L5
  .line 2609
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    invoke-direct { p0, p1, v1, v0 }, Lcom/google/android/material/slider/BaseSlider;->maybeDrawCompatHalo(Landroid/graphics/Canvas;II)V
  :L5
  .line 2612
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateLabels()V
  .line 2614
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    invoke-direct { p0, p1, v1, v0 }, Lcom/google/android/material/slider/BaseSlider;->drawThumbs(Landroid/graphics/Canvas;II)V
    return-void
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
  .registers 4
  .line 3937
    invoke-super { p0, p1, p2, p3 }, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V
    if-nez p1, :L0
    const/4 p1, -1
  .line 3939
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
  .line 3940
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityHelper:Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;
    iget p2, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    invoke-virtual { p1, p2 }, Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;->clearKeyboardFocusForVirtualView(I)Z
    goto :L1
  :L0
  .line 3942
    invoke-direct { p0, p2 }, Lcom/google/android/material/slider/BaseSlider;->focusThumbOnFocusGained(I)V
  .line 3943
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityHelper:Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;
    iget p2, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
    invoke-virtual { p1, p2 }, Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;->requestKeyboardFocusForVirtualView(I)Z
  :L1
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 3
  .line 3498
    invoke-super { p0, p1 }, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    const/4 v0, 0
  .line 3501
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 8
  .line 3748
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isEnabled()Z
    move-result v0
    if-nez v0, :L0
  .line 3749
    invoke-super { p0, p1, p2 }, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result p1
    return p1
  :L0
  .line 3753
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-ne v0, v2, :L1
  .line 3754
    iput v1, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
  :L1
  .line 3758
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    const/4 v3, -1
    if-ne v0, v3, :L4
  .line 3759
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/slider/BaseSlider;->onKeyDownNoActiveThumb(ILandroid/view/KeyEvent;)Ljava/lang/Boolean;
    move-result-object v0
    if-eqz v0, :L2
  .line 3760
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    goto :L3
  :L2
    invoke-super { p0, p1, p2 }, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result p1
  :L3
    return p1
  :L4
  .line 3763
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->isLongPress:Z
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->isLongPress()Z
    move-result v4
    or-int/2addr v0, v4
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->isLongPress:Z
  .line 3764
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->calculateIncrementForKey(I)Ljava/lang/Float;
    move-result-object v0
    if-eqz v0, :L6
  .line 3766
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    iget p2, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    invoke-virtual { p1, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result p2
    add-float/2addr p1, p2
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->snapActiveThumbToValue(F)Z
    move-result p1
    if-eqz p1, :L5
  .line 3767
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateHaloHotspot()V
  .line 3768
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
  :L5
    return v2
  :L6
    const/16 v0, 23
    if-eq p1, v0, :L10
    const/16 v0, 61
    if-eq p1, v0, :L7
    const/16 v0, 66
    if-eq p1, v0, :L10
  .line 3791
    invoke-super { p0, p1, p2 }, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result p1
    return p1
  :L7
  .line 3774
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->hasNoModifiers()Z
    move-result p1
    if-eqz p1, :L8
  .line 3775
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->moveFocus(I)Z
    move-result p1
    return p1
  :L8
  .line 3778
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->isShiftPressed()Z
    move-result p1
    if-eqz p1, :L9
  .line 3779
    invoke-direct { p0, v3 }, Lcom/google/android/material/slider/BaseSlider;->moveFocus(I)Z
    move-result p1
    return p1
  :L9
    return v1
  :L10
  .line 3784
    iput v3, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
  .line 3785
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return v2
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
  .registers 4
    const/4 v0, 0
  .line 3834
    iput-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->isLongPress:Z
  .line 3835
    invoke-super { p0, p1, p2 }, Landroid/view/View;->onKeyUp(ILandroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method protected onMeasure(II)V
  .registers 6
  .line 2476
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelBehavior:I
    const/4 v1, 1
    const/4 v2, 0
    if-eq v0, v1, :L0
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->shouldAlwaysShowLabel()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 2477
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/tooltip/TooltipDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/tooltip/TooltipDrawable;->getIntrinsicHeight()I
    move-result v2
  :L1
  .line 2479
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->widgetThickness:I
    add-int/2addr v0, v2
    const/high16 v1, 16384
    invoke-static { v0, v1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 2480
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v1
    if-eqz v1, :L2
  .line 2481
    invoke-super { p0, v0, p2 }, Landroid/view/View;->onMeasure(II)V
    goto :L3
  :L2
  .line 2483
    invoke-super { p0, p1, v0 }, Landroid/view/View;->onMeasure(II)V
  :L3
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 3
  .line 4035
    check-cast p1, Lcom/google/android/material/slider/BaseSlider$SliderState;
  .line 4036
    invoke-virtual { p1 }, Lcom/google/android/material/slider/BaseSlider$SliderState;->getSuperState()Landroid/os/Parcelable;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  .line 4038
    iget v0, p1, Lcom/google/android/material/slider/BaseSlider$SliderState;->valueFrom:F
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
  .line 4039
    iget v0, p1, Lcom/google/android/material/slider/BaseSlider$SliderState;->valueTo:F
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
  .line 4040
    iget-object v0, p1, Lcom/google/android/material/slider/BaseSlider$SliderState;->values:Ljava/util/ArrayList;
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->setValuesInternal(Ljava/util/ArrayList;)V
  .line 4041
    iget v0, p1, Lcom/google/android/material/slider/BaseSlider$SliderState;->stepSize:F
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
  .line 4042
    iget-boolean p1, p1, Lcom/google/android/material/slider/BaseSlider$SliderState;->hasFocus:Z
    if-eqz p1, :L0
  .line 4043
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->requestFocus()Z
  :L0
    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
  .registers 4
  .line 4023
    invoke-super { p0 }, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v0
  .line 4024
    new-instance v1, Lcom/google/android/material/slider/BaseSlider$SliderState;
    invoke-direct { v1, v0 }, Lcom/google/android/material/slider/BaseSlider$SliderState;-><init>(Landroid/os/Parcelable;)V
  .line 4025
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    iput v0, v1, Lcom/google/android/material/slider/BaseSlider$SliderState;->valueFrom:F
  .line 4026
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    iput v0, v1, Lcom/google/android/material/slider/BaseSlider$SliderState;->valueTo:F
  .line 4027
    new-instance v0, Ljava/util/ArrayList;
    iget-object v2, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-direct { v0, v2 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    iput-object v0, v1, Lcom/google/android/material/slider/BaseSlider$SliderState;->values:Ljava/util/ArrayList;
  .line 4028
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    iput v0, v1, Lcom/google/android/material/slider/BaseSlider$SliderState;->stepSize:F
  .line 4029
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->hasFocus()Z
    move-result v0
    iput-boolean v0, v1, Lcom/google/android/material/slider/BaseSlider$SliderState;->hasFocus:Z
    return-object v1
.end method

.method protected onSizeChanged(IIII)V
  .registers 5
  .line 2489
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result p3
    if-eqz p3, :L0
    move p1, p2
  :L0
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->updateTrackWidth(I)V
  .line 2490
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateHaloHotspot()V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .line 3100
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isEnabled()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 3104
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    goto :L2
  :L1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  :L2
  .line 3105
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v2
    if-eqz v2, :L3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    goto :L4
  :L3
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
  :L4
  .line 3106
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    int-to-float v3, v3
    sub-float v3, v0, v3
    iget v4, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    int-to-float v4, v4
    div-float/2addr v3, v4
    iput v3, p0, Lcom/google/android/material/slider/BaseSlider;->touchPosition:F
    const/4 v4, 0
  .line 3107
    invoke-static { v4, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    iput v3, p0, Lcom/google/android/material/slider/BaseSlider;->touchPosition:F
    const/high16 v4, 16256
  .line 3108
    invoke-static { v4, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    iput v3, p0, Lcom/google/android/material/slider/BaseSlider;->touchPosition:F
  .line 3110
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v3
    const/4 v4, 1
    if-eqz v3, :L14
    if-eq v3, v4, :L10
    const/4 v5, 2
    if-eq v3, v5, :L5
    const/4 v0, 3
    if-eq v3, v0, :L10
    goto/16 :L18
  :L5
  .line 3143
    iget-boolean v3, p0, Lcom/google/android/material/slider/BaseSlider;->thumbIsPressed:Z
    if-nez v3, :L9
  .line 3145
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v3
    if-nez v3, :L6
  .line 3146
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->isPotentialVerticalScroll(Landroid/view/MotionEvent;)Z
    move-result v3
    if-eqz v3, :L6
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->touchDownAxis1:F
    sub-float/2addr v0, v3
  .line 3147
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->scaledTouchSlop:I
    int-to-float v3, v3
    cmpg-float v0, v0, v3
    if-gez v0, :L6
    return v1
  :L6
  .line 3151
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L7
  .line 3152
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->isPotentialHorizontalScroll(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L7
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->touchDownAxis2:F
    sub-float/2addr v2, v0
  .line 3153
    invoke-static { v2 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->scaledTouchSlop:I
    int-to-float v2, v2
    const v3, 1061997773
    mul-float/2addr v2, v3
    cmpg-float v0, v0, v2
    if-gez v0, :L7
    return v1
  :L7
  .line 3156
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    invoke-interface { v0, v4 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  .line 3158
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->pickActiveThumb()Z
    move-result v0
    if-nez v0, :L8
    goto/16 :L18
  :L8
  .line 3163
    iput-boolean v4, p0, Lcom/google/android/material/slider/BaseSlider;->thumbIsPressed:Z
  .line 3164
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateThumbWidthWhenPressed()V
  .line 3165
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->onStartTrackingTouch()V
  :L9
  .line 3168
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->snapTouchPosition()Z
  .line 3169
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateHaloHotspot()V
  .line 3170
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    goto/16 :L18
  :L10
  .line 3174
    iput-boolean v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbIsPressed:Z
  .line 3176
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->lastEvent:Landroid/view/MotionEvent;
    if-eqz v0, :L11
  .line 3177
    invoke-virtual { v0 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    if-nez v0, :L11
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->lastEvent:Landroid/view/MotionEvent;
  .line 3178
    invoke-virtual { v0 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->scaledTouchSlop:I
    int-to-float v1, v1
    cmpg-float v0, v0, v1
    if-gtz v0, :L11
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->lastEvent:Landroid/view/MotionEvent;
  .line 3179
    invoke-virtual { v0 }, Landroid/view/MotionEvent;->getY()F
    move-result v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->scaledTouchSlop:I
    int-to-float v1, v1
    cmpg-float v0, v0, v1
    if-gtz v0, :L11
  .line 3180
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->pickActiveThumb()Z
    move-result v0
    if-eqz v0, :L11
  .line 3181
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->onStartTrackingTouch()V
  :L11
  .line 3185
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    const/4 v1, -1
    if-eq v0, v1, :L13
  .line 3186
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->snapTouchPosition()Z
  .line 3187
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateHaloHotspot()V
  .line 3189
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->hasGapBetweenThumbAndTrack()Z
    move-result v0
    if-eqz v0, :L12
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbWidth:I
    if-eq v0, v1, :L12
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbTrackGapSize:I
    if-eq v2, v1, :L12
  .line 3192
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->setThumbWidth(I)V
  .line 3193
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbTrackGapSize:I
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->setThumbTrackGapSize(I)V
  :L12
  .line 3195
    iput v1, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
  .line 3196
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->onStopTrackingTouch()V
  :L13
  .line 3198
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    goto :L18
  :L14
  .line 3112
    iput v0, p0, Lcom/google/android/material/slider/BaseSlider;->touchDownAxis1:F
  .line 3113
    iput v2, p0, Lcom/google/android/material/slider/BaseSlider;->touchDownAxis2:F
  .line 3117
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-nez v0, :L15
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->isPotentialVerticalScroll(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L15
    goto :L18
  :L15
  .line 3122
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v0
    if-eqz v0, :L16
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->isPotentialHorizontalScroll(Landroid/view/MotionEvent;)Z
    move-result v0
    if-eqz v0, :L16
    goto :L18
  :L16
  .line 3126
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    invoke-interface { v0, v4 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  .line 3128
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->pickActiveThumb()Z
    move-result v0
    if-nez v0, :L17
    goto :L18
  :L17
  .line 3133
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->requestFocus()Z
  .line 3134
    iput-boolean v4, p0, Lcom/google/android/material/slider/BaseSlider;->thumbIsPressed:Z
  .line 3135
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateThumbWidthWhenPressed()V
  .line 3136
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->onStartTrackingTouch()V
  .line 3138
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->snapTouchPosition()Z
  .line 3139
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateHaloHotspot()V
  .line 3140
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
  :L18
  .line 3205
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbIsPressed:Z
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->setPressed(Z)V
  .line 3207
    invoke-static { p1 }, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->lastEvent:Landroid/view/MotionEvent;
    return v4
.end method

.method public onVisibilityAggregated(Z)V
  .registers 2
  .line 3506
    invoke-super { p0, p1 }, Landroid/view/View;->onVisibilityAggregated(Z)V
  .line 3507
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->thisAndAncestorsVisible:Z
    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
  .registers 4
  .line 2369
    invoke-super { p0, p1, p2 }, Landroid/view/View;->onVisibilityChanged(Landroid/view/View;I)V
    if-eqz p2, :L2
  .line 2373
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContentViewOverlay()Landroid/view/ViewOverlay;
    move-result-object p1
    if-nez p1, :L0
    return-void
  :L0
  .line 2377
    iget-object p2, p0, Lcom/google/android/material/slider/BaseSlider;->labels:Ljava/util/List;
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/tooltip/TooltipDrawable;
  .line 2378
    invoke-virtual { p1, v0 }, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V
    goto :L1
  :L2
    return-void
.end method

.method protected pickActiveThumb()Z
  .registers 12
  .line 3238
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    const/4 v1, 1
    const/4 v2, -1
    if-eq v0, v2, :L0
    return v1
  :L0
  .line 3242
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->getValueOfTouchPositionAbsolute()F
    move-result v0
  .line 3243
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->valueToX(F)F
    move-result v3
    const/4 v4, 0
  .line 3244
    iput v4, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
  .line 3245
    iget-object v5, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v5, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Float;
    invoke-virtual { v5 }, Ljava/lang/Float;->floatValue()F
    move-result v5
    sub-float/2addr v5, v0
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    move v6, v1
  :L1
  .line 3246
    iget-object v7, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v7 }, Ljava/util/ArrayList;->size()I
    move-result v7
    if-ge v6, v7, :L12
  .line 3247
    iget-object v7, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v7, v6 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/Float;
    invoke-virtual { v7 }, Ljava/lang/Float;->floatValue()F
    move-result v7
    sub-float/2addr v7, v0
    invoke-static { v7 }, Ljava/lang/Math;->abs(F)F
    move-result v7
  .line 3248
    iget-object v8, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v8, v6 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/Float;
    invoke-virtual { v8 }, Ljava/lang/Float;->floatValue()F
    move-result v8
    invoke-direct { p0, v8 }, Lcom/google/android/material/slider/BaseSlider;->valueToX(F)F
    move-result v8
  .line 3249
    invoke-static { v7, v5 }, Ljava/lang/Float;->compare(FF)I
    move-result v9
    if-lez v9, :L2
    goto :L12
  :L2
  .line 3254
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isRtl()Z
    move-result v9
    const/4 v10, 0
    if-nez v9, :L4
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result v9
    if-eqz v9, :L3
    goto :L4
  :L3
    sub-float v9, v8, v3
    cmpg-float v9, v9, v10
    if-gez v9, :L6
    goto :L5
  :L4
    sub-float v9, v8, v3
    cmpl-float v9, v9, v10
    if-lez v9, :L6
  :L5
    move v9, v1
    goto :L7
  :L6
    move v9, v4
  :L7
  .line 3257
    invoke-static { v7, v5 }, Ljava/lang/Float;->compare(FF)I
    move-result v10
    if-gez v10, :L8
  .line 3259
    iput v6, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    goto :L10
  :L8
  .line 3263
    invoke-static { v7, v5 }, Ljava/lang/Float;->compare(FF)I
    move-result v10
    if-nez v10, :L11
    sub-float/2addr v8, v3
  .line 3265
    invoke-static { v8 }, Ljava/lang/Math;->abs(F)F
    move-result v8
    iget v10, p0, Lcom/google/android/material/slider/BaseSlider;->scaledTouchSlop:I
    int-to-float v10, v10
    cmpg-float v8, v8, v10
    if-gez v8, :L9
  .line 3266
    iput v2, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    return v4
  :L9
    if-eqz v9, :L11
  .line 3272
    iput v6, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
  :L10
    move v5, v7
  :L11
    add-int/lit8 v6, v6, 1
    goto :L1
  :L12
  .line 3277
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    if-eq v0, v2, :L13
    goto :L14
  :L13
    move v1, v4
  :L14
    return v1
.end method

.method public removeOnChangeListener(Lcom/google/android/material/slider/BaseOnChangeListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(T",
      "L;",
      ")V"
    }
  .end annotation
  .registers 3
  .line 1109
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->changeListeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public removeOnSliderTouchListener(Lcom/google/android/material/slider/BaseOnSliderTouchListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 3
  .line 1132
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->touchListeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public scheduleTooltipTimeout()V
  .registers 4
  .line 778
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->resetActiveThumbIndex:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 779
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->resetActiveThumbIndex:Ljava/lang/Runnable;
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->tooltipTimeoutMillis:I
    int-to-long v1, v1
    invoke-virtual { p0, v0, v1, v2 }, Lcom/google/android/material/slider/BaseSlider;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method protected setActiveThumbIndex(I)V
  .registers 2
  .line 1085
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->activeThumbIdx:I
    return-void
.end method

.method public setCentered(Z)V
  .registers 6
  .line 2414
    iget-boolean v0, p0, Lcom/google/android/material/slider/BaseSlider;->centered:Z
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 2417
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->centered:Z
    const/4 v0, 0
    const/4 v1, 1
    if-eqz p1, :L1
  .line 2421
    new-array p1, v1, [Ljava/lang/Float;
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    add-float/2addr v2, v3
    const/high16 v3, 16384
    div-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    aput-object v2, p1, v0
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setValues([Ljava/lang/Float;)V
    goto :L2
  :L1
  .line 2423
    new-array p1, v1, [Ljava/lang/Float;
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    aput-object v2, p1, v0
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setValues([Ljava/lang/Float;)V
  :L2
  .line 2426
    invoke-direct { p0, v1 }, Lcom/google/android/material/slider/BaseSlider;->updateWidgetLayout(Z)V
    return-void
.end method

.method setCustomThumbDrawable(I)V
  .registers 3
  .line 991
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setCustomThumbDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method setCustomThumbDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 1005
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->initializeCustomThumbDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawable:Landroid/graphics/drawable/Drawable;
  .line 1006
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawablesForValues:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->clear()V
  .line 1007
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return-void
.end method

.method varargs setCustomThumbDrawablesForValues([I)V
  .registers 6
  .line 1023
    array-length v0, p1
    new-array v0, v0, [Landroid/graphics/drawable/Drawable;
    const/4 v1, 0
  :L0
  .line 1024
    array-length v2, p1
    if-ge v1, v2, :L1
  .line 1025
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    aget v3, p1, v1
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    aput-object v2, v0, v1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 1027
    invoke-virtual { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->setCustomThumbDrawablesForValues([Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method varargs setCustomThumbDrawablesForValues([Landroid/graphics/drawable/Drawable;)V
  .registers 6
    const/4 v0, 0
  .line 1043
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawable:Landroid/graphics/drawable/Drawable;
  .line 1044
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawablesForValues:Ljava/util/List;
  .line 1045
    array-length v0, p1
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
    aget-object v2, p1, v1
  .line 1046
    iget-object v3, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawablesForValues:Ljava/util/List;
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->initializeCustomThumbDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v2
    invoke-interface { v3, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 1048
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return-void
.end method

.method public setEnabled(Z)V
  .registers 3
  .line 2391
    invoke-super { p0, p1 }, Landroid/view/View;->setEnabled(Z)V
    if-eqz p1, :L0
    const/4 p1, 0
    goto :L1
  :L0
    const/4 p1, 2
  :L1
    const/4 v0, 0
  .line 2394
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/slider/BaseSlider;->setLayerType(ILandroid/graphics/Paint;)V
    return-void
.end method

.method public setFocusedThumbIndex(I)V
  .registers 3
    if-ltz p1, :L0
  .line 1076
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->values:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-ge p1, v0, :L0
  .line 1079
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->focusedThumbIdx:I
  .line 1080
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->accessibilityHelper:Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/slider/BaseSlider$AccessibilityHelper;->requestKeyboardFocusForVirtualView(I)Z
  .line 1081
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return-void
  :L0
  .line 1077
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "index out of range"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setHaloRadius(I)V
  .registers 3
  .line 1447
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->haloRadius:I
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 1451
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->haloRadius:I
  .line 1452
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 1453
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->shouldDrawCompatHalo()Z
    move-result v0
    if-nez v0, :L1
    instance-of v0, p1, Landroid/graphics/drawable/RippleDrawable;
    if-eqz v0, :L1
  .line 1454
    check-cast p1, Landroid/graphics/drawable/RippleDrawable;
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->haloRadius:I
    invoke-static { p1, v0 }, Lcom/google/android/material/drawable/DrawableUtils;->setRippleDrawableRadius(Landroid/graphics/drawable/RippleDrawable;I)V
    return-void
  :L1
  .line 1458
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return-void
.end method

.method public setHaloRadiusResource(I)V
  .registers 3
  .line 1468
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setHaloRadius(I)V
    return-void
.end method

.method public setHaloTintList(Landroid/content/res/ColorStateList;)V
  .registers 4
  .line 1649
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->haloColor:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 1653
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->haloColor:Landroid/content/res/ColorStateList;
  .line 1654
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 1655
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->shouldDrawCompatHalo()Z
    move-result v1
    if-nez v1, :L1
    instance-of v1, v0, Landroid/graphics/drawable/RippleDrawable;
    if-eqz v1, :L1
  .line 1656
    check-cast v0, Landroid/graphics/drawable/RippleDrawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/RippleDrawable;->setColor(Landroid/content/res/ColorStateList;)V
    return-void
  :L1
  .line 1660
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->haloPaint:Landroid/graphics/Paint;
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1661
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->haloPaint:Landroid/graphics/Paint;
    const/16 v0, 63
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 1662
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setLabelBehavior(I)V
  .registers 3
  .line 1490
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->labelBehavior:I
    if-eq v0, p1, :L0
  .line 1491
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->labelBehavior:I
    const/4 p1, 1
  .line 1492
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->updateWidgetLayout(Z)V
  :L0
    return-void
.end method

.method public setLabelFormatter(Lcom/google/android/material/slider/LabelFormatter;)V
  .registers 2
  .line 1155
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->formatter:Lcom/google/android/material/slider/LabelFormatter;
    return-void
.end method

.method public setOrientation(I)V
  .registers 3
  .line 2398
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->widgetOrientation:I
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 2401
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->widgetOrientation:I
    const/4 p1, 1
  .line 2402
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->updateWidgetLayout(Z)V
    return-void
.end method

.method protected setSeparationUnit(I)V
  .registers 2
  .line 3339
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->separationUnit:I
    const/4 p1, 1
  .line 3340
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->dirtyConfig:Z
  .line 3341
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return-void
.end method

.method public setStepSize(F)V
  .registers 5
    const/4 v0, 0
    cmpg-float v0, p1, v0
    if-ltz v0, :L1
  .line 973
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    cmpl-float v0, v0, p1
    if-eqz v0, :L0
  .line 974
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->stepSize:F
    const/4 p1, 1
  .line 975
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->dirtyConfig:Z
  .line 976
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
  :L0
    return-void
  :L1
  .line 970
    new-instance v0, Ljava/lang/IllegalArgumentException;
  .line 971
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v2
    filled-new-array { p1, v1, v2 }, [Ljava/lang/Object;
    move-result-object p1
    const-string v1, "The stepSize(%s) must be 0, or a factor of the valueFrom(%s)-valueTo(%s) range"
    invoke-static { v1, p1 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public setThumbElevation(F)V
  .registers 3
  .line 1176
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setElevation(F)V
    return-void
.end method

.method public setThumbElevationResource(I)V
  .registers 3
  .line 1186
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbElevation(F)V
    return-void
.end method

.method public setThumbHeight(I)V
  .registers 5
  .line 1314
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 1318
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
  .line 1320
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    const/4 v2, 0
    invoke-virtual { v0, v2, v2, v1, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setBounds(IIII)V
  .line 1322
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz p1, :L1
  .line 1323
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->adjustCustomThumbDrawableBounds(Landroid/graphics/drawable/Drawable;)V
  :L1
  .line 1325
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawablesForValues:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/Drawable;
  .line 1326
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->adjustCustomThumbDrawableBounds(Landroid/graphics/drawable/Drawable;)V
    goto :L2
  :L3
  .line 1329
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->updateWidgetLayout(Z)V
    return-void
.end method

.method public setThumbHeightResource(I)V
  .registers 3
  .line 1342
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbHeight(I)V
    return-void
.end method

.method public setThumbRadius(I)V
  .registers 2
    mul-int/lit8 p1, p1, 2
  .line 1214
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbWidth(I)V
  .line 1215
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbHeight(I)V
    return-void
.end method

.method public setThumbRadiusResource(I)V
  .registers 3
  .line 1228
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbRadius(I)V
    return-void
.end method

.method public setThumbStrokeColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1355
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStrokeColor(Landroid/content/res/ColorStateList;)V
  .line 1356
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return-void
.end method

.method public setThumbStrokeColorResource(I)V
  .registers 3
    if-eqz p1, :L0
  .line 1371
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object p1
  .line 1370
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbStrokeColor(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method public setThumbStrokeWidth(F)V
  .registers 3
  .line 1397
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStrokeWidth(F)V
  .line 1398
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return-void
.end method

.method public setThumbStrokeWidthResource(I)V
  .registers 3
    if-eqz p1, :L0
  .line 1412
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbStrokeWidth(F)V
  :L0
    return-void
.end method

.method public setThumbTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1683
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getFillColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 1687
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
  .line 1688
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setThumbTrackGapSize(I)V
  .registers 3
  .line 1953
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 1956
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbTrackGapSize:I
  .line 1957
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setThumbWidth(I)V
  .registers 5
  .line 1256
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 1260
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
  .line 1262
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 1263
    invoke-static { }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder()Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v0
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    int-to-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
    const/4 v2, 0
    invoke-virtual { v0, v2, v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setAllCorners(IF)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v0
  .line 1262
    invoke-virtual { p1, v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 1264
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->defaultThumbDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
    invoke-virtual { p1, v2, v2, v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setBounds(IIII)V
  .line 1266
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz p1, :L1
  .line 1267
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->adjustCustomThumbDrawableBounds(Landroid/graphics/drawable/Drawable;)V
  :L1
  .line 1269
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->customThumbDrawablesForValues:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/Drawable;
  .line 1270
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->adjustCustomThumbDrawableBounds(Landroid/graphics/drawable/Drawable;)V
    goto :L2
  :L3
  .line 1273
    invoke-direct { p0, v2 }, Lcom/google/android/material/slider/BaseSlider;->updateWidgetLayout(Z)V
    return-void
.end method

.method public setThumbWidthResource(I)V
  .registers 3
  .line 1286
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setThumbWidth(I)V
    return-void
.end method

.method public setTickActiveRadius(I)V
  .registers 3
  .line 1561
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickActiveRadius:I
    if-eq v0, p1, :L0
  .line 1562
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->tickActiveRadius:I
  .line 1563
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeTicksPaint:Landroid/graphics/Paint;
    mul-int/lit8 p1, p1, 2
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const/4 p1, 0
  .line 1564
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->updateWidgetLayout(Z)V
  :L0
    return-void
.end method

.method public setTickActiveTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1747
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorActive:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 1750
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorActive:Landroid/content/res/ColorStateList;
  .line 1751
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeTicksPaint:Landroid/graphics/Paint;
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1752
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTickInactiveRadius(I)V
  .registers 3
  .line 1586
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickInactiveRadius:I
    if-eq v0, p1, :L0
  .line 1587
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->tickInactiveRadius:I
  .line 1588
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTicksPaint:Landroid/graphics/Paint;
    mul-int/lit8 p1, p1, 2
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const/4 p1, 0
  .line 1589
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->updateWidgetLayout(Z)V
  :L0
    return-void
.end method

.method public setTickInactiveTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1776
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorInactive:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 1779
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->tickColorInactive:Landroid/content/res/ColorStateList;
  .line 1780
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTicksPaint:Landroid/graphics/Paint;
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1781
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTickTintList(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 1722
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickInactiveTintList(Landroid/content/res/ColorStateList;)V
  .line 1723
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickActiveTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setTickVisibilityMode(I)V
  .registers 3
  .line 1837
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->tickVisibilityMode:I
    if-eq v0, p1, :L0
  .line 1838
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->tickVisibilityMode:I
  .line 1839
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
  :L0
    return-void
.end method

.method public setTickVisible(Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1811
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->convertToTickVisibilityMode(Z)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTickVisibilityMode(I)V
    return-void
.end method

.method public setTrackActiveTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1899
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorActive:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 1902
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorActive:Landroid/content/res/ColorStateList;
  .line 1903
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->activeTrackPaint:Landroid/graphics/Paint;
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1904
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackCornerSize(I)V
  .registers 3
  .line 2006
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackCornerSize:I
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 2009
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackCornerSize:I
  .line 2010
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackHeight(I)V
  .registers 3
  .line 1536
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackThickness:I
    if-eq v0, p1, :L0
  .line 1537
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackThickness:I
  .line 1538
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidateTrack()V
    const/4 p1, 0
  .line 1539
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->updateWidgetLayout(Z)V
  :L0
    return-void
.end method

.method public setTrackIconActiveColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2193
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveColor:Landroid/content/res/ColorStateList;
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 2197
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveColor:Landroid/content/res/ColorStateList;
  .line 2198
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateTrackIconActiveStart()V
  .line 2199
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateTrackIconActiveEnd()V
  .line 2200
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackIconActiveEnd(I)V
  .registers 3
    if-eqz p1, :L0
  .line 2141
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 2143
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveEnd(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setTrackIconActiveEnd(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 2107
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEnd:Landroid/graphics/drawable/Drawable;
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 2111
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEnd:Landroid/graphics/drawable/Drawable;
    const/4 p1, 0
  .line 2112
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveEndMutated:Z
  .line 2113
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateTrackIconActiveEnd()V
  .line 2114
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackIconActiveStart(I)V
  .registers 3
    if-eqz p1, :L0
  .line 2080
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 2082
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconActiveStart(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setTrackIconActiveStart(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 2046
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStart:Landroid/graphics/drawable/Drawable;
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 2050
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStart:Landroid/graphics/drawable/Drawable;
    const/4 p1, 0
  .line 2051
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconActiveStartMutated:Z
  .line 2052
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateTrackIconActiveStart()V
  .line 2053
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackIconInactiveColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2345
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveColor:Landroid/content/res/ColorStateList;
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 2349
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveColor:Landroid/content/res/ColorStateList;
  .line 2350
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateTrackIconInactiveStart()V
  .line 2351
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateTrackIconInactiveEnd()V
  .line 2352
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackIconInactiveEnd(I)V
  .registers 3
    if-eqz p1, :L0
  .line 2319
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 2321
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveEnd(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setTrackIconInactiveEnd(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 2285
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEnd:Landroid/graphics/drawable/Drawable;
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 2289
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEnd:Landroid/graphics/drawable/Drawable;
    const/4 p1, 0
  .line 2290
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveEndMutated:Z
  .line 2291
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateTrackIconInactiveEnd()V
  .line 2292
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackIconInactiveStart(I)V
  .registers 3
    if-eqz p1, :L0
  .line 2258
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 2260
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackIconInactiveStart(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setTrackIconInactiveStart(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 2224
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStart:Landroid/graphics/drawable/Drawable;
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 2228
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStart:Landroid/graphics/drawable/Drawable;
    const/4 p1, 0
  .line 2229
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconInactiveStartMutated:Z
  .line 2230
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->updateTrackIconInactiveStart()V
  .line 2231
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackIconSize(I)V
  .registers 3
  .line 2167
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconSize:I
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 2170
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackIconSize:I
  .line 2171
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackInactiveTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1928
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorInactive:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 1931
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackColorInactive:Landroid/content/res/ColorStateList;
  .line 1932
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->inactiveTrackPaint:Landroid/graphics/Paint;
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->getColorForState(Landroid/content/res/ColorStateList;)I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1933
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackInsideCornerSize(I)V
  .registers 3
  .line 2030
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackInsideCornerSize:I
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 2033
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackInsideCornerSize:I
  .line 2034
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackStopIndicatorSize(I)V
  .registers 3
  .line 1977
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackStopIndicatorSize:I
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 1980
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->trackStopIndicatorSize:I
  .line 1981
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider;->stopIndicatorPaint:Landroid/graphics/Paint;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 1982
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->invalidate()V
    return-void
.end method

.method public setTrackTintList(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 1874
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackInactiveTintList(Landroid/content/res/ColorStateList;)V
  .line 1875
    invoke-virtual { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->setTrackActiveTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setValueFrom(F)V
  .registers 2
  .line 803
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->valueFrom:F
    const/4 p1, 1
  .line 804
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->dirtyConfig:Z
  .line 805
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return-void
.end method

.method public setValueTo(F)V
  .registers 2
  .line 829
    iput p1, p0, Lcom/google/android/material/slider/BaseSlider;->valueTo:F
    const/4 p1, 1
  .line 830
    iput-boolean p1, p0, Lcom/google/android/material/slider/BaseSlider;->dirtyConfig:Z
  .line 831
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->postInvalidate()V
    return-void
.end method

.method setValues(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Float;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 876
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0, p1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->setValuesInternal(Ljava/util/ArrayList;)V
    return-void
.end method

.method varargs setValues([Ljava/lang/Float;)V
  .registers 3
  .line 855
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 856
    invoke-static { v0, p1 }, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z
  .line 857
    invoke-direct { p0, v0 }, Lcom/google/android/material/slider/BaseSlider;->setValuesInternal(Ljava/util/ArrayList;)V
    return-void
.end method

.method updateBoundsForVirtualViewId(ILandroid/graphics/Rect;)V
  .registers 9
  .line 4099
    iget v0, p0, Lcom/google/android/material/slider/BaseSlider;->trackSidePadding:I
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->getValues()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-direct { p0, p1 }, Lcom/google/android/material/slider/BaseSlider;->normalizeValue(F)F
    move-result p1
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->trackWidth:I
    int-to-float v1, v1
    mul-float/2addr p1, v1
    float-to-int p1, p1
    add-int/2addr v0, p1
  .line 4100
    invoke-direct { p0 }, Lcom/google/android/material/slider/BaseSlider;->calculateTrackCenter()I
    move-result p1
  .line 4101
    iget v1, p0, Lcom/google/android/material/slider/BaseSlider;->thumbWidth:I
    div-int/lit8 v1, v1, 2
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->minTouchTargetSize:I
    div-int/lit8 v2, v2, 2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 4102
    iget v2, p0, Lcom/google/android/material/slider/BaseSlider;->thumbHeight:I
    div-int/lit8 v2, v2, 2
    iget v3, p0, Lcom/google/android/material/slider/BaseSlider;->minTouchTargetSize:I
    div-int/lit8 v3, v3, 2
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
  .line 4103
    new-instance v3, Landroid/graphics/RectF;
    sub-int v4, v0, v1
    int-to-float v4, v4
    sub-int v5, p1, v2
    int-to-float v5, v5
    add-int/2addr v0, v1
    int-to-float v0, v0
    add-int/2addr p1, v2
    int-to-float p1, p1
    invoke-direct { v3, v4, v5, v0, p1 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 4109
    invoke-virtual { p0 }, Lcom/google/android/material/slider/BaseSlider;->isVertical()Z
    move-result p1
    if-eqz p1, :L0
  .line 4110
    iget-object p1, p0, Lcom/google/android/material/slider/BaseSlider;->rotationMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p1, v3 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  :L0
  .line 4112
    iget p1, v3, Landroid/graphics/RectF;->left:F
    float-to-int p1, p1
    iget v0, v3, Landroid/graphics/RectF;->top:F
    float-to-int v0, v0
    iget v1, v3, Landroid/graphics/RectF;->right:F
    float-to-int v1, v1
    iget v2, v3, Landroid/graphics/RectF;->bottom:F
    float-to-int v2, v2
    invoke-virtual { p2, p1, v0, v1, v2 }, Landroid/graphics/Rect;->set(IIII)V
    return-void
.end method
