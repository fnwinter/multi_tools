.class public Lcom/google/android/material/shape/RoundedCornerTreatment;
.super Lcom/google/android/material/shape/CornerTreatment;
.source "RoundedCornerTreatment.java"

.field radius:F

.method public constructor <init>()V
  .registers 2
  .line 27
    invoke-direct { p0 }, Lcom/google/android/material/shape/CornerTreatment;-><init>()V
    const/high16 v0, -16512
  .line 25
    iput v0, p0, Lcom/google/android/material/shape/RoundedCornerTreatment;->radius:F
    return-void
.end method

.method public constructor <init>(F)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 37
    invoke-direct { p0 }, Lcom/google/android/material/shape/CornerTreatment;-><init>()V
  .line 38
    iput p1, p0, Lcom/google/android/material/shape/RoundedCornerTreatment;->radius:F
    return-void
.end method

.method public getCornerPath(Lcom/google/android/material/shape/ShapePath;FFF)V
  .registers 12
    mul-float/2addr p4, p3
    const/high16 p3, 17204
    sub-float v0, p3, p2
    const/4 v1, 0
  .line 45
    invoke-virtual { p1, v1, p4, p3, v0 }, Lcom/google/android/material/shape/ShapePath;->reset(FFFF)V
    const/high16 p3, 16384
    mul-float v4, p4, p3
    const/high16 v5, 17204
    const/4 v2, 0
    move-object v0, p1
    move v3, v4
    move v6, p2
  .line 46
    invoke-virtual/range { v0 .. v6 }, Lcom/google/android/material/shape/ShapePath;->addArc(FFFFFF)V
    return-void
.end method
