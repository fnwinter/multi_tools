.class public Lcom/google/android/material/materialswitch/MaterialSwitch;
.super Landroidx/appcompat/widget/SwitchCompat;
.source "MaterialSwitch.java"

.field private final static DEF_STYLE_RES:I

.field private final static STATE_SET_WITH_ICON:[I

.field private currentStateChecked:[I

.field private currentStateUnchecked:[I

.field private thumbDrawable:Landroid/graphics/drawable/Drawable;

.field private thumbIconDrawable:Landroid/graphics/drawable/Drawable;

.field private thumbIconSize:I

.field private thumbIconTintList:Landroid/content/res/ColorStateList;

.field private thumbIconTintMode:Landroid/graphics/PorterDuff$Mode;

.field private thumbTintList:Landroid/content/res/ColorStateList;

.field private trackDecorationDrawable:Landroid/graphics/drawable/Drawable;

.field private trackDecorationTintList:Landroid/content/res/ColorStateList;

.field private trackDecorationTintMode:Landroid/graphics/PorterDuff$Mode;

.field private trackDrawable:Landroid/graphics/drawable/Drawable;

.field private trackTintList:Landroid/content/res/ColorStateList;

.method static constructor <clinit>()V
  .registers 1
  .line 53
    sget v0, Lcom/google/android/material/R$style;->Widget_Material3_CompoundButton_MaterialSwitch:I
    sput v0, Lcom/google/android/material/materialswitch/MaterialSwitch;->DEF_STYLE_RES:I
  .line 54
    sget v0, Lcom/google/android/material/R$attr;->state_with_icon:I
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/materialswitch/MaterialSwitch;->STATE_SET_WITH_ICON:[I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 74
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 78
    sget v0, Lcom/google/android/material/R$attr;->materialSwitchStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 11
  .line 82
    sget v4, Lcom/google/android/material/materialswitch/MaterialSwitch;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v4 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/widget/SwitchCompat;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, -1
  .line 58
    iput p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconSize:I
  .line 84
    invoke-virtual { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 86
    invoke-super { p0 }, Landroidx/appcompat/widget/SwitchCompat;->getThumbDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iput-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbDrawable:Landroid/graphics/drawable/Drawable;
  .line 87
    invoke-super { p0 }, Landroidx/appcompat/widget/SwitchCompat;->getThumbTintList()Landroid/content/res/ColorStateList;
    move-result-object v1
    iput-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbTintList:Landroid/content/res/ColorStateList;
    const/4 v1, 0
  .line 88
    invoke-super { p0, v1 }, Landroidx/appcompat/widget/SwitchCompat;->setThumbTintList(Landroid/content/res/ColorStateList;)V
  .line 90
    invoke-super { p0 }, Landroidx/appcompat/widget/SwitchCompat;->getTrackDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    iput-object v2, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDrawable:Landroid/graphics/drawable/Drawable;
  .line 91
    invoke-super { p0 }, Landroidx/appcompat/widget/SwitchCompat;->getTrackTintList()Landroid/content/res/ColorStateList;
    move-result-object v2
    iput-object v2, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackTintList:Landroid/content/res/ColorStateList;
  .line 92
    invoke-super { p0, v1 }, Landroidx/appcompat/widget/SwitchCompat;->setTrackTintList(Landroid/content/res/ColorStateList;)V
  .line 94
    sget-object v2, Lcom/google/android/material/R$styleable;->MaterialSwitch:[I
    const/4 v6, 0
    new-array v5, v6, [I
    move-object v1, p2
    move v3, p3
  .line 95
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainTintedStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroidx/appcompat/widget/TintTypedArray;
    move-result-object p2
  .line 98
    sget p3, Lcom/google/android/material/R$styleable;->MaterialSwitch_thumbIcon:I
    invoke-virtual { p2, p3 }, Landroidx/appcompat/widget/TintTypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconDrawable:Landroid/graphics/drawable/Drawable;
  .line 99
    sget p3, Lcom/google/android/material/R$styleable;->MaterialSwitch_thumbIconSize:I
    invoke-virtual { p2, p3, p1 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconSize:I
  .line 102
    sget p3, Lcom/google/android/material/R$styleable;->MaterialSwitch_thumbIconTint:I
    invoke-virtual { p2, p3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconTintList:Landroid/content/res/ColorStateList;
  .line 103
    sget p3, Lcom/google/android/material/R$styleable;->MaterialSwitch_thumbIconTintMode:I
  .line 105
    invoke-virtual { p2, p3, p1 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result p3
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
  .line 104
    invoke-static { p3, v0 }, Lcom/google/android/material/internal/ViewUtils;->parseTintMode(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 107
    sget p3, Lcom/google/android/material/R$styleable;->MaterialSwitch_trackDecoration:I
  .line 108
    invoke-virtual { p2, p3 }, Landroidx/appcompat/widget/TintTypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationDrawable:Landroid/graphics/drawable/Drawable;
  .line 109
    sget p3, Lcom/google/android/material/R$styleable;->MaterialSwitch_trackDecorationTint:I
  .line 110
    invoke-virtual { p2, p3 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationTintList:Landroid/content/res/ColorStateList;
  .line 111
    sget p3, Lcom/google/android/material/R$styleable;->MaterialSwitch_trackDecorationTintMode:I
  .line 113
    invoke-virtual { p2, p3, p1 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result p1
    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
  .line 112
    invoke-static { p1, p3 }, Lcom/google/android/material/internal/ViewUtils;->parseTintMode(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 115
    invoke-virtual { p2 }, Landroidx/appcompat/widget/TintTypedArray;->recycle()V
  .line 117
    invoke-virtual { p0, v6 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->setEnforceSwitchWidth(Z)V
  .line 119
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshThumbDrawable()V
  .line 120
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshTrackDrawable()V
    return-void
.end method

.method private refreshThumbDrawable()V
  .registers 4
  .line 394
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbTintList:Landroid/content/res/ColorStateList;
  .line 396
    invoke-virtual { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->getThumbTintMode()Landroid/graphics/PorterDuff$Mode;
    move-result-object v2
  .line 395
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/drawable/DrawableUtils;->createTintableDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbDrawable:Landroid/graphics/drawable/Drawable;
  .line 397
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconTintList:Landroid/content/res/ColorStateList;
    iget-object v2, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 398
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/drawable/DrawableUtils;->createTintableDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconDrawable:Landroid/graphics/drawable/Drawable;
  .line 401
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->updateDrawableTints()V
  .line 403
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconDrawable:Landroid/graphics/drawable/Drawable;
    iget v2, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconSize:I
    invoke-static { v0, v1, v2, v2 }, Lcom/google/android/material/drawable/DrawableUtils;->compositeTwoLayeredDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;II)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-super { p0, v0 }, Landroidx/appcompat/widget/SwitchCompat;->setThumbDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 406
    invoke-virtual { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshDrawableState()V
    return-void
.end method

.method private refreshTrackDrawable()V
  .registers 5
  .line 410
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackTintList:Landroid/content/res/ColorStateList;
  .line 412
    invoke-virtual { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->getTrackTintMode()Landroid/graphics/PorterDuff$Mode;
    move-result-object v2
  .line 411
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/drawable/DrawableUtils;->createTintableDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDrawable:Landroid/graphics/drawable/Drawable;
  .line 413
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationTintList:Landroid/content/res/ColorStateList;
    iget-object v2, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 414
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/drawable/DrawableUtils;->createTintableDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationDrawable:Landroid/graphics/drawable/Drawable;
  .line 417
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->updateDrawableTints()V
  .line 420
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L0
  .line 421
    new-instance v0, Landroid/graphics/drawable/LayerDrawable;
    const/4 v1, 2
    new-array v1, v1, [Landroid/graphics/drawable/Drawable;
    const/4 v2, 0
    iget-object v3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDrawable:Landroid/graphics/drawable/Drawable;
    aput-object v3, v1, v2
    const/4 v2, 1
    iget-object v3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationDrawable:Landroid/graphics/drawable/Drawable;
    aput-object v3, v1, v2
    invoke-direct { v0, v1 }, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V
    goto :L2
  :L0
    if-eqz v0, :L1
    goto :L2
  :L1
  .line 426
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationDrawable:Landroid/graphics/drawable/Drawable;
  :L2
    if-eqz v0, :L3
  .line 429
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->setSwitchMinWidth(I)V
  :L3
  .line 431
    invoke-super { p0, v0 }, Landroidx/appcompat/widget/SwitchCompat;->setTrackDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method private static setInterpolatedDrawableTintIfPossible(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;[I[IF)V
  .registers 6
    if-eqz p0, :L1
    if-nez p1, :L0
    goto :L1
  :L0
    const/4 v0, 0
  .line 490
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result p2
  .line 491
    invoke-virtual { p1, p3, v0 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result p1
  .line 489
    invoke-static { p2, p1, p4 }, Landroidx/core/graphics/ColorUtils;->blendARGB(IIF)I
    move-result p1
    invoke-virtual { p0, p1 }, Landroid/graphics/drawable/Drawable;->setTint(I)V
  :L1
    return-void
.end method

.method private updateDrawableTints()V
  .registers 6
  .line 435
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbTintList:Landroid/content/res/ColorStateList;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconTintList:Landroid/content/res/ColorStateList;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackTintList:Landroid/content/res/ColorStateList;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationTintList:Landroid/content/res/ColorStateList;
    if-nez v0, :L0
    return-void
  :L0
  .line 443
    invoke-virtual { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->getThumbPosition()F
    move-result v0
  .line 445
    iget-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbTintList:Landroid/content/res/ColorStateList;
    if-eqz v1, :L1
  .line 446
    iget-object v2, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->currentStateUnchecked:[I
    iget-object v4, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->currentStateChecked:[I
    invoke-static { v2, v1, v3, v4, v0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->setInterpolatedDrawableTintIfPossible(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;[I[IF)V
  :L1
  .line 450
    iget-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconTintList:Landroid/content/res/ColorStateList;
    if-eqz v1, :L2
  .line 451
    iget-object v2, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->currentStateUnchecked:[I
    iget-object v4, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->currentStateChecked:[I
    invoke-static { v2, v1, v3, v4, v0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->setInterpolatedDrawableTintIfPossible(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;[I[IF)V
  :L2
  .line 459
    iget-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackTintList:Landroid/content/res/ColorStateList;
    if-eqz v1, :L3
  .line 460
    iget-object v2, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->currentStateUnchecked:[I
    iget-object v4, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->currentStateChecked:[I
    invoke-static { v2, v1, v3, v4, v0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->setInterpolatedDrawableTintIfPossible(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;[I[IF)V
  :L3
  .line 464
    iget-object v1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationTintList:Landroid/content/res/ColorStateList;
    if-eqz v1, :L4
  .line 465
    iget-object v2, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v3, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->currentStateUnchecked:[I
    iget-object v4, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->currentStateChecked:[I
    invoke-static { v2, v1, v3, v4, v0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->setInterpolatedDrawableTintIfPossible(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;[I[IF)V
  :L4
    return-void
.end method

.method public getThumbDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 152
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getThumbIconDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 203
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getThumbIconSize()I
  .registers 2
  .line 225
    iget v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconSize:I
    return v0
.end method

.method public getThumbIconTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 252
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconTintList:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getThumbIconTintMode()Landroid/graphics/PorterDuff$Mode;
  .registers 2
  .line 276
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconTintMode:Landroid/graphics/PorterDuff$Mode;
    return-object v0
.end method

.method public getThumbTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 164
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbTintList:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getTrackDecorationDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 339
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getTrackDecorationTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 366
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationTintList:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getTrackDecorationTintMode()Landroid/graphics/PorterDuff$Mode;
  .registers 2
  .line 390
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationTintMode:Landroid/graphics/PorterDuff$Mode;
    return-object v0
.end method

.method public getTrackDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 288
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getTrackTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 300
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackTintList:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public invalidate()V
  .registers 1
  .line 125
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->updateDrawableTints()V
  .line 126
    invoke-super { p0 }, Landroidx/appcompat/widget/SwitchCompat;->invalidate()V
    return-void
.end method

.method protected onCreateDrawableState(I)[I
  .registers 3
    add-int/lit8 p1, p1, 1
  .line 131
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/SwitchCompat;->onCreateDrawableState(I)[I
    move-result-object p1
  .line 133
    iget-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 134
    sget-object v0, Lcom/google/android/material/materialswitch/MaterialSwitch;->STATE_SET_WITH_ICON:[I
    invoke-static { p1, v0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->mergeDrawableStates([I[I)[I
  :L0
  .line 137
    invoke-static { p1 }, Lcom/google/android/material/drawable/DrawableUtils;->getUncheckedState([I)[I
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->currentStateUnchecked:[I
  .line 138
    invoke-static { p1 }, Lcom/google/android/material/drawable/DrawableUtils;->getCheckedState([I)[I
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->currentStateChecked:[I
    return-object p1
.end method

.method public setThumbDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 145
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbDrawable:Landroid/graphics/drawable/Drawable;
  .line 146
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshThumbDrawable()V
    return-void
.end method

.method public setThumbIconDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 192
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconDrawable:Landroid/graphics/drawable/Drawable;
  .line 193
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshThumbDrawable()V
    return-void
.end method

.method public setThumbIconResource(I)V
  .registers 3
  .line 181
    invoke-virtual { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->setThumbIconDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setThumbIconSize(I)V
  .registers 3
  .line 212
    iget v0, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconSize:I
    if-eq v0, p1, :L0
  .line 213
    iput p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconSize:I
  .line 214
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshThumbDrawable()V
  :L0
    return-void
.end method

.method public setThumbIconTintList(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 241
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconTintList:Landroid/content/res/ColorStateList;
  .line 242
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshThumbDrawable()V
    return-void
.end method

.method public setThumbIconTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 2
  .line 265
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbIconTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 266
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshThumbDrawable()V
    return-void
.end method

.method public setThumbTintList(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 157
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->thumbTintList:Landroid/content/res/ColorStateList;
  .line 158
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshThumbDrawable()V
    return-void
.end method

.method public setThumbTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 2
  .line 169
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/SwitchCompat;->setThumbTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .line 170
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshThumbDrawable()V
    return-void
.end method

.method public setTrackDecorationDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 328
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationDrawable:Landroid/graphics/drawable/Drawable;
  .line 329
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshTrackDrawable()V
    return-void
.end method

.method public setTrackDecorationResource(I)V
  .registers 3
  .line 317
    invoke-virtual { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->setTrackDecorationDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setTrackDecorationTintList(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 355
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationTintList:Landroid/content/res/ColorStateList;
  .line 356
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshTrackDrawable()V
    return-void
.end method

.method public setTrackDecorationTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 2
  .line 379
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDecorationTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 380
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshTrackDrawable()V
    return-void
.end method

.method public setTrackDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 281
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackDrawable:Landroid/graphics/drawable/Drawable;
  .line 282
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshTrackDrawable()V
    return-void
.end method

.method public setTrackTintList(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 293
    iput-object p1, p0, Lcom/google/android/material/materialswitch/MaterialSwitch;->trackTintList:Landroid/content/res/ColorStateList;
  .line 294
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshTrackDrawable()V
    return-void
.end method

.method public setTrackTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 2
  .line 305
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/SwitchCompat;->setTrackTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .line 306
    invoke-direct { p0 }, Lcom/google/android/material/materialswitch/MaterialSwitch;->refreshTrackDrawable()V
    return-void
.end method
