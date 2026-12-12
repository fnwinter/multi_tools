.class public Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;
.super Lcom/google/android/material/navigation/NavigationBarMenuView;
.source "BottomNavigationMenuView.java"

.field private final activeItemMaxWidth:I

.field private final activeItemMinWidth:I

.field private final inactiveItemMaxWidth:I

.field private final inactiveItemMinWidth:I

.field private itemHorizontalTranslationEnabled:Z

.field private final tempChildWidths:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
  .line 51
    invoke-direct { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarMenuView;-><init>(Landroid/content/Context;)V
  .line 48
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->tempChildWidths:Ljava/util/List;
  .line 53
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v0, -2
    invoke-direct { p1, v0, v0 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    const/16 v0, 17
  .line 56
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
  .line 57
    invoke-virtual { p0, p1 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 59
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getResources()Landroid/content/res/Resources;
    move-result-object p1
  .line 60
    sget v0, Lcom/google/android/material/R$dimen;->design_bottom_navigation_item_max_width:I
  .line 61
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->inactiveItemMaxWidth:I
  .line 62
    sget v0, Lcom/google/android/material/R$dimen;->design_bottom_navigation_item_min_width:I
  .line 63
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->inactiveItemMinWidth:I
  .line 64
    sget v0, Lcom/google/android/material/R$dimen;->design_bottom_navigation_active_item_max_width:I
  .line 65
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->activeItemMaxWidth:I
  .line 66
    sget v0, Lcom/google/android/material/R$dimen;->design_bottom_navigation_active_item_min_width:I
  .line 67
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->activeItemMinWidth:I
    return-void
.end method

.method protected createNavigationBarItemView(Landroid/content/Context;)Lcom/google/android/material/navigation/NavigationBarItemView;
  .registers 3
  .line 223
    new-instance v0, Lcom/google/android/material/bottomnavigation/BottomNavigationItemView;
    invoke-direct { v0, p1 }, Lcom/google/android/material/bottomnavigation/BottomNavigationItemView;-><init>(Landroid/content/Context;)V
    return-object v0
.end method

.method public isItemHorizontalTranslationEnabled()Z
  .registers 2
  .line 217
    iget-boolean v0, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->itemHorizontalTranslationEnabled:Z
    return v0
.end method

.method protected onLayout(ZIIII)V
  .registers 10
  .line 179
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getChildCount()I
    move-result p1
    sub-int/2addr p4, p2
    sub-int/2addr p5, p3
    const/4 p2, 0
    move p3, p2
    move v0, p3
  :L0
    if-ge p3, p1, :L5
  .line 184
    invoke-virtual { p0, p3 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 185
    invoke-virtual { v1 }, Landroid/view/View;->getVisibility()I
    move-result v2
    const/16 v3, 8
    if-ne v2, v3, :L1
    goto :L4
  :L1
  .line 188
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getLayoutDirection()I
    move-result v2
    const/4 v3, 1
    if-ne v2, v3, :L2
    sub-int v2, p4, v0
  .line 189
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    sub-int v3, v2, v3
    invoke-virtual { v1, v3, p2, v2, p5 }, Landroid/view/View;->layout(IIII)V
    goto :L3
  :L2
  .line 191
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    add-int/2addr v2, v0
    invoke-virtual { v1, v0, p2, v2, p5 }, Landroid/view/View;->layout(IIII)V
  :L3
  .line 193
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    add-int/2addr v0, v1
  :L4
    add-int/lit8 p3, p3, 1
    goto :L0
  :L5
    return-void
.end method

.method protected onMeasure(II)V
  .registers 13
  .line 73
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p1
  .line 75
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getCurrentVisibleContentItemCount()I
    move-result v0
  .line 77
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getChildCount()I
    move-result v1
  .line 78
    iget-object v2, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->tempChildWidths:Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->clear()V
  .line 83
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p2
    const/high16 v2, -32768
  .line 84
    invoke-static { p2, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
  .line 86
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getItemIconGravity()I
    move-result v3
    const/high16 v4, 16384
    const/16 v5, 8
    const/4 v6, 1
    const/4 v7, 0
    if-nez v3, :L21
  .line 87
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getLabelVisibilityMode()I
    move-result v3
    invoke-virtual { p0, v3, v0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->isShifting(II)Z
    move-result v3
    if-eqz v3, :L10
  .line 88
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->isItemHorizontalTranslationEnabled()Z
    move-result v3
    if-eqz v3, :L10
  .line 89
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getSelectedItemPosition()I
    move-result v3
    invoke-virtual { p0, v3 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 90
    iget v8, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->activeItemMinWidth:I
  .line 91
    invoke-virtual { v3 }, Landroid/view/View;->getVisibility()I
    move-result v9
    if-eq v9, v5, :L0
  .line 94
    iget v9, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->activeItemMaxWidth:I
  .line 95
    invoke-static { v9, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v2
  .line 94
    invoke-virtual { v3, v2, p2 }, Landroid/view/View;->measure(II)V
  .line 96
    invoke-virtual { v3 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    invoke-static { v8, v2 }, Ljava/lang/Math;->max(II)I
    move-result v8
  :L0
  .line 98
    invoke-virtual { v3 }, Landroid/view/View;->getVisibility()I
    move-result v2
    if-eq v2, v5, :L1
    move v2, v6
    goto :L2
  :L1
    move v2, v7
  :L2
    sub-int/2addr v0, v2
  .line 99
    iget v2, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->inactiveItemMinWidth:I
    mul-int/2addr v2, v0
    sub-int v2, p1, v2
  .line 100
    iget v3, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->activeItemMaxWidth:I
    invoke-static { v8, v3 }, Ljava/lang/Math;->min(II)I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    sub-int/2addr p1, v2
    if-nez v0, :L3
    goto :L4
  :L3
    move v6, v0
  :L4
  .line 102
    div-int v3, p1, v6
  .line 103
    iget v6, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->inactiveItemMaxWidth:I
    invoke-static { v3, v6 }, Ljava/lang/Math;->min(II)I
    move-result v3
    mul-int/2addr v0, v3
    sub-int/2addr p1, v0
    move v0, v7
  :L5
    if-ge v0, v1, :L17
  .line 108
    invoke-virtual { p0, v0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/view/View;->getVisibility()I
    move-result v6
    if-eq v6, v5, :L8
  .line 109
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getSelectedItemPosition()I
    move-result v6
    if-ne v0, v6, :L6
    move v6, v2
    goto :L7
  :L6
    move v6, v3
  :L7
    if-lez p1, :L9
    add-int/lit8 v6, v6, 1
    add-int/lit8 p1, p1, -1
    goto :L9
  :L8
    move v6, v7
  :L9
  .line 118
    iget-object v8, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->tempChildWidths:Ljava/util/List;
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-interface { v8, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L5
  :L10
    if-nez v0, :L11
    goto :L12
  :L11
    move v6, v0
  :L12
  .line 121
    div-int v2, p1, v6
  .line 122
    iget v3, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->activeItemMaxWidth:I
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    mul-int/2addr v0, v2
    sub-int/2addr p1, v0
    move v0, v7
  :L13
    if-ge v0, v1, :L17
  .line 126
    invoke-virtual { p0, v0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/view/View;->getVisibility()I
    move-result v3
    if-eq v3, v5, :L15
    if-lez p1, :L14
    add-int/lit8 v3, v2, 1
    add-int/lit8 p1, p1, -1
    goto :L16
  :L14
    move v3, v2
    goto :L16
  :L15
    move v3, v7
  :L16
  .line 133
    iget-object v6, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->tempChildWidths:Ljava/util/List;
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { v6, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L13
  :L17
    move p1, v7
    move v0, p1
  :L18
    if-ge v7, v1, :L27
  .line 138
    invoke-virtual { p0, v7 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 139
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v3
    if-ne v3, v5, :L19
    goto :L20
  :L19
  .line 142
    iget-object v3, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->tempChildWidths:Ljava/util/List;
  .line 143
    invoke-interface { v3, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    invoke-static { v3, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v3
  .line 142
    invoke-virtual { v2, v3, p2 }, Landroid/view/View;->measure(II)V
  .line 144
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
  .line 145
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v6
    iput v6, v3, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 146
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
    add-int/2addr p1, v3
  .line 147
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
    invoke-static { v0, v2 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L20
    add-int/lit8 v7, v7, 1
    goto :L18
  :L21
    if-nez v0, :L22
    move v0, v6
  :L22
    add-int/lit8 v3, v0, 3
    int-to-float v3, v3
    const/high16 v6, 16672
    div-float/2addr v3, v6
    const v6, 1063675494
  .line 157
    invoke-static { v3, v6 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    int-to-float p1, p1
    mul-float/2addr v3, p1
    int-to-float v0, v0
    div-float/2addr v3, v0
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    div-float/2addr p1, v0
  .line 158
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    move v0, v7
    move v6, v0
  :L23
    if-ge v7, v1, :L26
  .line 160
    invoke-virtual { p0, v7 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getChildAt(I)Landroid/view/View;
    move-result-object v8
  .line 161
    invoke-virtual { v8 }, Landroid/view/View;->getVisibility()I
    move-result v9
    if-eq v9, v5, :L25
  .line 163
    invoke-static { p1, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v9
  .line 162
    invoke-virtual { v8, v9, p2 }, Landroid/view/View;->measure(II)V
  .line 164
    invoke-virtual { v8 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v9
    if-ge v9, v3, :L24
  .line 166
    invoke-static { v3, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v9
  .line 165
    invoke-virtual { v8, v9, p2 }, Landroid/view/View;->measure(II)V
  :L24
  .line 168
    invoke-virtual { v8 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v9
    add-int/2addr v0, v9
  .line 169
    invoke-virtual { v8 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v8
    invoke-static { v6, v8 }, Ljava/lang/Math;->max(II)I
    move-result v6
  :L25
    add-int/lit8 v7, v7, 1
    goto :L23
  :L26
    move p1, v0
    move v0, v6
  :L27
  .line 174
    invoke-virtual { p0 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->getSuggestedMinimumHeight()I
    move-result p2
    invoke-static { v0, p2 }, Ljava/lang/Math;->max(II)I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->setMeasuredDimension(II)V
    return-void
.end method

.method public setItemHorizontalTranslationEnabled(Z)V
  .registers 2
  .line 206
    iput-boolean p1, p0, Lcom/google/android/material/bottomnavigation/BottomNavigationMenuView;->itemHorizontalTranslationEnabled:Z
    return-void
.end method
