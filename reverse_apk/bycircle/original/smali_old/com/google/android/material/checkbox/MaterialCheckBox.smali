.class public Lcom/google/android/material/checkbox/MaterialCheckBox;
.super Landroidx/appcompat/widget/AppCompatCheckBox;
.source "MaterialCheckBox.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/checkbox/MaterialCheckBox$OnCheckedStateChangedListener;,
    Lcom/google/android/material/checkbox/MaterialCheckBox$OnErrorChangedListener;,
    Lcom/google/android/material/checkbox/MaterialCheckBox$SavedState;,
    Lcom/google/android/material/checkbox/MaterialCheckBox$CheckedState;
  }
.end annotation

.field private final static CHECKBOX_STATES:[[I

.field private final static DEF_STYLE_RES:I = 0

.field private final static ERROR_STATE_SET:[I

.field private final static FRAMEWORK_BUTTON_DRAWABLE_RES_ID:I = 0

.field private final static INDETERMINATE_STATE_SET:[I

.field public final static STATE_CHECKED:I = 1

.field public final static STATE_INDETERMINATE:I = 2

.field public final static STATE_UNCHECKED:I

.field private broadcasting:Z

.field private buttonDrawable:Landroid/graphics/drawable/Drawable;

.field private buttonIconDrawable:Landroid/graphics/drawable/Drawable;

.field buttonIconTintList:Landroid/content/res/ColorStateList;

.field private buttonIconTintMode:Landroid/graphics/PorterDuff$Mode;

.field buttonTintList:Landroid/content/res/ColorStateList;

.field private centerIfNoTextEnabled:Z

.field private checkedState:I

.field private currentStateChecked:[I

.field private customStateDescription:Ljava/lang/CharSequence;

.field private errorAccessibilityLabel:Ljava/lang/CharSequence;

.field private errorShown:Z

.field private materialThemeColorsTintList:Landroid/content/res/ColorStateList;

.field private onCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field private final onCheckedStateChangedListeners:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet<",
      "Lcom/google/android/material/checkbox/MaterialCheckBox$OnCheckedStateChangedListener;",
      ">;"
    }
  .end annotation
.end field

.field private final onErrorChangedListeners:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet<",
      "Lcom/google/android/material/checkbox/MaterialCheckBox$OnErrorChangedListener;",
      ">;"
    }
  .end annotation
.end field

.field private final transitionToUnchecked:Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;

.field private final transitionToUncheckedCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;

.field private useMaterialThemeColors:Z

.field private usingMaterialButtonDrawable:Z

.method static constructor <clinit>()V
  .registers 6
  .line 87
    sget v0, Lcom/google/android/material/R$style;->Widget_MaterialComponents_CompoundButton_CheckBox:I
    sput v0, Lcom/google/android/material/checkbox/MaterialCheckBox;->DEF_STYLE_RES:I
  .line 125
    sget v0, Lcom/google/android/material/R$attr;->state_indeterminate:I
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/checkbox/MaterialCheckBox;->INDETERMINATE_STATE_SET:[I
  .line 126
    sget v0, Lcom/google/android/material/R$attr;->state_error:I
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/checkbox/MaterialCheckBox;->ERROR_STATE_SET:[I
  .line 127
    sget v0, Lcom/google/android/material/R$attr;->state_error:I
    const v1, 16842910
    filled-new-array { v1, v0 }, [I
    move-result-object v0
    const v2, 16842912
    filled-new-array { v1, v2 }, [I
    move-result-object v3
    const v4, -16842912
    filled-new-array { v1, v4 }, [I
    move-result-object v1
    const v5, -16842910
    filled-new-array { v5, v2 }, [I
    move-result-object v2
    filled-new-array { v5, v4 }, [I
    move-result-object v4
    filled-new-array { v0, v3, v1, v2, v4 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/checkbox/MaterialCheckBox;->CHECKBOX_STATES:[[I
  .line 138
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "drawable"
    const-string v2, "android"
    const-string v3, "btn_check_material_anim"
    invoke-virtual { v0, v3, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    sput v0, Lcom/google/android/material/checkbox/MaterialCheckBox;->FRAMEWORK_BUTTON_DRAWABLE_RES_ID:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 224
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 228
    sget v0, Landroidx/appcompat/R$attr;->checkboxStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 12
  .line 232
    sget v4, Lcom/google/android/material/checkbox/MaterialCheckBox;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v4 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/widget/AppCompatCheckBox;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 140
    new-instance p1, Ljava/util/LinkedHashSet;
    invoke-direct { p1 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onErrorChangedListeners:Ljava/util/LinkedHashSet;
  .line 142
    new-instance p1, Ljava/util/LinkedHashSet;
    invoke-direct { p1 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onCheckedStateChangedListeners:Ljava/util/LinkedHashSet;
  .line 170
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getContext()Landroid/content/Context;
    move-result-object p1
    sget v0, Lcom/google/android/material/R$drawable;->mtrl_checkbox_button_checked_unchecked:I
  .line 169
    invoke-static { p1, v0 }, Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;->create(Landroid/content/Context;I)Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->transitionToUnchecked:Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;
  .line 171
    new-instance p1, Lcom/google/android/material/checkbox/MaterialCheckBox$1;
    invoke-direct { p1, p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox$1;-><init>(Lcom/google/android/material/checkbox/MaterialCheckBox;)V
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->transitionToUncheckedCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
  .line 234
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getContext()Landroid/content/Context;
    move-result-object p1
  .line 236
    invoke-static { p0 }, Landroidx/core/widget/CompoundButtonCompat;->getButtonDrawable(Landroid/widget/CompoundButton;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
  .line 237
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getSuperButtonTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonTintList:Landroid/content/res/ColorStateList;
    const/4 v6, 0
  .line 239
    invoke-interface { p0, v6 }, Landroidx/core/widget/TintableCompoundButton;->setSupportButtonTintList(Landroid/content/res/ColorStateList;)V
  .line 241
    sget-object v2, Lcom/google/android/material/R$styleable;->MaterialCheckBox:[I
    const/4 v7, 0
    new-array v5, v7, [I
    move-object v0, p1
    move-object v1, p2
    move v3, p3
  .line 242
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainTintedStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroidx/appcompat/widget/TintTypedArray;
    move-result-object p2
  .line 245
    sget p3, Lcom/google/android/material/R$styleable;->MaterialCheckBox_buttonIcon:I
    invoke-virtual { p2, p3 }, Landroidx/appcompat/widget/TintTypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconDrawable:Landroid/graphics/drawable/Drawable;
  .line 247
    iget-object p3, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
    const/4 v0, 1
    if-eqz p3, :L0
  .line 248
    invoke-static { p1 }, Lcom/google/android/material/internal/ThemeEnforcement;->isMaterial3Theme(Landroid/content/Context;)Z
    move-result p3
    if-eqz p3, :L0
  .line 249
    invoke-direct { p0, p2 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->isButtonDrawableLegacy(Landroidx/appcompat/widget/TintTypedArray;)Z
    move-result p3
    if-eqz p3, :L0
  .line 250
    invoke-super { p0, v6 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 251
    sget p3, Lcom/google/android/material/R$drawable;->mtrl_checkbox_button:I
    invoke-static { p1, p3 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
  .line 252
    iput-boolean v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->usingMaterialButtonDrawable:Z
  .line 253
    iget-object p3, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconDrawable:Landroid/graphics/drawable/Drawable;
    if-nez p3, :L0
  .line 254
    sget p3, Lcom/google/android/material/R$drawable;->mtrl_checkbox_button_icon:I
  .line 255
    invoke-static { p1, p3 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconDrawable:Landroid/graphics/drawable/Drawable;
  :L0
  .line 258
    sget p3, Lcom/google/android/material/R$styleable;->MaterialCheckBox_buttonIconTint:I
  .line 259
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintList:Landroid/content/res/ColorStateList;
  .line 261
    sget p1, Lcom/google/android/material/R$styleable;->MaterialCheckBox_buttonIconTintMode:I
    const/4 p3, -1
  .line 263
    invoke-virtual { p2, p1, p3 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result p1
    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
  .line 262
    invoke-static { p1, p3 }, Lcom/google/android/material/internal/ViewUtils;->parseTintMode(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 264
    sget p1, Lcom/google/android/material/R$styleable;->MaterialCheckBox_useMaterialThemeColors:I
  .line 265
    invoke-virtual { p2, p1, v7 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->useMaterialThemeColors:Z
  .line 266
    sget p1, Lcom/google/android/material/R$styleable;->MaterialCheckBox_centerIfNoTextEnabled:I
  .line 267
    invoke-virtual { p2, p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->centerIfNoTextEnabled:Z
  .line 268
    sget p1, Lcom/google/android/material/R$styleable;->MaterialCheckBox_errorShown:I
    invoke-virtual { p2, p1, v7 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->errorShown:Z
  .line 269
    sget p1, Lcom/google/android/material/R$styleable;->MaterialCheckBox_errorAccessibilityLabel:I
  .line 270
    invoke-virtual { p2, p1 }, Landroidx/appcompat/widget/TintTypedArray;->getText(I)Ljava/lang/CharSequence;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->errorAccessibilityLabel:Ljava/lang/CharSequence;
  .line 271
    sget p1, Lcom/google/android/material/R$styleable;->MaterialCheckBox_checkedState:I
    invoke-virtual { p2, p1 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L1
  .line 272
    sget p1, Lcom/google/android/material/R$styleable;->MaterialCheckBox_checkedState:I
  .line 273
    invoke-virtual { p2, p1, v7 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result p1
  .line 272
    invoke-virtual { p0, p1 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setCheckedState(I)V
  :L1
  .line 276
    invoke-virtual { p2 }, Landroidx/appcompat/widget/TintTypedArray;->recycle()V
  .line 278
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->refreshButtonDrawable()V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/checkbox/MaterialCheckBox;)[I
  .registers 1
  .line 85
    iget-object p0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->currentStateChecked:[I
    return-object p0
.end method

.method private getButtonStateDescription()Ljava/lang/String;
  .registers 3
  .line 782
    iget v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->checkedState:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 783
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$string;->mtrl_checkbox_state_description_checked:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
    if-nez v0, :L1
  .line 785
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$string;->mtrl_checkbox_state_description_unchecked:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L1
  .line 787
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$string;->mtrl_checkbox_state_description_indeterminate:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private getMaterialThemeColorsTintList()Landroid/content/res/ColorStateList;
  .registers 9
  .line 810
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->materialThemeColorsTintList:Landroid/content/res/ColorStateList;
    if-nez v0, :L0
  .line 811
    sget-object v0, Lcom/google/android/material/checkbox/MaterialCheckBox;->CHECKBOX_STATES:[[I
    array-length v1, v0
    new-array v1, v1, [I
  .line 812
    sget v2, Landroidx/appcompat/R$attr;->colorControlActivated:I
  .line 813
    invoke-static { p0, v2 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;I)I
    move-result v2
  .line 814
    sget v3, Landroidx/appcompat/R$attr;->colorError:I
  .line 815
    invoke-static { p0, v3 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;I)I
    move-result v3
  .line 816
    sget v4, Lcom/google/android/material/R$attr;->colorSurface:I
    invoke-static { p0, v4 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;I)I
    move-result v4
  .line 817
    sget v5, Lcom/google/android/material/R$attr;->colorOnSurface:I
    invoke-static { p0, v5 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;I)I
    move-result v5
    const/4 v6, 0
    const/high16 v7, 16256
  .line 820
    invoke-static { v4, v3, v7 }, Lcom/google/android/material/color/MaterialColors;->layer(IIF)I
    move-result v3
    aput v3, v1, v6
    const/4 v3, 1
  .line 822
    invoke-static { v4, v2, v7 }, Lcom/google/android/material/color/MaterialColors;->layer(IIF)I
    move-result v2
    aput v2, v1, v3
    const v2, 1057635697
  .line 824
    invoke-static { v4, v5, v2 }, Lcom/google/android/material/color/MaterialColors;->layer(IIF)I
    move-result v2
    const/4 v3, 2
    aput v2, v1, v3
    const/4 v2, 3
    const v3, 1052938076
  .line 826
    invoke-static { v4, v5, v3 }, Lcom/google/android/material/color/MaterialColors;->layer(IIF)I
    move-result v6
    aput v6, v1, v2
    const/4 v2, 4
  .line 828
    invoke-static { v4, v5, v3 }, Lcom/google/android/material/color/MaterialColors;->layer(IIF)I
    move-result v3
    aput v3, v1, v2
  .line 830
    new-instance v2, Landroid/content/res/ColorStateList;
    invoke-direct { v2, v0, v1 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    iput-object v2, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->materialThemeColorsTintList:Landroid/content/res/ColorStateList;
  :L0
  .line 832
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->materialThemeColorsTintList:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method private getSuperButtonTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 793
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonTintList:Landroid/content/res/ColorStateList;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 796
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatCheckBox;->getButtonTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    if-eqz v0, :L1
  .line 797
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatCheckBox;->getButtonTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
  :L1
  .line 799
    invoke-interface { p0 }, Landroidx/core/widget/TintableCompoundButton;->getSupportButtonTintList()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method private isButtonDrawableLegacy(Landroidx/appcompat/widget/TintTypedArray;)Z
  .registers 5
  .line 803
    sget v0, Lcom/google/android/material/R$styleable;->MaterialCheckBox_android_button:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result v0
  .line 804
    sget v2, Lcom/google/android/material/R$styleable;->MaterialCheckBox_buttonCompat:I
  .line 805
    invoke-virtual { p1, v2, v1 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result p1
  .line 806
    sget v2, Lcom/google/android/material/checkbox/MaterialCheckBox;->FRAMEWORK_BUTTON_DRAWABLE_RES_ID:I
    if-ne v0, v2, :L0
    if-nez p1, :L0
    const/4 v1, 1
  :L0
    return v1
.end method

.method private refreshButtonDrawable()V
  .registers 4
  .line 708
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonTintList:Landroid/content/res/ColorStateList;
  .line 710
    invoke-static { p0 }, Landroidx/core/widget/CompoundButtonCompat;->getButtonTintMode(Landroid/widget/CompoundButton;)Landroid/graphics/PorterDuff$Mode;
    move-result-object v2
  .line 709
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/drawable/DrawableUtils;->createTintableMutatedDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
  .line 711
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintList:Landroid/content/res/ColorStateList;
    iget-object v2, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 712
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/drawable/DrawableUtils;->createTintableMutatedDrawableIfNeeded(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconDrawable:Landroid/graphics/drawable/Drawable;
  .line 715
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setUpDefaultButtonDrawableAnimationIfNeeded()V
  .line 716
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->updateButtonTints()V
  .line 718
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
    iget-object v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconDrawable:Landroid/graphics/drawable/Drawable;
  .line 719
    invoke-static { v0, v1 }, Lcom/google/android/material/drawable/DrawableUtils;->compositeTwoLayeredDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 718
    invoke-super { p0, v0 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 721
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->refreshDrawableState()V
    return-void
.end method

.method private setDefaultStateDescription()V
  .registers 3
  .line 775
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 30
    if-lt v0, v1, :L0
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->customStateDescription:Ljava/lang/CharSequence;
    if-nez v0, :L0
  .line 776
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getButtonStateDescription()Ljava/lang/String;
    move-result-object v0
    invoke-super { p0, v0 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setStateDescription(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method private setUpDefaultButtonDrawableAnimationIfNeeded()V
  .registers 6
  .line 729
    iget-boolean v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->usingMaterialButtonDrawable:Z
    if-nez v0, :L0
    return-void
  :L0
  .line 733
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->transitionToUnchecked:Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;
    if-eqz v0, :L1
  .line 734
    iget-object v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->transitionToUncheckedCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    invoke-virtual { v0, v1 }, Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;->unregisterAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)Z
  .line 735
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->transitionToUnchecked:Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;
    iget-object v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->transitionToUncheckedCallback:Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;
    invoke-virtual { v0, v1 }, Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;->registerAnimationCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
  :L1
  .line 741
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
    instance-of v1, v0, Landroid/graphics/drawable/AnimatedStateListDrawable;
    if-eqz v1, :L2
    iget-object v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->transitionToUnchecked:Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;
    if-eqz v1, :L2
  .line 744
    check-cast v0, Landroid/graphics/drawable/AnimatedStateListDrawable;
    sget v1, Lcom/google/android/material/R$id;->checked:I
    sget v2, Lcom/google/android/material/R$id;->unchecked:I
    iget-object v3, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->transitionToUnchecked:Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;
    const/4 v4, 0
  .line 745
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/drawable/AnimatedStateListDrawable;->addTransition(IILandroid/graphics/drawable/Drawable;Z)V
  .line 747
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
    check-cast v0, Landroid/graphics/drawable/AnimatedStateListDrawable;
    sget v1, Lcom/google/android/material/R$id;->indeterminate:I
    sget v2, Lcom/google/android/material/R$id;->unchecked:I
    iget-object v3, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->transitionToUnchecked:Landroidx/vectordrawable/graphics/drawable/AnimatedVectorDrawableCompat;
  .line 748
    invoke-virtual { v0, v1, v2, v3, v4 }, Landroid/graphics/drawable/AnimatedStateListDrawable;->addTransition(IILandroid/graphics/drawable/Drawable;Z)V
  :L2
    return-void
.end method

.method private updateButtonTints()V
  .registers 3
  .line 754
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonTintList:Landroid/content/res/ColorStateList;
    if-eqz v1, :L0
  .line 755
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L0
  .line 758
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L1
    iget-object v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintList:Landroid/content/res/ColorStateList;
    if-eqz v1, :L1
  .line 759
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L1
    return-void
.end method

.method public addOnCheckedStateChangedListener(Lcom/google/android/material/checkbox/MaterialCheckBox$OnCheckedStateChangedListener;)V
  .registers 3
  .line 425
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onCheckedStateChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public addOnErrorChangedListener(Lcom/google/android/material/checkbox/MaterialCheckBox$OnErrorChangedListener;)V
  .registers 3
  .line 518
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onErrorChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public clearOnCheckedStateChangedListeners()V
  .registers 2
  .line 440
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onCheckedStateChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->clear()V
    return-void
.end method

.method public clearOnErrorChangedListeners()V
  .registers 2
  .line 533
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onErrorChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->clear()V
    return-void
.end method

.method public getButtonDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 551
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getButtonIconDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 614
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getButtonIconTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 642
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintList:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getButtonIconTintMode()Landroid/graphics/PorterDuff$Mode;
  .registers 2
  .line 670
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintMode:Landroid/graphics/PorterDuff$Mode;
    return-object v0
.end method

.method public getButtonTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 566
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonTintList:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getCheckedState()I
  .registers 2
  .line 412
    iget v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->checkedState:I
    return v0
.end method

.method public getErrorAccessibilityLabel()Ljava/lang/CharSequence;
  .registers 2
  .line 505
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->errorAccessibilityLabel:Ljava/lang/CharSequence;
    return-object v0
.end method

.method public isCenterIfNoTextEnabled()Z
  .registers 2
  .line 704
    iget-boolean v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->centerIfNoTextEnabled:Z
    return v0
.end method

.method public isChecked()Z
  .registers 3
  .line 341
    iget v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->checkedState:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    return v1
.end method

.method public isErrorShown()Z
  .registers 2
  .line 470
    iget-boolean v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->errorShown:Z
    return v0
.end method

.method public isUseMaterialThemeColors()Z
  .registers 2
  .line 688
    iget-boolean v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->useMaterialThemeColors:Z
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .line 310
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onAttachedToWindow()V
  .line 312
    iget-boolean v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->useMaterialThemeColors:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonTintList:Landroid/content/res/ColorStateList;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintList:Landroid/content/res/ColorStateList;
    if-nez v0, :L0
    const/4 v0, 1
  .line 313
    invoke-virtual { p0, v0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setUseMaterialThemeColors(Z)V
  :L0
    return-void
.end method

.method protected onCreateDrawableState(I)[I
  .registers 4
    const/4 v0, 2
    add-int/2addr p1, v0
  .line 319
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onCreateDrawableState(I)[I
    move-result-object p1
  .line 321
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getCheckedState()I
    move-result v1
    if-ne v1, v0, :L0
  .line 322
    sget-object v0, Lcom/google/android/material/checkbox/MaterialCheckBox;->INDETERMINATE_STATE_SET:[I
    invoke-static { p1, v0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->mergeDrawableStates([I[I)[I
  :L0
  .line 325
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->isErrorShown()Z
    move-result v0
    if-eqz v0, :L1
  .line 326
    sget-object v0, Lcom/google/android/material/checkbox/MaterialCheckBox;->ERROR_STATE_SET:[I
    invoke-static { p1, v0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->mergeDrawableStates([I[I)[I
  :L1
  .line 329
    invoke-static { p1 }, Lcom/google/android/material/drawable/DrawableUtils;->getCheckedState([I)[I
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->currentStateChecked:[I
    return-object p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 7
  .line 284
    iget-boolean v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->centerIfNoTextEnabled:Z
    if-eqz v0, :L3
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L3
  .line 285
    invoke-static { p0 }, Landroidx/core/widget/CompoundButtonCompat;->getButtonDrawable(Landroid/widget/CompoundButton;)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L3
  .line 287
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->isLayoutRtl(Landroid/view/View;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 v1, -1
    goto :L1
  :L0
    const/4 v1, 1
  :L1
  .line 288
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getWidth()I
    move-result v2
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v3
    sub-int/2addr v2, v3
    div-int/lit8 v2, v2, 2
    mul-int/2addr v2, v1
  .line 290
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
    int-to-float v3, v2
    const/4 v4, 0
  .line 291
    invoke-virtual { p1, v3, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 292
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onDraw(Landroid/graphics/Canvas;)V
  .line 293
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 295
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-eqz p1, :L2
  .line 296
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object p1
  .line 297
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    iget v1, p1, Landroid/graphics/Rect;->left:I
    add-int/2addr v1, v2
    iget v3, p1, Landroid/graphics/Rect;->top:I
    iget v4, p1, Landroid/graphics/Rect;->right:I
    add-int/2addr v4, v2
    iget p1, p1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { v0, v1, v3, v4, p1 }, Landroid/graphics/drawable/Drawable;->setHotspotBounds(IIII)V
  :L2
    return-void
  :L3
  .line 305
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onDraw(Landroid/graphics/Canvas;)V
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 4
  .line 356
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    if-nez p1, :L0
    return-void
  :L0
  .line 361
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->isErrorShown()Z
    move-result v0
    if-eqz v0, :L1
  .line 362
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->errorAccessibilityLabel:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V
  :L1
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 3
  .line 848
    instance-of v0, p1, Lcom/google/android/material/checkbox/MaterialCheckBox$SavedState;
    if-nez v0, :L0
  .line 849
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onRestoreInstanceState(Landroid/os/Parcelable;)V
    return-void
  :L0
  .line 852
    check-cast p1, Lcom/google/android/material/checkbox/MaterialCheckBox$SavedState;
  .line 853
    invoke-virtual { p1 }, Lcom/google/android/material/checkbox/MaterialCheckBox$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object v0
    invoke-super { p0, v0 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  .line 854
    iget p1, p1, Lcom/google/android/material/checkbox/MaterialCheckBox$SavedState;->checkedState:I
    invoke-virtual { p0, p1 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setCheckedState(I)V
    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
  .registers 3
  .line 838
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatCheckBox;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v0
  .line 840
    new-instance v1, Lcom/google/android/material/checkbox/MaterialCheckBox$SavedState;
    invoke-direct { v1, v0 }, Lcom/google/android/material/checkbox/MaterialCheckBox$SavedState;-><init>(Landroid/os/Parcelable;)V
  .line 842
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getCheckedState()I
    move-result v0
    iput v0, v1, Lcom/google/android/material/checkbox/MaterialCheckBox$SavedState;->checkedState:I
    return-object v1
.end method

.method public removeOnCheckedStateChangedListener(Lcom/google/android/material/checkbox/MaterialCheckBox$OnCheckedStateChangedListener;)V
  .registers 3
  .line 435
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onCheckedStateChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public removeOnErrorChangedListener(Lcom/google/android/material/checkbox/MaterialCheckBox$OnErrorChangedListener;)V
  .registers 3
  .line 528
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onErrorChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public setButtonDrawable(I)V
  .registers 3
  .line 538
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setButtonDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 543
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonDrawable:Landroid/graphics/drawable/Drawable;
    const/4 p1, 0
  .line 544
    iput-boolean p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->usingMaterialButtonDrawable:Z
  .line 545
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->refreshButtonDrawable()V
    return-void
.end method

.method public setButtonIconDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 600
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconDrawable:Landroid/graphics/drawable/Drawable;
  .line 601
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->refreshButtonDrawable()V
    return-void
.end method

.method public setButtonIconDrawableResource(I)V
  .registers 3
  .line 586
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setButtonIconDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setButtonIconTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 627
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintList:Landroid/content/res/ColorStateList;
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 630
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintList:Landroid/content/res/ColorStateList;
  .line 631
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->refreshButtonDrawable()V
    return-void
.end method

.method public setButtonIconTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 3
  .line 655
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintMode:Landroid/graphics/PorterDuff$Mode;
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 658
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonIconTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 659
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->refreshButtonDrawable()V
    return-void
.end method

.method public setButtonTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 556
    iget-object v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonTintList:Landroid/content/res/ColorStateList;
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 559
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->buttonTintList:Landroid/content/res/ColorStateList;
  .line 560
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->refreshButtonDrawable()V
    return-void
.end method

.method public setButtonTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 2
  .line 571
    invoke-interface { p0, p1 }, Landroidx/core/widget/TintableCompoundButton;->setSupportButtonTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .line 572
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->refreshButtonDrawable()V
    return-void
.end method

.method public setCenterIfNoTextEnabled(Z)V
  .registers 2
  .line 696
    iput-boolean p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->centerIfNoTextEnabled:Z
    return-void
.end method

.method public setChecked(Z)V
  .registers 2
  .line 336
    invoke-virtual { p0, p1 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setCheckedState(I)V
    return-void
.end method

.method public setCheckedState(I)V
  .registers 5
  .line 373
    iget v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->checkedState:I
    if-eq v0, p1, :L7
  .line 374
    iput p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->checkedState:I
    const/4 v0, 0
    const/4 v1, 1
    if-ne p1, v1, :L0
    move p1, v1
    goto :L1
  :L0
    move p1, v0
  :L1
  .line 375
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setChecked(Z)V
  .line 376
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->refreshDrawableState()V
  .line 377
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setDefaultStateDescription()V
  .line 380
    iget-boolean p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->broadcasting:Z
    if-eqz p1, :L2
    return-void
  :L2
  .line 384
    iput-boolean v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->broadcasting:Z
  .line 385
    iget-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onCheckedStateChangedListeners:Ljava/util/LinkedHashSet;
    if-eqz p1, :L4
  .line 386
    invoke-virtual { p1 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/checkbox/MaterialCheckBox$OnCheckedStateChangedListener;
  .line 387
    iget v2, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->checkedState:I
    invoke-interface { v1, p0, v2 }, Lcom/google/android/material/checkbox/MaterialCheckBox$OnCheckedStateChangedListener;->onCheckedStateChangedListener(Lcom/google/android/material/checkbox/MaterialCheckBox;I)V
    goto :L3
  :L4
  .line 390
    iget p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->checkedState:I
    const/4 v1, 2
    if-eq p1, v1, :L5
    iget-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    if-eqz p1, :L5
  .line 391
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->isChecked()Z
    move-result v1
    invoke-interface { p1, p0, v1 }, Landroid/widget/CompoundButton$OnCheckedChangeListener;->onCheckedChanged(Landroid/widget/CompoundButton;Z)V
  :L5
  .line 394
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getContext()Landroid/content/Context;
    move-result-object p1
    const-class v1, Landroid/view/autofill/AutofillManager;
  .line 395
    invoke-virtual { p1, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/autofill/AutofillManager;
    if-eqz p1, :L6
  .line 397
    invoke-virtual { p1, p0 }, Landroid/view/autofill/AutofillManager;->notifyValueChanged(Landroid/view/View;)V
  :L6
  .line 401
    iput-boolean v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->broadcasting:Z
  :L7
    return-void
.end method

.method public setErrorAccessibilityLabel(Ljava/lang/CharSequence;)V
  .registers 2
  .line 494
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->errorAccessibilityLabel:Ljava/lang/CharSequence;
    return-void
.end method

.method public setErrorAccessibilityLabelResource(I)V
  .registers 3
    if-eqz p1, :L0
  .line 482
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setErrorAccessibilityLabel(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public setErrorShown(Z)V
  .registers 4
  .line 452
    iget-boolean v0, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->errorShown:Z
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 455
    iput-boolean p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->errorShown:Z
  .line 456
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->refreshDrawableState()V
  .line 458
    iget-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onErrorChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { p1 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/checkbox/MaterialCheckBox$OnErrorChangedListener;
  .line 459
    iget-boolean v1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->errorShown:Z
    invoke-interface { v0, p0, v1 }, Lcom/google/android/material/checkbox/MaterialCheckBox$OnErrorChangedListener;->onErrorChanged(Lcom/google/android/material/checkbox/MaterialCheckBox;Z)V
    goto :L1
  :L2
    return-void
.end method

.method public setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
  .registers 2
  .line 351
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->onCheckedChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;
    return-void
.end method

.method public setStateDescription(Ljava/lang/CharSequence;)V
  .registers 2
  .line 766
    iput-object p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->customStateDescription:Ljava/lang/CharSequence;
    if-nez p1, :L0
  .line 768
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setDefaultStateDescription()V
    goto :L1
  :L0
  .line 770
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatCheckBox;->setStateDescription(Ljava/lang/CharSequence;)V
  :L1
    return-void
.end method

.method public setUseMaterialThemeColors(Z)V
  .registers 2
  .line 678
    iput-boolean p1, p0, Lcom/google/android/material/checkbox/MaterialCheckBox;->useMaterialThemeColors:Z
    if-eqz p1, :L0
  .line 680
    invoke-direct { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->getMaterialThemeColorsTintList()Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-static { p0, p1 }, Landroidx/core/widget/CompoundButtonCompat;->setButtonTintList(Landroid/widget/CompoundButton;Landroid/content/res/ColorStateList;)V
    goto :L1
  :L0
    const/4 p1, 0
  .line 682
    invoke-static { p0, p1 }, Landroidx/core/widget/CompoundButtonCompat;->setButtonTintList(Landroid/widget/CompoundButton;Landroid/content/res/ColorStateList;)V
  :L1
    return-void
.end method

.method public toggle()V
  .registers 2
  .line 346
    invoke-virtual { p0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->isChecked()Z
    move-result v0
    xor-int/lit8 v0, v0, 1
    invoke-virtual { p0, v0 }, Lcom/google/android/material/checkbox/MaterialCheckBox;->setChecked(Z)V
    return-void
.end method
