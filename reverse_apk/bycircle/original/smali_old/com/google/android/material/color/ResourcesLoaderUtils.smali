.class final Lcom/google/android/material/color/ResourcesLoaderUtils;
.super Ljava/lang/Object;
.source "ResourcesLoaderUtils.java"

.method private constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static addResourcesLoaderToContext(Landroid/content/Context;Ljava/util/Map;)Z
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
  .registers 5
  .line 35
    invoke-static { p0, p1 }, Lcom/google/android/material/color/ColorResourcesLoaderCreator;->create(Landroid/content/Context;Ljava/util/Map;)Landroid/content/res/loader/ResourcesLoader;
    move-result-object p1
    const/4 v0, 0
    if-eqz p1, :L0
  .line 37
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    const/4 v1, 1
    new-array v2, v1, [Landroid/content/res/loader/ResourcesLoader;
    aput-object p1, v2, v0
    invoke-virtual { p0, v2 }, Landroid/content/res/Resources;->addLoaders([Landroid/content/res/loader/ResourcesLoader;)V
    return v1
  :L0
    return v0
.end method

.method static isColorResource(I)Z
  .registers 2
    const/16 v0, 28
    if-gt v0, p0, :L0
    const/16 v0, 31
    if-gt p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method
