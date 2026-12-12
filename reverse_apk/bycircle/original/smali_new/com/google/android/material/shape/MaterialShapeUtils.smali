.class public Lcom/google/android/material/shape/MaterialShapeUtils;
.super Ljava/lang/Object;
.source "MaterialShapeUtils.java"

.method private constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static createCornerTreatment(I)Lcom/google/android/material/shape/CornerTreatment;
  .registers 2
    if-eqz p0, :L1
    const/4 v0, 1
    if-eq p0, v0, :L0
  .line 37
    invoke-static { }, Lcom/google/android/material/shape/MaterialShapeUtils;->createDefaultCornerTreatment()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object p0
    return-object p0
  :L0
  .line 35
    new-instance p0, Lcom/google/android/material/shape/CutCornerTreatment;
    invoke-direct { p0 }, Lcom/google/android/material/shape/CutCornerTreatment;-><init>()V
    return-object p0
  :L1
  .line 33
    new-instance p0, Lcom/google/android/material/shape/RoundedCornerTreatment;
    invoke-direct { p0 }, Lcom/google/android/material/shape/RoundedCornerTreatment;-><init>()V
    return-object p0
.end method

.method static createDefaultCornerTreatment()Lcom/google/android/material/shape/CornerTreatment;
  .registers 1
  .line 43
    new-instance v0, Lcom/google/android/material/shape/RoundedCornerTreatment;
    invoke-direct { v0 }, Lcom/google/android/material/shape/RoundedCornerTreatment;-><init>()V
    return-object v0
.end method

.method static createDefaultEdgeTreatment()Lcom/google/android/material/shape/EdgeTreatment;
  .registers 1
  .line 48
    new-instance v0, Lcom/google/android/material/shape/EdgeTreatment;
    invoke-direct { v0 }, Lcom/google/android/material/shape/EdgeTreatment;-><init>()V
    return-object v0
.end method

.method public static setElevation(Landroid/view/View;F)V
  .registers 3
  .line 57
    invoke-virtual { p0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p0
  .line 58
    instance-of v0, p0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v0, :L0
  .line 59
    check-cast p0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setElevation(F)V
  :L0
    return-void
.end method

.method public static setParentAbsoluteElevation(Landroid/view/View;)V
  .registers 3
  .line 70
    invoke-virtual { p0 }, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 71
    instance-of v1, v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v1, :L0
  .line 72
    check-cast v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-static { p0, v0 }, Lcom/google/android/material/shape/MaterialShapeUtils;->setParentAbsoluteElevation(Landroid/view/View;Lcom/google/android/material/shape/MaterialShapeDrawable;)V
  :L0
    return-void
.end method

.method public static setParentAbsoluteElevation(Landroid/view/View;Lcom/google/android/material/shape/MaterialShapeDrawable;)V
  .registers 3
  .line 83
    invoke-virtual { p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->isElevationOverlayEnabled()Z
    move-result v0
    if-eqz v0, :L0
  .line 84
    invoke-static { p0 }, Lcom/google/android/material/internal/ViewUtils;->getParentAbsoluteElevation(Landroid/view/View;)F
    move-result p0
    invoke-virtual { p1, p0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setParentAbsoluteElevation(F)V
  :L0
    return-void
.end method
