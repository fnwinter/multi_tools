.class public Lcom/google/android/material/shape/CutCornerTreatment;
.super Lcom/google/android/material/shape/CornerTreatment;
.source "CutCornerTreatment.java"

.field size:F

.method public constructor <init>()V
  .registers 2
  .line 27
    invoke-direct { p0 }, Lcom/google/android/material/shape/CornerTreatment;-><init>()V
    const/high16 v0, -16512
  .line 25
    iput v0, p0, Lcom/google/android/material/shape/CutCornerTreatment;->size:F
    return-void
.end method

.method public constructor <init>(F)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 41
    invoke-direct { p0 }, Lcom/google/android/material/shape/CornerTreatment;-><init>()V
  .line 42
    iput p1, p0, Lcom/google/android/material/shape/CutCornerTreatment;->size:F
    return-void
.end method

.method public getCornerPath(Lcom/google/android/material/shape/ShapePath;FFF)V
  .registers 8
    mul-float/2addr p4, p3
    const/high16 p3, 17204
    sub-float v0, p3, p2
    const/4 v1, 0
  .line 49
    invoke-virtual { p1, v1, p4, p3, v0 }, Lcom/google/android/material/shape/ShapePath;->reset(FFFF)V
    float-to-double v0, p2
  .line 51
    invoke-static { v0, v1 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v0
    float-to-double p3, p4
    mul-double/2addr v0, p3
    double-to-float v0, v0
    const/high16 v1, 17076
    sub-float/2addr v1, p2
    float-to-double v1, v1
  .line 54
    invoke-static { v1, v2 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v1
    mul-double/2addr v1, p3
    double-to-float p2, v1
  .line 50
    invoke-virtual { p1, v0, p2 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
    return-void
.end method
