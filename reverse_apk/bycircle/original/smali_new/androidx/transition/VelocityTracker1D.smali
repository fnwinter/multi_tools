.class Landroidx/transition/VelocityTracker1D;
.super Ljava/lang/Object;
.source "VelocityTracker1D.java"

.field private final static ASSUME_POINTER_MOVE_STOPPED_MILLIS:I = 40

.field private final static HISTORY_SIZE:I = 20

.field private final static HORIZON_MILLIS:I = 100

.field private mDataSamples:[F

.field private mIndex:I

.field private mTimeSamples:[J

.method constructor <init>()V
  .registers 5
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 20
  .line 30
    new-array v1, v0, [J
    iput-object v1, p0, Landroidx/transition/VelocityTracker1D;->mTimeSamples:[J
  .line 31
    new-array v0, v0, [F
    iput-object v0, p0, Landroidx/transition/VelocityTracker1D;->mDataSamples:[F
    const/4 v0, 0
  .line 32
    iput v0, p0, Landroidx/transition/VelocityTracker1D;->mIndex:I
    const-wide/high16 v2, -32768
  .line 35
    invoke-static { v1, v2, v3 }, Ljava/util/Arrays;->fill([JJ)V
    return-void
.end method

.method private kineticEnergyToVelocity(F)F
  .registers 6
  .line 139
    invoke-static { p1 }, Ljava/lang/Math;->signum(F)F
    move-result v0
    float-to-double v0, v0
    const/high16 v2, 16384
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    mul-float/2addr p1, v2
    float-to-double v2, p1
    invoke-static { v2, v3 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v2
    mul-double/2addr v0, v2
    double-to-float p1, v0
    return p1
.end method

.method public addDataPoint(JF)V
  .registers 6
  .line 47
    iget v0, p0, Landroidx/transition/VelocityTracker1D;->mIndex:I
    add-int/lit8 v0, v0, 1
    rem-int/lit8 v0, v0, 20
    iput v0, p0, Landroidx/transition/VelocityTracker1D;->mIndex:I
  .line 48
    iget-object v1, p0, Landroidx/transition/VelocityTracker1D;->mTimeSamples:[J
    aput-wide p1, v1, v0
  .line 49
    iget-object p1, p0, Landroidx/transition/VelocityTracker1D;->mDataSamples:[F
    aput p3, p1, v0
    return-void
.end method

.method calculateVelocity()F
  .registers 16
  .line 67
    iget v0, p0, Landroidx/transition/VelocityTracker1D;->mIndex:I
    const-wide/high16 v1, -32768
    const/4 v3, 0
    if-nez v0, :L0
  .line 69
    iget-object v4, p0, Landroidx/transition/VelocityTracker1D;->mTimeSamples:[J
    aget-wide v5, v4, v0
    cmp-long v4, v5, v1
    if-nez v4, :L0
    return v3
  :L0
  .line 74
    iget-object v4, p0, Landroidx/transition/VelocityTracker1D;->mTimeSamples:[J
    aget-wide v5, v4, v0
    const/4 v4, 0
    move-wide v7, v5
  :L1
  .line 81
    iget-object v9, p0, Landroidx/transition/VelocityTracker1D;->mTimeSamples:[J
    aget-wide v10, v9, v0
    cmp-long v9, v10, v1
    const/16 v12, 20
    if-nez v9, :L2
    goto :L6
  :L2
    sub-long v13, v5, v10
    long-to-float v9, v13
    sub-long v7, v10, v7
  .line 86
    invoke-static { v7, v8 }, Ljava/lang/Math;->abs(J)J
    move-result-wide v7
    long-to-float v7, v7
    const/high16 v8, 17096
    cmpl-float v8, v9, v8
    if-gtz v8, :L6
    const/high16 v8, 16928
    cmpl-float v7, v7, v8
    if-lez v7, :L3
    goto :L6
  :L3
    if-nez v0, :L4
    move v0, v12
  :L4
    add-int/lit8 v0, v0, -1
    add-int/lit8 v4, v4, 1
    if-lt v4, v12, :L5
    goto :L6
  :L5
    move-wide v7, v10
    goto :L1
  :L6
    const/4 v0, 2
    if-ge v4, v0, :L7
    return v3
  :L7
    const/high16 v1, 17530
    if-ne v4, v0, :L12
  .line 103
    iget v0, p0, Landroidx/transition/VelocityTracker1D;->mIndex:I
    if-nez v0, :L8
    const/16 v2, 19
    goto :L9
  :L8
    add-int/lit8 v2, v0, -1
  :L9
  .line 104
    iget-object v4, p0, Landroidx/transition/VelocityTracker1D;->mTimeSamples:[J
    aget-wide v5, v4, v0
    aget-wide v7, v4, v2
    sub-long/2addr v5, v7
    long-to-float v4, v5
    cmpl-float v5, v4, v3
    if-nez v5, :L10
    return v3
  :L10
  .line 108
    iget-object v3, p0, Landroidx/transition/VelocityTracker1D;->mDataSamples:[F
    aget v0, v3, v0
    aget v2, v3, v2
    sub-float/2addr v0, v2
    div-float/2addr v0, v4
  :L11
    mul-float/2addr v0, v1
    return v0
  :L12
  .line 113
    iget v0, p0, Landroidx/transition/VelocityTracker1D;->mIndex:I
    sub-int v2, v0, v4
    add-int/lit8 v2, v2, 21
    rem-int/2addr v2, v12
    add-int/lit8 v0, v0, 21
  .line 114
    rem-int/2addr v0, v12
  .line 115
    iget-object v4, p0, Landroidx/transition/VelocityTracker1D;->mTimeSamples:[J
    aget-wide v5, v4, v2
  .line 116
    iget-object v4, p0, Landroidx/transition/VelocityTracker1D;->mDataSamples:[F
    aget v4, v4, v2
    add-int/lit8 v2, v2, 1
  .line 117
    rem-int/lit8 v7, v2, 20
    move v8, v3
  :L13
    if-eq v7, v0, :L17
  .line 118
    iget-object v9, p0, Landroidx/transition/VelocityTracker1D;->mTimeSamples:[J
    aget-wide v10, v9, v7
    sub-long v13, v10, v5
    long-to-float v9, v13
    cmpl-float v13, v9, v3
    if-nez v13, :L14
    goto :L16
  :L14
  .line 123
    iget-object v5, p0, Landroidx/transition/VelocityTracker1D;->mDataSamples:[F
    aget v5, v5, v7
  .line 124
    invoke-direct { p0, v8 }, Landroidx/transition/VelocityTracker1D;->kineticEnergyToVelocity(F)F
    move-result v6
    sub-float v4, v5, v4
    div-float/2addr v4, v9
    sub-float v6, v4, v6
  .line 128
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    mul-float/2addr v6, v4
    add-float/2addr v8, v6
    if-ne v7, v2, :L15
    const/high16 v4, 16128
    mul-float/2addr v8, v4
  :L15
    move v4, v5
    move-wide v5, v10
  :L16
    add-int/lit8 v7, v7, 1
  .line 117
    rem-int/2addr v7, v12
    goto :L13
  :L17
  .line 135
    invoke-direct { p0, v8 }, Landroidx/transition/VelocityTracker1D;->kineticEnergyToVelocity(F)F
    move-result v0
    goto :L11
.end method

.method public resetTracking()V
  .registers 4
    const/4 v0, 0
  .line 53
    iput v0, p0, Landroidx/transition/VelocityTracker1D;->mIndex:I
  .line 54
    iget-object v0, p0, Landroidx/transition/VelocityTracker1D;->mTimeSamples:[J
    const-wide/high16 v1, -32768
    invoke-static { v0, v1, v2 }, Ljava/util/Arrays;->fill([JJ)V
  .line 55
    iget-object v0, p0, Landroidx/transition/VelocityTracker1D;->mDataSamples:[F
    const/4 v1, 0
    invoke-static { v0, v1 }, Ljava/util/Arrays;->fill([FF)V
    return-void
.end method
