.class Lcom/google/android/material/transition/platform/FitModeEvaluators$1;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/transition/platform/FitModeEvaluator;
.source "FitModeEvaluators.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/transition/platform/FitModeEvaluators;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public applyMask(Landroid/graphics/RectF;FLcom/google/android/material/transition/platform/FitModeResult;)V
  .registers 5
  .line 74
    iget v0, p3, Lcom/google/android/material/transition/platform/FitModeResult;->currentEndHeight:F
    iget p3, p3, Lcom/google/android/material/transition/platform/FitModeResult;->currentStartHeight:F
    sub-float/2addr v0, p3
  .line 75
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result p3
  .line 76
    iget v0, p1, Landroid/graphics/RectF;->bottom:F
    mul-float/2addr p3, p2
    sub-float/2addr v0, p3
    iput v0, p1, Landroid/graphics/RectF;->bottom:F
    return-void
.end method

.method public evaluate(FFFFFFF)Lcom/google/android/material/transition/platform/FitModeResult;
  .registers 14
    const/4 v5, 1
    move v4, p1
    move v2, p2
    move v3, p3
    move v0, p4
    move v1, p6
  .line 47
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/transition/platform/TransitionUtils;->lerp(FFFFFZ)F
    move-result p4
    div-float p2, p4, v0
    div-float p3, p4, v1
    mul-float/2addr p5, p2
    mul-float/2addr p7, p3
  .line 58
    new-instance p1, Lcom/google/android/material/transition/platform/FitModeResult;
    move p6, p4
    invoke-direct/range { p1 .. p7 }, Lcom/google/android/material/transition/platform/FitModeResult;-><init>(FFFFFF)V
    return-object p1
.end method

.method public shouldMaskStartBounds(Lcom/google/android/material/transition/platform/FitModeResult;)Z
  .registers 3
  .line 69
    iget v0, p1, Lcom/google/android/material/transition/platform/FitModeResult;->currentStartHeight:F
    iget p1, p1, Lcom/google/android/material/transition/platform/FitModeResult;->currentEndHeight:F
    cmpl-float p1, v0, p1
    if-lez p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method
