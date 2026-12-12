.class public Lcom/google/android/material/color/DynamicColors;
.super Ljava/lang/Object;
.source "DynamicColors.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/color/DynamicColors$Precondition;,
    Lcom/google/android/material/color/DynamicColors$DynamicColorsActivityLifecycleCallbacks;,
    Lcom/google/android/material/color/DynamicColors$OnAppliedCallback;,
    Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;
  }
.end annotation

.field private final static DEFAULT_DEVICE_SUPPORT_CONDITION:Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;

.field private final static DYNAMIC_COLOR_SUPPORTED_BRANDS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;",
      ">;"
    }
  .end annotation
.end field

.field private final static DYNAMIC_COLOR_SUPPORTED_MANUFACTURERS:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;",
      ">;"
    }
  .end annotation
.end field

.field private final static DYNAMIC_COLOR_THEME_OVERLAY_ATTRIBUTE:[I

.field private final static SAMSUNG_DEVICE_SUPPORT_CONDITION:Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;

.field private final static TAG:Ljava/lang/String;

.field private final static USE_DEFAULT_THEME_OVERLAY:I

.method static constructor <clinit>()V
  .registers 4
  .line 47
    sget v0, Lcom/google/android/material/R$attr;->dynamicColorThemeOverlay:I
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/color/DynamicColors;->DYNAMIC_COLOR_THEME_OVERLAY_ATTRIBUTE:[I
  .line 50
    new-instance v0, Lcom/google/android/material/color/DynamicColors$1;
    invoke-direct { v0 }, Lcom/google/android/material/color/DynamicColors$1;-><init>()V
    sput-object v0, Lcom/google/android/material/color/DynamicColors;->DEFAULT_DEVICE_SUPPORT_CONDITION:Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;
  .line 59
    new-instance v1, Lcom/google/android/material/color/DynamicColors$2;
    invoke-direct { v1 }, Lcom/google/android/material/color/DynamicColors$2;-><init>()V
    sput-object v1, Lcom/google/android/material/color/DynamicColors;->SAMSUNG_DEVICE_SUPPORT_CONDITION:Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;
  .line 81
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
  .line 82
    const-string v3, "fcnt"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 83
    const-string v3, "google"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 84
    const-string v3, "hmd global"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 85
    const-string v3, "infinix"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 86
    const-string v3, "infinix mobility limited"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 87
    const-string v3, "itel"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 88
    const-string v3, "kyocera"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 89
    const-string v3, "lenovo"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 90
    const-string v3, "lge"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 91
    const-string v3, "meizu"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 92
    const-string v3, "motorola"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 93
    const-string v3, "nothing"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 94
    const-string v3, "oneplus"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 95
    const-string v3, "oppo"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 96
    const-string v3, "realme"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 97
    const-string v3, "robolectric"
    invoke-interface { v2, v3, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 98
    const-string v3, "samsung"
    invoke-interface { v2, v3, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 99
    const-string v1, "sharp"
    invoke-interface { v2, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 100
    const-string v1, "shift"
    invoke-interface { v2, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 101
    const-string v1, "sony"
    invoke-interface { v2, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 102
    const-string v1, "tcl"
    invoke-interface { v2, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 103
    const-string v1, "tecno"
    invoke-interface { v2, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 104
    const-string v1, "tecno mobile limited"
    invoke-interface { v2, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 105
    const-string v1, "vivo"
    invoke-interface { v2, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 106
    const-string/jumbo v1, "wingtech"
    invoke-interface { v2, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 107
    const-string/jumbo v1, "xiaomi"
    invoke-interface { v2, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 108
    invoke-static { v2 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v1
    sput-object v1, Lcom/google/android/material/color/DynamicColors;->DYNAMIC_COLOR_SUPPORTED_MANUFACTURERS:Ljava/util/Map;
  .line 114
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 115
    const-string v2, "asus"
    invoke-interface { v1, v2, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 116
    const-string v2, "jio"
    invoke-interface { v1, v2, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 117
    invoke-static { v1 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/color/DynamicColors;->DYNAMIC_COLOR_SUPPORTED_BRANDS:Ljava/util/Map;
  .line 121
    const-string v0, "DynamicColors"
    sput-object v0, Lcom/google/android/material/color/DynamicColors;->TAG:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 123
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static applyIfAvailable(Landroid/app/Activity;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
  .line 234
    invoke-static { p0 }, Lcom/google/android/material/color/DynamicColors;->applyToActivityIfAvailable(Landroid/app/Activity;)V
    return-void
.end method

.method public static applyIfAvailable(Landroid/app/Activity;I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 246
    new-instance v0, Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    invoke-direct { v0 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;-><init>()V
  .line 247
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->setThemeOverlay(I)Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->build()Lcom/google/android/material/color/DynamicColorsOptions;
    move-result-object p1
  .line 246
    invoke-static { p0, p1 }, Lcom/google/android/material/color/DynamicColors;->applyToActivityIfAvailable(Landroid/app/Activity;Lcom/google/android/material/color/DynamicColorsOptions;)V
    return-void
.end method

.method public static applyIfAvailable(Landroid/app/Activity;Lcom/google/android/material/color/DynamicColors$Precondition;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 261
    new-instance v0, Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    invoke-direct { v0 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;-><init>()V
  .line 262
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->setPrecondition(Lcom/google/android/material/color/DynamicColors$Precondition;)Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->build()Lcom/google/android/material/color/DynamicColorsOptions;
    move-result-object p1
  .line 261
    invoke-static { p0, p1 }, Lcom/google/android/material/color/DynamicColors;->applyToActivityIfAvailable(Landroid/app/Activity;Lcom/google/android/material/color/DynamicColorsOptions;)V
    return-void
.end method

.method public static applyToActivitiesIfAvailable(Landroid/app/Application;)V
  .registers 2
  .line 135
    new-instance v0, Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    invoke-direct { v0 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;-><init>()V
    invoke-virtual { v0 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->build()Lcom/google/android/material/color/DynamicColorsOptions;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/google/android/material/color/DynamicColors;->applyToActivitiesIfAvailable(Landroid/app/Application;Lcom/google/android/material/color/DynamicColorsOptions;)V
    return-void
.end method

.method public static applyToActivitiesIfAvailable(Landroid/app/Application;I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 150
    new-instance v0, Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    invoke-direct { v0 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;-><init>()V
  .line 151
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->setThemeOverlay(I)Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->build()Lcom/google/android/material/color/DynamicColorsOptions;
    move-result-object p1
  .line 150
    invoke-static { p0, p1 }, Lcom/google/android/material/color/DynamicColors;->applyToActivitiesIfAvailable(Landroid/app/Application;Lcom/google/android/material/color/DynamicColorsOptions;)V
    return-void
.end method

.method public static applyToActivitiesIfAvailable(Landroid/app/Application;ILcom/google/android/material/color/DynamicColors$Precondition;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
  .line 184
    new-instance v0, Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    invoke-direct { v0 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;-><init>()V
  .line 187
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->setThemeOverlay(I)Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    move-result-object p1
  .line 188
    invoke-virtual { p1, p2 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->setPrecondition(Lcom/google/android/material/color/DynamicColors$Precondition;)Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    move-result-object p1
  .line 189
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->build()Lcom/google/android/material/color/DynamicColorsOptions;
    move-result-object p1
  .line 184
    invoke-static { p0, p1 }, Lcom/google/android/material/color/DynamicColors;->applyToActivitiesIfAvailable(Landroid/app/Application;Lcom/google/android/material/color/DynamicColorsOptions;)V
    return-void
.end method

.method public static applyToActivitiesIfAvailable(Landroid/app/Application;Lcom/google/android/material/color/DynamicColors$Precondition;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 167
    new-instance v0, Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    invoke-direct { v0 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;-><init>()V
  .line 168
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->setPrecondition(Lcom/google/android/material/color/DynamicColors$Precondition;)Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->build()Lcom/google/android/material/color/DynamicColorsOptions;
    move-result-object p1
  .line 167
    invoke-static { p0, p1 }, Lcom/google/android/material/color/DynamicColors;->applyToActivitiesIfAvailable(Landroid/app/Application;Lcom/google/android/material/color/DynamicColorsOptions;)V
    return-void
.end method

.method public static applyToActivitiesIfAvailable(Landroid/app/Application;Lcom/google/android/material/color/DynamicColorsOptions;)V
  .registers 3
  .line 221
    new-instance v0, Lcom/google/android/material/color/DynamicColors$DynamicColorsActivityLifecycleCallbacks;
    invoke-direct { v0, p1 }, Lcom/google/android/material/color/DynamicColors$DynamicColorsActivityLifecycleCallbacks;-><init>(Lcom/google/android/material/color/DynamicColorsOptions;)V
    invoke-virtual { p0, v0 }, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    return-void
.end method

.method public static applyToActivityIfAvailable(Landroid/app/Activity;)V
  .registers 2
  .line 272
    new-instance v0, Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    invoke-direct { v0 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;-><init>()V
    invoke-virtual { v0 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->build()Lcom/google/android/material/color/DynamicColorsOptions;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/google/android/material/color/DynamicColors;->applyToActivityIfAvailable(Landroid/app/Activity;Lcom/google/android/material/color/DynamicColorsOptions;)V
    return-void
.end method

.method public static applyToActivityIfAvailable(Landroid/app/Activity;Lcom/google/android/material/color/DynamicColorsOptions;)V
  .registers 7
  .line 285
    invoke-static { }, Lcom/google/android/material/color/DynamicColors;->isDynamicColorAvailable()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 291
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions;->getContentBasedSeedColor()Ljava/lang/Integer;
    move-result-object v0
    if-nez v0, :L2
  .line 293
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions;->getThemeOverlay()I
    move-result v0
    if-nez v0, :L1
  .line 294
    sget-object v0, Lcom/google/android/material/color/DynamicColors;->DYNAMIC_COLOR_THEME_OVERLAY_ATTRIBUTE:[I
    invoke-static { p0, v0 }, Lcom/google/android/material/color/DynamicColors;->getDefaultThemeOverlay(Landroid/content/Context;[I)I
    move-result v0
    goto :L3
  :L1
  .line 295
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions;->getThemeOverlay()I
    move-result v0
    goto :L3
  :L2
    const/4 v0, 0
  :L3
  .line 298
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions;->getPrecondition()Lcom/google/android/material/color/DynamicColors$Precondition;
    move-result-object v1
    invoke-interface { v1, p0, v0 }, Lcom/google/android/material/color/DynamicColors$Precondition;->shouldApplyDynamicColors(Landroid/app/Activity;I)Z
    move-result v1
    if-eqz v1, :L7
  .line 300
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions;->getContentBasedSeedColor()Ljava/lang/Integer;
    move-result-object v1
    if-eqz v1, :L5
  .line 301
    new-instance v0, Lcom/google/android/material/color/utilities/SchemeContent;
  .line 303
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions;->getContentBasedSeedColor()Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-static { v1 }, Lcom/google/android/material/color/utilities/Hct;->fromInt(I)Lcom/google/android/material/color/utilities/Hct;
    move-result-object v1
  .line 304
    invoke-static { p0 }, Lcom/google/android/material/color/MaterialColors;->isLightTheme(Landroid/content/Context;)Z
    move-result v2
    xor-int/lit8 v2, v2, 1
  .line 305
    invoke-static { p0 }, Lcom/google/android/material/color/DynamicColors;->getSystemContrast(Landroid/content/Context;)F
    move-result v3
    float-to-double v3, v3
    invoke-direct { v0, v1, v2, v3, v4 }, Lcom/google/android/material/color/utilities/SchemeContent;-><init>(Lcom/google/android/material/color/utilities/Hct;ZD)V
  .line 306
    invoke-static { }, Lcom/google/android/material/color/ColorResourcesOverride;->getInstance()Lcom/google/android/material/color/ColorResourcesOverride;
    move-result-object v1
    if-nez v1, :L4
    return-void
  :L4
  .line 312
    invoke-static { v0 }, Lcom/google/android/material/color/MaterialColorUtilitiesHelper;->createColorResourcesIdsToColorValues(Lcom/google/android/material/color/utilities/DynamicScheme;)Ljava/util/Map;
    move-result-object v0
  .line 310
    invoke-interface { v1, p0, v0 }, Lcom/google/android/material/color/ColorResourcesOverride;->applyIfPossible(Landroid/content/Context;Ljava/util/Map;)Z
    move-result v0
    if-nez v0, :L6
    return-void
  :L5
  .line 317
    invoke-static { p0, v0 }, Lcom/google/android/material/color/ThemeUtils;->applyThemeOverlay(Landroid/content/Context;I)V
  :L6
  .line 321
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions;->getOnAppliedCallback()Lcom/google/android/material/color/DynamicColors$OnAppliedCallback;
    move-result-object p1
    invoke-interface { p1, p0 }, Lcom/google/android/material/color/DynamicColors$OnAppliedCallback;->onApplied(Landroid/app/Activity;)V
  :L7
    return-void
.end method

.method private static getDefaultThemeOverlay(Landroid/content/Context;[I)I
  .registers 2
  .line 417
    invoke-virtual { p0, p1 }, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object p0
    const/4 p1, 0
  .line 418
    invoke-virtual { p0, p1, p1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p1
  .line 419
    invoke-virtual { p0 }, Landroid/content/res/TypedArray;->recycle()V
    return p1
.end method

.method private static getSystemContrast(Landroid/content/Context;)F
  .registers 3
  .line 482
    const-string v0, "uimode"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/app/UiModeManager;
    if-eqz p0, :L1
  .line 483
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 34
    if-ge v0, v1, :L0
    goto :L1
  :L0
  .line 485
    invoke-virtual { p0 }, Landroid/app/UiModeManager;->getContrast()F
    move-result p0
    goto :L2
  :L1
    const/4 p0, 0
  :L2
    return p0
.end method

.method public static isDynamicColorAvailable()Z
  .registers 5
  .line 401
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 31
    const/4 v2, 0
    if-ge v0, v1, :L0
    return v2
  :L0
  .line 404
    invoke-static { }, Landroidx/core/os/BuildCompat;->isAtLeastT()Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L1
    return v1
  :L1
  .line 407
    sget-object v0, Lcom/google/android/material/color/DynamicColors;->DYNAMIC_COLOR_SUPPORTED_MANUFACTURERS:Ljava/util/Map;
    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
  .line 408
    invoke-virtual { v3, v4 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;
    if-nez v0, :L2
  .line 410
    sget-object v0, Lcom/google/android/material/color/DynamicColors;->DYNAMIC_COLOR_SUPPORTED_BRANDS:Ljava/util/Map;
    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
  .line 411
    invoke-virtual { v3, v4 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;
  :L2
    if-eqz v0, :L3
  .line 413
    invoke-interface { v0 }, Lcom/google/android/material/color/DynamicColors$DeviceSupportCondition;->isSupported()Z
    move-result v0
    if-eqz v0, :L3
    move v2, v1
  :L3
    return v2
.end method

.method public static wrapContextIfAvailable(Landroid/content/Context;)Landroid/content/Context;
  .registers 2
    const/4 v0, 0
  .line 337
    invoke-static { p0, v0 }, Lcom/google/android/material/color/DynamicColors;->wrapContextIfAvailable(Landroid/content/Context;I)Landroid/content/Context;
    move-result-object p0
    return-object p0
.end method

.method public static wrapContextIfAvailable(Landroid/content/Context;I)Landroid/content/Context;
  .registers 3
  .line 352
    new-instance v0, Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    invoke-direct { v0 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;-><init>()V
  .line 353
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->setThemeOverlay(I)Lcom/google/android/material/color/DynamicColorsOptions$Builder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions$Builder;->build()Lcom/google/android/material/color/DynamicColorsOptions;
    move-result-object p1
  .line 352
    invoke-static { p0, p1 }, Lcom/google/android/material/color/DynamicColors;->wrapContextIfAvailable(Landroid/content/Context;Lcom/google/android/material/color/DynamicColorsOptions;)Landroid/content/Context;
    move-result-object p0
    return-object p0
.end method

.method public static wrapContextIfAvailable(Landroid/content/Context;Lcom/google/android/material/color/DynamicColorsOptions;)Landroid/content/Context;
  .registers 7
  .line 369
    invoke-static { }, Lcom/google/android/material/color/DynamicColors;->isDynamicColorAvailable()Z
    move-result v0
    if-nez v0, :L0
    return-object p0
  :L0
  .line 372
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions;->getThemeOverlay()I
    move-result v0
    if-nez v0, :L1
  .line 374
    sget-object v0, Lcom/google/android/material/color/DynamicColors;->DYNAMIC_COLOR_THEME_OVERLAY_ATTRIBUTE:[I
    invoke-static { p0, v0 }, Lcom/google/android/material/color/DynamicColors;->getDefaultThemeOverlay(Landroid/content/Context;[I)I
    move-result v0
  :L1
    if-nez v0, :L2
    return-object p0
  :L2
  .line 381
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions;->getContentBasedSeedColor()Ljava/lang/Integer;
    move-result-object v1
    if-eqz v1, :L3
  .line 382
    new-instance v1, Lcom/google/android/material/color/utilities/SchemeContent;
  .line 384
    invoke-virtual { p1 }, Lcom/google/android/material/color/DynamicColorsOptions;->getContentBasedSeedColor()Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    invoke-static { p1 }, Lcom/google/android/material/color/utilities/Hct;->fromInt(I)Lcom/google/android/material/color/utilities/Hct;
    move-result-object p1
  .line 385
    invoke-static { p0 }, Lcom/google/android/material/color/MaterialColors;->isLightTheme(Landroid/content/Context;)Z
    move-result v2
    xor-int/lit8 v2, v2, 1
  .line 386
    invoke-static { p0 }, Lcom/google/android/material/color/DynamicColors;->getSystemContrast(Landroid/content/Context;)F
    move-result v3
    float-to-double v3, v3
    invoke-direct { v1, p1, v2, v3, v4 }, Lcom/google/android/material/color/utilities/SchemeContent;-><init>(Lcom/google/android/material/color/utilities/Hct;ZD)V
  .line 387
    invoke-static { }, Lcom/google/android/material/color/ColorResourcesOverride;->getInstance()Lcom/google/android/material/color/ColorResourcesOverride;
    move-result-object p1
    if-eqz p1, :L3
  .line 391
    invoke-static { v1 }, Lcom/google/android/material/color/MaterialColorUtilitiesHelper;->createColorResourcesIdsToColorValues(Lcom/google/android/material/color/utilities/DynamicScheme;)Ljava/util/Map;
    move-result-object v0
  .line 389
    invoke-interface { p1, p0, v0 }, Lcom/google/android/material/color/ColorResourcesOverride;->wrapContextIfPossible(Landroid/content/Context;Ljava/util/Map;)Landroid/content/Context;
    move-result-object p0
    return-object p0
  :L3
  .line 394
    new-instance p1, Landroid/view/ContextThemeWrapper;
    invoke-direct { p1, p0, v0 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    return-object p1
.end method
