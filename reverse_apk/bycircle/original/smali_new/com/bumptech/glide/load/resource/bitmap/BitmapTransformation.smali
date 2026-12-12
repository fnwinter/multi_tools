.class public abstract Lcom/bumptech/glide/load/resource/bitmap/BitmapTransformation;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/Transformation;
.source "BitmapTransformation.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/Transformation<",
    "Landroid/graphics/Bitmap;",
    ">;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected abstract transform(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
.end method

.method public final transform(Landroid/content/Context;Lcom/bumptech/glide/load/engine/Resource;II)Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "Landroid/graphics/Bitmap;",
      ">;II)",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "Landroid/graphics/Bitmap;",
      ">;"
    }
  .end annotation
  .registers 7
  .line 73
    invoke-static { p3, p4 }, Lcom/bumptech/glide/util/Util;->isValidDimensions(II)Z
    move-result v0
    if-eqz v0, :L3
  .line 81
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->get(Landroid/content/Context;)Lcom/bumptech/glide/Glide;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/bumptech/glide/Glide;->getBitmapPool()Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;
    move-result-object p1
  .line 82
    invoke-interface { p2 }, Lcom/bumptech/glide/load/engine/Resource;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Bitmap;
    const/high16 v1, -32768
    if-ne p3, v1, :L0
  .line 83
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result p3
  :L0
    if-ne p4, v1, :L1
  .line 84
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p4
  :L1
  .line 85
    invoke-virtual { p0, p1, v0, p3, p4 }, Lcom/bumptech/glide/load/resource/bitmap/BitmapTransformation;->transform(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    move-result-object p3
  .line 88
    invoke-virtual { v0, p3 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p4
    if-eqz p4, :L2
    return-object p2
  :L2
  .line 91
    invoke-static { p3, p1 }, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;->obtain(Landroid/graphics/Bitmap;Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;)Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;
    move-result-object p1
    return-object p1
  :L3
  .line 74
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "Cannot apply transformation on width: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, " or height: "
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, " less than or equal to zero and not Target.SIZE_ORIGINAL"
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
