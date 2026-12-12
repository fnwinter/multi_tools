.class Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$AtLeast;
.super Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
.source "DownsampleStrategy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "AtLeast"
.end annotation

.method constructor <init>()V
  .registers 1
  .line 196
    invoke-direct { p0 }, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy;-><init>()V
    return-void
.end method

.method public getSampleSizeRounding(IIII)Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$SampleSizeRounding;
  .registers 5
  .line 208
    sget-object p1, Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$SampleSizeRounding;->QUALITY:Lcom/bumptech/glide/load/resource/bitmap/DownsampleStrategy$SampleSizeRounding;
    return-object p1
.end method

.method public getScaleFactor(IIII)F
  .registers 5
  .line 201
    div-int/2addr p2, p4
    div-int/2addr p1, p3
    invoke-static { p2, p1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    const/high16 p2, 16256
    if-nez p1, :L0
    goto :L1
  :L0
  .line 202
    invoke-static { p1 }, Ljava/lang/Integer;->highestOneBit(I)I
    move-result p1
    int-to-float p1, p1
    div-float/2addr p2, p1
  :L1
    return p2
.end method
