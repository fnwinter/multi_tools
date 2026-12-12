.class public Lcom/bumptech/glide/load/resource/drawable/UnitDrawableDecoder;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/ResourceDecoder;
.source "UnitDrawableDecoder.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/ResourceDecoder<",
    "Landroid/graphics/drawable/Drawable;",
    "Landroid/graphics/drawable/Drawable;",
    ">;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public decode(Landroid/graphics/drawable/Drawable;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/graphics/drawable/Drawable;",
      "II",
      "Lcom/bumptech/glide/load/Options;",
      ")",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "Landroid/graphics/drawable/Drawable;",
      ">;"
    }
  .end annotation
  .registers 5
  .line 21
    invoke-static { p1 }, Lcom/bumptech/glide/load/resource/drawable/NonOwnedDrawableResource;->newInstance(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/load/engine/Resource;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic decode(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 11
    check-cast p1, Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/bumptech/glide/load/resource/drawable/UnitDrawableDecoder;->decode(Landroid/graphics/drawable/Drawable;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/engine/Resource;
    move-result-object p1
    return-object p1
.end method

.method public handles(Landroid/graphics/drawable/Drawable;Lcom/bumptech/glide/load/Options;)Z
  .registers 3
    const/4 p1, 1
    return p1
.end method

.method public bridge synthetic handles(Ljava/lang/Object;Lcom/bumptech/glide/load/Options;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 11
    check-cast p1, Landroid/graphics/drawable/Drawable;
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/load/resource/drawable/UnitDrawableDecoder;->handles(Landroid/graphics/drawable/Drawable;Lcom/bumptech/glide/load/Options;)Z
    move-result p1
    return p1
.end method
