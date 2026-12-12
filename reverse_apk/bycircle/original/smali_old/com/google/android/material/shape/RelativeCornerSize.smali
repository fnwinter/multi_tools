.class public final Lcom/google/android/material/shape/RelativeCornerSize;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/shape/CornerSize;
.source "RelativeCornerSize.java"

.field private final percent:F

.method public constructor <init>(F)V
  .registers 2
  .line 58
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 59
    iput p1, p0, Lcom/google/android/material/shape/RelativeCornerSize;->percent:F
    return-void
.end method

.method public static createFromCornerSize(Landroid/graphics/RectF;Lcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/RelativeCornerSize;
  .registers 3
  .line 45
    instance-of v0, p1, Lcom/google/android/material/shape/RelativeCornerSize;
    if-eqz v0, :L0
  .line 46
    check-cast p1, Lcom/google/android/material/shape/RelativeCornerSize;
    goto :L1
  :L0
  .line 47
    new-instance v0, Lcom/google/android/material/shape/RelativeCornerSize;
    invoke-interface { p1, p0 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result p1
    invoke-static { p0 }, Lcom/google/android/material/shape/RelativeCornerSize;->getMaxCornerSize(Landroid/graphics/RectF;)F
    move-result p0
    div-float/2addr p1, p0
    invoke-direct { v0, p1 }, Lcom/google/android/material/shape/RelativeCornerSize;-><init>(F)V
    move-object p1, v0
  :L1
    return-object p1
.end method

.method private static getMaxCornerSize(Landroid/graphics/RectF;)F
  .registers 2
  .line 51
    invoke-virtual { p0 }, Landroid/graphics/RectF;->width()F
    move-result v0
    invoke-virtual { p0 }, Landroid/graphics/RectF;->height()F
    move-result p0
    invoke-static { v0, p0 }, Ljava/lang/Math;->min(FF)F
    move-result p0
    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 5
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 78
    instance-of v1, p1, Lcom/google/android/material/shape/RelativeCornerSize;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 81
    check-cast p1, Lcom/google/android/material/shape/RelativeCornerSize;
  .line 82
    iget v1, p0, Lcom/google/android/material/shape/RelativeCornerSize;->percent:F
    iget p1, p1, Lcom/google/android/material/shape/RelativeCornerSize;->percent:F
    cmpl-float p1, v1, p1
    if-nez p1, :L2
    goto :L3
  :L2
    move v0, v2
  :L3
    return v0
.end method

.method public getCornerSize(Landroid/graphics/RectF;)F
  .registers 3
  .line 70
    iget v0, p0, Lcom/google/android/material/shape/RelativeCornerSize;->percent:F
    invoke-static { p1 }, Lcom/google/android/material/shape/RelativeCornerSize;->getMaxCornerSize(Landroid/graphics/RectF;)F
    move-result p1
    mul-float/2addr v0, p1
    return v0
.end method

.method public getRelativePercent()F
  .registers 2
  .line 65
    iget v0, p0, Lcom/google/android/material/shape/RelativeCornerSize;->percent:F
    return v0
.end method

.method public hashCode()I
  .registers 2
  .line 87
    iget v0, p0, Lcom/google/android/material/shape/RelativeCornerSize;->percent:F
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
  .line 88
    invoke-static { v0 }, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I
    move-result v0
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 4
  .line 93
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Lcom/google/android/material/shape/RelativeCornerSize;->getRelativePercent()F
    move-result v1
    const/high16 v2, 17096
    mul-float/2addr v1, v2
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "%"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
