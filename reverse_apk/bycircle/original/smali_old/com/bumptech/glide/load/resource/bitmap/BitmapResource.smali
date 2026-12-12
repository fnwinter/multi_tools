.class public Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/Resource;
.implements Lcom/bumptech/glide/load/engine/Initializable;
.source "BitmapResource.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/engine/Resource<",
    "Landroid/graphics/Bitmap;",
    ">;",
    "Lcom/bumptech/glide/load/engine/Initializable;"
  }
.end annotation

.field private final bitmap:Landroid/graphics/Bitmap;

.field private final bitmapPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;

.method public constructor <init>(Landroid/graphics/Bitmap;Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;)V
  .registers 4
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    const-string v0, "Bitmap must not be null"
    invoke-static { p1, v0 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/graphics/Bitmap;
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;->bitmap:Landroid/graphics/Bitmap;
  .line 35
    const-string p1, "BitmapPool must not be null"
    invoke-static { p2, p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;->bitmapPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;
    return-void
.end method

.method public static obtain(Landroid/graphics/Bitmap;Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;)Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 29
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;
    invoke-direct { v0, p0, p1 }, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;-><init>(Landroid/graphics/Bitmap;Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;)V
    return-object v0
.end method

.method public get()Landroid/graphics/Bitmap;
  .registers 2
  .line 47
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;->bitmap:Landroid/graphics/Bitmap;
    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
  .registers 2
  .line 13
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;->get()Landroid/graphics/Bitmap;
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
  .line 41
    const-class v0, Landroid/graphics/Bitmap;
    return-object v0
.end method

.method public getSize()I
  .registers 2
  .line 52
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;->bitmap:Landroid/graphics/Bitmap;
    invoke-static { v0 }, Lcom/bumptech/glide/util/Util;->getBitmapByteSize(Landroid/graphics/Bitmap;)I
    move-result v0
    return v0
.end method

.method public initialize()V
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;->bitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->prepareToDraw()V
    return-void
.end method

.method public recycle()V
  .registers 3
  .line 57
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;->bitmapPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;
    iget-object v1, p0, Lcom/bumptech/glide/load/resource/bitmap/BitmapResource;->bitmap:Landroid/graphics/Bitmap;
    invoke-interface { v0, v1 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->put(Landroid/graphics/Bitmap;)V
    return-void
.end method
