.class public Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;
.super Landroid/widget/FrameLayout$LayoutParams;
.source "CollapsingToolbarLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/appbar/CollapsingToolbarLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "LayoutParams"
.end annotation

.field public final static COLLAPSE_MODE_OFF:I = 0

.field public final static COLLAPSE_MODE_PARALLAX:I = 2

.field public final static COLLAPSE_MODE_PIN:I = 1

.field private final static DEFAULT_PARALLAX_MULTIPLIER:F = 0.5F

.field collapseMode:I

.field parallaxMult:F

.method public constructor <init>(II)V
  .registers 3
  .line 2084
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    const/4 p1, 0
  .line 2066
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    const/high16 p1, 16128
  .line 2067
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
    return-void
.end method

.method public constructor <init>(III)V
  .registers 4
  .line 2088
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    const/4 p1, 0
  .line 2066
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    const/high16 p1, 16128
  .line 2067
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 6
  .line 2070
    invoke-direct { p0, p1, p2 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, 0
  .line 2066
    iput v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    const/high16 v1, 16128
  .line 2067
    iput v1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
  .line 2072
    sget-object v2, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_Layout:[I
    invoke-virtual { p1, p2, v2 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 2073
    sget p2, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_Layout_layout_collapseMode:I
  .line 2074
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
    iput p2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
  .line 2076
    sget p2, Lcom/google/android/material/R$styleable;->CollapsingToolbarLayout_Layout_layout_collapseParallaxMultiplier:I
  .line 2077
    invoke-virtual { p1, p2, v1 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p2
  .line 2076
    invoke-virtual { p0, p2 }, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->setParallaxMultiplier(F)V
  .line 2080
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
  .registers 2
  .line 2092
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    const/4 p1, 0
  .line 2066
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    const/high16 p1, 16128
  .line 2067
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
  .registers 2
  .line 2096
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
    const/4 p1, 0
  .line 2066
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    const/high16 p1, 16128
  .line 2067
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
    return-void
.end method

.method public constructor <init>(Landroid/widget/FrameLayout$LayoutParams;)V
  .registers 2
  .line 2101
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V
    const/4 p1, 0
  .line 2066
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    const/high16 p1, 16128
  .line 2067
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;)V
  .registers 3
  .line 2106
    invoke-direct { p0, p1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V
    const/4 v0, 0
  .line 2066
    iput v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    const/high16 v0, 16128
  .line 2067
    iput v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
  .line 2107
    iget v0, p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    iput v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
  .line 2108
    iget p1, p1, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
    return-void
.end method

.method public getCollapseMode()I
  .registers 2
  .line 2129
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    return v0
.end method

.method public getParallaxMultiplier()F
  .registers 2
  .line 2151
    iget v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
    return v0
.end method

.method public setCollapseMode(I)V
  .registers 2
  .line 2118
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->collapseMode:I
    return-void
.end method

.method public setParallaxMultiplier(F)V
  .registers 2
  .line 2141
    iput p1, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout$LayoutParams;->parallaxMult:F
    return-void
.end method
