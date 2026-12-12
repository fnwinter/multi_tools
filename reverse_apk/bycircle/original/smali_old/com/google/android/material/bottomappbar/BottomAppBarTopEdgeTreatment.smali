.class public Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;
.super Lcom/google/android/material/shape/EdgeTreatment;
.implements Ljava/lang/Cloneable;
.source "BottomAppBarTopEdgeTreatment.java"

.field private final static ANGLE_LEFT:I = 180

.field private final static ANGLE_UP:I = 270

.field private final static ARC_HALF:I = 180

.field private final static ARC_QUARTER:I = 90

.field private final static ROUNDED_CORNER_FAB_OFFSET:F = 1.75F

.field private cradleVerticalOffset:F

.field private fabCornerSize:F

.field private fabDiameter:F

.field private fabMargin:F

.field private horizontalOffset:F

.field private roundedCornerRadius:F

.method public constructor <init>(FFF)V
  .registers 5
  .line 64
    invoke-direct { p0 }, Lcom/google/android/material/shape/EdgeTreatment;-><init>()V
    const/high16 v0, -16512
  .line 53
    iput v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabCornerSize:F
  .line 65
    iput p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabMargin:F
  .line 66
    iput p2, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->roundedCornerRadius:F
  .line 67
    invoke-virtual { p0, p3 }, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->setCradleVerticalOffset(F)V
    const/4 p1, 0
  .line 68
    iput p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->horizontalOffset:F
    return-void
.end method

.method getCradleVerticalOffset()F
  .registers 2
  .line 223
    iget v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->cradleVerticalOffset:F
    return v0
.end method

.method public getEdgePath(FFFLcom/google/android/material/shape/ShapePath;)V
  .registers 28
    move-object/from16 v0, p0
    move/from16 v1, p1
    move-object/from16 v9, p4
  .line 74
    iget v2, v0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabDiameter:F
    const/4 v10, 0
    cmpl-float v3, v2, v10
    if-nez v3, :L0
  .line 76
    invoke-virtual { v9, v1, v10 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
    return-void
  :L0
  .line 80
    iget v3, v0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabMargin:F
    const/high16 v11, 16384
    mul-float/2addr v3, v11
    add-float/2addr v3, v2
    div-float v12, v3, v11
  .line 82
    iget v3, v0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->roundedCornerRadius:F
    mul-float v13, p3, v3
  .line 83
    iget v3, v0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->horizontalOffset:F
    add-float v14, p2, v3
  .line 87
    iget v3, v0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->cradleVerticalOffset:F
    mul-float v3, v3, p3
    const/high16 v4, 16256
    sub-float v5, v4, p3
    mul-float/2addr v5, v12
    add-float/2addr v3, v5
    div-float v5, v3, v12
    cmpl-float v4, v5, v4
    if-ltz v4, :L1
  .line 93
    invoke-virtual { v9, v1, v10 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
    return-void
  :L1
  .line 103
    iget v4, v0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabCornerSize:F
    mul-float v15, v4, p3
    const/high16 v5, -16512
    cmpl-float v5, v4, v5
    if-eqz v5, :L3
    mul-float/2addr v4, v11
    sub-float/2addr v4, v2
  .line 104
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v2
    const v4, 1036831949
    cmpg-float v2, v2, v4
    if-gez v2, :L2
    goto :L3
  :L2
    const/4 v2, 0
    goto :L4
  :L3
    const/4 v2, 1
  :L4
    move/from16 v16, v2
    if-nez v16, :L5
    const/high16 v2, 16352
    move/from16 v17, v10
    goto :L6
  :L5
    move/from16 v17, v3
    move v2, v10
  :L6
    add-float v3, v12, v13
    mul-float/2addr v3, v3
    add-float v4, v17, v13
    mul-float v5, v4, v4
    sub-float/2addr v3, v5
    float-to-double v5, v3
  .line 114
    invoke-static { v5, v6 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v5
    double-to-float v3, v5
    sub-float v5, v14, v3
    add-float v18, v14, v3
    div-float/2addr v3, v4
    float-to-double v3, v3
  .line 121
    invoke-static { v3, v4 }, Ljava/lang/Math;->atan(D)D
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v3
    double-to-float v8, v3
    const/high16 v3, 17076
    sub-float/2addr v3, v8
    add-float v19, v3, v2
  .line 125
    invoke-virtual { v9, v5, v10 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
    sub-float v3, v5, v13
    add-float/2addr v5, v13
    mul-float v20, v13, v11
    const/high16 v7, 17287
    const/4 v4, 0
    move-object/from16 v2, p4
    move/from16 v6, v20
    move/from16 v21, v8
  .line 129
    invoke-virtual/range { v2 .. v8 }, Lcom/google/android/material/shape/ShapePath;->addArc(FFFFFF)V
    const/high16 v2, 17204
    if-eqz v16, :L7
    sub-float v3, v14, v12
    neg-float v4, v12
    sub-float v4, v4, v17
    add-float v5, v14, v12
    sub-float v6, v12, v17
    sub-float v7, v2, v19
    mul-float v19, v19, v11
    sub-float v8, v19, v2
    move-object/from16 v2, p4
  .line 139
    invoke-virtual/range { v2 .. v8 }, Lcom/google/android/material/shape/ShapePath;->addArc(FFFFFF)V
    goto :L8
  :L7
  .line 147
    iget v3, v0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabMargin:F
    mul-float v16, v15, v11
    add-float v4, v3, v16
    sub-float v5, v14, v12
    add-float v6, v15, v3
    neg-float v6, v6
    add-float v7, v5, v4
    add-float v8, v3, v15
    sub-float v17, v2, v19
    mul-float v3, v19, v11
    sub-float/2addr v3, v2
    div-float v22, v3, v11
    move-object/from16 v2, p4
    move v3, v5
    move v4, v6
    move v5, v7
    move v6, v8
    move/from16 v7, v17
    move/from16 v8, v22
  .line 148
    invoke-virtual/range { v2 .. v8 }, Lcom/google/android/material/shape/ShapePath;->addArc(FFFFFF)V
    add-float v5, v14, v12
  .line 156
    iget v2, v0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabMargin:F
    div-float v3, v2, v11
    add-float/2addr v3, v15
    sub-float v3, v5, v3
    add-float/2addr v2, v15
    invoke-virtual { v9, v3, v2 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
  .line 159
    iget v2, v0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabMargin:F
    add-float v16, v16, v2
    sub-float v3, v5, v16
    add-float v4, v15, v2
    neg-float v4, v4
    add-float v6, v2, v15
    const/high16 v2, -15692
    add-float v8, v19, v2
    const/high16 v7, 17076
    move-object/from16 v2, p4
    invoke-virtual/range { v2 .. v8 }, Lcom/google/android/material/shape/ShapePath;->addArc(FFFFFF)V
  :L8
    sub-float v3, v18, v13
    add-float v5, v18, v13
    const/high16 v2, 17287
    sub-float v7, v2, v21
    const/4 v4, 0
    move-object/from16 v2, p4
    move/from16 v6, v20
    move/from16 v8, v21
  .line 170
    invoke-virtual/range { v2 .. v8 }, Lcom/google/android/material/shape/ShapePath;->addArc(FFFFFF)V
  .line 179
    invoke-virtual { v9, v1, v10 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
    return-void
.end method

.method public getFabCornerRadius()F
  .registers 2
  .line 255
    iget v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabCornerSize:F
    return v0
.end method

.method getFabCradleMargin()F
  .registers 2
  .line 239
    iget v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabMargin:F
    return v0
.end method

.method getFabCradleRoundedCornerRadius()F
  .registers 2
  .line 247
    iget v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->roundedCornerRadius:F
    return v0
.end method

.method public getFabDiameter()F
  .registers 2
  .line 189
    iget v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabDiameter:F
    return v0
.end method

.method public getHorizontalOffset()F
  .registers 2
  .line 214
    iget v0, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->horizontalOffset:F
    return v0
.end method

.method setCradleVerticalOffset(F)V
  .registers 3
    const/4 v0, 0
    cmpg-float v0, p1, v0
    if-ltz v0, :L0
  .line 235
    iput p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->cradleVerticalOffset:F
    return-void
  :L0
  .line 233
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "cradleVerticalOffset must be positive."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setFabCornerSize(F)V
  .registers 2
  .line 259
    iput p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabCornerSize:F
    return-void
.end method

.method setFabCradleMargin(F)V
  .registers 2
  .line 243
    iput p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabMargin:F
    return-void
.end method

.method setFabCradleRoundedCornerRadius(F)V
  .registers 2
  .line 251
    iput p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->roundedCornerRadius:F
    return-void
.end method

.method public setFabDiameter(F)V
  .registers 2
  .line 199
    iput p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->fabDiameter:F
    return-void
.end method

.method setHorizontalOffset(F)V
  .registers 2
  .line 204
    iput p1, p0, Lcom/google/android/material/bottomappbar/BottomAppBarTopEdgeTreatment;->horizontalOffset:F
    return-void
.end method
