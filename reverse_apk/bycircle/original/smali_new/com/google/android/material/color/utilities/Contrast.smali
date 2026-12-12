.class public final Lcom/google/android/material/color/utilities/Contrast;
.super Ljava/lang/Object;
.source "Contrast.java"

.field private final static CONTRAST_RATIO_EPSILON:D = 0.04D

.field private final static LUMINANCE_GAMUT_MAP_TOLERANCE:D = 0.4D

.field public final static RATIO_30:D = 3.0D

.field public final static RATIO_45:D = 4.5D

.field public final static RATIO_70:D = 7.0D

.field public final static RATIO_MAX:D = 21.0D

.field public final static RATIO_MIN:D = 1.0D

.method private constructor <init>()V
  .registers 1
  .line 86
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static darker(DD)D
  .registers 15
    const-wide/16 v0, 0
    cmpg-double v2, p0, v0
    const-wide/high16 v3, -16400
    if-ltz v2, :L4
    const-wide/high16 v5, 16473
    cmpl-double v2, p0, v5
    if-lez v2, :L0
    goto :L4
  :L0
  .line 179
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/ColorUtils;->yFromLstar(D)D
    move-result-wide p0
    const-wide/high16 v7, 16404
    add-double v9, p0, v7
    div-double/2addr v9, p2
    sub-double/2addr v9, v7
    cmpg-double v2, v9, v0
    if-ltz v2, :L4
    cmpl-double v2, v9, v5
    if-lez v2, :L1
    goto :L4
  :L1
  .line 184
    invoke-static { p0, p1, v9, v10 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfYs(DD)D
    move-result-wide p0
    sub-double v7, p0, p2
  .line 185
    invoke-static { v7, v8 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v7
    cmpg-double p0, p0, p2
    if-gez p0, :L2
    const-wide p0, 4585925428558828667L
    cmpl-double p0, v7, p0
    if-lez p0, :L2
    return-wide v3
  :L2
  .line 191
    invoke-static { v9, v10 }, Lcom/google/android/material/color/utilities/ColorUtils;->lstarFromY(D)D
    move-result-wide p0
    const-wide p2, 4600877379321698714L
    sub-double/2addr p0, p2
    cmpg-double p2, p0, v0
    if-ltz p2, :L4
    cmpl-double p2, p0, v5
    if-lez p2, :L3
    goto :L4
  :L3
    return-wide p0
  :L4
    return-wide v3
.end method

.method public static darkerUnsafe(DD)D
  .registers 4
  .line 209
    invoke-static { p0, p1, p2, p3 }, Lcom/google/android/material/color/utilities/Contrast;->darker(DD)D
    move-result-wide p0
    const-wide/16 p2, 0
  .line 210
    invoke-static { p2, p3, p0, p1 }, Ljava/lang/Math;->max(DD)D
    move-result-wide p0
    return-wide p0
.end method

.method public static lighter(DD)D
  .registers 15
    const-wide/16 v0, 0
    cmpg-double v2, p0, v0
    const-wide/high16 v3, -16400
    if-ltz v2, :L4
    const-wide/high16 v5, 16473
    cmpl-double v2, p0, v5
    if-lez v2, :L0
    goto :L4
  :L0
  .line 134
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/ColorUtils;->yFromLstar(D)D
    move-result-wide p0
    const-wide/high16 v7, 16404
    add-double v9, p0, v7
    mul-double/2addr v9, p2
    sub-double/2addr v9, v7
    cmpg-double v2, v9, v0
    if-ltz v2, :L4
    cmpl-double v2, v9, v5
    if-lez v2, :L1
    goto :L4
  :L1
  .line 139
    invoke-static { v9, v10, p0, p1 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfYs(DD)D
    move-result-wide p0
    sub-double v7, p0, p2
  .line 140
    invoke-static { v7, v8 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v7
    cmpg-double p0, p0, p2
    if-gez p0, :L2
    const-wide p0, 4585925428558828667L
    cmpl-double p0, v7, p0
    if-lez p0, :L2
    return-wide v3
  :L2
  .line 145
    invoke-static { v9, v10 }, Lcom/google/android/material/color/utilities/ColorUtils;->lstarFromY(D)D
    move-result-wide p0
    const-wide p2, 4600877379321698714L
    add-double/2addr p0, p2
    cmpg-double p2, p0, v0
    if-ltz p2, :L4
    cmpl-double p2, p0, v5
    if-lez p2, :L3
    goto :L4
  :L3
    return-wide p0
  :L4
    return-wide v3
.end method

.method public static lighterUnsafe(DD)D
  .registers 4
  .line 163
    invoke-static { p0, p1, p2, p3 }, Lcom/google/android/material/color/utilities/Contrast;->lighter(DD)D
    move-result-wide p0
    const-wide/16 p2, 0
    cmpg-double p2, p0, p2
    if-gez p2, :L0
    const-wide/high16 p0, 16473
  :L0
    return-wide p0
.end method

.method public static ratioOfTones(DD)D
  .registers 4
  .line 119
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/ColorUtils;->yFromLstar(D)D
    move-result-wide p0
    invoke-static { p2, p3 }, Lcom/google/android/material/color/utilities/ColorUtils;->yFromLstar(D)D
    move-result-wide p2
    invoke-static { p0, p1, p2, p3 }, Lcom/google/android/material/color/utilities/Contrast;->ratioOfYs(DD)D
    move-result-wide p0
    return-wide p0
.end method

.method public static ratioOfYs(DD)D
  .registers 7
  .line 98
    invoke-static { p0, p1, p2, p3 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v0
    cmpl-double v2, v0, p2
    if-nez v2, :L0
    goto :L1
  :L0
    move-wide p0, p2
  :L1
    const-wide/high16 p2, 16404
    add-double/2addr v0, p2
    add-double/2addr p0, p2
    div-double/2addr v0, p0
    return-wide v0
.end method
