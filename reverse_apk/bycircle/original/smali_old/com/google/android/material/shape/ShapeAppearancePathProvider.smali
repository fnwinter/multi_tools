.class public Lcom/google/android/material/shape/ShapeAppearancePathProvider;
.super Ljava/lang/Object;
.source "ShapeAppearancePathProvider.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/shape/ShapeAppearancePathProvider$Lazy;,
    Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;,
    Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;
  }
.end annotation

.field protected final static BOTTOM_LEFT_CORNER_INDEX:I = 2

.field protected final static BOTTOM_RIGHT_CORNER_INDEX:I = 1

.field protected final static TOP_LEFT_CORNER_INDEX:I = 3

.field protected final static TOP_RIGHT_CORNER_INDEX:I

.field private final boundsPath:Landroid/graphics/Path;

.field private final cornerPath:Landroid/graphics/Path;

.field private final cornerPaths:[Lcom/google/android/material/shape/ShapePath;

.field private final cornerTransforms:[Landroid/graphics/Matrix;

.field private edgeIntersectionCheckEnabled:Z

.field private final edgePath:Landroid/graphics/Path;

.field private final edgeTransforms:[Landroid/graphics/Matrix;

.field private final overlappedEdgePath:Landroid/graphics/Path;

.field private final pointF:Landroid/graphics/PointF;

.field private final scratch:[F

.field private final scratch2:[F

.field private final shapePath:Lcom/google/android/material/shape/ShapePath;

.method public constructor <init>()V
  .registers 5
  .line 76
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 4
  .line 60
    new-array v1, v0, [Lcom/google/android/material/shape/ShapePath;
    iput-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
  .line 61
    new-array v1, v0, [Landroid/graphics/Matrix;
    iput-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
  .line 62
    new-array v1, v0, [Landroid/graphics/Matrix;
    iput-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeTransforms:[Landroid/graphics/Matrix;
  .line 65
    new-instance v1, Landroid/graphics/PointF;
    invoke-direct { v1 }, Landroid/graphics/PointF;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->pointF:Landroid/graphics/PointF;
  .line 66
    new-instance v1, Landroid/graphics/Path;
    invoke-direct { v1 }, Landroid/graphics/Path;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->overlappedEdgePath:Landroid/graphics/Path;
  .line 67
    new-instance v1, Landroid/graphics/Path;
    invoke-direct { v1 }, Landroid/graphics/Path;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->boundsPath:Landroid/graphics/Path;
  .line 68
    new-instance v1, Lcom/google/android/material/shape/ShapePath;
    invoke-direct { v1 }, Lcom/google/android/material/shape/ShapePath;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->shapePath:Lcom/google/android/material/shape/ShapePath;
    const/4 v1, 2
  .line 69
    new-array v2, v1, [F
    iput-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
  .line 70
    new-array v1, v1, [F
    iput-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch2:[F
  .line 71
    new-instance v1, Landroid/graphics/Path;
    invoke-direct { v1 }, Landroid/graphics/Path;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgePath:Landroid/graphics/Path;
  .line 72
    new-instance v1, Landroid/graphics/Path;
    invoke-direct { v1 }, Landroid/graphics/Path;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPath:Landroid/graphics/Path;
    const/4 v1, 1
  .line 74
    iput-boolean v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeIntersectionCheckEnabled:Z
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 78
    iget-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    new-instance v3, Lcom/google/android/material/shape/ShapePath;
    invoke-direct { v3 }, Lcom/google/android/material/shape/ShapePath;-><init>()V
    aput-object v3, v2, v1
  .line 79
    iget-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    new-instance v3, Landroid/graphics/Matrix;
    invoke-direct { v3 }, Landroid/graphics/Matrix;-><init>()V
    aput-object v3, v2, v1
  .line 80
    iget-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeTransforms:[Landroid/graphics/Matrix;
    new-instance v3, Landroid/graphics/Matrix;
    invoke-direct { v3 }, Landroid/graphics/Matrix;-><init>()V
    aput-object v3, v2, v1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method private angleOfEdge(I)F
  .registers 2
    add-int/lit8 p1, p1, 1
  .line 362
    rem-int/lit8 p1, p1, 4
    mul-int/lit8 p1, p1, 90
    int-to-float p1, p1
    return p1
.end method

.method private appendCornerPath(Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;I)V
  .registers 7
  .line 209
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v1, v1, p2
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapePath;->getStartX()F
    move-result v1
    const/4 v2, 0
    aput v1, v0, v2
  .line 210
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v1, v1, p2
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapePath;->getStartY()F
    move-result v1
    const/4 v3, 1
    aput v1, v0, v3
  .line 211
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object v0, v0, p2
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->mapPoints([F)V
    if-nez p2, :L0
  .line 213
    iget-object v0, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->path:Landroid/graphics/Path;
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    aget v2, v1, v2
    aget v1, v1, v3
    invoke-virtual { v0, v2, v1 }, Landroid/graphics/Path;->moveTo(FF)V
    goto :L1
  :L0
  .line 215
    iget-object v0, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->path:Landroid/graphics/Path;
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    aget v2, v1, v2
    aget v1, v1, v3
    invoke-virtual { v0, v2, v1 }, Landroid/graphics/Path;->lineTo(FF)V
  :L1
  .line 217
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v0, v0, p2
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object v1, v1, p2
    iget-object v2, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->path:Landroid/graphics/Path;
    invoke-virtual { v0, v1, v2 }, Lcom/google/android/material/shape/ShapePath;->applyToPath(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
  .line 218
    iget-object v0, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->pathListener:Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;
    if-eqz v0, :L2
  .line 219
    iget-object p1, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->pathListener:Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v0, v0, p2
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object v1, v1, p2
    invoke-interface { p1, v0, v1, p2 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;->onCornerPathCreated(Lcom/google/android/material/shape/ShapePath;Landroid/graphics/Matrix;I)V
  :L2
    return-void
.end method

.method private appendEdgePath(Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;I)V
  .registers 11
    add-int/lit8 v0, p2, 1
  .line 224
    rem-int/lit8 v0, v0, 4
  .line 225
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    iget-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v2, v2, p2
    invoke-virtual { v2 }, Lcom/google/android/material/shape/ShapePath;->getEndX()F
    move-result v2
    const/4 v3, 0
    aput v2, v1, v3
  .line 226
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    iget-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v2, v2, p2
    invoke-virtual { v2 }, Lcom/google/android/material/shape/ShapePath;->getEndY()F
    move-result v2
    const/4 v4, 1
    aput v2, v1, v4
  .line 227
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object v1, v1, p2
    iget-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    invoke-virtual { v1, v2 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 229
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch2:[F
    iget-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v2, v2, v0
    invoke-virtual { v2 }, Lcom/google/android/material/shape/ShapePath;->getStartX()F
    move-result v2
    aput v2, v1, v3
  .line 230
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch2:[F
    iget-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v2, v2, v0
    invoke-virtual { v2 }, Lcom/google/android/material/shape/ShapePath;->getStartY()F
    move-result v2
    aput v2, v1, v4
  .line 231
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object v1, v1, v0
    iget-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch2:[F
    invoke-virtual { v1, v2 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 233
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    aget v2, v1, v3
    iget-object v5, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch2:[F
    aget v6, v5, v3
    sub-float/2addr v2, v6
    float-to-double v6, v2
    aget v1, v1, v4
    aget v2, v5, v4
    sub-float/2addr v1, v2
    float-to-double v1, v1
    invoke-static { v6, v7, v1, v2 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v1
    double-to-float v1, v1
    const v2, 981668463
    sub-float/2addr v1, v2
    const/4 v2, 0
  .line 235
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
  .line 236
    iget-object v5, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->bounds:Landroid/graphics/RectF;
    invoke-direct { p0, v5, p2 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->getEdgeCenterForIndex(Landroid/graphics/RectF;I)F
    move-result v5
  .line 237
    iget-object v6, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->shapePath:Lcom/google/android/material/shape/ShapePath;
    invoke-virtual { v6, v2, v2 }, Lcom/google/android/material/shape/ShapePath;->reset(FF)V
  .line 238
    iget-object v2, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-direct { p0, p2, v2 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->getEdgeTreatmentForIndex(ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/EdgeTreatment;
    move-result-object v2
  .line 239
    iget v6, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->interpolation:F
    iget-object v7, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->shapePath:Lcom/google/android/material/shape/ShapePath;
    invoke-virtual { v2, v1, v5, v6, v7 }, Lcom/google/android/material/shape/EdgeTreatment;->getEdgePath(FFFLcom/google/android/material/shape/ShapePath;)V
  .line 240
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgePath:Landroid/graphics/Path;
    invoke-virtual { v1 }, Landroid/graphics/Path;->reset()V
  .line 241
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->shapePath:Lcom/google/android/material/shape/ShapePath;
    iget-object v5, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeTransforms:[Landroid/graphics/Matrix;
    aget-object v5, v5, p2
    iget-object v6, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgePath:Landroid/graphics/Path;
    invoke-virtual { v1, v5, v6 }, Lcom/google/android/material/shape/ShapePath;->applyToPath(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
  .line 243
    iget-boolean v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeIntersectionCheckEnabled:Z
    if-eqz v1, :L1
  .line 244
    invoke-virtual { v2 }, Lcom/google/android/material/shape/EdgeTreatment;->forceIntersection()Z
    move-result v1
    if-nez v1, :L0
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgePath:Landroid/graphics/Path;
  .line 245
    invoke-direct { p0, v1, p2 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->pathOverlapsCorner(Landroid/graphics/Path;I)Z
    move-result v1
    if-nez v1, :L0
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgePath:Landroid/graphics/Path;
  .line 246
    invoke-direct { p0, v1, v0 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->pathOverlapsCorner(Landroid/graphics/Path;I)Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 250
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgePath:Landroid/graphics/Path;
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->boundsPath:Landroid/graphics/Path;
    sget-object v2, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;
    invoke-virtual { v0, v0, v1, v2 }, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z
  .line 254
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->shapePath:Lcom/google/android/material/shape/ShapePath;
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapePath;->getStartX()F
    move-result v1
    aput v1, v0, v3
  .line 255
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->shapePath:Lcom/google/android/material/shape/ShapePath;
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapePath;->getStartY()F
    move-result v1
    aput v1, v0, v4
  .line 256
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeTransforms:[Landroid/graphics/Matrix;
    aget-object v0, v0, p2
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 257
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->overlappedEdgePath:Landroid/graphics/Path;
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    aget v2, v1, v3
    aget v1, v1, v4
    invoke-virtual { v0, v2, v1 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 260
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->shapePath:Lcom/google/android/material/shape/ShapePath;
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeTransforms:[Landroid/graphics/Matrix;
    aget-object v1, v1, p2
    iget-object v2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->overlappedEdgePath:Landroid/graphics/Path;
    invoke-virtual { v0, v1, v2 }, Lcom/google/android/material/shape/ShapePath;->applyToPath(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
    goto :L2
  :L1
  .line 262
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->shapePath:Lcom/google/android/material/shape/ShapePath;
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeTransforms:[Landroid/graphics/Matrix;
    aget-object v1, v1, p2
    iget-object v2, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->path:Landroid/graphics/Path;
    invoke-virtual { v0, v1, v2 }, Lcom/google/android/material/shape/ShapePath;->applyToPath(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
  :L2
  .line 265
    iget-object v0, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->pathListener:Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;
    if-eqz v0, :L3
  .line 266
    iget-object p1, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->pathListener:Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->shapePath:Lcom/google/android/material/shape/ShapePath;
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeTransforms:[Landroid/graphics/Matrix;
    aget-object v1, v1, p2
    invoke-interface { p1, v0, v1, p2 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;->onEdgePathCreated(Lcom/google/android/material/shape/ShapePath;Landroid/graphics/Matrix;I)V
  :L3
    return-void
.end method

.method private getCoordinatesOfCorner(ILandroid/graphics/RectF;Landroid/graphics/PointF;)V
  .registers 5
    const/4 v0, 1
    if-eq p1, v0, :L2
    const/4 v0, 2
    if-eq p1, v0, :L1
    const/4 v0, 3
    if-eq p1, v0, :L0
  .line 356
    iget p1, p2, Landroid/graphics/RectF;->right:F
    iget p2, p2, Landroid/graphics/RectF;->top:F
    invoke-virtual { p3, p1, p2 }, Landroid/graphics/PointF;->set(FF)V
    goto :L3
  :L0
  .line 352
    iget p1, p2, Landroid/graphics/RectF;->left:F
    iget p2, p2, Landroid/graphics/RectF;->top:F
    invoke-virtual { p3, p1, p2 }, Landroid/graphics/PointF;->set(FF)V
    goto :L3
  :L1
  .line 349
    iget p1, p2, Landroid/graphics/RectF;->left:F
    iget p2, p2, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { p3, p1, p2 }, Landroid/graphics/PointF;->set(FF)V
    goto :L3
  :L2
  .line 346
    iget p1, p2, Landroid/graphics/RectF;->right:F
    iget p2, p2, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { p3, p1, p2 }, Landroid/graphics/PointF;->set(FF)V
  :L3
    return-void
.end method

.method private getCornerTreatmentForIndex(ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/CornerTreatment;
  .registers 4
    const/4 v0, 1
    if-eq p1, v0, :L2
    const/4 v0, 2
    if-eq p1, v0, :L1
    const/4 v0, 3
    if-eq p1, v0, :L0
  .line 309
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopRightCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object p1
    return-object p1
  :L0
  .line 306
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopLeftCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object p1
    return-object p1
  :L1
  .line 304
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomLeftCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object p1
    return-object p1
  :L2
  .line 302
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomRightCorner()Lcom/google/android/material/shape/CornerTreatment;
    move-result-object p1
    return-object p1
.end method

.method private getEdgeCenterForIndex(Landroid/graphics/RectF;I)F
  .registers 7
  .line 284
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v1, v1, p2
    iget v1, v1, Lcom/google/android/material/shape/ShapePath;->endX:F
    const/4 v2, 0
    aput v1, v0, v2
  .line 285
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v1, v1, p2
    iget v1, v1, Lcom/google/android/material/shape/ShapePath;->endY:F
    const/4 v3, 1
    aput v1, v0, v3
  .line 286
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object v0, v0, p2
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->mapPoints([F)V
    if-eq p2, v3, :L0
    const/4 v0, 3
    if-eq p2, v0, :L0
  .line 294
    invoke-virtual { p1 }, Landroid/graphics/RectF;->centerY()F
    move-result p1
    iget-object p2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    aget p2, p2, v3
    sub-float/2addr p1, p2
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    return p1
  :L0
  .line 290
    invoke-virtual { p1 }, Landroid/graphics/RectF;->centerX()F
    move-result p1
    iget-object p2, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    aget p2, p2, v2
    sub-float/2addr p1, p2
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    return p1
.end method

.method private getEdgeTreatmentForIndex(ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/EdgeTreatment;
  .registers 4
    const/4 v0, 1
    if-eq p1, v0, :L2
    const/4 v0, 2
    if-eq p1, v0, :L1
    const/4 v0, 3
    if-eq p1, v0, :L0
  .line 339
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getRightEdge()Lcom/google/android/material/shape/EdgeTreatment;
    move-result-object p1
    return-object p1
  :L0
  .line 336
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopEdge()Lcom/google/android/material/shape/EdgeTreatment;
    move-result-object p1
    return-object p1
  :L1
  .line 334
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getLeftEdge()Lcom/google/android/material/shape/EdgeTreatment;
    move-result-object p1
    return-object p1
  :L2
  .line 332
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomEdge()Lcom/google/android/material/shape/EdgeTreatment;
    move-result-object p1
    return-object p1
.end method

.method public static getInstance()Lcom/google/android/material/shape/ShapeAppearancePathProvider;
  .registers 1
  .line 89
    sget-object v0, Lcom/google/android/material/shape/ShapeAppearancePathProvider$Lazy;->INSTANCE:Lcom/google/android/material/shape/ShapeAppearancePathProvider;
    return-object v0
.end method

.method private pathOverlapsCorner(Landroid/graphics/Path;I)Z
  .registers 6
  .line 271
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPath:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->reset()V
  .line 272
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v0, v0, p2
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object p2, v1, p2
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPath:Landroid/graphics/Path;
    invoke-virtual { v0, p2, v1 }, Lcom/google/android/material/shape/ShapePath;->applyToPath(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
  .line 274
    new-instance p2, Landroid/graphics/RectF;
    invoke-direct { p2 }, Landroid/graphics/RectF;-><init>()V
    const/4 v0, 1
  .line 275
    invoke-virtual { p1, p2, v0 }, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V
  .line 276
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPath:Landroid/graphics/Path;
    invoke-virtual { v1, p2, v0 }, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V
  .line 277
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPath:Landroid/graphics/Path;
    sget-object v2, Landroid/graphics/Path$Op;->INTERSECT:Landroid/graphics/Path$Op;
    invoke-virtual { p1, v1, v2 }, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z
  .line 278
    invoke-virtual { p1, p2, v0 }, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V
  .line 280
    invoke-virtual { p2 }, Landroid/graphics/RectF;->isEmpty()Z
    move-result p1
    if-eqz p1, :L1
    invoke-virtual { p2 }, Landroid/graphics/RectF;->width()F
    move-result p1
    const/high16 v1, 16256
    cmpl-float p1, p1, v1
    if-lez p1, :L0
    invoke-virtual { p2 }, Landroid/graphics/RectF;->height()F
    move-result p1
    cmpl-float p1, p1, v1
    if-lez p1, :L0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private setCornerPathAndTransform(Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;I[F)V
  .registers 11
    if-nez p3, :L0
  .line 186
    iget-object p3, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { p0, p2, p3 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->getCornerSizeForIndex(ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/CornerSize;
    move-result-object p3
    move-object v6, p3
    goto :L1
  :L0
  .line 187
    new-instance v0, Lcom/google/android/material/shape/ClampedCornerSize;
    aget p3, p3, p2
    invoke-direct { v0, p3 }, Lcom/google/android/material/shape/ClampedCornerSize;-><init>(F)V
    move-object v6, v0
  :L1
  .line 188
    iget-object p3, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-direct { p0, p2, p3 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->getCornerTreatmentForIndex(ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/CornerTreatment;
    move-result-object v1
    iget-object p3, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v2, p3, p2
    iget v4, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->interpolation:F
    iget-object v5, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->bounds:Landroid/graphics/RectF;
    const/high16 v3, 17076
  .line 189
    invoke-virtual/range { v1 .. v6 }, Lcom/google/android/material/shape/CornerTreatment;->getCornerPath(Lcom/google/android/material/shape/ShapePath;FFLandroid/graphics/RectF;Lcom/google/android/material/shape/CornerSize;)V
  .line 191
    invoke-direct { p0, p2 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->angleOfEdge(I)F
    move-result p3
  .line 192
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object v0, v0, p2
    invoke-virtual { v0 }, Landroid/graphics/Matrix;->reset()V
  .line 193
    iget-object p1, p1, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;->bounds:Landroid/graphics/RectF;
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->pointF:Landroid/graphics/PointF;
    invoke-direct { p0, p2, p1, v0 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->getCoordinatesOfCorner(ILandroid/graphics/RectF;Landroid/graphics/PointF;)V
  .line 194
    iget-object p1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object p1, p1, p2
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->pointF:Landroid/graphics/PointF;
    iget v0, v0, Landroid/graphics/PointF;->x:F
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->pointF:Landroid/graphics/PointF;
    iget v1, v1, Landroid/graphics/PointF;->y:F
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 195
    iget-object p1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object p1, p1, p2
    invoke-virtual { p1, p3 }, Landroid/graphics/Matrix;->preRotate(F)Z
    return-void
.end method

.method private setEdgePathAndTransform(I)V
  .registers 7
  .line 199
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v1, v1, p1
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapePath;->getEndX()F
    move-result v1
    const/4 v2, 0
    aput v1, v0, v2
  .line 200
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerPaths:[Lcom/google/android/material/shape/ShapePath;
    aget-object v1, v1, p1
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapePath;->getEndY()F
    move-result v1
    const/4 v3, 1
    aput v1, v0, v3
  .line 201
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->cornerTransforms:[Landroid/graphics/Matrix;
    aget-object v0, v0, p1
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 202
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->angleOfEdge(I)F
    move-result v0
  .line 203
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeTransforms:[Landroid/graphics/Matrix;
    aget-object v1, v1, p1
    invoke-virtual { v1 }, Landroid/graphics/Matrix;->reset()V
  .line 204
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeTransforms:[Landroid/graphics/Matrix;
    aget-object v1, v1, p1
    iget-object v4, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->scratch:[F
    aget v2, v4, v2
    aget v3, v4, v3
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 205
    iget-object v1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeTransforms:[Landroid/graphics/Matrix;
    aget-object p1, v1, p1
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->preRotate(F)Z
    return-void
.end method

.method public calculatePath(Lcom/google/android/material/shape/ShapeAppearanceModel;FLandroid/graphics/RectF;Landroid/graphics/Path;)V
  .registers 11
    const/4 v4, 0
    move-object v0, p0
    move-object v1, p1
    move v2, p2
    move-object v3, p3
    move-object v5, p4
  .line 105
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->calculatePath(Lcom/google/android/material/shape/ShapeAppearanceModel;FLandroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;Landroid/graphics/Path;)V
    return-void
.end method

.method public calculatePath(Lcom/google/android/material/shape/ShapeAppearanceModel;FLandroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;Landroid/graphics/Path;)V
  .registers 13
    const/4 v2, 0
    move-object v0, p0
    move-object v1, p1
    move v3, p2
    move-object v4, p3
    move-object v5, p4
    move-object v6, p5
  .line 125
    invoke-virtual/range { v0 .. v6 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->calculatePath(Lcom/google/android/material/shape/ShapeAppearanceModel;[FFLandroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;Landroid/graphics/Path;)V
    return-void
.end method

.method public calculatePath(Lcom/google/android/material/shape/ShapeAppearanceModel;[FFLandroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;Landroid/graphics/Path;)V
  .registers 15
  .line 153
    invoke-virtual { p6 }, Landroid/graphics/Path;->rewind()V
  .line 154
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->overlappedEdgePath:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->rewind()V
  .line 155
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->boundsPath:Landroid/graphics/Path;
    invoke-virtual { v0 }, Landroid/graphics/Path;->rewind()V
  .line 156
    iget-object v0, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->boundsPath:Landroid/graphics/Path;
    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual { v0, p4, v1 }, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V
  .line 157
    new-instance v0, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;
    move-object v2, v0
    move-object v3, p1
    move v4, p3
    move-object v5, p4
    move-object v6, p5
    move-object v7, p6
    invoke-direct/range { v2 .. v7 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;FLandroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearancePathProvider$PathListener;Landroid/graphics/Path;)V
    const/4 p1, 0
    move p3, p1
  :L0
    const/4 p4, 4
    if-ge p3, p4, :L1
  .line 164
    invoke-direct { p0, v0, p3, p2 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->setCornerPathAndTransform(Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;I[F)V
  .line 165
    invoke-direct { p0, p3 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->setEdgePathAndTransform(I)V
    add-int/lit8 p3, p3, 1
    goto :L0
  :L1
    if-ge p1, p4, :L2
  .line 169
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->appendCornerPath(Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;I)V
  .line 170
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->appendEdgePath(Lcom/google/android/material/shape/ShapeAppearancePathProvider$ShapeAppearancePathSpec;I)V
    add-int/lit8 p1, p1, 1
    goto :L1
  :L2
  .line 173
    invoke-virtual { p6 }, Landroid/graphics/Path;->close()V
  .line 174
    iget-object p1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->overlappedEdgePath:Landroid/graphics/Path;
    invoke-virtual { p1 }, Landroid/graphics/Path;->close()V
  .line 177
    iget-object p1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->overlappedEdgePath:Landroid/graphics/Path;
    invoke-virtual { p1 }, Landroid/graphics/Path;->isEmpty()Z
    move-result p1
    if-nez p1, :L3
  .line 178
    iget-object p1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->overlappedEdgePath:Landroid/graphics/Path;
    sget-object p2, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;
    invoke-virtual { p6, p1, p2 }, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z
  :L3
    return-void
.end method

.method getCornerSizeForIndex(ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/CornerSize;
  .registers 4
    const/4 v0, 1
    if-eq p1, v0, :L2
    const/4 v0, 2
    if-eq p1, v0, :L1
    const/4 v0, 3
    if-eq p1, v0, :L0
  .line 324
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopRightCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object p1
    return-object p1
  :L0
  .line 321
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object p1
    return-object p1
  :L1
  .line 319
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object p1
    return-object p1
  :L2
  .line 317
    invoke-virtual { p2 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getBottomRightCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object p1
    return-object p1
.end method

.method setEdgeIntersectionCheckEnable(Z)V
  .registers 2
  .line 366
    iput-boolean p1, p0, Lcom/google/android/material/shape/ShapeAppearancePathProvider;->edgeIntersectionCheckEnabled:Z
    return-void
.end method
