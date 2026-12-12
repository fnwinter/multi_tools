.class Lcom/google/android/material/transition/platform/FadeModeEvaluators$3;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/transition/platform/FadeModeEvaluator;
.source "FadeModeEvaluators.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/transition/platform/FadeModeEvaluators;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 57
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public evaluate(FFFF)Lcom/google/android/material/transition/platform/FadeModeResult;
  .registers 7
    const/16 p4, 255
    const/4 v0, 0
  .line 61
    invoke-static { p4, v0, p2, p3, p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->lerp(IIFFF)I
    move-result v1
  .line 62
    invoke-static { v0, p4, p2, p3, p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->lerp(IIFFF)I
    move-result p1
  .line 63
    invoke-static { v1, p1 }, Lcom/google/android/material/transition/platform/FadeModeResult;->startOnTop(II)Lcom/google/android/material/transition/platform/FadeModeResult;
    move-result-object p1
    return-object p1
.end method
