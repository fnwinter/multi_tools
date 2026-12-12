.class Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/color/ColorResourcesOverride;
.source "ResourcesLoaderColorResourcesOverride.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride$ResourcesLoaderColorResourcesOverrideSingleton;
  }
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride$1;)V
  .registers 2
  .line 34
    invoke-direct { p0 }, Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride;-><init>()V
    return-void
.end method

.method static getInstance()Lcom/google/android/material/color/ColorResourcesOverride;
  .registers 1
  .line 81
    invoke-static { }, Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride$ResourcesLoaderColorResourcesOverrideSingleton;->access$000()Lcom/google/android/material/color/ResourcesLoaderColorResourcesOverride;
    move-result-object v0
    return-object v0
.end method

.method public applyIfPossible(Landroid/content/Context;Ljava/util/Map;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;)Z"
    }
  .end annotation
  .registers 3
  .line 49
    invoke-static { p1, p2 }, Lcom/google/android/material/color/ResourcesLoaderUtils;->addResourcesLoaderToContext(Landroid/content/Context;Ljava/util/Map;)Z
    move-result p2
    if-eqz p2, :L0
  .line 50
    sget p2, Lcom/google/android/material/R$style;->ThemeOverlay_Material3_PersonalizedColors:I
    invoke-static { p1, p2 }, Lcom/google/android/material/color/ThemeUtils;->applyThemeOverlay(Landroid/content/Context;I)V
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public wrapContextIfPossible(Landroid/content/Context;Ljava/util/Map;)Landroid/content/Context;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;)",
      "Landroid/content/Context;"
    }
  .end annotation
  .registers 5
  .line 68
    new-instance v0, Landroid/view/ContextThemeWrapper;
    sget v1, Lcom/google/android/material/R$style;->ThemeOverlay_Material3_PersonalizedColors:I
    invoke-direct { v0, p1, v1 }, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V
  .line 72
    new-instance v1, Landroid/content/res/Configuration;
    invoke-direct { v1 }, Landroid/content/res/Configuration;-><init>()V
    invoke-virtual { v0, v1 }, Landroid/view/ContextThemeWrapper;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V
  .line 74
    invoke-static { v0, p2 }, Lcom/google/android/material/color/ResourcesLoaderUtils;->addResourcesLoaderToContext(Landroid/content/Context;Ljava/util/Map;)Z
    move-result p2
    if-eqz p2, :L0
    move-object p1, v0
  :L0
    return-object p1
.end method
