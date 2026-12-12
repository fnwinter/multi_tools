.class public final Lcom/google/android/material/math/MathUtils;
.super Ljava/lang/Object;
.source "MathUtils.java"

.field public final static DEFAULT_EPSILON:F = 1.0E-4F

.method private constructor <init>()V
  .registers 1
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static areAllElementsEqual([F)Z
  .registers 6
  .line 111
    array-length v0, p0
    const/4 v1, 1
    if-gt v0, v1, :L0
    return v1
  :L0
    const/4 v0, 0
  .line 114
    aget v2, p0, v0
    move v3, v1
  :L1
  .line 115
    array-length v4, p0
    if-ge v3, v4, :L3
  .line 116
    aget v4, p0, v3
    cmpl-float v4, v4, v2
    if-eqz v4, :L2
    return v0
  :L2
    add-int/lit8 v3, v3, 1
    goto :L1
  :L3
    return v1
.end method

.method public static dist(FFFF)F
  .registers 4
    sub-float/2addr p2, p0
    sub-float/2addr p3, p1
    float-to-double p0, p2
    float-to-double p2, p3
  .line 32
    invoke-static { p0, p1, p2, p3 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide p0
    double-to-float p0, p0
    return p0
.end method

.method public static distanceToFurthestCorner(FFFFFF)F
  .registers 7
  .line 68
    invoke-static { p0, p1, p2, p3 }, Lcom/google/android/material/math/MathUtils;->dist(FFFF)F
    move-result v0
  .line 69
    invoke-static { p0, p1, p4, p3 }, Lcom/google/android/material/math/MathUtils;->dist(FFFF)F
    move-result p3
  .line 70
    invoke-static { p0, p1, p4, p5 }, Lcom/google/android/material/math/MathUtils;->dist(FFFF)F
    move-result p4
  .line 71
    invoke-static { p0, p1, p2, p5 }, Lcom/google/android/material/math/MathUtils;->dist(FFFF)F
    move-result p0
  .line 67
    invoke-static { v0, p3, p4, p0 }, Lcom/google/android/material/math/MathUtils;->max(FFFF)F
    move-result p0
    return p0
.end method

.method public static floorMod(FI)F
  .registers 5
    int-to-float v0, p1
    div-float v1, p0, v0
    float-to-int v1, v1
  .line 86
    invoke-static { p0 }, Ljava/lang/Math;->signum(F)F
    move-result v2
    mul-float/2addr v2, v0
    const/4 v0, 0
    cmpg-float v0, v2, v0
    if-gez v0, :L0
    mul-int v0, v1, p1
    int-to-float v0, v0
    cmpl-float v0, v0, p0
    if-eqz v0, :L0
    add-int/lit8 v1, v1, -1
  :L0
    mul-int/2addr v1, p1
    int-to-float p1, v1
    sub-float/2addr p0, p1
    return p0
.end method

.method public static floorMod(II)I
  .registers 4
  .line 97
    div-int v0, p0, p1
    xor-int v1, p0, p1
    if-gez v1, :L0
    mul-int v1, v0, p1
    if-eq v1, p0, :L0
    add-int/lit8 v0, v0, -1
  :L0
    mul-int/2addr v0, p1
    sub-int/2addr p0, v0
    return p0
.end method

.method public static geq(FFF)Z
  .registers 3
    add-float/2addr p0, p2
    cmpl-float p0, p0, p1
    if-ltz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static lerp(FFF)F
  .registers 4
    const/high16 v0, 16256
    sub-float/2addr v0, p2
    mul-float/2addr v0, p0
    mul-float/2addr p2, p1
    add-float/2addr v0, p2
    return v0
.end method

.method private static max(FFFF)F
  .registers 5
    cmpl-float v0, p0, p1
    if-lez v0, :L0
    cmpl-float v0, p0, p2
    if-lez v0, :L0
    cmpl-float v0, p0, p3
    if-lez v0, :L0
    goto :L3
  :L0
    cmpl-float p0, p1, p2
    if-lez p0, :L1
    cmpl-float p0, p1, p3
    if-lez p0, :L1
    move p0, p1
    goto :L3
  :L1
    cmpl-float p0, p2, p3
    if-lez p0, :L2
    move p0, p2
    goto :L3
  :L2
    move p0, p3
  :L3
    return p0
.end method
