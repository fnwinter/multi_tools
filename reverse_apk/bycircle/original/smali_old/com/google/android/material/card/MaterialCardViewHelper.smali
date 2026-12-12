.class Lcom/google/android/material/card/MaterialCardViewHelper;
.super Ljava/lang/Object;
.source "MaterialCardViewHelper.java"

.field private final static CARD_VIEW_SHADOW_MULTIPLIER:F = 1.5F

.field private final static CHECKED_ICON_LAYER_INDEX:I = 2

.field private final static CHECKED_ICON_NONE:Landroid/graphics/drawable/Drawable;

.field private final static COS_45:D = 0.0D

.field public final static DEFAULT_FADE_ANIM_DURATION:I = 300

.field private final static DEFAULT_STROKE_VALUE:I = -1

.field private final bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;

.field private checkable:Z

.field private checkedAnimationProgress:F

.field private checkedIcon:Landroid/graphics/drawable/Drawable;

.field private checkedIconGravity:I

.field private checkedIconMargin:I

.field private checkedIconSize:I

.field private checkedIconTint:Landroid/content/res/ColorStateList;

.field private clickableForegroundDrawable:Landroid/graphics/drawable/LayerDrawable;

.field private fgDrawable:Landroid/graphics/drawable/Drawable;

.field private final foregroundContentDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;

.field private foregroundShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;

.field private iconAnimator:Landroid/animation/ValueAnimator;

.field private final iconFadeAnimInterpolator:Landroid/animation/TimeInterpolator;

.field private final iconFadeInAnimDuration:I

.field private final iconFadeOutAnimDuration:I

.field private isBackgroundOverwritten:Z

.field private final materialCardView:Lcom/google/android/material/card/MaterialCardView;

.field private rippleColor:Landroid/content/res/ColorStateList;

.field private rippleDrawable:Landroid/graphics/drawable/Drawable;

.field private shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;

.field private strokeColor:Landroid/content/res/ColorStateList;

.field private strokeWidth:I

.field private final userContentPadding:Landroid/graphics/Rect;

.method static constructor <clinit>()V
  .registers 2
    const-wide v0, 4631530004285489152L
  .line 68
    invoke-static { v0, v1 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v0
    sput-wide v0, Lcom/google/android/material/card/MaterialCardViewHelper;->COS_45:D
  .line 94
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 28
    if-gt v0, v1, :L0
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/ColorDrawable;-><init>()V
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    sput-object v0, Lcom/google/android/material/card/MaterialCardViewHelper;->CHECKED_ICON_NONE:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/card/MaterialCardView;Landroid/util/AttributeSet;II)V
  .registers 9
  .line 136
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 97
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->userContentPadding:Landroid/graphics/Rect;
    const/4 v0, 0
  .line 121
    iput-boolean v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->isBackgroundOverwritten:Z
    const/4 v0, 0
  .line 128
    iput v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedAnimationProgress:F
  .line 137
    iput-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
  .line 138
    new-instance v1, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2, p2, p3, p4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    iput-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 139
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object p4
    invoke-virtual { v1, p4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->initializeElevationOverlay(Landroid/content/Context;)V
    const p4, -12303292
  .line 140
    invoke-virtual { v1, p4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShadowColor(I)V
  .line 142
    invoke-virtual { v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p4
    invoke-virtual { p4 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->toBuilder()Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p4
  .line 145
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object v1
    sget-object v2, Landroidx/cardview/R$styleable;->CardView:[I
    sget v3, Landroidx/cardview/R$style;->CardView:I
  .line 146
    invoke-virtual { v1, p2, v2, p3, v3 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 151
    sget p3, Landroidx/cardview/R$styleable;->CardView_cardCornerRadius:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L0
  .line 153
    sget p3, Landroidx/cardview/R$styleable;->CardView_cardCornerRadius:I
  .line 154
    invoke-virtual { p2, p3, v0 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p3
  .line 153
    invoke-virtual { p4, p3 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->setAllCornerSizes(F)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
  :L0
  .line 158
    new-instance p3, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { p3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>()V
    iput-object p3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundContentDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 159
    invoke-virtual { p4 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p3
    invoke-virtual { p0, p3 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 163
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object p3
    sget p4, Lcom/google/android/material/R$attr;->motionEasingLinearInterpolator:I
    sget-object v0, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 162
    invoke-static { p3, p4, v0 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconFadeAnimInterpolator:Landroid/animation/TimeInterpolator;
  .line 168
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object p3
    sget p4, Lcom/google/android/material/R$attr;->motionDurationShort2:I
    const/16 v0, 300
  .line 167
    invoke-static { p3, p4, v0 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconFadeInAnimDuration:I
  .line 171
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object p1
    sget p3, Lcom/google/android/material/R$attr;->motionDurationShort1:I
  .line 170
    invoke-static { p1, p3, v0 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconFadeOutAnimDuration:I
  .line 173
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method private calculateActualCornerPadding()F
  .registers 5
  .line 651
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 654
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopLeftCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getTopLeftCornerResolvedSize()F
    move-result v1
  .line 653
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateCornerPaddingForCornerTreatment(Lcom/google/android/material/shape/CornerTreatment;F)F
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 656
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopRightCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 657
    invoke-virtual { v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getTopRightCornerResolvedSize()F
    move-result v2
  .line 655
    invoke-direct { p0, v1, v2 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateCornerPaddingForCornerTreatment(Lcom/google/android/material/shape/CornerTreatment;F)F
    move-result v1
  .line 652
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 660
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomRightCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 661
    invoke-virtual { v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getBottomRightCornerResolvedSize()F
    move-result v2
  .line 659
    invoke-direct { p0, v1, v2 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateCornerPaddingForCornerTreatment(Lcom/google/android/material/shape/CornerTreatment;F)F
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 663
    invoke-virtual { v2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomLeftCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object v2
    iget-object v3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 664
    invoke-virtual { v3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getBottomLeftCornerResolvedSize()F
    move-result v3
  .line 662
    invoke-direct { p0, v2, v3 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateCornerPaddingForCornerTreatment(Lcom/google/android/material/shape/CornerTreatment;F)F
    move-result v2
  .line 658
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
  .line 651
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    return v0
.end method

.method private calculateCornerPaddingForCornerTreatment(Lcom/google/android/material/shape/CornerTreatment;F)F
  .registers 7
  .line 668
    instance-of v0, p1, Lcom/google/android/material/shape/RoundedCornerTreatment;
    if-eqz v0, :L0
    const-wide/high16 v0, 16368
  .line 669
    sget-wide v2, Lcom/google/android/material/card/MaterialCardViewHelper;->COS_45:D
    sub-double/2addr v0, v2
    float-to-double p1, p2
    mul-double/2addr v0, p1
    double-to-float p1, v0
    return p1
  :L0
  .line 670
    instance-of p1, p1, Lcom/google/android/material/shape/CutCornerTreatment;
    if-eqz p1, :L1
    const/high16 p1, 16384
    div-float/2addr p2, p1
    return p2
  :L1
    const/4 p1, 0
    return p1
.end method

.method private calculateHorizontalBackgroundPadding()F
  .registers 3
  .line 617
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getMaxCardElevation()F
    move-result v0
  .line 618
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->shouldAddCornerPaddingOutsideCardBackground()Z
    move-result v1
    if-eqz v1, :L0
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateActualCornerPadding()F
    move-result v1
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    add-float/2addr v0, v1
    return v0
.end method

.method private calculateVerticalBackgroundPadding()F
  .registers 3
  .line 607
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getMaxCardElevation()F
    move-result v0
    const/high16 v1, 16320
    mul-float/2addr v0, v1
  .line 608
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->shouldAddCornerPaddingOutsideCardBackground()Z
    move-result v1
    if-eqz v1, :L0
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateActualCornerPadding()F
    move-result v1
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    add-float/2addr v0, v1
    return v0
.end method

.method private canClipToOutline()Z
  .registers 2
  .line 622
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->isRoundRect()Z
    move-result v0
    return v0
.end method

.method private createForegroundRippleDrawable()Landroid/graphics/drawable/Drawable;
  .registers 5
  .line 705
    new-instance v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-direct { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    iput-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 706
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleColor:Landroid/content/res/ColorStateList;
    const/4 v2, 0
    iget-object v3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { v0, v1, v2, v3 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    return-object v0
.end method

.method private getClickableForeground()Landroid/graphics/drawable/Drawable;
  .registers 5
  .line 689
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleDrawable:Landroid/graphics/drawable/Drawable;
    if-nez v0, :L0
  .line 690
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->createForegroundRippleDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleDrawable:Landroid/graphics/drawable/Drawable;
  :L0
  .line 693
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->clickableForegroundDrawable:Landroid/graphics/drawable/LayerDrawable;
    if-nez v0, :L1
  .line 694
    new-instance v0, Landroid/graphics/drawable/LayerDrawable;
    const/4 v1, 3
    new-array v1, v1, [Landroid/graphics/drawable/Drawable;
    const/4 v2, 0
    iget-object v3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleDrawable:Landroid/graphics/drawable/Drawable;
    aput-object v3, v1, v2
    const/4 v2, 1
    iget-object v3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundContentDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    aput-object v3, v1, v2
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIcon:Landroid/graphics/drawable/Drawable;
    const/4 v3, 2
    aput-object v2, v1, v3
    invoke-direct { v0, v1 }, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V
    iput-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->clickableForegroundDrawable:Landroid/graphics/drawable/LayerDrawable;
  .line 697
    sget v1, Lcom/google/android/material/R$id;->mtrl_card_checked_layer_id:I
    invoke-virtual { v0, v3, v1 }, Landroid/graphics/drawable/LayerDrawable;->setId(II)V
  :L1
  .line 700
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->clickableForegroundDrawable:Landroid/graphics/drawable/LayerDrawable;
    return-object v0
.end method

.method private getParentCardViewCalculatedCornerPadding()F
  .registers 5
  .line 626
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getPreventCornerOverlap()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getUseCompatPadding()Z
    move-result v0
    if-eqz v0, :L0
    const-wide/high16 v0, 16368
  .line 627
    sget-wide v2, Lcom/google/android/material/card/MaterialCardViewHelper;->COS_45:D
    sub-double/2addr v0, v2
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v2 }, Lcom/google/android/material/card/MaterialCardView;->getCardViewRadius()F
    move-result v2
    float-to-double v2, v2
    mul-double/2addr v0, v2
    double-to-float v0, v0
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method private insetDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
  .registers 10
  .line 573
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getUseCompatPadding()Z
    move-result v0
    if-eqz v0, :L0
  .line 575
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateVerticalBackgroundPadding()F
    move-result v0
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v0, v0
  .line 576
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateHorizontalBackgroundPadding()F
    move-result v1
    float-to-double v1, v1
    invoke-static { v1, v2 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v1
    double-to-int v1, v1
    move v7, v0
    move v6, v1
    goto :L1
  :L0
    const/4 v0, 0
    move v6, v0
    move v7, v6
  :L1
  .line 578
    new-instance v0, Lcom/google/android/material/card/MaterialCardViewHelper$1;
    move-object v1, v0
    move-object v2, p0
    move-object v3, p1
    move v4, v6
    move v5, v7
    invoke-direct/range { v1 .. v7 }, Lcom/google/android/material/card/MaterialCardViewHelper$1;-><init>(Lcom/google/android/material/card/MaterialCardViewHelper;Landroid/graphics/drawable/Drawable;IIII)V
    return-object v0
.end method

.method private isCheckedIconBottom()Z
  .registers 3
  .line 746
    iget v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconGravity:I
    const/16 v1, 80
    and-int/2addr v0, v1
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private isCheckedIconEnd()Z
  .registers 3
  .line 742
    iget v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconGravity:I
    const v1, 8388613
    and-int/2addr v0, v1
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private shouldAddCornerPaddingInsideCardBackground()Z
  .registers 2
  .line 633
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getPreventCornerOverlap()Z
    move-result v0
    if-eqz v0, :L0
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->canClipToOutline()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private shouldAddCornerPaddingOutsideCardBackground()Z
  .registers 2
  .line 637
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getPreventCornerOverlap()Z
    move-result v0
    if-eqz v0, :L0
  .line 638
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->canClipToOutline()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
  .line 639
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getUseCompatPadding()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private shouldUseClickableForeground()Z
  .registers 3
  .line 677
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->isClickable()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
  .line 680
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
  :L1
  .line 681
    invoke-virtual { v0 }, Landroid/view/View;->isDuplicateParentStateEnabled()Z
    move-result v1
    if-eqz v1, :L2
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v1, v1, Landroid/view/View;
    if-eqz v1, :L2
  .line 682
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    goto :L1
  :L2
  .line 684
    invoke-virtual { v0 }, Landroid/view/View;->isClickable()Z
    move-result v0
    return v0
.end method

.method private updateInsetForeground(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 551
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
  .line 552
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getForeground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v0, v0, Landroid/graphics/drawable/InsetDrawable;
    if-eqz v0, :L0
  .line 553
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getForeground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/InsetDrawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/InsetDrawable;->setDrawable(Landroid/graphics/drawable/Drawable;)V
    goto :L1
  :L0
  .line 555
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-direct { p0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->insetDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardView;->setForeground(Landroid/graphics/drawable/Drawable;)V
  :L1
    return-void
.end method

.method private updateRippleColor()V
  .registers 3
  .line 710
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 711
    check-cast v0, Landroid/graphics/drawable/RippleDrawable;
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/RippleDrawable;->setColor(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method public animateCheckedIcon(Z)V
  .registers 7
    const/high16 v0, 16256
    if-eqz p1, :L0
    move v1, v0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    if-eqz p1, :L2
  .line 312
    iget v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedAnimationProgress:F
    sub-float/2addr v0, v2
    goto :L3
  :L2
    iget v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedAnimationProgress:F
  :L3
  .line 313
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconAnimator:Landroid/animation/ValueAnimator;
    if-eqz v2, :L4
  .line 314
    invoke-virtual { v2 }, Landroid/animation/ValueAnimator;->cancel()V
    const/4 v2, 0
  .line 315
    iput-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconAnimator:Landroid/animation/ValueAnimator;
  :L4
  .line 317
    iget v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedAnimationProgress:F
    const/4 v3, 2
    new-array v3, v3, [F
    const/4 v4, 0
    aput v2, v3, v4
    const/4 v2, 1
    aput v1, v3, v2
    invoke-static { v3 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v1
    iput-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconAnimator:Landroid/animation/ValueAnimator;
  .line 318
    new-instance v2, Lcom/google/android/material/card/MaterialCardViewHelper$$ExternalSyntheticLambda0;
    invoke-direct { v2, p0 }, Lcom/google/android/material/card/MaterialCardViewHelper$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/card/MaterialCardViewHelper;)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 325
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconAnimator:Landroid/animation/ValueAnimator;
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconFadeAnimInterpolator:Landroid/animation/TimeInterpolator;
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 328
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconAnimator:Landroid/animation/ValueAnimator;
    if-eqz p1, :L5
  .line 330
    iget p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconFadeInAnimDuration:I
    goto :L6
  :L5
  .line 331
    iget p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconFadeOutAnimDuration:I
  :L6
    int-to-float p1, p1
    mul-float/2addr p1, v0
    float-to-long v2, p1
  .line 328
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 332
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->iconAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method forceRippleRedraw()V
  .registers 8
  .line 517
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 518
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
  .line 522
    iget v1, v0, Landroid/graphics/Rect;->bottom:I
  .line 523
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleDrawable:Landroid/graphics/drawable/Drawable;
    iget v3, v0, Landroid/graphics/Rect;->left:I
    iget v4, v0, Landroid/graphics/Rect;->top:I
    iget v5, v0, Landroid/graphics/Rect;->right:I
    add-int/lit8 v6, v1, -1
    invoke-virtual { v2, v3, v4, v5, v6 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 524
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleDrawable:Landroid/graphics/drawable/Drawable;
    iget v3, v0, Landroid/graphics/Rect;->left:I
    iget v4, v0, Landroid/graphics/Rect;->top:I
    iget v0, v0, Landroid/graphics/Rect;->right:I
    invoke-virtual { v2, v3, v4, v0, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L0
    return-void
.end method

.method getBackground()Lcom/google/android/material/shape/MaterialShapeDrawable;
  .registers 2
  .line 271
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    return-object v0
.end method

.method getCardBackgroundColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 279
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getFillColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method getCardForegroundColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 288
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundContentDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getFillColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method getCheckedIcon()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 441
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIcon:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method getCheckedIconGravity()I
  .registers 2
  .line 732
    iget v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconGravity:I
    return v0
.end method

.method getCheckedIconMargin()I
  .registers 2
  .line 470
    iget v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconMargin:I
    return v0
.end method

.method getCheckedIconSize()I
  .registers 2
  .line 461
    iget v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconSize:I
    return v0
.end method

.method getCheckedIconTint()Landroid/content/res/ColorStateList;
  .registers 2
  .line 431
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconTint:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method getCornerRadius()F
  .registers 2
  .line 349
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getTopLeftCornerResolvedSize()F
    move-result v0
    return v0
.end method

.method getProgress()F
  .registers 2
  .line 365
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getInterpolation()F
    move-result v0
    return v0
.end method

.method getRippleColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 436
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 2
  .line 542
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-object v0
.end method

.method getStrokeColor()I
  .registers 2
  .line 248
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeColor:Landroid/content/res/ColorStateList;
    if-nez v0, :L0
    const/4 v0, -1
    goto :L1
  :L0
    invoke-virtual { v0 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v0
  :L1
    return v0
.end method

.method getStrokeColorStateList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 253
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method getStrokeWidth()I
  .registers 2
  .line 266
    iget v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeWidth:I
    return v0
.end method

.method getUserContentPadding()Landroid/graphics/Rect;
  .registers 2
  .line 298
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->userContentPadding:Landroid/graphics/Rect;
    return-object v0
.end method

.method isBackgroundOverwritten()Z
  .registers 2
  .line 230
    iget-boolean v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->isBackgroundOverwritten:Z
    return v0
.end method

.method isCheckable()Z
  .registers 2
  .line 414
    iget-boolean v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkable:Z
    return v0
.end method

.method synthetic lambda$animateCheckedIcon$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dcard\u002dMaterialCardViewHelper(Landroid/animation/ValueAnimator;)V
  .registers 4
  .line 320
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    const/high16 v0, 17279
    mul-float/2addr v0, p1
    float-to-int v0, v0
  .line 322
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIcon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, v0 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 323
    iput p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedAnimationProgress:F
    return-void
.end method

.method loadFromAttributes(Landroid/content/res/TypedArray;)V
  .registers 5
  .line 177
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
  .line 178
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$styleable;->MaterialCardView_strokeColor:I
  .line 177
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeColor:Landroid/content/res/ColorStateList;
    if-nez v0, :L0
    const/4 v0, -1
  .line 182
    invoke-static { v0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeColor:Landroid/content/res/ColorStateList;
  :L0
  .line 185
    sget v0, Lcom/google/android/material/R$styleable;->MaterialCardView_strokeWidth:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeWidth:I
  .line 186
    sget v0, Lcom/google/android/material/R$styleable;->MaterialCardView_android_checkable:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    iput-boolean v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkable:Z
  .line 187
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v2, v0 }, Lcom/google/android/material/card/MaterialCardView;->setLongClickable(Z)V
  .line 188
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
  .line 189
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v2, Lcom/google/android/material/R$styleable;->MaterialCardView_checkedIconTint:I
  .line 188
    invoke-static { v0, p1, v2 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconTint:Landroid/content/res/ColorStateList;
  .line 190
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
  .line 192
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v2, Lcom/google/android/material/R$styleable;->MaterialCardView_checkedIcon:I
  .line 191
    invoke-static { v0, p1, v2 }, Lcom/google/android/material/resources/MaterialResources;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 190
    invoke-virtual { p0, v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIcon(Landroid/graphics/drawable/Drawable;)V
  .line 193
    sget v0, Lcom/google/android/material/R$styleable;->MaterialCardView_checkedIconSize:I
  .line 194
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
  .line 193
    invoke-virtual { p0, v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIconSize(I)V
  .line 195
    sget v0, Lcom/google/android/material/R$styleable;->MaterialCardView_checkedIconMargin:I
  .line 196
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
  .line 195
    invoke-virtual { p0, v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCheckedIconMargin(I)V
  .line 197
    sget v0, Lcom/google/android/material/R$styleable;->MaterialCardView_checkedIconGravity:I
    const v1, 8388661
  .line 198
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getInteger(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconGravity:I
  .line 201
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
  .line 203
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$styleable;->MaterialCardView_rippleColor:I
  .line 202
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleColor:Landroid/content/res/ColorStateList;
    if-nez v0, :L1
  .line 205
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    sget v1, Landroidx/appcompat/R$attr;->colorControlHighlight:I
  .line 207
    invoke-static { v0, v1 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;I)I
    move-result v0
  .line 206
    invoke-static { v0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleColor:Landroid/content/res/ColorStateList;
  :L1
  .line 211
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
  .line 213
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$styleable;->MaterialCardView_cardForegroundColor:I
  .line 212
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p1
  .line 217
    invoke-virtual { p0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setCardForegroundColor(Landroid/content/res/ColorStateList;)V
  .line 219
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateRippleColor()V
  .line 220
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateElevation()V
  .line 221
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateStroke()V
  .line 223
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { p0, v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->insetDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/card/MaterialCardView;->setBackgroundInternal(Landroid/graphics/drawable/Drawable;)V
  .line 225
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->shouldUseClickableForeground()Z
    move-result p1
    if-eqz p1, :L2
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getClickableForeground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    goto :L3
  :L2
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundContentDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  :L3
    iput-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->fgDrawable:Landroid/graphics/drawable/Drawable;
  .line 226
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-direct { p0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->insetDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/card/MaterialCardView;->setForeground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method recalculateCheckedIconPosition(II)V
  .registers 13
  .line 478
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->clickableForegroundDrawable:Landroid/graphics/drawable/LayerDrawable;
    if-eqz v0, :L12
  .line 481
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getUseCompatPadding()Z
    move-result v0
    if-eqz v0, :L0
  .line 482
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateVerticalBackgroundPadding()F
    move-result v0
    const/high16 v1, 16384
    mul-float/2addr v0, v1
    float-to-double v2, v0
    invoke-static { v2, v3 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v2
    double-to-int v0, v2
  .line 483
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateHorizontalBackgroundPadding()F
    move-result v2
    mul-float/2addr v2, v1
    float-to-double v1, v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v1
    double-to-int v1, v1
    goto :L1
  :L0
    const/4 v0, 0
    move v1, v0
  :L1
  .line 487
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->isCheckedIconEnd()Z
    move-result v2
    if-eqz v2, :L2
  .line 488
    iget v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconMargin:I
    sub-int v2, p1, v2
    iget v3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconSize:I
    sub-int/2addr v2, v3
    sub-int/2addr v2, v1
    goto :L3
  :L2
  .line 489
    iget v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconMargin:I
  :L3
  .line 491
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->isCheckedIconBottom()Z
    move-result v3
    if-eqz v3, :L4
  .line 492
    iget v3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconMargin:I
    goto :L5
  :L4
  .line 493
    iget v3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconMargin:I
    sub-int v3, p2, v3
    iget v4, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconSize:I
    sub-int/2addr v3, v4
    sub-int/2addr v3, v0
  :L5
    move v9, v3
  .line 496
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->isCheckedIconEnd()Z
    move-result v3
    if-eqz v3, :L6
  .line 497
    iget p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconMargin:I
    goto :L7
  :L6
  .line 498
    iget v3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconMargin:I
    sub-int/2addr p1, v3
    iget v3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconSize:I
    sub-int/2addr p1, v3
    sub-int/2addr p1, v1
  :L7
  .line 500
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->isCheckedIconBottom()Z
    move-result v1
    if-eqz v1, :L8
  .line 501
    iget v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconMargin:I
    sub-int/2addr p2, v1
    iget v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconSize:I
    sub-int/2addr p2, v1
    sub-int/2addr p2, v0
    goto :L9
  :L8
  .line 502
    iget p2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconMargin:I
  :L9
    move v7, p2
  .line 504
    iget-object p2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { p2 }, Lcom/google/android/material/card/MaterialCardView;->getLayoutDirection()I
    move-result p2
    const/4 v0, 1
    if-ne p2, v0, :L10
    move v6, p1
    move v8, v2
    goto :L11
  :L10
    move v8, p1
    move v6, v2
  :L11
  .line 511
    iget-object v4, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->clickableForegroundDrawable:Landroid/graphics/drawable/LayerDrawable;
    const/4 v5, 2
    invoke-virtual/range { v4 .. v9 }, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V
  :L12
    return-void
.end method

.method setBackgroundOverwritten(Z)V
  .registers 2
  .line 234
    iput-boolean p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->isBackgroundOverwritten:Z
    return-void
.end method

.method setCardBackgroundColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 275
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method setCardForegroundColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 283
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundContentDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-nez p1, :L0
    const/4 p1, 0
  .line 284
    invoke-static { p1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p1
  :L0
  .line 283
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method setCheckable(Z)V
  .registers 2
  .line 410
    iput-boolean p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkable:Z
    return-void
.end method

.method public setChecked(Z)V
  .registers 3
    const/4 v0, 0
  .line 716
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setChecked(ZZ)V
    return-void
.end method

.method public setChecked(ZZ)V
  .registers 4
  .line 720
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIcon:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L5
    if-eqz p2, :L0
  .line 722
    invoke-virtual { p0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->animateCheckedIcon(Z)V
    goto :L5
  :L0
    if-eqz p1, :L1
    const/16 p2, 255
    goto :L2
  :L1
    const/4 p2, 0
  :L2
  .line 724
    invoke-virtual { v0, p2 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
    if-eqz p1, :L3
    const/high16 p1, 16256
    goto :L4
  :L3
    const/4 p1, 0
  :L4
  .line 725
    iput p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedAnimationProgress:F
  :L5
    return-void
.end method

.method setCheckedIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 4
    if-eqz p1, :L0
  .line 446
    invoke-static { p1 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIcon:Landroid/graphics/drawable/Drawable;
  .line 447
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconTint:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  .line 448
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardView;->isChecked()Z
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setChecked(Z)V
    goto :L1
  :L0
  .line 450
    sget-object p1, Lcom/google/android/material/card/MaterialCardViewHelper;->CHECKED_ICON_NONE:Landroid/graphics/drawable/Drawable;
    iput-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIcon:Landroid/graphics/drawable/Drawable;
  :L1
  .line 453
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->clickableForegroundDrawable:Landroid/graphics/drawable/LayerDrawable;
    if-eqz p1, :L2
  .line 454
    sget v0, Lcom/google/android/material/R$id;->mtrl_card_checked_layer_id:I
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIcon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/drawable/LayerDrawable;->setDrawableByLayerId(ILandroid/graphics/drawable/Drawable;)Z
  :L2
    return-void
.end method

.method setCheckedIconGravity(I)V
  .registers 3
  .line 736
    iput p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconGravity:I
  .line 737
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
  .line 738
    invoke-virtual { p1 }, Lcom/google/android/material/card/MaterialCardView;->getMeasuredWidth()I
    move-result p1
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v0 }, Lcom/google/android/material/card/MaterialCardView;->getMeasuredHeight()I
    move-result v0
  .line 737
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->recalculateCheckedIconPosition(II)V
    return-void
.end method

.method setCheckedIconMargin(I)V
  .registers 2
  .line 474
    iput p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconMargin:I
    return-void
.end method

.method setCheckedIconSize(I)V
  .registers 2
  .line 465
    iput p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconSize:I
    return-void
.end method

.method setCheckedIconTint(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 423
    iput-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIconTint:Landroid/content/res/ColorStateList;
  .line 424
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->checkedIcon:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 425
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method setCornerRadius(F)V
  .registers 3
  .line 336
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->withCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 337
    iget-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->fgDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->invalidateSelf()V
  .line 338
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->shouldAddCornerPaddingOutsideCardBackground()Z
    move-result p1
    if-nez p1, :L0
  .line 339
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->shouldAddCornerPaddingInsideCardBackground()Z
    move-result p1
    if-eqz p1, :L1
  :L0
  .line 340
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateContentPadding()V
  :L1
  .line 343
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->shouldAddCornerPaddingOutsideCardBackground()Z
    move-result p1
    if-eqz p1, :L2
  .line 344
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateInsets()V
  :L2
    return-void
.end method

.method setProgress(F)V
  .registers 3
  .line 353
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setInterpolation(F)V
  .line 354
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundContentDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L0
  .line 355
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setInterpolation(F)V
  :L0
  .line 358
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L1
  .line 359
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setInterpolation(F)V
  :L1
    return-void
.end method

.method setRippleColor(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 418
    iput-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->rippleColor:Landroid/content/res/ColorStateList;
  .line 419
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateRippleColor()V
    return-void
.end method

.method setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 4
  .line 529
    iput-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
  .line 530
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 531
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->isRoundRect()Z
    move-result v1
    xor-int/lit8 v1, v1, 1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShadowBitmapDrawingEnable(Z)V
  .line 532
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundContentDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L0
  .line 533
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  :L0
  .line 536
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundShapeDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L1
  .line 537
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  :L1
    return-void
.end method

.method setStrokeColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 238
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeColor:Landroid/content/res/ColorStateList;
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 242
    iput-object p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeColor:Landroid/content/res/ColorStateList;
  .line 243
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateStroke()V
    return-void
.end method

.method setStrokeWidth(I)V
  .registers 3
  .line 257
    iget v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeWidth:I
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 260
    iput p1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeWidth:I
  .line 261
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateStroke()V
    return-void
.end method

.method setUserContentPadding(IIII)V
  .registers 6
  .line 292
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->userContentPadding:Landroid/graphics/Rect;
    invoke-virtual { v0, p1, p2, p3, p4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 293
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateContentPadding()V
    return-void
.end method

.method updateClickable()V
  .registers 3
  .line 302
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->fgDrawable:Landroid/graphics/drawable/Drawable;
  .line 304
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->shouldUseClickableForeground()Z
    move-result v1
    if-eqz v1, :L0
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getClickableForeground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    goto :L1
  :L0
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundContentDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  :L1
    iput-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->fgDrawable:Landroid/graphics/drawable/Drawable;
    if-eq v0, v1, :L2
  .line 306
    invoke-direct { p0, v1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->updateInsetForeground(Landroid/graphics/drawable/Drawable;)V
  :L2
    return-void
.end method

.method updateContentPadding()V
  .registers 7
  .line 393
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->shouldAddCornerPaddingInsideCardBackground()Z
    move-result v0
    if-nez v0, :L1
  .line 394
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->shouldAddCornerPaddingOutsideCardBackground()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
  .line 399
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->calculateActualCornerPadding()F
    move-result v0
  :L2
  .line 400
    invoke-direct { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->getParentCardViewCalculatedCornerPadding()F
    move-result v1
    sub-float/2addr v0, v1
    float-to-int v0, v0
  .line 402
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->userContentPadding:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    add-int/2addr v2, v0
    iget-object v3, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->userContentPadding:Landroid/graphics/Rect;
    iget v3, v3, Landroid/graphics/Rect;->top:I
    add-int/2addr v3, v0
    iget-object v4, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->userContentPadding:Landroid/graphics/Rect;
    iget v4, v4, Landroid/graphics/Rect;->right:I
    add-int/2addr v4, v0
    iget-object v5, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->userContentPadding:Landroid/graphics/Rect;
    iget v5, v5, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v5, v0
    invoke-virtual { v1, v2, v3, v4, v5 }, Lcom/google/android/material/card/MaterialCardView;->setAncestorContentPadding(IIII)V
    return-void
.end method

.method updateElevation()V
  .registers 3
  .line 369
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    invoke-virtual { v1 }, Lcom/google/android/material/card/MaterialCardView;->getCardElevation()F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setElevation(F)V
    return-void
.end method

.method updateInsets()V
  .registers 3
  .line 374
    invoke-virtual { p0 }, Lcom/google/android/material/card/MaterialCardViewHelper;->isBackgroundOverwritten()Z
    move-result v0
    if-nez v0, :L0
  .line 375
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->bgDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { p0, v1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->insetDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/card/MaterialCardView;->setBackgroundInternal(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 377
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->materialCardView:Lcom/google/android/material/card/MaterialCardView;
    iget-object v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->fgDrawable:Landroid/graphics/drawable/Drawable;
    invoke-direct { p0, v1 }, Lcom/google/android/material/card/MaterialCardViewHelper;->insetDrawable(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/card/MaterialCardView;->setForeground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method updateStroke()V
  .registers 4
  .line 381
    iget-object v0, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->foregroundContentDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v1, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeWidth:I
    int-to-float v1, v1
    iget-object v2, p0, Lcom/google/android/material/card/MaterialCardViewHelper;->strokeColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStroke(FLandroid/content/res/ColorStateList;)V
    return-void
.end method
