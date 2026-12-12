.class public Lcom/google/android/material/color/ColorContrast;
.super Ljava/lang/Object;
.source "ColorContrast.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/color/ColorContrast$ColorContrastActivityLifecycleCallbacks;
  }
.end annotation

.field private final static HIGH_CONTRAST_THRESHOLD:F = 0.6666667F

.field private final static MEDIUM_CONTRAST_THRESHOLD:F = 0.33333334F

.method private constructor <init>()V
  .registers 1
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static applyToActivitiesIfAvailable(Landroid/app/Application;Lcom/google/android/material/color/ColorContrastOptions;)V
  .registers 3
  .line 77
    invoke-static { }, Lcom/google/android/material/color/ColorContrast;->isContrastAvailable()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 81
    new-instance v0, Lcom/google/android/material/color/ColorContrast$ColorContrastActivityLifecycleCallbacks;
    invoke-direct { v0, p1 }, Lcom/google/android/material/color/ColorContrast$ColorContrastActivityLifecycleCallbacks;-><init>(Lcom/google/android/material/color/ColorContrastOptions;)V
    invoke-virtual { p0, v0 }, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    return-void
.end method

.method public static applyToActivityIfAvailable(Landroid/app/Activity;Lcom/google/android/material/color/ColorContrastOptions;)V
  .registers 3
  .line 98
    invoke-static { }, Lcom/google/android/material/color/ColorContrast;->isContrastAvailable()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 102
    invoke-static { p0, p1 }, Lcom/google/android/material/color/ColorContrast;->getContrastThemeOverlayResourceId(Landroid/content/Context;Lcom/google/android/material/color/ColorContrastOptions;)I
    move-result p1
    if-eqz p1, :L1
  .line 104
    invoke-static { p0, p1 }, Lcom/google/android/material/color/ThemeUtils;->applyThemeOverlay(Landroid/content/Context;I)V
  :L1
    return-void
.end method

.method private static getContrastThemeOverlayResourceId(Landroid/content/Context;Lcom/google/android/material/color/ColorContrastOptions;)I
  .registers 5
  .line 142
    const-string v0, "uimode"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/app/UiModeManager;
  .line 143
    invoke-static { }, Lcom/google/android/material/color/ColorContrast;->isContrastAvailable()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L5
    if-nez p0, :L0
    goto :L5
  :L0
  .line 147
    invoke-virtual { p0 }, Landroid/app/UiModeManager;->getContrast()F
    move-result p0
  .line 148
    invoke-virtual { p1 }, Lcom/google/android/material/color/ColorContrastOptions;->getMediumContrastThemeOverlay()I
    move-result v0
  .line 149
    invoke-virtual { p1 }, Lcom/google/android/material/color/ColorContrastOptions;->getHighContrastThemeOverlay()I
    move-result p1
    const v2, 1059760811
    cmpl-float v2, p0, v2
    if-ltz v2, :L3
    if-nez p1, :L1
    goto :L2
  :L1
    move v0, p1
  :L2
    return v0
  :L3
    const v2, 1051372203
    cmpl-float p0, p0, v2
    if-ltz p0, :L5
    if-nez v0, :L4
    move v0, p1
  :L4
    return v0
  :L5
    return v1
.end method

.method public static isContrastAvailable()Z
  .registers 2
  .line 137
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 34
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static wrapContextIfAvailable(Landroid/content/Context;Lcom/google/android/material/color/ColorContrastOptions;)Landroid/content/Context;
  .registers 3
  .line 123
    invoke-static { }, Lcom/google/android/material/color/ColorContrast;->isContrastAvailable()Z
    move-result v0
    if-nez v0, :L0
    return-object p0
  :L0
  .line 127
    invoke-static { p0, p1 }, Lcom/google/android/material/color/ColorContrast;->getContrastThemeOverlayResourceId(Landroid/content/Context;Lcom/google/android/material/color/ColorContrastOptions;)I
    move-result p1
    if-nez p1, :L1
    return-object p0
  :L1
  .line 131
    new-instance v0, Landroid/view/ContextThemeWrapper;
    invoke-direct { v0, p0, p1 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    return-object v0
.end method
