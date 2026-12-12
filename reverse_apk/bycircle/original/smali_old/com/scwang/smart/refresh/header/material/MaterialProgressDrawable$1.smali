.class Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;
.super Landroid/view/animation/Animation;
.source "MaterialProgressDrawable.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->setupAnimators()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;

.field final synthetic val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;

.method constructor <init>(Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;)V
  .registers 3
  .line 367
    iput-object p1, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    iput-object p2, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    invoke-direct { p0 }, Landroid/view/animation/Animation;-><init>()V
    return-void
.end method

.method public applyTransformation(FLandroid/view/animation/Transformation;)V
  .registers 12
  .line 370
    iget-object p2, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    iget-boolean p2, p2, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->mFinishing:Z
    if-eqz p2, :L0
  .line 371
    iget-object p2, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    iget-object v0, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    invoke-virtual { p2, p1, v0 }, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->applyFinishTranslation(FLcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;)V
    goto :L3
  :L0
  .line 375
    iget-object p2, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    iget-object v0, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    invoke-virtual { p2, v0 }, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->getMinProgressArc(Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;)F
    move-result p2
  .line 376
    iget-object v0, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    iget v0, v0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;->mStartingEndTrim:F
  .line 377
    iget-object v1, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    iget v1, v1, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;->mStartingStartTrim:F
  .line 378
    iget-object v2, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    iget v2, v2, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;->mStartingRotation:F
  .line 380
    iget-object v3, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    iget-object v4, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    invoke-virtual { v3, p1, v4 }, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->updateRingColor(FLcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;)V
    const/high16 v3, 16128
    cmpg-float v4, p1, v3
    const v5, 1061997773
    if-gtz v4, :L1
    div-float v4, p1, v3
  .line 390
    iget-object v6, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    sub-float v7, v5, p2
    sget-object v8, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;
  .line 392
    invoke-interface { v8, v4 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v4
    mul-float/2addr v7, v4
    add-float/2addr v1, v7
    iput v1, v6, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;->mStartTrim:F
  :L1
    cmpl-float v1, p1, v3
    if-lez v1, :L2
    sub-float/2addr v5, p2
    sub-float p2, p1, v3
    div-float/2addr p2, v3
  .line 404
    iget-object v1, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;
    sget-object v3, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;
  .line 405
    invoke-interface { v3, p2 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result p2
    mul-float/2addr v5, p2
    add-float/2addr v0, v5
    iput v0, v1, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$Ring;->mEndTrim:F
  :L2
  .line 408
    iget-object p2, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    const/high16 v0, 16000
    mul-float/2addr v0, p1
    add-float/2addr v2, v0
    invoke-virtual { p2, v2 }, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->setProgressRotation(F)V
    const/high16 p2, 17240
    mul-float/2addr p1, p2
  .line 410
    iget-object p2, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    iget p2, p2, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->mRotationCount:F
    const/high16 v0, 16544
    div-float/2addr p2, v0
    const/high16 v0, 17543
    mul-float/2addr p2, v0
    add-float/2addr p1, p2
  .line 412
    iget-object p2, p0, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;
    invoke-virtual { p2, p1 }, Lcom/scwang/smart/refresh/header/material/MaterialProgressDrawable;->setRotation(F)V
  :L3
    return-void
.end method
