.class Lcom/google/android/material/transition/FadeModeEvaluators$1;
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
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public evaluate(FFFF)Lcom/google/android/material/transition/FadeModeResult;
  .registers 6
    const/4 p4, 0
    const/16 v0, 255
  .line 35
    invoke-static { p4, v0, p2, p3, p1 }, Lcom/google/android/material/transition/TransitionUtils;->lerp(IIFFF)I
    move-result p1
  .line 36
    invoke-static { v0, p1 }, Lcom/google/android/material/transition/FadeModeResult;->endOnTop(II)Lcom/google/android/material/transition/FadeModeResult;
    move-result-object p1
    return-object p1
.end method
