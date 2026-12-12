.class abstract Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;
.super Lcom/google/android/material/appbar/ViewOffsetBehavior;
.source "HeaderScrollingViewBehavior.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/android/material/appbar/ViewOffsetBehavior<",
    "Landroid/view/View;",
    ">;"
  }
.end annotation

.field private overlayTop:I

.field final tempRect1:Landroid/graphics/Rect;

.field final tempRect2:Landroid/graphics/Rect;

.field private verticalLayoutGap:I

.method public constructor <init>()V
  .registers 2
  .line 45
    invoke-direct { p0 }, Lcom/google/android/material/appbar/ViewOffsetBehavior;-><init>()V
  .line 39
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->tempRect1:Landroid/graphics/Rect;
  .line 40
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->tempRect2:Landroid/graphics/Rect;
    const/4 v0, 0
  .line 42
    iput v0, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->verticalLayoutGap:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 48
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/appbar/ViewOffsetBehavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 39
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->tempRect1:Landroid/graphics/Rect;
  .line 40
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1 }, Landroid/graphics/Rect;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->tempRect2:Landroid/graphics/Rect;
    const/4 p1, 0
  .line 42
    iput p1, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->verticalLayoutGap:I
    return-void
.end method

.method private static resolveGravity(I)I
  .registers 1
    if-nez p0, :L0
    const p0, 8388659
  :L0
    return p0
.end method

.method abstract findFirstDependency(Ljava/util/List;)Landroid/view/View;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/view/View;",
      ">;)",
      "Landroid/view/View;"
    }
  .end annotation
.end method

.method final getOverlapPixelsForOffset(Landroid/view/View;)I
  .registers 5
  .line 163
    iget v0, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->overlayTop:I
    const/4 v1, 0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 165
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->getOverlapRatioForOffset(Landroid/view/View;)F
    move-result p1
    iget v0, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->overlayTop:I
    int-to-float v2, v0
    mul-float/2addr p1, v2
    float-to-int p1, p1
    invoke-static { p1, v1, v0 }, Landroidx/core/math/MathUtils;->clamp(III)I
    move-result v1
  :L1
    return v1
.end method

.method getOverlapRatioForOffset(Landroid/view/View;)F
  .registers 2
    const/high16 p1, 16256
    return p1
.end method

.method public final getOverlayTop()I
  .registers 2
  .line 201
    iget v0, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->overlayTop:I
    return v0
.end method

.method getScrollRange(Landroid/view/View;)I
  .registers 2
  .line 176
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p1
    return p1
.end method

.method final getVerticalLayoutGap()I
  .registers 2
  .line 183
    iget v0, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->verticalLayoutGap:I
    return v0
.end method

.method protected layoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V
  .registers 12
  .line 112
    invoke-virtual { p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getDependencies(Landroid/view/View;)Ljava/util/List;
    move-result-object v0
  .line 113
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->findFirstDependency(Ljava/util/List;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L1
  .line 117
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 118
    iget-object v5, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->tempRect1:Landroid/graphics/Rect;
  .line 120
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getPaddingLeft()I
    move-result v2
    iget v3, v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->leftMargin:I
    add-int/2addr v2, v3
  .line 121
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v3
    iget v4, v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->topMargin:I
    add-int/2addr v3, v4
  .line 122
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getWidth()I
    move-result v4
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getPaddingRight()I
    move-result v6
    sub-int/2addr v4, v6
    iget v6, v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->rightMargin:I
    sub-int/2addr v4, v6
  .line 123
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getHeight()I
    move-result v6
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v7
    add-int/2addr v6, v7
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getPaddingBottom()I
    move-result v7
    sub-int/2addr v6, v7
    iget v7, v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->bottomMargin:I
    sub-int/2addr v6, v7
  .line 119
    invoke-virtual { v5, v2, v3, v4, v6 }, Landroid/graphics/Rect;->set(IIII)V
  .line 125
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getLastWindowInsets()Landroidx/core/view/WindowInsetsCompat;
    move-result-object v2
    if-eqz v2, :L0
  .line 126
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getFitsSystemWindows()Z
    move-result p1
    if-eqz p1, :L0
    invoke-virtual { p2 }, Landroid/view/View;->getFitsSystemWindows()Z
    move-result p1
    if-nez p1, :L0
  .line 130
    iget p1, v5, Landroid/graphics/Rect;->left:I
    invoke-virtual { v2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetLeft()I
    move-result v3
    add-int/2addr p1, v3
    iput p1, v5, Landroid/graphics/Rect;->left:I
  .line 131
    iget p1, v5, Landroid/graphics/Rect;->right:I
    invoke-virtual { v2 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetRight()I
    move-result v2
    sub-int/2addr p1, v2
    iput p1, v5, Landroid/graphics/Rect;->right:I
  :L0
  .line 134
    iget-object p1, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->tempRect2:Landroid/graphics/Rect;
  .line 135
    iget v1, v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->gravity:I
  .line 136
    invoke-static { v1 }, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->resolveGravity(I)I
    move-result v2
  .line 137
    invoke-virtual { p2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v3
  .line 138
    invoke-virtual { p2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v4
    move-object v6, p1
    move v7, p3
  .line 135
    invoke-static/range { v2 .. v7 }, Landroid/view/Gravity;->apply(IIILandroid/graphics/Rect;Landroid/graphics/Rect;I)V
  .line 143
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->getOverlapPixelsForOffset(Landroid/view/View;)I
    move-result p3
  .line 145
    iget v1, p1, Landroid/graphics/Rect;->left:I
    iget v2, p1, Landroid/graphics/Rect;->top:I
    sub-int/2addr v2, p3
    iget v3, p1, Landroid/graphics/Rect;->right:I
    iget v4, p1, Landroid/graphics/Rect;->bottom:I
    sub-int/2addr v4, p3
    invoke-virtual { p2, v1, v2, v3, v4 }, Landroid/view/View;->layout(IIII)V
  .line 146
    iget p1, p1, Landroid/graphics/Rect;->top:I
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result p2
    sub-int/2addr p1, p2
    iput p1, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->verticalLayoutGap:I
    goto :L2
  :L1
  .line 149
    invoke-super { p0, p1, p2, p3 }, Lcom/google/android/material/appbar/ViewOffsetBehavior;->layoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)V
    const/4 p1, 0
  .line 150
    iput p1, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->verticalLayoutGap:I
  :L2
    return-void
.end method

.method public onMeasureChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;IIII)Z
  .registers 14
  .line 59
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    const/4 v1, -1
    if-eq v0, v1, :L0
    const/4 v2, -2
    if-ne v0, v2, :L7
  :L0
  .line 65
    invoke-virtual { p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getDependencies(Landroid/view/View;)Ljava/util/List;
    move-result-object v2
  .line 66
    invoke-virtual { p0, v2 }, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->findFirstDependency(Ljava/util/List;)Landroid/view/View;
    move-result-object v2
    if-eqz v2, :L7
  .line 68
    invoke-static { p5 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result p5
    if-lez p5, :L1
  .line 70
    invoke-virtual { v2 }, Landroid/view/View;->getFitsSystemWindows()Z
    move-result v3
    if-eqz v3, :L2
  .line 71
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getLastWindowInsets()Landroidx/core/view/WindowInsetsCompat;
    move-result-object v3
    if-eqz v3, :L2
  .line 73
    invoke-virtual { v3 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I
    move-result v4
  .line 74
    invoke-virtual { v3 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetBottom()I
    move-result v3
    add-int/2addr v4, v3
    add-int/2addr p5, v4
    goto :L2
  :L1
  .line 79
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getHeight()I
    move-result p5
  :L2
  .line 82
    invoke-virtual { p0, v2 }, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->getScrollRange(Landroid/view/View;)I
    move-result v3
    add-int/2addr p5, v3
  .line 83
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v2
  .line 84
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->shouldHeaderOverlapScrollingChild()Z
    move-result v3
    if-eqz v3, :L3
    neg-int v2, v2
    int-to-float v2, v2
  .line 85
    invoke-virtual { p2, v2 }, Landroid/view/View;->setTranslationY(F)V
    goto :L4
  :L3
    const/4 v3, 0
  .line 87
    invoke-virtual { p2, v3 }, Landroid/view/View;->setTranslationY(F)V
    sub-int/2addr p5, v2
  :L4
    if-ne v0, v1, :L5
    const/high16 v0, 16384
    goto :L6
  :L5
    const/high16 v0, -32768
  :L6
  .line 91
    invoke-static { p5, v0 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v5
    move-object v1, p1
    move-object v2, p2
    move v3, p3
    move v4, p4
    move v6, p6
  .line 98
    invoke-virtual/range { v1 .. v6 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->onMeasureChild(Landroid/view/View;IIII)V
    const/4 p1, 1
    return p1
  :L7
    const/4 p1, 0
    return p1
.end method

.method public final setOverlayTop(I)V
  .registers 2
  .line 193
    iput p1, p0, Lcom/google/android/material/appbar/HeaderScrollingViewBehavior;->overlayTop:I
    return-void
.end method

.method protected shouldHeaderOverlapScrollingChild()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method
