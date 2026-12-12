.class public Lcom/yalantis/ucrop/util/DensityUtil;
.super Ljava/lang/Object;
.source "DensityUtil.java"

.method public constructor <init>()V
  .registers 1
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static dip2px(Landroid/content/Context;F)I
  .registers 2
  .line 16
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p1, p0
    const/high16 p0, 16128
    add-float/2addr p1, p0
    float-to-int p0, p1
    return p0
.end method

.method public static getStatusBarHeight(Landroid/content/Context;)I
  .registers 5
  .line 25
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    const-string v1, "dimen"
    const-string v2, "android"
    const-string v3, "status_bar_height"
    invoke-virtual { v0, v3, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-lez v0, :L0
  .line 27
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-nez v0, :L2
    const/high16 v0, 16848
  .line 29
    invoke-static { p0, v0 }, Lcom/yalantis/ucrop/util/DensityUtil;->dip2px(Landroid/content/Context;F)I
    move-result v0
  :L2
    return v0
.end method
