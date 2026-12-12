.class public abstract Lcom/google/android/material/carousel/CarouselStrategy;
.super Ljava/lang/Object;
.source "CarouselStrategy.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/carousel/CarouselStrategy$StrategyType;
  }
.end annotation

.field private smallSizeMax:F

.field private smallSizeMin:F

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static doubleCounts([I)[I
  .registers 5
  .line 139
    array-length v0, p0
    new-array v1, v0, [I
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L1
  .line 141
    aget v3, p0, v2
    mul-int/lit8 v3, v3, 2
    aput v3, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return-object v1
.end method

.method public static getChildMaskPercentage(FFF)F
  .registers 3
    sub-float/2addr p0, p2
    sub-float/2addr p1, p2
    div-float/2addr p0, p1
    const/high16 p1, 16256
    sub-float/2addr p1, p0
    return p1
.end method

.method public getSmallItemSizeMax()F
  .registers 2
  .line 212
    iget v0, p0, Lcom/google/android/material/carousel/CarouselStrategy;->smallSizeMax:F
    return v0
.end method

.method public getSmallItemSizeMin()F
  .registers 2
  .line 204
    iget v0, p0, Lcom/google/android/material/carousel/CarouselStrategy;->smallSizeMin:F
    return v0
.end method

.method getStrategyType()Lcom/google/android/material/carousel/CarouselStrategy$StrategyType;
  .registers 2
  .line 156
    sget-object v0, Lcom/google/android/material/carousel/CarouselStrategy$StrategyType;->CONTAINED:Lcom/google/android/material/carousel/CarouselStrategy$StrategyType;
    return-object v0
.end method

.method initialize(Landroid/content/Context;)V
  .registers 5
  .line 47
    iget v0, p0, Lcom/google/android/material/carousel/CarouselStrategy;->smallSizeMin:F
    const/4 v1, 0
    cmpl-float v2, v0, v1
    if-lez v2, :L0
    goto :L1
  :L0
    invoke-static { p1 }, Lcom/google/android/material/carousel/CarouselStrategyHelper;->getSmallSizeMin(Landroid/content/Context;)F
    move-result v0
  :L1
    iput v0, p0, Lcom/google/android/material/carousel/CarouselStrategy;->smallSizeMin:F
  .line 49
    iget v0, p0, Lcom/google/android/material/carousel/CarouselStrategy;->smallSizeMax:F
    cmpl-float v1, v0, v1
    if-lez v1, :L2
    goto :L3
  :L2
    invoke-static { p1 }, Lcom/google/android/material/carousel/CarouselStrategyHelper;->getSmallSizeMax(Landroid/content/Context;)F
    move-result v0
  :L3
    iput v0, p0, Lcom/google/android/material/carousel/CarouselStrategy;->smallSizeMax:F
    return-void
.end method

.method public abstract onFirstChildMeasuredWithMargins(Lcom/google/android/material/carousel/Carousel;Landroid/view/View;)Lcom/google/android/material/carousel/KeylineState;
.end method

.method public setSmallItemSizeMax(F)V
  .registers 2
  .line 197
    iput p1, p0, Lcom/google/android/material/carousel/CarouselStrategy;->smallSizeMax:F
    return-void
.end method

.method public setSmallItemSizeMin(F)V
  .registers 2
  .line 184
    iput p1, p0, Lcom/google/android/material/carousel/CarouselStrategy;->smallSizeMin:F
    return-void
.end method

.method public shouldRefreshKeylineState(Lcom/google/android/material/carousel/Carousel;I)Z
  .registers 3
    const/4 p1, 0
    return p1
.end method
