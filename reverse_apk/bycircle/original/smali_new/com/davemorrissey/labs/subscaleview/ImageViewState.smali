.class public Lcom/davemorrissey/labs/subscaleview/ImageViewState;
.super Ljava/lang/Object;
.implements Ljava/io/Serializable;
.source "ImageViewState.java"

.field private final centerX:F

.field private final centerY:F

.field private final orientation:I

.field private final scale:F

.method public constructor <init>(FLandroid/graphics/PointF;I)V
  .registers 4
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->scale:F
  .line 24
    iget p1, p2, Landroid/graphics/PointF;->x:F
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->centerX:F
  .line 25
    iget p1, p2, Landroid/graphics/PointF;->y:F
    iput p1, p0, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->centerY:F
  .line 26
    iput p3, p0, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->orientation:I
    return-void
.end method

.method public getCenter()Landroid/graphics/PointF;
  .registers 4
  .line 34
    new-instance v0, Landroid/graphics/PointF;
    iget v1, p0, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->centerX:F
    iget v2, p0, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->centerY:F
    invoke-direct { v0, v1, v2 }, Landroid/graphics/PointF;-><init>(FF)V
    return-object v0
.end method

.method public getOrientation()I
  .registers 2
  .line 38
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->orientation:I
    return v0
.end method

.method public getScale()F
  .registers 2
  .line 30
    iget v0, p0, Lcom/davemorrissey/labs/subscaleview/ImageViewState;->scale:F
    return v0
.end method
