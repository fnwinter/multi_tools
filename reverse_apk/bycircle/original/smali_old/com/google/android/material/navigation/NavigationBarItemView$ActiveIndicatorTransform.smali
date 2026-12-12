.class Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;
.super Ljava/lang/Object;
.source "NavigationBarItemView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/navigation/NavigationBarItemView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ActiveIndicatorTransform"
.end annotation

.field private final static ALPHA_FRACTION:F = 0.2F

.field private final static SCALE_X_HIDDEN:F = 0.4F

.field private final static SCALE_X_SHOWN:F = 1.0F

.method private constructor <init>()V
  .registers 1
  .line 1416
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/material/navigation/NavigationBarItemView$1;)V
  .registers 2
  .line 1416
    invoke-direct { p0 }, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;-><init>()V
    return-void
.end method

.method protected calculateAlpha(FF)F
  .registers 6
    const/4 v0, 0
    cmpl-float p2, p2, v0
    if-nez p2, :L0
    const v1, 1061997773
    goto :L1
  :L0
    move v1, v0
  :L1
    const/high16 v2, 16256
    if-nez p2, :L2
    move p2, v2
    goto :L3
  :L2
    const p2, 1045220557
  :L3
  .line 1435
    invoke-static { v0, v2, v1, p2, p1 }, Lcom/google/android/material/animation/AnimationUtils;->lerp(FFFFF)F
    move-result p1
    return p1
.end method

.method protected calculateScaleX(F)F
  .registers 4
    const v0, 1053609165
    const/high16 v1, 16256
  .line 1440
    invoke-static { v0, v1, p1 }, Lcom/google/android/material/animation/AnimationUtils;->lerp(FFF)F
    move-result p1
    return p1
.end method

.method protected calculateScaleY(F)F
  .registers 2
    const/high16 p1, 16256
    return p1
.end method

.method public updateForProgress(FFLandroid/view/View;)V
  .registers 5
  .line 1463
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;->calculateScaleX(F)F
    move-result v0
    invoke-virtual { p3, v0 }, Landroid/view/View;->setScaleX(F)V
  .line 1464
    invoke-virtual { p0, p1 }, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;->calculateScaleY(F)F
    move-result v0
    invoke-virtual { p3, v0 }, Landroid/view/View;->setScaleY(F)V
  .line 1465
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/navigation/NavigationBarItemView$ActiveIndicatorTransform;->calculateAlpha(FF)F
    move-result p1
    invoke-virtual { p3, p1 }, Landroid/view/View;->setAlpha(F)V
    return-void
.end method
