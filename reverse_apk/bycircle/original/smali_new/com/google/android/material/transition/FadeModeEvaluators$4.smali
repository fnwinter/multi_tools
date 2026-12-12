.class Lcom/google/android/material/transition/FadeModeEvaluators$4;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/transition/FadeModeEvaluator;
.source "FadeModeEvaluators.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/transition/FadeModeEvaluators;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 63
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public evaluate(FFFF)Lcom/google/android/material/transition/FadeModeResult;
  .registers 7
    sub-float v0, p3, p2
    mul-float/2addr v0, p4
    add-float/2addr v0, p2
    const/16 p4, 255
    const/4 v1, 0
  .line 70
    invoke-static { p4, v1, p2, v0, p1 }, Lcom/google/android/material/transition/TransitionUtils;->lerp(IIFFF)I
    move-result p2
  .line 71
    invoke-static { v1, p4, v0, p3, p1 }, Lcom/google/android/material/transition/TransitionUtils;->lerp(IIFFF)I
    move-result p1
  .line 72
    invoke-static { p2, p1 }, Lcom/google/android/material/transition/FadeModeResult;->startOnTop(II)Lcom/google/android/material/transition/FadeModeResult;
    move-result-object p1
    return-object p1
.end method
