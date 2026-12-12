.class public Lcom/angcyo/tablayout/DslTabDivider;
.super Lcom/angcyo/tablayout/DslGradientDrawable;
.source "DslTabDivider.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0017\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0016\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020\"H\u0016J\u0018\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020\u00082\u0006\u0010&\u001a\u00020\u0008H\u0016J\u0018\u0010'\u001a\u00020$2\u0006\u0010%\u001a\u00020\u00082\u0006\u0010&\u001a\u00020\u0008H\u0016J\u001a\u0010(\u001a\u00020 2\u0006\u0010)\u001a\u00020*2\u0008\u0010+\u001a\u0004\u0018\u00010,H\u0016R\u0013\u0010\u0003\u001a\u0004\u0018\u00010\u00048F\u00a2\u0006\u0006\u001a\u0004\u0008\u0005\u0010\u0006R\u001a\u0010\u0007\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\t\u0010\n\"\u0004\u0008\u000b\u0010\u000cR\u001a\u0010\r\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\n\"\u0004\u0008\u000f\u0010\u000cR\u001a\u0010\u0010\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\n\"\u0004\u0008\u0012\u0010\u000cR\u001a\u0010\u0013\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\n\"\u0004\u0008\u0015\u0010\u000cR\u001a\u0010\u0016\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\n\"\u0004\u0008\u0018\u0010\u000cR\u001a\u0010\u0019\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\n\"\u0004\u0008\u001b\u0010\u000cR\u001a\u0010\u001c\u001a\u00020\u0008X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001d\u0010\n\"\u0004\u0008\u001e\u0010\u000c\u00a8\u0006-"
  }
  d2 = {
    "Lcom/angcyo/tablayout/DslTabDivider;",
    "Lcom/angcyo/tablayout/DslGradientDrawable;",
    "()V",
    "_tabLayout",
    "Lcom/angcyo/tablayout/DslTabLayout;",
    "get_tabLayout",
    "()Lcom/angcyo/tablayout/DslTabLayout;",
    "dividerHeight",
    "",
    "getDividerHeight",
    "()I",
    "setDividerHeight",
    "(I)V",
    "dividerMarginBottom",
    "getDividerMarginBottom",
    "setDividerMarginBottom",
    "dividerMarginLeft",
    "getDividerMarginLeft",
    "setDividerMarginLeft",
    "dividerMarginRight",
    "getDividerMarginRight",
    "setDividerMarginRight",
    "dividerMarginTop",
    "getDividerMarginTop",
    "setDividerMarginTop",
    "dividerShowMode",
    "getDividerShowMode",
    "setDividerShowMode",
    "dividerWidth",
    "getDividerWidth",
    "setDividerWidth",
    "draw",
    "",
    "canvas",
    "Landroid/graphics/Canvas;",
    "haveAfterDivider",
    "",
    "childIndex",
    "childCount",
    "haveBeforeDivider",
    "initAttribute",
    "context",
    "Landroid/content/Context;",
    "attributeSet",
    "Landroid/util/AttributeSet;",
    "TabLayout_release"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field private dividerHeight:I

.field private dividerMarginBottom:I

.field private dividerMarginLeft:I

.field private dividerMarginRight:I

.field private dividerMarginTop:I

.field private dividerShowMode:I

.field private dividerWidth:I

.method public constructor <init>()V
  .registers 3
  .line 15
    invoke-direct { p0 }, Lcom/angcyo/tablayout/DslGradientDrawable;-><init>()V
  .line 17
    invoke-static { }, Lcom/angcyo/tablayout/LibExKt;->getDpi()I
    move-result v0
    const/4 v1, 2
    mul-int/2addr v0, v1
    iput v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerWidth:I
  .line 18
    invoke-static { }, Lcom/angcyo/tablayout/LibExKt;->getDpi()I
    move-result v0
    mul-int/2addr v0, v1
    iput v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerHeight:I
  .line 29
    iput v1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 4
    const-string v0, "canvas"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 108
    invoke-super { p0, p1 }, Lcom/angcyo/tablayout/DslGradientDrawable;->draw(Landroid/graphics/Canvas;)V
  .line 110
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->getOriginDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 111
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V
  .line 112
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L0
    return-void
.end method

.method public final getDividerHeight()I
  .registers 2
  .line 18
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerHeight:I
    return v0
.end method

.method public final getDividerMarginBottom()I
  .registers 2
  .line 22
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginBottom:I
    return v0
.end method

.method public final getDividerMarginLeft()I
  .registers 2
  .line 19
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginLeft:I
    return v0
.end method

.method public final getDividerMarginRight()I
  .registers 2
  .line 20
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginRight:I
    return v0
.end method

.method public final getDividerMarginTop()I
  .registers 2
  .line 21
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginTop:I
    return v0
.end method

.method public final getDividerShowMode()I
  .registers 2
  .line 29
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
    return v0
.end method

.method public final getDividerWidth()I
  .registers 2
  .line 17
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerWidth:I
    return v0
.end method

.method public final get_tabLayout()Lcom/angcyo/tablayout/DslTabLayout;
  .registers 3
  .line 117
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->getCallback()Landroid/graphics/drawable/Drawable$Callback;
    move-result-object v0
    instance-of v0, v0, Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->getCallback()Landroid/graphics/drawable/Drawable$Callback;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type com.angcyo.tablayout.DslTabLayout"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Lcom/angcyo/tablayout/DslTabLayout;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return-object v0
.end method

.method public haveAfterDivider(II)Z
  .registers 7
  .line 141
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->get_tabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, 1
    if-eqz v0, :L1
  .line 142
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->isHorizontal()Z
    move-result v3
    if-eqz v3, :L1
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->isLayoutRtl()Z
    move-result v0
    if-eqz v0, :L1
    add-int/lit8 v0, p2, -1
    if-ne p1, v0, :L1
  .line 144
    iget p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
    and-int/2addr p1, v2
    if-eqz p1, :L0
    move v1, v2
  :L0
    return v1
  :L1
    sub-int/2addr p2, v2
    if-ne p1, p2, :L2
  .line 149
    iget p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
    and-int/lit8 p1, p1, 4
    if-eqz p1, :L2
    move v1, v2
  :L2
    return v1
.end method

.method public haveBeforeDivider(II)Z
  .registers 6
  .line 123
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->get_tabLayout()Lcom/angcyo/tablayout/DslTabLayout;
    move-result-object p2
    const/4 v0, 0
    const/4 v1, 1
    if-eqz p2, :L3
  .line 124
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayout;->isHorizontal()Z
    move-result v2
    if-eqz v2, :L3
    invoke-virtual { p2 }, Lcom/angcyo/tablayout/DslTabLayout;->isLayoutRtl()Z
    move-result p2
    if-eqz p2, :L3
    if-nez p1, :L1
  .line 126
    iget p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
    and-int/lit8 p1, p1, 4
    if-eqz p1, :L0
    move v0, v1
  :L0
    return v0
  :L1
  .line 128
    iget p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
    and-int/lit8 p1, p1, 2
    if-eqz p1, :L2
    move v0, v1
  :L2
    return v0
  :L3
    if-nez p1, :L5
  .line 132
    iget p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
    and-int/2addr p1, v1
    if-eqz p1, :L4
    move v0, v1
  :L4
    return v0
  :L5
  .line 134
    iget p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
    and-int/lit8 p1, p1, 2
    if-eqz p1, :L6
    move v0, v1
  :L6
    return v0
.end method

.method public initAttribute(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 32
    invoke-super { p0, p1, p2 }, Lcom/angcyo/tablayout/DslGradientDrawable;->initAttribute(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 33
    sget-object v0, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
    const-string p2, "obtainStyledAttributes(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 36
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_width:I
  .line 37
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerWidth:I
  .line 35
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
    iput p2, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerWidth:I
  .line 40
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_height:I
  .line 41
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerHeight:I
  .line 39
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
    iput p2, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerHeight:I
  .line 44
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_margin_left:I
  .line 45
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginLeft:I
  .line 43
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
    iput p2, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginLeft:I
  .line 48
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_margin_right:I
  .line 49
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginRight:I
  .line 47
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
    iput p2, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginRight:I
  .line 52
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_margin_top:I
  .line 53
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginTop:I
  .line 51
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
    iput p2, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginTop:I
  .line 56
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_margin_bottom:I
  .line 57
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginBottom:I
  .line 55
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
    iput p2, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginBottom:I
  .line 60
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_solid_color:I
    invoke-virtual { p1, p2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p2
    if-eqz p2, :L0
  .line 62
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_solid_color:I
  .line 63
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->getGradientSolidColor()I
    move-result v0
  .line 61
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/angcyo/tablayout/DslTabDivider;->setGradientSolidColor(I)V
    goto :L2
  :L0
  .line 65
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_border_stroke_color:I
    invoke-virtual { p1, p2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p2
    if-eqz p2, :L1
  .line 67
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_border_stroke_color:I
  .line 68
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->getGradientSolidColor()I
    move-result v0
  .line 66
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/angcyo/tablayout/DslTabDivider;->setGradientSolidColor(I)V
    goto :L2
  :L1
  .line 72
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_deselect_color:I
  .line 73
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->getGradientSolidColor()I
    move-result v0
  .line 71
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/angcyo/tablayout/DslTabDivider;->setGradientSolidColor(I)V
  :L2
  .line 78
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_stroke_color:I
  .line 79
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->getGradientStrokeColor()I
    move-result v0
  .line 77
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/angcyo/tablayout/DslTabDivider;->setGradientStrokeColor(I)V
  .line 82
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_stroke_width:I
    const/4 v0, 0
  .line 81
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
    invoke-virtual { p0, p2 }, Lcom/angcyo/tablayout/DslTabDivider;->setGradientStrokeWidth(I)V
  .line 87
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_radius_size:I
  .line 88
    invoke-static { }, Lcom/angcyo/tablayout/LibExKt;->getDpi()I
    move-result v0
    mul-int/lit8 v0, v0, 2
  .line 86
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
    int-to-float p2, p2
  .line 91
    invoke-virtual { p0, p2 }, Lcom/angcyo/tablayout/DslTabDivider;->cornerRadius(F)V
  .line 93
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_drawable:I
    invoke-virtual { p1, p2 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p2
    invoke-virtual { p0, p2 }, Lcom/angcyo/tablayout/DslTabDivider;->setOriginDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 96
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_divider_show_mode:I
    iget v0, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
  .line 95
    iput p2, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
  .line 98
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 100
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->getOriginDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-nez p1, :L3
  .line 103
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabDivider;->updateOriginDrawable()Landroid/graphics/drawable/GradientDrawable;
  :L3
    return-void
.end method

.method public final setDividerHeight(I)V
  .registers 2
  .line 18
    iput p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerHeight:I
    return-void
.end method

.method public final setDividerMarginBottom(I)V
  .registers 2
  .line 22
    iput p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginBottom:I
    return-void
.end method

.method public final setDividerMarginLeft(I)V
  .registers 2
  .line 19
    iput p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginLeft:I
    return-void
.end method

.method public final setDividerMarginRight(I)V
  .registers 2
  .line 20
    iput p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginRight:I
    return-void
.end method

.method public final setDividerMarginTop(I)V
  .registers 2
  .line 21
    iput p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerMarginTop:I
    return-void
.end method

.method public final setDividerShowMode(I)V
  .registers 2
  .line 29
    iput p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerShowMode:I
    return-void
.end method

.method public final setDividerWidth(I)V
  .registers 2
  .line 17
    iput p1, p0, Lcom/angcyo/tablayout/DslTabDivider;->dividerWidth:I
    return-void
.end method
