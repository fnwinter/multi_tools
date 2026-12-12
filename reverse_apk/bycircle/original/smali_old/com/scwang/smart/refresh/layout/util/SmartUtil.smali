.class public Lcom/scwang/smart/refresh/layout/util/SmartUtil;
.super Ljava/lang/Object;
.implements Landroid/view/animation/Interpolator;
.source "SmartUtil.java"

.field public static INTERPOLATOR_DECELERATE:I = 1

.field public static INTERPOLATOR_VISCOUS_FLUID:I = 0

.field private final static VISCOUS_FLUID_NORMALIZE:F = 0.0F

.field private final static VISCOUS_FLUID_OFFSET:F = 0.0F

.field private final static VISCOUS_FLUID_SCALE:F = 8.0F

.field private static density:F

.field private type:I

.method static constructor <clinit>()V
  .registers 3
  .line 213
    invoke-static { }, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
    sput v0, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->density:F
    const/high16 v0, 16256
  .line 243
    invoke-static { v0 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->viscousFluid(F)F
    move-result v1
    div-float v1, v0, v1
    sput v1, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->VISCOUS_FLUID_NORMALIZE:F
  .line 245
    invoke-static { v0 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->viscousFluid(F)F
    move-result v2
    mul-float/2addr v1, v2
    sub-float/2addr v0, v1
    sput v0, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->VISCOUS_FLUID_OFFSET:F
    return-void
.end method

.method public constructor <init>(I)V
  .registers 2
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 39
    iput p1, p0, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->type:I
    return-void
.end method

.method public static canLoadMore(Landroid/view/View;Landroid/graphics/PointF;Z)Z
  .registers 11
    const/4 v0, 1
  .line 163
    invoke-virtual { p0, v0 }, Landroid/view/View;->canScrollVertically(I)Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L0
    invoke-virtual { p0 }, Landroid/view/View;->getVisibility()I
    move-result v1
    if-nez v1, :L0
    return v2
  :L0
  .line 167
    instance-of v1, p0, Landroid/view/ViewGroup;
    if-eqz v1, :L5
    if-eqz p1, :L5
    invoke-static { p0 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->isScrollableView(Landroid/view/View;)Z
    move-result v1
    if-nez v1, :L5
  .line 168
    move-object v1, p0
    check-cast v1, Landroid/view/ViewGroup;
  .line 169
    invoke-virtual { v1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v3
  .line 170
    new-instance v4, Landroid/graphics/PointF;
    invoke-direct { v4 }, Landroid/graphics/PointF;-><init>()V
  :L1
    if-lez v3, :L5
    add-int/lit8 v5, v3, -1
  .line 172
    invoke-virtual { v1, v5 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
  .line 173
    iget v6, p1, Landroid/graphics/PointF;->x:F
    iget v7, p1, Landroid/graphics/PointF;->y:F
    invoke-static { v1, v5, v6, v7, v4 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->isTransformedTouchPointInView(Landroid/view/View;Landroid/view/View;FFLandroid/graphics/PointF;)Z
    move-result v6
    if-eqz v6, :L4
  .line 174
    sget p0, Lcom/scwang/smart/refresh/layout/kernel/R$id;->srl_tag:I
    invoke-virtual { v5, p0 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p0
  .line 175
    const-string v0, "fixed"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    const-string v0, "fixed-top"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L2
    goto :L3
  :L2
  .line 178
    iget p0, v4, Landroid/graphics/PointF;->x:F
    iget v0, v4, Landroid/graphics/PointF;->y:F
    invoke-virtual { p1, p0, v0 }, Landroid/graphics/PointF;->offset(FF)V
  .line 179
    invoke-static { v5, p1, p2 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->canLoadMore(Landroid/view/View;Landroid/graphics/PointF;Z)Z
    move-result p0
  .line 180
    iget p2, v4, Landroid/graphics/PointF;->x:F
    neg-float p2, p2
    iget v0, v4, Landroid/graphics/PointF;->y:F
    neg-float v0, v0
    invoke-virtual { p1, p2, v0 }, Landroid/graphics/PointF;->offset(FF)V
    return p0
  :L3
    return v2
  :L4
    add-int/lit8 v3, v3, -1
    goto :L1
  :L5
    if-nez p2, :L7
    const/4 p1, -1
  .line 185
    invoke-virtual { p0, p1 }, Landroid/view/View;->canScrollVertically(I)Z
    move-result p0
    if-eqz p0, :L6
    goto :L7
  :L6
    move v0, v2
  :L7
    return v0
.end method

.method public static canRefresh(Landroid/view/View;Landroid/graphics/PointF;)Z
  .registers 8
    const/4 v0, -1
  .line 130
    invoke-virtual { p0, v0 }, Landroid/view/View;->canScrollVertically(I)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Landroid/view/View;->getVisibility()I
    move-result v0
    if-nez v0, :L0
    return v1
  :L0
  .line 134
    instance-of v0, p0, Landroid/view/ViewGroup;
    if-eqz v0, :L5
    if-eqz p1, :L5
  .line 135
    check-cast p0, Landroid/view/ViewGroup;
  .line 136
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
  .line 137
    new-instance v2, Landroid/graphics/PointF;
    invoke-direct { v2 }, Landroid/graphics/PointF;-><init>()V
  :L1
    if-lez v0, :L5
    add-int/lit8 v3, v0, -1
  .line 139
    invoke-virtual { p0, v3 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 140
    iget v4, p1, Landroid/graphics/PointF;->x:F
    iget v5, p1, Landroid/graphics/PointF;->y:F
    invoke-static { p0, v3, v4, v5, v2 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->isTransformedTouchPointInView(Landroid/view/View;Landroid/view/View;FFLandroid/graphics/PointF;)Z
    move-result v4
    if-eqz v4, :L4
  .line 141
    sget p0, Lcom/scwang/smart/refresh/layout/kernel/R$id;->srl_tag:I
    invoke-virtual { v3, p0 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p0
  .line 142
    const-string v0, "fixed"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    const-string v0, "fixed-bottom"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L2
    goto :L3
  :L2
  .line 145
    iget p0, v2, Landroid/graphics/PointF;->x:F
    iget v0, v2, Landroid/graphics/PointF;->y:F
    invoke-virtual { p1, p0, v0 }, Landroid/graphics/PointF;->offset(FF)V
  .line 146
    invoke-static { v3, p1 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->canRefresh(Landroid/view/View;Landroid/graphics/PointF;)Z
    move-result p0
  .line 147
    iget v0, v2, Landroid/graphics/PointF;->x:F
    neg-float v0, v0
    iget v1, v2, Landroid/graphics/PointF;->y:F
    neg-float v1, v1
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/PointF;->offset(FF)V
    return p0
  :L3
    return v1
  :L4
    add-int/lit8 v0, v0, -1
    goto :L1
  :L5
    const/4 p0, 1
    return p0
.end method

.method public static dp2px(F)I
  .registers 2
  .line 221
    sget v0, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->density:F
    mul-float/2addr p0, v0
    const/high16 v0, 16128
    add-float/2addr p0, v0
    float-to-int p0, p0
    return p0
.end method

.method public static fling(Landroid/view/View;I)V
  .registers 4
  .line 105
    instance-of v0, p0, Landroid/widget/ScrollView;
    if-eqz v0, :L0
  .line 106
    check-cast p0, Landroid/widget/ScrollView;
    invoke-virtual { p0, p1 }, Landroid/widget/ScrollView;->fling(I)V
    goto :L4
  :L0
  .line 107
    instance-of v0, p0, Landroid/widget/AbsListView;
    if-eqz v0, :L1
  .line 109
    check-cast p0, Landroid/widget/AbsListView;
    invoke-virtual { p0, p1 }, Landroid/widget/AbsListView;->fling(I)V
    goto :L4
  :L1
  .line 111
    instance-of v0, p0, Landroid/webkit/WebView;
    const/4 v1, 0
    if-eqz v0, :L2
  .line 112
    check-cast p0, Landroid/webkit/WebView;
    invoke-virtual { p0, v1, p1 }, Landroid/webkit/WebView;->flingScroll(II)V
    goto :L4
  :L2
  .line 113
    instance-of v0, p0, Landroidx/core/widget/NestedScrollView;
    if-eqz v0, :L3
  .line 114
    check-cast p0, Landroidx/core/widget/NestedScrollView;
    invoke-virtual { p0, p1 }, Landroidx/core/widget/NestedScrollView;->fling(I)V
    goto :L4
  :L3
  .line 115
    instance-of v0, p0, Landroidx/recyclerview/widget/RecyclerView;
    if-eqz v0, :L4
  .line 116
    check-cast p0, Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { p0, v1, p1 }, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z
  :L4
    return-void
.end method

.method public static isContentView(Landroid/view/View;)Z
  .registers 3
  .line 96
    instance-of v0, p0, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 99
    invoke-static { p0 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->isScrollableView(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L1
    instance-of v0, p0, Landroidx/viewpager/widget/ViewPager;
    if-nez v0, :L1
    instance-of p0, p0, Landroidx/core/view/NestedScrollingParent;
    if-eqz p0, :L2
  :L1
    const/4 v1, 1
  :L2
    return v1
.end method

.method public static isScrollableView(Landroid/view/View;)Z
  .registers 3
  .line 85
    instance-of v0, p0, Lcom/scwang/smart/refresh/layout/api/RefreshComponent;
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 88
    instance-of v0, p0, Landroid/widget/AbsListView;
    if-nez v0, :L1
    instance-of v0, p0, Landroid/widget/ScrollView;
    if-nez v0, :L1
    instance-of v0, p0, Landroidx/core/view/ScrollingView;
    if-nez v0, :L1
    instance-of v0, p0, Landroid/webkit/WebView;
    if-nez v0, :L1
    instance-of p0, p0, Landroidx/core/view/NestedScrollingChild;
    if-eqz p0, :L2
  :L1
    const/4 v1, 1
  :L2
    return v1
.end method

.method public static isTransformedTouchPointInView(Landroid/view/View;Landroid/view/View;FFLandroid/graphics/PointF;)Z
  .registers 11
  .line 192
    invoke-virtual { p1 }, Landroid/view/View;->getVisibility()I
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
    const/4 v0, 2
  .line 195
    new-array v0, v0, [F
  .line 196
    aput p2, v0, v1
    const/4 v2, 1
  .line 197
    aput p3, v0, v2
  .line 199
    invoke-virtual { p0 }, Landroid/view/View;->getScrollX()I
    move-result v3
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v4
    sub-int/2addr v3, v4
    int-to-float v3, v3
    add-float/2addr v3, p2
    aput v3, v0, v1
  .line 200
    aget v3, v0, v2
    invoke-virtual { p0 }, Landroid/view/View;->getScrollY()I
    move-result p0
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result v4
    sub-int/2addr p0, v4
    int-to-float p0, p0
    add-float/2addr v3, p0
    aput v3, v0, v2
  .line 202
    aget p0, v0, v1
    const/4 v4, 0
    cmpl-float v5, p0, v4
    if-ltz v5, :L1
    cmpl-float v3, v3, v4
    if-ltz v3, :L1
  .line 203
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v3
    int-to-float v3, v3
    cmpg-float p0, p0, v3
    if-gez p0, :L1
    aget p0, v0, v2
  .line 204
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result p1
    int-to-float p1, p1
    cmpg-float p0, p0, p1
    if-gez p0, :L1
    move p0, v2
    goto :L2
  :L1
    move p0, v1
  :L2
    if-eqz p0, :L3
    if-eqz p4, :L3
  .line 206
    aget p1, v0, v1
    sub-float/2addr p1, p2
    aget p2, v0, v2
    sub-float/2addr p2, p3
    invoke-virtual { p4, p1, p2 }, Landroid/graphics/PointF;->set(FF)V
  :L3
    return p0
.end method

.method public static measureViewHeight(Landroid/view/View;)I
  .registers 5
  .line 44
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    if-nez v0, :L0
  .line 46
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;
    const/4 v1, -1
    const/4 v2, -2
    invoke-direct { v0, v1, v2 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
  :L0
  .line 49
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
    const/4 v2, 0
    invoke-static { v2, v2, v1 }, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I
    move-result v1
  .line 50
    iget v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    if-lez v3, :L1
  .line 51
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/high16 v2, 16384
    invoke-static { v0, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    goto :L2
  :L1
  .line 53
    invoke-static { v2, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  :L2
  .line 55
    invoke-virtual { p0, v1, v0 }, Landroid/view/View;->measure(II)V
  .line 56
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p0
    return p0
.end method

.method public static px2dp(I)F
  .registers 2
    int-to-float p0, p0
  .line 230
    sget v0, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->density:F
    div-float/2addr p0, v0
    return p0
.end method

.method public static scrollListBy(Landroid/widget/AbsListView;I)V
  .registers 2
  .line 62
    invoke-virtual { p0, p1 }, Landroid/widget/AbsListView;->scrollListBy(I)V
    return-void
.end method

.method private static viscousFluid(F)F
  .registers 4
    const/high16 v0, 16640
    mul-float/2addr p0, v0
    const/high16 v0, 16256
    cmpg-float v1, p0, v0
    if-gez v1, :L0
    neg-float v1, p0
    float-to-double v1, v1
  .line 251
    invoke-static { v1, v2 }, Ljava/lang/Math;->exp(D)D
    move-result-wide v1
    double-to-float v1, v1
    sub-float/2addr v0, v1
    sub-float/2addr p0, v0
    goto :L1
  :L0
    sub-float p0, v0, p0
    float-to-double v1, p0
  .line 254
    invoke-static { v1, v2 }, Ljava/lang/Math;->exp(D)D
    move-result-wide v1
    double-to-float p0, v1
    sub-float/2addr v0, p0
    const p0, 1059181223
    mul-float/2addr v0, p0
    const p0, 1052531378
    add-float/2addr p0, v0
  :L1
    return p0
.end method

.method public getInterpolation(F)F
  .registers 4
  .line 262
    iget v0, p0, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->type:I
    sget v1, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->INTERPOLATOR_DECELERATE:I
    if-ne v0, v1, :L0
    const/high16 v0, 16256
    sub-float p1, v0, p1
    mul-float/2addr p1, p1
    sub-float/2addr v0, p1
    return v0
  :L0
  .line 265
    sget v0, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->VISCOUS_FLUID_NORMALIZE:F
    invoke-static { p1 }, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->viscousFluid(F)F
    move-result p1
    mul-float/2addr v0, p1
    const/4 p1, 0
    cmpl-float p1, v0, p1
    if-lez p1, :L1
  .line 267
    sget p1, Lcom/scwang/smart/refresh/layout/util/SmartUtil;->VISCOUS_FLUID_OFFSET:F
    add-float/2addr v0, p1
  :L1
    return v0
.end method
