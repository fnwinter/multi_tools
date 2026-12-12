.class public Lcom/google/android/material/chip/Chip;
.super Landroidx/appcompat/widget/AppCompatCheckBox;
.implements Lcom/google/android/material/chip/ChipDrawable$Delegate;
.implements Lcom/google/android/material/shape/Shapeable;
.implements Lcom/google/android/material/internal/MaterialCheckable;
.source "Chip.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/chip/Chip$ChipTouchHelper;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroidx/appcompat/widget/AppCompatCheckBox;",
    "Lcom/google/android/material/chip/ChipDrawable$Delegate;",
    "Lcom/google/android/material/shape/Shapeable;",
    "Lcom/google/android/material/internal/MaterialCheckable<",
    "Lcom/google/android/material/chip/Chip;",
    ">;"
  }
.end annotation

.field private final static BUTTON_ACCESSIBILITY_CLASS_NAME:Ljava/lang/String; = "android.widget.Button"

.field private final static CHECKABLE_STATE_SET:[I

.field private final static CHIP_BODY_VIRTUAL_ID:I = 0

.field private final static CLOSE_ICON_VIRTUAL_ID:I = 1

.field private final static DEF_STYLE_RES:I = 0

.field private final static EMPTY_BOUNDS:Landroid/graphics/Rect;

.field private final static GENERIC_VIEW_ACCESSIBILITY_CLASS_NAME:Ljava/lang/String; = "android.view.View"

.field private final static NAMESPACE_ANDROID:Ljava/lang/String; = "http://schemas.android.com/apk/res/android"

.field private final static RADIO_BUTTON_ACCESSIBILITY_CLASS_NAME:Ljava/lang/String; = "android.widget.RadioButton"

.field private final static SELECTED_STATE:[I

.field private final static TAG:Ljava/lang/String; = "Chip"

.field private accessibilityClassName:Ljava/lang/CharSequence;

.field private chipDrawable:Lcom/google/android/material/chip/ChipDrawable;

.field private closeIconFocused:Z

.field private closeIconHovered:Z

.field private closeIconPressed:Z

.field private deferredCheckedValue:Z

.field private ensureMinTouchTargetSize:Z

.field private final fontCallback:Lcom/google/android/material/resources/TextAppearanceFontCallback;

.field private insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;

.field private lastLayoutDirection:I

.field private minTouchTargetSize:I

.field private onCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private onCheckedChangeListenerInternal:Lcom/google/android/material/internal/MaterialCheckable$OnCheckedChangeListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/android/material/internal/MaterialCheckable$OnCheckedChangeListener<",
      "Lcom/google/android/material/chip/Chip;",
      ">;"
    }
  .end annotation
.end field

.field private onCloseIconClickListener:Landroid/view/View$OnClickListener;

.field private final rect:Landroid/graphics/Rect;

.field private final rectF:Landroid/graphics/RectF;

.field private ripple:Landroid/graphics/drawable/RippleDrawable;

.field private final touchHelper:Lcom/google/android/material/chip/Chip$ChipTouchHelper;

.field private touchHelperEnabled:Z

.method static constructor <clinit>()V
  .registers 1
  .line 140
    sget v0, Lcom/google/android/material/R$style;->Widget_MaterialComponents_Chip_Action:I
    sput v0, Lcom/google/android/material/chip/Chip;->DEF_STYLE_RES:I
  .line 144
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    sput-object v0, Lcom/google/android/material/chip/Chip;->EMPTY_BOUNDS:Landroid/graphics/Rect;
    const v0, 16842913
  .line 146
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/chip/Chip;->SELECTED_STATE:[I
    const v0, 16842911
  .line 147
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/chip/Chip;->CHECKABLE_STATE_SET:[I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 195
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/chip/Chip;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 199
    sget v0, Lcom/google/android/material/R$attr;->chipStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/chip/Chip;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 10
  .line 203
    sget v4, Lcom/google/android/material/chip/Chip;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v4 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/widget/AppCompatCheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 178
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/chip/Chip;->rect:Landroid/graphics/Rect;
  .line 179
    new-instance p1, Landroid/graphics/RectF;
    invoke-direct { p1 }, Landroid/graphics/RectF;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/chip/Chip;->rectF:Landroid/graphics/RectF;
  .line 180
    new-instance p1, Lcom/google/android/material/chip/Chip$1;
    invoke-direct { p1, p0 }, Lcom/google/android/material/chip/Chip$1;-><init>(Lcom/google/android/material/chip/Chip;)V
    iput-object p1, p0, Lcom/google/android/material/chip/Chip;->fontCallback:Lcom/google/android/material/resources/TextAppearanceFontCallback;
  .line 205
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 207
    invoke-direct { p0, p2 }, Lcom/google/android/material/chip/Chip;->validateAttributes(Landroid/util/AttributeSet;)V
  .line 209
    invoke-static { v0, p2, p3, v4 }, Lcom/google/android/material/chip/ChipDrawable;->createFromAttributes(Landroid/content/Context;Landroid/util/AttributeSet;II)Lcom/google/android/material/chip/ChipDrawable;
    move-result-object p1
  .line 211
    invoke-direct { p0, v0, p2, p3 }, Lcom/google/android/material/chip/Chip;->initMinTouchTarget(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 212
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setChipDrawable(Lcom/google/android/material/chip/ChipDrawable;)V
  .line 213
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getElevation()F
    move-result v1
    invoke-virtual { p1, v1 }, Lcom/google/android/material/chip/ChipDrawable;->setElevation(F)V
  .line 214
    sget-object v2, Lcom/google/android/material/R$styleable;->Chip:[I
    const/4 v1, 0
    new-array v5, v1, [I
    move-object v1, p2
    move v3, p3
  .line 215
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 227
    sget p3, Lcom/google/android/material/R$styleable;->Chip_shapeAppearance:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
  .line 228
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 230
    new-instance p2, Lcom/google/android/material/chip/Chip$ChipTouchHelper;
    invoke-direct { p2, p0, p0 }, Lcom/google/android/material/chip/Chip$ChipTouchHelper;-><init>(Lcom/google/android/material/chip/Chip;Lcom/google/android/material/chip/Chip;)V
    iput-object p2, p0, Lcom/google/android/material/chip/Chip;->touchHelper:Lcom/google/android/material/chip/Chip$ChipTouchHelper;
  .line 231
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateAccessibilityDelegate()V
    if-nez p3, :L0
  .line 233
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->initOutlineProvider()V
  :L0
  .line 236
    iget-boolean p2, p0, Lcom/google/android/material/chip/Chip;->deferredCheckedValue:Z
    invoke-virtual { p0, p2 }, Lcom/google/android/material/chip/Chip;->setChecked(Z)V
  .line 237
    invoke-virtual { p1 }, Lcom/google/android/material/chip/ChipDrawable;->getText()Ljava/lang/CharSequence;
    move-result-object p2
    invoke-virtual { p0, p2 }, Lcom/google/android/material/chip/Chip;->setText(Ljava/lang/CharSequence;)V
  .line 238
    invoke-virtual { p1 }, Lcom/google/android/material/chip/ChipDrawable;->getEllipsize()Landroid/text/TextUtils$TruncateAt;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 240
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateTextPaintDrawState()V
  .line 243
    iget-object p1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    invoke-virtual { p1 }, Lcom/google/android/material/chip/ChipDrawable;->shouldDrawText()Z
    move-result p1
    if-nez p1, :L1
    const/4 p1, 1
  .line 244
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setLines(I)V
  .line 245
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setHorizontallyScrolling(Z)V
  :L1
    const p1, 8388627
  .line 249
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setGravity(I)V
  .line 251
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updatePaddingInternal()V
  .line 252
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->shouldEnsureMinTouchTargetSize()Z
    move-result p1
    if-eqz p1, :L2
  .line 253
    iget p1, p0, Lcom/google/android/material/chip/Chip;->minTouchTargetSize:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setMinHeight(I)V
  :L2
  .line 255
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getLayoutDirection()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/chip/Chip;->lastLayoutDirection:I
  .line 257
    new-instance p1, Lcom/google/android/material/chip/Chip$$ExternalSyntheticLambda0;
    invoke-direct { p1, p0 }, Lcom/google/android/material/chip/Chip$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/chip/Chip;)V
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/chip/Chip;)Lcom/google/android/material/chip/ChipDrawable;
  .registers 1
  .line 135
    iget-object p0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    return-object p0
.end method

.method static synthetic access$100(Lcom/google/android/material/chip/Chip;)Z
  .registers 1
  .line 135
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->hasCloseIcon()Z
    move-result p0
    return p0
.end method

.method static synthetic access$200(Lcom/google/android/material/chip/Chip;)Landroid/graphics/RectF;
  .registers 1
  .line 135
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->getCloseIconTouchBounds()Landroid/graphics/RectF;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$300(Lcom/google/android/material/chip/Chip;)Landroid/view/View$OnClickListener;
  .registers 1
  .line 135
    iget-object p0, p0, Lcom/google/android/material/chip/Chip;->onCloseIconClickListener:Landroid/view/View$OnClickListener;
    return-object p0
.end method

.method static synthetic access$400(Lcom/google/android/material/chip/Chip;)Z
  .registers 1
  .line 135
    iget-boolean p0, p0, Lcom/google/android/material/chip/Chip;->closeIconFocused:Z
    return p0
.end method

.method static synthetic access$402(Lcom/google/android/material/chip/Chip;Z)Z
  .registers 2
  .line 135
    iput-boolean p1, p0, Lcom/google/android/material/chip/Chip;->closeIconFocused:Z
    return p1
.end method

.method static synthetic access$500(Lcom/google/android/material/chip/Chip;)Landroid/graphics/Rect;
  .registers 1
  .line 135
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->getCloseIconTouchBoundsInt()Landroid/graphics/Rect;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$600()Landroid/graphics/Rect;
  .registers 1
  .line 135
    sget-object v0, Lcom/google/android/material/chip/Chip;->EMPTY_BOUNDS:Landroid/graphics/Rect;
    return-object v0
.end method

.method private applyChipDrawable(Lcom/google/android/material/chip/ChipDrawable;)V
  .registers 2
  .line 476
    invoke-virtual { p1, p0 }, Lcom/google/android/material/chip/ChipDrawable;->setDelegate(Lcom/google/android/material/chip/ChipDrawable$Delegate;)V
    return-void
.end method

.method private createCloseIconDrawableState()[I
  .registers 4
  .line 876
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isEnabled()Z
    move-result v0
  .line 879
    iget-boolean v1, p0, Lcom/google/android/material/chip/Chip;->closeIconFocused:Z
    if-eqz v1, :L0
    add-int/lit8 v0, v0, 1
  :L0
  .line 882
    iget-boolean v1, p0, Lcom/google/android/material/chip/Chip;->closeIconHovered:Z
    if-eqz v1, :L1
    add-int/lit8 v0, v0, 1
  :L1
  .line 885
    iget-boolean v1, p0, Lcom/google/android/material/chip/Chip;->closeIconPressed:Z
    if-eqz v1, :L2
    add-int/lit8 v0, v0, 1
  :L2
  .line 888
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isChecked()Z
    move-result v1
    if-eqz v1, :L3
    add-int/lit8 v0, v0, 1
  :L3
  .line 892
    new-array v0, v0, [I
  .line 895
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isEnabled()Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L4
    const v1, 16842910
  .line 896
    aput v1, v0, v2
    const/4 v2, 1
  :L4
  .line 899
    iget-boolean v1, p0, Lcom/google/android/material/chip/Chip;->closeIconFocused:Z
    if-eqz v1, :L5
    const v1, 16842908
  .line 900
    aput v1, v0, v2
    add-int/lit8 v2, v2, 1
  :L5
  .line 903
    iget-boolean v1, p0, Lcom/google/android/material/chip/Chip;->closeIconHovered:Z
    if-eqz v1, :L6
    const v1, 16843623
  .line 904
    aput v1, v0, v2
    add-int/lit8 v2, v2, 1
  :L6
  .line 907
    iget-boolean v1, p0, Lcom/google/android/material/chip/Chip;->closeIconPressed:Z
    if-eqz v1, :L7
    const v1, 16842919
  .line 908
    aput v1, v0, v2
    add-int/lit8 v2, v2, 1
  :L7
  .line 911
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isChecked()Z
    move-result v1
    if-eqz v1, :L8
    const v1, 16842913
  .line 912
    aput v1, v0, v2
  :L8
    return-object v0
.end method

.method private getCloseIconTouchBounds()Landroid/graphics/RectF;
  .registers 3
  .line 924
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->rectF:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->setEmpty()V
  .line 926
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->hasCloseIcon()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->onCloseIconClickListener:Landroid/view/View$OnClickListener;
    if-eqz v0, :L0
  .line 928
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    iget-object v1, p0, Lcom/google/android/material/chip/Chip;->rectF:Landroid/graphics/RectF;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/chip/ChipDrawable;->getCloseIconTouchBounds(Landroid/graphics/RectF;)V
  :L0
  .line 931
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->rectF:Landroid/graphics/RectF;
    return-object v0
.end method

.method private getCloseIconTouchBoundsInt()Landroid/graphics/Rect;
  .registers 6
  .line 936
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->getCloseIconTouchBounds()Landroid/graphics/RectF;
    move-result-object v0
  .line 937
    iget-object v1, p0, Lcom/google/android/material/chip/Chip;->rect:Landroid/graphics/Rect;
    iget v2, v0, Landroid/graphics/RectF;->left:F
    float-to-int v2, v2
    iget v3, v0, Landroid/graphics/RectF;->top:F
    float-to-int v3, v3
    iget v4, v0, Landroid/graphics/RectF;->right:F
    float-to-int v4, v4
    iget v0, v0, Landroid/graphics/RectF;->bottom:F
    float-to-int v0, v0
    invoke-virtual { v1, v2, v3, v4, v0 }, Landroid/graphics/Rect;->set(IIII)V
  .line 938
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->rect:Landroid/graphics/Rect;
    return-object v0
.end method

.method private getTextAppearance()Lcom/google/android/material/resources/TextAppearance;
  .registers 2
  .line 1383
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getTextAppearance()Lcom/google/android/material/resources/TextAppearance;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method private hasCloseIcon()Z
  .registers 2
  .line 919
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getCloseIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private initMinTouchTarget(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 11
  .line 321
    sget-object v2, Lcom/google/android/material/R$styleable;->Chip:[I
    sget v4, Lcom/google/android/material/chip/Chip;->DEF_STYLE_RES:I
    const/4 v6, 0
    new-array v5, v6, [I
    move-object v0, p1
    move-object v1, p2
    move v3, p3
  .line 322
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 328
    sget p3, Lcom/google/android/material/R$styleable;->Chip_ensureMinTouchTargetSize:I
    invoke-virtual { p2, p3, v6 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p3
    iput-boolean p3, p0, Lcom/google/android/material/chip/Chip;->ensureMinTouchTargetSize:Z
  .line 330
    invoke-static { p1 }, Lcom/google/android/material/resources/MaterialAttributes;->resolveMinimumAccessibleTouchTarget(Landroid/content/Context;)I
    move-result p1
    int-to-float p1, p1
  .line 331
    sget p3, Lcom/google/android/material/R$styleable;->Chip_chipMinTouchTargetSize:I
  .line 334
    invoke-virtual { p2, p3, p1 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p1
    float-to-double v0, p1
  .line 333
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int p1, v0
    iput p1, p0, Lcom/google/android/material/chip/Chip;->minTouchTargetSize:I
  .line 336
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method private initOutlineProvider()V
  .registers 2
  .line 413
    new-instance v0, Lcom/google/android/material/chip/Chip$2;
    invoke-direct { v0, p0 }, Lcom/google/android/material/chip/Chip$2;-><init>(Lcom/google/android/material/chip/Chip;)V
    invoke-virtual { p0, v0 }, Lcom/google/android/material/chip/Chip;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
    return-void
.end method

.method private insetChipBackgroundDrawable(IIII)V
  .registers 12
  .line 2344
    new-instance v6, Landroid/graphics/drawable/InsetDrawable;
    iget-object v1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    move-object v0, v6
    move v2, p1
    move v3, p2
    move v4, p3
    move v5, p4
    invoke-direct/range { v0 .. v5 }, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V
    iput-object v6, p0, Lcom/google/android/material/chip/Chip;->insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;
    return-void
.end method

.method private removeBackgroundInset()V
  .registers 2
  .line 2334
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;
    if-eqz v0, :L0
    const/4 v0, 0
  .line 2335
    iput-object v0, p0, Lcom/google/android/material/chip/Chip;->insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;
    const/4 v0, 0
  .line 2336
    invoke-virtual { p0, v0 }, Lcom/google/android/material/chip/Chip;->setMinWidth(I)V
  .line 2337
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getChipMinHeight()F
    move-result v0
    float-to-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/chip/Chip;->setMinHeight(I)V
  .line 2338
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateBackgroundDrawable()V
  :L0
    return-void
.end method

.method private setCloseIconHovered(Z)V
  .registers 3
  .line 852
    iget-boolean v0, p0, Lcom/google/android/material/chip/Chip;->closeIconHovered:Z
    if-eq v0, p1, :L0
  .line 853
    iput-boolean p1, p0, Lcom/google/android/material/chip/Chip;->closeIconHovered:Z
  .line 854
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->refreshDrawableState()V
  :L0
    return-void
.end method

.method private setCloseIconPressed(Z)V
  .registers 3
  .line 845
    iget-boolean v0, p0, Lcom/google/android/material/chip/Chip;->closeIconPressed:Z
    if-eq v0, p1, :L0
  .line 846
    iput-boolean p1, p0, Lcom/google/android/material/chip/Chip;->closeIconPressed:Z
  .line 847
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->refreshDrawableState()V
  :L0
    return-void
.end method

.method private unapplyChipDrawable(Lcom/google/android/material/chip/ChipDrawable;)V
  .registers 3
    if-eqz p1, :L0
    const/4 v0, 0
  .line 471
    invoke-virtual { p1, v0 }, Lcom/google/android/material/chip/ChipDrawable;->setDelegate(Lcom/google/android/material/chip/ChipDrawable$Delegate;)V
  :L0
    return-void
.end method

.method private updateAccessibilityDelegate()V
  .registers 2
  .line 309
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->hasCloseIcon()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isCloseIconVisible()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->onCloseIconClickListener:Landroid/view/View$OnClickListener;
    if-eqz v0, :L0
  .line 310
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->touchHelper:Lcom/google/android/material/chip/Chip$ChipTouchHelper;
    invoke-static { p0, v0 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
    const/4 v0, 1
  .line 311
    iput-boolean v0, p0, Lcom/google/android/material/chip/Chip;->touchHelperEnabled:Z
    goto :L1
  :L0
    const/4 v0, 0
  .line 314
    invoke-static { p0, v0 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
    const/4 v0, 0
  .line 315
    iput-boolean v0, p0, Lcom/google/android/material/chip/Chip;->touchHelperEnabled:Z
  :L1
    return-void
.end method

.method private updateBackgroundDrawable()V
  .registers 1
  .line 445
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateFrameworkRippleBackground()V
    return-void
.end method

.method private updateFrameworkRippleBackground()V
  .registers 5
  .line 458
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;
    iget-object v1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
  .line 460
    invoke-virtual { v1 }, Lcom/google/android/material/chip/ChipDrawable;->getRippleColor()Landroid/content/res/ColorStateList;
    move-result-object v1
    invoke-static { v1 }, Lcom/google/android/material/ripple/RippleUtils;->sanitizeRippleDrawableColor(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;
    move-result-object v1
  .line 461
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getBackgroundDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    const/4 v3, 0
    invoke-direct { v0, v1, v2, v3 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    iput-object v0, p0, Lcom/google/android/material/chip/Chip;->ripple:Landroid/graphics/drawable/RippleDrawable;
  .line 463
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/google/android/material/chip/ChipDrawable;->setUseCompatRipple(Z)V
  .line 465
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->ripple:Landroid/graphics/drawable/RippleDrawable;
    invoke-virtual { p0, v0 }, Lcom/google/android/material/chip/Chip;->setBackground(Landroid/graphics/drawable/Drawable;)V
  .line 466
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updatePaddingInternal()V
    return-void
.end method

.method private updatePaddingInternal()V
  .registers 5
  .line 344
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-nez v0, :L0
    goto :L2
  :L0
  .line 349
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipEndPadding()F
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
  .line 350
    invoke-virtual { v1 }, Lcom/google/android/material/chip/ChipDrawable;->getTextEndPadding()F
    move-result v1
    add-float/2addr v0, v1
    iget-object v1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
  .line 351
    invoke-virtual { v1 }, Lcom/google/android/material/chip/ChipDrawable;->calculateCloseIconWidth()F
    move-result v1
    add-float/2addr v0, v1
    float-to-int v0, v0
  .line 352
    iget-object v1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
  .line 354
    invoke-virtual { v1 }, Lcom/google/android/material/chip/ChipDrawable;->getChipStartPadding()F
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
  .line 355
    invoke-virtual { v2 }, Lcom/google/android/material/chip/ChipDrawable;->getTextStartPadding()F
    move-result v2
    add-float/2addr v1, v2
    iget-object v2, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
  .line 356
    invoke-virtual { v2 }, Lcom/google/android/material/chip/ChipDrawable;->calculateChipIconWidth()F
    move-result v2
    add-float/2addr v1, v2
    float-to-int v1, v1
  .line 357
    iget-object v2, p0, Lcom/google/android/material/chip/Chip;->insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;
    if-eqz v2, :L1
  .line 358
    new-instance v2, Landroid/graphics/Rect;
    invoke-direct { v2 }, Landroid/graphics/Rect;-><init>()V
  .line 359
    iget-object v3, p0, Lcom/google/android/material/chip/Chip;->insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;
    invoke-virtual { v3, v2 }, Landroid/graphics/drawable/InsetDrawable;->getPadding(Landroid/graphics/Rect;)Z
  .line 360
    iget v3, v2, Landroid/graphics/Rect;->left:I
    add-int/2addr v1, v3
  .line 361
    iget v2, v2, Landroid/graphics/Rect;->right:I
    add-int/2addr v0, v2
  :L1
  .line 364
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getPaddingTop()I
    move-result v2
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getPaddingBottom()I
    move-result v3
    invoke-virtual { p0, v1, v2, v0, v3 }, Lcom/google/android/material/chip/Chip;->setPaddingRelative(IIII)V
  :L2
    return-void
.end method

.method private updateTextPaintDrawState()V
  .registers 5
  .line 1371
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getPaint()Landroid/text/TextPaint;
    move-result-object v0
  .line 1372
    iget-object v1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v1, :L0
  .line 1373
    invoke-virtual { v1 }, Lcom/google/android/material/chip/ChipDrawable;->getState()[I
    move-result-object v1
    iput-object v1, v0, Landroid/text/TextPaint;->drawableState:[I
  :L0
  .line 1375
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->getTextAppearance()Lcom/google/android/material/resources/TextAppearance;
    move-result-object v1
    if-eqz v1, :L1
  .line 1377
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getContext()Landroid/content/Context;
    move-result-object v2
    iget-object v3, p0, Lcom/google/android/material/chip/Chip;->fontCallback:Lcom/google/android/material/resources/TextAppearanceFontCallback;
    invoke-virtual { v1, v2, v0, v3 }, Lcom/google/android/material/resources/TextAppearance;->updateDrawState(Landroid/content/Context;Landroid/text/TextPaint;Lcom/google/android/material/resources/TextAppearanceFontCallback;)V
  :L1
    return-void
.end method

.method private validateAttributes(Landroid/util/AttributeSet;)V
  .registers 6
    if-nez p1, :L0
    return-void
  :L0
  .line 383
    const-string v0, "background"
    const-string v1, "http://schemas.android.com/apk/res/android"
    invoke-interface { p1, v1, v0 }, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v2, "Chip"
    if-eqz v0, :L1
  .line 384
    const-string v0, "Do not set the background; Chip manages its own background drawable."
    invoke-static { v2, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L1
  .line 386
    const-string v0, "drawableLeft"
    invoke-interface { p1, v1, v0 }, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L7
  .line 389
    const-string v0, "drawableStart"
    invoke-interface { p1, v1, v0 }, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L6
  .line 392
    const-string v0, "drawableEnd"
    invoke-interface { p1, v1, v0 }, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v3, "Please set end drawable using R.attr#closeIcon."
    if-nez v0, :L5
  .line 395
    const-string v0, "drawableRight"
    invoke-interface { p1, v1, v0 }, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L4
  .line 398
    const-string v0, "singleLine"
    const/4 v3, 1
    invoke-interface { p1, v1, v0, v3 }, Landroid/util/AttributeSet;->getAttributeBooleanValue(Ljava/lang/String;Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :L3
    const-string v0, "lines"
  .line 399
    invoke-interface { p1, v1, v0, v3 }, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I
    move-result v0
    if-ne v0, v3, :L3
    const-string v0, "minLines"
  .line 400
    invoke-interface { p1, v1, v0, v3 }, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I
    move-result v0
    if-ne v0, v3, :L3
    const-string v0, "maxLines"
  .line 401
    invoke-interface { p1, v1, v0, v3 }, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I
    move-result v0
    if-ne v0, v3, :L3
  .line 405
    const-string v0, "gravity"
    const v3, 8388627
    invoke-interface { p1, v1, v0, v3 }, Landroid/util/AttributeSet;->getAttributeIntValue(Ljava/lang/String;Ljava/lang/String;I)I
    move-result p1
    if-eq p1, v3, :L2
  .line 408
    const-string p1, "Chip text must be vertically center and start aligned"
    invoke-static { v2, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L2
    return-void
  :L3
  .line 402
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Chip does not support multi-line text"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
  .line 396
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    invoke-direct { p1, v3 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
  .line 393
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    invoke-direct { p1, v3 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
  :L6
  .line 390
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Please set start drawable using R.attr#chipIcon."
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
  :L7
  .line 387
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Please set left drawable using R.attr#chipIcon."
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method protected dispatchHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .line 799
    iget-boolean v0, p0, Lcom/google/android/material/chip/Chip;->touchHelperEnabled:Z
    if-nez v0, :L0
  .line 800
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L0
  .line 802
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->touchHelper:Lcom/google/android/material/chip/Chip$ChipTouchHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    if-nez v0, :L2
  .line 803
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->dispatchHoverEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-eqz p1, :L1
    goto :L2
  :L1
    const/4 p1, 0
    goto :L3
  :L2
    const/4 p1, 1
  :L3
    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
  .registers 4
  .line 808
    iget-boolean v0, p0, Lcom/google/android/material/chip/Chip;->touchHelperEnabled:Z
    if-nez v0, :L0
  .line 809
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result p1
    return p1
  :L0
  .line 811
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->touchHelper:Lcom/google/android/material/chip/Chip$ChipTouchHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result v0
    if-eqz v0, :L1
  .line 818
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->touchHelper:Lcom/google/android/material/chip/Chip$ChipTouchHelper;
  .line 819
    invoke-virtual { v0 }, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->getKeyboardFocusedVirtualViewId()I
    move-result v0
    const/high16 v1, -32768
    if-eq v0, v1, :L1
    const/4 p1, 1
    return p1
  :L1
  .line 822
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method protected drawableStateChanged()V
  .registers 3
  .line 860
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatCheckBox;->drawableStateChanged()V
  .line 864
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->isCloseIconStateful()Z
    move-result v0
    if-eqz v0, :L0
  .line 865
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->createCloseIconDrawableState()[I
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconState([I)Z
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-eqz v0, :L2
  .line 869
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->invalidate()V
  :L2
    return-void
.end method

.method public ensureAccessibleTouchTarget(I)Z
  .registers 7
  .line 2258
    iput p1, p0, Lcom/google/android/material/chip/Chip;->minTouchTargetSize:I
  .line 2259
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->shouldEnsureMinTouchTargetSize()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L2
  .line 2260
    iget-object p1, p0, Lcom/google/android/material/chip/Chip;->insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;
    if-eqz p1, :L0
  .line 2261
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->removeBackgroundInset()V
    goto :L1
  :L0
  .line 2263
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateBackgroundDrawable()V
  :L1
    return v1
  :L2
  .line 2268
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getIntrinsicHeight()I
    move-result v0
    sub-int v0, p1, v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 2269
    iget-object v2, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    invoke-virtual { v2 }, Lcom/google/android/material/chip/ChipDrawable;->getIntrinsicWidth()I
    move-result v2
    sub-int v2, p1, v2
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
    if-gtz v2, :L5
    if-gtz v0, :L5
  .line 2272
    iget-object p1, p0, Lcom/google/android/material/chip/Chip;->insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;
    if-eqz p1, :L3
  .line 2273
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->removeBackgroundInset()V
    goto :L4
  :L3
  .line 2275
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateBackgroundDrawable()V
  :L4
    return v1
  :L5
    if-lez v2, :L6
  .line 2280
    div-int/lit8 v2, v2, 2
    goto :L7
  :L6
    move v2, v1
  :L7
    if-lez v0, :L8
  .line 2281
    div-int/lit8 v1, v0, 2
  :L8
  .line 2283
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;
    const/4 v3, 1
    if-eqz v0, :L9
  .line 2284
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
  .line 2285
    iget-object v4, p0, Lcom/google/android/material/chip/Chip;->insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;
    invoke-virtual { v4, v0 }, Landroid/graphics/drawable/InsetDrawable;->getPadding(Landroid/graphics/Rect;)Z
  .line 2286
    iget v4, v0, Landroid/graphics/Rect;->top:I
    if-ne v4, v1, :L9
    iget v4, v0, Landroid/graphics/Rect;->bottom:I
    if-ne v4, v1, :L9
    iget v4, v0, Landroid/graphics/Rect;->left:I
    if-ne v4, v2, :L9
    iget v0, v0, Landroid/graphics/Rect;->right:I
    if-ne v0, v2, :L9
  .line 2290
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateBackgroundDrawable()V
    return v3
  :L9
  .line 2294
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getMinHeight()I
    move-result v0
    if-eq v0, p1, :L10
  .line 2295
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setMinHeight(I)V
  :L10
  .line 2297
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getMinWidth()I
    move-result v0
    if-eq v0, p1, :L11
  .line 2298
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setMinWidth(I)V
  :L11
  .line 2300
    invoke-direct { p0, v2, v1, v2, v1 }, Lcom/google/android/material/chip/Chip;->insetChipBackgroundDrawable(IIII)V
  .line 2301
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateBackgroundDrawable()V
    return v3
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
  .registers 4
  .line 2317
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->accessibilityClassName:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L0
  .line 2318
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->accessibilityClassName:Ljava/lang/CharSequence;
    return-object v0
  :L0
  .line 2319
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isCheckable()Z
    move-result v0
    const-string v1, "android.widget.Button"
    if-eqz v0, :L2
  .line 2320
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 2321
    instance-of v2, v0, Lcom/google/android/material/chip/ChipGroup;
    if-eqz v2, :L1
    check-cast v0, Lcom/google/android/material/chip/ChipGroup;
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipGroup;->isSingleSelection()Z
    move-result v0
    if-eqz v0, :L1
  .line 2322
    const-string v0, "android.widget.RadioButton"
    return-object v0
  :L1
    return-object v1
  :L2
  .line 2326
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isClickable()Z
    move-result v0
    if-eqz v0, :L3
    return-object v1
  :L3
  .line 2329
    const-string v0, "android.view.View"
    return-object v0
.end method

.method public getBackgroundDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 450
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->insetBackgroundDrawable:Landroid/graphics/drawable/InsetDrawable;
    if-nez v0, :L0
  .line 451
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
  :L0
    return-object v0
.end method

.method public getCheckedIcon()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1822
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getCheckedIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getCheckedIconTint()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1857
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getCheckedIconTint()Landroid/content/res/ColorStateList;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getChipBackgroundColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1057
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipBackgroundColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getChipCornerRadius()F
  .registers 3
  .line 1125
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipCornerRadius()F
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(FF)F
    move-result v1
  :L0
    return v1
.end method

.method public getChipDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 428
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    return-object v0
.end method

.method public getChipEndPadding()F
  .registers 2
  .line 2200
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipEndPadding()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getChipIcon()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1446
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getChipIconSize()F
  .registers 2
  .line 1518
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipIconSize()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getChipIconTint()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1481
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipIconTint()Landroid/content/res/ColorStateList;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getChipMinHeight()F
  .registers 2
  .line 1091
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipMinHeight()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getChipStartPadding()F
  .registers 2
  .line 1962
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipStartPadding()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getChipStrokeColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1173
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipStrokeColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getChipStrokeWidth()F
  .registers 2
  .line 1207
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getChipStrokeWidth()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getChipText()Ljava/lang/CharSequence;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1282
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getCloseIcon()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1609
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getCloseIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getCloseIconContentDescription()Ljava/lang/CharSequence;
  .registers 2
  .line 1725
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getCloseIconContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getCloseIconEndPadding()F
  .registers 2
  .line 2166
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getCloseIconEndPadding()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getCloseIconSize()F
  .registers 2
  .line 1680
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getCloseIconSize()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getCloseIconStartPadding()F
  .registers 2
  .line 2132
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getCloseIconStartPadding()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getCloseIconTint()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1646
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getCloseIconTint()Landroid/content/res/ColorStateList;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getEllipsize()Landroid/text/TextUtils$TruncateAt;
  .registers 2
  .line 629
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getEllipsize()Landroid/text/TextUtils$TruncateAt;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getFocusedRect(Landroid/graphics/Rect;)V
  .registers 4
  .line 835
    iget-boolean v0, p0, Lcom/google/android/material/chip/Chip;->touchHelperEnabled:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->touchHelper:Lcom/google/android/material/chip/Chip$ChipTouchHelper;
  .line 836
    invoke-virtual { v0 }, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->getKeyboardFocusedVirtualViewId()I
    move-result v0
    const/4 v1, 1
    if-eq v0, v1, :L0
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->touchHelper:Lcom/google/android/material/chip/Chip$ChipTouchHelper;
  .line 837
    invoke-virtual { v0 }, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->getAccessibilityFocusedVirtualViewId()I
    move-result v0
    if-ne v0, v1, :L1
  :L0
  .line 838
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->getCloseIconTouchBoundsInt()Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V
    goto :L2
  :L1
  .line 840
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->getFocusedRect(Landroid/graphics/Rect;)V
  :L2
    return-void
.end method

.method public getHideMotionSpec()Lcom/google/android/material/animation/MotionSpec;
  .registers 2
  .line 1928
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getHideMotionSpec()Lcom/google/android/material/animation/MotionSpec;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getIconEndPadding()F
  .registers 2
  .line 2030
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getIconEndPadding()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getIconStartPadding()F
  .registers 2
  .line 1996
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getIconStartPadding()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getRippleColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1242
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getRippleColor()Landroid/content/res/ColorStateList;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 2
  .line 1149
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v0
    return-object v0
.end method

.method public getShowMotionSpec()Lcom/google/android/material/animation/MotionSpec;
  .registers 2
  .line 1893
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getShowMotionSpec()Lcom/google/android/material/animation/MotionSpec;
    move-result-object v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public getTextEndPadding()F
  .registers 2
  .line 2098
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getTextEndPadding()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getTextStartPadding()F
  .registers 2
  .line 2064
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->getTextStartPadding()F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isCheckable()Z
  .registers 2
  .line 1735
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->isCheckable()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isCheckedIconEnabled()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1775
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isCheckedIconVisible()Z
    move-result v0
    return v0
.end method

.method public isCheckedIconVisible()Z
  .registers 2
  .line 1769
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->isCheckedIconVisible()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isChipIconEnabled()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1399
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isChipIconVisible()Z
    move-result v0
    return v0
.end method

.method public isChipIconVisible()Z
  .registers 2
  .line 1393
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->isChipIconVisible()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isCloseIconEnabled()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1562
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isCloseIconVisible()Z
    move-result v0
    return v0
.end method

.method public isCloseIconVisible()Z
  .registers 2
  .line 1556
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->isCloseIconVisible()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method synthetic lambda$new$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dchip\u002dChip(Landroid/widget/CompoundButton;Z)V
  .registers 4
  .line 259
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->onCheckedChangeListenerInternal:Lcom/google/android/material/internal/MaterialCheckable$OnCheckedChangeListener;
    if-eqz v0, :L0
  .line 260
    invoke-interface { v0, p0, p2 }, Lcom/google/android/material/internal/MaterialCheckable$OnCheckedChangeListener;->onCheckedChanged(Ljava/lang/Object;Z)V
  :L0
  .line 262
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->onCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    if-eqz v0, :L1
  .line 263
    invoke-interface { v0, p1, p2 }, Landroid/widget/CompoundButton$OnCheckedChangeListener;->onCheckedChanged(Landroid/widget/CompoundButton;Z)V
  :L1
    return-void
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .line 270
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onAttachedToWindow()V
  .line 272
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    invoke-static { p0, v0 }, Lcom/google/android/material/shape/MaterialShapeUtils;->setParentAbsoluteElevation(Landroid/view/View;Lcom/google/android/material/shape/MaterialShapeDrawable;)V
    return-void
.end method

.method public onChipDrawableSizeChange()V
  .registers 2
  .line 688
    iget v0, p0, Lcom/google/android/material/chip/Chip;->minTouchTargetSize:I
    invoke-virtual { p0, v0 }, Lcom/google/android/material/chip/Chip;->ensureAccessibleTouchTarget(I)Z
  .line 689
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->requestLayout()V
  .line 690
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->invalidateOutline()V
    return-void
.end method

.method protected onCreateDrawableState(I)[I
  .registers 3
    add-int/lit8 p1, p1, 2
  .line 481
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onCreateDrawableState(I)[I
    move-result-object p1
  .line 482
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isChecked()Z
    move-result v0
    if-eqz v0, :L0
  .line 483
    sget-object v0, Lcom/google/android/material/chip/Chip;->SELECTED_STATE:[I
    invoke-static { p1, v0 }, Lcom/google/android/material/chip/Chip;->mergeDrawableStates([I[I)[I
  :L0
  .line 485
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isCheckable()Z
    move-result v0
    if-eqz v0, :L1
  .line 486
    sget-object v0, Lcom/google/android/material/chip/Chip;->CHECKABLE_STATE_SET:[I
    invoke-static { p1, v0 }, Lcom/google/android/material/chip/Chip;->mergeDrawableStates([I[I)[I
  :L1
    return-object p1
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
  .registers 5
  .line 827
    invoke-super { p0, p1, p2, p3 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onFocusChanged(ZILandroid/graphics/Rect;)V
  .line 828
    iget-boolean v0, p0, Lcom/google/android/material/chip/Chip;->touchHelperEnabled:Z
    if-eqz v0, :L0
  .line 829
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->touchHelper:Lcom/google/android/material/chip/Chip$ChipTouchHelper;
    invoke-virtual { v0, p1, p2, p3 }, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->onFocusChanged(ZILandroid/graphics/Rect;)V
  :L0
    return-void
.end method

.method public onHoverEvent(Landroid/view/MotionEvent;)Z
  .registers 5
  .line 783
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v1, 7
    if-eq v0, v1, :L1
    const/16 v1, 10
    if-eq v0, v1, :L0
    goto :L2
  :L0
    const/4 v0, 0
  .line 789
    invoke-direct { p0, v0 }, Lcom/google/android/material/chip/Chip;->setCloseIconHovered(Z)V
    goto :L2
  :L1
  .line 786
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->getCloseIconTouchBounds()Landroid/graphics/RectF;
    move-result-object v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/RectF;->contains(FF)Z
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/chip/Chip;->setCloseIconHovered(Z)V
  :L2
  .line 794
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onHoverEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 10
  .line 285
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 286
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getAccessibilityClassName()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V
  .line 287
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isCheckable()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V
  .line 288
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isClickable()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V
  .line 290
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v0, v0, Lcom/google/android/material/chip/ChipGroup;
    if-eqz v0, :L2
  .line 291
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/chip/ChipGroup;
  .line 292
    invoke-static { p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->wrap(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;
    move-result-object p1
  .line 294
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipGroup;->isSingleLine()Z
    move-result v1
    if-eqz v1, :L0
    invoke-virtual { v0, p0 }, Lcom/google/android/material/chip/ChipGroup;->getIndexOfChip(Landroid/view/View;)I
    move-result v1
    goto :L1
  :L0
    const/4 v1, -1
  :L1
    move v4, v1
  .line 297
    invoke-virtual { v0, p0 }, Lcom/google/android/material/chip/ChipGroup;->getRowIndex(Landroid/view/View;)I
    move-result v2
    const/4 v6, 0
  .line 302
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isChecked()Z
    move-result v7
    const/4 v3, 1
    const/4 v5, 1
  .line 296
    invoke-static/range { v2 .. v7 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat;->obtain(IIIIZZ)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionItemInfoCompat;
    move-result-object v0
  .line 295
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setCollectionItemInfo(Ljava/lang/Object;)V
  :L2
    return-void
.end method

.method public onResolvePointerIcon(Landroid/view/MotionEvent;I)Landroid/view/PointerIcon;
  .registers 6
  .line 945
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->getCloseIconTouchBounds()Landroid/graphics/RectF;
    move-result-object v0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/RectF;->contains(FF)Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->isEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 946
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getContext()Landroid/content/Context;
    move-result-object p1
    const/16 p2, 1002
    invoke-static { p1, p2 }, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;
    move-result-object p1
    return-object p1
  :L0
  .line 948
    invoke-super { p0, p1, p2 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onResolvePointerIcon(Landroid/view/MotionEvent;I)Landroid/view/PointerIcon;
    move-result-object p1
    return-object p1
.end method

.method public onRtlPropertiesChanged(I)V
  .registers 3
  .line 369
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onRtlPropertiesChanged(I)V
  .line 373
    iget v0, p0, Lcom/google/android/material/chip/Chip;->lastLayoutDirection:I
    if-eq v0, p1, :L0
  .line 374
    iput p1, p0, Lcom/google/android/material/chip/Chip;->lastLayoutDirection:I
  .line 375
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updatePaddingInternal()V
  :L0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .line 749
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
  .line 750
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->getCloseIconTouchBounds()Landroid/graphics/RectF;
    move-result-object v1
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v2
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/RectF;->contains(FF)Z
    move-result v1
    const/4 v2, 1
    const/4 v3, 0
    if-eqz v0, :L4
    if-eq v0, v2, :L1
    const/4 v4, 2
    if-eq v0, v4, :L0
    const/4 v1, 3
    if-eq v0, v1, :L2
    goto :L6
  :L0
  .line 759
    iget-boolean v0, p0, Lcom/google/android/material/chip/Chip;->closeIconPressed:Z
    if-eqz v0, :L6
    if-nez v1, :L5
  .line 761
    invoke-direct { p0, v3 }, Lcom/google/android/material/chip/Chip;->setCloseIconPressed(Z)V
    goto :L5
  :L1
  .line 767
    iget-boolean v0, p0, Lcom/google/android/material/chip/Chip;->closeIconPressed:Z
    if-eqz v0, :L2
  .line 768
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->performCloseIconClick()Z
    move v0, v2
    goto :L3
  :L2
    move v0, v3
  :L3
  .line 773
    invoke-direct { p0, v3 }, Lcom/google/android/material/chip/Chip;->setCloseIconPressed(Z)V
    goto :L7
  :L4
    if-eqz v1, :L6
  .line 754
    invoke-direct { p0, v2 }, Lcom/google/android/material/chip/Chip;->setCloseIconPressed(Z)V
  :L5
    move v0, v2
    goto :L7
  :L6
    move v0, v3
  :L7
    if-nez v0, :L9
  .line 778
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-eqz p1, :L8
    goto :L9
  :L8
    move v2, v3
  :L9
    return v2
.end method

.method public performCloseIconClick()Z
  .registers 4
    const/4 v0, 0
  .line 726
    invoke-virtual { p0, v0 }, Lcom/google/android/material/chip/Chip;->playSoundEffect(I)V
  .line 729
    iget-object v1, p0, Lcom/google/android/material/chip/Chip;->onCloseIconClickListener:Landroid/view/View$OnClickListener;
    const/4 v2, 1
    if-eqz v1, :L0
  .line 730
    invoke-interface { v1, p0 }, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V
    move v0, v2
  :L0
  .line 736
    iget-boolean v1, p0, Lcom/google/android/material/chip/Chip;->touchHelperEnabled:Z
    if-eqz v1, :L1
  .line 737
    iget-object v1, p0, Lcom/google/android/material/chip/Chip;->touchHelper:Lcom/google/android/material/chip/Chip$ChipTouchHelper;
    invoke-virtual { v1, v2, v2 }, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->sendEventForVirtualView(II)Z
  :L1
    return v0
.end method

.method public setAccessibilityClassName(Ljava/lang/CharSequence;)V
  .registers 2
  .line 2311
    iput-object p1, p0, Lcom/google/android/material/chip/Chip;->accessibilityClassName:Ljava/lang/CharSequence;
    return-void
.end method

.method public setBackground(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 522
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getBackgroundDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eq p1, v0, :L0
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->ripple:Landroid/graphics/drawable/RippleDrawable;
    if-eq p1, v0, :L0
  .line 523
    const-string p1, "Chip"
    const-string v0, "Do not set the background; Chip manages its own background drawable."
    invoke-static { p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L1
  :L0
  .line 525
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L1
    return-void
.end method

.method public setBackgroundColor(I)V
  .registers 3
  .line 512
    const-string p1, "Chip"
    const-string v0, "Do not set the background color; Chip manages its own background drawable."
    invoke-static { p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 531
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getBackgroundDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eq p1, v0, :L0
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->ripple:Landroid/graphics/drawable/RippleDrawable;
    if-eq p1, v0, :L0
  .line 532
    const-string p1, "Chip"
    const-string v0, "Do not set the background drawable; Chip manages its own background drawable."
    invoke-static { p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L1
  :L0
  .line 534
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
    return-void
.end method

.method public setBackgroundResource(I)V
  .registers 3
  .line 517
    const-string p1, "Chip"
    const-string v0, "Do not set the background resource; Chip manages its own background drawable."
    invoke-static { p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public setBackgroundTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 502
    const-string p1, "Chip"
    const-string v0, "Do not set the background tint list; Chip manages its own background drawable."
    invoke-static { p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public setBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 3
  .line 507
    const-string p1, "Chip"
    const-string v0, "Do not set the background tint mode; Chip manages its own background drawable."
    invoke-static { p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public setCheckable(Z)V
  .registers 3
  .line 1757
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1758
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCheckable(Z)V
  :L0
    return-void
.end method

.method public setCheckableResource(I)V
  .registers 3
  .line 1745
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1746
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCheckableResource(I)V
  :L0
    return-void
.end method

.method public setChecked(Z)V
  .registers 3
  .line 695
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-nez v0, :L0
  .line 697
    iput-boolean p1, p0, Lcom/google/android/material/chip/Chip;->deferredCheckedValue:Z
    goto :L1
  :L0
  .line 698
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->isCheckable()Z
    move-result v0
    if-eqz v0, :L1
  .line 699
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setChecked(Z)V
  :L1
    return-void
.end method

.method public setCheckedIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 1844
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1845
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCheckedIcon(Landroid/graphics/drawable/Drawable;)V
  :L0
    return-void
.end method

.method public setCheckedIconEnabled(Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1811
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setCheckedIconVisible(Z)V
    return-void
.end method

.method public setCheckedIconEnabledResource(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1805
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setCheckedIconVisible(I)V
    return-void
.end method

.method public setCheckedIconResource(I)V
  .registers 3
  .line 1832
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1833
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCheckedIconResource(I)V
  :L0
    return-void
.end method

.method public setCheckedIconTint(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1880
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1881
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCheckedIconTint(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method public setCheckedIconTintResource(I)V
  .registers 3
  .line 1867
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1868
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCheckedIconTintResource(I)V
  :L0
    return-void
.end method

.method public setCheckedIconVisible(I)V
  .registers 3
  .line 1785
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1786
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCheckedIconVisible(I)V
  :L0
    return-void
.end method

.method public setCheckedIconVisible(Z)V
  .registers 3
  .line 1797
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1798
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCheckedIconVisible(Z)V
  :L0
    return-void
.end method

.method public setChipBackgroundColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1079
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1080
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipBackgroundColor(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method public setChipBackgroundColorResource(I)V
  .registers 3
  .line 1067
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1068
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipBackgroundColorResource(I)V
  :L0
    return-void
.end method

.method public setChipCornerRadius(F)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 1160
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1161
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipCornerRadius(F)V
  :L0
    return-void
.end method

.method public setChipCornerRadiusResource(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 1136
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1137
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipCornerRadiusResource(I)V
  :L0
    return-void
.end method

.method public setChipDrawable(Lcom/google/android/material/chip/ChipDrawable;)V
  .registers 3
  .line 433
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eq v0, p1, :L0
  .line 434
    invoke-direct { p0, v0 }, Lcom/google/android/material/chip/Chip;->unapplyChipDrawable(Lcom/google/android/material/chip/ChipDrawable;)V
  .line 435
    iput-object p1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    const/4 v0, 0
  .line 438
    invoke-virtual { p1, v0 }, Lcom/google/android/material/chip/ChipDrawable;->setShouldDrawText(Z)V
  .line 439
    iget-object p1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    invoke-direct { p0, p1 }, Lcom/google/android/material/chip/Chip;->applyChipDrawable(Lcom/google/android/material/chip/ChipDrawable;)V
  .line 440
    iget p1, p0, Lcom/google/android/material/chip/Chip;->minTouchTargetSize:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->ensureAccessibleTouchTarget(I)Z
  :L0
    return-void
.end method

.method public setChipEndPadding(F)V
  .registers 3
  .line 2222
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2223
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipEndPadding(F)V
  :L0
    return-void
.end method

.method public setChipEndPaddingResource(I)V
  .registers 3
  .line 2210
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2211
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipEndPaddingResource(I)V
  :L0
    return-void
.end method

.method public setChipIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 1468
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1469
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipIcon(Landroid/graphics/drawable/Drawable;)V
  :L0
    return-void
.end method

.method public setChipIconEnabled(Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1435
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setChipIconVisible(Z)V
    return-void
.end method

.method public setChipIconEnabledResource(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1429
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setChipIconVisible(I)V
    return-void
.end method

.method public setChipIconResource(I)V
  .registers 3
  .line 1456
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1457
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipIconResource(I)V
  :L0
    return-void
.end method

.method public setChipIconSize(F)V
  .registers 3
  .line 1544
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1545
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipIconSize(F)V
  :L0
    return-void
.end method

.method public setChipIconSizeResource(I)V
  .registers 3
  .line 1530
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1531
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipIconSizeResource(I)V
  :L0
    return-void
.end method

.method public setChipIconTint(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1504
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1505
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipIconTint(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method public setChipIconTintResource(I)V
  .registers 3
  .line 1491
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1492
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipIconTintResource(I)V
  :L0
    return-void
.end method

.method public setChipIconVisible(I)V
  .registers 3
  .line 1409
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1410
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipIconVisible(I)V
  :L0
    return-void
.end method

.method public setChipIconVisible(Z)V
  .registers 3
  .line 1421
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1422
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipIconVisible(Z)V
  :L0
    return-void
.end method

.method public setChipMinHeight(F)V
  .registers 3
  .line 1113
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1114
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipMinHeight(F)V
  :L0
    return-void
.end method

.method public setChipMinHeightResource(I)V
  .registers 3
  .line 1101
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1102
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipMinHeightResource(I)V
  :L0
    return-void
.end method

.method public setChipStartPadding(F)V
  .registers 3
  .line 1984
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1985
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipStartPadding(F)V
  :L0
    return-void
.end method

.method public setChipStartPaddingResource(I)V
  .registers 3
  .line 1972
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1973
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipStartPaddingResource(I)V
  :L0
    return-void
.end method

.method public setChipStrokeColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1195
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1196
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipStrokeColor(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method public setChipStrokeColorResource(I)V
  .registers 3
  .line 1183
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1184
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipStrokeColorResource(I)V
  :L0
    return-void
.end method

.method public setChipStrokeWidth(F)V
  .registers 3
  .line 1229
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1230
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipStrokeWidth(F)V
  :L0
    return-void
.end method

.method public setChipStrokeWidthResource(I)V
  .registers 3
  .line 1217
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1218
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setChipStrokeWidthResource(I)V
  :L0
    return-void
.end method

.method public setChipText(Ljava/lang/CharSequence;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1316
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setChipTextResource(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 1310
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setCloseIcon(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 1632
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1633
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIcon(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 1635
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateAccessibilityDelegate()V
    return-void
.end method

.method public setCloseIconContentDescription(Ljava/lang/CharSequence;)V
  .registers 3
  .line 1713
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1714
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconContentDescription(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method public setCloseIconEnabled(Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1598
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setCloseIconVisible(Z)V
    return-void
.end method

.method public setCloseIconEnabledResource(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1592
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setCloseIconVisible(I)V
    return-void
.end method

.method public setCloseIconEndPadding(F)V
  .registers 3
  .line 2188
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2189
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconEndPadding(F)V
  :L0
    return-void
.end method

.method public setCloseIconEndPaddingResource(I)V
  .registers 3
  .line 2176
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2177
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconEndPaddingResource(I)V
  :L0
    return-void
.end method

.method public setCloseIconResource(I)V
  .registers 3
  .line 1619
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1620
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconResource(I)V
  :L0
  .line 1622
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateAccessibilityDelegate()V
    return-void
.end method

.method public setCloseIconSize(F)V
  .registers 3
  .line 1702
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1703
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconSize(F)V
  :L0
    return-void
.end method

.method public setCloseIconSizeResource(I)V
  .registers 3
  .line 1690
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1691
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconSizeResource(I)V
  :L0
    return-void
.end method

.method public setCloseIconStartPadding(F)V
  .registers 3
  .line 2154
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2155
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconStartPadding(F)V
  :L0
    return-void
.end method

.method public setCloseIconStartPaddingResource(I)V
  .registers 3
  .line 2142
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2143
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconStartPaddingResource(I)V
  :L0
    return-void
.end method

.method public setCloseIconTint(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1668
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1669
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconTint(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method public setCloseIconTintResource(I)V
  .registers 3
  .line 1656
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1657
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconTintResource(I)V
  :L0
    return-void
.end method

.method public setCloseIconVisible(I)V
  .registers 3
  .line 1572
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->setCloseIconVisible(Z)V
    return-void
.end method

.method public setCloseIconVisible(Z)V
  .registers 3
  .line 1583
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1584
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setCloseIconVisible(Z)V
  :L0
  .line 1586
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateAccessibilityDelegate()V
    return-void
.end method

.method public setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .registers 5
    if-nez p1, :L1
    if-nez p3, :L0
  .line 551
    invoke-super { p0, p1, p2, p3, p4 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    return-void
  :L0
  .line 548
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set end drawable using R.attr#closeIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 545
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set start drawable using R.attr#chipIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .registers 5
    if-nez p1, :L1
    if-nez p3, :L0
  .line 595
    invoke-super { p0, p1, p2, p3, p4 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    return-void
  :L0
  .line 592
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set end drawable using R.attr#closeIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 589
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set start drawable using R.attr#chipIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
  .registers 5
    if-nez p1, :L1
    if-nez p3, :L0
  .line 608
    invoke-super { p0, p1, p2, p3, p4 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
    return-void
  :L0
  .line 605
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set end drawable using R.attr#closeIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 602
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set start drawable using R.attr#chipIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .registers 5
    if-nez p1, :L1
    if-nez p3, :L0
  .line 623
    invoke-super { p0, p1, p2, p3, p4 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    return-void
  :L0
  .line 621
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set end drawable using R.attr#closeIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 618
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set start drawable using R.attr#chipIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setCompoundDrawablesWithIntrinsicBounds(IIII)V
  .registers 5
    if-nez p1, :L1
    if-nez p3, :L0
  .line 563
    invoke-super { p0, p1, p2, p3, p4 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setCompoundDrawablesWithIntrinsicBounds(IIII)V
    return-void
  :L0
  .line 560
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set end drawable using R.attr#closeIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 557
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set start drawable using R.attr#chipIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
  .registers 5
    if-nez p1, :L1
    if-nez p3, :L0
  .line 579
    invoke-super { p0, p1, p2, p3, p4 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    return-void
  :L0
  .line 576
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set right drawable using R.attr#closeIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 573
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Please set left drawable using R.attr#chipIcon."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setElevation(F)V
  .registers 3
  .line 277
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setElevation(F)V
  .line 278
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 279
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setElevation(F)V
  :L0
    return-void
.end method

.method public setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .registers 3
  .line 634
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-nez v0, :L0
    return-void
  :L0
  .line 637
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MARQUEE:Landroid/text/TextUtils$TruncateAt;
    if-eq p1, v0, :L2
  .line 640
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  .line 641
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L1
  .line 642
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V
  :L1
    return-void
  :L2
  .line 638
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Text within a chip are not allowed to scroll."
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setEnsureMinTouchTargetSize(Z)V
  .registers 2
  .line 2246
    iput-boolean p1, p0, Lcom/google/android/material/chip/Chip;->ensureMinTouchTargetSize:Z
  .line 2247
    iget p1, p0, Lcom/google/android/material/chip/Chip;->minTouchTargetSize:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/chip/Chip;->ensureAccessibleTouchTarget(I)Z
    return-void
.end method

.method public setGravity(I)V
  .registers 3
    const v0, 8388627
    if-eq p1, v0, :L0
  .line 494
    const-string p1, "Chip"
    const-string v0, "Chip text must be vertically center and start aligned"
    invoke-static { p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    goto :L1
  :L0
  .line 496
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setGravity(I)V
  :L1
    return-void
.end method

.method public setHideMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  .registers 3
  .line 1950
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1951
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setHideMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  :L0
    return-void
.end method

.method public setHideMotionSpecResource(I)V
  .registers 3
  .line 1938
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1939
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setHideMotionSpecResource(I)V
  :L0
    return-void
.end method

.method public setIconEndPadding(F)V
  .registers 3
  .line 2052
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2053
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setIconEndPadding(F)V
  :L0
    return-void
.end method

.method public setIconEndPaddingResource(I)V
  .registers 3
  .line 2040
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2041
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setIconEndPaddingResource(I)V
  :L0
    return-void
.end method

.method public setIconStartPadding(F)V
  .registers 3
  .line 2018
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2019
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setIconStartPadding(F)V
  :L0
    return-void
.end method

.method public setIconStartPaddingResource(I)V
  .registers 3
  .line 2006
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2007
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setIconStartPaddingResource(I)V
  :L0
    return-void
.end method

.method public setInternalOnCheckedChangeListener(Lcom/google/android/material/internal/MaterialCheckable$OnCheckedChangeListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/internal/MaterialCheckable$OnCheckedChangeListener<",
      "Lcom/google/android/material/chip/Chip;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 956
    iput-object p1, p0, Lcom/google/android/material/chip/Chip;->onCheckedChangeListenerInternal:Lcom/google/android/material/internal/MaterialCheckable$OnCheckedChangeListener;
    return-void
.end method

.method public setLayoutDirection(I)V
  .registers 3
  .line 1287
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-nez v0, :L0
    return-void
  :L0
  .line 1290
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setLayoutDirection(I)V
    return-void
.end method

.method public setLines(I)V
  .registers 3
    const/4 v0, 1
    if-gt p1, v0, :L0
  .line 659
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setLines(I)V
    return-void
  :L0
  .line 657
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Chip does not support multi-line text"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setMaxLines(I)V
  .registers 3
    const/4 v0, 1
    if-gt p1, v0, :L0
  .line 675
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setMaxLines(I)V
    return-void
  :L0
  .line 673
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Chip does not support multi-line text"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setMaxWidth(I)V
  .registers 3
  .line 680
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setMaxWidth(I)V
  .line 681
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 682
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setMaxWidth(I)V
  :L0
    return-void
.end method

.method public setMinLines(I)V
  .registers 3
    const/4 v0, 1
    if-gt p1, v0, :L0
  .line 667
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setMinLines(I)V
    return-void
  :L0
  .line 665
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Chip does not support multi-line text"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .registers 2
  .line 707
    iput-object p1, p0, Lcom/google/android/material/chip/Chip;->onCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    return-void
.end method

.method public setOnCloseIconClickListener(Landroid/view/View$OnClickListener;)V
  .registers 2
  .line 712
    iput-object p1, p0, Lcom/google/android/material/chip/Chip;->onCloseIconClickListener:Landroid/view/View$OnClickListener;
  .line 713
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateAccessibilityDelegate()V
    return-void
.end method

.method public setRippleColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1267
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1268
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setRippleColor(Landroid/content/res/ColorStateList;)V
  :L0
  .line 1270
    iget-object p1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    invoke-virtual { p1 }, Lcom/google/android/material/chip/ChipDrawable;->getUseCompatRipple()Z
    move-result p1
    if-nez p1, :L1
  .line 1271
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateFrameworkRippleBackground()V
  :L1
    return-void
.end method

.method public setRippleColorResource(I)V
  .registers 3
  .line 1252
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1253
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setRippleColorResource(I)V
  .line 1254
    iget-object p1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    invoke-virtual { p1 }, Lcom/google/android/material/chip/ChipDrawable;->getUseCompatRipple()Z
    move-result p1
    if-nez p1, :L0
  .line 1255
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateFrameworkRippleBackground()V
  :L0
    return-void
.end method

.method public setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 3
  .line 1143
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    return-void
.end method

.method public setShowMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  .registers 3
  .line 1915
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1916
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setShowMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  :L0
    return-void
.end method

.method public setShowMotionSpecResource(I)V
  .registers 3
  .line 1903
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1904
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setShowMotionSpecResource(I)V
  :L0
    return-void
.end method

.method public setSingleLine(Z)V
  .registers 3
    if-eqz p1, :L0
  .line 651
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setSingleLine(Z)V
    return-void
  :L0
  .line 649
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Chip does not support multi-line text"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
  .registers 4
  .line 1295
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-nez v0, :L0
    return-void
  :L0
    if-nez p1, :L1
  .line 1299
    const-string p1, ""
  :L1
  .line 1301
    invoke-virtual { v0 }, Lcom/google/android/material/chip/ChipDrawable;->shouldDrawText()Z
    move-result v0
    if-eqz v0, :L2
    const/4 v0, 0
    goto :L3
  :L2
    move-object v0, p1
  :L3
    invoke-super { p0, v0, p2 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
  .line 1302
    iget-object p2, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz p2, :L4
  .line 1303
    invoke-virtual { p2, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setText(Ljava/lang/CharSequence;)V
  :L4
    return-void
.end method

.method public setTextAppearance(I)V
  .registers 3
  .line 1353
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setTextAppearance(I)V
  .line 1354
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1355
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setTextAppearanceResource(I)V
  :L0
  .line 1357
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateTextPaintDrawState()V
    return-void
.end method

.method public setTextAppearance(Landroid/content/Context;I)V
  .registers 3
  .line 1344
    invoke-super { p0, p1, p2 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setTextAppearance(Landroid/content/Context;I)V
  .line 1345
    iget-object p1, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz p1, :L0
  .line 1346
    invoke-virtual { p1, p2 }, Lcom/google/android/material/chip/ChipDrawable;->setTextAppearanceResource(I)V
  :L0
  .line 1348
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateTextPaintDrawState()V
    return-void
.end method

.method public setTextAppearance(Lcom/google/android/material/resources/TextAppearance;)V
  .registers 3
  .line 1336
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1337
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setTextAppearance(Lcom/google/android/material/resources/TextAppearance;)V
  :L0
  .line 1339
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateTextPaintDrawState()V
    return-void
.end method

.method public setTextAppearanceResource(I)V
  .registers 3
  .line 1326
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0, v0, p1 }, Lcom/google/android/material/chip/Chip;->setTextAppearance(Landroid/content/Context;I)V
    return-void
.end method

.method public setTextEndPadding(F)V
  .registers 3
  .line 2120
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2121
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setTextEndPadding(F)V
  :L0
    return-void
.end method

.method public setTextEndPaddingResource(I)V
  .registers 3
  .line 2108
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2109
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setTextEndPaddingResource(I)V
  :L0
    return-void
.end method

.method public setTextSize(IF)V
  .registers 5
  .line 1362
    invoke-super { p0, p1, p2 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setTextSize(IF)V
  .line 1363
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 1365
    invoke-virtual { p0 }, Lcom/google/android/material/chip/Chip;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    invoke-static { p1, p2, v1 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p1
  .line 1364
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setTextSize(F)V
  :L0
  .line 1367
    invoke-direct { p0 }, Lcom/google/android/material/chip/Chip;->updateTextPaintDrawState()V
    return-void
.end method

.method public setTextStartPadding(F)V
  .registers 3
  .line 2086
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2087
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setTextStartPadding(F)V
  :L0
    return-void
.end method

.method public setTextStartPaddingResource(I)V
  .registers 3
  .line 2074
    iget-object v0, p0, Lcom/google/android/material/chip/Chip;->chipDrawable:Lcom/google/android/material/chip/ChipDrawable;
    if-eqz v0, :L0
  .line 2075
    invoke-virtual { v0, p1 }, Lcom/google/android/material/chip/ChipDrawable;->setTextStartPaddingResource(I)V
  :L0
    return-void
.end method

.method public shouldEnsureMinTouchTargetSize()Z
  .registers 2
  .line 2235
    iget-boolean v0, p0, Lcom/google/android/material/chip/Chip;->ensureMinTouchTargetSize:Z
    return v0
.end method
