.class public Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
.super Landroid/widget/RelativeLayout;
.source "DialogXBaseRelativeLayout.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;,
    Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;
  }
.end annotation

.field private autoUnsafePlacePadding:Z

.field private decorViewLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private focusable:Z

.field private interceptBack:Z

.field private isInited:Z

.field isLightMode:Z

.field nowBkgAlphaValue:F

.field private onBackPressedListener:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;

.field private onLifecycleCallBack:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;

.field private onSafeInsetsChangeListener:Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;

.field private parentDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;

.field private requestFocusView:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field protected unsafePlace:Landroid/graphics/Rect;

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 50
    invoke-direct { p0, p1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
    const/4 p1, 1
  .line 42
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->autoUnsafePlacePadding:Z
  .line 43
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->focusable:Z
  .line 44
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->interceptBack:Z
    const/4 v0, 0
  .line 64
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isInited:Z
  .line 160
    new-instance v0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$1;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$1;-><init>(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->decorViewLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
  .line 230
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->unsafePlace:Landroid/graphics/Rect;
  .line 293
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isLightMode:Z
    const/4 p1, 0
  .line 51
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 4
  .line 55
    invoke-direct { p0, p1, p2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 1
  .line 42
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->autoUnsafePlacePadding:Z
  .line 43
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->focusable:Z
  .line 44
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->interceptBack:Z
    const/4 v0, 0
  .line 64
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isInited:Z
  .line 160
    new-instance v0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$1;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$1;-><init>(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->decorViewLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
  .line 230
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->unsafePlace:Landroid/graphics/Rect;
  .line 293
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isLightMode:Z
  .line 56
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyleAttr"
    }
  .end annotation
  .registers 4
  .line 60
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 1
  .line 42
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->autoUnsafePlacePadding:Z
  .line 43
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->focusable:Z
  .line 44
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->interceptBack:Z
    const/4 p3, 0
  .line 64
    iput-boolean p3, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isInited:Z
  .line 160
    new-instance p3, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$1;
    invoke-direct { p3, p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$1;-><init>(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;)V
    iput-object p3, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->decorViewLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
  .line 230
    new-instance p3, Landroid/graphics/Rect;
    invoke-direct { p3 }, Landroid/graphics/Rect;-><init>()V
    iput-object p3, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->unsafePlace:Landroid/graphics/Rect;
  .line 293
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isLightMode:Z
  .line 61
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;IIII)V
  .registers 5
  .line 38
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->paddingView(IIII)V
    return-void
.end method

.method private init(Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "attrs"
    }
  .end annotation
  .registers 5
  .line 67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L0
    const/4 v0, 0
  .line 68
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setForceDarkAllowed(Z)V
  :L0
  .line 70
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isInited:Z
    if-nez v0, :L3
    const/4 v0, 1
    if-eqz p1, :L1
  .line 72
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    sget-object v2, Lcom/kongzue/dialogx/R$styleable;->DialogXBaseRelativeLayout:[I
    invoke-virtual { v1, p1, v2 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 73
    sget v1, Lcom/kongzue/dialogx/R$styleable;->DialogXBaseRelativeLayout_baseFocusable:I
    invoke-virtual { p1, v1, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->focusable:Z
  .line 74
    sget v1, Lcom/kongzue/dialogx/R$styleable;->DialogXBaseRelativeLayout_autoSafeArea:I
    invoke-virtual { p1, v1, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->autoUnsafePlacePadding:Z
  .line 75
    sget v1, Lcom/kongzue/dialogx/R$styleable;->DialogXBaseRelativeLayout_interceptBack:I
    invoke-virtual { p1, v1, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->interceptBack:Z
  .line 76
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 77
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isInited:Z
  :L1
  .line 79
    iget-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->focusable:Z
    if-eqz p1, :L2
  .line 80
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setFocusable(Z)V
  .line 81
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setFocusableInTouchMode(Z)V
  .line 82
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->requestFocus()Z
  :L2
    const/4 p1, 0
  .line 84
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 85
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->parentDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    if-eqz p1, :L3
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogImplMode()Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    move-result-object p1
    sget-object v1, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->VIEW:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    if-eq p1, v1, :L3
  .line 86
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setFitsSystemWindows(Z)V
  :L3
    return-void
.end method

.method private paddingView(IIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "left",
      "top",
      "right",
      "bottom"
    }
  .end annotation
  .registers 8
  .line 233
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0, p1, p2, p3, p4 }, Landroid/graphics/Rect;-><init>(IIII)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->unsafePlace:Landroid/graphics/Rect;
  .line 234
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->onSafeInsetsChangeListener:Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;
    if-eqz v1, :L0
    invoke-interface { v1, v0 }, Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;->onChange(Landroid/graphics/Rect;)V
  :L0
  .line 235
    sget v0, Lcom/kongzue/dialogx/R$id;->bkg:I
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    if-eqz v0, :L1
  .line 236
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    instance-of v1, v1, Landroid/widget/RelativeLayout$LayoutParams;
    if-eqz v1, :L1
  .line 237
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;
  .line 238
    invoke-virtual { v1 }, Landroid/widget/RelativeLayout$LayoutParams;->getRules()[I
    move-result-object v1
    const/16 v2, 12
    aget v1, v1, v2
    const/4 v2, -1
    if-ne v1, v2, :L1
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isAutoUnsafePlacePadding()Z
    move-result v1
    if-eqz v1, :L1
    const/4 v1, 0
  .line 239
    invoke-virtual { v0, v1, v1, v1, p4 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setPadding(IIII)V
  .line 240
    invoke-virtual { v0, p4 }, Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;->setNavBarHeight(I)V
  .line 241
    invoke-virtual { p0, p1, p2, p3, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setPadding(IIII)V
    return-void
  :L1
  .line 245
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isAutoUnsafePlacePadding()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setPadding(IIII)V
  :L2
    return-void
.end method

.method public bindFocusView(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 3
  .line 212
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->requestFocusView:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public callOnClick()Z
  .registers 2
  .line 196
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isEnabled()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
  .line 197
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->callOnClick()Z
    move-result v0
    return v0
.end method

.method public dispatchApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "insets"
    }
  .end annotation
  .registers 6
  .line 102
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->useActivityLayoutTranslationNavigationBar:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->parentDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogImplMode()Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    move-result-object v0
    sget-object v1, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->VIEW:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    if-eq v0, v1, :L1
  :L0
  .line 103
    invoke-virtual { p1 }, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I
    move-result v0
    invoke-virtual { p1 }, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I
    move-result v1
    invoke-virtual { p1 }, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I
    move-result v2
    invoke-virtual { p1 }, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I
    move-result v3
    invoke-direct { p0, v0, v1, v2, v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->paddingView(IIII)V
  :L1
  .line 106
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->dispatchApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    move-result-object p1
    return-object p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "event"
    }
  .end annotation
  .registers 4
  .line 124
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isAttachedToWindow()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
    invoke-virtual { p1 }, Landroid/view/KeyEvent;->getKeyCode()I
    move-result v0
    const/4 v1, 4
    if-ne v0, v1, :L0
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->interceptBack:Z
    if-eqz v0, :L0
  .line 125
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->onBackPressedListener:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;
    if-eqz v0, :L0
  .line 126
    invoke-interface { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;->onBackPressed()Z
    move-result p1
    return p1
  :L0
  .line 129
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method protected fitSystemWindows(Landroid/graphics/Rect;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "insets"
    }
  .end annotation
  .registers 6
  .line 93
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->useActivityLayoutTranslationNavigationBar:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->parentDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogImplMode()Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    move-result-object v0
    sget-object v1, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->VIEW:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    if-eq v0, v1, :L1
  :L0
  .line 94
    iget v0, p1, Landroid/graphics/Rect;->left:I
    iget v1, p1, Landroid/graphics/Rect;->top:I
    iget v2, p1, Landroid/graphics/Rect;->right:I
    iget v3, p1, Landroid/graphics/Rect;->bottom:I
    invoke-direct { p0, v0, v1, v2, v3 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->paddingView(IIII)V
  :L1
  .line 96
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->fitSystemWindows(Landroid/graphics/Rect;)Z
    move-result p1
    return p1
.end method

.method public getOnSafeInsetsChangeListener()Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;
  .registers 2
  .line 254
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->onSafeInsetsChangeListener:Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;
    return-object v0
.end method

.method public getParentDialog()Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .registers 2
  .line 279
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->parentDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
    return-object v0
.end method

.method public getSafeHeight()F
  .registers 3
  .line 206
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getMeasuredHeight()I
    move-result v0
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->unsafePlace:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v0, v1
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->unsafePlace:Landroid/graphics/Rect;
    iget v1, v1, Landroid/graphics/Rect;->top:I
    sub-int/2addr v0, v1
    int-to-float v0, v0
    return v0
.end method

.method public getUnsafePlace()Landroid/graphics/Rect;
  .registers 2
  .line 267
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->unsafePlace:Landroid/graphics/Rect;
    return-object v0
.end method

.method public isAutoUnsafePlacePadding()Z
  .registers 2
  .line 263
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->autoUnsafePlacePadding:Z
    return v0
.end method

.method public isBaseFocusable()Z
  .registers 2
  .line 324
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->focusable:Z
    return v0
.end method

.method public isInterceptBack()Z
  .registers 2
  .line 328
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->interceptBack:Z
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .line 141
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onAttachedToWindow()V
  .line 142
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isInEditMode()Z
    move-result v0
    if-nez v0, :L5
  .line 143
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 144
    instance-of v1, v0, Landroid/view/View;
    if-eqz v1, :L0
  .line 145
    check-cast v0, Landroid/view/View;
    invoke-static { v0 }, Landroidx/core/view/ViewCompat;->getFitsSystemWindows(Landroid/view/View;)Z
    move-result v0
    invoke-static { p0, v0 }, Landroidx/core/view/ViewCompat;->setFitsSystemWindows(Landroid/view/View;Z)V
  :L0
  .line 146
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->requestApplyInsets(Landroid/view/View;)V
  .line 148
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L1
    return-void
  :L1
  .line 150
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->decorViewLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  .line 151
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->decorViewLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    invoke-interface { v0 }, Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;->onGlobalLayout()V
  .line 153
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->onLifecycleCallBack:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;
    if-eqz v0, :L2
  .line 154
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;->onShow()V
  :L2
  .line 156
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I
    and-int/lit8 v0, v0, 48
    const/16 v1, 16
    if-ne v0, v1, :L3
    const/4 v0, 1
    goto :L4
  :L3
    const/4 v0, 0
  :L4
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isLightMode:Z
  :L5
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "newConfig"
    }
  .end annotation
  .registers 3
  .line 297
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V
  .line 298
    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I
    and-int/lit8 p1, p1, 48
    const/16 v0, 16
    if-ne p1, v0, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
  .line 299
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isLightMode:Z
    if-eq v0, p1, :L2
    sget-object p1, Lcom/kongzue/dialogx/DialogX;->globalTheme:Lcom/kongzue/dialogx/DialogX$THEME;
    sget-object v0, Lcom/kongzue/dialogx/DialogX$THEME;->AUTO:Lcom/kongzue/dialogx/DialogX$THEME;
    if-ne p1, v0, :L2
  .line 300
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getParentDialog()Lcom/kongzue/dialogx/interfaces/BaseDialog;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->restartDialog()V
  :L2
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .line 178
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->decorViewLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    if-eqz v0, :L0
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-eqz v0, :L0
  .line 179
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->decorViewLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
  :L0
  .line 181
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->onLifecycleCallBack:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;
    if-eqz v0, :L1
  .line 182
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;->onDismiss()V
  :L1
    const/4 v0, 0
  .line 184
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->onSafeInsetsChangeListener:Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;
  .line 185
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "event"
    }
  .end annotation
  .registers 5
  .line 134
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "input_method"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;
  .line 135
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getWindowToken()Landroid/os/IBinder;
    move-result-object v1
    const/4 v2, 2
    invoke-virtual { v0, v1, v2 }, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
  .line 136
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public paddingView(Landroid/view/WindowInsets;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "insets"
    }
  .end annotation
  .registers 5
    if-nez p1, :L1
  .line 111
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->publicWindowInsets()Landroid/view/WindowInsets;
    move-result-object p1
    if-eqz p1, :L0
  .line 112
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->publicWindowInsets()Landroid/view/WindowInsets;
    move-result-object p1
    goto :L1
  :L0
    return-void
  :L1
  .line 118
    invoke-virtual { p1 }, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I
    move-result v0
    invoke-virtual { p1 }, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I
    move-result v1
    invoke-virtual { p1 }, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I
    move-result v2
    invoke-virtual { p1 }, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I
    move-result p1
    invoke-direct { p0, v0, v1, v2, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->paddingView(IIII)V
    return-void
.end method

.method public performClick()Z
  .registers 2
  .line 190
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->isEnabled()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
  .line 191
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->performClick()Z
    move-result v0
    return v0
.end method

.method public requestFocus(ILandroid/graphics/Rect;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "direction",
      "previouslyFocusedRect"
    }
  .end annotation
  .registers 4
    const/16 v0, 130
    if-ne p1, v0, :L0
  .line 217
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->requestFocusView:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
  .line 218
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->requestFocusView:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->requestFocus()Z
    move-result p1
    return p1
  :L0
  .line 220
    invoke-super { p0, p1, p2 }, Landroid/widget/RelativeLayout;->requestFocus(ILandroid/graphics/Rect;)Z
    move-result p1
    return p1
.end method

.method public setAutoUnsafePlacePadding(Z)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "autoUnsafePlacePadding"
    }
  .end annotation
  .registers 2
  .line 271
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->autoUnsafePlacePadding:Z
    if-nez p1, :L0
    const/4 p1, 0
  .line 273
    invoke-virtual { p0, p1, p1, p1, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setPadding(IIII)V
  :L0
    return-object p0
.end method

.method public setBackground(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "background"
    }
  .end annotation
  .registers 4
  .line 314
    iget v0, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->nowBkgAlphaValue:F
    const/high16 v1, 17279
    mul-float/2addr v0, v1
    float-to-int v0, v0
    invoke-virtual { p1, v0 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  .line 315
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setBackgroundColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "color"
    }
  .end annotation
  .registers 3
  .line 320
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct { v0, p1 }, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "alpha"
    }
  .end annotation
  .registers 4
  .line 307
    iput p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->nowBkgAlphaValue:F
  .line 308
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    const/high16 v1, 17279
    mul-float/2addr p1, v1
    float-to-int p1, p1
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->setAlpha(I)V
  :L0
    return-object p0
.end method

.method public setInterceptBack(Z)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "interceptBack"
    }
  .end annotation
  .registers 2
  .line 332
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->interceptBack:Z
    return-object p0
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackPressedListener"
    }
  .end annotation
  .registers 2
  .line 249
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->onBackPressedListener:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;
    return-object p0
.end method

.method public setOnLifecycleCallBack(Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onLifecycleCallBack"
    }
  .end annotation
  .registers 2
  .line 201
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->onLifecycleCallBack:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$OnLifecycleCallBack;
    return-object p0
.end method

.method public setOnSafeInsetsChangeListener(Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onSafeInsetsChangeListener"
    }
  .end annotation
  .registers 2
  .line 258
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->onSafeInsetsChangeListener:Lcom/kongzue/dialogx/interfaces/OnSafeInsetsChangeListener;
    return-object p0
.end method

.method public setParentDialog(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "parentDialog"
    }
  .end annotation
  .registers 3
  .line 283
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->parentDialog:Lcom/kongzue/dialogx/interfaces/BaseDialog;
  .line 284
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getDialogImplMode()Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    move-result-object p1
    sget-object v0, Lcom/kongzue/dialogx/DialogX$IMPL_MODE;->VIEW:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    if-eq p1, v0, :L0
    const/4 p1, 1
  .line 285
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setFitsSystemWindows(Z)V
  .line 287
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getRootWindowInsets()Landroid/view/WindowInsets;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->paddingView(Landroid/view/WindowInsets;)V
  :L0
    return-object p0
.end method

.method public setVisibility(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "visibility"
    }
  .end annotation
  .registers 4
    const/16 v0, 8
    if-ne p1, v0, :L0
  .line 338
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->getAlpha()F
    move-result v0
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-nez v0, :L0
    const v0, 1008981770
  .line 339
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setAlpha(F)V
  :L0
  .line 341
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->setVisibility(I)V
    return-void
.end method
