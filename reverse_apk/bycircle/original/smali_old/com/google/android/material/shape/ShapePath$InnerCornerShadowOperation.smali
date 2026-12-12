.class Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;
.super Lcom/google/android/material/shape/ShapePath$ShadowCompatOperation;
.source "ShapePath.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/shape/ShapePath;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "InnerCornerShadowOperation"
.end annotation

.field private final operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;

.field private final operation2:Lcom/google/android/material/shape/ShapePath$PathLineOperation;

.field private final startX:F

.field private final startY:F

.method public constructor <init>(Lcom/google/android/material/shape/ShapePath$PathLineOperation;Lcom/google/android/material/shape/ShapePath$PathLineOperation;FF)V
  .registers 5
  .line 461
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapePath$ShadowCompatOperation;-><init>()V
  .line 462
    iput-object p1, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
  .line 463
    iput-object p2, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation2:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
  .line 464
    iput p3, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->startX:F
  .line 465
    iput p4, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->startY:F
    return-void
.end method

.method public draw(Landroid/graphics/Matrix;Lcom/google/android/material/shadow/ShadowRenderer;ILandroid/graphics/Canvas;)V
  .registers 22
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v10, p2
    move/from16 v11, p3
    move-object/from16 v12, p4
  .line 471
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->getSweepAngle()F
    move-result v8
    const/4 v13, 0
    cmpl-float v2, v8, v13
    if-lez v2, :L0
    return-void
  :L0
  .line 477
    iget-object v2, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v2 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$000(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v2
    iget v3, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->startX:F
    sub-float/2addr v2, v3
    float-to-double v2, v2
    iget-object v4, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v4 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$100(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v4
    iget v5, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->startY:F
    sub-float/2addr v4, v5
    float-to-double v4, v4
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v2
  .line 478
    iget-object v4, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation2:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v4 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$000(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v4
    iget-object v5, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v5 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$000(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v5
    sub-float/2addr v4, v5
    float-to-double v4, v4
    iget-object v6, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation2:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v6 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$100(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v6
    iget-object v7, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v7 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$100(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v7
    sub-float/2addr v6, v7
    float-to-double v6, v6
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v14
    int-to-double v4, v11
  .line 479
    invoke-static { v2, v3, v14, v15 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v6
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->min(DD)D
    move-result-wide v4
    double-to-float v4, v4
    float-to-double v5, v4
    neg-float v7, v8
    const/high16 v9, 16384
    div-float/2addr v7, v9
    float-to-double v9, v7
  .line 480
    invoke-static { v9, v10 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v9
    invoke-static { v9, v10 }, Ljava/lang/Math;->tan(D)D
    move-result-wide v9
    mul-double/2addr v9, v5
    cmpl-double v7, v2, v9
    if-lez v7, :L1
  .line 483
    new-instance v7, Landroid/graphics/RectF;
    sub-double/2addr v2, v9
    double-to-float v2, v2
    invoke-direct { v7, v13, v13, v2, v13 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 484
    iget-object v2, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v2, v1 }, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V
  .line 485
    iget-object v2, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    iget v3, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->startX:F
    iget v13, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->startY:F
    invoke-virtual { v2, v3, v13 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 486
    iget-object v2, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->getStartAngle()F
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/graphics/Matrix;->preRotate(F)Z
  .line 487
    iget-object v2, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    move-object/from16 v13, p2
    invoke-virtual { v13, v12, v2, v7, v11 }, Lcom/google/android/material/shadow/ShadowRenderer;->drawEdgeShadow(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Landroid/graphics/RectF;I)V
    goto :L2
  :L1
    move-object/from16 v13, p2
  :L2
  .line 490
    new-instance v7, Landroid/graphics/RectF;
    const/high16 v2, 16384
    mul-float/2addr v2, v4
    const/4 v3, 0
    invoke-direct { v7, v3, v3, v2, v2 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 491
    iget-object v3, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v3, v1 }, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V
  .line 492
    iget-object v3, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    iget-object v11, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v11 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$000(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v11
    iget-object v12, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v12 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$100(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v12
    invoke-virtual { v3, v11, v12 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 493
    iget-object v3, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->getStartAngle()F
    move-result v11
    invoke-virtual { v3, v11 }, Landroid/graphics/Matrix;->preRotate(F)Z
  .line 494
    iget-object v3, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    neg-double v11, v9
    sub-double/2addr v11, v5
    double-to-float v11, v11
    const/high16 v12, -16384
    mul-float/2addr v12, v4
    invoke-virtual { v3, v11, v12 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 495
    iget-object v11, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    float-to-int v12, v4
    add-double/2addr v5, v9
    double-to-float v3, v5
    const/4 v4, 2
    new-array v6, v4, [F
    const/4 v4, 0
    aput v3, v6, v4
    const/4 v3, 1
    aput v2, v6, v3
    const/high16 v16, 17377
    move-object/from16 v2, p2
    move-object/from16 v3, p4
    move-object v4, v11
    move-object v5, v7
    move-object v11, v6
    move v6, v12
    move/from16 v7, v16
    move-wide v12, v9
    move-object v9, v11
    invoke-virtual/range { v2 .. v9 }, Lcom/google/android/material/shadow/ShadowRenderer;->drawInnerCornerShadow(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Landroid/graphics/RectF;IFF[F)V
    cmpl-double v2, v14, v12
    if-lez v2, :L3
  .line 505
    new-instance v2, Landroid/graphics/RectF;
    sub-double/2addr v14, v12
    double-to-float v3, v14
    const/4 v4, 0
    invoke-direct { v2, v4, v4, v3, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 506
    iget-object v3, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v3, v1 }, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V
  .line 507
    iget-object v1, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    iget-object v3, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v3 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$000(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v3
    iget-object v4, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v4 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$100(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v4
    invoke-virtual { v1, v3, v4 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 508
    iget-object v1, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->getEndAngle()F
    move-result v3
    invoke-virtual { v1, v3 }, Landroid/graphics/Matrix;->preRotate(F)Z
  .line 509
    iget-object v1, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    double-to-float v3, v12
    const/4 v4, 0
    invoke-virtual { v1, v3, v4 }, Landroid/graphics/Matrix;->preTranslate(FF)Z
  .line 510
    iget-object v1, v0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->renderMatrix:Landroid/graphics/Matrix;
    move-object/from16 v3, p2
    move/from16 v4, p3
    move-object/from16 v5, p4
    invoke-virtual { v3, v5, v1, v2, v4 }, Lcom/google/android/material/shadow/ShadowRenderer;->drawEdgeShadow(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Landroid/graphics/RectF;I)V
  :L3
    return-void
.end method

.method getEndAngle()F
  .registers 4
  .line 519
    iget-object v0, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation2:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
  .line 520
    invoke-static { v0 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$100(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v1 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$100(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v1
    sub-float/2addr v0, v1
    iget-object v1, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation2:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v1 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$000(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v2 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$000(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v2
    sub-float/2addr v1, v2
    div-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->atan(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v0
    double-to-float v0, v0
    return v0
.end method

.method getStartAngle()F
  .registers 4
  .line 515
    iget-object v0, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v0 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$100(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v0
    iget v1, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->startY:F
    sub-float/2addr v0, v1
    iget-object v1, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->operation1:Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-static { v1 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$000(Lcom/google/android/material/shape/ShapePath$PathLineOperation;)F
    move-result v1
    iget v2, p0, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->startX:F
    sub-float/2addr v1, v2
    div-float/2addr v0, v1
    float-to-double v0, v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->atan(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v0
    double-to-float v0, v0
    return v0
.end method

.method getSweepAngle()F
  .registers 4
  .line 529
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->getEndAngle()F
    move-result v0
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->getStartAngle()F
    move-result v1
    sub-float/2addr v0, v1
    const/high16 v1, 17332
    add-float/2addr v0, v1
    rem-float/2addr v0, v1
    const/high16 v2, 17204
    cmpg-float v2, v0, v2
    if-gtz v2, :L0
    return v0
  :L0
    sub-float/2addr v0, v1
    return v0
.end method
