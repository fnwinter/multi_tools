.class public Lcom/ashokvarma/bottomnavigation/utils/Utils;
.super Ljava/lang/Object;
.source "Utils.java"

.field public final static NO_COLOR:I

.method private constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static dp2px(Landroid/content/Context;F)I
  .registers 3
  .line 59
    invoke-virtual { p0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p0
    const/4 v0, 1
    invoke-static { v0, p1, p0 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p0
  .line 60
    invoke-static { p0 }, Ljava/lang/Math;->round(F)I
    move-result p0
    return p0
.end method

.method public static fetchContextColor(Landroid/content/Context;I)I
  .registers 3
  .line 43
    new-instance v0, Landroid/util/TypedValue;
    invoke-direct { v0 }, Landroid/util/TypedValue;-><init>()V
  .line 45
    iget v0, v0, Landroid/util/TypedValue;->data:I
    filled-new-array { p1 }, [I
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;
    move-result-object p0
    const/4 p1, 0
  .line 46
    invoke-virtual { p0, p1, p1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p1
  .line 48
    invoke-virtual { p0 }, Landroid/content/res/TypedArray;->recycle()V
    return p1
.end method

.method public static getScreenWidth(Landroid/content/Context;)I
  .registers 2
  .line 29
    const-string/jumbo v0, "window"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/WindowManager;
  .line 30
    new-instance v0, Landroid/graphics/Point;
    invoke-direct { v0 }, Landroid/graphics/Point;-><init>()V
  .line 31
    invoke-interface { p0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object p0
    invoke-virtual { p0, v0 }, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V
  .line 32
    iget p0, v0, Landroid/graphics/Point;->x:I
    return p0
.end method
