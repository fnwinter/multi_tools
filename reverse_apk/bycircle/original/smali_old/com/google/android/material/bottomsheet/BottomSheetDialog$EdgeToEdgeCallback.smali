.class Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;
.super Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;
.source "BottomSheetDialog.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/bottomsheet/BottomSheetDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "EdgeToEdgeCallback"
.end annotation

.field private final insetsCompat:Landroidx/core/view/WindowInsetsCompat;

.field private final lightBottomSheet:Ljava/lang/Boolean;

.field private lightStatusBar:Z

.field private window:Landroid/view/Window;

.method private constructor <init>(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)V
  .registers 3
  .line 446
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;-><init>()V
  .line 447
    iput-object p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->insetsCompat:Landroidx/core/view/WindowInsetsCompat;
  .line 452
    invoke-static { p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->from(Landroid/view/View;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object p2
    if-eqz p2, :L0
  .line 454
    invoke-virtual { p2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->getFillColor()Landroid/content/res/ColorStateList;
    move-result-object p2
    goto :L1
  :L0
  .line 456
    invoke-virtual { p1 }, Landroid/view/View;->getBackgroundTintList()Landroid/content/res/ColorStateList;
    move-result-object p2
  :L1
    if-eqz p2, :L2
  .line 461
    invoke-virtual { p2 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result p1
    invoke-static { p1 }, Lcom/google/android/material/color/MaterialColors;->isColorLight(I)Z
    move-result p1
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->lightBottomSheet:Ljava/lang/Boolean;
    goto :L4
  :L2
  .line 463
    invoke-static { p1 }, Lcom/google/android/material/internal/ViewUtils;->getBackgroundColor(Landroid/view/View;)Ljava/lang/Integer;
    move-result-object p1
    if-eqz p1, :L3
  .line 466
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    invoke-static { p1 }, Lcom/google/android/material/color/MaterialColors;->isColorLight(I)Z
    move-result p1
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->lightBottomSheet:Ljava/lang/Boolean;
    goto :L4
  :L3
    const/4 p1, 0
  .line 469
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->lightBottomSheet:Ljava/lang/Boolean;
  :L4
    return-void
.end method

.method synthetic constructor <init>(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;Lcom/google/android/material/bottomsheet/BottomSheetDialog$1;)V
  .registers 4
  .line 437
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;-><init>(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)V
    return-void
.end method

.method private setPaddingForPosition(Landroid/view/View;)V
  .registers 6
  .line 502
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->insetsCompat:Landroidx/core/view/WindowInsetsCompat;
    invoke-virtual { v1 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I
    move-result v1
    if-ge v0, v1, :L3
  .line 505
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->window:Landroid/view/Window;
    if-eqz v0, :L2
  .line 507
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->lightBottomSheet:Ljava/lang/Boolean;
    if-nez v1, :L0
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->lightStatusBar:Z
    goto :L1
  :L0
    invoke-virtual { v1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
  :L1
  .line 506
    invoke-static { v0, v1 }, Lcom/google/android/material/internal/EdgeToEdgeUtils;->setLightStatusBar(Landroid/view/Window;Z)V
  :L2
  .line 511
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingLeft()I
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->insetsCompat:Landroidx/core/view/WindowInsetsCompat;
  .line 512
    invoke-virtual { v1 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I
    move-result v1
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v2
    sub-int/2addr v1, v2
  .line 513
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingRight()I
    move-result v2
  .line 514
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingBottom()I
    move-result v3
  .line 510
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/view/View;->setPadding(IIII)V
    goto :L5
  :L3
  .line 515
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v0
    if-eqz v0, :L5
  .line 518
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->window:Landroid/view/Window;
    if-eqz v0, :L4
  .line 519
    iget-boolean v1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->lightStatusBar:Z
    invoke-static { v0, v1 }, Lcom/google/android/material/internal/EdgeToEdgeUtils;->setLightStatusBar(Landroid/view/Window;Z)V
  :L4
  .line 522
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingLeft()I
    move-result v0
  .line 524
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingRight()I
    move-result v1
  .line 525
    invoke-virtual { p1 }, Landroid/view/View;->getPaddingBottom()I
    move-result v2
    const/4 v3, 0
  .line 521
    invoke-virtual { p1, v0, v3, v1, v2 }, Landroid/view/View;->setPadding(IIII)V
  :L5
    return-void
.end method

.method onLayout(Landroid/view/View;)V
  .registers 2
  .line 486
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->setPaddingForPosition(Landroid/view/View;)V
    return-void
.end method

.method public onSlide(Landroid/view/View;F)V
  .registers 3
  .line 481
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->setPaddingForPosition(Landroid/view/View;)V
    return-void
.end method

.method public onStateChanged(Landroid/view/View;I)V
  .registers 3
  .line 476
    invoke-direct { p0, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->setPaddingForPosition(Landroid/view/View;)V
    return-void
.end method

.method setWindow(Landroid/view/Window;)V
  .registers 3
  .line 490
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->window:Landroid/view/Window;
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 493
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->window:Landroid/view/Window;
    if-eqz p1, :L1
  .line 496
    invoke-virtual { p1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-static { p1, v0 }, Landroidx/core/view/WindowCompat;->getInsetsController(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;
    move-result-object p1
  .line 497
    invoke-virtual { p1 }, Landroidx/core/view/WindowInsetsControllerCompat;->isAppearanceLightStatusBars()Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialog$EdgeToEdgeCallback;->lightStatusBar:Z
  :L1
    return-void
.end method
