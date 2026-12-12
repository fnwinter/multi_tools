.class public Lcom/google/android/material/shape/TriangleEdgeTreatment;
.super Lcom/google/android/material/shape/EdgeTreatment;
.source "TriangleEdgeTreatment.java"

.field private final inside:Z

.field private final size:F

.method public constructor <init>(FZ)V
  .registers 3
  .line 42
    invoke-direct { p0 }, Lcom/google/android/material/shape/EdgeTreatment;-><init>()V
  .line 43
    iput p1, p0, Lcom/google/android/material/shape/TriangleEdgeTreatment;->size:F
  .line 44
    iput-boolean p2, p0, Lcom/google/android/material/shape/TriangleEdgeTreatment;->inside:Z
    return-void
.end method

.method public getEdgePath(FFFLcom/google/android/material/shape/ShapePath;)V
  .registers 8
  .line 50
    iget-boolean v0, p0, Lcom/google/android/material/shape/TriangleEdgeTreatment;->inside:Z
    const/4 v1, 0
    if-eqz v0, :L0
  .line 51
    iget v0, p0, Lcom/google/android/material/shape/TriangleEdgeTreatment;->size:F
    mul-float/2addr v0, p3
    sub-float v0, p2, v0
    invoke-virtual { p4, v0, v1 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
  .line 52
    iget v0, p0, Lcom/google/android/material/shape/TriangleEdgeTreatment;->size:F
    mul-float v2, v0, p3
    mul-float/2addr v0, p3
    add-float/2addr v0, p2
    invoke-virtual { p4, p2, v2, v0, v1 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FFFF)V
  .line 53
    invoke-virtual { p4, p1, v1 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
    goto :L1
  :L0
  .line 55
    iget v0, p0, Lcom/google/android/material/shape/TriangleEdgeTreatment;->size:F
    mul-float v2, v0, p3
    sub-float v2, p2, v2
    neg-float v0, v0
    mul-float/2addr v0, p3
    invoke-virtual { p4, v2, v1, p2, v0 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FFFF)V
  .line 56
    iget v0, p0, Lcom/google/android/material/shape/TriangleEdgeTreatment;->size:F
    mul-float/2addr v0, p3
    add-float/2addr p2, v0
    invoke-virtual { p4, p2, v1, p1, v1 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FFFF)V
  :L1
    return-void
.end method
