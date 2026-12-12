.class public Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;
.super Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;
.source "MaterialAutoCompleteTextView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;
  }
.end annotation

.field private final static MAX_ITEMS_MEASURED:I = 15

.field private final static SWITCH_ACCESS_ACTIVITY_NAME:Ljava/lang/String; = "SwitchAccess"

.field private final accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field private dropDownBackgroundTint:Landroid/content/res/ColorStateList;

.field private final modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;

.field private final popupElevation:F

.field private final simpleItemLayout:I

.field private simpleItemSelectedColor:I

.field private simpleItemSelectedRippleColor:Landroid/content/res/ColorStateList;

.field private final tempRect:Landroid/graphics/Rect;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 87
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 92
    sget v0, Landroidx/appcompat/R$attr;->autoCompleteTextViewStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 11
    const/4 v0, 0
  .line 97
    invoke-static { p1, p2, p3, v0 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 79
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->tempRect:Landroid/graphics/Rect;
  .line 99
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getContext()Landroid/content/Context;
    move-result-object p1
  .line 101
    sget-object v3, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView:[I
    sget v5, Landroidx/appcompat/R$style;->Widget_AppCompat_AutoCompleteTextView:I
    new-array v6, v0, [I
    move-object v1, p1
    move-object v2, p2
    move v4, p3
  .line 102
    invoke-static/range { v1 .. v6 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 111
    sget p3, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView_android_inputType:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L0
  .line 112
    sget p3, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView_android_inputType:I
  .line 113
    invoke-virtual { p2, p3, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p3
    if-nez p3, :L0
    const/4 p3, 0
  .line 116
    invoke-virtual { p0, p3 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->setKeyListener(Landroid/text/method/KeyListener;)V
  :L0
  .line 120
    sget p3, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView_simpleItemLayout:I
    sget v1, Lcom/google/android/material/R$layout;->mtrl_auto_complete_simple_item:I
  .line 121
    invoke-virtual { p2, p3, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->simpleItemLayout:I
  .line 124
    sget p3, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView_android_popupElevation:I
    sget v1, Lcom/google/android/material/R$dimen;->mtrl_exposed_dropdown_menu_popup_elevation:I
  .line 125
    invoke-virtual { p2, p3, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p3
    int-to-float p3, p3
    iput p3, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->popupElevation:F
  .line 129
    sget p3, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView_dropDownBackgroundTint:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L1
  .line 130
    sget p3, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView_dropDownBackgroundTint:I
  .line 132
    invoke-virtual { p2, p3, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p3
  .line 131
    invoke-static { p3 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->dropDownBackgroundTint:Landroid/content/res/ColorStateList;
  :L1
  .line 137
    sget p3, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView_simpleItemSelectedColor:I
  .line 138
    invoke-virtual { p2, p3, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->simpleItemSelectedColor:I
  .line 140
    sget p3, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView_simpleItemSelectedRippleColor:I
  .line 141
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->simpleItemSelectedRippleColor:Landroid/content/res/ColorStateList;
  .line 146
    const-string p3, "accessibility"
  .line 147
    invoke-virtual { p1, p3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Landroid/view/accessibility/AccessibilityManager;
    iput-object p3, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
  .line 149
    new-instance p3, Landroidx/appcompat/widget/ListPopupWindow;
    invoke-direct { p3, p1 }, Landroidx/appcompat/widget/ListPopupWindow;-><init>(Landroid/content/Context;)V
    iput-object p3, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;
    const/4 p1, 1
  .line 150
    invoke-virtual { p3, p1 }, Landroidx/appcompat/widget/ListPopupWindow;->setModal(Z)V
  .line 151
    invoke-virtual { p3, p0 }, Landroidx/appcompat/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V
    const/4 p1, 2
  .line 152
    invoke-virtual { p3, p1 }, Landroidx/appcompat/widget/ListPopupWindow;->setInputMethodMode(I)V
  .line 153
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object p1
    invoke-virtual { p3, p1 }, Landroidx/appcompat/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V
  .line 154
    new-instance p1, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;
    invoke-direct { p1, p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$1;-><init>(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)V
    invoke-virtual { p3, p1 }, Landroidx/appcompat/widget/ListPopupWindow;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V
  .line 178
    sget p1, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView_simpleItems:I
    invoke-virtual { p2, p1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L2
  .line 179
    sget p1, Lcom/google/android/material/R$styleable;->MaterialAutoCompleteTextView_simpleItems:I
  .line 180
    invoke-virtual { p2, p1, v0 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p1
  .line 179
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->setSimpleItems(I)V
  :L2
  .line 183
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroidx/appcompat/widget/ListPopupWindow;
  .registers 1
  .line 72
    iget-object p0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;
    return-object p0
.end method

.method static synthetic access$100(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;Ljava/lang/Object;)Ljava/lang/CharSequence;
  .registers 2
  .line 72
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->convertSelectionToString(Ljava/lang/Object;)Ljava/lang/CharSequence;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$200(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)I
  .registers 1
  .line 72
    iget p0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->simpleItemSelectedColor:I
    return p0
.end method

.method static synthetic access$300(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)Landroid/content/res/ColorStateList;
  .registers 1
  .line 72
    iget-object p0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->simpleItemSelectedRippleColor:Landroid/content/res/ColorStateList;
    return-object p0
.end method

.method private findTextInputLayoutAncestor()Lcom/google/android/material/textfield/TextInputLayout;
  .registers 3
  .line 512
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  :L0
    if-eqz v0, :L2
  .line 514
    instance-of v1, v0, Lcom/google/android/material/textfield/TextInputLayout;
    if-eqz v1, :L1
  .line 515
    check-cast v0, Lcom/google/android/material/textfield/TextInputLayout;
    return-object v0
  :L1
  .line 517
    invoke-interface { v0 }, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    goto :L0
  :L2
    const/4 v0, 0
    return-object v0
.end method

.method private isPopupRequired()Z
  .registers 2
  .line 215
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->isTouchExplorationEnabled()Z
    move-result v0
    if-nez v0, :L1
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->isSwitchAccessEnabled()Z
    move-result v0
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

.method private isSwitchAccessEnabled()Z
  .registers 5
  .line 223
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    const/4 v1, 0
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z
    move-result v0
    if-nez v0, :L0
    goto :L2
  :L0
  .line 226
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    const/16 v2, 16
  .line 227
    invoke-virtual { v0, v2 }, Landroid/view/accessibility/AccessibilityManager;->getEnabledAccessibilityServiceList(I)Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L2
  .line 230
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/accessibilityservice/AccessibilityServiceInfo;
  .line 231
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityServiceInfo;->getSettingsActivityName()Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :L1
  .line 232
    invoke-virtual { v2 }, Landroid/accessibilityservice/AccessibilityServiceInfo;->getSettingsActivityName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "SwitchAccess"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L1
    const/4 v0, 1
    return v0
  :L2
    return v1
.end method

.method private isTouchExplorationEnabled()Z
  .registers 2
  .line 219
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private measureContentWidth()I
  .registers 13
  .line 457
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object v0
  .line 458
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->findTextInputLayoutAncestor()Lcom/google/android/material/textfield/TextInputLayout;
    move-result-object v1
    const/4 v2, 0
    if-eqz v0, :L6
    if-nez v1, :L0
    goto/16 :L6
  :L0
  .line 467
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getMeasuredWidth()I
    move-result v3
    invoke-static { v3, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
  .line 469
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getMeasuredHeight()I
    move-result v4
    invoke-static { v4, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v4
  .line 472
    iget-object v5, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;
    invoke-virtual { v5 }, Landroidx/appcompat/widget/ListPopupWindow;->getSelectedItemPosition()I
    move-result v5
    invoke-static { v2, v5 }, Ljava/lang/Math;->max(II)I
    move-result v5
  .line 473
    invoke-interface { v0 }, Landroid/widget/ListAdapter;->getCount()I
    move-result v6
    add-int/lit8 v5, v5, 15
    invoke-static { v6, v5 }, Ljava/lang/Math;->min(II)I
    move-result v5
    add-int/lit8 v6, v5, -15
  .line 474
    invoke-static { v2, v6 }, Ljava/lang/Math;->max(II)I
    move-result v6
    const/4 v7, 0
    move v8, v6
    move-object v9, v7
    move v6, v2
  :L1
    if-ge v8, v5, :L4
  .line 476
    invoke-interface { v0, v8 }, Landroid/widget/ListAdapter;->getItemViewType(I)I
    move-result v10
    if-eq v10, v2, :L2
    move-object v9, v7
    move v2, v10
  :L2
  .line 481
    invoke-interface { v0, v8, v9, v1 }, Landroid/widget/ListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v9
  .line 482
    invoke-virtual { v9 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v10
    if-nez v10, :L3
  .line 483
    new-instance v10, Landroid/view/ViewGroup$LayoutParams;
    const/4 v11, -2
    invoke-direct { v10, v11, v11 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-virtual { v9, v10 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 487
    invoke-virtual { v9, v3, v4 }, Landroid/view/View;->measure(II)V
  .line 488
    invoke-virtual { v9 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v10
    invoke-static { v6, v10 }, Ljava/lang/Math;->max(II)I
    move-result v6
    add-int/lit8 v8, v8, 1
    goto :L1
  :L4
  .line 491
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;
    invoke-virtual { v0 }, Landroidx/appcompat/widget/ListPopupWindow;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L5
  .line 493
    iget-object v2, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->tempRect:Landroid/graphics/Rect;
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/Drawable;->getPadding(Landroid/graphics/Rect;)Z
  .line 494
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->tempRect:Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->left:I
    iget-object v2, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->tempRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->right:I
    add-int/2addr v0, v2
    add-int/2addr v6, v0
  :L5
  .line 497
    invoke-virtual { v1 }, Lcom/google/android/material/textfield/TextInputLayout;->getEndIconView()Lcom/google/android/material/internal/CheckableImageButton;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->getMeasuredWidth()I
    move-result v0
    add-int/2addr v6, v0
    return v6
  :L6
    return v2
.end method

.method private onInputTypeChanged()V
  .registers 2
  .line 504
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->findTextInputLayoutAncestor()Lcom/google/android/material/textfield/TextInputLayout;
    move-result-object v0
    if-eqz v0, :L0
  .line 506
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateEditTextBoxBackgroundIfNeeded()V
  :L0
    return-void
.end method

.method public dismissDropDown()V
  .registers 2
  .line 197
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->isPopupRequired()Z
    move-result v0
    if-eqz v0, :L0
  .line 198
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;
    invoke-virtual { v0 }, Landroidx/appcompat/widget/ListPopupWindow;->dismiss()V
    goto :L1
  :L0
  .line 200
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->dismissDropDown()V
  :L1
    return-void
.end method

.method public getDropDownBackgroundTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 327
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->dropDownBackgroundTint:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getHint()Ljava/lang/CharSequence;
  .registers 3
  .line 433
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->findTextInputLayoutAncestor()Lcom/google/android/material/textfield/TextInputLayout;
    move-result-object v0
    if-eqz v0, :L0
  .line 434
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->isProvidingHint()Z
    move-result v1
    if-eqz v1, :L0
  .line 435
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->getHint()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
  :L0
  .line 437
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->getHint()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method public getPopupElevation()F
  .registers 2
  .line 403
    iget v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->popupElevation:F
    return v0
.end method

.method public getSimpleItemSelectedColor()I
  .registers 2
  .line 355
    iget v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->simpleItemSelectedColor:I
    return v0
.end method

.method public getSimpleItemSelectedRippleColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 385
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->simpleItemSelectedRippleColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .line 408
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->onAttachedToWindow()V
  .line 413
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->findTextInputLayoutAncestor()Lcom/google/android/material/textfield/TextInputLayout;
    move-result-object v0
    if-eqz v0, :L0
  .line 415
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->isProvidingHint()Z
    move-result v0
    if-eqz v0, :L0
  .line 416
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->getHint()Ljava/lang/CharSequence;
    move-result-object v0
    if-nez v0, :L0
  .line 417
    invoke-static { }, Lcom/google/android/material/internal/ManufacturerUtils;->isMeizuDevice()Z
    move-result v0
    if-eqz v0, :L0
  .line 418
    const-string v0, ""
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->setHint(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .line 424
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->onDetachedFromWindow()V
  .line 425
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;
    invoke-virtual { v0 }, Landroidx/appcompat/widget/ListPopupWindow;->dismiss()V
    return-void
.end method

.method protected onMeasure(II)V
  .registers 4
  .line 442
    invoke-super { p0, p1, p2 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->onMeasure(II)V
  .line 446
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result p2
    const/high16 v0, -32768
    if-ne p2, v0, :L0
  .line 447
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getMeasuredWidth()I
    move-result p2
  .line 450
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->measureContentWidth()I
    move-result v0
    invoke-static { p2, v0 }, Ljava/lang/Math;->max(II)I
    move-result p2
  .line 451
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
  .line 449
    invoke-static { p2, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
  .line 452
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getMeasuredHeight()I
    move-result p2
  .line 448
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->setMeasuredDimension(II)V
  :L0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
  .registers 3
  .line 206
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->isPopupRequired()Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 211
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->onWindowFocusChanged(Z)V
    return-void
.end method

.method public setAdapter(Landroid/widget/ListAdapter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T::",
      "Landroid/widget/ListAdapter;",
      ":",
      "Landroid/widget/Filterable;",
      ">(TT;)V"
    }
  .end annotation
  .registers 3
  .line 242
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V
  .line 243
    iget-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V
    return-void
.end method

.method public setDropDownBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 390
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->setDropDownBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 391
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;
    if-eqz v0, :L0
  .line 392
    invoke-virtual { v0, p1 }, Landroidx/appcompat/widget/ListPopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
  :L0
    return-void
.end method

.method public setDropDownBackgroundTint(I)V
  .registers 2
  .line 294
    invoke-static { p1 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->setDropDownBackgroundTintList(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setDropDownBackgroundTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 310
    iput-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->dropDownBackgroundTint:Landroid/content/res/ColorStateList;
  .line 311
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getDropDownBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 312
    instance-of v0, p1, Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L0
  .line 313
    check-cast p1, Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->dropDownBackgroundTint:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method public setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V
  .registers 3
  .line 254
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V
  .line 255
    iget-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getOnItemSelectedListener()Landroid/widget/AdapterView$OnItemSelectedListener;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/ListPopupWindow;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V
    return-void
.end method

.method public setRawInputType(I)V
  .registers 2
  .line 248
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->setRawInputType(I)V
  .line 249
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->onInputTypeChanged()V
    return-void
.end method

.method public setSimpleItemSelectedColor(I)V
  .registers 2
  .line 341
    iput p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->simpleItemSelectedColor:I
  .line 342
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object p1
    instance-of p1, p1, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;
    if-eqz p1, :L0
  .line 343
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->updateSelectedItemColorStateList()V
  :L0
    return-void
.end method

.method public setSimpleItemSelectedRippleColor(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 370
    iput-object p1, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->simpleItemSelectedRippleColor:Landroid/content/res/ColorStateList;
  .line 371
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object p1
    instance-of p1, p1, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;
    if-eqz p1, :L0
  .line 372
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;->updateSelectedItemColorStateList()V
  :L0
    return-void
.end method

.method public setSimpleItems(I)V
  .registers 3
  .line 267
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->setSimpleItems([Ljava/lang/String;)V
    return-void
.end method

.method public setSimpleItems([Ljava/lang/String;)V
  .registers 5
  .line 279
    new-instance v0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->getContext()Landroid/content/Context;
    move-result-object v1
    iget v2, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->simpleItemLayout:I
    invoke-direct { v0, p0, v1, v2, p1 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView$MaterialArrayAdapter;-><init>(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;Landroid/content/Context;I[Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V
    return-void
.end method

.method public showDropDown()V
  .registers 2
  .line 188
    invoke-direct { p0 }, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->isPopupRequired()Z
    move-result v0
    if-eqz v0, :L0
  .line 189
    iget-object v0, p0, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->modalListPopup:Landroidx/appcompat/widget/ListPopupWindow;
    invoke-virtual { v0 }, Landroidx/appcompat/widget/ListPopupWindow;->show()V
    goto :L1
  :L0
  .line 191
    invoke-super { p0 }, Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;->showDropDown()V
  :L1
    return-void
.end method
