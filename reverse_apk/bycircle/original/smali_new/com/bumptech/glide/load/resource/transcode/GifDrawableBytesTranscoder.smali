.class public Lcom/bumptech/glide/load/resource/transcode/GifDrawableBytesTranscoder;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder;
.source "GifDrawableBytesTranscoder.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/resource/transcode/ResourceTranscoder<",
    "Lcom/bumptech/glide/load/resource/gif/GifDrawable;",
    "[B>;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public transcode(Lcom/bumptech/glide/load/engine/Resource;Lcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "Lcom/bumptech/glide/load/resource/gif/GifDrawable;",
      ">;",
      "Lcom/bumptech/glide/load/Options;",
      ")",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "[B>;"
    }
  .end annotation
  .registers 3
  .line 22
    invoke-interface { p1 }, Lcom/bumptech/glide/load/engine/Resource;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/resource/gif/GifDrawable;
  .line 23
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/resource/gif/GifDrawable;->getBuffer()Ljava/nio/ByteBuffer;
    move-result-object p1
  .line 24
    new-instance p2, Lcom/bumptech/glide/load/resource/bytes/BytesResource;
    invoke-static { p1 }, Lcom/bumptech/glide/util/ByteBufferUtil;->toBytes(Ljava/nio/ByteBuffer;)[B
    move-result-object p1
    invoke-direct { p2, p1 }, Lcom/bumptech/glide/load/resource/bytes/BytesResource;-><init>([B)V
    return-object p2
.end method
