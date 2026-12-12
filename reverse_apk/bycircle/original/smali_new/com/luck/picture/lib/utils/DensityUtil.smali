.class public Lcom/luck/picture/lib/utils/DensityUtil;
.super Ljava/lang/Object;
.source "DensityUtil.java"

.method public constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static dip2px(Landroid/content/Context;F)I
  .registers 2
  .line 264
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

.method private static getInternalDimensionSize(Landroid/content/Context;Ljava/lang/String;)I
  .catch Landroid/content/res/Resources$NotFoundException; { :L0 .. :L2 } :L5
  .registers 6
    const/4 v0, 0
  :L0
  .line 221
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v1
    const-string v2, "dimen"
    const-string v3, "android"
    invoke-virtual { v1, p1, v2, v3 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p1
    if-lez p1, :L5
  .line 223
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
  .line 224
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, p1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    if-lt p1, v1, :L1
    return p1
  :L1
  .line 229
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
  .line 230
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F
  :L2
    int-to-float v0, v1
    mul-float/2addr v0, p1
    div-float/2addr v0, p0
    const/4 p0, 0
    cmpl-float p0, v0, p0
    const/high16 p1, 16128
    if-ltz p0, :L3
    add-float/2addr v0, p1
    goto :L4
  :L3
    sub-float/2addr v0, p1
  :L4
    float-to-int p0, v0
    return p0
  :L5
    return v0
.end method

.method public static getNavigationBarHeight(Landroid/content/Context;)I
  .registers 4
  .line 203
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 204
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    const/4 v1, 0
    const/4 v2, 1
    if-ne v0, v2, :L0
    goto :L1
  :L0
    move v2, v1
  :L1
  .line 205
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/DensityUtil;->isNavBarVisible(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L4
    if-eqz v2, :L2
  .line 208
    const-string v0, "navigation_bar_height"
    goto :L3
  :L2
  .line 210
    const-string v0, "navigation_bar_height_landscape"
  :L3
  .line 212
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getInternalDimensionSize(Landroid/content/Context;Ljava/lang/String;)I
    move-result p0
    return p0
  :L4
    return v1
.end method

.method public static getNavigationBarWidth(Landroid/content/Context;)I
  .registers 2
  .line 187
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/DensityUtil;->isNavBarVisible(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L0
  .line 188
    const-string v0, "navigation_bar_width"
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getInternalDimensionSize(Landroid/content/Context;Ljava/lang/String;)I
    move-result p0
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static getRealScreenHeight(Landroid/content/Context;)I
  .registers 2
  .line 46
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
    const-string/jumbo v0, "window"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/WindowManager;
  .line 47
    new-instance v0, Landroid/graphics/Point;
    invoke-direct { v0 }, Landroid/graphics/Point;-><init>()V
  .line 48
    invoke-interface { p0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V
  .line 49
    iget p0, v0, Landroid/graphics/Point;->y:I
    return p0
.end method

.method public static getRealScreenWidth(Landroid/content/Context;)I
  .registers 2
  .line 33
    invoke-virtual { p0 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p0
    const-string/jumbo v0, "window"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/WindowManager;
  .line 34
    new-instance v0, Landroid/graphics/Point;
    invoke-direct { v0 }, Landroid/graphics/Point;-><init>()V
  .line 35
    invoke-interface { p0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V
  .line 36
    iget p0, v0, Landroid/graphics/Point;->x:I
    return p0
.end method

.method private static getResNameById(Landroid/content/Context;I)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 170
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0, p1 }, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
  .line 172
    const-string p0, ""
    return-object p0
.end method

.method public static getScreenHeight(Landroid/content/Context;)I
  .registers 2
  .line 60
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getRealScreenHeight(Landroid/content/Context;)I
    move-result v0
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getStatusNavigationBarHeight(Landroid/content/Context;)I
    move-result p0
    sub-int/2addr v0, p0
    return v0
.end method

.method private static getSmallestWidthDp(Landroid/app/Activity;)F
  .registers 3
  .line 243
    new-instance v0, Landroid/util/DisplayMetrics;
    invoke-direct { v0 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 245
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;
    move-result-object p0
    invoke-interface { p0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V
  .line 249
    iget p0, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    int-to-float p0, p0
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F
    div-float/2addr p0, v1
  .line 250
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    int-to-float v1, v1
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    div-float/2addr v1, v0
  .line 251
    invoke-static { p0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result p0
    return p0
.end method

.method public static getStatusBarHeight()I
  .registers 4
  .line 109
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
  .line 110
    const-string v1, "dimen"
    const-string v2, "android"
    const-string v3, "status_bar_height"
    invoke-virtual { v0, v3, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
  .line 111
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    return v0
.end method

.method public static getStatusBarHeight(Landroid/content/Context;)I
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L5
  .registers 5
  .line 82
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
  .line 83
    const-string v1, "dimen"
    const-string v2, "android"
    const-string v3, "status_bar_height"
    invoke-virtual { v0, v3, v1, v2 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-lez v1, :L6
  :L0
  .line 86
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v2
  .line 87
    invoke-virtual { v0, v1 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v1
    if-lt v1, v2, :L1
    goto :L7
  :L1
  .line 91
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F
  .line 92
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  :L2
    int-to-float v2, v2
    mul-float/2addr v2, v0
    div-float/2addr v2, v1
    const/4 v0, 0
    cmpl-float v0, v2, v0
    const/high16 v1, 16128
    if-ltz v0, :L3
    add-float/2addr v2, v1
    goto :L4
  :L3
    sub-float/2addr v2, v1
  :L4
    float-to-int v0, v2
    move v1, v0
    goto :L7
  :L5
  .line 98
    invoke-static { }, Lcom/luck/picture/lib/utils/DensityUtil;->getStatusBarHeight()I
    move-result v0
    goto :L8
  :L6
    const/4 v1, 0
  :L7
    move v0, v1
  :L8
    if-nez v0, :L9
    const/high16 v0, 16848
  .line 100
    invoke-static { p0, v0 }, Lcom/luck/picture/lib/utils/DensityUtil;->dip2px(Landroid/content/Context;F)I
    move-result v0
  :L9
    return v0
.end method

.method private static getStatusNavigationBarHeight(Landroid/content/Context;)I
  .registers 2
  .line 70
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/DensityUtil;->isNavBarVisible(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L0
  .line 71
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getStatusBarHeight(Landroid/content/Context;)I
    move-result v0
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getNavigationBarHeight(Landroid/content/Context;)I
    move-result p0
    add-int/2addr v0, p0
    return v0
  :L0
  .line 73
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getStatusBarHeight(Landroid/content/Context;)I
    move-result p0
    return p0
.end method

.method public static isNavBarVisible(Landroid/content/Context;)Z
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L8
  .registers 9
  .line 123
    instance-of v0, p0, Landroid/app/Activity;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 126
    check-cast p0, Landroid/app/Activity;
  .line 127
    invoke-virtual { p0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
  .line 128
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup;
  .line 129
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v2
    move v3, v1
  :L1
    const/4 v4, 1
    if-ge v3, v2, :L3
  .line 130
    invoke-virtual { v0, v3 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  .line 131
    invoke-virtual { v5 }, Landroid/view/View;->getId()I
    move-result v6
    const/4 v7, -1
    if-eq v6, v7, :L2
  .line 133
    invoke-static { p0, v6 }, Lcom/luck/picture/lib/utils/DensityUtil;->getResNameById(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v6
  .line 134
    const-string v7, "navigationBarBackground"
    invoke-virtual { v7, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L2
  .line 135
    invoke-virtual { v5 }, Landroid/view/View;->getVisibility()I
    move-result v5
    if-nez v5, :L2
    move v2, v4
    goto :L4
  :L2
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
    move v2, v1
  :L4
    if-eqz v2, :L10
  .line 145
    invoke-static { }, Lcom/luck/picture/lib/immersive/RomUtils;->isSamsung()Z
    move-result v2
    if-eqz v2, :L8
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 29
    if-ge v2, v3, :L8
  :L5
  .line 149
    invoke-virtual { p0 }, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    const-string v2, "navigationbar_hide_bar_enabled"
    invoke-static { p0, v2 }, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I
    move-result p0
  :L6
    if-nez p0, :L7
    return v4
  :L7
    return v1
  :L8
  .line 154
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getSystemUiVisibility()I
    move-result p0
    and-int/lit8 p0, p0, 2
    if-nez p0, :L9
    move v1, v4
  :L9
    return v1
  :L10
    return v2
.end method

.method public static isNavigationAtBottom(Landroid/app/Activity;)Z
  .registers 5
  .line 255
    invoke-virtual { p0 }, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
    move-result-object v0
  .line 256
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    const/4 v1, 0
    const/4 v2, 1
    if-ne v0, v2, :L0
    move v0, v2
    goto :L1
  :L0
    move v0, v1
  :L1
  .line 257
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getSmallestWidthDp(Landroid/app/Activity;)F
    move-result p0
    const/high16 v3, 17430
    cmpl-float p0, p0, v3
    if-gez p0, :L3
    if-eqz v0, :L2
    goto :L3
  :L2
    return v1
  :L3
    return v2
.end method
