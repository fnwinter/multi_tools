.class public Lcom/wynsbin/vciv/DensityUtils;
.super Ljava/lang/Object;
.source "DensityUtils.java"

.method private constructor <init>()V
  .registers 3
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 15
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "cannot be instantiated"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static dp2px(Landroid/content/Context;F)I
  .registers 3
  .line 27
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    const/4 v0, 1
  .line 26
    invoke-static { v0, p1, p0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p0
    float-to-int p0, p0
    return p0
.end method

.method public static px2dp(Landroid/content/Context;F)F
  .registers 2
  .line 50
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    div-float/2addr p1, p0
    return p1
.end method

.method public static px2sp(Landroid/content/Context;F)F
  .registers 2
  .line 62
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    iget p0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F
    div-float/2addr p1, p0
    return p1
.end method

.method public static sp2px(Landroid/content/Context;F)I
  .registers 3
  .line 39
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    const/4 v0, 2
  .line 38
    invoke-static { v0, p1, p0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p0
    float-to-int p0, p0
    return p0
.end method
