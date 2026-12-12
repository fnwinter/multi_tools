.class Lcom/google/android/material/textfield/EndCompoundLayout;
.super Landroid/widget/LinearLayout;
.source "EndCompoundLayout.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;
  }
.end annotation

.field private final accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field private editText:Landroid/widget/EditText;

.field private final editTextWatcher:Landroid/text/TextWatcher;

.field private final endIconChangedListeners:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet<",
      "Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;",
      ">;"
    }
  .end annotation
.end field

.field private final endIconDelegates:Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;

.field private final endIconFrame:Landroid/widget/FrameLayout;

.field private endIconMinSize:I

.field private endIconMode:I

.field private endIconOnLongClickListener:Landroid/view/View$OnLongClickListener;

.field private endIconScaleType:Landroid/widget/ImageView$ScaleType;

.field private endIconTintList:Landroid/content/res/ColorStateList;

.field private endIconTintMode:Landroid/graphics/PorterDuff$Mode;

.field private final endIconView:Lcom/google/android/material/internal/CheckableImageButton;

.field private errorIconOnLongClickListener:Landroid/view/View$OnLongClickListener;

.field private errorIconTintList:Landroid/content/res/ColorStateList;

.field private errorIconTintMode:Landroid/graphics/PorterDuff$Mode;

.field private final errorIconView:Lcom/google/android/material/internal/CheckableImageButton;

.field private hintExpanded:Z

.field private final onEditTextAttachedListener:Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;

.field private suffixText:Ljava/lang/CharSequence;

.field private final suffixTextView:Landroid/widget/TextView;

.field final textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;

.field private touchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

.method constructor <init>(Lcom/google/android/material/textfield/TextInputLayout;Landroidx/appcompat/widget/TintTypedArray;)V
  .registers 9
  .line 148
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/TextInputLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v0, 0
  .line 93
    iput v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMode:I
  .line 94
    new-instance v1, Ljava/util/LinkedHashSet;
    invoke-direct { v1 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconChangedListeners:Ljava/util/LinkedHashSet;
  .line 111
    new-instance v1, Lcom/google/android/material/textfield/EndCompoundLayout$1;
    invoke-direct { v1, p0 }, Lcom/google/android/material/textfield/EndCompoundLayout$1;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
    iput-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->editTextWatcher:Landroid/text/TextWatcher;
  .line 124
    new-instance v1, Lcom/google/android/material/textfield/EndCompoundLayout$2;
    invoke-direct { v1, p0 }, Lcom/google/android/material/textfield/EndCompoundLayout$2;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
    iput-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->onEditTextAttachedListener:Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;
  .line 151
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "accessibility"
    invoke-virtual { v2, v3 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/view/accessibility/AccessibilityManager;
    iput-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
  .line 153
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    const/16 v2, 8
  .line 155
    invoke-virtual { p0, v2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setVisibility(I)V
  .line 156
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setOrientation(I)V
  .line 157
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;
    const v3, 8388613
    const/4 v4, -2
    const/4 v5, -1
    invoke-direct { v0, v4, v5, v3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 163
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-direct { v0, v3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconFrame:Landroid/widget/FrameLayout;
  .line 164
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 165
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { v2, v4, v5 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 168
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v2
  .line 169
    sget v3, Lcom/google/android/material/R$id;->text_input_error_icon:I
    invoke-direct { p0, p0, v2, v3 }, Lcom/google/android/material/textfield/EndCompoundLayout;->createIconView(Landroid/view/ViewGroup;Landroid/view/LayoutInflater;I)Lcom/google/android/material/internal/CheckableImageButton;
    move-result-object v3
    iput-object v3, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
  .line 170
    sget v4, Lcom/google/android/material/R$id;->text_input_end_icon:I
    invoke-direct { p0, v0, v2, v4 }, Lcom/google/android/material/textfield/EndCompoundLayout;->createIconView(Landroid/view/ViewGroup;Landroid/view/LayoutInflater;I)Lcom/google/android/material/internal/CheckableImageButton;
    move-result-object v2
    iput-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
  .line 171
    new-instance v4, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;
    invoke-direct { v4, p0, p2 }, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;Landroidx/appcompat/widget/TintTypedArray;)V
    iput-object v4, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconDelegates:Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;
  .line 173
    new-instance v4, Landroidx/appcompat/widget/AppCompatTextView;
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v5
    invoke-direct { v4, v5 }, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V
    iput-object v4, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
  .line 175
    invoke-direct { p0, p2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->initErrorIconView(Landroidx/appcompat/widget/TintTypedArray;)V
  .line 176
    invoke-direct { p0, p2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->initEndIconView(Landroidx/appcompat/widget/TintTypedArray;)V
  .line 177
    invoke-direct { p0, p2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->initSuffixTextView(Landroidx/appcompat/widget/TintTypedArray;)V
  .line 179
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
  .line 181
    invoke-virtual { p0, v4 }, Lcom/google/android/material/textfield/EndCompoundLayout;->addView(Landroid/view/View;)V
  .line 182
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->addView(Landroid/view/View;)V
  .line 183
    invoke-virtual { p0, v3 }, Lcom/google/android/material/textfield/EndCompoundLayout;->addView(Landroid/view/View;)V
  .line 185
    invoke-virtual { p1, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->addOnEditTextAttachedListener(Lcom/google/android/material/textfield/TextInputLayout$OnEditTextAttachedListener;)V
  .line 186
    new-instance p1, Lcom/google/android/material/textfield/EndCompoundLayout$3;
    invoke-direct { p1, p0 }, Lcom/google/android/material/textfield/EndCompoundLayout$3;-><init>(Lcom/google/android/material/textfield/EndCompoundLayout;)V
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/textfield/EndCompoundLayout;)Landroid/widget/EditText;
  .registers 1
  .line 81
    iget-object p0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->editText:Landroid/widget/EditText;
    return-object p0
.end method

.method static synthetic access$002(Lcom/google/android/material/textfield/EndCompoundLayout;Landroid/widget/EditText;)Landroid/widget/EditText;
  .registers 2
  .line 81
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->editText:Landroid/widget/EditText;
    return-object p1
.end method

.method static synthetic access$100(Lcom/google/android/material/textfield/EndCompoundLayout;)Landroid/text/TextWatcher;
  .registers 1
  .line 81
    iget-object p0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->editTextWatcher:Landroid/text/TextWatcher;
    return-object p0
.end method

.method static synthetic access$200(Lcom/google/android/material/textfield/EndCompoundLayout;Lcom/google/android/material/textfield/EndIconDelegate;)V
  .registers 2
  .line 81
    invoke-direct { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setOnFocusChangeListenersIfNeeded(Lcom/google/android/material/textfield/EndIconDelegate;)V
    return-void
.end method

.method static synthetic access$300(Lcom/google/android/material/textfield/EndCompoundLayout;)V
  .registers 1
  .line 81
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->addTouchExplorationStateChangeListenerIfNeeded()V
    return-void
.end method

.method static synthetic access$400(Lcom/google/android/material/textfield/EndCompoundLayout;)V
  .registers 1
  .line 81
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->removeTouchExplorationStateChangeListenerIfNeeded()V
    return-void
.end method

.method private addTouchExplorationStateChangeListenerIfNeeded()V
  .registers 3
  .line 422
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->touchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    if-eqz v0, :L0
  .line 424
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isAttachedToWindow()Z
    move-result v0
    if-eqz v0, :L0
  .line 425
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->touchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
    invoke-virtual { v0, v1 }, Landroid/view/accessibility/AccessibilityManager;->addTouchExplorationStateChangeListener(Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;)Z
  :L0
    return-void
.end method

.method private createIconView(Landroid/view/ViewGroup;Landroid/view/LayoutInflater;I)Lcom/google/android/material/internal/CheckableImageButton;
  .registers 6
  .line 202
    sget v0, Lcom/google/android/material/R$layout;->design_text_input_end_icon:I
    const/4 v1, 0
  .line 203
    invoke-virtual { p2, v0, p1, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/internal/CheckableImageButton;
  .line 205
    invoke-virtual { p1, p3 }, Lcom/google/android/material/internal/CheckableImageButton;->setId(I)V
  .line 206
    invoke-static { p1 }, Lcom/google/android/material/textfield/IconHelper;->setCompatRippleBackgroundIfNeeded(Lcom/google/android/material/internal/CheckableImageButton;)V
  .line 207
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-static { p2 }, Lcom/google/android/material/resources/MaterialResources;->isFontScaleAtLeast1_3(Landroid/content/Context;)Z
    move-result p2
    if-eqz p2, :L0
  .line 209
    invoke-virtual { p1 }, Lcom/google/android/material/internal/CheckableImageButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    check-cast p2, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 210
    invoke-virtual { p2, v1 }, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V
  :L0
    return-object p1
.end method

.method private dispatchOnEndIconChanged(I)V
  .registers 5
  .line 788
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;
  .line 789
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-interface { v1, v2, p1 }, Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;->onEndIconChanged(Lcom/google/android/material/textfield/TextInputLayout;I)V
    goto :L0
  :L1
    return-void
.end method

.method private getIconResId(Lcom/google/android/material/textfield/EndIconDelegate;)I
  .registers 3
  .line 438
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconDelegates:Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;
    invoke-static { v0 }, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->access$500(Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;)I
    move-result v0
    if-nez v0, :L0
  .line 439
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndIconDelegate;->getIconDrawableResId()I
    move-result p1
    return p1
  :L0
    return v0
.end method

.method private initEndIconView(Landroidx/appcompat/widget/TintTypedArray;)V
  .registers 7
  .line 240
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_passwordToggleEnabled:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    const/4 v1, 0
    const/4 v2, -1
    if-nez v0, :L1
  .line 242
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconTint:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 245
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v3, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconTint:I
  .line 244
    invoke-static { v0, p1, v3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
  :L0
  .line 248
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconTintMode:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L1
  .line 249
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconTintMode:I
  .line 251
    invoke-virtual { p1, v0, v2 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result v0
  .line 250
    invoke-static { v0, v1 }, Lcom/google/android/material/internal/ViewUtils;->parseTintMode(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintMode:Landroid/graphics/PorterDuff$Mode;
  :L1
  .line 254
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconMode:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    const/4 v3, 0
    if-eqz v0, :L3
  .line 256
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconMode:I
    invoke-virtual { p1, v0, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconMode(I)V
  .line 257
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconContentDescription:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L2
  .line 258
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconContentDescription:I
  .line 259
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 258
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconContentDescription(Ljava/lang/CharSequence;)V
  :L2
  .line 261
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconCheckable:I
    const/4 v1, 1
    invoke-virtual { p1, v0, v1 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconCheckable(Z)V
    goto :L6
  :L3
  .line 262
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_passwordToggleEnabled:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L6
  .line 264
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_passwordToggleTint:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L4
  .line 267
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v4, Lcom/google/android/material/R$styleable;->TextInputLayout_passwordToggleTint:I
  .line 266
    invoke-static { v0, p1, v4 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
  :L4
  .line 269
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_passwordToggleTintMode:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L5
  .line 270
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_passwordToggleTintMode:I
  .line 272
    invoke-virtual { p1, v0, v2 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result v0
  .line 271
    invoke-static { v0, v1 }, Lcom/google/android/material/internal/ViewUtils;->parseTintMode(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintMode:Landroid/graphics/PorterDuff$Mode;
  :L5
  .line 274
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_passwordToggleEnabled:I
  .line 275
    invoke-virtual { p1, v0, v3 }, Landroidx/appcompat/widget/TintTypedArray;->getBoolean(IZ)Z
    move-result v0
  .line 276
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconMode(I)V
  .line 277
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_passwordToggleContentDescription:I
  .line 278
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 277
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconContentDescription(Ljava/lang/CharSequence;)V
  :L6
  .line 280
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconMinSize:I
  .line 283
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v3, Lcom/google/android/material/R$dimen;->mtrl_min_touch_target_size:I
    invoke-virtual { v1, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 281
    invoke-virtual { p1, v0, v1 }, Landroidx/appcompat/widget/TintTypedArray;->getDimensionPixelSize(II)I
    move-result v0
  .line 280
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconMinSize(I)V
  .line 284
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconScaleType:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L7
  .line 285
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_endIconScaleType:I
  .line 286
    invoke-virtual { p1, v0, v2 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result p1
    invoke-static { p1 }, Lcom/google/android/material/textfield/IconHelper;->convertScaleType(I)Landroid/widget/ImageView$ScaleType;
    move-result-object p1
  .line 285
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconScaleType(Landroid/widget/ImageView$ScaleType;)V
  :L7
    return-void
.end method

.method private initErrorIconView(Landroidx/appcompat/widget/TintTypedArray;)V
  .registers 4
  .line 216
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_errorIconTint:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 219
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$styleable;->TextInputLayout_errorIconTint:I
  .line 218
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroidx/appcompat/widget/TintTypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintList:Landroid/content/res/ColorStateList;
  :L0
  .line 221
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_errorIconTintMode:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L1
  .line 222
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_errorIconTintMode:I
    const/4 v1, -1
  .line 224
    invoke-virtual { p1, v0, v1 }, Landroidx/appcompat/widget/TintTypedArray;->getInt(II)I
    move-result v0
    const/4 v1, 0
  .line 223
    invoke-static { v0, v1 }, Lcom/google/android/material/internal/ViewUtils;->parseTintMode(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintMode:Landroid/graphics/PorterDuff$Mode;
  :L1
  .line 226
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_errorIconDrawable:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L2
  .line 227
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_errorIconDrawable:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setErrorIconDrawable(Landroid/graphics/drawable/Drawable;)V
  :L2
  .line 229
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
  .line 230
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$string;->error_icon_content_description:I
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object v0
  .line 229
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/CheckableImageButton;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 231
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    const/4 v0, 2
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/CheckableImageButton;->setImportantForAccessibility(I)V
  .line 232
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/CheckableImageButton;->setClickable(Z)V
  .line 233
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/CheckableImageButton;->setPressable(Z)V
  .line 234
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/CheckableImageButton;->setCheckable(Z)V
  .line 235
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/internal/CheckableImageButton;->setFocusable(Z)V
    return-void
.end method

.method private initSuffixTextView(Landroidx/appcompat/widget/TintTypedArray;)V
  .registers 6
  .line 292
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 293
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    sget v1, Lcom/google/android/material/R$id;->textinput_suffix_text:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setId(I)V
  .line 294
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v2, -2
    const/high16 v3, 17056
    invoke-direct { v1, v2, v2, v3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 299
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V
  .line 301
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_suffixTextAppearance:I
    const/4 v1, 0
  .line 302
    invoke-virtual { p1, v0, v1 }, Landroidx/appcompat/widget/TintTypedArray;->getResourceId(II)I
    move-result v0
  .line 301
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setSuffixTextAppearance(I)V
  .line 303
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_suffixTextColor:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 304
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_suffixTextColor:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setSuffixTextColor(Landroid/content/res/ColorStateList;)V
  :L0
  .line 306
    sget v0, Lcom/google/android/material/R$styleable;->TextInputLayout_suffixText:I
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/TintTypedArray;->getText(I)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setSuffixText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method private removeTouchExplorationStateChangeListenerIfNeeded()V
  .registers 3
  .line 431
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->touchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    if-eqz v1, :L0
  .line 432
    invoke-virtual { v1, v0 }, Landroid/view/accessibility/AccessibilityManager;->removeTouchExplorationStateChangeListener(Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;)Z
  :L0
    return-void
.end method

.method private setOnFocusChangeListenersIfNeeded(Lcom/google/android/material/textfield/EndIconDelegate;)V
  .registers 4
  .line 459
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->editText:Landroid/widget/EditText;
    if-nez v0, :L0
    goto :L2
  :L0
  .line 462
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndIconDelegate;->getOnEditTextFocusChangeListener()Landroid/view/View$OnFocusChangeListener;
    move-result-object v0
    if-eqz v0, :L1
  .line 463
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndIconDelegate;->getOnEditTextFocusChangeListener()Landroid/view/View$OnFocusChangeListener;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V
  :L1
  .line 465
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndIconDelegate;->getOnIconViewFocusChangeListener()Landroid/view/View$OnFocusChangeListener;
    move-result-object v0
    if-eqz v0, :L2
  .line 466
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndIconDelegate;->getOnIconViewFocusChangeListener()Landroid/view/View$OnFocusChangeListener;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V
  :L2
    return-void
.end method

.method private setUpDelegate(Lcom/google/android/material/textfield/EndIconDelegate;)V
  .registers 2
  .line 409
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndIconDelegate;->setUp()V
  .line 411
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndIconDelegate;->getTouchExplorationStateChangeListener()Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->touchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
  .line 412
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->addTouchExplorationStateChangeListenerIfNeeded()V
    return-void
.end method

.method private tearDownDelegate(Lcom/google/android/material/textfield/EndIconDelegate;)V
  .registers 3
  .line 416
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->removeTouchExplorationStateChangeListenerIfNeeded()V
    const/4 v0, 0
  .line 417
    iput-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->touchExplorationStateChangeListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
  .line 418
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/EndIconDelegate;->tearDown()V
    return-void
.end method

.method private tintEndIconOnError(Z)V
  .registers 5
    if-eqz p1, :L0
  .line 794
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-eqz p1, :L0
  .line 797
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-static { p1 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 798
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->getErrorCurrentTextColors()I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setTint(I)V
  .line 799
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
  :L0
  .line 801
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-static { p1, v0, v1, v2 }, Lcom/google/android/material/textfield/IconHelper;->applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method private updateEndLayoutVisibility()V
  .registers 5
  .line 778
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconFrame:Landroid/widget/FrameLayout;
  .line 779
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CheckableImageButton;->getVisibility()I
    move-result v1
    const/4 v2, 0
    const/16 v3, 8
    if-nez v1, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isErrorIconVisible()Z
    move-result v1
    if-nez v1, :L0
    move v1, v2
    goto :L1
  :L0
    move v1, v3
  :L1
  .line 778
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 781
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixText:Ljava/lang/CharSequence;
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->hintExpanded:Z
    if-nez v0, :L2
    move v0, v2
    goto :L3
  :L2
    move v0, v3
  :L3
  .line 783
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isEndIconVisible()Z
    move-result v1
    if-nez v1, :L5
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isErrorIconVisible()Z
    move-result v1
    if-nez v1, :L5
    if-nez v0, :L4
    goto :L5
  :L4
    move v2, v3
  :L5
  .line 784
    invoke-virtual { p0, v2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setVisibility(I)V
    return-void
.end method

.method private updateErrorIconVisibility()V
  .registers 4
  .line 765
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getErrorIconDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
  .line 766
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->isErrorEnabled()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
  .line 767
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->shouldShowError()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    move v0, v1
  :L1
  .line 768
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    if-eqz v0, :L2
    goto :L3
  :L2
    const/16 v1, 8
  :L3
    invoke-virtual { v2, v1 }, Lcom/google/android/material/internal/CheckableImageButton;->setVisibility(I)V
  .line 769
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateEndLayoutVisibility()V
  .line 770
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateSuffixTextViewPadding()V
  .line 771
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->hasEndIcon()Z
    move-result v0
    if-nez v0, :L4
  .line 772
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateDummyDrawables()Z
  :L4
    return-void
.end method

.method private updateSuffixTextVisibility()V
  .registers 4
  .line 707
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getVisibility()I
    move-result v0
  .line 708
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixText:Ljava/lang/CharSequence;
    const/4 v2, 0
    if-eqz v1, :L0
    iget-boolean v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->hintExpanded:Z
    if-nez v1, :L0
    move v1, v2
    goto :L1
  :L0
    const/16 v1, 8
  :L1
    if-eq v0, v1, :L3
  .line 710
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconDelegate()Lcom/google/android/material/textfield/EndIconDelegate;
    move-result-object v0
    if-nez v1, :L2
    const/4 v2, 1
  :L2
    invoke-virtual { v0, v2 }, Lcom/google/android/material/textfield/EndIconDelegate;->onSuffixVisibilityChanged(Z)V
  :L3
  .line 712
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateEndLayoutVisibility()V
  .line 715
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 716
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->updateDummyDrawables()Z
    return-void
.end method

.method addOnEndIconChangedListener(Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;)V
  .registers 3
  .line 585
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method checkEndIcon()V
  .registers 2
  .line 508
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->performClick()Z
  .line 510
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->jumpDrawablesToCurrentState()V
    return-void
.end method

.method clearOnEndIconChangedListeners()V
  .registers 2
  .line 593
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->clear()V
    return-void
.end method

.method getCurrentEndIconView()Lcom/google/android/material/internal/CheckableImageButton;
  .registers 2
  .line 750
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isErrorIconVisible()Z
    move-result v0
    if-eqz v0, :L0
  .line 751
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    return-object v0
  :L0
  .line 752
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->hasEndIcon()Z
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isEndIconVisible()Z
    move-result v0
    if-eqz v0, :L1
  .line 753
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    return-object v0
  :L1
    const/4 v0, 0
    return-object v0
.end method

.method getEndIconContentDescription()Ljava/lang/CharSequence;
  .registers 2
  .line 542
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method getEndIconDelegate()Lcom/google/android/material/textfield/EndIconDelegate;
  .registers 3
  .line 347
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconDelegates:Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;
    iget v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMode:I
    invoke-virtual { v0, v1 }, Lcom/google/android/material/textfield/EndCompoundLayout$EndIconDelegates;->get(I)Lcom/google/android/material/textfield/EndIconDelegate;
    move-result-object v0
    return-object v0
.end method

.method getEndIconDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 527
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method getEndIconMinSize()I
  .registers 2
  .line 571
    iget v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMinSize:I
    return v0
.end method

.method getEndIconMode()I
  .registers 2
  .line 352
    iget v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMode:I
    return v0
.end method

.method getEndIconScaleType()Landroid/widget/ImageView$ScaleType;
  .registers 2
  .line 581
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconScaleType:Landroid/widget/ImageView$ScaleType;
    return-object v0
.end method

.method getEndIconView()Lcom/google/android/material/internal/CheckableImageButton;
  .registers 2
  .line 343
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    return-object v0
.end method

.method getErrorIconDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 321
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method getPasswordVisibilityToggleContentDescription()Ljava/lang/CharSequence;
  .registers 2
  .line 653
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    return-object v0
.end method

.method getPasswordVisibilityToggleDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 648
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    return-object v0
.end method

.method getSuffixText()Ljava/lang/CharSequence;
  .registers 2
  .line 612
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixText:Ljava/lang/CharSequence;
    return-object v0
.end method

.method getSuffixTextColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 625
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v0
    return-object v0
.end method

.method getSuffixTextEndOffset()I
  .registers 4
  .line 736
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isEndIconVisible()Z
    move-result v0
    if-nez v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isErrorIconVisible()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
  .line 737
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
  .line 738
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->getMeasuredWidth()I
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
  .line 739
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CheckableImageButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;
    invoke-virtual { v1 }, Landroid/view/ViewGroup$MarginLayoutParams;->getMarginStart()I
    move-result v1
    add-int/2addr v0, v1
  :L2
  .line 743
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getPaddingEnd()I
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
  .line 744
    invoke-virtual { v2 }, Landroid/widget/TextView;->getPaddingEnd()I
    move-result v2
    add-int/2addr v1, v2
    add-int/2addr v1, v0
    return v1
.end method

.method getSuffixTextView()Landroid/widget/TextView;
  .registers 2
  .line 601
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    return-object v0
.end method

.method hasEndIcon()Z
  .registers 2
  .line 597
    iget v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMode:I
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isEndIconCheckable()Z
  .registers 2
  .line 500
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->isCheckable()Z
    move-result v0
    return v0
.end method

.method isEndIconChecked()Z
  .registers 2
  .line 504
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->hasEndIcon()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->isChecked()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isEndIconVisible()Z
  .registers 2
  .line 484
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconFrame:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getVisibility()I
    move-result v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->getVisibility()I
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isErrorIconVisible()Z
  .registers 2
  .line 760
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->getVisibility()I
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method isPasswordVisibilityToggleEnabled()Z
  .registers 3
  .line 657
    iget v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMode:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    return v1
  :L0
    const/4 v0, 0
    return v0
.end method

.method onHintStateChanged(Z)V
  .registers 2
  .line 690
    iput-boolean p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->hintExpanded:Z
  .line 691
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateSuffixTextVisibility()V
    return-void
.end method

.method onTextInputBoxStateUpdated()V
  .registers 2
  .line 695
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateErrorIconVisibility()V
  .line 698
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->refreshErrorIconDrawableState()V
  .line 699
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->refreshEndIconDrawableState()V
  .line 701
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconDelegate()Lcom/google/android/material/textfield/EndIconDelegate;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndIconDelegate;->shouldTintIconOnError()Z
    move-result v0
    if-eqz v0, :L0
  .line 702
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->shouldShowError()Z
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->tintEndIconOnError(Z)V
  :L0
    return-void
.end method

.method refreshEndIconDrawableState()V
  .registers 4
  .line 492
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/textfield/IconHelper;->refreshIconDrawableState(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method refreshErrorIconDrawableState()V
  .registers 4
  .line 471
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintList:Landroid/content/res/ColorStateList;
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/textfield/IconHelper;->refreshIconDrawableState(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method refreshIconState(Z)V
  .registers 6
  .line 388
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconDelegate()Lcom/google/android/material/textfield/EndIconDelegate;
    move-result-object v0
  .line 389
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndIconDelegate;->isIconCheckable()Z
    move-result v1
    const/4 v2, 1
    if-eqz v1, :L0
  .line 390
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v1 }, Lcom/google/android/material/internal/CheckableImageButton;->isChecked()Z
    move-result v1
  .line 391
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndIconDelegate;->isIconChecked()Z
    move-result v3
    if-eq v1, v3, :L0
  .line 392
    iget-object v3, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    xor-int/2addr v1, v2
    invoke-virtual { v3, v1 }, Lcom/google/android/material/internal/CheckableImageButton;->setChecked(Z)V
    move v1, v2
    goto :L1
  :L0
    const/4 v1, 0
  :L1
  .line 396
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndIconDelegate;->isIconActivable()Z
    move-result v3
    if-eqz v3, :L2
  .line 397
    iget-object v3, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v3 }, Lcom/google/android/material/internal/CheckableImageButton;->isActivated()Z
    move-result v3
  .line 398
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/EndIconDelegate;->isIconActivated()Z
    move-result v0
    if-eq v3, v0, :L2
    xor-int/lit8 v0, v3, 1
  .line 399
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconActivated(Z)V
    goto :L3
  :L2
    move v2, v1
  :L3
    if-nez p1, :L5
    if-eqz v2, :L4
    goto :L5
  :L4
    return-void
  :L5
  .line 404
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->refreshEndIconDrawableState()V
    return-void
.end method

.method removeOnEndIconChangedListener(Lcom/google/android/material/textfield/TextInputLayout$OnEndIconChangedListener;)V
  .registers 3
  .line 589
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method setEndIconActivated(Z)V
  .registers 3
  .line 488
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setActivated(Z)V
    return-void
.end method

.method setEndIconCheckable(Z)V
  .registers 3
  .line 496
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setCheckable(Z)V
    return-void
.end method

.method setEndIconContentDescription(I)V
  .registers 3
    if-eqz p1, :L0
  .line 531
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method setEndIconContentDescription(Ljava/lang/CharSequence;)V
  .registers 3
  .line 535
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconContentDescription()Ljava/lang/CharSequence;
    move-result-object v0
    if-eq v0, p1, :L0
  .line 536
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setContentDescription(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method setEndIconDrawable(I)V
  .registers 3
    if-eqz p1, :L0
  .line 514
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method setEndIconDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 5
  .line 518
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    if-eqz p1, :L0
  .line 520
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-static { p1, v0, v1, v2 }, Lcom/google/android/material/textfield/IconHelper;->applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
  .line 521
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->refreshEndIconDrawableState()V
  :L0
    return-void
.end method

.method setEndIconMinSize(I)V
  .registers 3
    if-ltz p1, :L1
  .line 563
    iget v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMinSize:I
    if-eq p1, v0, :L0
  .line 564
    iput p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMinSize:I
  .line 565
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-static { v0, p1 }, Lcom/google/android/material/textfield/IconHelper;->setIconMinSize(Lcom/google/android/material/internal/CheckableImageButton;I)V
  .line 566
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-static { v0, p1 }, Lcom/google/android/material/textfield/IconHelper;->setIconMinSize(Lcom/google/android/material/internal/CheckableImageButton;I)V
  :L0
    return-void
  :L1
  .line 561
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "endIconSize cannot be less than 0"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method setEndIconMode(I)V
  .registers 6
  .line 356
    iget v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMode:I
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 359
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconDelegate()Lcom/google/android/material/textfield/EndIconDelegate;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->tearDownDelegate(Lcom/google/android/material/textfield/EndIconDelegate;)V
  .line 360
    iget v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMode:I
  .line 361
    iput p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMode:I
  .line 362
    invoke-direct { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->dispatchOnEndIconChanged(I)V
    const/4 v0, 1
    if-eqz p1, :L1
    move v1, v0
    goto :L2
  :L1
    const/4 v1, 0
  :L2
  .line 363
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconVisible(Z)V
  .line 364
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getEndIconDelegate()Lcom/google/android/material/textfield/EndIconDelegate;
    move-result-object v1
  .line 365
    invoke-direct { p0, v1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getIconResId(Lcom/google/android/material/textfield/EndIconDelegate;)I
    move-result v2
    invoke-virtual { p0, v2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconDrawable(I)V
  .line 366
    invoke-virtual { v1 }, Lcom/google/android/material/textfield/EndIconDelegate;->getIconContentDescriptionResId()I
    move-result v2
    invoke-virtual { p0, v2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconContentDescription(I)V
  .line 367
    invoke-virtual { v1 }, Lcom/google/android/material/textfield/EndIconDelegate;->isIconCheckable()Z
    move-result v2
    invoke-virtual { p0, v2 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconCheckable(Z)V
  .line 368
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v2 }, Lcom/google/android/material/textfield/TextInputLayout;->getBoxBackgroundMode()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/google/android/material/textfield/EndIconDelegate;->isBoxBackgroundModeSupported(I)Z
    move-result v2
    if-eqz v2, :L4
  .line 369
    invoke-direct { p0, v1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setUpDelegate(Lcom/google/android/material/textfield/EndIconDelegate;)V
  .line 377
    invoke-virtual { v1 }, Lcom/google/android/material/textfield/EndIconDelegate;->getOnIconClickListener()Landroid/view/View$OnClickListener;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 378
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->editText:Landroid/widget/EditText;
    if-eqz p1, :L3
  .line 379
    invoke-virtual { v1, p1 }, Lcom/google/android/material/textfield/EndIconDelegate;->onEditTextAttached(Landroid/widget/EditText;)V
  .line 380
    invoke-direct { p0, v1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setOnFocusChangeListenersIfNeeded(Lcom/google/android/material/textfield/EndIconDelegate;)V
  :L3
  .line 382
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
    iget-object v3, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-static { p1, v1, v2, v3 }, Lcom/google/android/material/textfield/IconHelper;->applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
  .line 383
    invoke-virtual { p0, v0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->refreshIconState(Z)V
    return-void
  :L4
  .line 371
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "The current box background mode "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
  .line 373
    invoke-virtual { v2 }, Lcom/google/android/material/textfield/TextInputLayout;->getBoxBackgroundMode()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " is not supported by the end icon mode "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method setEndIconOnClickListener(Landroid/view/View$OnClickListener;)V
  .registers 4
  .line 443
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconOnLongClickListener:Landroid/view/View$OnLongClickListener;
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/textfield/IconHelper;->setIconOnClickListener(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method setEndIconOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .registers 3
  .line 448
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconOnLongClickListener:Landroid/view/View$OnLongClickListener;
  .line 449
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-static { v0, p1 }, Lcom/google/android/material/textfield/IconHelper;->setIconOnLongClickListener(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method setEndIconScaleType(Landroid/widget/ImageView$ScaleType;)V
  .registers 3
  .line 575
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconScaleType:Landroid/widget/ImageView$ScaleType;
  .line 576
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-static { v0, p1 }, Lcom/google/android/material/textfield/IconHelper;->setIconScaleType(Lcom/google/android/material/internal/CheckableImageButton;Landroid/widget/ImageView$ScaleType;)V
  .line 577
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-static { v0, p1 }, Lcom/google/android/material/textfield/IconHelper;->setIconScaleType(Lcom/google/android/material/internal/CheckableImageButton;Landroid/widget/ImageView$ScaleType;)V
    return-void
.end method

.method setEndIconTintList(Landroid/content/res/ColorStateList;)V
  .registers 5
  .line 546
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 547
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
  .line 548
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-static { v0, v1, p1, v2 }, Lcom/google/android/material/textfield/IconHelper;->applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
  :L0
    return-void
.end method

.method setEndIconTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 5
  .line 553
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintMode:Landroid/graphics/PorterDuff$Mode;
    if-eq v0, p1, :L0
  .line 554
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 555
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
    invoke-static { v0, v1, v2, p1 }, Lcom/google/android/material/textfield/IconHelper;->applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
  :L0
    return-void
.end method

.method setEndIconVisible(Z)V
  .registers 3
  .line 475
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isEndIconVisible()Z
    move-result v0
    if-eq v0, p1, :L2
  .line 476
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    if-eqz p1, :L0
    const/4 p1, 0
    goto :L1
  :L0
    const/16 p1, 8
  :L1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setVisibility(I)V
  .line 477
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateEndLayoutVisibility()V
  .line 478
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateSuffixTextViewPadding()V
  .line 479
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { p1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateDummyDrawables()Z
  :L2
    return-void
.end method

.method setErrorIconDrawable(I)V
  .registers 3
    if-eqz p1, :L0
  .line 310
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setErrorIconDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 311
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->refreshErrorIconDrawableState()V
    return-void
.end method

.method setErrorIconDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 5
  .line 315
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 316
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateErrorIconVisibility()V
  .line 317
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintList:Landroid/content/res/ColorStateList;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-static { p1, v0, v1, v2 }, Lcom/google/android/material/textfield/IconHelper;->applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method setErrorIconOnClickListener(Landroid/view/View$OnClickListener;)V
  .registers 4
  .line 339
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconOnLongClickListener:Landroid/view/View$OnLongClickListener;
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/textfield/IconHelper;->setIconOnClickListener(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method setErrorIconOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .registers 3
  .line 454
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconOnLongClickListener:Landroid/view/View$OnLongClickListener;
  .line 455
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-static { v0, p1 }, Lcom/google/android/material/textfield/IconHelper;->setIconOnLongClickListener(Lcom/google/android/material/internal/CheckableImageButton;Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method setErrorIconTintList(Landroid/content/res/ColorStateList;)V
  .registers 5
  .line 325
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintList:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 326
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintList:Landroid/content/res/ColorStateList;
  .line 327
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-static { v0, v1, p1, v2 }, Lcom/google/android/material/textfield/IconHelper;->applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
  :L0
    return-void
.end method

.method setErrorIconTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 5
  .line 332
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintMode:Landroid/graphics/PorterDuff$Mode;
    if-eq v0, p1, :L0
  .line 333
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 334
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->errorIconTintList:Landroid/content/res/ColorStateList;
    invoke-static { v0, v1, v2, p1 }, Lcom/google/android/material/textfield/IconHelper;->applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
  :L0
    return-void
.end method

.method setPasswordVisibilityToggleContentDescription(I)V
  .registers 3
    if-eqz p1, :L0
  .line 639
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 638
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setPasswordVisibilityToggleContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method setPasswordVisibilityToggleContentDescription(Ljava/lang/CharSequence;)V
  .registers 3
  .line 643
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setContentDescription(Ljava/lang/CharSequence;)V
    return-void
.end method

.method setPasswordVisibilityToggleDrawable(I)V
  .registers 3
    if-eqz p1, :L0
  .line 630
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 629
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setPasswordVisibilityToggleDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method setPasswordVisibilityToggleDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 3
  .line 634
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CheckableImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method setPasswordVisibilityToggleEnabled(Z)V
  .registers 4
    if-eqz p1, :L0
  .line 661
    iget v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMode:I
    const/4 v1, 1
    if-eq v0, v1, :L0
  .line 663
    invoke-virtual { p0, v1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconMode(I)V
    return-void
  :L0
    if-nez p1, :L1
    const/4 p1, 0
  .line 666
    invoke-virtual { p0, p1 }, Lcom/google/android/material/textfield/EndCompoundLayout;->setEndIconMode(I)V
  :L1
    return-void
.end method

.method setPasswordVisibilityToggleTintList(Landroid/content/res/ColorStateList;)V
  .registers 5
  .line 671
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
  .line 672
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-static { v0, v1, p1, v2 }, Lcom/google/android/material/textfield/IconHelper;->applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method setPasswordVisibilityToggleTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 5
  .line 676
    iput-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 677
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    iget-object v2, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconTintList:Landroid/content/res/ColorStateList;
    invoke-static { v0, v1, v2, p1 }, Lcom/google/android/material/textfield/IconHelper;->applyIconTint(Lcom/google/android/material/textfield/TextInputLayout;Lcom/google/android/material/internal/CheckableImageButton;Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method setSuffixText(Ljava/lang/CharSequence;)V
  .registers 3
  .line 605
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    move-object v0, p1
  :L1
    iput-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixText:Ljava/lang/CharSequence;
  .line 606
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 607
    invoke-direct { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->updateSuffixTextVisibility()V
    return-void
.end method

.method setSuffixTextAppearance(I)V
  .registers 3
  .line 616
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    invoke-static { v0, p1 }, Landroidx/core/widget/TextViewCompat;->setTextAppearance(Landroid/widget/TextView;I)V
    return-void
.end method

.method setSuffixTextColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 620
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method togglePasswordVisibilityToggle(Z)V
  .registers 4
  .line 681
    iget v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconMode:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 682
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { v0 }, Lcom/google/android/material/internal/CheckableImageButton;->performClick()Z
    if-eqz p1, :L0
  .line 684
    iget-object p1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->endIconView:Lcom/google/android/material/internal/CheckableImageButton;
    invoke-virtual { p1 }, Lcom/google/android/material/internal/CheckableImageButton;->jumpDrawablesToCurrentState()V
  :L0
    return-void
.end method

.method updateSuffixTextViewPadding()V
  .registers 6
  .line 720
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v0, v0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    if-nez v0, :L0
    return-void
  :L0
  .line 724
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isEndIconVisible()Z
    move-result v0
    if-nez v0, :L2
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->isErrorIconVisible()Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
    iget-object v0, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v0, v0, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getPaddingEnd()I
    move-result v0
    goto :L3
  :L2
    const/4 v0, 0
  :L3
  .line 725
    iget-object v1, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->suffixTextView:Landroid/widget/TextView;
  .line 726
    invoke-virtual { p0 }, Lcom/google/android/material/textfield/EndCompoundLayout;->getContext()Landroid/content/Context;
    move-result-object v2
  .line 727
    invoke-virtual { v2 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    sget v3, Lcom/google/android/material/R$dimen;->material_input_text_to_prefix_suffix_padding:I
  .line 728
    invoke-virtual { v2, v3 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
    iget-object v3, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v3, v3, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 729
    invoke-virtual { v3 }, Landroid/widget/EditText;->getPaddingTop()I
    move-result v3
    iget-object v4, p0, Lcom/google/android/material/textfield/EndCompoundLayout;->textInputLayout:Lcom/google/android/material/textfield/TextInputLayout;
    iget-object v4, v4, Lcom/google/android/material/textfield/TextInputLayout;->editText:Landroid/widget/EditText;
  .line 731
    invoke-virtual { v4 }, Landroid/widget/EditText;->getPaddingBottom()I
    move-result v4
  .line 725
    invoke-virtual { v1, v2, v3, v0, v4 }, Landroid/widget/TextView;->setPaddingRelative(IIII)V
    return-void
.end method
