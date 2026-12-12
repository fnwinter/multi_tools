.class Landroidx/transition/ChangeTransform$Transforms;
.super Ljava/lang/Object;
.source "ChangeTransform.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/transition/ChangeTransform;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Transforms"
.end annotation

.field final mRotationX:F

.field final mRotationY:F

.field final mRotationZ:F

.field final mScaleX:F

.field final mScaleY:F

.field final mTranslationX:F

.field final mTranslationY:F

.field final mTranslationZ:F

.method constructor <init>(Landroid/view/View;)V
  .registers 3
  .line 430
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 431
    invoke-virtual { p1 }, Landroid/view/View;->getTranslationX()F
    move-result v0
    iput v0, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationX:F
  .line 432
    invoke-virtual { p1 }, Landroid/view/View;->getTranslationY()F
    move-result v0
    iput v0, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationY:F
  .line 433
    invoke-static { p1 }, Landroidx/core/view/ViewCompat;->getTranslationZ(Landroid/view/View;)F
    move-result v0
    iput v0, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationZ:F
  .line 434
    invoke-virtual { p1 }, Landroid/view/View;->getScaleX()F
    move-result v0
    iput v0, p0, Landroidx/transition/ChangeTransform$Transforms;->mScaleX:F
  .line 435
    invoke-virtual { p1 }, Landroid/view/View;->getScaleY()F
    move-result v0
    iput v0, p0, Landroidx/transition/ChangeTransform$Transforms;->mScaleY:F
  .line 436
    invoke-virtual { p1 }, Landroid/view/View;->getRotationX()F
    move-result v0
    iput v0, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationX:F
  .line 437
    invoke-virtual { p1 }, Landroid/view/View;->getRotationY()F
    move-result v0
    iput v0, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationY:F
  .line 438
    invoke-virtual { p1 }, Landroid/view/View;->getRotation()F
    move-result p1
    iput p1, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationZ:F
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 5
  .line 448
    instance-of v0, p1, Landroidx/transition/ChangeTransform$Transforms;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 451
    check-cast p1, Landroidx/transition/ChangeTransform$Transforms;
  .line 452
    iget v0, p1, Landroidx/transition/ChangeTransform$Transforms;->mTranslationX:F
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationX:F
    cmpl-float v0, v0, v2
    if-nez v0, :L1
    iget v0, p1, Landroidx/transition/ChangeTransform$Transforms;->mTranslationY:F
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationY:F
    cmpl-float v0, v0, v2
    if-nez v0, :L1
    iget v0, p1, Landroidx/transition/ChangeTransform$Transforms;->mTranslationZ:F
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationZ:F
    cmpl-float v0, v0, v2
    if-nez v0, :L1
    iget v0, p1, Landroidx/transition/ChangeTransform$Transforms;->mScaleX:F
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mScaleX:F
    cmpl-float v0, v0, v2
    if-nez v0, :L1
    iget v0, p1, Landroidx/transition/ChangeTransform$Transforms;->mScaleY:F
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mScaleY:F
    cmpl-float v0, v0, v2
    if-nez v0, :L1
    iget v0, p1, Landroidx/transition/ChangeTransform$Transforms;->mRotationX:F
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationX:F
    cmpl-float v0, v0, v2
    if-nez v0, :L1
    iget v0, p1, Landroidx/transition/ChangeTransform$Transforms;->mRotationY:F
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationY:F
    cmpl-float v0, v0, v2
    if-nez v0, :L1
    iget p1, p1, Landroidx/transition/ChangeTransform$Transforms;->mRotationZ:F
    iget v0, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationZ:F
    cmpl-float p1, p1, v0
    if-nez p1, :L1
    const/4 p1, 1
    return p1
  :L1
    return v1
.end method

.method public hashCode()I
  .registers 6
  .line 464
    iget v0, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationX:F
    const/4 v1, 0
    cmpl-float v2, v0, v1
    const/4 v3, 0
    if-eqz v2, :L0
    invoke-static { v0 }, Ljava/lang/Float;->floatToIntBits(F)I
    move-result v0
    goto :L1
  :L0
    move v0, v3
  :L1
    mul-int/lit8 v0, v0, 31
  .line 465
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationY:F
    cmpl-float v4, v2, v1
    if-eqz v4, :L2
    invoke-static { v2 }, Ljava/lang/Float;->floatToIntBits(F)I
    move-result v2
    goto :L3
  :L2
    move v2, v3
  :L3
    add-int/2addr v0, v2
    mul-int/lit8 v0, v0, 31
  .line 466
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationZ:F
    cmpl-float v4, v2, v1
    if-eqz v4, :L4
    invoke-static { v2 }, Ljava/lang/Float;->floatToIntBits(F)I
    move-result v2
    goto :L5
  :L4
    move v2, v3
  :L5
    add-int/2addr v0, v2
    mul-int/lit8 v0, v0, 31
  .line 467
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mScaleX:F
    cmpl-float v4, v2, v1
    if-eqz v4, :L6
    invoke-static { v2 }, Ljava/lang/Float;->floatToIntBits(F)I
    move-result v2
    goto :L7
  :L6
    move v2, v3
  :L7
    add-int/2addr v0, v2
    mul-int/lit8 v0, v0, 31
  .line 468
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mScaleY:F
    cmpl-float v4, v2, v1
    if-eqz v4, :L8
    invoke-static { v2 }, Ljava/lang/Float;->floatToIntBits(F)I
    move-result v2
    goto :L9
  :L8
    move v2, v3
  :L9
    add-int/2addr v0, v2
    mul-int/lit8 v0, v0, 31
  .line 469
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationX:F
    cmpl-float v4, v2, v1
    if-eqz v4, :L10
    invoke-static { v2 }, Ljava/lang/Float;->floatToIntBits(F)I
    move-result v2
    goto :L11
  :L10
    move v2, v3
  :L11
    add-int/2addr v0, v2
    mul-int/lit8 v0, v0, 31
  .line 470
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationY:F
    cmpl-float v4, v2, v1
    if-eqz v4, :L12
    invoke-static { v2 }, Ljava/lang/Float;->floatToIntBits(F)I
    move-result v2
    goto :L13
  :L12
    move v2, v3
  :L13
    add-int/2addr v0, v2
    mul-int/lit8 v0, v0, 31
  .line 471
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationZ:F
    cmpl-float v1, v2, v1
    if-eqz v1, :L14
    invoke-static { v2 }, Ljava/lang/Float;->floatToIntBits(F)I
    move-result v3
  :L14
    add-int/2addr v0, v3
    return v0
.end method

.method public restore(Landroid/view/View;)V
  .registers 11
  .line 442
    iget v1, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationX:F
    iget v2, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationY:F
    iget v3, p0, Landroidx/transition/ChangeTransform$Transforms;->mTranslationZ:F
    iget v4, p0, Landroidx/transition/ChangeTransform$Transforms;->mScaleX:F
    iget v5, p0, Landroidx/transition/ChangeTransform$Transforms;->mScaleY:F
    iget v6, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationX:F
    iget v7, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationY:F
    iget v8, p0, Landroidx/transition/ChangeTransform$Transforms;->mRotationZ:F
    move-object v0, p1
    invoke-static/range { v0 .. v8 }, Landroidx/transition/ChangeTransform;->setTransforms(Landroid/view/View;FFFFFFFF)V
    return-void
.end method
