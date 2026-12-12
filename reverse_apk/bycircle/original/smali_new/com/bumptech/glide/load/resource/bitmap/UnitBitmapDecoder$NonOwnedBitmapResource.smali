.class final Lcom/bumptech/glide/load/resource/bitmap/UnitBitmapDecoder$NonOwnedBitmapResource;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/Resource;
.source "UnitBitmapDecoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/resource/bitmap/UnitBitmapDecoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "NonOwnedBitmapResource"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/engine/Resource<",
    "Landroid/graphics/Bitmap;",
    ">;"
  }
.end annotation

.field private final bitmap:Landroid/graphics/Bitmap;

.method constructor <init>(Landroid/graphics/Bitmap;)V
  .registers 2
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 32
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/bitmap/UnitBitmapDecoder$NonOwnedBitmapResource;->bitmap:Landroid/graphics/Bitmap;
    return-void
.end method

.method public get()Landroid/graphics/Bitmap;
  .registers 2
  .line 44
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/UnitBitmapDecoder$NonOwnedBitmapResource;->bitmap:Landroid/graphics/Bitmap;
    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
  .registers 2
  .line 27
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/bitmap/UnitBitmapDecoder$NonOwnedBitmapResource;->get()Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
.end method

.method public getResourceClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "Landroid/graphics/Bitmap;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 38
    const-class v0, Landroid/graphics/Bitmap;
    return-object v0
.end method

.method public getSize()I
  .registers 2
  .line 49
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/UnitBitmapDecoder$NonOwnedBitmapResource;->bitmap:Landroid/graphics/Bitmap;
    invoke-static { v0 }, Lcom/bumptech/glide/util/Util;->getBitmapByteSize(Landroid/graphics/Bitmap;)I
    move-result v0
    return v0
.end method

.method public recycle()V
  .registers 1
    return-void
.end method
