.class Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;
.source "CollapsingToolbarLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/appbar/CollapsingToolbarLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "OffsetUpdateListener"
.end annotation

.field final synthetic this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;

.method constructor <init>(Lcom/google/android/material/appbar/CollapsingToolbarLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 2174
    iput-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onOffsetChanged(Lcom/google/android/material/appbar/AppBarLayout;I)V
  .registers 11
  .line 2178
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iput p2, p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->currentOffset:I
  .line 2180
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iget-object p1, p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->lastInsets:Landroidx/core/view/WindowInsetsCompat;
    const/4 v0, 0
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iget-object p1, p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->lastInsets:Landroidx/core/view/WindowInsetsCompat;
    invoke-virtual { p1 }, Landroidx/core/view/WindowInsetsCompat;->getSystemWindowInsetTop()I
    move-result p1
    goto :L1
  :L0
    move p1, v0
  :L1
  .line 2182
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    invoke-virtual { v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildCount()I
    move-result v1
    move v2, v0
  :L2
    if-ge v2, v1, :L6
  .line 2183
    iget-object v3, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    invoke-virtual { v3, v2 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 2184
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;
  .line 2185
    invoke-static { v3 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getViewOffsetHelper(Landroid/view/View;)Lcom/google/android/material/appbar/ViewOffsetHelper;
    move-result-object v5
  .line 2187
    iget v6, v4, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    const/4 v7, 1
    if-eq v6, v7, :L4
    const/4 v3, 2
    if-eq v6, v3, :L3
    goto :L5
  :L3
    neg-int v3, p2
    int-to-float v3, v3
  .line 2193
    iget v4, v4, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
    mul-float/2addr v3, v4
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    invoke-virtual { v5, v3 }, Lcom/google/android/material/appbar/ViewOffsetHelper;->setTopAndBottomOffset(I)Z
    goto :L5
  :L4
    neg-int v4, p2
  .line 2189
    iget-object v6, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
  .line 2190
    invoke-virtual { v6, v3 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getMaxOffsetForPinChild(Landroid/view/View;)I
    move-result v3
    invoke-static { v4, v0, v3 }, Landroidx/core/math/MathUtils;->clamp(III)I
    move-result v3
  .line 2189
    invoke-virtual { v5, v3 }, Lcom/google/android/material/appbar/ViewOffsetHelper;->setTopAndBottomOffset(I)Z
  :L5
    add-int/lit8 v2, v2, 1
    goto :L2
  :L6
  .line 2201
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->updateScrimVisibility()V
  .line 2203
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iget-object v0, v0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->statusBarScrim:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L7
    if-lez p1, :L7
  .line 2204
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->postInvalidateOnAnimation()V
  :L7
  .line 2208
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getHeight()I
    move-result v0
  .line 2209
    iget-object v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    invoke-virtual { v1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getMinimumHeight()I
    move-result v1
    sub-int v1, v0, v1
    sub-int/2addr v1, p1
  .line 2210
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    invoke-virtual { p1 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->getScrimVisibleHeightTrigger()I
    move-result p1
    sub-int/2addr v0, p1
  .line 2211
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iget p1, p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->currentOffset:I
    add-int/2addr p1, v1
  .line 2212
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    int-to-float p2, p2
    int-to-float v1, v1
    div-float/2addr p2, v1
  .line 2213
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iget-object v2, v2, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    int-to-float v0, v0
    div-float/2addr v0, v1
    const/high16 v1, 16256
  .line 2214
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v3
  .line 2213
    invoke-virtual { v2, v3 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setFadeModeStartFraction(F)V
  .line 2215
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iget-object v2, v2, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v2, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCurrentOffsetY(I)V
  .line 2216
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iget-object v2, v2, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingTitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v2, p2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpansionFraction(F)V
  .line 2217
    iget-object v2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iget-object v2, v2, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
  .line 2218
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 2217
    invoke-virtual { v2, v0 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setFadeModeStartFraction(F)V
  .line 2219
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iget-object v0, v0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setCurrentOffsetY(I)V
  .line 2220
    iget-object p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$OffsetUpdateListener;->this$0:Lcom/google/android/material/appbar/CollapsingToolbarLayout;
    iget-object p1, p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->collapsingSubtitleHelper:Lcom/google/android/material/internal/CollapsingTextHelper;
    invoke-virtual { p1, p2 }, Lcom/google/android/material/internal/CollapsingTextHelper;->setExpansionFraction(F)V
    return-void
.end method
