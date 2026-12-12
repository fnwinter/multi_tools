.class public Lcom/google/android/material/internal/EdgeToEdgeUtils;
.super Ljava/lang/Object;
.source "EdgeToEdgeUtils.java"

.field private final static EDGE_TO_EDGE_BAR_ALPHA:I = 128

.method private constructor <init>()V
  .registers 1
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static applyEdgeToEdge(Landroid/view/Window;Z)V
  .registers 3
    const/4 v0, 0
  .line 55
    invoke-static { p0, p1, v0, v0 }, Lcom/google/android/material/internal/EdgeToEdgeUtils;->applyEdgeToEdge(Landroid/view/Window;ZLjava/lang/Integer;Ljava/lang/Integer;)V
    return-void
.end method

.method public static applyEdgeToEdge(Landroid/view/Window;ZLjava/lang/Integer;Ljava/lang/Integer;)V
  .registers 9
    const/4 v0, 0
    const/4 v1, 1
    if-eqz p2, :L1
  .line 78
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result v2
    if-nez v2, :L0
    goto :L1
  :L0
    move v2, v0
    goto :L2
  :L1
    move v2, v1
  :L2
    if-eqz p3, :L3
  .line 80
    invoke-virtual { p3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    if-nez v3, :L4
  :L3
    move v0, v1
  :L4
    if-nez v2, :L5
    if-eqz v0, :L7
  :L5
  .line 83
    invoke-virtual { p0 }, Landroid/view/Window;->getContext()Landroid/content/Context;
    move-result-object v1
    const v3, 16842801
    const/high16 v4, -256
    invoke-static { v1, v3, v4 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/content/Context;II)I
    move-result v1
    if-eqz v2, :L6
  .line 85
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
  :L6
    if-eqz v0, :L7
  .line 88
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
  :L7
    xor-int/lit8 v0, p1, 1
  .line 92
    invoke-static { p0, v0 }, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V
  .line 94
    invoke-virtual { p0 }, Landroid/view/Window;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/google/android/material/internal/EdgeToEdgeUtils;->getStatusBarColor(Landroid/content/Context;Z)I
    move-result v0
  .line 95
    invoke-virtual { p0 }, Landroid/view/Window;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1, p1 }, Lcom/google/android/material/internal/EdgeToEdgeUtils;->getNavigationBarColor(Landroid/content/Context;Z)I
    move-result p1
  .line 97
    invoke-virtual { p0, v0 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 98
    invoke-virtual { p0, p1 }, Landroid/view/Window;->setNavigationBarColor(I)V
  .line 102
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result p2
    invoke-static { p2 }, Lcom/google/android/material/color/MaterialColors;->isColorLight(I)Z
    move-result p2
    invoke-static { v0, p2 }, Lcom/google/android/material/internal/EdgeToEdgeUtils;->isUsingLightSystemBar(IZ)Z
    move-result p2
  .line 100
    invoke-static { p0, p2 }, Lcom/google/android/material/internal/EdgeToEdgeUtils;->setLightStatusBar(Landroid/view/Window;Z)V
  .line 106
    invoke-virtual { p3 }, Ljava/lang/Integer;->intValue()I
    move-result p2
    invoke-static { p2 }, Lcom/google/android/material/color/MaterialColors;->isColorLight(I)Z
    move-result p2
  .line 105
    invoke-static { p1, p2 }, Lcom/google/android/material/internal/EdgeToEdgeUtils;->isUsingLightSystemBar(IZ)Z
    move-result p1
  .line 103
    invoke-static { p0, p1 }, Lcom/google/android/material/internal/EdgeToEdgeUtils;->setLightNavigationBar(Landroid/view/Window;Z)V
    return-void
.end method

.method private static getNavigationBarColor(Landroid/content/Context;Z)I
  .registers 6
    const/high16 v0, -256
    const v1, 16843858
    if-eqz p1, :L0
  .line 152
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 27
    if-ge v2, v3, :L0
  .line 154
    invoke-static { p0, v1, v0 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/content/Context;II)I
    move-result p0
    const/16 p1, 128
  .line 155
    invoke-static { p0, p1 }, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I
    move-result p0
    return p0
  :L0
    if-eqz p1, :L1
    const/4 p0, 0
    return p0
  :L1
  .line 160
    invoke-static { p0, v1, v0 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/content/Context;II)I
    move-result p0
    return p0
.end method

.method private static getStatusBarColor(Landroid/content/Context;Z)I
  .registers 3
    if-eqz p1, :L0
    const/4 p0, 0
    return p0
  :L0
    const p1, 16843857
    const/high16 v0, -256
  .line 146
    invoke-static { p0, p1, v0 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/content/Context;II)I
    move-result p0
    return p0
.end method

.method private static isUsingLightSystemBar(IZ)Z
  .registers 3
  .line 164
    invoke-static { p0 }, Lcom/google/android/material/color/MaterialColors;->isColorLight(I)Z
    move-result v0
    if-nez v0, :L1
    if-nez p0, :L0
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static setLightNavigationBar(Landroid/view/Window;Z)V
  .registers 3
  .line 131
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-static { p0, v0 }, Landroidx/core/view/WindowCompat;->getInsetsController(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;
    move-result-object p0
  .line 132
    invoke-virtual { p0, p1 }, Landroidx/core/view/WindowInsetsControllerCompat;->setAppearanceLightNavigationBars(Z)V
    return-void
.end method

.method public static setLightStatusBar(Landroid/view/Window;Z)V
  .registers 3
  .line 118
    invoke-virtual { p0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    invoke-static { p0, v0 }, Landroidx/core/view/WindowCompat;->getInsetsController(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;
    move-result-object p0
  .line 119
    invoke-virtual { p0, p1 }, Landroidx/core/view/WindowInsetsControllerCompat;->setAppearanceLightStatusBars(Z)V
    return-void
.end method
