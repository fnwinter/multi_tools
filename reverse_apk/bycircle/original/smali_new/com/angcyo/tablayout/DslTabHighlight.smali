.class public Lcom/angcyo/tablayout/DslTabHighlight;
.super Lcom/angcyo/tablayout/DslGradientDrawable;
.source "DslTabHighlight.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0010\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0016\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001fH\u0016J\u001a\u0010 \u001a\u00020\u001d2\u0006\u0010!\u001a\u00020\"2\u0008\u0010#\u001a\u0004\u0018\u00010$H\u0016J\n\u0010%\u001a\u0004\u0018\u00010&H\u0016R\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001a\u0010\u000b\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u000e\"\u0004\u0008\u0013\u0010\u0010R\u001a\u0010\u0014\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u000e\"\u0004\u0008\u0016\u0010\u0010R\u001a\u0010\u0017\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u000e\"\u0004\u0008\u0019\u0010\u0010R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001b\u00a8\u0006'"
  }
  d2 = {
    "Lcom/angcyo/tablayout/DslTabHighlight;",
    "Lcom/angcyo/tablayout/DslGradientDrawable;",
    "tabLayout",
    "Lcom/angcyo/tablayout/DslTabLayout;",
    "(Lcom/angcyo/tablayout/DslTabLayout;)V",
    "highlightDrawable",
    "Landroid/graphics/drawable/Drawable;",
    "getHighlightDrawable",
    "()Landroid/graphics/drawable/Drawable;",
    "setHighlightDrawable",
    "(Landroid/graphics/drawable/Drawable;)V",
    "highlightHeight",
    "",
    "getHighlightHeight",
    "()I",
    "setHighlightHeight",
    "(I)V",
    "highlightHeightOffset",
    "getHighlightHeightOffset",
    "setHighlightHeightOffset",
    "highlightWidth",
    "getHighlightWidth",
    "setHighlightWidth",
    "highlightWidthOffset",
    "getHighlightWidthOffset",
    "setHighlightWidthOffset",
    "getTabLayout",
    "()Lcom/angcyo/tablayout/DslTabLayout;",
    "draw",
    "",
    "canvas",
    "Landroid/graphics/Canvas;",
    "initAttribute",
    "context",
    "Landroid/content/Context;",
    "attributeSet",
    "Landroid/util/AttributeSet;",
    "updateOriginDrawable",
    "Landroid/graphics/drawable/GradientDrawable;",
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

.field private highlightDrawable:Landroid/graphics/drawable/Drawable;

.field private highlightHeight:I

.field private highlightHeightOffset:I

.field private highlightWidth:I

.field private highlightWidthOffset:I

.field private final tabLayout:Lcom/angcyo/tablayout/DslTabLayout;

.method public constructor <init>(Lcom/angcyo/tablayout/DslTabLayout;)V
  .registers 3
    const-string v0, "tabLayout"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 17
    invoke-direct { p0 }, Lcom/angcyo/tablayout/DslGradientDrawable;-><init>()V
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 p1, -1
  .line 23
    iput p1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidth:I
  .line 26
    iput p1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeight:I
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 10
    const-string v0, "canvas"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 74
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0 }, Lcom/angcyo/tablayout/DslTabLayout;->getCurrentItemView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L10
  .line 76
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 78
    instance-of v2, v1, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;
    if-eqz v2, :L0
  .line 79
    check-cast v1, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout$LayoutParams;->getHighlightDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-nez v1, :L1
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightDrawable:Landroid/graphics/drawable/Drawable;
    goto :L1
  :L0
  .line 81
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightDrawable:Landroid/graphics/drawable/Drawable;
  :L1
    if-eqz v1, :L10
  .line 84
    iget v2, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidth:I
    const/4 v3, -1
    const/4 v4, -2
    if-eq v2, v4, :L3
    if-eq v2, v3, :L2
    goto :L4
  :L2
  .line 85
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    goto :L4
  :L3
  .line 86
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v2
  :L4
  .line 88
    iget v5, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidthOffset:I
    add-int/2addr v2, v5
  .line 90
    iget v5, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeight:I
    if-eq v5, v4, :L6
    if-eq v5, v3, :L5
    goto :L7
  :L5
  .line 91
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v5
    goto :L7
  :L6
  .line 92
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v5
  :L7
  .line 94
    iget v3, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeightOffset:I
    add-int/2addr v5, v3
  .line 96
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v3
    invoke-virtual { v0 }, Landroid/view/View;->getRight()I
    move-result v4
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v6
    sub-int/2addr v4, v6
    div-int/lit8 v4, v4, 2
    add-int/2addr v3, v4
  .line 97
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v4
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v6
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v7
    sub-int/2addr v6, v7
    div-int/lit8 v6, v6, 2
    add-int/2addr v4, v6
  .line 100
    div-int/lit8 v2, v2, 2
    sub-int v6, v3, v2
  .line 101
    div-int/lit8 v5, v5, 2
    sub-int v7, v4, v5
    add-int/2addr v3, v2
    add-int/2addr v4, v5
  .line 99
    invoke-virtual { v1, v6, v7, v3, v4 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 106
    invoke-virtual { v1, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 107
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 108
    iget-object v1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->isHorizontal()Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L8
  .line 109
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { p1, v1, v2 }, Landroid/graphics/Canvas;->translate(FF)V
    goto :L9
  :L8
  .line 111
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { p1, v2, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  :L9
  .line 113
    invoke-virtual { v0, p1 }, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
  .line 114
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
  :L10
    return-void
.end method

.method public final getHighlightDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 20
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public final getHighlightHeight()I
  .registers 2
  .line 26
    iget v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeight:I
    return v0
.end method

.method public final getHighlightHeightOffset()I
  .registers 2
  .line 32
    iget v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeightOffset:I
    return v0
.end method

.method public final getHighlightWidth()I
  .registers 2
  .line 23
    iget v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidth:I
    return v0
.end method

.method public final getHighlightWidthOffset()I
  .registers 2
  .line 29
    iget v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidthOffset:I
    return v0
.end method

.method public final getTabLayout()Lcom/angcyo/tablayout/DslTabLayout;
  .registers 2
  .line 17
    iget-object v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    return-object v0
.end method

.method public initAttribute(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 38
    sget-object v0, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
    const-string p2, "obtainStyledAttributes(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 39
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_highlight_drawable:I
    invoke-virtual { p1, p2 }, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p2
    iput-object p2, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightDrawable:Landroid/graphics/drawable/Drawable;
  .line 42
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_highlight_width:I
  .line 43
    iget v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidth:I
  .line 41
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result p2
    iput p2, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidth:I
  .line 46
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_highlight_height:I
  .line 47
    iget v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeight:I
  .line 45
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getLayoutDimension(II)I
    move-result p2
    iput p2, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeight:I
  .line 51
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_highlight_width_offset:I
  .line 52
    iget v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidthOffset:I
  .line 50
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
    iput p2, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidthOffset:I
  .line 55
    sget p2, Lcom/angcyo/tablayout/R$styleable;->DslTabLayout_tab_highlight_height_offset:I
  .line 56
    iget v0, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeightOffset:I
  .line 54
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result p2
    iput p2, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeightOffset:I
  .line 59
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 61
    iget-object p1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightDrawable:Landroid/graphics/drawable/Drawable;
    if-nez p1, :L0
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabHighlight;->isValidConfig()Z
    move-result p1
    if-eqz p1, :L0
  .line 62
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabHighlight;->updateOriginDrawable()Landroid/graphics/drawable/GradientDrawable;
  :L0
    return-void
.end method

.method public final setHighlightDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 20
    iput-object p1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightDrawable:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public final setHighlightHeight(I)V
  .registers 2
  .line 26
    iput p1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeight:I
    return-void
.end method

.method public final setHighlightHeightOffset(I)V
  .registers 2
  .line 32
    iput p1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightHeightOffset:I
    return-void
.end method

.method public final setHighlightWidth(I)V
  .registers 2
  .line 23
    iput p1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidth:I
    return-void
.end method

.method public final setHighlightWidthOffset(I)V
  .registers 2
  .line 29
    iput p1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightWidthOffset:I
    return-void
.end method

.method public updateOriginDrawable()Landroid/graphics/drawable/GradientDrawable;
  .registers 3
  .line 67
    invoke-super { p0 }, Lcom/angcyo/tablayout/DslGradientDrawable;->updateOriginDrawable()Landroid/graphics/drawable/GradientDrawable;
    move-result-object v0
  .line 68
    invoke-virtual { p0 }, Lcom/angcyo/tablayout/DslTabHighlight;->getOriginDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    iput-object v1, p0, Lcom/angcyo/tablayout/DslTabHighlight;->highlightDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method
