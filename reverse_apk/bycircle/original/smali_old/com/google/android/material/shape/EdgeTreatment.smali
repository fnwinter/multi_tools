.class public Lcom/google/android/material/shape/EdgeTreatment;
.super Ljava/lang/Object;
.source "EdgeTreatment.java"

.method public constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method forceIntersection()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public getEdgePath(FFFLcom/google/android/material/shape/ShapePath;)V
  .registers 5
    const/4 p2, 0
  .line 64
    invoke-virtual { p4, p1, p2 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
    return-void
.end method

.method public getEdgePath(FFLcom/google/android/material/shape/ShapePath;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 5
    const/high16 v0, 16384
    div-float v0, p1, v0
  .line 39
    invoke-virtual { p0, p1, v0, p2, p3 }, Lcom/google/android/material/shape/EdgeTreatment;->getEdgePath(FFFLcom/google/android/material/shape/ShapePath;)V
    return-void
.end method
