.class final Lcom/google/android/material/internal/FadeThroughUtils;
.super Ljava/lang/Object;
.source "FadeThroughUtils.java"

.field final static THRESHOLD_ALPHA:F = 0.5F

.method private constructor <init>()V
  .registers 1
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static calculateFadeOutAndInAlphas(F[F)V
  .registers 8
    const/high16 v0, 16128
    cmpg-float v0, p0, v0
    const/high16 v1, 16256
    const/high16 v2, 16384
    const/4 v3, 1
    const/4 v4, 0
    const/4 v5, 0
    if-gtz v0, :L0
    mul-float/2addr p0, v2
    sub-float/2addr v1, p0
  .line 29
    aput v1, p1, v5
  .line 30
    aput v4, p1, v3
    goto :L1
  :L0
  .line 32
    aput v4, p1, v5
    mul-float/2addr p0, v2
    sub-float/2addr p0, v1
  .line 33
    aput p0, p1, v3
  :L1
    return-void
.end method
