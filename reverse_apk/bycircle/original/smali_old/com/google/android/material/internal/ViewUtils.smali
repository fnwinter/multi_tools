.class public Lcom/google/android/material/internal/ViewUtils;
.super Ljava/lang/Object;
.source "ViewUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;,
    Lcom/google/android/material/internal/ViewUtils$RelativePadding;
  }
.end annotation

.field public final static EDGE_TO_EDGE_FLAGS:I = 768

.method private constructor <init>()V
  .registers 1
  .line 59
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static addOnGlobalLayoutListener(Landroid/view/View;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .registers 2
    if-eqz p0, :L0
  .line 426
    invoke-virtual { p0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object p0
    invoke-virtual { p0, p1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  :L0
    return-void
.end method

.method public static calculateOffsetRectFromBounds(Landroid/view/View;Landroid/view/View;)Landroid/graphics/Rect;
  .registers 7
    const/4 v0, 2
  .line 132
    new-array v1, v0, [I
  .line 133
    invoke-virtual { p1, v1 }, Landroid/view/View;->getLocationOnScreen([I)V
    const/4 v2, 0
  .line 134
    aget v3, v1, v2
    const/4 v4, 1
  .line 135
    aget v1, v1, v4
  .line 137
    new-array v0, v0, [I
  .line 138
    invoke-virtual { p0, v0 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 139
    aget p0, v0, v2
  .line 140
    aget v0, v0, v4
    sub-int/2addr v3, p0
    sub-int/2addr v1, v0
  .line 144
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p0
    add-int/2addr p0, v3
  .line 145
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result p1
    add-int/2addr p1, v1
  .line 147
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0, v3, v1, p0, p1 }, Landroid/graphics/Rect;-><init>(IIII)V
    return-object v0
.end method

.method public static calculateRectFromBounds(Landroid/view/View;)Landroid/graphics/Rect;
  .registers 2
    const/4 v0, 0
  .line 121
    invoke-static { p0, v0 }, Lcom/google/android/material/internal/ViewUtils;->calculateRectFromBounds(Landroid/view/View;I)Landroid/graphics/Rect;
    move-result-object p0
    return-object p0
.end method

.method public static calculateRectFromBounds(Landroid/view/View;I)Landroid/graphics/Rect;
  .registers 6
  .line 126
    new-instance v0, Landroid/graphics/Rect;
  .line 127
    invoke-virtual { p0 }, Landroid/view/View;->getLeft()I
    move-result v1
    invoke-virtual { p0 }, Landroid/view/View;->getTop()I
    move-result v2
    add-int/2addr v2, p1
    invoke-virtual { p0 }, Landroid/view/View;->getRight()I
    move-result v3
    invoke-virtual { p0 }, Landroid/view/View;->getBottom()I
    move-result p0
    add-int/2addr p0, p1
    invoke-direct { v0, v1, v2, v3, p0 }, Landroid/graphics/Rect;-><init>(IIII)V
    return-object v0
.end method

.method public static doOnApplyWindowInsets(Landroid/view/View;Landroid/util/AttributeSet;II)V
  .registers 5
    const/4 v0, 0
  .line 241
    invoke-static { p0, p1, p2, p3, v0 }, Lcom/google/android/material/internal/ViewUtils;->doOnApplyWindowInsets(Landroid/view/View;Landroid/util/AttributeSet;IILcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;)V
    return-void
.end method

.method public static doOnApplyWindowInsets(Landroid/view/View;Landroid/util/AttributeSet;IILcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;)V
  .registers 7
  .line 255
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    sget-object v1, Lcom/google/android/material/R$styleable;->Insets:[I
  .line 256
    invoke-virtual { v0, p1, v1, p2, p3 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 258
    sget p2, Lcom/google/android/material/R$styleable;->Insets_paddingBottomSystemWindowInsets:I
    const/4 p3, 0
  .line 259
    invoke-virtual { p1, p2, p3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p2
  .line 260
    sget v0, Lcom/google/android/material/R$styleable;->Insets_paddingLeftSystemWindowInsets:I
  .line 261
    invoke-virtual { p1, v0, p3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
  .line 262
    sget v1, Lcom/google/android/material/R$styleable;->Insets_paddingRightSystemWindowInsets:I
  .line 263
    invoke-virtual { p1, v1, p3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p3
  .line 265
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 267
    new-instance p1, Lcom/google/android/material/internal/ViewUtils$1;
    invoke-direct { p1, p2, v0, p3, p4 }, Lcom/google/android/material/internal/ViewUtils$1;-><init>(ZZZLcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;)V
    invoke-static { p0, p1 }, Lcom/google/android/material/internal/ViewUtils;->doOnApplyWindowInsets(Landroid/view/View;Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;)V
    return-void
.end method

.method public static doOnApplyWindowInsets(Landroid/view/View;Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;)V
  .registers 7
  .line 309
    new-instance v0, Lcom/google/android/material/internal/ViewUtils$RelativePadding;
  .line 311
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingStart()I
    move-result v1
  .line 312
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingTop()I
    move-result v2
  .line 313
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingEnd()I
    move-result v3
  .line 314
    invoke-virtual { p0 }, Landroid/view/View;->getPaddingBottom()I
    move-result v4
    invoke-direct { v0, v1, v2, v3, v4 }, Lcom/google/android/material/internal/ViewUtils$RelativePadding;-><init>(IIII)V
  .line 317
    new-instance v1, Lcom/google/android/material/internal/ViewUtils$2;
    invoke-direct { v1, p1, v0 }, Lcom/google/android/material/internal/ViewUtils$2;-><init>(Lcom/google/android/material/internal/ViewUtils$OnApplyWindowInsetsListener;Lcom/google/android/material/internal/ViewUtils$RelativePadding;)V
    invoke-static { p0, v1 }, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V
  .line 326
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->requestApplyInsetsWhenAttached(Landroid/view/View;)V
    return-void
.end method

.method public static dpToPx(Landroid/content/Context;I)F
  .registers 3
  .line 186
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    int-to-float p1, p1
  .line 187
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    const/4 v0, 1
    invoke-static { v0, p1, p0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p0
    return p0
.end method

.method public static getBackgroundColor(Landroid/view/View;)Ljava/lang/Integer;
  .registers 1
  .line 458
    invoke-virtual { p0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/android/material/drawable/DrawableUtils;->getColorStateListOrNull(Landroid/graphics/drawable/Drawable;)Landroid/content/res/ColorStateList;
    move-result-object p0
    if-eqz p0, :L0
  .line 459
    invoke-virtual { p0 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result p0
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return-object p0
.end method

.method public static getChildren(Landroid/view/View;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      ")",
      "Ljava/util/List<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 152
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 153
    instance-of v1, p0, Landroid/view/ViewGroup;
    if-eqz v1, :L1
  .line 154
    check-cast p0, Landroid/view/ViewGroup;
    const/4 v1, 0
  :L0
  .line 155
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
    if-ge v1, v2, :L1
  .line 156
    invoke-virtual { p0, v1 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-object v0
.end method

.method public static getContentView(Landroid/view/View;)Landroid/view/ViewGroup;
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 394
    invoke-virtual { p0 }, Landroid/view/View;->getRootView()Landroid/view/View;
    move-result-object v1
    const v2, 16908290
  .line 395
    invoke-virtual { v1, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/view/ViewGroup;
    if-eqz v2, :L1
    return-object v2
  :L1
    if-eq v1, p0, :L2
  .line 404
    instance-of p0, v1, Landroid/view/ViewGroup;
    if-eqz p0, :L2
  .line 405
    check-cast v1, Landroid/view/ViewGroup;
    return-object v1
  :L2
    return-object v0
.end method

.method public static getContentViewOverlay(Landroid/view/View;)Lcom/google/android/material/internal/ViewOverlayImpl;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
  .line 420
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->getContentView(Landroid/view/View;)Landroid/view/ViewGroup;
    move-result-object p0
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->getOverlay(Landroid/view/View;)Lcom/google/android/material/internal/ViewOverlayImpl;
    move-result-object p0
    return-object p0
.end method

.method private static getInputMethodManager(Landroid/view/View;)Landroid/view/inputmethod/InputMethodManager;
  .registers 2
  .line 109
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p0
    const-class v0, Landroid/view/inputmethod/InputMethodManager;
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->getSystemService(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/inputmethod/InputMethodManager;
    return-object p0
.end method

.method public static getOverlay(Landroid/view/View;)Lcom/google/android/material/internal/ViewOverlayImpl;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 374
    new-instance v0, Lcom/google/android/material/internal/ViewUtils$4;
    invoke-direct { v0, p0 }, Lcom/google/android/material/internal/ViewUtils$4;-><init>(Landroid/view/View;)V
    return-object v0
.end method

.method public static getParentAbsoluteElevation(Landroid/view/View;)F
  .registers 3
  .line 356
    invoke-virtual { p0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p0
    const/4 v0, 0
  :L0
  .line 357
    instance-of v1, p0, Landroid/view/View;
    if-eqz v1, :L1
  .line 358
    move-object v1, p0
    check-cast v1, Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getElevation()F
    move-result v1
    add-float/2addr v0, v1
  .line 359
    invoke-interface { p0 }, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;
    move-result-object p0
    goto :L0
  :L1
    return v0
.end method

.method public static hideKeyboard(Landroid/view/View;)V
  .registers 2
    const/4 v0, 1
  .line 90
    invoke-static { p0, v0 }, Lcom/google/android/material/internal/ViewUtils;->hideKeyboard(Landroid/view/View;Z)V
    return-void
.end method

.method public static hideKeyboard(Landroid/view/View;Z)V
  .registers 3
    if-eqz p1, :L0
  .line 95
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getWindowInsetsController(Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;
    move-result-object p1
    if-eqz p1, :L0
  .line 97
    invoke-static { }, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I
    move-result p0
    invoke-virtual { p1, p0 }, Landroidx/core/view/WindowInsetsControllerCompat;->hide(I)V
    return-void
  :L0
  .line 101
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->getInputMethodManager(Landroid/view/View;)Landroid/view/inputmethod/InputMethodManager;
    move-result-object p1
    if-eqz p1, :L1
  .line 103
    invoke-virtual { p0 }, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;
    move-result-object p0
    const/4 v0, 0
    invoke-virtual { p1, p0, v0 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
  :L1
    return-void
.end method

.method public static isLayoutRtl(Landroid/view/View;)Z
  .registers 2
  .line 182
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutDirection()I
    move-result p0
    const/4 v0, 1
    if-ne p0, v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method static synthetic lambda$requestFocusAndShowKeyboard$0(Landroid/view/View;Z)V
  .registers 2
  .line 86
    invoke-static { p0, p1 }, Lcom/google/android/material/internal/ViewUtils;->showKeyboard(Landroid/view/View;Z)V
    return-void
.end method

.method public static parseTintMode(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
  .registers 3
    const/4 v0, 3
    if-eq p0, v0, :L5
    const/4 v0, 5
    if-eq p0, v0, :L4
    const/16 v0, 9
    if-eq p0, v0, :L3
    packed-switch p0, :L6
    return-object p1
  :L0
  .line 175
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;
    return-object p0
  :L1
  .line 173
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;
    return-object p0
  :L2
  .line 171
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;
    return-object p0
  :L3
  .line 169
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;
    return-object p0
  :L4
  .line 167
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    return-object p0
  :L5
  .line 165
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;
    return-object p0
  :L6
  .packed-switch 14
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method public static removeOnGlobalLayoutListener(Landroid/view/View;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .registers 2
    if-eqz p0, :L0
  .line 433
    invoke-virtual { p0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/google/android/material/internal/ViewUtils;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  :L0
    return-void
.end method

.method public static removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .registers 2
  .line 439
    invoke-virtual { p0, p1 }, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    return-void
.end method

.method public static requestApplyInsetsWhenAttached(Landroid/view/View;)V
  .registers 2
  .line 331
    invoke-virtual { p0 }, Landroid/view/View;->isAttachedToWindow()Z
    move-result v0
    if-eqz v0, :L0
  .line 333
    invoke-virtual { p0 }, Landroid/view/View;->requestApplyInsets()V
    goto :L1
  :L0
  .line 336
    new-instance v0, Lcom/google/android/material/internal/ViewUtils$3;
    invoke-direct { v0 }, Lcom/google/android/material/internal/ViewUtils$3;-><init>()V
    invoke-virtual { p0, v0 }, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
  :L1
    return-void
.end method

.method public static requestFocusAndShowKeyboard(Landroid/view/View;)V
  .registers 2
    const/4 v0, 1
  .line 80
    invoke-static { p0, v0 }, Lcom/google/android/material/internal/ViewUtils;->requestFocusAndShowKeyboard(Landroid/view/View;Z)V
    return-void
.end method

.method public static requestFocusAndShowKeyboard(Landroid/view/View;Z)V
  .registers 3
  .line 85
    invoke-virtual { p0 }, Landroid/view/View;->requestFocus()Z
  .line 86
    new-instance v0, Lcom/google/android/material/internal/ViewUtils$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0, p1 }, Lcom/google/android/material/internal/ViewUtils$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;Z)V
    invoke-virtual { p0, v0 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public static setBoundsFromRect(Landroid/view/View;Landroid/graphics/Rect;)V
  .registers 3
  .line 113
    iget v0, p1, Landroid/graphics/Rect;->left:I
    invoke-virtual { p0, v0 }, Landroid/view/View;->setLeft(I)V
  .line 114
    iget v0, p1, Landroid/graphics/Rect;->top:I
    invoke-virtual { p0, v0 }, Landroid/view/View;->setTop(I)V
  .line 115
    iget v0, p1, Landroid/graphics/Rect;->right:I
    invoke-virtual { p0, v0 }, Landroid/view/View;->setRight(I)V
  .line 116
    iget p1, p1, Landroid/graphics/Rect;->bottom:I
    invoke-virtual { p0, p1 }, Landroid/view/View;->setBottom(I)V
    return-void
.end method

.method public static showKeyboard(Landroid/view/View;)V
  .registers 2
    const/4 v0, 1
  .line 65
    invoke-static { p0, v0 }, Lcom/google/android/material/internal/ViewUtils;->showKeyboard(Landroid/view/View;Z)V
    return-void
.end method

.method public static showKeyboard(Landroid/view/View;Z)V
  .registers 3
    if-eqz p1, :L0
  .line 70
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getWindowInsetsController(Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;
    move-result-object p1
    if-eqz p1, :L0
  .line 72
    invoke-static { }, Landroidx/core/view/WindowInsetsCompat$Type;->ime()I
    move-result p0
    invoke-virtual { p1, p0 }, Landroidx/core/view/WindowInsetsControllerCompat;->show(I)V
    return-void
  :L0
  .line 76
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->getInputMethodManager(Landroid/view/View;)Landroid/view/inputmethod/InputMethodManager;
    move-result-object p1
    const/4 v0, 1
    invoke-virtual { p1, p0, v0 }, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    return-void
.end method
