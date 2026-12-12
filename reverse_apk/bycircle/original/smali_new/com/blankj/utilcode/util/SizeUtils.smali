.class public final Lcom/blankj/utilcode/util/SizeUtils;
.super Ljava/lang/Object;
.source "SizeUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/SizeUtils$OnGetSizeListener;
  }
.end annotation

.method private constructor <init>()V
  .registers 3
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 20
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static applyDimension(FI)F
  .registers 4
  .line 78
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    if-eqz p1, :L6
    const/4 v1, 1
    if-eq p1, v1, :L5
    const/4 v1, 2
    if-eq p1, v1, :L4
    const/4 v1, 3
    if-eq p1, v1, :L3
    const/4 v1, 4
    if-eq p1, v1, :L2
    const/4 v1, 5
    if-eq p1, v1, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 91
    iget p1, v0, Landroid/util/DisplayMetrics;->xdpi:F
    mul-float/2addr p0, p1
    const p1, 1025589893
  :L1
    mul-float/2addr p0, p1
    return p0
  :L2
  .line 89
    iget p1, v0, Landroid/util/DisplayMetrics;->xdpi:F
    goto :L1
  :L3
  .line 87
    iget p1, v0, Landroid/util/DisplayMetrics;->xdpi:F
    mul-float/2addr p0, p1
    const p1, 1013157433
    goto :L1
  :L4
  .line 85
    iget p1, v0, Landroid/util/DisplayMetrics;->scaledDensity:F
    goto :L1
  :L5
  .line 83
    iget p1, v0, Landroid/util/DisplayMetrics;->density:F
    goto :L1
  :L6
    return p0
.end method

.method public static dp2px(F)I
  .registers 2
  .line 30
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    mul-float/2addr p0, v0
    const/high16 v0, 16128
    add-float/2addr p0, v0
    float-to-int p0, p0
    return p0
.end method

.method public static forceGetViewSize(Landroid/view/View;Lcom/blankj/utilcode/util/SizeUtils$OnGetSizeListener;)V
  .registers 3
  .line 112
    new-instance v0, Lcom/blankj/utilcode/util/SizeUtils$1;
    invoke-direct { v0, p1, p0 }, Lcom/blankj/utilcode/util/SizeUtils$1;-><init>(Lcom/blankj/utilcode/util/SizeUtils$OnGetSizeListener;Landroid/view/View;)V
    invoke-virtual { p0, v0 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public static getMeasuredHeight(Landroid/view/View;)I
  .registers 2
  .line 139
    invoke-static { p0 }, Lcom/blankj/utilcode/util/SizeUtils;->measureView(Landroid/view/View;)[I
    move-result-object p0
    const/4 v0, 1
    aget p0, p0, v0
    return p0
.end method

.method public static getMeasuredWidth(Landroid/view/View;)I
  .registers 2
  .line 129
    invoke-static { p0 }, Lcom/blankj/utilcode/util/SizeUtils;->measureView(Landroid/view/View;)[I
    move-result-object p0
    const/4 v0, 0
    aget p0, p0, v0
    return p0
.end method

.method public static measureView(Landroid/view/View;)[I
  .registers 4
  .line 149
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-nez v0, :L0
  .line 151
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;
    const/4 v1, -1
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
  :L0
  .line 156
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
    const/4 v2, 0
    invoke-static { v2, v2, v1 }, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I
    move-result v1
  .line 157
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-lez v0, :L1
    const/high16 v2, 16384
  .line 160
    invoke-static { v0, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    goto :L2
  :L1
  .line 162
    invoke-static { v2, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  :L2
  .line 164
    invoke-virtual { p0, v1, v0 }, Landroid/view/View;->measure(II)V
  .line 165
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p0
    filled-new-array { v0, p0 }, [I
    move-result-object p0
    return-object p0
.end method

.method public static px2dp(F)I
  .registers 2
  .line 41
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    div-float/2addr p0, v0
    const/high16 v0, 16128
    add-float/2addr p0, v0
    float-to-int p0, p0
    return p0
.end method

.method public static px2sp(F)I
  .registers 2
  .line 63
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F
    div-float/2addr p0, v0
    const/high16 v0, 16128
    add-float/2addr p0, v0
    float-to-int p0, p0
    return p0
.end method

.method public static sp2px(F)I
  .registers 2
  .line 52
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F
    mul-float/2addr p0, v0
    const/high16 v0, 16128
    add-float/2addr p0, v0
    float-to-int p0, p0
    return p0
.end method
