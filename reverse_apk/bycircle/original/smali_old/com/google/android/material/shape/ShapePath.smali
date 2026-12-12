.class public Lcom/google/android/material/shape/ShapePath;
.super Ljava/lang/Object;
.source "ShapePath.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/shape/ShapePath$PathLineOperation;,
    Lcom/google/android/material/shape/ShapePath$LineShadowOperation;,
    Lcom/google/android/material/shape/ShapePath$ShadowCompatOperation;,
    Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;,
    Lcom/google/android/material/shape/ShapePath$PathQuadOperation;,
    Lcom/google/android/material/shape/ShapePath$PathCubicOperation;,
    Lcom/google/android/material/shape/ShapePath$PathArcOperation;,
    Lcom/google/android/material/shape/ShapePath$ArcShadowOperation;,
    Lcom/google/android/material/shape/ShapePath$PathOperation;
  }
.end annotation

.field protected final static ANGLE_LEFT:F = 180.0F

.field private final static ANGLE_UP:F = 270.0F

.field private containsIncompatibleShadowOp:Z

.field public currentShadowAngle:F
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public endShadowAngle:F
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public endX:F
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public endY:F
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field private final operations:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/android/material/shape/ShapePath$PathOperation;",
      ">;"
    }
  .end annotation
.end field

.field private final shadowCompatOperations:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/android/material/shape/ShapePath$ShadowCompatOperation;",
      ">;"
    }
  .end annotation
.end field

.field public startX:F
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public startY:F
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 94
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 90
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
  .line 91
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/shape/ShapePath;->shadowCompatOperations:Ljava/util/List;
    const/4 v0, 0
  .line 95
    invoke-virtual { p0, v0, v0 }, Lcom/google/android/material/shape/ShapePath;->reset(FF)V
    return-void
.end method

.method public constructor <init>(FF)V
  .registers 4
  .line 98
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 90
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
  .line 91
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/shape/ShapePath;->shadowCompatOperations:Ljava/util/List;
  .line 99
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/shape/ShapePath;->reset(FF)V
    return-void
.end method

.method private addConnectingShadowIfNecessary(F)V
  .registers 8
  .line 331
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapePath;->getCurrentShadowAngle()F
    move-result v0
    cmpl-float v0, v0, p1
    if-nez v0, :L0
    return-void
  :L0
  .line 335
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapePath;->getCurrentShadowAngle()F
    move-result v0
    sub-float v0, p1, v0
    const/high16 v1, 17332
    add-float/2addr v0, v1
    rem-float/2addr v0, v1
    const/high16 v1, 17204
    cmpl-float v1, v0, v1
    if-lez v1, :L1
    return-void
  :L1
  .line 340
    new-instance v1, Lcom/google/android/material/shape/ShapePath$PathArcOperation;
  .line 341
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndX()F
    move-result v2
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndY()F
    move-result v3
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndX()F
    move-result v4
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndY()F
    move-result v5
    invoke-direct { v1, v2, v3, v4, v5 }, Lcom/google/android/material/shape/ShapePath$PathArcOperation;-><init>(FFFF)V
  .line 342
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapePath;->getCurrentShadowAngle()F
    move-result v2
    invoke-static { v1, v2 }, Lcom/google/android/material/shape/ShapePath$PathArcOperation;->access$600(Lcom/google/android/material/shape/ShapePath$PathArcOperation;F)V
  .line 343
    invoke-static { v1, v0 }, Lcom/google/android/material/shape/ShapePath$PathArcOperation;->access$700(Lcom/google/android/material/shape/ShapePath$PathArcOperation;F)V
  .line 344
    iget-object v0, p0, Lcom/google/android/material/shape/ShapePath;->shadowCompatOperations:Ljava/util/List;
    new-instance v2, Lcom/google/android/material/shape/ShapePath$ArcShadowOperation;
    invoke-direct { v2, v1 }, Lcom/google/android/material/shape/ShapePath$ArcShadowOperation;-><init>(Lcom/google/android/material/shape/ShapePath$PathArcOperation;)V
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 345
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/ShapePath;->setCurrentShadowAngle(F)V
    return-void
.end method

.method private addShadowCompatOperation(Lcom/google/android/material/shape/ShapePath$ShadowCompatOperation;FF)V
  .registers 4
  .line 313
    invoke-direct { p0, p2 }, Lcom/google/android/material/shape/ShapePath;->addConnectingShadowIfNecessary(F)V
  .line 314
    iget-object p2, p0, Lcom/google/android/material/shape/ShapePath;->shadowCompatOperations:Ljava/util/List;
    invoke-interface { p2, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 315
    invoke-direct { p0, p3 }, Lcom/google/android/material/shape/ShapePath;->setCurrentShadowAngle(F)V
    return-void
.end method

.method private getCurrentShadowAngle()F
  .registers 2
  .line 365
    iget v0, p0, Lcom/google/android/material/shape/ShapePath;->currentShadowAngle:F
    return v0
.end method

.method private getEndShadowAngle()F
  .registers 2
  .line 369
    iget v0, p0, Lcom/google/android/material/shape/ShapePath;->endShadowAngle:F
    return v0
.end method

.method private setCurrentShadowAngle(F)V
  .registers 2
  .line 389
    iput p1, p0, Lcom/google/android/material/shape/ShapePath;->currentShadowAngle:F
    return-void
.end method

.method private setEndShadowAngle(F)V
  .registers 2
  .line 393
    iput p1, p0, Lcom/google/android/material/shape/ShapePath;->endShadowAngle:F
    return-void
.end method

.method private setEndX(F)V
  .registers 2
  .line 381
    iput p1, p0, Lcom/google/android/material/shape/ShapePath;->endX:F
    return-void
.end method

.method private setEndY(F)V
  .registers 2
  .line 385
    iput p1, p0, Lcom/google/android/material/shape/ShapePath;->endY:F
    return-void
.end method

.method private setStartX(F)V
  .registers 2
  .line 373
    iput p1, p0, Lcom/google/android/material/shape/ShapePath;->startX:F
    return-void
.end method

.method private setStartY(F)V
  .registers 2
  .line 377
    iput p1, p0, Lcom/google/android/material/shape/ShapePath;->startY:F
    return-void
.end method

.method public addArc(FFFFFF)V
  .registers 11
  .line 249
    new-instance v0, Lcom/google/android/material/shape/ShapePath$PathArcOperation;
    invoke-direct { v0, p1, p2, p3, p4 }, Lcom/google/android/material/shape/ShapePath$PathArcOperation;-><init>(FFFF)V
  .line 250
    invoke-static { v0, p5 }, Lcom/google/android/material/shape/ShapePath$PathArcOperation;->access$600(Lcom/google/android/material/shape/ShapePath$PathArcOperation;F)V
  .line 251
    invoke-static { v0, p6 }, Lcom/google/android/material/shape/ShapePath$PathArcOperation;->access$700(Lcom/google/android/material/shape/ShapePath$PathArcOperation;F)V
  .line 252
    iget-object v1, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 254
    new-instance v1, Lcom/google/android/material/shape/ShapePath$ArcShadowOperation;
    invoke-direct { v1, v0 }, Lcom/google/android/material/shape/ShapePath$ArcShadowOperation;-><init>(Lcom/google/android/material/shape/ShapePath$PathArcOperation;)V
    add-float v0, p5, p6
    const/4 v2, 0
    cmpg-float p6, p6, v2
    if-gez p6, :L0
    const/4 p6, 1
    goto :L1
  :L0
    const/4 p6, 0
  :L1
    const/high16 v2, 17332
    const/high16 v3, 17204
    if-eqz p6, :L2
    add-float/2addr p5, v3
    rem-float/2addr p5, v2
  :L2
    if-eqz p6, :L3
    add-float/2addr v3, v0
    rem-float/2addr v3, v2
    goto :L4
  :L3
    move v3, v0
  :L4
  .line 260
    invoke-direct { p0, v1, p5, v3 }, Lcom/google/android/material/shape/ShapePath;->addShadowCompatOperation(Lcom/google/android/material/shape/ShapePath$ShadowCompatOperation;FF)V
    add-float p5, p1, p3
    const/high16 p6, 16128
    mul-float/2addr p5, p6
    sub-float/2addr p3, p1
    const/high16 p1, 16384
    div-float/2addr p3, p1
    float-to-double v0, v0
  .line 267
    invoke-static { v0, v1 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v2
    double-to-float v2, v2
    mul-float/2addr p3, v2
    add-float/2addr p5, p3
  .line 265
    invoke-direct { p0, p5 }, Lcom/google/android/material/shape/ShapePath;->setEndX(F)V
    add-float p3, p2, p4
    mul-float/2addr p3, p6
    sub-float/2addr p4, p2
    div-float/2addr p4, p1
  .line 270
    invoke-static { v0, v1 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide p1
    invoke-static { p1, p2 }, Ljava/lang/Math;->sin(D)D
    move-result-wide p1
    double-to-float p1, p1
    mul-float/2addr p4, p1
    add-float/2addr p3, p4
  .line 268
    invoke-direct { p0, p3 }, Lcom/google/android/material/shape/ShapePath;->setEndY(F)V
    return-void
.end method

.method public applyToPath(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
  .registers 6
  .line 280
    iget-object v0, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 281
    iget-object v2, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/shape/ShapePath$PathOperation;
  .line 282
    invoke-virtual { v2, p1, p2 }, Lcom/google/android/material/shape/ShapePath$PathOperation;->applyToPath(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method containsIncompatibleShadowOp()Z
  .registers 2
  .line 323
    iget-boolean v0, p0, Lcom/google/android/material/shape/ShapePath;->containsIncompatibleShadowOp:Z
    return v0
.end method

.method createShadowCompatOperation(Landroid/graphics/Matrix;)Lcom/google/android/material/shape/ShapePath$ShadowCompatOperation;
  .registers 4
  .line 293
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndShadowAngle()F
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/shape/ShapePath;->addConnectingShadowIfNecessary(F)V
  .line 294
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0, p1 }, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V
  .line 295
    new-instance p1, Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/google/android/material/shape/ShapePath;->shadowCompatOperations:Ljava/util/List;
    invoke-direct { p1, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 296
    new-instance v1, Lcom/google/android/material/shape/ShapePath$1;
    invoke-direct { v1, p0, p1, v0 }, Lcom/google/android/material/shape/ShapePath$1;-><init>(Lcom/google/android/material/shape/ShapePath;Ljava/util/List;Landroid/graphics/Matrix;)V
    return-object v1
.end method

.method public cubicToPoint(FFFFFF)V
  .registers 15
  .line 227
    new-instance v7, Lcom/google/android/material/shape/ShapePath$PathCubicOperation;
    move-object v0, v7
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    move v5, p5
    move v6, p6
    invoke-direct/range { v0 .. v6 }, Lcom/google/android/material/shape/ShapePath$PathCubicOperation;-><init>(FFFFFF)V
  .line 229
    iget-object p1, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
    invoke-interface { p1, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 p1, 1
  .line 231
    iput-boolean p1, p0, Lcom/google/android/material/shape/ShapePath;->containsIncompatibleShadowOp:Z
  .line 233
    invoke-direct { p0, p5 }, Lcom/google/android/material/shape/ShapePath;->setEndX(F)V
  .line 234
    invoke-direct { p0, p6 }, Lcom/google/android/material/shape/ShapePath;->setEndY(F)V
    return-void
.end method

.method getEndX()F
  .registers 2
  .line 357
    iget v0, p0, Lcom/google/android/material/shape/ShapePath;->endX:F
    return v0
.end method

.method getEndY()F
  .registers 2
  .line 361
    iget v0, p0, Lcom/google/android/material/shape/ShapePath;->endY:F
    return v0
.end method

.method getStartX()F
  .registers 2
  .line 349
    iget v0, p0, Lcom/google/android/material/shape/ShapePath;->startX:F
    return v0
.end method

.method getStartY()F
  .registers 2
  .line 353
    iget v0, p0, Lcom/google/android/material/shape/ShapePath;->startY:F
    return v0
.end method

.method public lineTo(FF)V
  .registers 7
  .line 130
    new-instance v0, Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-direct { v0 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;-><init>()V
  .line 131
    invoke-static { v0, p1 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$002(Lcom/google/android/material/shape/ShapePath$PathLineOperation;F)F
  .line 132
    invoke-static { v0, p2 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$102(Lcom/google/android/material/shape/ShapePath$PathLineOperation;F)F
  .line 133
    iget-object v1, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 136
    new-instance v1, Lcom/google/android/material/shape/ShapePath$LineShadowOperation;
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndX()F
    move-result v2
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndY()F
    move-result v3
    invoke-direct { v1, v0, v2, v3 }, Lcom/google/android/material/shape/ShapePath$LineShadowOperation;-><init>(Lcom/google/android/material/shape/ShapePath$PathLineOperation;FF)V
  .line 140
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapePath$LineShadowOperation;->getAngle()F
    move-result v0
    const/high16 v2, 17287
    add-float/2addr v0, v2
  .line 141
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapePath$LineShadowOperation;->getAngle()F
    move-result v3
    add-float/2addr v3, v2
  .line 138
    invoke-direct { p0, v1, v0, v3 }, Lcom/google/android/material/shape/ShapePath;->addShadowCompatOperation(Lcom/google/android/material/shape/ShapePath$ShadowCompatOperation;FF)V
  .line 143
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/ShapePath;->setEndX(F)V
  .line 144
    invoke-direct { p0, p2 }, Lcom/google/android/material/shape/ShapePath;->setEndY(F)V
    return-void
.end method

.method public lineTo(FFFF)V
  .registers 10
  .line 153
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndX()F
    move-result v0
    sub-float v0, p1, v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    const v1, 981668463
    cmpg-float v0, v0, v1
    if-gez v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndY()F
    move-result v0
    sub-float v0, p2, v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpg-float v0, v0, v1
    if-ltz v0, :L1
  :L0
    sub-float v0, p1, p3
  .line 154
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpg-float v0, v0, v1
    if-gez v0, :L2
    sub-float v0, p2, p4
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpg-float v0, v0, v1
    if-gez v0, :L2
  :L1
  .line 155
    invoke-virtual { p0, p3, p4 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
    return-void
  :L2
  .line 158
    new-instance v0, Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-direct { v0 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;-><init>()V
  .line 159
    invoke-static { v0, p1 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$002(Lcom/google/android/material/shape/ShapePath$PathLineOperation;F)F
  .line 160
    invoke-static { v0, p2 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$102(Lcom/google/android/material/shape/ShapePath$PathLineOperation;F)F
  .line 161
    iget-object v1, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 162
    new-instance v1, Lcom/google/android/material/shape/ShapePath$PathLineOperation;
    invoke-direct { v1 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;-><init>()V
  .line 163
    invoke-static { v1, p3 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$002(Lcom/google/android/material/shape/ShapePath$PathLineOperation;F)F
  .line 164
    invoke-static { v1, p4 }, Lcom/google/android/material/shape/ShapePath$PathLineOperation;->access$102(Lcom/google/android/material/shape/ShapePath$PathLineOperation;F)F
  .line 165
    iget-object v2, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
    invoke-interface { v2, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 168
    new-instance v2, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;
  .line 169
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndX()F
    move-result v3
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapePath;->getEndY()F
    move-result v4
    invoke-direct { v2, v0, v1, v3, v4 }, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;-><init>(Lcom/google/android/material/shape/ShapePath$PathLineOperation;Lcom/google/android/material/shape/ShapePath$PathLineOperation;FF)V
  .line 171
    invoke-virtual { v2 }, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->getSweepAngle()F
    move-result v0
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-lez v0, :L3
  .line 173
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
  .line 174
    invoke-virtual { p0, p3, p4 }, Lcom/google/android/material/shape/ShapePath;->lineTo(FF)V
    return-void
  :L3
  .line 180
    invoke-virtual { v2 }, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->getStartAngle()F
    move-result p1
    const/high16 p2, 17287
    add-float/2addr p1, p2
  .line 181
    invoke-virtual { v2 }, Lcom/google/android/material/shape/ShapePath$InnerCornerShadowOperation;->getEndAngle()F
    move-result v0
    add-float/2addr v0, p2
  .line 178
    invoke-direct { p0, v2, p1, v0 }, Lcom/google/android/material/shape/ShapePath;->addShadowCompatOperation(Lcom/google/android/material/shape/ShapePath$ShadowCompatOperation;FF)V
  .line 183
    invoke-direct { p0, p3 }, Lcom/google/android/material/shape/ShapePath;->setEndX(F)V
  .line 184
    invoke-direct { p0, p4 }, Lcom/google/android/material/shape/ShapePath;->setEndY(F)V
    return-void
.end method

.method public quadToPoint(FFFF)V
  .registers 6
  .line 199
    new-instance v0, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;
    invoke-direct { v0 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;-><init>()V
  .line 200
    invoke-static { v0, p1 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->access$200(Lcom/google/android/material/shape/ShapePath$PathQuadOperation;F)V
  .line 201
    invoke-static { v0, p2 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->access$300(Lcom/google/android/material/shape/ShapePath$PathQuadOperation;F)V
  .line 202
    invoke-static { v0, p3 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->access$400(Lcom/google/android/material/shape/ShapePath$PathQuadOperation;F)V
  .line 203
    invoke-static { v0, p4 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->access$500(Lcom/google/android/material/shape/ShapePath$PathQuadOperation;F)V
  .line 204
    iget-object p1, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
    invoke-interface { p1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 p1, 1
  .line 206
    iput-boolean p1, p0, Lcom/google/android/material/shape/ShapePath;->containsIncompatibleShadowOp:Z
  .line 208
    invoke-direct { p0, p3 }, Lcom/google/android/material/shape/ShapePath;->setEndX(F)V
  .line 209
    invoke-direct { p0, p4 }, Lcom/google/android/material/shape/ShapePath;->setEndY(F)V
    return-void
.end method

.method public reset(FF)V
  .registers 5
    const/high16 v0, 17287
    const/4 v1, 0
  .line 107
    invoke-virtual { p0, p1, p2, v0, v1 }, Lcom/google/android/material/shape/ShapePath;->reset(FFFF)V
    return-void
.end method

.method public reset(FFFF)V
  .registers 5
  .line 112
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/ShapePath;->setStartX(F)V
  .line 113
    invoke-direct { p0, p2 }, Lcom/google/android/material/shape/ShapePath;->setStartY(F)V
  .line 114
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/ShapePath;->setEndX(F)V
  .line 115
    invoke-direct { p0, p2 }, Lcom/google/android/material/shape/ShapePath;->setEndY(F)V
  .line 116
    invoke-direct { p0, p3 }, Lcom/google/android/material/shape/ShapePath;->setCurrentShadowAngle(F)V
    add-float/2addr p3, p4
    const/high16 p1, 17332
    rem-float/2addr p3, p1
  .line 117
    invoke-direct { p0, p3 }, Lcom/google/android/material/shape/ShapePath;->setEndShadowAngle(F)V
  .line 118
    iget-object p1, p0, Lcom/google/android/material/shape/ShapePath;->operations:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->clear()V
  .line 119
    iget-object p1, p0, Lcom/google/android/material/shape/ShapePath;->shadowCompatOperations:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->clear()V
    const/4 p1, 0
  .line 120
    iput-boolean p1, p0, Lcom/google/android/material/shape/ShapePath;->containsIncompatibleShadowOp:Z
    return-void
.end method
