.class public Lcom/google/android/material/color/HarmonizedColors;
.super Ljava/lang/Object;
.source "HarmonizedColors.java"

.field private final static TAG:Ljava/lang/String; = "HarmonizedColors"

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 50
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static addHarmonizedColorAttributesToReplacementMap(Ljava/util/Map;Landroid/content/res/TypedArray;Landroid/content/res/TypedArray;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;",
      "Landroid/content/res/TypedArray;",
      "Landroid/content/res/TypedArray;",
      "I)V"
    }
  .end annotation
  .registers 8
    if-eqz p2, :L0
    goto :L1
  :L0
    move-object p2, p1
  :L1
    const/4 v0, 0
    move v1, v0
  :L2
  .line 184
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->getIndexCount()I
    move-result v2
    if-ge v1, v2, :L4
  .line 185
    invoke-virtual { p2, v1, v0 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v2
    if-eqz v2, :L3
  .line 187
    invoke-virtual { p1, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v3
    if-eqz v3, :L3
  .line 188
    invoke-virtual { p1, v1 }, Landroid/content/res/TypedArray;->getType(I)I
    move-result v3
    invoke-static { v3 }, Lcom/google/android/material/color/ResourcesLoaderUtils;->isColorResource(I)Z
    move-result v3
    if-eqz v3, :L3
  .line 189
    invoke-virtual { p1, v1, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v3
  .line 191
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static { v3, p3 }, Lcom/google/android/material/color/MaterialColors;->harmonize(II)I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
  .line 190
    invoke-interface { p0, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    add-int/lit8 v1, v1, 1
    goto :L2
  :L4
    return-void
.end method

.method public static applyToContextIfAvailable(Landroid/content/Context;Lcom/google/android/material/color/HarmonizedColorsOptions;)V
  .registers 4
  .line 68
    invoke-static { }, Lcom/google/android/material/color/HarmonizedColors;->isHarmonizedColorAvailable()Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 72
    invoke-static { p0, p1 }, Lcom/google/android/material/color/HarmonizedColors;->createHarmonizedColorReplacementMap(Landroid/content/Context;Lcom/google/android/material/color/HarmonizedColorsOptions;)Ljava/util/Map;
    move-result-object v0
    const/4 v1, 0
  .line 73
    invoke-virtual { p1, v1 }, Lcom/google/android/material/color/HarmonizedColorsOptions;->getThemeOverlayResourceId(I)I
    move-result p1
  .line 75
    invoke-static { p0, v0 }, Lcom/google/android/material/color/ResourcesLoaderUtils;->addResourcesLoaderToContext(Landroid/content/Context;Ljava/util/Map;)Z
    move-result v0
    if-eqz v0, :L1
    if-eqz p1, :L1
  .line 77
    invoke-static { p0, p1 }, Lcom/google/android/material/color/ThemeUtils;->applyThemeOverlay(Landroid/content/Context;I)V
  :L1
    return-void
.end method

.method private static createHarmonizedColorReplacementMap(Landroid/content/Context;Lcom/google/android/material/color/HarmonizedColorsOptions;)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/google/android/material/color/HarmonizedColorsOptions;",
      ")",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 9
  .line 132
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 134
    invoke-virtual { p1 }, Lcom/google/android/material/color/HarmonizedColorsOptions;->getColorAttributeToHarmonizeWith()I
    move-result v1
    sget-object v2, Lcom/google/android/material/color/HarmonizedColors;->TAG:Ljava/lang/String;
    invoke-static { p0, v1, v2 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/content/Context;ILjava/lang/String;)I
    move-result v1
  .line 137
    invoke-virtual { p1 }, Lcom/google/android/material/color/HarmonizedColorsOptions;->getColorResourceIds()[I
    move-result-object v2
    array-length v3, v2
    const/4 v4, 0
  :L0
    if-ge v4, v3, :L1
    aget v5, v2, v4
  .line 140
    invoke-static { p0, v5 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v6
  .line 139
    invoke-static { v6, v1 }, Lcom/google/android/material/color/MaterialColors;->harmonize(II)I
    move-result v6
  .line 141
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-interface { v0, v5, v6 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
  .line 144
    invoke-virtual { p1 }, Lcom/google/android/material/color/HarmonizedColorsOptions;->getColorAttributes()Lcom/google/android/material/color/HarmonizedColorAttributes;
    move-result-object p1
    if-eqz p1, :L4
  .line 146
    invoke-virtual { p1 }, Lcom/google/android/material/color/HarmonizedColorAttributes;->getAttributes()[I
    move-result-object v2
  .line 147
    array-length v3, v2
    if-lez v3, :L4
  .line 151
    invoke-virtual { p1 }, Lcom/google/android/material/color/HarmonizedColorAttributes;->getThemeOverlay()I
    move-result p1
  .line 152
    invoke-virtual { p0, v2 }, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object v3
    if-eqz p1, :L2
  .line 156
    new-instance v4, Landroid/view/ContextThemeWrapper;
    invoke-direct { v4, p0, p1 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
    invoke-virtual { v4, v2 }, Landroid/view/ContextThemeWrapper;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object p0
    goto :L3
  :L2
    const/4 p0, 0
  :L3
  .line 158
    invoke-static { v0, v3, p0, v1 }, Lcom/google/android/material/color/HarmonizedColors;->addHarmonizedColorAttributesToReplacementMap(Ljava/util/Map;Landroid/content/res/TypedArray;Landroid/content/res/TypedArray;I)V
  .line 164
    invoke-virtual { v3 }, Landroid/content/res/TypedArray;->recycle()V
    if-eqz p0, :L4
  .line 166
    invoke-virtual { p0 }, Landroid/content/res/TypedArray;->recycle()V
  :L4
    return-object v0
.end method

.method public static isHarmonizedColorAvailable()Z
  .registers 2
  .line 126
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 30
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static wrapContextIfAvailable(Landroid/content/Context;Lcom/google/android/material/color/HarmonizedColorsOptions;)Landroid/content/Context;
  .registers 4
  .line 96
    invoke-static { }, Lcom/google/android/material/color/HarmonizedColors;->isHarmonizedColorAvailable()Z
    move-result v0
    if-nez v0, :L0
    return-object p0
  :L0
  .line 101
    invoke-static { p0, p1 }, Lcom/google/android/material/color/HarmonizedColors;->createHarmonizedColorReplacementMap(Landroid/content/Context;Lcom/google/android/material/color/HarmonizedColorsOptions;)Ljava/util/Map;
    move-result-object v0
  .line 104
    sget v1, Lcom/google/android/material/R$style;->ThemeOverlay_Material3_HarmonizedColors_Empty:I
  .line 105
    invoke-virtual { p1, v1 }, Lcom/google/android/material/color/HarmonizedColorsOptions;->getThemeOverlayResourceId(I)I
    move-result p1
  .line 106
    new-instance v1, Landroid/view/ContextThemeWrapper;
    invoke-direct { v1, p0, p1 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
  .line 109
    new-instance p1, Landroid/content/res/Configuration;
    invoke-direct { p1 }, Landroid/content/res/Configuration;-><init>()V
    invoke-virtual { v1, p1 }, Landroid/view/ContextThemeWrapper;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V
  .line 111
    invoke-static { v1, v0 }, Lcom/google/android/material/color/ResourcesLoaderUtils;->addResourcesLoaderToContext(Landroid/content/Context;Ljava/util/Map;)Z
    move-result p1
    if-eqz p1, :L1
    move-object p0, v1
  :L1
    return-object p0
.end method
