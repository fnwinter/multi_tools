.class Lcom/google/android/material/shape/ShapeableDelegateV14;
.super Lcom/google/android/material/shape/ShapeableDelegate;
.source "ShapeableDelegateV14.java"

.method constructor <init>()V
  .registers 1
  .line 26
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapeableDelegate;-><init>()V
    return-void
.end method

.method invalidateClippingMethod(Landroid/view/View;)V
  .registers 3
  .line 35
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeableDelegateV14;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeableDelegateV14;->maskBounds:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 39
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapeableDelegateV14;->shouldUseCompatClipping()Z
    move-result v0
    if-eqz v0, :L1
  .line 40
    invoke-virtual { p1 }, Landroid/view/View;->invalidate()V
  :L1
    return-void
.end method

.method shouldUseCompatClipping()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
