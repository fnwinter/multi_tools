.class public Lcom/kongzue/dialogx/util/PopValueAnimator;
.super Landroid/animation/ValueAnimator;
.source "PopValueAnimator.java"

.field endValue:F

.field startValue:F

.method public constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Landroid/animation/ValueAnimator;-><init>()V
    return-void
.end method

.method public static varargs ofFloat([F)Lcom/kongzue/dialogx/util/PopValueAnimator;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "values"
    }
  .end annotation
  .registers 2
  .line 18
    new-instance v0, Lcom/kongzue/dialogx/util/PopValueAnimator;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/util/PopValueAnimator;-><init>()V
  .line 19
    invoke-virtual { v0, p0 }, Lcom/kongzue/dialogx/util/PopValueAnimator;->setFloatValues([F)V
    return-object v0
.end method

.method public getEndValue()F
  .registers 2
  .line 37
    iget v0, p0, Lcom/kongzue/dialogx/util/PopValueAnimator;->endValue:F
    return v0
.end method

.method public getStartValue()F
  .registers 2
  .line 33
    iget v0, p0, Lcom/kongzue/dialogx/util/PopValueAnimator;->startValue:F
    return v0
.end method

.method public varargs setFloatValues([F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "values"
    }
  .end annotation
  .registers 4
  .line 25
    array-length v0, p1
    const/4 v1, 1
    if-le v0, v1, :L0
    const/4 v0, 0
  .line 26
    aget v0, p1, v0
    iput v0, p0, Lcom/kongzue/dialogx/util/PopValueAnimator;->startValue:F
  .line 27
    array-length v0, p1
    sub-int/2addr v0, v1
    aget v0, p1, v0
    iput v0, p0, Lcom/kongzue/dialogx/util/PopValueAnimator;->endValue:F
  :L0
  .line 29
    invoke-super { p0, p1 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
    return-void
.end method
