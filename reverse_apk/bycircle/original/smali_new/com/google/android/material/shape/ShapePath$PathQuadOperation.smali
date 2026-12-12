.class public Lcom/google/android/material/shape/ShapePath$PathQuadOperation;
.super Lcom/google/android/material/shape/ShapePath$PathOperation;
.source "ShapePath.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/shape/ShapePath;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "PathQuadOperation"
.end annotation

.field public controlX:F
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
.end field

.field public controlY:F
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

.method public constructor <init>()V
  .registers 1
  .line 589
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapePath$PathOperation;-><init>()V
    return-void
.end method

.method static synthetic access$200(Lcom/google/android/material/shape/ShapePath$PathQuadOperation;F)V
  .registers 2
  .line 589
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->setControlX(F)V
    return-void
.end method

.method static synthetic access$300(Lcom/google/android/material/shape/ShapePath$PathQuadOperation;F)V
  .registers 2
  .line 589
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->setControlY(F)V
    return-void
.end method

.method static synthetic access$400(Lcom/google/android/material/shape/ShapePath$PathQuadOperation;F)V
  .registers 2
  .line 589
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->setEndX(F)V
    return-void
.end method

.method static synthetic access$500(Lcom/google/android/material/shape/ShapePath$PathQuadOperation;F)V
  .registers 2
  .line 589
    invoke-direct { p0, p1 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->setEndY(F)V
    return-void
.end method

.method private getControlX()F
  .registers 2
  .line 645
    iget v0, p0, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->controlX:F
    return v0
.end method

.method private getControlY()F
  .registers 2
  .line 629
    iget v0, p0, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->controlY:F
    return v0
.end method

.method private getEndX()F
  .registers 2
  .line 621
    iget v0, p0, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->endX:F
    return v0
.end method

.method private getEndY()F
  .registers 2
  .line 637
    iget v0, p0, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->endY:F
    return v0
.end method

.method private setControlX(F)V
  .registers 2
  .line 649
    iput p1, p0, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->controlX:F
    return-void
.end method

.method private setControlY(F)V
  .registers 2
  .line 633
    iput p1, p0, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->controlY:F
    return-void
.end method

.method private setEndX(F)V
  .registers 2
  .line 625
    iput p1, p0, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->endX:F
    return-void
.end method

.method private setEndY(F)V
  .registers 2
  .line 641
    iput p1, p0, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->endY:F
    return-void
.end method

.method public applyToPath(Landroid/graphics/Matrix;Landroid/graphics/Path;)V
  .registers 7
  .line 613
    iget-object v0, p0, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->matrix:Landroid/graphics/Matrix;
  .line 614
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z
  .line 615
    invoke-virtual { p2, v0 }, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V
  .line 616
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->getControlX()F
    move-result v0
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->getControlY()F
    move-result v1
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->getEndX()F
    move-result v2
    invoke-direct { p0 }, Lcom/google/android/material/shape/ShapePath$PathQuadOperation;->getEndY()F
    move-result v3
    invoke-virtual { p2, v0, v1, v2, v3 }, Landroid/graphics/Path;->quadTo(FFFF)V
  .line 617
    invoke-virtual { p2, p1 }, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V
    return-void
.end method
