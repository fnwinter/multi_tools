.class public final Lcom/google/android/material/shape/AbsoluteCornerSize;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/shape/CornerSize;
.source "AbsoluteCornerSize.java"

.field private final size:F

.method public constructor <init>(F)V
  .registers 2
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 29
    iput p1, p0, Lcom/google/android/material/shape/AbsoluteCornerSize;->size:F
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 5
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
  .line 49
    instance-of v1, p1, Lcom/google/android/material/shape/AbsoluteCornerSize;
    const/4 v2, 0
    if-nez v1, :L1
    return v2
  :L1
  .line 52
    check-cast p1, Lcom/google/android/material/shape/AbsoluteCornerSize;
  .line 53
    iget v1, p0, Lcom/google/android/material/shape/AbsoluteCornerSize;->size:F
    iget p1, p1, Lcom/google/android/material/shape/AbsoluteCornerSize;->size:F
    cmpl-float p1, v1, p1
    if-nez p1, :L2
    goto :L3
  :L2
    move v0, v2
  :L3
    return v0
.end method

.method public getCornerSize()F
  .registers 2
  .line 41
    iget v0, p0, Lcom/google/android/material/shape/AbsoluteCornerSize;->size:F
    return v0
.end method

.method public getCornerSize(Landroid/graphics/RectF;)F
  .registers 2
  .line 34
    iget p1, p0, Lcom/google/android/material/shape/AbsoluteCornerSize;->size:F
    return p1
.end method

.method public hashCode()I
  .registers 2
  .line 58
    iget v0, p0, Lcom/google/android/material/shape/AbsoluteCornerSize;->size:F
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
  .line 59
    invoke-static { v0 }, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I
    move-result v0
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 64
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Lcom/google/android/material/shape/AbsoluteCornerSize;->getCornerSize()F
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "px"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
