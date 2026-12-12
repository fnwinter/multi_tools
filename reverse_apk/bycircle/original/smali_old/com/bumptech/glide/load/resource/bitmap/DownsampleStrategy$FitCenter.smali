.class Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$FitCenter;
.super Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
.source "DownsampleStrategy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "FitCenter"
.end annotation

.method constructor <init>()V
  .registers 1
  .line 140
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;-><init>()V
    return-void
.end method

.method public getSampleSizeRounding(IIII)Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$SampleSizeRounding;
  .registers 5
  .line 162
    sget-boolean p1, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$FitCenter;->IS_BITMAP_FACTORY_SCALING_SUPPORTED:Z
    if-eqz p1, :L0
  .line 163
    sget-object p1, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$SampleSizeRounding;->QUALITY:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$SampleSizeRounding;
    return-object p1
  :L0
  .line 168
    sget-object p1, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$SampleSizeRounding;->MEMORY:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$SampleSizeRounding;
    return-object p1
.end method

.method public getScaleFactor(IIII)F
  .registers 6
  .line 145
    sget-boolean v0, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$FitCenter;->IS_BITMAP_FACTORY_SCALING_SUPPORTED:Z
    if-eqz v0, :L0
    int-to-float p3, p3
    int-to-float p1, p1
    div-float/2addr p3, p1
    int-to-float p1, p4
    int-to-float p2, p2
    div-float/2addr p1, p2
  .line 149
    invoke-static { p3, p1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    return p1
  :L0
  .line 153
    div-int/2addr p2, p4
    div-int/2addr p1, p3
  .line 154
    invoke-static { p2, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    const/high16 p2, 16256
    if-nez p1, :L1
    goto :L2
  :L1
  .line 155
    invoke-static { p1 }, Ljava/lang/Integer;->highestOneBit(I)I
    move-result p1
    int-to-float p1, p1
    div-float/2addr p2, p1
  :L2
    return p2
.end method
