.class public Lcom/google/android/material/textfield/TextInputLayout;
.super Landroid/widget/LinearLayout;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "TextInputLayout.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;,
    Lcom/google/android/material/textfield/TextInputLayout$AccessibilityDelegate;,
    Lcom/google/android/material/textfield/TextInputLayout$SavedState;,
    Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;,
    Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;,
    Lcom/google/android/material/textfield/TextInputLayout$EndIconMode;,
    Lcom/google/android/material/textfield/TextInputLayout$BoxBackgroundMode;
  }
.end annotation

.field public final static BOX_BACKGROUND_FILLED:I = 1

.field public final static BOX_BACKGROUND_NONE:I = 0

.field public final static BOX_BACKGROUND_OUTLINE:I = 2

.field private final static DEFAULT_PLACEHOLDER_FADE_DURATION:I = 87

.field private final static DEF_STYLE_RES:I = 0

.field private final static EDIT_TEXT_BACKGROUND_RIPPLE_STATE:[[I

.field public final static END_ICON_CLEAR_TEXT:I = 2

.field public final static END_ICON_CUSTOM:I = -1

.field public final static END_ICON_DROPDOWN_MENU:I = 3

.field public final static END_ICON_NONE:I = 0

.field public final static END_ICON_PASSWORD_TOGGLE:I = 1

.field private final static INVALID_MAX_LENGTH:I = -1

.field private final static LABEL_SCALE_ANIMATION_DURATION:I = 167

.field private final static LOG_TAG:Ljava/lang/String; = "TextInputLayout"

.field private final static NO_WIDTH:I = -1

.field private final static PLACEHOLDER_START_DELAY:I = 67

.field private final static TAG:Ljava/lang/String; = "TextInputLayout"

.field private animator:Landroid/animation/ValueAnimator;

.field private areCornerRadiiRtl:Z

.field private boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;

.field private boxBackgroundApplied:Z

.field private boxBackgroundColor:I

.field private boxBackgroundMode:I

.field private boxCollapsedPaddingTopPx:I

.field private final boxLabelCutoutPaddingPx:I

.field private boxStrokeColor:I

.field private boxStrokeWidthDefaultPx:I

.field private boxStrokeWidthFocusedPx:I

.field private boxStrokeWidthPx:I

.field private boxUnderlineDefault:Lcom/google/android/material/shape/MaterialShapeDrawable;

.field private boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;

.field final collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;

.field counterEnabled:Z

.field private counterMaxLength:I

.field private counterOverflowTextAppearance:I

.field private counterOverflowTextColor:Landroid/content/res/ColorStateList;

.field private counterOverflowed:Z

.field private counterTextAppearance:I

.field private counterTextColor:Landroid/content/res/ColorStateList;

.field private counterView:Landroid/widget/TextView;

.field private cursorColor:Landroid/content/res/ColorStateList;

.field private cursorErrorColor:Landroid/content/res/ColorStateList;

.field private defaultFilledBackgroundColor:I

.field private defaultHintTextColor:Landroid/content/res/ColorStateList;

.field private defaultStrokeColor:I

.field private disabledColor:I

.field private disabledFilledBackgroundColor:I

.field editText:Landroid/widget/EditText;

.field private final editTextAttachedListeners:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet<",
      "Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;",
      ">;"
    }
  .end annotation
.end field

.field private endDummyDrawable:Landroid/graphics/drawable/Drawable;

.field private endDummyDrawableWidth:I

.field private final endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;

.field private expandedHintEnabled:Z

.field private final extraSpaceBetweenPlaceholderAndHint:I

.field private filledDropDownMenuBackground:Landroid/graphics/drawable/StateListDrawable;

.field private focusedFilledBackgroundColor:I

.field private focusedStrokeColor:I

.field private focusedTextColor:Landroid/content/res/ColorStateList;

.field private globalLayoutListenerAdded:Z

.field private hint:Ljava/lang/CharSequence;

.field private hintAnimationEnabled:Z

.field private hintEnabled:Z

.field private hintExpanded:Z

.field private hoveredFilledBackgroundColor:I

.field private hoveredStrokeColor:I

.field private inDrawableStateChanged:Z

.field private final indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;

.field private final inputFrame:Landroid/widget/FrameLayout;

.field private isProvidingHint:Z

.field private lengthCounter:Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;

.field private maxEms:I

.field private maxWidth:I

.field private minEms:I

.field private minWidth:I

.field private originalEditTextEndDrawable:Landroid/graphics/drawable/Drawable;

.field originalEditTextMinimumHeight:I

.field private originalHint:Ljava/lang/CharSequence;

.field private outlinedDropDownMenuBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;

.field private placeholderEnabled:Z

.field private placeholderFadeIn:Landroidx/transition/Fade;

.field private placeholderFadeOut:Landroidx/transition/Fade;

.field private placeholderText:Ljava/lang/CharSequence;

.field private placeholderTextAppearance:I

.field private placeholderTextColor:Landroid/content/res/ColorStateList;

.field private placeholderTextView:Landroid/widget/TextView;

.field private restoringSavedState:Z

.field private shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;

.field private startDummyDrawable:Landroid/graphics/drawable/Drawable;

.field private startDummyDrawableWidth:I

.field private final startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;

.field private strokeErrorColor:Landroid/content/res/ColorStateList;

.field private final tmpBoundsRect:Landroid/graphics/Rect;

.field private final tmpRect:Landroid/graphics/Rect;

.field private final tmpRectF:Landroid/graphics/RectF;

.field private typeface:Landroid/graphics/Typeface;

.method static constructor <clinit>()V
  .registers 2
  .line 208
    sget v0, Lcom/google/android/material/R$style;->Widget_Design_TextInputLayout:I
    sput v0, Lcom/google/android/material/textfield/TextInputLayout;->DEF_STYLE_RES:I
    const v0, 16842919
  .line 219
    filled-new-array { v0 }, [I
    move-result-object v0
    const/4 v1, 0
    new-array v1, v1, [I
    filled-new-array { v0, v1 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/textfield/TextInputLayout;->EDIT_TEXT_BACKGROUND_RIPPLE_STATE:[[I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 467
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/textfield/TextInputLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 471
    sget v0, Lcom/google/android/material/R$attr;->textInputStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/textfield/TextInputLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 20
    move-object/from16 v0, p0
    move-object/from16 v7, p2
    move/from16 v8, p3
  .line 475
    sget v9, Lcom/google/android/material/textfield/TextInputLayout;->DEF_STYLE_RES:I
    move-object/from16 v1, p1
    invoke-static { v1, v7, v8, v9 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1, v7, v8 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 v10, -1
  .line 233
    iput v10, v0, Lcom/google/android/material/textfield/TextInputLayout;->minEms:I
  .line 234
    iput v10, v0, Lcom/google/android/material/textfield/TextInputLayout;->maxEms:I
  .line 235
    iput v10, v0, Lcom/google/android/material/textfield/TextInputLayout;->minWidth:I
  .line 236
    iput v10, v0, Lcom/google/android/material/textfield/TextInputLayout;->maxWidth:I
  .line 238
    new-instance v1, Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-direct { v1, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;-><init>(Lcom/google/android/material/textfield/TextInputLayout;)V
    iput-object v1, v0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
  .line 256
    new-instance v1, Lcom/google/android/material/textfield/TextInputLayout$$ExternalSyntheticLambda1;
    invoke-direct { v1 }, Lcom/google/android/material/textfield/TextInputLayout$$ExternalSyntheticLambda1;-><init>()V
    iput-object v1, v0, Lcom/google/android/material/textfield/TextInputLayout;->lengthCounter:Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;
  .line 318
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
    iput-object v1, v0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRect:Landroid/graphics/Rect;
  .line 319
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
    iput-object v1, v0, Lcom/google/android/material/textfield/TextInputLayout;->tmpBoundsRect:Landroid/graphics/Rect;
  .line 320
    new-instance v1, Landroid/graphics/RectF;
    invoke-direct { v1 }, Landroid/graphics/RectF;-><init>()V
    iput-object v1, v0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
  .line 427
    new-instance v1, Ljava/util/LinkedHashSet;
    invoke-direct { v1 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v1, v0, Lcom/google/android/material/textfield/TextInputLayout;->editTextAttachedListeners:Ljava/util/LinkedHashSet;
  .line 454
    new-instance v1, Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-direct { v1, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;-><init>(Landroid/view/View;)V
    iput-object v1, v0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    const/4 v11, 0
  .line 464
    iput-boolean v11, v0, Lcom/google/android/material/textfield/TextInputLayout;->globalLayoutListenerAdded:Z
  .line 477
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v12
    const/4 v13, 1
  .line 479
    invoke-virtual { v0, v13 }, Lcom/google/android/material/textfield/TextInputLayout;->setOrientation(I)V
  .line 480
    invoke-virtual { v0, v11 }, Lcom/google/android/material/textfield/TextInputLayout;->setWillNotDraw(Z)V
  .line 481
    invoke-virtual { v0, v13 }, Lcom/google/android/material/textfield/TextInputLayout;->setAddStatesFromChildren(Z)V
  .line 483
    new-instance v14, Landroid/widget/FrameLayout;
    invoke-direct { v14, v12 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v14, v0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
  .line 485
    invoke-virtual { v14, v13 }, Landroid/widget/FrameLayout;->setAddStatesFromChildren(Z)V
  .line 487
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    invoke-virtual { v1, v2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setTextSizeInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 488
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    invoke-virtual { v1, v2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setPositionInterpolator(Landroid/animation/TimeInterpolator;)V
    const v2, 8388659
  .line 489
    invoke-virtual { v1, v2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextGravity(I)V
  .line 491
    sget-object v3, Lcom/google/android/material/R$styleable;->TextInputLayout:[I
    sget v1, Lcom/google/android/material/R$styleable;->TextInputLayout_counterTextAppearance:I
    sget v2, Lcom/google/android/material/R$styleable;->TextInputLayout_counterOverflowTextAppearance:I
    sget v4, Lcom/google/android/material/R$styleable;->TextInputLayout_errorTextAppearance:I
    sget v5, Lcom/google/android/material/R$styleable;->TextInputLayout_helperTextTextAppearance:I
    sget v6, Lcom/google/android/material/R$styleable;->TextInputLayout_hintTextAppearance:I
    filled-new-array { v1, v2, v4, v5, v6 }, [I
    move-result-object v6
    move-object v1, v12
    move-object/from16 v2, p2
    move/from16 v4, p3
    move v5, v9
  .line 492
    invoke-static/range { v1 .. v6 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainTintedStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroidx/appcompat/widget/TintTypedArray;
    move-result-object v1
  .line 504
    new-instance v2, Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-direct { v2, v0, v1 }, Lcom/google/android/material/textfield/StartCompoundLayout;-><init>(Lcom/google/android/material/textfield/TextInputLayout;Landroidx/appcompat/widget/TintTypedArray;)V
    iput-object v2, v0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
  .line 506
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_hintEnabled:I
    invoke-virtual { v1, v3, v13 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result v3
    iput-boolean v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
  .line 507
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_hint:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getText(I)Ljava/lang/CharSequence;
    move-result-object v3
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V
  .line 508
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_hintAnimationEnabled:I
    invoke-virtual { v1, v3, v13 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result v3
    iput-boolean v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->hintAnimationEnabled:Z
  .line 509
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_expandedHintEnabled:I
    invoke-virtual { v1, v3, v13 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result v3
    iput-boolean v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->expandedHintEnabled:Z
  .line 511
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_minEms:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L0
  .line 512
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_minEms:I
    invoke-virtual { v1, v3, v10 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result v3
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setMinEms(I)V
    goto :L1
  :L0
  .line 513
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_minWidth:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L1
  .line 514
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_minWidth:I
    invoke-virtual { v1, v3, v10 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result v3
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setMinWidth(I)V
  :L1
  .line 516
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_maxEms:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L2
  .line 517
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_maxEms:I
    invoke-virtual { v1, v3, v10 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result v3
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setMaxEms(I)V
    goto :L3
  :L2
  .line 518
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_maxWidth:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L3
  .line 519
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_maxWidth:I
    invoke-virtual { v1, v3, v10 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result v3
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setMaxWidth(I)V
  :L3
  .line 523
    invoke-static { v12, v7, v8, v9 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder(Landroid/content/Context;Landroid/util/AttributeSet;II)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v3
    iput-object v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 527
    invoke-virtual { v12 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    sget v4, Lcom/google/android/material/R$dimen;->mtrl_textinput_box_label_cutout_padding:I
  .line 528
    invoke-virtual { v3, v4 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result v3
    iput v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->boxLabelCutoutPaddingPx:I
  .line 529
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_boxCollapsedPaddingTop:I
  .line 530
    invoke-virtual { v1, v3, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelOffset(II)I
    move-result v3
    iput v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->boxCollapsedPaddingTopPx:I
  .line 532
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    sget v4, Lcom/google/android/material/R$dimen;->m3_multiline_hint_filled_text_extra_space:I
    invoke-virtual { v3, v4 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v3
    iput v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->extraSpaceBetweenPlaceholderAndHint:I
  .line 534
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_boxStrokeWidth:I
  .line 538
    invoke-virtual { v12 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    sget v5, Lcom/google/android/material/R$dimen;->mtrl_textinput_box_stroke_width_default:I
  .line 539
    invoke-virtual { v4, v5 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v4
  .line 535
    invoke-virtual { v1, v3, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result v3
    iput v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthDefaultPx:I
  .line 540
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_boxStrokeWidthFocused:I
  .line 544
    invoke-virtual { v12 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    sget v5, Lcom/google/android/material/R$dimen;->mtrl_textinput_box_stroke_width_focused:I
  .line 545
    invoke-virtual { v4, v5 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v4
  .line 541
    invoke-virtual { v1, v3, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result v3
    iput v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthFocusedPx:I
  .line 546
    iget v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthDefaultPx:I
    iput v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthPx:I
  .line 548
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_boxCornerRadiusTopStart:I
    const/high16 v4, -16512
  .line 549
    invoke-virtual { v1, v3, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimension(IF)F
    move-result v3
  .line 550
    sget v5, Lcom/google/android/material/R$styleable;->TextInputLayout_boxCornerRadiusTopEnd:I
  .line 551
    invoke-virtual { v1, v5, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimension(IF)F
    move-result v5
  .line 552
    sget v6, Lcom/google/android/material/R$styleable;->TextInputLayout_boxCornerRadiusBottomEnd:I
  .line 553
    invoke-virtual { v1, v6, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimension(IF)F
    move-result v6
  .line 554
    sget v7, Lcom/google/android/material/R$styleable;->TextInputLayout_boxCornerRadiusBottomStart:I
  .line 555
    invoke-virtual { v1, v7, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getDimension(IF)F
    move-result v4
  .line 556
    iget-object v7, v0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v7 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->toBuilder()Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v7
    const/4 v8, 0
    cmpl-float v9, v3, v8
    if-ltz v9, :L4
  .line 558
    invoke-virtual { v7, v3 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopLeftCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
  :L4
    cmpl-float v3, v5, v8
    if-ltz v3, :L5
  .line 561
    invoke-virtual { v7, v5 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopRightCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
  :L5
    cmpl-float v3, v6, v8
    if-ltz v3, :L6
  .line 564
    invoke-virtual { v7, v6 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomRightCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
  :L6
    cmpl-float v3, v4, v8
    if-ltz v3, :L7
  .line 567
    invoke-virtual { v7, v4 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomLeftCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
  :L7
  .line 569
    invoke-virtual { v7 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v3
    iput-object v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 571
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_boxBackgroundColor:I
  .line 572
    invoke-static { v12, v1, v3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v3
    if-eqz v3, :L9
  .line 575
    invoke-virtual { v3 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v4
    iput v4, v0, Lcom/google/android/material/textfield/TextInputLayout;->defaultFilledBackgroundColor:I
  .line 576
    iput v4, v0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
  .line 577
    invoke-virtual { v3 }, Landroid/content/res/ColorStateList;->isStateful()Z
    move-result v4
    const v5, 16843623
    const v6, -16842910
    if-eqz v4, :L8
  .line 578
    filled-new-array { v6 }, [I
    move-result-object v4
  .line 579
    invoke-virtual { v3, v4, v10 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v4
    iput v4, v0, Lcom/google/android/material/textfield/TextInputLayout;->disabledFilledBackgroundColor:I
    const v4, 16842908
    const v6, 16842910
  .line 581
    filled-new-array { v4, v6 }, [I
    move-result-object v4
  .line 582
    invoke-virtual { v3, v4, v10 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v4
    iput v4, v0, Lcom/google/android/material/textfield/TextInputLayout;->focusedFilledBackgroundColor:I
  .line 584
    filled-new-array { v5, v6 }, [I
    move-result-object v4
  .line 585
    invoke-virtual { v3, v4, v10 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v3
    iput v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->hoveredFilledBackgroundColor:I
    goto :L10
  :L8
  .line 588
    iget v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->defaultFilledBackgroundColor:I
    iput v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->focusedFilledBackgroundColor:I
  .line 589
    sget v3, Lcom/google/android/material/R$color;->mtrl_filled_background_color:I
  .line 590
    invoke-static { v12, v3 }, Landroidx/appcompat/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object v3
  .line 591
    filled-new-array { v6 }, [I
    move-result-object v4
  .line 592
    invoke-virtual { v3, v4, v10 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v4
    iput v4, v0, Lcom/google/android/material/textfield/TextInputLayout;->disabledFilledBackgroundColor:I
  .line 594
    filled-new-array { v5 }, [I
    move-result-object v4
  .line 595
    invoke-virtual { v3, v4, v10 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v3
    iput v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->hoveredFilledBackgroundColor:I
    goto :L10
  :L9
  .line 599
    iput v11, v0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
  .line 600
    iput v11, v0, Lcom/google/android/material/textfield/TextInputLayout;->defaultFilledBackgroundColor:I
  .line 601
    iput v11, v0, Lcom/google/android/material/textfield/TextInputLayout;->disabledFilledBackgroundColor:I
  .line 602
    iput v11, v0, Lcom/google/android/material/textfield/TextInputLayout;->focusedFilledBackgroundColor:I
  .line 603
    iput v11, v0, Lcom/google/android/material/textfield/TextInputLayout;->hoveredFilledBackgroundColor:I
  :L10
  .line 606
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_textColorHint:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L11
  .line 607
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_android_textColorHint:I
  .line 608
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    iput-object v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->focusedTextColor:Landroid/content/res/ColorStateList;
    iput-object v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->defaultHintTextColor:Landroid/content/res/ColorStateList;
  :L11
  .line 611
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_boxStrokeColor:I
  .line 612
    invoke-static { v12, v1, v3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v3
  .line 614
    sget v4, Lcom/google/android/material/R$styleable;->TextInputLayout_boxStrokeColor:I
    invoke-virtual { v1, v4, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getColor(II)I
    move-result v4
    iput v4, v0, Lcom/google/android/material/textfield/TextInputLayout;->focusedStrokeColor:I
  .line 615
    sget v4, Lcom/google/android/material/R$color;->mtrl_textinput_default_box_stroke_color:I
  .line 616
    invoke-static { v12, v4 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v4
    iput v4, v0, Lcom/google/android/material/textfield/TextInputLayout;->defaultStrokeColor:I
  .line 617
    sget v4, Lcom/google/android/material/R$color;->mtrl_textinput_disabled_color:I
    invoke-static { v12, v4 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v4
    iput v4, v0, Lcom/google/android/material/textfield/TextInputLayout;->disabledColor:I
  .line 618
    sget v4, Lcom/google/android/material/R$color;->mtrl_textinput_hovered_box_stroke_color:I
  .line 619
    invoke-static { v12, v4 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v4
    iput v4, v0, Lcom/google/android/material/textfield/TextInputLayout;->hoveredStrokeColor:I
    if-eqz v3, :L12
  .line 622
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setBoxStrokeColorStateList(Landroid/content/res/ColorStateList;)V
  :L12
  .line 624
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_boxStrokeErrorColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L13
  .line 625
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_boxStrokeErrorColor:I
  .line 626
    invoke-static { v12, v1, v3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v3
  .line 625
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setBoxStrokeErrorColor(Landroid/content/res/ColorStateList;)V
  :L13
  .line 630
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_hintTextAppearance:I
    invoke-virtual { v1, v3, v10 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result v3
    if-eq v3, v10, :L14
  .line 632
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_hintTextAppearance:I
    invoke-virtual { v1, v3, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result v3
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setHintTextAppearance(I)V
  :L14
  .line 635
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_cursorColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    iput-object v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->cursorColor:Landroid/content/res/ColorStateList;
  .line 636
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_cursorErrorColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    iput-object v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->cursorErrorColor:Landroid/content/res/ColorStateList;
  .line 638
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_errorTextAppearance:I
  .line 639
    invoke-virtual { v1, v3, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result v3
  .line 640
    sget v4, Lcom/google/android/material/R$styleable;->TextInputLayout_errorContentDescription:I
  .line 641
    invoke-virtual { v1, v4 }, Landroidx/appcompat/widget/TintTypedArray;->getText(I)Ljava/lang/CharSequence;
    move-result-object v4
  .line 642
    sget v5, Lcom/google/android/material/R$styleable;->TextInputLayout_errorAccessibilityLiveRegion:I
  .line 643
    invoke-virtual { v1, v5, v13 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result v5
  .line 646
    sget v6, Lcom/google/android/material/R$styleable;->TextInputLayout_errorEnabled:I
    invoke-virtual { v1, v6, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result v6
  .line 648
    sget v7, Lcom/google/android/material/R$styleable;->TextInputLayout_helperTextTextAppearance:I
  .line 649
    invoke-virtual { v1, v7, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result v7
  .line 650
    sget v8, Lcom/google/android/material/R$styleable;->TextInputLayout_helperTextEnabled:I
  .line 651
    invoke-virtual { v1, v8, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result v8
  .line 652
    sget v9, Lcom/google/android/material/R$styleable;->TextInputLayout_helperText:I
    invoke-virtual { v1, v9 }, Landroidx/appcompat/widget/TintTypedArray;->getText(I)Ljava/lang/CharSequence;
    move-result-object v9
  .line 654
    sget v12, Lcom/google/android/material/R$styleable;->TextInputLayout_placeholderTextAppearance:I
  .line 655
    invoke-virtual { v1, v12, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result v12
  .line 656
    sget v15, Lcom/google/android/material/R$styleable;->TextInputLayout_placeholderText:I
    invoke-virtual { v1, v15 }, Landroidx/appcompat/widget/TintTypedArray;->getText(I)Ljava/lang/CharSequence;
    move-result-object v15
  .line 658
    sget v13, Lcom/google/android/material/R$styleable;->TextInputLayout_counterEnabled:I
    invoke-virtual { v1, v13, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result v13
  .line 659
    sget v11, Lcom/google/android/material/R$styleable;->TextInputLayout_counterMaxLength:I
    invoke-virtual { v1, v11, v10 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result v10
    invoke-virtual { v0, v10 }, Lcom/google/android/material/textfield/TextInputLayout;->setCounterMaxLength(I)V
  .line 660
    sget v10, Lcom/google/android/material/R$styleable;->TextInputLayout_counterTextAppearance:I
    const/4 v11, 0
    invoke-virtual { v1, v10, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result v10
    iput v10, v0, Lcom/google/android/material/textfield/TextInputLayout;->counterTextAppearance:I
  .line 661
    sget v10, Lcom/google/android/material/R$styleable;->TextInputLayout_counterOverflowTextAppearance:I
  .line 662
    invoke-virtual { v1, v10, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result v10
    iput v10, v0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowTextAppearance:I
  .line 664
    sget v10, Lcom/google/android/material/R$styleable;->TextInputLayout_boxBackgroundMode:I
  .line 665
    invoke-virtual { v1, v10, v11 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result v10
  .line 664
    invoke-virtual { v0, v10 }, Lcom/google/android/material/textfield/TextInputLayout;->setBoxBackgroundMode(I)V
  .line 667
    invoke-virtual { v0, v4 }, Lcom/google/android/material/textfield/TextInputLayout;->setErrorContentDescription(Ljava/lang/CharSequence;)V
  .line 668
    invoke-virtual { v0, v5 }, Lcom/google/android/material/textfield/TextInputLayout;->setErrorAccessibilityLiveRegion(I)V
  .line 670
    iget v4, v0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowTextAppearance:I
    invoke-virtual { v0, v4 }, Lcom/google/android/material/textfield/TextInputLayout;->setCounterOverflowTextAppearance(I)V
  .line 671
    invoke-virtual { v0, v7 }, Lcom/google/android/material/textfield/TextInputLayout;->setHelperTextTextAppearance(I)V
  .line 672
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setErrorTextAppearance(I)V
  .line 673
    iget v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->counterTextAppearance:I
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setCounterTextAppearance(I)V
  .line 674
    invoke-virtual { v0, v15 }, Lcom/google/android/material/textfield/TextInputLayout;->setPlaceholderText(Ljava/lang/CharSequence;)V
  .line 675
    invoke-virtual { v0, v12 }, Lcom/google/android/material/textfield/TextInputLayout;->setPlaceholderTextAppearance(I)V
  .line 677
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_errorTextColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L15
  .line 678
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_errorTextColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setErrorTextColor(Landroid/content/res/ColorStateList;)V
  :L15
  .line 680
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_helperTextTextColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L16
  .line 681
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_helperTextTextColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setHelperTextColor(Landroid/content/res/ColorStateList;)V
  :L16
  .line 683
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_hintTextColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L17
  .line 684
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_hintTextColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setHintTextColor(Landroid/content/res/ColorStateList;)V
  :L17
  .line 686
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_counterTextColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L18
  .line 687
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_counterTextColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setCounterTextColor(Landroid/content/res/ColorStateList;)V
  :L18
  .line 689
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_counterOverflowTextColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L19
  .line 690
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_counterOverflowTextColor:I
  .line 691
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v3
  .line 690
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setCounterOverflowTextColor(Landroid/content/res/ColorStateList;)V
  :L19
  .line 693
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_placeholderTextColor:I
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L20
  .line 694
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_placeholderTextColor:I
  .line 695
    invoke-virtual { v1, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v3
  .line 694
    invoke-virtual { v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->setPlaceholderTextColor(Landroid/content/res/ColorStateList;)V
  :L20
  .line 698
    new-instance v3, Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-direct { v3, v0, v1 }, Lcom/google/android/material/textfield/EndCompoundLayout;-><init>(Lcom/google/android/material/textfield/TextInputLayout;Landroidx/appcompat/widget/TintTypedArray;)V
    iput-object v3, v0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
  .line 700
    sget v4, Lcom/google/android/material/R$styleable;->TextInputLayout_android_enabled:I
    const/4 v5, 1
    invoke-virtual { v1, v4, v5 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result v4
  .line 701
    sget v7, Lcom/google/android/material/R$styleable;->TextInputLayout_hintMaxLines:I
    invoke-virtual { v1, v7, v5 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result v7
    invoke-virtual { v0, v7 }, Lcom/google/android/material/textfield/TextInputLayout;->setHintMaxLines(I)V
  .line 703
    invoke-virtual { v1 }, Landroidx/appcompat/widget/TintTypedArray;->recycle()V
    const/4 v1, 2
  .line 707
    invoke-virtual { v0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->setImportantForAccessibility(I)V
  .line 712
    invoke-virtual { v0, v5 }, Lcom/google/android/material/textfield/TextInputLayout;->setImportantForAutofill(I)V
  .line 715
    invoke-virtual { v14, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 716
    invoke-virtual { v14, v3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 718
    invoke-virtual { v0, v14 }, Lcom/google/android/material/textfield/TextInputLayout;->addView(Landroid/view/View;)V
  .line 723
    invoke-virtual { v0, v4 }, Lcom/google/android/material/textfield/TextInputLayout;->setEnabled(Z)V
  .line 725
    invoke-virtual { v0, v8 }, Lcom/google/android/material/textfield/TextInputLayout;->setHelperTextEnabled(Z)V
  .line 726
    invoke-virtual { v0, v6 }, Lcom/google/android/material/textfield/TextInputLayout;->setErrorEnabled(Z)V
  .line 727
    invoke-virtual { v0, v13 }, Lcom/google/android/material/textfield/TextInputLayout;->setCounterEnabled(Z)V
  .line 729
    invoke-virtual { v0, v9 }, Lcom/google/android/material/textfield/TextInputLayout;->setHelperText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/textfield/TextInputLayout;)Z
  .registers 1
  .line 204
    iget-boolean p0, p0, Lcom/google/android/material/textfield/TextInputLayout;->restoringSavedState:Z
    return p0
.end method

.method static synthetic access$100(Lcom/google/android/material/textfield/TextInputLayout;)Z
  .registers 1
  .line 204
    iget-boolean p0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderEnabled:Z
    return p0
.end method

.method static synthetic access$200(Lcom/google/android/material/textfield/TextInputLayout;Landroid/text/Editable;)V
  .registers 2
  .line 204
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->updatePlaceholderText(Landroid/text/Editable;)V
    return-void
.end method

.method static synthetic access$300(Lcom/google/android/material/textfield/TextInputLayout;)Lcom/google/android/material/textfield/EndCompoundLayout;
  .registers 1
  .line 204
    iget-object p0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    return-object p0
.end method

.method static synthetic access$400(Lcom/google/android/material/textfield/TextInputLayout;)Lcom/google/android/material/textfield/StartCompoundLayout;
  .registers 1
  .line 204
    iget-object p0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    return-object p0
.end method

.method static synthetic access$500(Lcom/google/android/material/textfield/TextInputLayout;)Lcom/google/android/material/textfield/IndicatorViewController;
  .registers 1
  .line 204
    iget-object p0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    return-object p0
.end method

.method private addPlaceholderTextView()V
  .registers 3
  .line 2558
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 2559
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v1, v0 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 2560
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
    return-void
.end method

.method private adjustFilledEditTextPaddingForLargeFont()V
  .registers 7
  .line 1002
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L3
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v1, 1
    if-eq v0, v1, :L0
    goto/16 :L3
  :L0
  .line 1006
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isHintTextSingleLine()Z
    move-result v0
    if-nez v0, :L1
  .line 1007
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 1008
    invoke-virtual { v0 }, Landroid/widget/EditText;->getPaddingStart()I
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 1009
    invoke-virtual { v2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextHeight()F
    move-result v2
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->extraSpaceBetweenPlaceholderAndHint:I
    int-to-float v3, v3
    add-float/2addr v2, v3
    float-to-int v2, v2
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 1011
    invoke-virtual { v3 }, Landroid/widget/EditText;->getPaddingEnd()I
    move-result v3
  .line 1012
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    sget v5, Lcom/google/android/material/R$dimen;->material_filled_edittext_font_1_3_padding_bottom:I
  .line 1013
    invoke-virtual { v4, v5 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v4
  .line 1007
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/EditText;->setPaddingRelative(IIII)V
    goto :L3
  :L1
  .line 1014
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/android/material/resources/MaterialResources;->isFontScaleAtLeast2_0(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L2
  .line 1015
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 1016
    invoke-virtual { v0 }, Landroid/widget/EditText;->getPaddingStart()I
    move-result v1
  .line 1017
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/google/android/material/R$dimen;->material_filled_edittext_font_2_0_padding_top:I
  .line 1018
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 1019
    invoke-virtual { v3 }, Landroid/widget/EditText;->getPaddingEnd()I
    move-result v3
  .line 1020
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    sget v5, Lcom/google/android/material/R$dimen;->material_filled_edittext_font_2_0_padding_bottom:I
  .line 1021
    invoke-virtual { v4, v5 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v4
  .line 1015
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/EditText;->setPaddingRelative(IIII)V
    goto :L3
  :L2
  .line 1022
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/android/material/resources/MaterialResources;->isFontScaleAtLeast1_3(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L3
  .line 1023
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 1024
    invoke-virtual { v0 }, Landroid/widget/EditText;->getPaddingStart()I
    move-result v1
  .line 1025
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/google/android/material/R$dimen;->material_filled_edittext_font_1_3_padding_top:I
  .line 1026
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 1027
    invoke-virtual { v3 }, Landroid/widget/EditText;->getPaddingEnd()I
    move-result v3
  .line 1028
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    sget v5, Lcom/google/android/material/R$dimen;->material_filled_edittext_font_1_3_padding_bottom:I
  .line 1029
    invoke-virtual { v4, v5 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v4
  .line 1023
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/EditText;->setPaddingRelative(IIII)V
  :L3
    return-void
.end method

.method private applyBoxAttributes()V
  .registers 4
  .line 3035
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-nez v0, :L0
    return-void
  :L0
  .line 3039
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    if-eq v0, v1, :L1
  .line 3040
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  :L1
  .line 3043
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->canDrawOutlineStroke()Z
    move-result v0
    if-eqz v0, :L2
  .line 3044
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthPx:I
    int-to-float v1, v1
    iget v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    invoke-virtual { v0, v1, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStroke(FI)V
  :L2
  .line 3047
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->calculateBoxBackgroundColor()I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
  .line 3048
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-static { v0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
  .line 3050
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->applyBoxUnderlineAttributes()V
  .line 3051
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextBoxBackgroundIfNeeded()V
    return-void
.end method

.method private applyBoxUnderlineAttributes()V
  .registers 3
  .line 3056
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineDefault:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-nez v0, :L0
    goto :L4
  :L0
  .line 3060
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->canDrawStroke()Z
    move-result v0
    if-eqz v0, :L3
  .line 3063
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineDefault:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 3064
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->isFocused()Z
    move-result v1
    if-eqz v1, :L1
  .line 3065
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultStrokeColor:I
    invoke-static { v1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    goto :L2
  :L1
  .line 3066
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    invoke-static { v1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v1
  :L2
  .line 3063
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
  .line 3067
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    invoke-static { v1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
  :L3
  .line 3069
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->invalidate()V
  :L4
    return-void
.end method

.method private applyCutoutPadding(Landroid/graphics/RectF;)V
  .registers 4
  .line 4414
    iget v0, p1, Landroid/graphics/RectF;->left:F
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxLabelCutoutPaddingPx:I
    int-to-float v1, v1
    sub-float/2addr v0, v1
    iput v0, p1, Landroid/graphics/RectF;->left:F
  .line 4415
    iget v0, p1, Landroid/graphics/RectF;->right:F
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxLabelCutoutPaddingPx:I
    int-to-float v1, v1
    add-float/2addr v0, v1
    iput v0, p1, Landroid/graphics/RectF;->right:F
    return-void
.end method

.method private assignBoxBackgroundByMode()V
  .registers 4
  .line 822
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v1, 0
    if-eqz v0, :L4
    const/4 v2, 1
    if-eq v0, v2, :L3
    const/4 v2, 2
    if-ne v0, v2, :L2
  .line 829
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    instance-of v0, v0, Lcom/google/android/material/textfield/CutoutDrawable;
    if-nez v0, :L0
  .line 830
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-static { v0 }, Lcom/google/android/material/textfield/CutoutDrawable;->create(Lcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/textfield/CutoutDrawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    goto :L1
  :L0
  .line 832
    new-instance v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-direct { v0, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
  :L1
  .line 834
    iput-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineDefault:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 835
    iput-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;
    goto :L5
  :L2
  .line 843
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " is illegal; only @BoxBackgroundMode constants are supported."
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
  .line 824
    new-instance v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-direct { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 825
    new-instance v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineDefault:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 826
    new-instance v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;
    goto :L5
  :L4
  .line 838
    iput-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 839
    iput-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineDefault:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 840
    iput-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;
  :L5
    return-void
.end method

.method private calculateBoxBackgroundColor()I
  .registers 4
  .line 3026
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
  .line 3027
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v2, 1
    if-ne v1, v2, :L0
  .line 3028
    sget v0, Lcom/google/android/material/R$attr;->colorSurface:I
    const/4 v1, 0
    invoke-static { p0, v0, v1 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;II)I
    move-result v0
  .line 3029
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
    invoke-static { v0, v1 }, Lcom/google/android/material/color/MaterialColors;->layer(II)I
    move-result v0
  :L0
    return v0
.end method

.method private calculateCollapsedTextBounds(Landroid/graphics/Rect;)Landroid/graphics/Rect;
  .registers 6
  .line 2924
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L2
  .line 2927
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpBoundsRect:Landroid/graphics/Rect;
  .line 2928
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->isLayoutRtl(Landroid/view/View;)Z
    move-result v1
  .line 2930
    iget v2, p1, Landroid/graphics/Rect;->bottom:I
    iput v2, v0, Landroid/graphics/Rect;->bottom:I
  .line 2931
    iget v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v3, 1
    if-eq v2, v3, :L1
    const/4 v3, 2
    if-eq v2, v3, :L0
  .line 2944
    iget v2, p1, Landroid/graphics/Rect;->left:I
    invoke-direct { p0, v2, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->getLabelLeftBoundAlignedWithPrefixAndSuffix(IZ)I
    move-result v2
    iput v2, v0, Landroid/graphics/Rect;->left:I
  .line 2945
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getPaddingTop()I
    move-result v2
    iput v2, v0, Landroid/graphics/Rect;->top:I
  .line 2946
    iget p1, p1, Landroid/graphics/Rect;->right:I
    invoke-direct { p0, p1, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->getLabelRightBoundAlignedWithPrefixAndSuffix(IZ)I
    move-result p1
    iput p1, v0, Landroid/graphics/Rect;->right:I
    return-object v0
  :L0
  .line 2933
    iget v1, p1, Landroid/graphics/Rect;->left:I
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v2 }, Landroid/widget/EditText;->getPaddingLeft()I
    move-result v2
    add-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->left:I
  .line 2934
    iget v1, p1, Landroid/graphics/Rect;->top:I
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->calculateLabelMarginTop()I
    move-result v2
    sub-int/2addr v1, v2
    iput v1, v0, Landroid/graphics/Rect;->top:I
  .line 2935
    iget p1, p1, Landroid/graphics/Rect;->right:I
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getPaddingRight()I
    move-result v1
    sub-int/2addr p1, v1
    iput p1, v0, Landroid/graphics/Rect;->right:I
    return-object v0
  :L1
  .line 2938
    iget v2, p1, Landroid/graphics/Rect;->left:I
    invoke-direct { p0, v2, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->getLabelLeftBoundAlignedWithPrefixAndSuffix(IZ)I
    move-result v2
    iput v2, v0, Landroid/graphics/Rect;->left:I
  .line 2939
    iget v2, p1, Landroid/graphics/Rect;->top:I
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxCollapsedPaddingTopPx:I
    add-int/2addr v2, v3
    iput v2, v0, Landroid/graphics/Rect;->top:I
  .line 2940
    iget p1, p1, Landroid/graphics/Rect;->right:I
    invoke-direct { p0, p1, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->getLabelRightBoundAlignedWithPrefixAndSuffix(IZ)I
    move-result p1
    iput p1, v0, Landroid/graphics/Rect;->right:I
    return-object v0
  :L2
  .line 2925
    new-instance p1, Ljava/lang/IllegalStateException;
    invoke-direct { p1 }, Ljava/lang/IllegalStateException;-><init>()V
    throw p1
.end method

.method private calculateExpandedLabelBottom(Landroid/graphics/Rect;Landroid/graphics/Rect;F)I
  .registers 5
  .line 3006
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isSingleLineFilledTextField()Z
    move-result v0
    if-eqz v0, :L0
  .line 3010
    iget p1, p2, Landroid/graphics/Rect;->top:I
    int-to-float p1, p1
    add-float/2addr p1, p3
    float-to-int p1, p1
    return p1
  :L0
  .line 3012
    iget p1, p1, Landroid/graphics/Rect;->bottom:I
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p2 }, Landroid/widget/EditText;->getCompoundPaddingBottom()I
    move-result p2
    sub-int/2addr p1, p2
    return p1
.end method

.method private calculateExpandedLabelTop(Landroid/graphics/Rect;F)I
  .registers 5
  .line 2994
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isSingleLineFilledTextField()Z
    move-result v0
    const/high16 v1, 16384
    if-eqz v0, :L0
  .line 2995
    invoke-virtual { p1 }, Landroid/graphics/Rect;->centerY()I
    move-result p1
    int-to-float p1, p1
    div-float/2addr p2, v1
    sub-float/2addr p1, p2
    float-to-int p1, p1
    return p1
  :L0
  .line 2998
    iget p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    if-nez p2, :L1
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isHintTextSingleLine()Z
    move-result p2
    if-nez p2, :L1
  .line 2999
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextSingleLineHeight()F
    move-result p2
    div-float/2addr p2, v1
    float-to-int p2, p2
    goto :L2
  :L1
    const/4 p2, 0
  :L2
  .line 3001
    iget p1, p1, Landroid/graphics/Rect;->top:I
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getCompoundPaddingTop()I
    move-result v0
    add-int/2addr p1, v0
    sub-int/2addr p1, p2
    return p1
.end method

.method private calculateExpandedTextBounds(Landroid/graphics/Rect;)Landroid/graphics/Rect;
  .registers 6
  .line 2973
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L2
  .line 2977
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpBoundsRect:Landroid/graphics/Rect;
  .line 2980
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isHintTextSingleLine()Z
    move-result v1
    if-eqz v1, :L0
  .line 2981
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextSingleLineHeight()F
    move-result v1
    goto :L1
  :L0
  .line 2983
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 2982
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextFullSingleLineHeight()F
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 2983
    invoke-virtual { v2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedLineCount()I
    move-result v2
    int-to-float v2, v2
    mul-float/2addr v1, v2
  :L1
  .line 2985
    iget v2, p1, Landroid/graphics/Rect;->left:I
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v3 }, Landroid/widget/EditText;->getCompoundPaddingLeft()I
    move-result v3
    add-int/2addr v2, v3
    iput v2, v0, Landroid/graphics/Rect;->left:I
  .line 2986
    invoke-direct { p0, p1, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->calculateExpandedLabelTop(Landroid/graphics/Rect;F)I
    move-result v2
    iput v2, v0, Landroid/graphics/Rect;->top:I
  .line 2987
    iget v2, p1, Landroid/graphics/Rect;->right:I
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v3 }, Landroid/widget/EditText;->getCompoundPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
    iput v2, v0, Landroid/graphics/Rect;->right:I
  .line 2988
    invoke-direct { p0, p1, v0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->calculateExpandedLabelBottom(Landroid/graphics/Rect;Landroid/graphics/Rect;F)I
    move-result p1
    iput p1, v0, Landroid/graphics/Rect;->bottom:I
    return-object v0
  :L2
  .line 2974
    new-instance p1, Ljava/lang/IllegalStateException;
    invoke-direct { p1 }, Ljava/lang/IllegalStateException;-><init>()V
    throw p1
.end method

.method private calculateLabelMarginTop()I
  .registers 5
  .line 2900
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 2904
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    if-eqz v0, :L3
    const/4 v2, 2
    if-eq v0, v2, :L1
    return v1
  :L1
  .line 2906
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isHintTextSingleLine()Z
    move-result v0
    const/high16 v2, 16384
    if-eqz v0, :L2
  .line 2907
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextHeight()F
    move-result v0
    div-float/2addr v0, v2
    float-to-int v0, v0
    return v0
  :L2
  .line 2909
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 2912
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextHeight()F
    move-result v0
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 2913
    invoke-virtual { v3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedSingleLineHeight()F
    move-result v3
    div-float/2addr v3, v2
    sub-float/2addr v0, v3
    float-to-int v0, v0
  .line 2909
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
  :L3
  .line 2915
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextHeight()F
    move-result v0
    float-to-int v0, v0
    return v0
.end method

.method private canDrawOutlineStroke()Z
  .registers 3
  .line 3073
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v1, 2
    if-ne v0, v1, :L0
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->canDrawStroke()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private canDrawStroke()Z
  .registers 3
  .line 3077
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthPx:I
    const/4 v1, -1
    if-le v0, v1, :L0
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private closeCutout()V
  .registers 2
  .line 4408
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->cutoutEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 4409
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    check-cast v0, Lcom/google/android/material/textfield/CutoutDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/CutoutDrawable;->removeCutout()V
  :L0
    return-void
.end method

.method private collapseHint(Z)V
  .registers 3
  .line 4357
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->animator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
  .line 4358
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->animator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
    const/high16 v0, 16256
    if-eqz p1, :L1
  .line 4360
    iget-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintAnimationEnabled:Z
    if-eqz p1, :L1
  .line 4361
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->animateToExpansionFraction(F)V
    goto :L2
  :L1
  .line 4363
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpansionFraction(F)V
  :L2
    const/4 p1, 0
  .line 4365
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintExpanded:Z
  .line 4366
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->cutoutEnabled()Z
    move-result v0
    if-eqz v0, :L3
  .line 4367
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->openCutout()V
  :L3
  .line 4369
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updatePlaceholderText()V
  .line 4371
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->onHintStateChanged(Z)V
  .line 4372
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->onHintStateChanged(Z)V
    return-void
.end method

.method private createPlaceholderFadeTransition()Landroidx/transition/Fade;
  .registers 5
  .line 2519
    new-instance v0, Landroidx/transition/Fade;
    invoke-direct { v0 }, Landroidx/transition/Fade;-><init>()V
  .line 2520
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/google/android/material/R$attr;->motionDurationShort2:I
    const/16 v3, 87
    invoke-static { v1, v2, v3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result v1
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroidx/transition/Fade;->setDuration(J)Landroidx/transition/Transition;
  .line 2522
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/google/android/material/R$attr;->motionEasingLinearInterpolator:I
    sget-object v3, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    invoke-static { v1, v2, v3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroidx/transition/Fade;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroidx/transition/Transition;
    return-object v0
.end method

.method private cutoutEnabled()Z
  .registers 2
  .line 4376
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hint:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    instance-of v0, v0, Lcom/google/android/material/textfield/CutoutDrawable;
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private dispatchOnEditTextAttached()V
  .registers 3
  .line 4176
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editTextAttachedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;
  .line 4177
    invoke-interface { v1, p0 }, Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;->onEditTextAttached(Lcom/google/android/material/textfield/TextInputLayout;)V
    goto :L0
  :L1
    return-void
.end method

.method private drawBoxUnderline(Landroid/graphics/Canvas;)V
  .registers 7
  .line 4332
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineDefault:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L0
  .line 4335
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->draw(Landroid/graphics/Canvas;)V
  .line 4337
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->isFocused()Z
    move-result v0
    if-eqz v0, :L0
  .line 4338
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
  .line 4339
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineDefault:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
  .line 4343
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpansionFraction()F
    move-result v2
  .line 4344
    invoke-virtual { v1 }, Landroid/graphics/Rect;->centerX()I
    move-result v3
  .line 4346
    iget v4, v1, Landroid/graphics/Rect;->left:I
  .line 4347
    invoke-static { v3, v4, v2 }, Lcom/google/android/material/animation/AnimationUtils;->lerp(IIF)I
    move-result v4
    iput v4, v0, Landroid/graphics/Rect;->left:I
  .line 4348
    iget v1, v1, Landroid/graphics/Rect;->right:I
  .line 4349
    invoke-static { v3, v1, v2 }, Lcom/google/android/material/animation/AnimationUtils;->lerp(IIF)I
    move-result v1
    iput v1, v0, Landroid/graphics/Rect;->right:I
  .line 4351
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->draw(Landroid/graphics/Canvas;)V
  :L0
    return-void
.end method

.method private drawHint(Landroid/graphics/Canvas;)V
  .registers 3
  .line 4326
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    if-eqz v0, :L0
  .line 4327
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->draw(Landroid/graphics/Canvas;)V
  :L0
    return-void
.end method

.method private expandHint(Z)V
  .registers 3
  .line 4573
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->animator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
  .line 4574
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->animator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
    const/4 v0, 0
    if-eqz p1, :L1
  .line 4576
    iget-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintAnimationEnabled:Z
    if-eqz p1, :L1
  .line 4577
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->animateToExpansionFraction(F)V
    goto :L2
  :L1
  .line 4579
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpansionFraction(F)V
  :L2
  .line 4581
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->cutoutEnabled()Z
    move-result p1
    if-eqz p1, :L3
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    check-cast p1, Lcom/google/android/material/textfield/CutoutDrawable;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/CutoutDrawable;->hasCutout()Z
    move-result p1
    if-eqz p1, :L3
  .line 4582
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->closeCutout()V
  :L3
    const/4 p1, 1
  .line 4584
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintExpanded:Z
  .line 4585
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->hidePlaceholderText()V
  .line 4587
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->onHintStateChanged(Z)V
  .line 4588
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->onHintStateChanged(Z)V
    return-void
.end method

.method private getDropDownMaterialShapeDrawable(Z)Lcom/google/android/material/shape/MaterialShapeDrawable;
  .registers 6
  .line 954
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$dimen;->mtrl_shape_corner_size_small_component:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result v0
    int-to-float v0, v0
    if-eqz p1, :L0
    move p1, v0
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 958
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    instance-of v2, v1, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    if-eqz v2, :L2
  .line 959
    check-cast v1, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    invoke-virtual { v1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getPopupElevation()F
    move-result v1
    goto :L3
  :L2
  .line 960
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/google/android/material/R$dimen;->m3_comp_outlined_autocomplete_menu_container_elevation:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result v1
    int-to-float v1, v1
  :L3
  .line 963
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/google/android/material/R$dimen;->mtrl_exposed_dropdown_menu_popup_vertical_padding:I
  .line 964
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result v2
  .line 966
    invoke-static { }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder()Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v3
  .line 967
    invoke-virtual { v3, p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopLeftCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v3
  .line 968
    invoke-virtual { v3, p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopRightCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
  .line 969
    invoke-virtual { p1, v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomLeftCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
  .line 970
    invoke-virtual { p1, v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomRightCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
  .line 971
    invoke-virtual { p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p1
  .line 974
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    instance-of v3, v0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
    if-eqz v3, :L4
  .line 975
    check-cast v0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
  .line 977
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getDropDownBackgroundTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    goto :L5
  :L4
    const/4 v0, 0
  :L5
  .line 981
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v3
  .line 980
    invoke-static { v3, v1, v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->createWithElevationOverlay(Landroid/content/Context;FLandroid/content/res/ColorStateList;)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
  .line 982
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    const/4 p1, 0
  .line 983
    invoke-virtual { v0, p1, v2, p1, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setPadding(IIII)V
    return-object v0
.end method

.method private getEditTextBoxBackground()Landroid/graphics/drawable/Drawable;
  .registers 5
  .line 867
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    instance-of v1, v0, Landroid/widget/AutoCompleteTextView;
    if-eqz v1, :L3
    invoke-static { v0 }, Lcom/google/android/material/textfield/EditTextUtils;->isEditable(Landroid/widget/EditText;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L3
  :L0
  .line 871
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    sget v1, Landroidx/appcompat/R$attr;->colorControlHighlight:I
  .line 872
    invoke-static { v0, v1 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;I)I
    move-result v0
  .line 874
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v2, 2
    if-ne v1, v2, :L1
  .line 876
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    sget-object v3, Lcom/google/android/material/textfield/TextInputLayout;->EDIT_TEXT_BACKGROUND_RIPPLE_STATE:[[I
  .line 875
    invoke-static { v1, v2, v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->getOutlinedBoxBackgroundWithRipple(Landroid/content/Context;Lcom/google/android/material/shape/MaterialShapeDrawable;I[[I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
  :L1
    const/4 v2, 1
    if-ne v1, v2, :L2
  .line 878
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
    sget-object v3, Lcom/google/android/material/textfield/TextInputLayout;->EDIT_TEXT_BACKGROUND_RIPPLE_STATE:[[I
    invoke-static { v1, v2, v0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->getFilledBoxBackgroundWithRipple(Lcom/google/android/material/shape/MaterialShapeDrawable;II[[I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
  :L2
    const/4 v0, 0
    return-object v0
  :L3
  .line 868
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    return-object v0
.end method

.method private static getFilledBoxBackgroundWithRipple(Lcom/google/android/material/shape/MaterialShapeDrawable;II[[I)Landroid/graphics/drawable/Drawable;
  .registers 5
    const v0, 1036831949
  .line 911
    invoke-static { p2, p1, v0 }, Lcom/google/android/material/color/MaterialColors;->layer(IIF)I
    move-result p2
  .line 912
    filled-new-array { p2, p1 }, [I
    move-result-object p1
  .line 914
    new-instance p2, Landroid/content/res/ColorStateList;
    invoke-direct { p2, p3, p1 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
  .line 915
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;
    invoke-direct { p1, p2, p0, p0 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    return-object p1
.end method

.method private getLabelLeftBoundAlignedWithPrefixAndSuffix(IZ)I
  .registers 4
    if-nez p2, :L1
  .line 2952
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getPrefixText()Ljava/lang/CharSequence;
    move-result-object v0
    if-eqz v0, :L1
  .line 2953
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { p2 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getPrefixTextStartOffset()I
    move-result p2
  :L0
    add-int/2addr p1, p2
    return p1
  :L1
    if-eqz p2, :L2
  .line 2955
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getSuffixText()Ljava/lang/CharSequence;
    move-result-object p2
    if-eqz p2, :L2
  .line 2956
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { p2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getSuffixTextEndOffset()I
    move-result p2
    goto :L0
  :L2
  .line 2958
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p2 }, Landroid/widget/EditText;->getCompoundPaddingLeft()I
    move-result p2
    goto :L0
.end method

.method private getLabelRightBoundAlignedWithPrefixAndSuffix(IZ)I
  .registers 4
    if-nez p2, :L1
  .line 2962
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getSuffixText()Ljava/lang/CharSequence;
    move-result-object v0
    if-eqz v0, :L1
  .line 2963
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { p2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getSuffixTextEndOffset()I
    move-result p2
  :L0
    sub-int/2addr p1, p2
    return p1
  :L1
    if-eqz p2, :L2
  .line 2965
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getPrefixText()Ljava/lang/CharSequence;
    move-result-object p2
    if-eqz p2, :L2
  .line 2966
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { p2 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getPrefixTextStartOffset()I
    move-result p2
    goto :L0
  :L2
  .line 2968
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p2 }, Landroid/widget/EditText;->getCompoundPaddingRight()I
    move-result p2
    goto :L0
.end method

.method private getOrCreateFilledDropDownMenuBackground()Landroid/graphics/drawable/Drawable;
  .registers 4
  .line 942
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->filledDropDownMenuBackground:Landroid/graphics/drawable/StateListDrawable;
    if-nez v0, :L0
  .line 943
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/StateListDrawable;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->filledDropDownMenuBackground:Landroid/graphics/drawable/StateListDrawable;
    const v1, 16842922
  .line 944
    filled-new-array { v1 }, [I
    move-result-object v1
  .line 946
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getOrCreateOutlinedDropDownMenuBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v2
  .line 944
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  .line 947
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->filledDropDownMenuBackground:Landroid/graphics/drawable/StateListDrawable;
    const/4 v1, 0
    new-array v2, v1, [I
    invoke-direct { p0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->getDropDownMaterialShapeDrawable(Z)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v1
    invoke-virtual { v0, v2, v1 }, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V
  :L0
  .line 949
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->filledDropDownMenuBackground:Landroid/graphics/drawable/StateListDrawable;
    return-object v0
.end method

.method private getOrCreateOutlinedDropDownMenuBackground()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 935
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->outlinedDropDownMenuBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-nez v0, :L0
    const/4 v0, 1
  .line 936
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->getDropDownMaterialShapeDrawable(Z)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->outlinedDropDownMenuBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
  :L0
  .line 938
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->outlinedDropDownMenuBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    return-object v0
.end method

.method private static getOutlinedBoxBackgroundWithRipple(Landroid/content/Context;Lcom/google/android/material/shape/MaterialShapeDrawable;I[[I)Landroid/graphics/drawable/Drawable;
  .registers 8
  .line 888
    sget v0, Lcom/google/android/material/R$attr;->colorSurface:I
    const-string v1, "TextInputLayout"
    invoke-static { p0, v0, v1 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/content/Context;ILjava/lang/String;)I
    move-result p0
  .line 889
    new-instance v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 890
    invoke-virtual { p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    const v1, 1036831949
  .line 891
    invoke-static { p2, p0, v1 }, Lcom/google/android/material/color/MaterialColors;->layer(IIF)I
    move-result p2
    const/4 v1, 0
  .line 892
    filled-new-array { p2, v1 }, [I
    move-result-object v2
  .line 893
    new-instance v3, Landroid/content/res/ColorStateList;
    invoke-direct { v3, p3, v2 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    invoke-virtual { v0, v3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
  .line 894
    invoke-virtual { v0, p0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setTint(I)V
  .line 895
    filled-new-array { p2, p0 }, [I
    move-result-object p0
  .line 896
    new-instance p2, Landroid/content/res/ColorStateList;
    invoke-direct { p2, p3, p0 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
  .line 897
    new-instance p0, Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 898
    invoke-virtual { p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p3
    invoke-direct { p0, p3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    const/4 p3, -1
  .line 899
    invoke-virtual { p0, p3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setTint(I)V
  .line 900
    new-instance p3, Landroid/graphics/drawable/RippleDrawable;
    invoke-direct { p3, p2, v0, p0 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    const/4 p0, 2
  .line 901
    new-array p0, p0, [Landroid/graphics/drawable/Drawable;
    aput-object p3, p0, v1
    const/4 p2, 1
    aput-object p1, p0, p2
  .line 902
    new-instance p1, Landroid/graphics/drawable/LayerDrawable;
    invoke-direct { p1, p0 }, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V
    return-object p1
.end method

.method private hidePlaceholderText()V
  .registers 3
  .line 2550
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
    iget-boolean v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderEnabled:Z
    if-eqz v1, :L0
    const/4 v1, 0
  .line 2551
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 2552
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderFadeOut:Landroidx/transition/Fade;
    invoke-static { v0, v1 }, Landroidx/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroidx/transition/Transition;)V
  .line 2553
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
    return-void
.end method

.method private isHintTextSingleLine()Z
  .registers 3
  .line 2021
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getHintMaxLines()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method private isOnError()Z
  .registers 2
  .line 4530
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->shouldShowError()Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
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

.method private isSingleLineFilledTextField()Z
  .registers 3
  .line 3016
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getMinLines()I
    move-result v0
    if-gt v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method static synthetic lambda$new$0(Landroid/text/Editable;)I
  .registers 1
    if-eqz p0, :L0
  .line 257
    invoke-interface { p0 }, Landroid/text/Editable;->length()I
    move-result p0
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private onApplyBoxBackgroundMode()V
  .registers 2
  .line 810
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->assignBoxBackgroundByMode()V
  .line 811
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextBoxBackgroundIfNeeded()V
  .line 812
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
  .line 813
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateBoxCollapsedPaddingTop()V
  .line 814
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->adjustFilledEditTextPaddingForLargeFont()V
  .line 815
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    if-eqz v0, :L0
  .line 816
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateInputLayoutMargins()V
  :L0
  .line 818
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->setDropDownMenuBackgroundIfNeeded()V
    return-void
.end method

.method private openCutout()V
  .registers 7
  .line 4380
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->cutoutEnabled()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 4383
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
  .line 4384
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 4385
    invoke-virtual { v2 }, Landroid/widget/EditText;->getWidth()I
    move-result v2
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v3 }, Landroid/widget/EditText;->getGravity()I
    move-result v3
  .line 4384
    invoke-virtual { v1, v0, v2, v3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextBottomTextBounds(Landroid/graphics/RectF;II)V
  .line 4386
    invoke-virtual { v0 }, Landroid/graphics/RectF;->width()F
    move-result v1
    const/4 v2, 0
    cmpg-float v1, v1, v2
    if-lez v1, :L2
    invoke-virtual { v0 }, Landroid/graphics/RectF;->height()F
    move-result v1
    cmpg-float v1, v1, v2
    if-gtz v1, :L1
    goto :L2
  :L1
  .line 4389
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->applyCutoutPadding(Landroid/graphics/RectF;)V
  .line 4395
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getPaddingLeft()I
    move-result v1
    neg-int v1, v1
    int-to-float v1, v1
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getPaddingTop()I
    move-result v3
    neg-int v3, v3
    int-to-float v3, v3
    invoke-virtual { v0 }, Landroid/graphics/RectF;->height()F
    move-result v4
    const/high16 v5, 16384
    div-float/2addr v4, v5
    sub-float/2addr v3, v4
    iget v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthPx:I
    int-to-float v4, v4
    add-float/2addr v3, v4
  .line 4394
    invoke-virtual { v0, v1, v3 }, Landroid/graphics/RectF;->offset(FF)V
  .line 4396
    iput v2, v0, Landroid/graphics/RectF;->top:F
  .line 4397
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    check-cast v1, Lcom/google/android/material/textfield/CutoutDrawable;
    invoke-virtual { v1, v0 }, Lcom/google/android/material/textfield/CutoutDrawable;->setCutout(Landroid/graphics/RectF;)V
  :L2
    return-void
.end method

.method private recalculateCutout()V
  .registers 2
  .line 4401
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->cutoutEnabled()Z
    move-result v0
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintExpanded:Z
    if-nez v0, :L0
  .line 4402
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->closeCutout()V
  .line 4403
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->openCutout()V
  :L0
    return-void
.end method

.method private static recursiveSetEnabled(Landroid/view/ViewGroup;Z)V
  .registers 6
  .line 2829
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
  .line 2830
    invoke-virtual { p0, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 2831
    invoke-virtual { v2, p1 }, Landroid/view/View;->setEnabled(Z)V
  .line 2832
    instance-of v3, v2, Landroid/view/ViewGroup;
    if-eqz v3, :L1
  .line 2833
    check-cast v2, Landroid/view/ViewGroup;
    invoke-static { v2, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->recursiveSetEnabled(Landroid/view/ViewGroup;Z)V
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return-void
.end method

.method private removePlaceholderTextView()V
  .registers 3
  .line 2565
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
    const/16 v1, 8
  .line 2566
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
    return-void
.end method

.method private setDropDownMenuBackgroundIfNeeded()V
  .registers 4
  .line 919
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    instance-of v1, v0, Landroid/widget/AutoCompleteTextView;
    if-nez v1, :L0
    return-void
  :L0
  .line 922
    check-cast v0, Landroid/widget/AutoCompleteTextView;
  .line 923
    invoke-virtual { v0 }, Landroid/widget/AutoCompleteTextView;->getDropDownBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-nez v1, :L2
  .line 924
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v2, 2
    if-ne v1, v2, :L1
  .line 926
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getOrCreateOutlinedDropDownMenuBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 925
    invoke-virtual { v0, v1 }, Landroid/widget/AutoCompleteTextView;->setDropDownBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L2
  :L1
    const/4 v2, 1
    if-ne v1, v2, :L2
  .line 929
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getOrCreateFilledDropDownMenuBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 928
    invoke-virtual { v0, v1 }, Landroid/widget/AutoCompleteTextView;->setDropDownBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  :L2
    return-void
.end method

.method private setEditText(Landroid/widget/EditText;)V
  .registers 6
  .line 1510
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-nez v0, :L11
  .line 1514
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getEndIconMode()I
    move-result v0
    const/4 v1, 3
    if-eq v0, v1, :L0
    instance-of v0, p1, Lcom/google/android/material/textfield/TextInputEditText;
    if-nez v0, :L0
  .line 1515
    const-string v0, "TextInputLayout"
    const-string v1, "EditText added is not a TextInputEditText. Please switch to using that class instead."
    invoke-static { v0, v1 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 1521
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 1522
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->minEms:I
    const/4 v1, -1
    if-eq v0, v1, :L1
  .line 1523
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setMinEms(I)V
    goto :L2
  :L1
  .line 1525
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->minWidth:I
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setMinWidth(I)V
  :L2
  .line 1527
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->maxEms:I
    if-eq v0, v1, :L3
  .line 1528
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setMaxEms(I)V
    goto :L4
  :L3
  .line 1530
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->maxWidth:I
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setMaxWidth(I)V
  :L4
    const/4 v0, 0
  .line 1532
    iput-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundApplied:Z
  .line 1533
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->onApplyBoxBackgroundMode()V
  .line 1534
    new-instance v1, Lcom/google/android/material/textfield/TextInputLayout$AccessibilityDelegate;
    invoke-direct { v1, p0 }, Lcom/google/android/material/textfield/TextInputLayout$AccessibilityDelegate;-><init>(Lcom/google/android/material/textfield/TextInputLayout;)V
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->setTextInputAccessibilityDelegate(Lcom/google/android/material/textfield/TextInputLayout$AccessibilityDelegate;)V
  .line 1537
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v2 }, Landroid/widget/EditText;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setTypefaces(Landroid/graphics/Typeface;)V
  .line 1538
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v2 }, Landroid/widget/EditText;->getTextSize()F
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextSize(F)V
  .line 1539
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v2 }, Landroid/widget/EditText;->getLetterSpacing()F
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedLetterSpacing(F)V
  .line 1541
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getGravity()I
    move-result v1
  .line 1542
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    and-int/lit8 v3, v1, -113
    or-int/lit8 v3, v3, 48
    invoke-virtual { v2, v3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextGravity(I)V
  .line 1544
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v2, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextGravity(I)V
  .line 1546
    invoke-virtual { p1 }, Landroid/widget/EditText;->getMinimumHeight()I
    move-result v1
    iput v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->originalEditTextMinimumHeight:I
  .line 1549
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    new-instance v2, Lcom/google/android/material/textfield/TextInputLayout$1;
    invoke-direct { v2, p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout$1;-><init>(Lcom/google/android/material/textfield/TextInputLayout;Landroid/widget/EditText;)V
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
  .line 1580
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultHintTextColor:Landroid/content/res/ColorStateList;
    if-nez v1, :L5
  .line 1581
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getHintTextColors()Landroid/content/res/ColorStateList;
    move-result-object v1
    iput-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultHintTextColor:Landroid/content/res/ColorStateList;
  :L5
  .line 1585
    iget-boolean v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    const/4 v2, 1
    if-eqz v1, :L7
  .line 1586
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hint:Ljava/lang/CharSequence;
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L6
  .line 1588
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getHint()Ljava/lang/CharSequence;
    move-result-object v1
    iput-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->originalHint:Ljava/lang/CharSequence;
  .line 1589
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V
  .line 1591
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    const/4 v3, 0
    invoke-virtual { v1, v3 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  :L6
  .line 1593
    iput-boolean v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->isProvidingHint:Z
  :L7
  .line 1596
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 29
    if-lt v1, v3, :L8
  .line 1597
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCursorColor()V
  :L8
  .line 1600
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    if-eqz v1, :L9
  .line 1601
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounter(Landroid/text/Editable;)V
  :L9
  .line 1603
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextBackground()V
  .line 1605
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v1 }, Lcom/google/android/material/textfield/IndicatorViewController;->adjustIndicatorPadding()V
  .line 1607
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->bringToFront()V
  .line 1608
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->bringToFront()V
  .line 1609
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->dispatchOnEditTextAttached()V
  .line 1610
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateSuffixTextViewPadding()V
  .line 1614
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isEnabled()Z
    move-result v1
    if-nez v1, :L10
  .line 1615
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setEnabled(Z)V
  :L10
  .line 1619
    invoke-direct { p0, v0, v2 }, Lcom/google/android/material/textfield/TextInputLayout;->updateLabelState(ZZ)V
    return-void
  :L11
  .line 1511
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "We already have an EditText, can only have one"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private setHintInternal(Ljava/lang/CharSequence;)V
  .registers 3
  .line 1853
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hint:Ljava/lang/CharSequence;
    invoke-static { p1, v0 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
  .line 1854
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hint:Ljava/lang/CharSequence;
  .line 1855
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setText(Ljava/lang/CharSequence;)V
  .line 1857
    iget-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintExpanded:Z
    if-nez p1, :L0
  .line 1858
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->openCutout()V
  :L0
    return-void
.end method

.method private setPlaceholderTextEnabled(Z)V
  .registers 3
  .line 2504
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderEnabled:Z
    if-ne v0, p1, :L0
    return-void
  :L0
    if-eqz p1, :L1
  .line 2510
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->addPlaceholderTextView()V
    goto :L2
  :L1
  .line 2512
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->removePlaceholderTextView()V
    const/4 v0, 0
  .line 2513
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
  :L2
  .line 2515
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderEnabled:Z
    return-void
.end method

.method private shouldUpdateEndDummyDrawable()Z
  .registers 2
  .line 4267
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isErrorIconVisible()Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
  .line 4268
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->hasEndIcon()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isEndIconVisible()Z
    move-result v0
    if-nez v0, :L1
  :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
  .line 4269
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getSuffixText()Ljava/lang/CharSequence;
    move-result-object v0
    if-eqz v0, :L2
  :L1
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
  .line 4270
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getMeasuredWidth()I
    move-result v0
    if-lez v0, :L2
    const/4 v0, 1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    return v0
.end method

.method private shouldUpdateStartDummyDrawable()Z
  .registers 2
  .line 4261
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getStartIconDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L0
  .line 4262
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getPrefixText()Ljava/lang/CharSequence;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getPrefixTextView()Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/TextView;->getVisibility()I
    move-result v0
    if-nez v0, :L1
  :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
  .line 4263
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getMeasuredWidth()I
    move-result v0
    if-lez v0, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method private showPlaceholderText()V
  .registers 3
  .line 2541
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderEnabled:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderText:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
  .line 2542
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderText:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 2543
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderFadeIn:Landroidx/transition/Fade;
    invoke-static { v0, v1 }, Landroidx/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroidx/transition/Transition;)V
  .line 2544
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 2545
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->bringToFront()V
  :L0
    return-void
.end method

.method private updateBoxCollapsedPaddingTop()V
  .registers 3
  .line 988
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 989
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/android/material/resources/MaterialResources;->isFontScaleAtLeast2_0(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L0
  .line 991
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$dimen;->material_font_2_0_box_collapsed_padding_top:I
  .line 992
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxCollapsedPaddingTopPx:I
    goto :L1
  :L0
  .line 993
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/android/material/resources/MaterialResources;->isFontScaleAtLeast1_3(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
  .line 995
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$dimen;->material_font_1_3_box_collapsed_padding_top:I
  .line 996
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxCollapsedPaddingTopPx:I
  :L1
    return-void
.end method

.method private updateBoxUnderlineBounds(Landroid/graphics/Rect;)V
  .registers 7
  .line 4302
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineDefault:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L0
  .line 4303
    iget v0, p1, Landroid/graphics/Rect;->bottom:I
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthDefaultPx:I
    sub-int/2addr v0, v1
  .line 4304
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineDefault:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v2, p1, Landroid/graphics/Rect;->left:I
    iget v3, p1, Landroid/graphics/Rect;->right:I
    iget v4, p1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { v1, v2, v0, v3, v4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setBounds(IIII)V
  :L0
  .line 4306
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L1
  .line 4307
    iget v0, p1, Landroid/graphics/Rect;->bottom:I
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthFocusedPx:I
    sub-int/2addr v0, v1
  .line 4308
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxUnderlineFocused:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v2, p1, Landroid/graphics/Rect;->left:I
    iget v3, p1, Landroid/graphics/Rect;->right:I
    iget p1, p1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { v1, v2, v0, v3, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setBounds(IIII)V
  :L1
    return-void
.end method

.method private updateCollapsingTextDimens(I)V
  .registers 4
  .line 3341
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->updateTextHeights(I)V
  .line 3342
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRect:Landroid/graphics/Rect;
  .line 3343
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-static { p0, v1, v0 }, Lcom/google/android/material/internal/DescendantOffsetUtils;->getDescendantRect(Landroid/view/ViewGroup;Landroid/view/View;Landroid/graphics/Rect;)V
  .line 3344
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->calculateCollapsedTextBounds(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedBounds(Landroid/graphics/Rect;)V
  .line 3345
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateInputLayoutMargins()V
  .line 3346
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->adjustFilledEditTextPaddingForLargeFont()V
  .line 3347
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextHeight(I)V
    return-void
.end method

.method private updateCounter()V
  .registers 2
  .line 2395
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    if-eqz v0, :L2
  .line 2396
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
  :L1
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounter(Landroid/text/Editable;)V
  :L2
    return-void
.end method

.method private static updateCounterContentDescription(Landroid/content/Context;Landroid/widget/TextView;IIZ)V
  .registers 5
    if-eqz p4, :L0
  .line 2438
    sget p4, Lcom/google/android/material/R$string;->character_counter_overflowed_content_description:I
    goto :L1
  :L0
  .line 2439
    sget p4, Lcom/google/android/material/R$string;->character_counter_content_description:I
  :L1
  .line 2440
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
  .line 2441
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    filled-new-array { p2, p3 }, [Ljava/lang/Object;
    move-result-object p2
  .line 2436
    invoke-virtual { p0, p4, p2 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
  .line 2435
    invoke-virtual { p1, p0 }, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method private updateCounterTextAppearanceAndColor()V
  .registers 3
  .line 2860
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    if-eqz v0, :L3
  .line 2862
    iget-boolean v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
    if-eqz v1, :L0
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowTextAppearance:I
    goto :L1
  :L0
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterTextAppearance:I
  :L1
  .line 2861
    invoke-virtual { p0, v0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->setTextAppearanceCompatWithErrorFallback(Landroid/widget/TextView;I)V
  .line 2863
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
    if-nez v0, :L2
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterTextColor:Landroid/content/res/ColorStateList;
    if-eqz v0, :L2
  .line 2864
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L2
  .line 2866
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowTextColor:Landroid/content/res/ColorStateList;
    if-eqz v0, :L3
  .line 2867
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L3
    return-void
.end method

.method private updateCursorColor()V
  .registers 4
  .line 4555
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->cursorColor:Landroid/content/res/ColorStateList;
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 4558
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Landroidx/appcompat/R$attr;->colorControlActivated:I
  .line 4557
    invoke-static { v0, v1 }, Lcom/google/android/material/color/MaterialColors;->getColorStateListOrNull(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object v0
  :L1
  .line 4560
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v1, :L4
    invoke-virtual { v1 }, Landroid/widget/EditText;->getTextCursorDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-nez v1, :L2
    goto :L4
  :L2
  .line 4565
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getTextCursorDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-static { v1 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v1
  .line 4566
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isOnError()Z
    move-result v2
    if-eqz v2, :L3
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->cursorErrorColor:Landroid/content/res/ColorStateList;
    if-eqz v2, :L3
    move-object v0, v2
  :L3
  .line 4569
    invoke-virtual { v1, v0 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L4
    return-void
.end method

.method private updateEditTextBoxBackground()V
  .registers 3
  .line 861
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getEditTextBoxBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 862
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v1, v0 }, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method private updateEditTextHeight(I)V
  .catch Lcom/google/android/material/internal/StaticLayoutBuilderCompat$StaticLayoutBuilderCompatException; { :L1 .. :L6 } :L7
  .registers 7
  .line 3351
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-nez v0, :L0
    return-void
  :L0
  .line 3355
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedTextHeight()F
    move-result v0
  .line 3358
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderText:Ljava/lang/CharSequence;
    const/4 v2, 0
    if-eqz v1, :L8
  .line 3359
    new-instance v1, Landroid/text/TextPaint;
    const/16 v3, 129
    invoke-direct { v1, v3 }, Landroid/text/TextPaint;-><init>(I)V
  .line 3360
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    invoke-virtual { v3 }, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;
    move-result-object v3
    invoke-virtual { v1, v3 }, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V
  .line 3361
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    invoke-virtual { v3 }, Landroid/widget/TextView;->getTextSize()F
    move-result v3
    invoke-virtual { v1, v3 }, Landroid/text/TextPaint;->setTextSize(F)V
  .line 3362
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    invoke-virtual { v3 }, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;
    move-result-object v3
    invoke-virtual { v1, v3 }, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
  .line 3363
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    invoke-virtual { v3 }, Landroid/widget/TextView;->getLetterSpacing()F
    move-result v3
    invoke-virtual { v1, v3 }, Landroid/text/TextPaint;->setLetterSpacing(F)V
  :L1
  .line 3365
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderText:Ljava/lang/CharSequence;
  .line 3366
    invoke-static { v3, v1, p1 }, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->obtain(Ljava/lang/CharSequence;Landroid/text/TextPaint;I)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
    move-result-object p1
  .line 3367
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getLayoutDirection()I
    move-result v1
    const/4 v3, 1
    if-ne v1, v3, :L2
    move v1, v3
    goto :L3
  :L2
    const/4 v1, 0
  :L3
    invoke-virtual { p1, v1 }, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->setIsRtl(Z)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
    move-result-object p1
  .line 3368
    invoke-virtual { p1, v3 }, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->setIncludePad(Z)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
    move-result-object p1
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
  .line 3370
    invoke-virtual { v1 }, Landroid/widget/TextView;->getLineSpacingExtra()F
    move-result v1
    iget-object v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
  .line 3371
    invoke-virtual { v4 }, Landroid/widget/TextView;->getLineSpacingMultiplier()F
    move-result v4
  .line 3369
    invoke-virtual { p1, v1, v4 }, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->setLineSpacing(FF)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
    move-result-object p1
    new-instance v1, Lcom/google/android/material/textfield/TextInputLayout$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/google/android/material/textfield/TextInputLayout$$ExternalSyntheticLambda2;-><init>(Lcom/google/android/material/textfield/TextInputLayout;)V
  .line 3372
    invoke-virtual { p1, v1 }, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->setStaticLayoutBuilderConfigurer(Lcom/google/android/material/internal/StaticLayoutBuilderConfigurer;)Lcom/google/android/material/internal/StaticLayoutBuilderCompat;
    move-result-object p1
  .line 3378
    invoke-virtual { p1 }, Lcom/google/android/material/internal/StaticLayoutBuilderCompat;->build()Landroid/text/StaticLayout;
    move-result-object p1
  .line 3380
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    if-ne v1, v3, :L4
  .line 3381
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextHeight()F
    move-result v1
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxCollapsedPaddingTopPx:I
    int-to-float v3, v3
    add-float/2addr v1, v3
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->extraSpaceBetweenPlaceholderAndHint:I
    int-to-float v3, v3
    add-float/2addr v1, v3
    goto :L5
  :L4
    move v1, v2
  :L5
  .line 3384
    invoke-virtual { p1 }, Landroid/text/StaticLayout;->getHeight()I
    move-result p1
  :L6
    int-to-float p1, p1
    add-float v2, p1, v1
    goto :L8
  :L7
    move-exception p1
  .line 3386
    invoke-virtual { p1 }, Lcom/google/android/material/internal/StaticLayoutBuilderCompat$StaticLayoutBuilderCompatException;->getCause()Ljava/lang/Throwable;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object v1
    const-string v3, "TextInputLayout"
    invoke-static { v3, v1, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L8
  .line 3390
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(FF)F
    move-result p1
  .line 3392
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getMeasuredHeight()I
    move-result v0
    int-to-float v0, v0
    cmpg-float v0, v0, p1
    if-gez v0, :L9
  .line 3393
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    invoke-virtual { v0, p1 }, Landroid/widget/EditText;->setMinimumHeight(I)V
  :L9
    return-void
.end method

.method private updateEditTextHeightBasedOnIcon()Z
  .registers 4
  .line 3398
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 3405
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getMeasuredHeight()I
    move-result v0
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v2 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getMeasuredHeight()I
    move-result v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 3406
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v2 }, Landroid/widget/EditText;->getMeasuredHeight()I
    move-result v2
    if-ge v2, v0, :L1
  .line 3407
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v1, v0 }, Landroid/widget/EditText;->setMinimumHeight(I)V
    const/4 v0, 1
    return v0
  :L1
    return v1
.end method

.method private updateInputLayoutMargins()V
  .registers 4
  .line 1625
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v1, 1
    if-eq v0, v1, :L0
  .line 1626
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
  .line 1627
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->calculateLabelMarginTop()I
    move-result v1
  .line 1629
    iget v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
    if-eq v1, v2, :L0
  .line 1630
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I
  .line 1631
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->requestLayout()V
  :L0
    return-void
.end method

.method private updateLabelState(ZZ)V
  .registers 8
  .line 1650
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isEnabled()Z
    move-result v0
  .line 1651
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    const/4 v2, 1
    const/4 v3, 0
    if-eqz v1, :L0
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
    move v1, v2
    goto :L1
  :L0
    move v1, v3
  :L1
  .line 1652
    iget-object v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v4, :L2
    invoke-virtual { v4 }, Landroid/widget/EditText;->hasFocus()Z
    move-result v4
    if-eqz v4, :L2
    goto :L3
  :L2
    move v2, v3
  :L3
  .line 1655
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultHintTextColor:Landroid/content/res/ColorStateList;
    if-eqz v3, :L4
  .line 1656
    iget-object v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v4, v3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedAndExpandedTextColor(Landroid/content/res/ColorStateList;)V
  :L4
    if-nez v0, :L7
  .line 1662
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultHintTextColor:Landroid/content/res/ColorStateList;
    if-eqz v0, :L5
    const v3, -16842910
  .line 1663
    filled-new-array { v3 }, [I
    move-result-object v3
    iget v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->disabledColor:I
    invoke-virtual { v0, v3, v4 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v0
    goto :L6
  :L5
  .line 1665
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->disabledColor:I
  :L6
  .line 1666
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 1667
    invoke-static { v0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
  .line 1666
    invoke-virtual { v3, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedAndExpandedTextColor(Landroid/content/res/ColorStateList;)V
    goto :L10
  :L7
  .line 1668
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->shouldShowError()Z
    move-result v0
    if-eqz v0, :L8
  .line 1669
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
  .line 1670
    invoke-virtual { v3 }, Lcom/google/android/material/textfield/IndicatorViewController;->getErrorViewTextColors()Landroid/content/res/ColorStateList;
    move-result-object v3
  .line 1669
    invoke-virtual { v0, v3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedAndExpandedTextColor(Landroid/content/res/ColorStateList;)V
    goto :L10
  :L8
  .line 1671
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    if-eqz v0, :L9
  .line 1672
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual { v3, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedAndExpandedTextColor(Landroid/content/res/ColorStateList;)V
    goto :L10
  :L9
    if-eqz v2, :L10
  .line 1673
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedTextColor:Landroid/content/res/ColorStateList;
    if-eqz v0, :L10
  .line 1674
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v3, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextColor(Landroid/content/res/ColorStateList;)V
  :L10
    if-nez v1, :L13
  .line 1677
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->expandedHintEnabled:Z
    if-eqz v0, :L13
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isEnabled()Z
    move-result v0
    if-eqz v0, :L11
    if-eqz v2, :L11
    goto :L13
  :L11
    if-nez p2, :L12
  .line 1684
    iget-boolean p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintExpanded:Z
    if-nez p2, :L15
  :L12
  .line 1685
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->expandHint(Z)V
    goto :L15
  :L13
    if-nez p2, :L14
  .line 1679
    iget-boolean p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintExpanded:Z
    if-eqz p2, :L15
  :L14
  .line 1680
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->collapseHint(Z)V
  :L15
    return-void
.end method

.method private updatePlaceholderMeasurementsBasedOnEditText()V
  .registers 6
  .line 3415
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 3417
    invoke-virtual { v0 }, Landroid/widget/EditText;->getGravity()I
    move-result v0
  .line 3418
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setGravity(I)V
  .line 3420
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 3421
    invoke-virtual { v1 }, Landroid/widget/EditText;->getCompoundPaddingLeft()I
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 3422
    invoke-virtual { v2 }, Landroid/widget/EditText;->getCompoundPaddingTop()I
    move-result v2
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 3423
    invoke-virtual { v3 }, Landroid/widget/EditText;->getCompoundPaddingRight()I
    move-result v3
    iget-object v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 3424
    invoke-virtual { v4 }, Landroid/widget/EditText;->getCompoundPaddingBottom()I
    move-result v4
  .line 3420
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/TextView;->setPadding(IIII)V
  :L0
    return-void
.end method

.method private updatePlaceholderText()V
  .registers 2
  .line 2528
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
  :L1
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updatePlaceholderText(Landroid/text/Editable;)V
    return-void
.end method

.method private updatePlaceholderText(Landroid/text/Editable;)V
  .registers 3
  .line 2532
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->lengthCounter:Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;
    invoke-interface { v0, p1 }, Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;->countLength(Landroid/text/Editable;)I
    move-result p1
    if-nez p1, :L0
  .line 2533
    iget-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintExpanded:Z
    if-nez p1, :L0
  .line 2534
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->showPlaceholderText()V
    goto :L1
  :L0
  .line 2536
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->hidePlaceholderText()V
  :L1
    return-void
.end method

.method private updateStrokeErrorColor(ZZ)V
  .registers 8
  .line 4534
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->strokeErrorColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v0 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v0
  .line 4535
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->strokeErrorColor:Landroid/content/res/ColorStateList;
    const v2, 16843623
    const v3, 16842910
    filled-new-array { v2, v3 }, [I
    move-result-object v2
  .line 4536
    invoke-virtual { v1, v2, v0 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v1
  .line 4539
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->strokeErrorColor:Landroid/content/res/ColorStateList;
    const v4, 16843518
    filled-new-array { v4, v3 }, [I
    move-result-object v3
  .line 4540
    invoke-virtual { v2, v3, v0 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v2
    if-eqz p1, :L0
  .line 4544
    iput v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    goto :L2
  :L0
    if-eqz p2, :L1
  .line 4546
    iput v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    goto :L2
  :L1
  .line 4548
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
  :L2
    return-void
.end method

.method public addOnEditTextAttachedListener(Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;)V
  .registers 3
  .line 3973
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editTextAttachedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
  .line 3974
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 3975
    invoke-interface { p1, p0 }, Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;->onEditTextAttached(Lcom/google/android/material/textfield/TextInputLayout;)V
  :L0
    return-void
.end method

.method public addOnEndIconChangedListener(Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;)V
  .registers 3
  .line 3945
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->addOnEndIconChangedListener(Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;)V
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .registers 5
  .line 746
    instance-of v0, p1, Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 749
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { p2, p3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
  .line 750
    iget v0, p2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
    and-int/lit8 v0, v0, -113
    or-int/lit8 v0, v0, 16
    iput v0, p2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 751
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v0, p1, p2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .line 755
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
    invoke-virtual { p2, p3 }, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 756
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateInputLayoutMargins()V
  .line 758
    check-cast p1, Landroid/widget/EditText;
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setEditText(Landroid/widget/EditText;)V
    goto :L1
  :L0
  .line 761
    invoke-super { p0, p1, p2, p3 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  :L1
    return-void
.end method

.method animateToExpansionFraction(F)V
  .registers 6
  .line 4593
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpansionFraction()F
    move-result v0
    cmpl-float v0, v0, p1
    if-nez v0, :L0
    return-void
  :L0
  .line 4596
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->animator:Landroid/animation/ValueAnimator;
    if-nez v0, :L1
  .line 4597
    new-instance v0, Landroid/animation/ValueAnimator;
    invoke-direct { v0 }, Landroid/animation/ValueAnimator;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->animator:Landroid/animation/ValueAnimator;
  .line 4599
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sget-object v3, Lcom/google/android/material/animation/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    invoke-static { v1, v2, v3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object v1
  .line 4598
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 4602
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->animator:Landroid/animation/ValueAnimator;
  .line 4603
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/google/android/material/R$attr;->motionDurationMedium4:I
    const/16 v3, 167
    invoke-static { v1, v2, v3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result v1
    int-to-long v1, v1
  .line 4602
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 4605
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->animator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/google/android/material/textfield/TextInputLayout$4;
    invoke-direct { v1, p0 }, Lcom/google/android/material/textfield/TextInputLayout$4;-><init>(Lcom/google/android/material/textfield/TextInputLayout;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  :L1
  .line 4613
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->animator:Landroid/animation/ValueAnimator;
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpansionFraction()F
    move-result v1
    const/4 v2, 2
    new-array v2, v2, [F
    const/4 v3, 0
    aput v1, v2, v3
    const/4 v1, 1
    aput p1, v2, v1
    invoke-virtual { v0, v2 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
  .line 4614
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->animator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method public clearOnEditTextAttachedListeners()V
  .registers 2
  .line 3991
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editTextAttachedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->clear()V
    return-void
.end method

.method public clearOnEndIconChangedListeners()V
  .registers 2
  .line 3960
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->clearOnEndIconChangedListeners()V
    return-void
.end method

.method cutoutIsOpen()Z
  .registers 2
  .line 4420
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->cutoutEnabled()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    check-cast v0, Lcom/google/android/material/textfield/CutoutDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/CutoutDrawable;->hasCutout()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public dispatchProvideAutofillStructure(Landroid/view/ViewStructure;I)V
  .catchall { :L1 .. :L2 } :L3
  .registers 7
  .line 1470
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-nez v0, :L0
  .line 1471
    invoke-super { p0, p1, p2 }, Landroid/widget/LinearLayout;->dispatchProvideAutofillStructure(Landroid/view/ViewStructure;I)V
    return-void
  :L0
  .line 1475
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->originalHint:Ljava/lang/CharSequence;
    const/4 v2, 0
    if-eqz v1, :L4
  .line 1478
    iget-boolean v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->isProvidingHint:Z
  .line 1480
    iput-boolean v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->isProvidingHint:Z
  .line 1481
    invoke-virtual { v0 }, Landroid/widget/EditText;->getHint()Ljava/lang/CharSequence;
    move-result-object v0
  .line 1482
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->originalHint:Ljava/lang/CharSequence;
    invoke-virtual { v2, v3 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  :L1
  .line 1484
    invoke-super { p0, p1, p2 }, Landroid/widget/LinearLayout;->dispatchProvideAutofillStructure(Landroid/view/ViewStructure;I)V
  :L2
  .line 1486
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 1487
    iput-boolean v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->isProvidingHint:Z
    goto :L7
  :L3
    move-exception p1
  .line 1486
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p2, v0 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  .line 1487
    iput-boolean v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->isProvidingHint:Z
  .line 1488
    throw p1
  :L4
  .line 1492
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getAutofillId()Landroid/view/autofill/AutofillId;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/view/ViewStructure;->setAutofillId(Landroid/view/autofill/AutofillId;)V
  .line 1493
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/textfield/TextInputLayout;->onProvideAutofillStructure(Landroid/view/ViewStructure;I)V
  .line 1494
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/textfield/TextInputLayout;->onProvideAutofillVirtualStructure(Landroid/view/ViewStructure;I)V
  .line 1496
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getChildCount()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/ViewStructure;->setChildCount(I)V
  :L5
  .line 1497
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getChildCount()I
    move-result v0
    if-ge v2, v0, :L7
  .line 1498
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->inputFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1499
    invoke-virtual { p1, v2 }, Landroid/view/ViewStructure;->newChild(I)Landroid/view/ViewStructure;
    move-result-object v1
  .line 1500
    invoke-virtual { v0, v1, p2 }, Landroid/view/View;->dispatchProvideAutofillStructure(Landroid/view/ViewStructure;I)V
  .line 1501
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-ne v0, v3, :L6
  .line 1502
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getHint()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/view/ViewStructure;->setHint(Ljava/lang/CharSequence;)V
  :L6
    add-int/lit8 v2, v2, 1
    goto :L5
  :L7
    return-void
.end method

.method protected dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/util/SparseArray<",
      "Landroid/os/Parcelable;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 1
  .line 3207
    iput-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->restoringSavedState:Z
  .line 3208
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
    const/4 p1, 0
  .line 3209
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->restoringSavedState:Z
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 2
  .line 4314
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->draw(Landroid/graphics/Canvas;)V
  .line 4315
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->drawHint(Landroid/graphics/Canvas;)V
  .line 4316
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->drawBoxUnderline(Landroid/graphics/Canvas;)V
    return-void
.end method

.method protected drawableStateChanged()V
  .registers 5
  .line 4425
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->inDrawableStateChanged:Z
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 1
  .line 4432
    iput-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->inDrawableStateChanged:Z
  .line 4434
    invoke-super { p0 }, Landroid/widget/LinearLayout;->drawableStateChanged()V
  .line 4436
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getDrawableState()[I
    move-result-object v1
  .line 4439
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    const/4 v3, 0
    if-eqz v2, :L1
  .line 4440
    invoke-virtual { v2, v1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setState([I)Z
    move-result v1
    goto :L2
  :L1
    move v1, v3
  :L2
  .line 4444
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v2, :L5
  .line 4445
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isLaidOut()Z
    move-result v2
    if-eqz v2, :L3
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isEnabled()Z
    move-result v2
    if-eqz v2, :L3
    goto :L4
  :L3
    move v0, v3
  :L4
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateLabelState(Z)V
  :L5
  .line 4447
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextBackground()V
  .line 4448
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
    if-eqz v1, :L6
  .line 4451
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->invalidate()V
  :L6
  .line 4454
    iput-boolean v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->inDrawableStateChanged:Z
    return-void
.end method

.method public getBaseline()I
  .registers 3
  .line 1638
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 1639
    invoke-virtual { v0 }, Landroid/widget/EditText;->getBaseline()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getPaddingTop()I
    move-result v1
    add-int/2addr v0, v1
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->calculateLabelMarginTop()I
    move-result v1
    add-int/2addr v0, v1
    return v0
  :L0
  .line 1641
    invoke-super { p0 }, Landroid/widget/LinearLayout;->getBaseline()I
    move-result v0
    return v0
.end method

.method getBoxBackground()Lcom/google/android/material/shape/MaterialShapeDrawable;
  .registers 3
  .line 767
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v1, 2
    if-ne v0, v1, :L0
    goto :L1
  :L0
  .line 770
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0 }, Ljava/lang/IllegalStateException;-><init>()V
    throw v0
  :L1
  .line 768
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    return-object v0
.end method

.method public getBoxBackgroundColor()I
  .registers 2
  .line 1268
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
    return v0
.end method

.method public getBoxBackgroundMode()I
  .registers 2
  .line 806
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    return v0
.end method

.method public getBoxCollapsedPaddingTop()I
  .registers 2
  .line 1053
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxCollapsedPaddingTopPx:I
    return v0
.end method

.method public getBoxCornerRadiusBottomEnd()F
  .registers 3
  .line 1405
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->isLayoutRtl(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1406
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v0, v1 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v0
    goto :L1
  :L0
  .line 1407
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomRightCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v0, v1 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v0
  :L1
    return v0
.end method

.method public getBoxCornerRadiusBottomStart()F
  .registers 3
  .line 1417
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->isLayoutRtl(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1418
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomRightCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v0, v1 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v0
    goto :L1
  :L0
  .line 1419
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v0, v1 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v0
  :L1
    return v0
.end method

.method public getBoxCornerRadiusTopEnd()F
  .registers 3
  .line 1393
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->isLayoutRtl(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1394
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v0, v1 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v0
    goto :L1
  :L0
  .line 1395
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopRightCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v0, v1 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v0
  :L1
    return v0
.end method

.method public getBoxCornerRadiusTopStart()F
  .registers 3
  .line 1381
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->isLayoutRtl(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L0
  .line 1382
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopRightCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v0, v1 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v0
    goto :L1
  :L0
  .line 1383
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v0, v1 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v0
  :L1
    return v0
.end method

.method public getBoxStrokeColor()I
  .registers 2
  .line 1151
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedStrokeColor:I
    return v0
.end method

.method public getBoxStrokeErrorColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1201
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->strokeErrorColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getBoxStrokeWidth()I
  .registers 2
  .line 1089
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthDefaultPx:I
    return v0
.end method

.method public getBoxStrokeWidthFocused()I
  .registers 2
  .line 1126
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthFocusedPx:I
    return v0
.end method

.method public getCounterMaxLength()I
  .registers 2
  .line 2844
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterMaxLength:I
    return v0
.end method

.method getCounterOverflowDescription()Ljava/lang/CharSequence;
  .registers 2
  .line 2853
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterEnabled:Z
    if-eqz v0, :L0
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 2854
    invoke-virtual { v0 }, Landroid/widget/TextView;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method public getCounterOverflowTextColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 2362
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowTextColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getCounterTextColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 2319
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterTextColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getCursorColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 2650
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->cursorColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getCursorErrorColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 2688
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->cursorErrorColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getDefaultHintTextColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1999
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultHintTextColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getEditText()Landroid/widget/EditText;
  .registers 2
  .line 1693
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    return-object v0
.end method

.method public getEndIconContentDescription()Ljava/lang/CharSequence;
  .registers 2
  .line 3905
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getEndIconDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 3799
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getEndIconMinSize()I
  .registers 2
  .line 3821
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconMinSize()I
    move-result v0
    return v0
.end method

.method public getEndIconMode()I
  .registers 2
  .line 3648
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconMode()I
    move-result v0
    return v0
.end method

.method public getEndIconScaleType()Landroid/widget/ImageView$ScaleType;
  .registers 2
  .line 3867
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconScaleType()Landroid/widget/ImageView$ScaleType;
    move-result-object v0
    return-object v0
.end method

.method getEndIconView()Lcom/google/android/material/internal/CheckableImageButton;
  .registers 2
  .line 4172
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconView()Lcom/google/android/material/internal/CheckableImageButton;
    move-result-object v0
    return-object v0
.end method

.method public getError()Ljava/lang/CharSequence;
  .registers 2
  .line 3220
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->isErrorEnabled()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->getErrorText()Ljava/lang/CharSequence;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getErrorAccessibilityLiveRegion()I
  .registers 2
  .line 2172
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->getErrorAccessibilityLiveRegion()I
    move-result v0
    return v0
.end method

.method public getErrorContentDescription()Ljava/lang/CharSequence;
  .registers 2
  .line 2153
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->getErrorContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getErrorCurrentTextColors()I
  .registers 2
  .line 2052
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->getErrorViewCurrentTextColor()I
    move-result v0
    return v0
.end method

.method public getErrorIconDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 2230
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getErrorIconDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getHelperText()Ljava/lang/CharSequence;
  .registers 2
  .line 3232
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->isHelperTextEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 3233
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->getHelperText()Ljava/lang/CharSequence;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getHelperTextCurrentTextColor()I
  .registers 2
  .line 2129
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->getHelperTextViewCurrentTextColor()I
    move-result v0
    return v0
.end method

.method public getHint()Ljava/lang/CharSequence;
  .registers 2
  .line 1871
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hint:Ljava/lang/CharSequence;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method final getHintCollapsedTextHeight()F
  .registers 2
  .line 4633
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextHeight()F
    move-result v0
    return v0
.end method

.method final getHintCurrentCollapsedTextColor()I
  .registers 2
  .line 4628
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCurrentCollapsedTextColor()I
    move-result v0
    return v0
.end method

.method public getHintMaxLines()I
  .registers 2
  .line 2017
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getExpandedMaxLines()I
    move-result v0
    return v0
.end method

.method public getHintTextColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1980
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedTextColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getLengthCounter()Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;
  .registers 2
  .line 1464
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->lengthCounter:Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;
    return-object v0
.end method

.method public getMaxEms()I
  .registers 2
  .line 1743
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->maxEms:I
    return v0
.end method

.method public getMaxWidth()I
  .registers 2
  .line 1825
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->maxWidth:I
    return v0
.end method

.method public getMinEms()I
  .registers 2
  .line 1718
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->minEms:I
    return v0
.end method

.method public getMinWidth()I
  .registers 2
  .line 1784
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->minWidth:I
    return v0
.end method

.method public getPasswordVisibilityToggleContentDescription()Ljava/lang/CharSequence;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 4080
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getPasswordVisibilityToggleContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getPasswordVisibilityToggleDrawable()Landroid/graphics/drawable/Drawable;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 4066
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getPasswordVisibilityToggleDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getPlaceholderText()Ljava/lang/CharSequence;
  .registers 2
  .line 2499
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderEnabled:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderText:Ljava/lang/CharSequence;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getPlaceholderTextAppearance()I
  .registers 2
  .line 2614
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextAppearance:I
    return v0
.end method

.method public getPlaceholderTextColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 2591
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getPrefixText()Ljava/lang/CharSequence;
  .registers 2
  .line 2711
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getPrefixText()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getPrefixTextColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 2743
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getPrefixTextColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getPrefixTextView()Landroid/widget/TextView;
  .registers 2
  .line 2724
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getPrefixTextView()Landroid/widget/TextView;
    move-result-object v0
    return-object v0
.end method

.method public getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 2
  .line 1291
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-object v0
.end method

.method public getStartIconContentDescription()Ljava/lang/CharSequence;
  .registers 2
  .line 3596
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getStartIconContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getStartIconDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 3463
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getStartIconDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method public getStartIconMinSize()I
  .registers 2
  .line 3485
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getStartIconMinSize()I
    move-result v0
    return v0
.end method

.method public getStartIconScaleType()Landroid/widget/ImageView$ScaleType;
  .registers 2
  .line 3844
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getStartIconScaleType()Landroid/widget/ImageView$ScaleType;
    move-result-object v0
    return-object v0
.end method

.method public getSuffixText()Ljava/lang/CharSequence;
  .registers 2
  .line 2775
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getSuffixText()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getSuffixTextColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 2807
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getSuffixTextColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method public getSuffixTextView()Landroid/widget/TextView;
  .registers 2
  .line 2788
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getSuffixTextView()Landroid/widget/TextView;
    move-result-object v0
    return-object v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
  .registers 2
  .line 1446
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->typeface:Landroid/graphics/Typeface;
    return-object v0
.end method

.method public isCounterEnabled()Z
  .registers 2
  .line 2372
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterEnabled:Z
    return v0
.end method

.method public isEndIconCheckable()Z
  .registers 2
  .line 3760
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isEndIconCheckable()Z
    move-result v0
    return v0
.end method

.method public isEndIconVisible()Z
  .registers 2
  .line 3720
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isEndIconVisible()Z
    move-result v0
    return v0
.end method

.method public isErrorEnabled()Z
  .registers 2
  .line 2076
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->isErrorEnabled()Z
    move-result v0
    return v0
.end method

.method public isExpandedHintEnabled()Z
  .registers 2
  .line 3265
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->expandedHintEnabled:Z
    return v0
.end method

.method final isHelperTextDisplayed()Z
  .registers 2
  .line 4623
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->helperTextIsDisplayed()Z
    move-result v0
    return v0
.end method

.method public isHelperTextEnabled()Z
  .registers 2
  .line 2123
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->isHelperTextEnabled()Z
    move-result v0
    return v0
.end method

.method public isHintAnimationEnabled()Z
  .registers 2
  .line 3244
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintAnimationEnabled:Z
    return v0
.end method

.method public isHintEnabled()Z
  .registers 2
  .line 1924
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    return v0
.end method

.method final isHintExpanded()Z
  .registers 2
  .line 4618
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintExpanded:Z
    return v0
.end method

.method public isPasswordVisibilityToggleEnabled()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 4091
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isPasswordVisibilityToggleEnabled()Z
    move-result v0
    return v0
.end method

.method public isProvidingHint()Z
  .registers 2
  .line 1936
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->isProvidingHint:Z
    return v0
.end method

.method public isStartIconCheckable()Z
  .registers 2
  .line 3558
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->isStartIconCheckable()Z
    move-result v0
    return v0
.end method

.method public isStartIconVisible()Z
  .registers 2
  .line 3527
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->isStartIconVisible()Z
    move-result v0
    return v0
.end method

.method synthetic lambda$onGlobalLayout$1$com\u002dgoogle\u002dandroid\u002dmaterial\u002dtextfield\u002dTextInputLayout()V
  .registers 2
  .line 739
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->requestLayout()V
    return-void
.end method

.method synthetic lambda$updateEditTextHeight$2$com\u002dgoogle\u002dandroid\u002dmaterial\u002dtextfield\u002dTextInputLayout(Landroid/text/StaticLayout$Builder;)V
  .registers 3
  .line 3375
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getBreakStrategy()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/text/StaticLayout$Builder;->setBreakStrategy(I)Landroid/text/StaticLayout$Builder;
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .registers 3
  .line 4321
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 4322
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->maybeUpdateFontWeightAdjustment(Landroid/content/res/Configuration;)V
    return-void
.end method

.method public onGlobalLayout()V
  .registers 3
  .line 734
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    const/4 v0, 0
  .line 735
    iput-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->globalLayoutListenerAdded:Z
  .line 736
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextHeightBasedOnIcon()Z
    move-result v0
  .line 737
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateDummyDrawables()Z
    move-result v1
    if-nez v0, :L0
    if-eqz v1, :L1
  :L0
  .line 739
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    new-instance v1, Lcom/google/android/material/textfield/TextInputLayout$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/google/android/material/textfield/TextInputLayout$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/textfield/TextInputLayout;)V
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z
  :L1
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .line 4275
    invoke-super/range { p0 .. p5 }, Landroid/widget/LinearLayout;->onLayout(ZIIII)V
  .line 4277
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz p1, :L0
  .line 4278
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRect:Landroid/graphics/Rect;
  .line 4279
    invoke-static { p0, p1, p2 }, Lcom/google/android/material/internal/DescendantOffsetUtils;->getDescendantRect(Landroid/view/ViewGroup;Landroid/view/View;Landroid/graphics/Rect;)V
  .line 4280
    invoke-direct { p0, p2 }, Lcom/google/android/material/textfield/TextInputLayout;->updateBoxUnderlineBounds(Landroid/graphics/Rect;)V
  .line 4282
    iget-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    if-eqz p1, :L0
  .line 4283
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    iget-object p3, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p3 }, Landroid/widget/EditText;->getTextSize()F
    move-result p3
    invoke-virtual { p1, p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextSize(F)V
  .line 4284
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p1 }, Landroid/widget/EditText;->getGravity()I
    move-result p1
  .line 4285
    iget-object p3, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    and-int/lit8 p4, p1, -113
    or-int/lit8 p4, p4, 48
    invoke-virtual { p3, p4 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextGravity(I)V
  .line 4287
    iget-object p3, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p3, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedTextGravity(I)V
  .line 4288
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-direct { p0, p2 }, Lcom/google/android/material/textfield/TextInputLayout;->calculateCollapsedTextBounds(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    move-result-object p3
    invoke-virtual { p1, p3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedBounds(Landroid/graphics/Rect;)V
  .line 4289
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-direct { p0, p2 }, Lcom/google/android/material/textfield/TextInputLayout;->calculateExpandedTextBounds(Landroid/graphics/Rect;)Landroid/graphics/Rect;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedBounds(Landroid/graphics/Rect;)V
  .line 4290
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->recalculate()V
  .line 4294
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->cutoutEnabled()Z
    move-result p1
    if-eqz p1, :L0
    iget-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintExpanded:Z
    if-nez p1, :L0
  .line 4295
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->openCutout()V
  :L0
    return-void
.end method

.method protected onMeasure(II)V
  .registers 3
  .line 3323
    invoke-super { p0, p1, p2 }, Landroid/widget/LinearLayout;->onMeasure(II)V
  .line 3325
    iget-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->globalLayoutListenerAdded:Z
    if-nez p1, :L0
  .line 3326
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object p1
    invoke-virtual { p1, p0 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    const/4 p1, 1
  .line 3327
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->globalLayoutListenerAdded:Z
  :L0
  .line 3329
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updatePlaceholderMeasurementsBasedOnEditText()V
  .line 3330
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateSuffixTextViewPadding()V
  .line 3332
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isHintTextSingleLine()Z
    move-result p1
    if-nez p1, :L1
  .line 3333
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 3334
    invoke-virtual { p1 }, Landroid/widget/EditText;->getMeasuredWidth()I
    move-result p1
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 3335
    invoke-virtual { p2 }, Landroid/widget/EditText;->getCompoundPaddingLeft()I
    move-result p2
    sub-int/2addr p1, p2
    iget-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 3336
    invoke-virtual { p2 }, Landroid/widget/EditText;->getCompoundPaddingRight()I
    move-result p2
    sub-int/2addr p1, p2
  .line 3333
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCollapsingTextDimens(I)V
  :L1
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 3
  .line 3185
    instance-of v0, p1, Lcom/google/android/material/textfield/TextInputLayout$SavedState;
    if-nez v0, :L0
  .line 3186
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V
    return-void
  :L0
  .line 3189
    check-cast p1, Lcom/google/android/material/textfield/TextInputLayout$SavedState;
  .line 3190
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/TextInputLayout$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/widget/LinearLayout;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  .line 3191
    iget-object v0, p1, Lcom/google/android/material/textfield/TextInputLayout$SavedState;->error:Ljava/lang/CharSequence;
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setError(Ljava/lang/CharSequence;)V
  .line 3192
    iget-boolean p1, p1, Lcom/google/android/material/textfield/TextInputLayout$SavedState;->isEndIconChecked:Z
    if-eqz p1, :L1
  .line 3194
    new-instance p1, Lcom/google/android/material/textfield/TextInputLayout$3;
    invoke-direct { p1, p0 }, Lcom/google/android/material/textfield/TextInputLayout$3;-><init>(Lcom/google/android/material/textfield/TextInputLayout;)V
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->post(Ljava/lang/Runnable;)Z
  :L1
  .line 3202
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->requestLayout()V
    return-void
.end method

.method public onRtlPropertiesChanged(I)V
  .registers 11
  .line 3284
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onRtlPropertiesChanged(I)V
    const/4 v0, 1
    if-ne p1, v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 3286
    iget-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->areCornerRadiiRtl:Z
    if-eq v0, p1, :L2
  .line 3288
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 3289
    invoke-virtual { p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object p1
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { p1, v1 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result p1
  .line 3290
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 3291
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopRightCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v1, v2 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v1
  .line 3292
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 3293
    invoke-virtual { v2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v2
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v2, v3 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v2
  .line 3294
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 3295
    invoke-virtual { v3 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomRightCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v3
    iget-object v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->tmpRectF:Landroid/graphics/RectF;
    invoke-interface { v3, v4 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v3
  .line 3296
    iget-object v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 3297
    invoke-virtual { v4 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopLeftCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object v4
  .line 3298
    iget-object v5, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 3299
    invoke-virtual { v5 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopRightCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object v5
  .line 3300
    iget-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 3301
    invoke-virtual { v6 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomLeftCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object v6
  .line 3302
    iget-object v7, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 3303
    invoke-virtual { v7 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomRightCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object v7
  .line 3306
    invoke-static { }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder()Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v8
  .line 3307
    invoke-virtual { v8, v5 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopLeftCorner(Lcom/google/android/material/shape/CornerTreatment;)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v5
  .line 3308
    invoke-virtual { v5, v4 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopRightCorner(Lcom/google/android/material/shape/CornerTreatment;)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v4
  .line 3309
    invoke-virtual { v4, v7 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomLeftCorner(Lcom/google/android/material/shape/CornerTreatment;)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v4
  .line 3310
    invoke-virtual { v4, v6 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomRightCorner(Lcom/google/android/material/shape/CornerTreatment;)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v4
  .line 3311
    invoke-virtual { v4, v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopLeftCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v1
  .line 3312
    invoke-virtual { v1, p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopRightCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
  .line 3313
    invoke-virtual { p1, v3 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomLeftCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
  .line 3314
    invoke-virtual { p1, v2 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomRightCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
  .line 3315
    invoke-virtual { p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p1
  .line 3316
    iput-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->areCornerRadiiRtl:Z
  .line 3317
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  :L2
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
  .registers 3
  .line 3174
    invoke-super { p0 }, Landroid/widget/LinearLayout;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v0
  .line 3175
    new-instance v1, Lcom/google/android/material/textfield/TextInputLayout$SavedState;
    invoke-direct { v1, v0 }, Lcom/google/android/material/textfield/TextInputLayout$SavedState;-><init>(Landroid/os/Parcelable;)V
  .line 3176
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->shouldShowError()Z
    move-result v0
    if-eqz v0, :L0
  .line 3177
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getError()Ljava/lang/CharSequence;
    move-result-object v0
    iput-object v0, v1, Lcom/google/android/material/textfield/TextInputLayout$SavedState;->error:Ljava/lang/CharSequence;
  :L0
  .line 3179
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isEndIconChecked()Z
    move-result v0
    iput-boolean v0, v1, Lcom/google/android/material/textfield/TextInputLayout$SavedState;->isEndIconChecked:Z
    return-object v1
.end method

.method public passwordVisibilityToggleRequested(Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 4153
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->togglePasswordVisibilityToggle(Z)V
    return-void
.end method

.method public refreshEndIconDrawableState()V
  .registers 2
  .line 3737
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->refreshEndIconDrawableState()V
    return-void
.end method

.method public refreshErrorIconDrawableState()V
  .registers 2
  .line 3702
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->refreshErrorIconDrawableState()V
    return-void
.end method

.method public refreshStartIconDrawableState()V
  .registers 2
  .line 3535
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->refreshStartIconDrawableState()V
    return-void
.end method

.method public removeOnEditTextAttachedListener(Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;)V
  .registers 3
  .line 3986
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editTextAttachedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public removeOnEndIconChangedListener(Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;)V
  .registers 3
  .line 3955
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->removeOnEndIconChangedListener(Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;)V
    return-void
.end method

.method public setBoxBackgroundColor(I)V
  .registers 3
  .line 1229
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
    if-eq v0, p1, :L0
  .line 1230
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
  .line 1231
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultFilledBackgroundColor:I
  .line 1232
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedFilledBackgroundColor:I
  .line 1233
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hoveredFilledBackgroundColor:I
  .line 1234
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->applyBoxAttributes()V
  :L0
    return-void
.end method

.method public setBoxBackgroundColorResource(I)V
  .registers 3
  .line 1214
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setBoxBackgroundColor(I)V
    return-void
.end method

.method public setBoxBackgroundColorStateList(Landroid/content/res/ColorStateList;)V
  .registers 5
  .line 1248
    invoke-virtual { p1 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultFilledBackgroundColor:I
  .line 1249
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
    const v0, -16842910
  .line 1250
    filled-new-array { v0 }, [I
    move-result-object v0
    const/4 v1, -1
  .line 1251
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->disabledFilledBackgroundColor:I
    const v0, 16842908
    const v2, 16842910
  .line 1252
    filled-new-array { v0, v2 }, [I
    move-result-object v0
  .line 1253
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedFilledBackgroundColor:I
    const v0, 16843623
  .line 1255
    filled-new-array { v0, v2 }, [I
    move-result-object v0
  .line 1256
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hoveredFilledBackgroundColor:I
  .line 1258
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->applyBoxAttributes()V
    return-void
.end method

.method public setBoxBackgroundMode(I)V
  .registers 3
  .line 789
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 792
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
  .line 793
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz p1, :L1
  .line 794
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->onApplyBoxBackgroundMode()V
  :L1
    return-void
.end method

.method public setBoxCollapsedPaddingTop(I)V
  .registers 2
  .line 1043
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxCollapsedPaddingTopPx:I
    return-void
.end method

.method public setBoxCornerFamily(I)V
  .registers 4
  .line 1301
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 1302
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->toBuilder()Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 1303
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v1
    invoke-virtual { v0, p1, v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopLeftCorner(ILcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 1304
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopRightCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v1
    invoke-virtual { v0, p1, v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopRightCorner(ILcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 1305
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v1
    invoke-virtual { v0, p1, v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomLeftCorner(ILcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 1306
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomRightCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v1
    invoke-virtual { v0, p1, v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomRightCorner(ILcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
  .line 1307
    invoke-virtual { p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 1308
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->applyBoxAttributes()V
    return-void
.end method

.method public setBoxCornerRadii(FFFF)V
  .registers 7
  .line 1349
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->isLayoutRtl(Landroid/view/View;)Z
    move-result v0
    iput-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->areCornerRadiiRtl:Z
    if-eqz v0, :L0
    move v1, p2
    goto :L1
  :L0
    move v1, p1
  :L1
    if-eqz v0, :L2
    goto :L3
  :L2
    move p1, p2
  :L3
    if-eqz v0, :L4
    move p2, p4
    goto :L5
  :L4
    move p2, p3
  :L5
    if-eqz v0, :L6
    goto :L7
  :L6
    move p3, p4
  :L7
  .line 1358
    iget-object p4, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz p4, :L8
  .line 1359
    invoke-virtual { p4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getTopLeftCornerResolvedSize()F
    move-result p4
    cmpl-float p4, p4, v1
    if-nez p4, :L8
    iget-object p4, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 1360
    invoke-virtual { p4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getTopRightCornerResolvedSize()F
    move-result p4
    cmpl-float p4, p4, p1
    if-nez p4, :L8
    iget-object p4, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 1361
    invoke-virtual { p4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getBottomLeftCornerResolvedSize()F
    move-result p4
    cmpl-float p4, p4, p2
    if-nez p4, :L8
    iget-object p4, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 1362
    invoke-virtual { p4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getBottomRightCornerResolvedSize()F
    move-result p4
    cmpl-float p4, p4, p3
    if-eqz p4, :L9
  :L8
  .line 1363
    iget-object p4, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 1364
    invoke-virtual { p4 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->toBuilder()Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p4
  .line 1365
    invoke-virtual { p4, v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopLeftCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p4
  .line 1366
    invoke-virtual { p4, p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setTopRightCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
  .line 1367
    invoke-virtual { p1, p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomLeftCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
  .line 1368
    invoke-virtual { p1, p3 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setBottomRightCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p1
  .line 1369
    invoke-virtual { p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 1370
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->applyBoxAttributes()V
  :L9
    return-void
.end method

.method public setBoxCornerRadiiResources(IIII)V
  .registers 6
  .line 1326
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result p1
  .line 1327
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result p2
  .line 1328
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p4 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result p4
  .line 1329
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p3 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result p3
  .line 1325
    invoke-virtual { p0, p1, p2, p4, p3 }, Lcom/google/android/material/textfield/TextInputLayout;->setBoxCornerRadii(FFFF)V
    return-void
.end method

.method public setBoxStrokeColor(I)V
  .registers 3
  .line 1138
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedStrokeColor:I
    if-eq v0, p1, :L0
  .line 1139
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedStrokeColor:I
  .line 1140
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
  :L0
    return-void
.end method

.method public setBoxStrokeColorStateList(Landroid/content/res/ColorStateList;)V
  .registers 5
  .line 1160
    invoke-virtual { p1 }, Landroid/content/res/ColorStateList;->isStateful()Z
    move-result v0
    if-eqz v0, :L0
  .line 1161
    invoke-virtual { p1 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultStrokeColor:I
    const v0, -16842910
  .line 1162
    filled-new-array { v0 }, [I
    move-result-object v0
    const/4 v1, -1
  .line 1163
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->disabledColor:I
    const v0, 16843623
    const v2, 16842910
  .line 1164
    filled-new-array { v0, v2 }, [I
    move-result-object v0
  .line 1165
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hoveredStrokeColor:I
    const v0, 16842908
  .line 1167
    filled-new-array { v0, v2 }, [I
    move-result-object v0
  .line 1168
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedStrokeColor:I
    goto :L1
  :L0
  .line 1170
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedStrokeColor:I
    invoke-virtual { p1 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v1
    if-eq v0, v1, :L1
  .line 1173
    invoke-virtual { p1 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedStrokeColor:I
  :L1
  .line 1175
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
    return-void
.end method

.method public setBoxStrokeErrorColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1187
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->strokeErrorColor:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 1188
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->strokeErrorColor:Landroid/content/res/ColorStateList;
  .line 1189
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
  :L0
    return-void
.end method

.method public setBoxStrokeWidth(I)V
  .registers 2
  .line 1078
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthDefaultPx:I
  .line 1079
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
    return-void
.end method

.method public setBoxStrokeWidthFocused(I)V
  .registers 2
  .line 1115
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthFocusedPx:I
  .line 1116
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
    return-void
.end method

.method public setBoxStrokeWidthFocusedResource(I)V
  .registers 3
  .line 1103
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setBoxStrokeWidthFocused(I)V
    return-void
.end method

.method public setBoxStrokeWidthResource(I)V
  .registers 3
  .line 1066
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setBoxStrokeWidth(I)V
    return-void
.end method

.method public setCounterEnabled(Z)V
  .registers 5
  .line 2260
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterEnabled:Z
    if-eq v0, p1, :L3
    const/4 v0, 2
    if-eqz p1, :L1
  .line 2262
    new-instance v1, Landroidx/appcompat/widget/AppCompatTextView;
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V
    iput-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
  .line 2263
    sget v2, Lcom/google/android/material/R$id;->textinput_counter:I
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 2264
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->typeface:Landroid/graphics/Typeface;
    if-eqz v1, :L0
  .line 2265
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L0
  .line 2267
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    const/4 v2, 1
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setMaxLines(I)V
  .line 2268
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->addIndicator(Landroid/widget/TextView;I)V
  .line 2269
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 2270
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/google/android/material/R$dimen;->mtrl_textinput_counter_margin_start:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I
    move-result v1
  .line 2269
    invoke-virtual { v0, v1 }, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V
  .line 2271
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounterTextAppearanceAndColor()V
  .line 2272
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounter()V
    goto :L2
  :L1
  .line 2274
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    invoke-virtual { v1, v2, v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->removeIndicator(Landroid/widget/TextView;I)V
    const/4 v0, 0
  .line 2275
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
  :L2
  .line 2277
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterEnabled:Z
  :L3
    return-void
.end method

.method public setCounterMaxLength(I)V
  .registers 3
  .line 2382
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterMaxLength:I
    if-eq v0, p1, :L2
    if-lez p1, :L0
  .line 2384
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterMaxLength:I
    goto :L1
  :L0
    const/4 p1, -1
  .line 2386
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterMaxLength:I
  :L1
  .line 2388
    iget-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterEnabled:Z
    if-eqz p1, :L2
  .line 2389
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounter()V
  :L2
    return-void
.end method

.method public setCounterOverflowTextAppearance(I)V
  .registers 3
  .line 2330
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowTextAppearance:I
    if-eq v0, p1, :L0
  .line 2331
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowTextAppearance:I
  .line 2332
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounterTextAppearanceAndColor()V
  :L0
    return-void
.end method

.method public setCounterOverflowTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2346
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowTextColor:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 2347
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowTextColor:Landroid/content/res/ColorStateList;
  .line 2348
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounterTextAppearanceAndColor()V
  :L0
    return-void
.end method

.method public setCounterTextAppearance(I)V
  .registers 3
  .line 2289
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterTextAppearance:I
    if-eq v0, p1, :L0
  .line 2290
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterTextAppearance:I
  .line 2291
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounterTextAppearanceAndColor()V
  :L0
    return-void
.end method

.method public setCounterTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2304
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterTextColor:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 2305
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterTextColor:Landroid/content/res/ColorStateList;
  .line 2306
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounterTextAppearanceAndColor()V
  :L0
    return-void
.end method

.method public setCursorColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2631
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->cursorColor:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 2632
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->cursorColor:Landroid/content/res/ColorStateList;
  .line 2633
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCursorColor()V
  :L0
    return-void
.end method

.method public setCursorErrorColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2668
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->cursorErrorColor:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 2669
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->cursorErrorColor:Landroid/content/res/ColorStateList;
  .line 2670
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isOnError()Z
    move-result p1
    if-eqz p1, :L0
  .line 2671
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCursorColor()V
  :L0
    return-void
.end method

.method public setDefaultHintTextColor(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 1985
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultHintTextColor:Landroid/content/res/ColorStateList;
  .line 1986
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedTextColor:Landroid/content/res/ColorStateList;
  .line 1988
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz p1, :L0
    const/4 p1, 0
  .line 1989
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateLabelState(Z)V
  :L0
    return-void
.end method

.method public setEnabled(Z)V
  .registers 2
  .line 2824
    invoke-static { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->recursiveSetEnabled(Landroid/view/ViewGroup;Z)V
  .line 2825
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->setEnabled(Z)V
    return-void
.end method

.method public setEndIconActivated(Z)V
  .registers 3
  .line 3729
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconActivated(Z)V
    return-void
.end method

.method public setEndIconCheckable(Z)V
  .registers 3
  .line 3751
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconCheckable(Z)V
    return-void
.end method

.method public setEndIconContentDescription(I)V
  .registers 3
  .line 3880
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconContentDescription(I)V
    return-void
.end method

.method public setEndIconContentDescription(Ljava/lang/CharSequence;)V
  .registers 3
  .line 3894
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setEndIconDrawable(I)V
  .registers 3
  .line 3774
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconDrawable(I)V
    return-void
.end method

.method public setEndIconDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 3788
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setEndIconMinSize(I)V
  .registers 3
  .line 3810
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconMinSize(I)V
    return-void
.end method

.method public setEndIconMode(I)V
  .registers 3
  .line 3636
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconMode(I)V
    return-void
.end method

.method public setEndIconOnClickListener(Landroid/view/View$OnClickListener;)V
  .registers 3
  .line 3659
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public setEndIconOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .registers 3
  .line 3682
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method public setEndIconScaleType(Landroid/widget/ImageView$ScaleType;)V
  .registers 3
  .line 3855
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconScaleType(Landroid/widget/ImageView$ScaleType;)V
    return-void
.end method

.method public setEndIconTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 3920
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setEndIconTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 3
  .line 3932
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconTintMode(Landroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method public setEndIconVisible(Z)V
  .registers 3
  .line 3711
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconVisible(Z)V
    return-void
.end method

.method public setError(Ljava/lang/CharSequence;)V
  .registers 3
  .line 2186
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->isErrorEnabled()Z
    move-result v0
    if-nez v0, :L1
  .line 2187
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 1
  .line 2192
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setErrorEnabled(Z)V
  :L1
  .line 2195
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L2
  .line 2196
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->showError(Ljava/lang/CharSequence;)V
    goto :L3
  :L2
  .line 2198
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->hideError()V
  :L3
    return-void
.end method

.method public setErrorAccessibilityLiveRegion(I)V
  .registers 3
  .line 2163
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setErrorAccessibilityLiveRegion(I)V
    return-void
.end method

.method public setErrorContentDescription(Ljava/lang/CharSequence;)V
  .registers 3
  .line 2143
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setErrorContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setErrorEnabled(Z)V
  .registers 3
  .line 2032
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setErrorEnabled(Z)V
    return-void
.end method

.method public setErrorIconDrawable(I)V
  .registers 3
  .line 2209
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setErrorIconDrawable(I)V
    return-void
.end method

.method public setErrorIconDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 2219
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setErrorIconDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setErrorIconOnClickListener(Landroid/view/View$OnClickListener;)V
  .registers 3
  .line 3670
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setErrorIconOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public setErrorIconOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .registers 3
  .line 3694
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setErrorIconOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method public setErrorIconTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2240
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setErrorIconTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setErrorIconTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 3
  .line 2251
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setErrorIconTintMode(Landroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method public setErrorTextAppearance(I)V
  .registers 3
  .line 2041
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setErrorTextAppearance(I)V
    return-void
.end method

.method public setErrorTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2046
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setErrorViewTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setExpandedHintEnabled(Z)V
  .registers 3
  .line 3276
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->expandedHintEnabled:Z
    if-eq v0, p1, :L0
  .line 3277
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->expandedHintEnabled:Z
    const/4 p1, 0
  .line 3278
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateLabelState(Z)V
  :L0
    return-void
.end method

.method public setHelperText(Ljava/lang/CharSequence;)V
  .registers 3
  .line 2104
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
  .line 2105
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isHelperTextEnabled()Z
    move-result p1
    if-eqz p1, :L2
    const/4 p1, 0
  .line 2106
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setHelperTextEnabled(Z)V
    goto :L2
  :L0
  .line 2109
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isHelperTextEnabled()Z
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
  .line 2110
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setHelperTextEnabled(Z)V
  :L1
  .line 2112
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->showHelper(Ljava/lang/CharSequence;)V
  :L2
    return-void
.end method

.method public setHelperTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2066
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setHelperTextViewTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setHelperTextEnabled(Z)V
  .registers 3
  .line 2087
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setHelperTextEnabled(Z)V
    return-void
.end method

.method public setHelperTextTextAppearance(I)V
  .registers 3
  .line 2061
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setHelperTextAppearance(I)V
    return-void
.end method

.method public setHint(I)V
  .registers 3
    if-eqz p1, :L0
  .line 1849
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setHint(Ljava/lang/CharSequence;)V
  .registers 3
  .line 1835
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    if-eqz v0, :L0
  .line 1836
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setHintInternal(Ljava/lang/CharSequence;)V
    const/16 p1, 2048
  .line 1837
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->sendAccessibilityEvent(I)V
  :L0
    return-void
.end method

.method public setHintAnimationEnabled(Z)V
  .registers 2
  .line 3254
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintAnimationEnabled:Z
    return-void
.end method

.method public setHintEnabled(Z)V
  .registers 4
  .line 1886
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    if-eq p1, v0, :L5
  .line 1887
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hintEnabled:Z
    const/4 v0, 0
    if-nez p1, :L1
    const/4 p1, 0
  .line 1890
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->isProvidingHint:Z
  .line 1891
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hint:Ljava/lang/CharSequence;
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L0
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p1 }, Landroid/widget/EditText;->getHint()Ljava/lang/CharSequence;
    move-result-object p1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-eqz p1, :L0
  .line 1893
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hint:Ljava/lang/CharSequence;
    invoke-virtual { p1, v1 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  :L0
  .line 1896
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setHintInternal(Ljava/lang/CharSequence;)V
    goto :L4
  :L1
  .line 1898
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p1 }, Landroid/widget/EditText;->getHint()Ljava/lang/CharSequence;
    move-result-object p1
  .line 1899
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L3
  .line 1902
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->hint:Ljava/lang/CharSequence;
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L2
  .line 1903
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setHint(Ljava/lang/CharSequence;)V
  :L2
  .line 1905
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p1, v0 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  :L3
    const/4 p1, 1
  .line 1907
    iput-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->isProvidingHint:Z
  :L4
  .line 1911
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz p1, :L5
  .line 1912
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateInputLayoutMargins()V
  :L5
    return-void
.end method

.method public setHintMaxLines(I)V
  .registers 3
  .line 2008
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedMaxLines(I)V
  .line 2009
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpandedMaxLines(I)V
  .line 2010
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->requestLayout()V
    return-void
.end method

.method public setHintTextAppearance(I)V
  .registers 3
  .line 1945
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextAppearance(I)V
  .line 1946
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->getCollapsedTextColor()Landroid/content/res/ColorStateList;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedTextColor:Landroid/content/res/ColorStateList;
  .line 1948
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz p1, :L0
    const/4 p1, 0
  .line 1949
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateLabelState(Z)V
  .line 1951
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateInputLayoutMargins()V
  :L0
    return-void
.end method

.method public setHintTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1960
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedTextColor:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L1
  .line 1961
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultHintTextColor:Landroid/content/res/ColorStateList;
    if-nez v0, :L0
  .line 1962
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCollapsedTextColor(Landroid/content/res/ColorStateList;)V
  :L0
  .line 1965
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedTextColor:Landroid/content/res/ColorStateList;
  .line 1967
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz p1, :L1
    const/4 p1, 0
  .line 1968
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateLabelState(Z)V
  :L1
    return-void
.end method

.method public setLengthCounter(Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;)V
  .registers 2
  .line 1455
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->lengthCounter:Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;
    return-void
.end method

.method public setMaxEms(I)V
  .registers 4
  .line 1730
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->maxEms:I
  .line 1731
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L0
    const/4 v1, -1
    if-eq p1, v1, :L0
  .line 1732
    invoke-virtual { v0, p1 }, Landroid/widget/EditText;->setMaxEms(I)V
  :L0
    return-void
.end method

.method public setMaxWidth(I)V
  .registers 4
  .line 1797
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->maxWidth:I
  .line 1798
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L0
    const/4 v1, -1
    if-eq p1, v1, :L0
  .line 1799
    invoke-virtual { v0, p1 }, Landroid/widget/EditText;->setMaxWidth(I)V
  :L0
    return-void
.end method

.method public setMaxWidthResource(I)V
  .registers 3
  .line 1813
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setMaxWidth(I)V
    return-void
.end method

.method public setMinEms(I)V
  .registers 4
  .line 1705
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->minEms:I
  .line 1706
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L0
    const/4 v1, -1
    if-eq p1, v1, :L0
  .line 1707
    invoke-virtual { v0, p1 }, Landroid/widget/EditText;->setMinEms(I)V
  :L0
    return-void
.end method

.method public setMinWidth(I)V
  .registers 4
  .line 1756
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->minWidth:I
  .line 1757
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L0
    const/4 v1, -1
    if-eq p1, v1, :L0
  .line 1758
    invoke-virtual { v0, p1 }, Landroid/widget/EditText;->setMinWidth(I)V
  :L0
    return-void
.end method

.method public setMinWidthResource(I)V
  .registers 3
  .line 1772
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setMinWidth(I)V
    return-void
.end method

.method public setPasswordVisibilityToggleContentDescription(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 4037
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setPasswordVisibilityToggleContentDescription(I)V
    return-void
.end method

.method public setPasswordVisibilityToggleContentDescription(Ljava/lang/CharSequence;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 4053
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setPasswordVisibilityToggleContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setPasswordVisibilityToggleDrawable(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 4006
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setPasswordVisibilityToggleDrawable(I)V
    return-void
.end method

.method public setPasswordVisibilityToggleDrawable(Landroid/graphics/drawable/Drawable;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 4021
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setPasswordVisibilityToggleDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setPasswordVisibilityToggleEnabled(Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 4106
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setPasswordVisibilityToggleEnabled(Z)V
    return-void
.end method

.method public setPasswordVisibilityToggleTintList(Landroid/content/res/ColorStateList;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 4123
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setPasswordVisibilityToggleTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setPasswordVisibilityToggleTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 4137
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setPasswordVisibilityToggleTintMode(Landroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method public setPlaceholderText(Ljava/lang/CharSequence;)V
  .registers 6
  .line 2453
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    const/4 v1, 1
    if-nez v0, :L0
  .line 2454
    new-instance v0, Landroidx/appcompat/widget/AppCompatTextView;
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v0, v2 }, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
  .line 2455
    sget v2, Lcom/google/android/material/R$id;->textinput_placeholder:I
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setId(I)V
  .line 2456
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setImportantForAccessibility(I)V
  .line 2457
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V
  .line 2459
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->createPlaceholderFadeTransition()Landroidx/transition/Fade;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderFadeIn:Landroidx/transition/Fade;
    const-wide/16 v2, 67
  .line 2460
    invoke-virtual { v0, v2, v3 }, Landroidx/transition/Fade;->setStartDelay(J)Landroidx/transition/Transition;
  .line 2461
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->createPlaceholderFadeTransition()Landroidx/transition/Fade;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderFadeOut:Landroidx/transition/Fade;
  .line 2463
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextAppearance:I
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setPlaceholderTextAppearance(I)V
  .line 2464
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextColor:Landroid/content/res/ColorStateList;
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->setPlaceholderTextColor(Landroid/content/res/ColorStateList;)V
  .line 2466
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    new-instance v2, Lcom/google/android/material/textfield/TextInputLayout$2;
    invoke-direct { v2, p0 }, Lcom/google/android/material/textfield/TextInputLayout$2;-><init>(Lcom/google/android/material/textfield/TextInputLayout;)V
    invoke-static { v0, v2 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
  :L0
  .line 2479
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 p1, 0
  .line 2480
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setPlaceholderTextEnabled(Z)V
    goto :L3
  :L1
  .line 2482
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderEnabled:Z
    if-nez v0, :L2
  .line 2484
    invoke-direct { p0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->setPlaceholderTextEnabled(Z)V
  :L2
  .line 2486
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderText:Ljava/lang/CharSequence;
  :L3
  .line 2488
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updatePlaceholderText()V
    return-void
.end method

.method public setPlaceholderTextAppearance(I)V
  .registers 3
  .line 2601
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextAppearance:I
  .line 2602
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 2603
    invoke-static { v0, p1 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
  :L0
    return-void
.end method

.method public setPlaceholderTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2576
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextColor:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 2577
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextColor:Landroid/content/res/ColorStateList;
  .line 2578
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->placeholderTextView:Landroid/widget/TextView;
    if-eqz v0, :L0
    if-eqz p1, :L0
  .line 2579
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method public setPrefixText(Ljava/lang/CharSequence;)V
  .registers 3
  .line 2700
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setPrefixText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setPrefixTextAppearance(I)V
  .registers 3
  .line 2752
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setPrefixTextAppearance(I)V
    return-void
.end method

.method public setPrefixTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2733
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setPrefixTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 3
  .line 1278
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v0
    if-eq v0, p1, :L0
  .line 1279
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 1280
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->applyBoxAttributes()V
  :L0
    return-void
.end method

.method public setStartIconCheckable(Z)V
  .registers 3
  .line 3549
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setStartIconCheckable(Z)V
    return-void
.end method

.method public setStartIconContentDescription(I)V
  .registers 3
    if-eqz p1, :L0
  .line 3571
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setStartIconContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setStartIconContentDescription(Ljava/lang/CharSequence;)V
  .registers 3
  .line 3585
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setStartIconContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setStartIconDrawable(I)V
  .registers 3
    if-eqz p1, :L0
  .line 3438
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->setStartIconDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setStartIconDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 3451
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setStartIconDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setStartIconMinSize(I)V
  .registers 3
  .line 3474
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setStartIconMinSize(I)V
    return-void
.end method

.method public setStartIconOnClickListener(Landroid/view/View$OnClickListener;)V
  .registers 3
  .line 3497
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setStartIconOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public setStartIconOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .registers 3
  .line 3509
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setStartIconOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method public setStartIconScaleType(Landroid/widget/ImageView$ScaleType;)V
  .registers 3
  .line 3832
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setStartIconScaleType(Landroid/widget/ImageView$ScaleType;)V
    return-void
.end method

.method public setStartIconTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 3611
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setStartIconTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setStartIconTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 3
  .line 3623
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setStartIconTintMode(Landroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method public setStartIconVisible(Z)V
  .registers 3
  .line 3518
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/StartCompoundLayout;->setStartIconVisible(Z)V
    return-void
.end method

.method public setSuffixText(Ljava/lang/CharSequence;)V
  .registers 3
  .line 2764
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setSuffixText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setSuffixTextAppearance(I)V
  .registers 3
  .line 2816
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setSuffixTextAppearance(I)V
    return-void
.end method

.method public setSuffixTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 2797
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setSuffixTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method setTextAppearanceCompatWithErrorFallback(Landroid/widget/TextView;I)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 2876
    invoke-static { p1, p2 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
  .line 2879
    invoke-virtual { p1 }, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result p2
  :L1
    const v0, -65281
    if-ne p2, v0, :L3
  :L2
  .line 2893
    sget p2, Landroidx/appcompat/R$style;->TextAppearance_AppCompat_Caption:I
    invoke-static { p1, p2 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
  .line 2895
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object p2
    sget v0, Lcom/google/android/material/R$color;->design_error:I
    invoke-static { p2, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  :L3
    return-void
.end method

.method public setTextInputAccessibilityDelegate(Lcom/google/android/material/textfield/TextInputLayout$AccessibilityDelegate;)V
  .registers 3
  .line 4165
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 4166
    invoke-static { v0, p1 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
  :L0
    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
  .registers 3
  .line 1429
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->typeface:Landroid/graphics/Typeface;
    if-eq p1, v0, :L0
  .line 1430
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->typeface:Landroid/graphics/Typeface;
  .line 1432
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->collapsingTextHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setTypefaces(Landroid/graphics/Typeface;)V
  .line 1433
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/IndicatorViewController;->setTypefaces(Landroid/graphics/Typeface;)V
  .line 1435
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    if-eqz v0, :L0
  .line 1436
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  :L0
    return-void
.end method

.method shouldShowError()Z
  .registers 2
  .line 3115
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->indicatorViewController:Lcom/google/android/material/textfield/IndicatorViewController;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/IndicatorViewController;->errorShouldBeShown()Z
    move-result v0
    return v0
.end method

.method updateCounter(Landroid/text/Editable;)V
  .registers 9
  .line 2401
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->lengthCounter:Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;
    invoke-interface { v0, p1 }, Lcom/google/android/material/textfield/TextInputLayout$LengthCounter;->countLength(Landroid/text/Editable;)I
    move-result p1
  .line 2403
    iget-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
  .line 2404
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterMaxLength:I
    const/4 v2, -1
    const/4 v3, 0
    if-ne v1, v2, :L0
  .line 2405
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 2406
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 2407
    iput-boolean v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
    goto :L4
  :L0
    if-le p1, v1, :L1
    const/4 v1, 1
    goto :L2
  :L1
    move v1, v3
  :L2
  .line 2409
    iput-boolean v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
  .line 2411
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    iget v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterMaxLength:I
    iget-boolean v5, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
  .line 2410
    invoke-static { v1, v2, p1, v4, v5 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounterContentDescription(Landroid/content/Context;Landroid/widget/TextView;IIZ)V
  .line 2413
    iget-boolean v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
    if-eq v0, v1, :L3
  .line 2414
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounterTextAppearanceAndColor()V
  :L3
  .line 2416
    invoke-static { }, Landroidx/core/text/BidiFormatter;->getInstance()Landroidx/core/text/BidiFormatter;
    move-result-object v1
  .line 2417
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
  .line 2419
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v4
    sget v5, Lcom/google/android/material/R$string;->character_counter_pattern:I
  .line 2420
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iget v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterMaxLength:I
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    filled-new-array { p1, v6 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-virtual { v4, v5, p1 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
  .line 2418
    invoke-virtual { v1, p1 }, Landroidx/core/text/BidiFormatter;->unicodeWrap(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  .line 2417
    invoke-virtual { v2, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L4
  .line 2422
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz p1, :L5
    iget-boolean p1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
    if-eq v0, p1, :L5
  .line 2423
    invoke-virtual { p0, v3 }, Lcom/google/android/material/textfield/TextInputLayout;->updateLabelState(Z)V
  .line 2424
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateTextInputBoxState()V
  .line 2425
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextBackground()V
  :L5
    return-void
.end method

.method updateDummyDrawables()Z
  .registers 11
  .line 4186
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 4192
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->shouldUpdateStartDummyDrawable()Z
    move-result v0
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 3
    const/4 v5, 1
    if-eqz v0, :L3
  .line 4193
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startLayout:Lcom/google/android/material/textfield/StartCompoundLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/StartCompoundLayout;->getMeasuredWidth()I
    move-result v0
    iget-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v6 }, Landroid/widget/EditText;->getPaddingLeft()I
    move-result v6
    sub-int/2addr v0, v6
  .line 4194
    iget-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->startDummyDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v6, :L1
    iget v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->startDummyDrawableWidth:I
    if-eq v6, v0, :L2
  :L1
  .line 4195
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v6 }, Landroid/graphics/drawable/ColorDrawable;-><init>()V
    iput-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->startDummyDrawable:Landroid/graphics/drawable/Drawable;
  .line 4196
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startDummyDrawableWidth:I
  .line 4197
    invoke-virtual { v6, v1, v1, v0, v5 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L2
  .line 4199
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 4200
    aget-object v6, v0, v1
    iget-object v7, p0, Lcom/google/android/material/textfield/TextInputLayout;->startDummyDrawable:Landroid/graphics/drawable/Drawable;
    if-eq v6, v7, :L5
  .line 4201
    iget-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    aget-object v8, v0, v5
    aget-object v9, v0, v3
    aget-object v0, v0, v4
    invoke-virtual { v6, v7, v8, v9, v0 }, Landroid/widget/EditText;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    goto :L4
  :L3
  .line 4205
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->startDummyDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L5
  .line 4207
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 4208
    iget-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    aget-object v7, v0, v5
    aget-object v8, v0, v3
    aget-object v0, v0, v4
    invoke-virtual { v6, v2, v7, v8, v0 }, Landroid/widget/EditText;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .line 4209
    iput-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->startDummyDrawable:Landroid/graphics/drawable/Drawable;
  :L4
    move v0, v5
    goto :L6
  :L5
    move v0, v1
  :L6
  .line 4214
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->shouldUpdateEndDummyDrawable()Z
    move-result v6
    if-eqz v6, :L11
  .line 4215
    iget-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getSuffixTextView()Landroid/widget/TextView;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/widget/TextView;->getMeasuredWidth()I
    move-result v2
    iget-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v6 }, Landroid/widget/EditText;->getPaddingRight()I
    move-result v6
    sub-int/2addr v2, v6
  .line 4216
    iget-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v6 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getCurrentEndIconView()Lcom/google/android/material/internal/CheckableImageButton;
    move-result-object v6
    if-eqz v6, :L7
  .line 4220
    invoke-virtual { v6 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v7
    add-int/2addr v2, v7
  .line 4221
    invoke-virtual { v6 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v6
    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;
    invoke-virtual { v6 }, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I
    move-result v6
    add-int/2addr v2, v6
  :L7
  .line 4223
    iget-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v6 }, Landroid/widget/EditText;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;
    move-result-object v6
  .line 4224
    iget-object v7, p0, Lcom/google/android/material/textfield/TextInputLayout;->endDummyDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v7, :L8
    iget v8, p0, Lcom/google/android/material/textfield/TextInputLayout;->endDummyDrawableWidth:I
    if-eq v8, v2, :L8
  .line 4227
    iput v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->endDummyDrawableWidth:I
  .line 4228
    invoke-virtual { v7, v1, v1, v2, v5 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 4229
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    aget-object v1, v6, v1
    aget-object v2, v6, v5
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->endDummyDrawable:Landroid/graphics/drawable/Drawable;
    aget-object v4, v6, v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/EditText;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    goto :L14
  :L8
    if-nez v7, :L9
  .line 4234
    new-instance v7, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v7 }, Landroid/graphics/drawable/ColorDrawable;-><init>()V
    iput-object v7, p0, Lcom/google/android/material/textfield/TextInputLayout;->endDummyDrawable:Landroid/graphics/drawable/Drawable;
  .line 4235
    iput v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->endDummyDrawableWidth:I
  .line 4236
    invoke-virtual { v7, v1, v1, v2, v5 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L9
  .line 4239
    aget-object v2, v6, v3
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->endDummyDrawable:Landroid/graphics/drawable/Drawable;
    if-eq v2, v3, :L10
  .line 4240
    iput-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->originalEditTextEndDrawable:Landroid/graphics/drawable/Drawable;
  .line 4241
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    aget-object v1, v6, v1
    aget-object v2, v6, v5
    aget-object v4, v6, v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/widget/EditText;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    goto :L14
  :L10
    move v5, v0
    goto :L14
  :L11
  .line 4246
    iget-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->endDummyDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v6, :L15
  .line 4248
    iget-object v6, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v6 }, Landroid/widget/EditText;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;
    move-result-object v6
  .line 4249
    aget-object v3, v6, v3
    iget-object v7, p0, Lcom/google/android/material/textfield/TextInputLayout;->endDummyDrawable:Landroid/graphics/drawable/Drawable;
    if-ne v3, v7, :L12
  .line 4250
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    aget-object v1, v6, v1
    aget-object v3, v6, v5
    iget-object v7, p0, Lcom/google/android/material/textfield/TextInputLayout;->originalEditTextEndDrawable:Landroid/graphics/drawable/Drawable;
    aget-object v4, v6, v4
    invoke-virtual { v0, v1, v3, v7, v4 }, Landroid/widget/EditText;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    goto :L13
  :L12
    move v5, v0
  :L13
  .line 4254
    iput-object v2, p0, Lcom/google/android/material/textfield/TextInputLayout;->endDummyDrawable:Landroid/graphics/drawable/Drawable;
  :L14
    move v0, v5
  :L15
    return v0
.end method

.method updateEditTextBackground()V
  .registers 4
  .line 3083
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L5
    iget v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    if-eqz v1, :L0
    goto :L5
  :L0
  .line 3087
    invoke-virtual { v0 }, Landroid/widget/EditText;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L1
    return-void
  :L1
  .line 3092
    invoke-static { v0 }, Landroidx/appcompat/widget/DrawableUtils;->canSafelyMutateDrawable(Landroid/graphics/drawable/Drawable;)Z
    move-result v1
    if-eqz v1, :L2
  .line 3093
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  :L2
  .line 3096
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->shouldShowError()Z
    move-result v1
    if-eqz v1, :L3
  .line 3100
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getErrorCurrentTextColors()I
    move-result v1
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
  .line 3099
    invoke-static { v1, v2 }, Landroidx/appcompat/widget/AppCompatDrawableManager;->getPorterDuffColorFilter(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;
    move-result-object v1
  .line 3098
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
    goto :L5
  :L3
  .line 3101
    iget-boolean v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
    if-eqz v1, :L4
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    if-eqz v1, :L4
  .line 3105
    invoke-virtual { v1 }, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v1
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
  .line 3104
    invoke-static { v1, v2 }, Landroidx/appcompat/widget/AppCompatDrawableManager;->getPorterDuffColorFilter(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;
    move-result-object v1
  .line 3103
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V
    goto :L5
  :L4
  .line 3109
    invoke-static { v0 }, Landroidx/core/graphics/drawable/DrawableCompat;->clearColorFilter(Landroid/graphics/drawable/Drawable;)V
  .line 3110
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->refreshDrawableState()V
  :L5
    return-void
.end method

.method updateEditTextBoxBackgroundIfNeeded()V
  .registers 3
  .line 849
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L2
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v1, :L2
    iget-boolean v1, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundApplied:Z
    if-nez v1, :L0
  .line 852
    invoke-virtual { v0 }, Landroid/widget/EditText;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L2
  :L0
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    if-nez v0, :L1
    goto :L2
  :L1
  .line 856
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextBoxBackground()V
    const/4 v0, 1
  .line 857
    iput-boolean v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundApplied:Z
  :L2
    return-void
.end method

.method updateLabelState(Z)V
  .registers 3
    const/4 v0, 0
  .line 1646
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateLabelState(ZZ)V
    return-void
.end method

.method updateTextInputBoxState()V
  .registers 6
  .line 4458
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackground:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L22
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    if-nez v0, :L0
    goto/16 :L22
  :L0
  .line 4462
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isFocused()Z
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-nez v0, :L2
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroid/widget/EditText;->hasFocus()Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
    move v0, v1
    goto :L3
  :L2
    move v0, v2
  :L3
  .line 4463
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isHovered()Z
    move-result v3
    if-nez v3, :L4
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-eqz v3, :L5
    invoke-virtual { v3 }, Landroid/widget/EditText;->isHovered()Z
    move-result v3
    if-eqz v3, :L5
  :L4
    move v1, v2
  :L5
  .line 4466
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isEnabled()Z
    move-result v3
    if-nez v3, :L6
  .line 4467
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->disabledColor:I
    iput v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    goto :L13
  :L6
  .line 4468
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->shouldShowError()Z
    move-result v3
    if-eqz v3, :L8
  .line 4469
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->strokeErrorColor:Landroid/content/res/ColorStateList;
    if-eqz v3, :L7
  .line 4470
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateStrokeErrorColor(ZZ)V
    goto :L13
  :L7
  .line 4472
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->getErrorCurrentTextColors()I
    move-result v3
    iput v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    goto :L13
  :L8
  .line 4474
    iget-boolean v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterOverflowed:Z
    if-eqz v3, :L10
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->counterView:Landroid/widget/TextView;
    if-eqz v3, :L10
  .line 4475
    iget-object v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->strokeErrorColor:Landroid/content/res/ColorStateList;
    if-eqz v4, :L9
  .line 4476
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateStrokeErrorColor(ZZ)V
    goto :L13
  :L9
  .line 4478
    invoke-virtual { v3 }, Landroid/widget/TextView;->getCurrentTextColor()I
    move-result v3
    iput v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    goto :L13
  :L10
    if-eqz v0, :L11
  .line 4481
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedStrokeColor:I
    iput v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    goto :L13
  :L11
    if-eqz v1, :L12
  .line 4483
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->hoveredStrokeColor:I
    iput v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
    goto :L13
  :L12
  .line 4485
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultStrokeColor:I
    iput v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeColor:I
  :L13
  .line 4488
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v4, 29
    if-lt v3, v4, :L14
  .line 4489
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCursorColor()V
  :L14
  .line 4492
    iget-object v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->endLayout:Lcom/google/android/material/textfield/EndCompoundLayout;
    invoke-virtual { v3 }, Lcom/google/android/material/textfield/EndCompoundLayout;->onTextInputBoxStateUpdated()V
  .line 4494
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->refreshStartIconDrawableState()V
  .line 4500
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    const/4 v4, 2
    if-ne v3, v4, :L17
  .line 4501
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthPx:I
    if-eqz v0, :L15
  .line 4502
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isEnabled()Z
    move-result v4
    if-eqz v4, :L15
  .line 4503
    iget v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthFocusedPx:I
    iput v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthPx:I
    goto :L16
  :L15
  .line 4505
    iget v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthDefaultPx:I
    iput v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthPx:I
  :L16
  .line 4507
    iget v4, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxStrokeWidthPx:I
    if-eq v4, v3, :L17
  .line 4509
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->recalculateCutout()V
  :L17
  .line 4514
    iget v3, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundMode:I
    if-ne v3, v2, :L21
  .line 4515
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->isEnabled()Z
    move-result v2
    if-nez v2, :L18
  .line 4516
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->disabledFilledBackgroundColor:I
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
    goto :L21
  :L18
    if-eqz v1, :L19
    if-nez v0, :L19
  .line 4518
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->hoveredFilledBackgroundColor:I
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
    goto :L21
  :L19
    if-eqz v0, :L20
  .line 4520
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->focusedFilledBackgroundColor:I
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
    goto :L21
  :L20
  .line 4522
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->defaultFilledBackgroundColor:I
    iput v0, p0, Lcom/google/android/material/textfield/TextInputLayout;->boxBackgroundColor:I
  :L21
  .line 4526
    invoke-direct { p0 }, Lcom/google/android/material/textfield/TextInputLayout;->applyBoxAttributes()V
  :L22
    return-void
.end method
