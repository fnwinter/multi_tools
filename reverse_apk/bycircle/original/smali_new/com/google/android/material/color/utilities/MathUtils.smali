.class public Lcom/google/android/material/color/utilities/MathUtils;
.super Ljava/lang/Object;
.source "MathUtils.java"

.method private constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static clampDouble(DDD)D
  .registers 7
    cmpg-double v0, p4, p0
    if-gez v0, :L0
    return-wide p0
  :L0
    cmpl-double p0, p4, p2
    if-lez p0, :L1
    return-wide p2
  :L1
    return-wide p4
.end method

.method public static clampInt(III)I
  .registers 3
    if-ge p2, p0, :L0
    return p0
  :L0
    if-le p2, p1, :L1
    return p1
  :L1
    return p2
.end method

.method public static differenceDegrees(DD)D
  .registers 4
    sub-double/2addr p0, p2
  .line 130
    invoke-static { p0, p1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide p0
    const-wide p2, 4640537203540230144L
    sub-double/2addr p0, p2
    invoke-static { p0, p1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide p0
    sub-double/2addr p2, p0
    return-wide p2
.end method

.method public static lerp(DDD)D
  .registers 8
    const-wide/high16 v0, 16368
    sub-double/2addr v0, p4
    mul-double/2addr v0, p0
    mul-double/2addr p4, p2
    add-double/2addr v0, p4
    return-wide v0
.end method

.method public static matrixMultiply([D[[D)[D
  .registers 18
    const/4 v0, 0
  .line 135
    aget-wide v1, p0, v0
    aget-object v3, p1, v0
    aget-wide v4, v3, v0
    mul-double/2addr v4, v1
    const/4 v6, 1
    aget-wide v7, p0, v6
    aget-wide v9, v3, v6
    mul-double/2addr v9, v7
    add-double/2addr v4, v9
    const/4 v9, 2
    aget-wide v10, p0, v9
    aget-wide v12, v3, v9
    mul-double/2addr v12, v10
    add-double/2addr v4, v12
  .line 136
    aget-object v3, p1, v6
    aget-wide v12, v3, v0
    mul-double/2addr v12, v1
    aget-wide v14, v3, v6
    mul-double/2addr v14, v7
    add-double/2addr v12, v14
    aget-wide v14, v3, v9
    mul-double/2addr v14, v10
    add-double/2addr v12, v14
  .line 137
    aget-object v3, p1, v9
    aget-wide v14, v3, v0
    mul-double/2addr v1, v14
    aget-wide v14, v3, v6
    mul-double/2addr v7, v14
    add-double/2addr v1, v7
    aget-wide v7, v3, v9
    mul-double/2addr v10, v7
    add-double/2addr v1, v10
    const/4 v3, 3
  .line 138
    new-array v3, v3, [D
    aput-wide v4, v3, v0
    aput-wide v12, v3, v6
    aput-wide v1, v3, v9
    return-object v3
.end method

.method public static rotationDirection(DD)D
  .registers 4
    sub-double/2addr p2, p0
  .line 124
    invoke-static { p2, p3 }, Lcom/google/android/material/color/utilities/MathUtils;->sanitizeDegreesDouble(D)D
    move-result-wide p0
    const-wide p2, 4640537203540230144L
    cmpg-double p0, p0, p2
    if-gtz p0, :L0
    const-wide/high16 p0, 16368
    return-wide p0
  :L0
    const-wide/high16 p0, -16400
    return-wide p0
.end method

.method public static sanitizeDegreesDouble(D)D
  .registers 6
    const-wide v0, 4645040803167600640L
    rem-double/2addr p0, v0
    const-wide/16 v2, 0
    cmpg-double v2, p0, v2
    if-gez v2, :L0
    add-double/2addr p0, v0
  :L0
    return-wide p0
.end method

.method public static sanitizeDegreesInt(I)I
  .registers 1
  .line 92
    rem-int/lit16 p0, p0, 360
    if-gez p0, :L0
    add-int/lit16 p0, p0, 360
  :L0
    return p0
.end method

.method public static signum(D)I
  .registers 5
    const-wide/16 v0, 0
    cmpg-double v2, p0, v0
    if-gez v2, :L0
    const/4 p0, -1
    return p0
  :L0
    cmpl-double p0, p0, v0
    if-nez p0, :L1
    const/4 p0, 0
    return p0
  :L1
    const/4 p0, 1
    return p0
.end method
