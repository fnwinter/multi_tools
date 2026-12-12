.class Lcom/google/android/material/carousel/CarouselOrientationHelper$2;
.super Lcom/google/android/material/carousel/CarouselOrientationHelper;
.source "CarouselOrientationHelper.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/carousel/CarouselOrientationHelper;->createHorizontalHelper(Lcom/google/android/material/carousel/CarouselLayoutManager;)Lcom/google/android/material/carousel/CarouselOrientationHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$carouselLayoutManager:Lcom/google/android/material/carousel/CarouselLayoutManager;

.method constructor <init>(ILcom/google/android/material/carousel/CarouselLayoutManager;)V
  .registers 3
  .line 268
    iput-object p2, p0, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->val$carouselLayoutManager:Lcom/google/android/material/carousel/CarouselLayoutManager;
    const/4 p2, 0
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/carousel/CarouselOrientationHelper;-><init>(ILcom/google/android/material/carousel/CarouselOrientationHelper$1;)V
    return-void
.end method

.method public containMaskWithinBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)V
  .registers 6
  .line 332
    iget v0, p2, Landroid/graphics/RectF;->left:F
    iget v1, p3, Landroid/graphics/RectF;->left:F
    cmpg-float v0, v0, v1
    if-gez v0, :L0
    iget v0, p2, Landroid/graphics/RectF;->right:F
    iget v1, p3, Landroid/graphics/RectF;->left:F
    cmpl-float v0, v0, v1
    if-lez v0, :L0
  .line 333
    iget v0, p3, Landroid/graphics/RectF;->left:F
    iget v1, p2, Landroid/graphics/RectF;->left:F
    sub-float/2addr v0, v1
  .line 334
    iget v1, p1, Landroid/graphics/RectF;->left:F
    add-float/2addr v1, v0
    iput v1, p1, Landroid/graphics/RectF;->left:F
  .line 335
    iget v1, p2, Landroid/graphics/RectF;->left:F
    add-float/2addr v1, v0
    iput v1, p2, Landroid/graphics/RectF;->left:F
  :L0
  .line 338
    iget v0, p2, Landroid/graphics/RectF;->right:F
    iget v1, p3, Landroid/graphics/RectF;->right:F
    cmpl-float v0, v0, v1
    if-lez v0, :L1
    iget v0, p2, Landroid/graphics/RectF;->left:F
    iget v1, p3, Landroid/graphics/RectF;->right:F
    cmpg-float v0, v0, v1
    if-gez v0, :L1
  .line 339
    iget v0, p2, Landroid/graphics/RectF;->right:F
    iget p3, p3, Landroid/graphics/RectF;->right:F
    sub-float/2addr v0, p3
  .line 340
    iget p3, p1, Landroid/graphics/RectF;->right:F
    sub-float/2addr p3, v0
    iget v1, p1, Landroid/graphics/RectF;->left:F
    invoke-static { p3, v1 }, Ljava/lang/Math;->max(FF)F
    move-result p3
    iput p3, p1, Landroid/graphics/RectF;->right:F
  .line 341
    iget p1, p2, Landroid/graphics/RectF;->right:F
    sub-float/2addr p1, v0
    iget p3, p2, Landroid/graphics/RectF;->left:F
    invoke-static { p1, p3 }, Ljava/lang/Math;->max(FF)F
    move-result p1
    iput p1, p2, Landroid/graphics/RectF;->right:F
  :L1
    return-void
.end method

.method getDecoratedCrossAxisMeasurement(Landroid/view/View;)I
  .registers 4
  .line 302
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;
  .line 303
    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->val$carouselLayoutManager:Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-virtual { v1, p1 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->getDecoratedMeasuredHeight(Landroid/view/View;)I
    move-result p1
    iget v1, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->topMargin:I
    add-int/2addr p1, v1
    iget v0, v0, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->bottomMargin:I
    add-int/2addr p1, v0
    return p1
.end method

.method public getMaskMargins(Landroidx/recyclerview/widget/RecyclerView$LayoutParams;)F
  .registers 3
  .line 321
    iget v0, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->rightMargin:I
    iget p1, p1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;->leftMargin:I
    add-int/2addr v0, p1
    int-to-float p1, v0
    return p1
.end method

.method public getMaskRect(FFFF)Landroid/graphics/RectF;
  .registers 6
  .line 327
    new-instance p3, Landroid/graphics/RectF;
    const/4 v0, 0
    sub-float/2addr p2, p4
    invoke-direct { p3, p4, v0, p2, p1 }, Landroid/graphics/RectF;-><init>(FFFF)V
    return-object p3
.end method

.method getParentBottom()I
  .registers 3
  .line 296
    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->val$carouselLayoutManager:Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-virtual { v0 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->getHeight()I
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->val$carouselLayoutManager:Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-virtual { v1 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->getPaddingBottom()I
    move-result v1
    sub-int/2addr v0, v1
    return v0
.end method

.method getParentEnd()I
  .registers 2
  .line 286
    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->val$carouselLayoutManager:Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-virtual { v0 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->isLayoutRtl()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->getParentLeft()I
    move-result v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->getParentRight()I
    move-result v0
  :L1
    return v0
.end method

.method getParentLeft()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method getParentRight()I
  .registers 2
  .line 281
    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->val$carouselLayoutManager:Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-virtual { v0 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->getWidth()I
    move-result v0
    return v0
.end method

.method getParentStart()I
  .registers 2
  .line 276
    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->val$carouselLayoutManager:Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-virtual { v0 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->isLayoutRtl()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->getParentRight()I
    move-result v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->getParentLeft()I
    move-result v0
  :L1
    return v0
.end method

.method getParentTop()I
  .registers 2
  .line 291
    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->val$carouselLayoutManager:Lcom/google/android/material/carousel/CarouselLayoutManager;
    invoke-virtual { v0 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->getPaddingTop()I
    move-result v0
    return v0
.end method

.method public layoutDecoratedWithMargins(Landroid/view/View;II)V
  .registers 10
  .line 309
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->getParentTop()I
    move-result v3
  .line 310
    invoke-virtual { p0, p1 }, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->getDecoratedCrossAxisMeasurement(Landroid/view/View;)I
    move-result v0
    add-int v5, v3, v0
  .line 311
    iget-object v0, p0, Lcom/google/android/material/carousel/CarouselOrientationHelper$2;->val$carouselLayoutManager:Lcom/google/android/material/carousel/CarouselLayoutManager;
    move-object v1, p1
    move v2, p2
    move v4, p3
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/carousel/CarouselLayoutManager;->layoutDecoratedWithMargins(Landroid/view/View;IIII)V
    return-void
.end method

.method public moveMaskOnEdgeOutsideBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)V
  .registers 8
  .line 348
    iget v0, p2, Landroid/graphics/RectF;->right:F
    iget v1, p3, Landroid/graphics/RectF;->left:F
    cmpg-float v0, v0, v1
    const/high16 v1, 16256
    if-gtz v0, :L0
  .line 349
    iget v0, p1, Landroid/graphics/RectF;->right:F
    float-to-double v2, v0
    invoke-static { v2, v3 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v2
    double-to-float v0, v2
    sub-float/2addr v0, v1
    iput v0, p1, Landroid/graphics/RectF;->right:F
  .line 352
    iget v0, p1, Landroid/graphics/RectF;->left:F
    iget v2, p1, Landroid/graphics/RectF;->right:F
    invoke-static { v0, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    iput v0, p1, Landroid/graphics/RectF;->left:F
  :L0
  .line 354
    iget p2, p2, Landroid/graphics/RectF;->left:F
    iget p3, p3, Landroid/graphics/RectF;->right:F
    cmpl-float p2, p2, p3
    if-ltz p2, :L1
  .line 355
    iget p2, p1, Landroid/graphics/RectF;->left:F
    float-to-double p2, p2
    invoke-static { p2, p3 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide p2
    double-to-float p2, p2
    add-float/2addr p2, v1
    iput p2, p1, Landroid/graphics/RectF;->left:F
  .line 358
    iget p2, p1, Landroid/graphics/RectF;->left:F
    iget p3, p1, Landroid/graphics/RectF;->right:F
    invoke-static { p2, p3 }, Ljava/lang/Math;->max(FF)F
    move-result p2
    iput p2, p1, Landroid/graphics/RectF;->right:F
  :L1
    return-void
.end method

.method public offsetChild(Landroid/view/View;Landroid/graphics/Rect;FF)V
  .registers 5
  .line 364
    iget p2, p2, Landroid/graphics/Rect;->left:I
    int-to-float p2, p2
    add-float/2addr p2, p3
    sub-float/2addr p4, p2
    float-to-int p2, p4
  .line 365
    invoke-virtual { p1, p2 }, Landroid/view/View;->offsetLeftAndRight(I)V
    return-void
.end method
