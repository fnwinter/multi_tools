.class public Lcom/google/android/material/internal/ReversableAnimatedValueInterpolator;
.super Ljava/lang/Object;
.implements Landroid/animation/TimeInterpolator;
.source "ReversableAnimatedValueInterpolator.java"

.field private final sourceInterpolator:Landroid/animation/TimeInterpolator;

.method public constructor <init>(Landroid/animation/TimeInterpolator;)V
  .registers 2
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    iput-object p1, p0, Lcom/google/android/material/internal/ReversableAnimatedValueInterpolator;->sourceInterpolator:Landroid/animation/TimeInterpolator;
    return-void
.end method

.method public static of(ZLandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
  .registers 2
    if-eqz p0, :L0
    return-object p1
  :L0
  .line 51
    new-instance p0, Lcom/google/android/material/internal/ReversableAnimatedValueInterpolator;
    invoke-direct { p0, p1 }, Lcom/google/android/material/internal/ReversableAnimatedValueInterpolator;-><init>(Landroid/animation/TimeInterpolator;)V
    return-object p0
.end method

.method public getInterpolation(F)F
  .registers 3
  .line 57
    iget-object v0, p0, Lcom/google/android/material/internal/ReversableAnimatedValueInterpolator;->sourceInterpolator:Landroid/animation/TimeInterpolator;
    invoke-interface { v0, p1 }, Landroid/animation/TimeInterpolator;->getInterpolation(F)F
    move-result p1
    const/high16 v0, 16256
    sub-float/2addr v0, p1
    return v0
.end method
