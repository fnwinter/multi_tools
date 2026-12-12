.class Lcom/google/android/material/transition/FitModeEvaluators$2;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/transition/FitModeEvaluator;
.source "FitModeEvaluators.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/transition/FitModeEvaluators;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 76
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public applyMask(Landroid/graphics/RectF;FLcom/google/android/material/transition/FitModeResult;)V
  .registers 6
  .line 115
    iget v0, p3, Lcom/google/android/material/transition/FitModeResult;->currentEndWidth:F
    iget p3, p3, Lcom/google/android/material/transition/FitModeResult;->currentStartWidth:F
    sub-float/2addr v0, p3
  .line 116
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result p3
  .line 117
    iget v0, p1, Landroid/graphics/RectF;->left:F
    const/high16 v1, 16384
    div-float/2addr p3, v1
    mul-float/2addr p3, p2
    add-float/2addr v0, p3
    iput v0, p1, Landroid/graphics/RectF;->left:F
  .line 118
    iget p2, p1, Landroid/graphics/RectF;->right:F
    sub-float/2addr p2, p3
    iput p2, p1, Landroid/graphics/RectF;->right:F
    return-void
.end method

.method public evaluate(FFFFFFF)Lcom/google/android/material/transition/FitModeResult;
  .registers 14
    const/4 v5, 1
    move v4, p1
    move v2, p2
    move v3, p3
    move v0, p5
    move v1, p7
  .line 88
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/transition/TransitionUtils;->lerp(FFFFFZ)F
    move-result p5
    div-float p2, p5, v0
    div-float p3, p5, v1
    mul-float/2addr p4, p2
    mul-float/2addr p6, p3
  .line 99
    new-instance p1, Lcom/google/android/material/transition/FitModeResult;
    move p7, p5
    invoke-direct/range { p1 .. p7 }, Lcom/google/android/material/transition/FitModeResult;-><init>(FFFFFF)V
    return-object p1
.end method

.method public shouldMaskStartBounds(Lcom/google/android/material/transition/FitModeResult;)Z
  .registers 3
  .line 110
    iget v0, p1, Lcom/google/android/material/transition/FitModeResult;->currentStartWidth:F
    iget p1, p1, Lcom/google/android/material/transition/FitModeResult;->currentEndWidth:F
    cmpl-float p1, v0, p1
    if-lez p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method
