.class public final Lcom/blankj/utilcode/util/AdaptScreenUtils;
.super Ljava/lang/Object;
.source "AdaptScreenUtils.java"

.field private static sMetricsFields:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/reflect/Field;",
      ">;"
    }
  .end annotation
.end field

.method private constructor <init>()V
  .registers 3
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 25
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method static synthetic access$000()V
  .registers 0
  .line 20
    invoke-static { }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->preLoad()V
    return-void
.end method

.method public static adaptHeight(Landroid/content/res/Resources;I)Landroid/content/res/Resources;
  .registers 3
    const/4 v0, 0
  .line 43
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->adaptHeight(Landroid/content/res/Resources;IZ)Landroid/content/res/Resources;
    move-result-object p0
    return-object p0
.end method

.method public static adaptHeight(Landroid/content/res/Resources;IZ)Landroid/content/res/Resources;
  .registers 4
  .line 51
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I
    if-eqz p2, :L0
  .line 52
    invoke-static { p0 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->getNavBarHeight(Landroid/content/res/Resources;)I
    move-result p2
    goto :L1
  :L0
    const/4 p2, 0
  :L1
    add-int/2addr v0, p2
    int-to-float p2, v0
    const/high16 v0, 17040
    mul-float/2addr p2, v0
    int-to-float p1, p1
    div-float/2addr p2, p1
  .line 54
    invoke-static { p0, p2 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->applyDisplayMetrics(Landroid/content/res/Resources;F)V
    return-object p0
.end method

.method public static adaptWidth(Landroid/content/res/Resources;I)Landroid/content/res/Resources;
  .registers 4
  .line 33
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I
    int-to-float v0, v0
    const/high16 v1, 17040
    mul-float/2addr v0, v1
    int-to-float p1, p1
    div-float/2addr v0, p1
  .line 34
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->applyDisplayMetrics(Landroid/content/res/Resources;F)V
    return-object p0
.end method

.method private static applyDisplayMetrics(Landroid/content/res/Resources;F)V
  .registers 3
  .line 101
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iput p1, v0, Landroid/util/DisplayMetrics;->xdpi:F
  .line 102
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iput p1, v0, Landroid/util/DisplayMetrics;->xdpi:F
  .line 103
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->applyOtherDisplayMetrics(Landroid/content/res/Resources;F)V
    return-void
.end method

.method private static applyMetricsFields(Landroid/content/res/Resources;F)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 4
  .line 148
    sget-object v0, Lcom/blankj/utilcode/util/AdaptScreenUtils;->sMetricsFields:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/reflect/Field;
  :L1
  .line 150
    invoke-virtual { v1, p0 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/util/DisplayMetrics;
    if-eqz v1, :L0
  .line 151
    iput p1, v1, Landroid/util/DisplayMetrics;->xdpi:F
  :L2
    goto :L0
  :L3
    move-exception v1
  .line 153
    invoke-virtual { v1 }, Ljava/lang/Exception;->printStackTrace()V
    goto :L0
  :L4
    return-void
.end method

.method private static applyOtherDisplayMetrics(Landroid/content/res/Resources;F)V
  .registers 9
  .line 120
    sget-object v0, Lcom/blankj/utilcode/util/AdaptScreenUtils;->sMetricsFields:Ljava/util/List;
    if-nez v0, :L5
  .line 121
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    sput-object v0, Lcom/blankj/utilcode/util/AdaptScreenUtils;->sMetricsFields:Ljava/util/List;
  .line 122
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
  .line 123
    invoke-virtual { v0 }, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;
    move-result-object v1
  :L0
    if-eqz v1, :L4
  .line 124
    array-length v2, v1
    if-lez v2, :L4
  .line 125
    array-length v2, v1
    const/4 v3, 0
  :L1
    if-ge v3, v2, :L3
    aget-object v4, v1, v3
  .line 126
    invoke-virtual { v4 }, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;
    move-result-object v5
    const-class v6, Landroid/util/DisplayMetrics;
    invoke-virtual { v5, v6 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v5
    if-eqz v5, :L2
    const/4 v5, 1
  .line 127
    invoke-virtual { v4, v5 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 128
    invoke-static { p0, v4 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->getMetricsFromField(Landroid/content/res/Resources;Ljava/lang/reflect/Field;)Landroid/util/DisplayMetrics;
    move-result-object v5
    if-eqz v5, :L2
  .line 130
    sget-object v6, Lcom/blankj/utilcode/util/AdaptScreenUtils;->sMetricsFields:Ljava/util/List;
    invoke-interface { v6, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 131
    iput p1, v5, Landroid/util/DisplayMetrics;->xdpi:F
  :L2
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
  .line 135
    invoke-virtual { v0 }, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;
    move-result-object v0
    if-eqz v0, :L4
  .line 137
    invoke-virtual { v0 }, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;
    move-result-object v1
    goto :L0
  :L4
    return-void
  :L5
  .line 143
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->applyMetricsFields(Landroid/content/res/Resources;F)V
    return-void
.end method

.method public static closeAdapt(Landroid/content/res/Resources;)Landroid/content/res/Resources;
  .registers 3
  .line 73
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    const/high16 v1, 17040
    mul-float/2addr v0, v1
  .line 74
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->applyDisplayMetrics(Landroid/content/res/Resources;F)V
    return-object p0
.end method

.method private static getMetricsFromField(Landroid/content/res/Resources;Ljava/lang/reflect/Field;)Landroid/util/DisplayMetrics;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 160
    invoke-virtual { p1, p0 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/util/DisplayMetrics;
  :L1
    return-object p0
  :L2
    const/4 p0, 0
    return-object p0
.end method

.method private static getNavBarHeight(Landroid/content/res/Resources;)I
  .registers 4
  .line 59
    const-string v0, "dimen"
    const-string v1, "android"
    const-string v2, "navigation_bar_height"
    invoke-virtual { p0, v2, v0, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-eqz v0, :L0
  .line 61
    invoke-virtual { p0, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p0
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method static getPreLoadRunnable()Ljava/lang/Runnable;
  .registers 1
  .line 107
    new-instance v0, Lcom/blankj/utilcode/util/AdaptScreenUtils$1;
    invoke-direct { v0 }, Lcom/blankj/utilcode/util/AdaptScreenUtils$1;-><init>()V
    return-object v0
.end method

.method private static preLoad()V
  .registers 2
  .line 116
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v1, v1, Landroid/util/DisplayMetrics;->xdpi:F
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/AdaptScreenUtils;->applyDisplayMetrics(Landroid/content/res/Resources;F)V
    return-void
.end method

.method public static pt2Px(F)I
  .registers 5
  .line 85
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
  .line 86
    iget v0, v0, Landroid/util/DisplayMetrics;->xdpi:F
    mul-float/2addr p0, v0
    const/high16 v0, 17040
    div-float/2addr p0, v0
    float-to-double v0, p0
    const-wide/high16 v2, 16352
    add-double/2addr v0, v2
    double-to-int p0, v0
    return p0
.end method

.method public static px2Pt(F)I
  .registers 5
  .line 96
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    const/high16 v1, 17040
    mul-float/2addr p0, v1
  .line 97
    iget v0, v0, Landroid/util/DisplayMetrics;->xdpi:F
    div-float/2addr p0, v0
    float-to-double v0, p0
    const-wide/high16 v2, 16352
    add-double/2addr v0, v2
    double-to-int p0, v0
    return p0
.end method
