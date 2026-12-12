.class Lcom/google/android/material/transition/platform/FadeModeEvaluators$2;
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
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public evaluate(FFFF)Lcom/google/android/material/transition/platform/FadeModeResult;
  .registers 6
    const/4 p4, 0
    const/16 v0, 255
  .line 50
    invoke-static { v0, p4, p2, p3, p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->lerp(IIFFF)I
    move-result p1
  .line 52
    invoke-static { p1, v0 }, Lcom/google/android/material/transition/platform/FadeModeResult;->startOnTop(II)Lcom/google/android/material/transition/platform/FadeModeResult;
    move-result-object p1
    return-object p1
.end method
