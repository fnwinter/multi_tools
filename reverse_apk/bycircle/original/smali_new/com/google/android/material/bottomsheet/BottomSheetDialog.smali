.class public Lcom/google/android/material/bottomsheet/BottomSheetDialog;
.super Landroidx/appcompat/app/AppCompatDialog;
.source "BottomSheetDialog.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;
  }
.end annotation

.field private backOrchestrator:Lcom/google/android/material/motion/MaterialBackOrchestrator;

.field private behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
      "Landroid/widget/FrameLayout;",
      ">;"
    }
  .end annotation
.end field

.field private bottomSheet:Landroid/widget/FrameLayout;

.field private bottomSheetCallback:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;

.field cancelable:Z

.field private canceledOnTouchOutside:Z

.field private canceledOnTouchOutsideSet:Z

.field private container:Landroid/widget/FrameLayout;

.field private coordinator:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field dismissWithAnimation:Z

.field private edgeToEdgeCallback:Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;

.field private edgeToEdgeEnabled:Z

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 92
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;-><init>(Landroid/content/Context;I)V
  .line 93
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->initialize()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
  .registers 3
  .line 97
    invoke-static { p1, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getThemeResId(Landroid/content/Context;I)I
    move-result p2
    invoke-direct { p0, p1, p2 }, Landroidx/appcompat/app/AppCompatDialog;-><init>(Landroid/content/Context;I)V
    const/4 p1, 1
  .line 84
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->cancelable:Z
  .line 85
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->canceledOnTouchOutside:Z
  .line 422
    new-instance p2, Lcom/google/android/material/bottomsheet/BottomSheetDialog$5;
    invoke-direct { p2, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$5;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
    iput-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheetCallback:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
  .line 100
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->supportRequestWindowFeature(I)Z
  .line 101
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->initialize()V
    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
  .registers 4
  .line 106
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/app/AppCompatDialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    const/4 p1, 1
  .line 84
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->cancelable:Z
  .line 85
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->canceledOnTouchOutside:Z
  .line 422
    new-instance p3, Lcom/google/android/material/bottomsheet/BottomSheetDialog$5;
    invoke-direct { p3, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$5;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
    iput-object p3, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheetCallback:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
  .line 107
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->supportRequestWindowFeature(I)Z
  .line 108
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->cancelable:Z
  .line 109
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->initialize()V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->edgeToEdgeCallback:Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;
    return-object p0
.end method

.method static synthetic access$002(Lcom/google/android/material/bottomsheet/BottomSheetDialog;Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;)Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;
  .registers 2
  .line 74
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->edgeToEdgeCallback:Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;
    return-object p1
.end method

.method static synthetic access$100(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    return-object p0
.end method

.method static synthetic access$200(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)Landroid/widget/FrameLayout;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheet:Landroid/widget/FrameLayout;
    return-object p0
.end method

.method private ensureContainerAndBehavior()Landroid/widget/FrameLayout;
  .registers 4
  .line 284
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->container:Landroid/widget/FrameLayout;
    if-nez v0, :L0
  .line 286
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$layout;->design_bottom_sheet_dialog:I
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout;
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->container:Landroid/widget/FrameLayout;
  .line 288
    sget v1, Lcom/google/android/material/R$id;->coordinator:I
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->coordinator:Landroidx/coordinatorlayout/widget/CoordinatorLayout;
  .line 289
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->container:Landroid/widget/FrameLayout;
    sget v1, Lcom/google/android/material/R$id;->design_bottom_sheet:I
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout;
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheet:Landroid/widget/FrameLayout;
  .line 291
    invoke-static { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->from(Landroid/view/View;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
  .line 292
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheetCallback:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->addBottomSheetCallback(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;)V
  .line 293
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->cancelable:Z
    invoke-virtual { v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setHideable(Z)V
  .line 294
    new-instance v0, Lcom/google/android/material/motion/MaterialBackOrchestrator;
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget-object v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheet:Landroid/widget/FrameLayout;
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/motion/MaterialBackOrchestrator;-><init>(Lcom/google/android/material/motion/MaterialBackHandler;Landroid/view/View;)V
    iput-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->backOrchestrator:Lcom/google/android/material/motion/MaterialBackOrchestrator;
  :L0
  .line 296
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->container:Landroid/widget/FrameLayout;
    return-object v0
.end method

.method private static getThemeResId(Landroid/content/Context;I)I
  .registers 4
    if-nez p1, :L1
  .line 407
    new-instance p1, Landroid/util/TypedValue;
    invoke-direct { p1 }, Landroid/util/TypedValue;-><init>()V
  .line 408
    invoke-virtual { p0 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object p0
    sget v0, Lcom/google/android/material/R$attr;->bottomSheetDialogTheme:I
    const/4 v1, 1
    invoke-virtual { p0, v0, p1, v1 }, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z
    move-result p0
    if-eqz p0, :L0
  .line 409
    iget p0, p1, Landroid/util/TypedValue;->resourceId:I
    return p0
  :L0
  .line 412
    sget p0, Lcom/google/android/material/R$style;->Theme_Design_Light_BottomSheetDialog:I
    return p0
  :L1
    return p1
.end method

.method private initialize()V
  .registers 3
  .line 113
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 114
    invoke-virtual { v0 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v0
    sget v1, Lcom/google/android/material/R$attr;->enableEdgeToEdge:I
    filled-new-array { v1 }, [I
    move-result-object v1
  .line 115
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources$Theme;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object v0
    const/4 v1, 0
  .line 117
    invoke-virtual { v0, v1, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->edgeToEdgeEnabled:Z
  .line 119
    invoke-virtual { v0 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method public static setLightStatusBar(Landroid/view/View;Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 536
    invoke-virtual { p0 }, Landroid/view/View;->getSystemUiVisibility()I
    move-result v0
    if-eqz p1, :L0
    or-int/lit16 p1, v0, 8192
    goto :L1
  :L0
    and-int/lit16 p1, v0, -8193
  :L1
  .line 542
    invoke-virtual { p0, p1 }, Landroid/view/View;->setSystemUiVisibility(I)V
    return-void
.end method

.method private updateListeningForBackCallbacks()V
  .registers 3
  .line 383
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->backOrchestrator:Lcom/google/android/material/motion/MaterialBackOrchestrator;
    if-nez v0, :L0
    return-void
  :L0
  .line 386
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->cancelable:Z
    if-eqz v1, :L1
  .line 387
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator;->startListeningForBackCallbacks()V
    return-void
  :L1
  .line 389
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator;->stopListeningForBackCallbacks()V
    return-void
.end method

.method private wrapInBottomSheet(ILandroid/view/View;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/View;
  .registers 6
  .line 301
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->ensureContainerAndBehavior()Landroid/widget/FrameLayout;
  .line 302
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->container:Landroid/widget/FrameLayout;
    sget v1, Lcom/google/android/material/R$id;->coordinator:I
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;
    if-eqz p1, :L0
    if-nez p2, :L0
  .line 304
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object p2
    const/4 v1, 0
    invoke-virtual { p2, p1, v0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p2
  :L0
  .line 307
    iget-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->edgeToEdgeEnabled:Z
    if-eqz p1, :L1
  .line 308
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->container:Landroid/widget/FrameLayout;
    new-instance v1, Lcom/google/android/material/bottomsheet/BottomSheetDialog$1;
    invoke-direct { v1, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$1;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
    invoke-static { p1, v1 }, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V
  :L1
  .line 328
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheet:Landroid/widget/FrameLayout;
    invoke-virtual { p1 }, Landroid/widget/FrameLayout;->removeAllViews()V
    if-nez p3, :L2
  .line 330
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheet:Landroid/widget/FrameLayout;
    invoke-virtual { p1, p2 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    goto :L3
  :L2
  .line 332
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheet:Landroid/widget/FrameLayout;
    invoke-virtual { p1, p2, p3 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  :L3
  .line 335
    sget p1, Lcom/google/android/material/R$id;->touch_outside:I
  .line 336
    invoke-virtual { v0, p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->findViewById(I)Landroid/view/View;
    move-result-object p1
    new-instance p2, Lcom/google/android/material/bottomsheet/BottomSheetDialog$2;
    invoke-direct { p2, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$2;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
  .line 337
    invoke-virtual { p1, p2 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 347
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheet:Landroid/widget/FrameLayout;
    new-instance p2, Lcom/google/android/material/bottomsheet/BottomSheetDialog$3;
    invoke-direct { p2, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$3;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
    invoke-static { p1, p2 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
  .line 371
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheet:Landroid/widget/FrameLayout;
    new-instance p2, Lcom/google/android/material/bottomsheet/BottomSheetDialog$4;
    invoke-direct { p2, p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$4;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
    invoke-virtual { p1, p2 }, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 379
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->container:Landroid/widget/FrameLayout;
    return-object p1
.end method

.method public cancel()V
  .registers 4
  .line 231
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getBehavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    move-result-object v0
  .line 233
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->dismissWithAnimation:Z
    if-eqz v1, :L1
    invoke-virtual { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getState()I
    move-result v1
    const/4 v2, 5
    if-ne v1, v2, :L0
    goto :L1
  :L0
  .line 236
    invoke-virtual { v0, v2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V
    return-void
  :L1
  .line 234
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialog;->cancel()V
    return-void
.end method

.method public getBehavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
      "Landroid/widget/FrameLayout;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 252
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    if-nez v0, :L0
  .line 254
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->ensureContainerAndBehavior()Landroid/widget/FrameLayout;
  :L0
  .line 256
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    return-object v0
.end method

.method public getDismissWithAnimation()Z
  .registers 2
  .line 274
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->dismissWithAnimation:Z
    return v0
.end method

.method public getEdgeToEdgeEnabled()Z
  .registers 2
  .line 279
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->edgeToEdgeEnabled:Z
    return v0
.end method

.method public onAttachedToWindow()V
  .registers 6
  .line 180
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialog;->onAttachedToWindow()V
  .line 181
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getWindow()Landroid/view/Window;
    move-result-object v0
    if-eqz v0, :L4
  .line 184
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->edgeToEdgeEnabled:Z
    const/4 v2, 1
    if-eqz v1, :L0
  .line 185
    invoke-virtual { v0 }, Landroid/view/Window;->getNavigationBarColor()I
    move-result v1
    invoke-static { v1 }, Landroid/graphics/Color;->alpha(I)I
    move-result v1
    const/16 v3, 255
    if-ge v1, v3, :L0
    move v1, v2
    goto :L1
  :L0
    const/4 v1, 0
  :L1
  .line 186
    iget-object v3, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->container:Landroid/widget/FrameLayout;
    if-eqz v3, :L2
    xor-int/lit8 v4, v1, 1
  .line 187
    invoke-virtual { v3, v4 }, Landroid/widget/FrameLayout;->setFitsSystemWindows(Z)V
  :L2
  .line 189
    iget-object v3, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->coordinator:Landroidx/coordinatorlayout/widget/CoordinatorLayout;
    if-eqz v3, :L3
    xor-int/lit8 v4, v1, 1
  .line 190
    invoke-virtual { v3, v4 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setFitsSystemWindows(Z)V
  :L3
    xor-int/2addr v1, v2
  .line 192
    invoke-static { v0, v1 }, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V
  .line 194
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->edgeToEdgeCallback:Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;
    if-eqz v1, :L4
  .line 195
    invoke-virtual { v1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->setWindow(Landroid/view/Window;)V
  :L4
  .line 199
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->updateListeningForBackCallbacks()V
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
  .registers 3
  .line 129
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->onCreate(Landroid/os/Bundle;)V
  .line 130
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    if-eqz p1, :L0
    const/4 v0, 0
  .line 133
    invoke-virtual { p1, v0 }, Landroid/view/Window;->setStatusBarColor(I)V
    const/high16 v0, -32768
  .line 135
    invoke-virtual { p1, v0 }, Landroid/view/Window;->addFlags(I)V
    const/4 v0, -1
  .line 142
    invoke-virtual { p1, v0, v0 }, Landroid/view/Window;->setLayout(II)V
  :L0
    return-void
.end method

.method public onDetachedFromWindow()V
  .registers 3
  .line 204
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->edgeToEdgeCallback:Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;
    if-eqz v0, :L0
    const/4 v1, 0
  .line 205
    invoke-virtual { v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->setWindow(Landroid/view/Window;)V
  :L0
  .line 208
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->backOrchestrator:Lcom/google/android/material/motion/MaterialBackOrchestrator;
    if-eqz v0, :L1
  .line 209
    invoke-virtual { v0 }, Lcom/google/android/material/motion/MaterialBackOrchestrator;->stopListeningForBackCallbacks()V
  :L1
    return-void
.end method

.method protected onStart()V
  .registers 3
  .line 172
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialog;->onStart()V
  .line 173
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getState()I
    move-result v0
    const/4 v1, 5
    if-ne v0, v1, :L0
  .line 174
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V
  :L0
    return-void
.end method

.method removeDefaultCallback()V
  .registers 3
  .line 419
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->bottomSheetCallback:Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->removeBottomSheetCallback(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;)V
    return-void
.end method

.method public setCancelable(Z)V
  .registers 3
  .line 158
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->setCancelable(Z)V
  .line 159
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->cancelable:Z
    if-eq v0, p1, :L1
  .line 160
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->cancelable:Z
  .line 161
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->behavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    if-eqz v0, :L0
  .line 162
    invoke-virtual { v0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setHideable(Z)V
  :L0
  .line 164
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getWindow()Landroid/view/Window;
    move-result-object p1
    if-eqz p1, :L1
  .line 165
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->updateListeningForBackCallbacks()V
  :L1
    return-void
.end method

.method public setCanceledOnTouchOutside(Z)V
  .registers 4
  .line 242
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->setCanceledOnTouchOutside(Z)V
    const/4 v0, 1
    if-eqz p1, :L0
  .line 243
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->cancelable:Z
    if-nez v1, :L0
  .line 244
    iput-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->cancelable:Z
  :L0
  .line 246
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->canceledOnTouchOutside:Z
  .line 247
    iput-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->canceledOnTouchOutsideSet:Z
    return-void
.end method

.method public setContentView(I)V
  .registers 3
    const/4 v0, 0
  .line 124
    invoke-direct { p0, p1, v0, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->wrapInBottomSheet(ILandroid/view/View;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/View;
    move-result-object p1
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->setContentView(Landroid/view/View;)V
    return-void
.end method

.method public setContentView(Landroid/view/View;)V
  .registers 4
    const/4 v0, 0
    const/4 v1, 0
  .line 148
    invoke-direct { p0, v0, p1, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->wrapInBottomSheet(ILandroid/view/View;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/View;
    move-result-object p1
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->setContentView(Landroid/view/View;)V
    return-void
.end method

.method public setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .registers 4
    const/4 v0, 0
  .line 153
    invoke-direct { p0, v0, p1, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->wrapInBottomSheet(ILandroid/view/View;Landroid/view/ViewGroup$LayoutParams;)Landroid/view/View;
    move-result-object p1
    invoke-super { p0, p1 }, Landroidx/appcompat/app/AppCompatDialog;->setContentView(Landroid/view/View;)V
    return-void
.end method

.method public setDismissWithAnimation(Z)V
  .registers 2
  .line 266
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->dismissWithAnimation:Z
    return-void
.end method

.method shouldWindowCloseOnTouchOutside()Z
  .registers 4
  .line 394
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->canceledOnTouchOutsideSet:Z
    if-nez v0, :L0
  .line 396
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getContext()Landroid/content/Context;
    move-result-object v0
    const v1, 16843611
    filled-new-array { v1 }, [I
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, 1
  .line 397
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->canceledOnTouchOutside:Z
  .line 398
    invoke-virtual { v0 }, Landroid/content/res/TypedArray;->recycle()V
  .line 399
    iput-boolean v2, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->canceledOnTouchOutsideSet:Z
  :L0
  .line 401
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->canceledOnTouchOutside:Z
    return v0
.end method
