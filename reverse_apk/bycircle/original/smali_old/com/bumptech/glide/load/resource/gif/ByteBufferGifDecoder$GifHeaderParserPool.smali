.class Lcom/bumptech/glide/load/resource/gif/ByteBufferGifDecoder$GifHeaderParserPool;
.super Ljava/lang/Object;
.source "ByteBufferGifDecoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/resource/gif/ByteBufferGifDecoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "GifHeaderParserPool"
.end annotation

.field private final pool:Ljava/util/Queue;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Queue<",
      "Lcom/bumptech/glide/gifdecoder/GifHeaderParser;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 2
  .line 170
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 171
    invoke-static { v0 }, Lcom/bumptech/glide/util/Util;->createQueue(I)Ljava/util/Queue;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/load/resource/gif/ByteBufferGifDecoder$GifHeaderParserPool;->pool:Ljava/util/Queue;
    return-void
.end method

.method declared-synchronized obtain(Ljava/nio/ByteBuffer;)Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 3
    monitor-enter p0
  :L0
  .line 174
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/ByteBufferGifDecoder$GifHeaderParserPool;->pool:Ljava/util/Queue;
    invoke-interface { v0 }, Ljava/util/Queue;->poll()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    if-nez v0, :L1
  .line 176
    new-instance v0, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    invoke-direct { v0 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;-><init>()V
  :L1
  .line 178
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->setData(Ljava/nio/ByteBuffer;)Lcom/bumptech/glide/gifdecoder/GifHeaderParser;
    move-result-object p1
  :L2
    monitor-exit p0
    return-object p1
  :L3
    move-exception p1
  :L4
    monitor-exit p0
  :L5
    throw p1
.end method

.method declared-synchronized release(Lcom/bumptech/glide/gifdecoder/GifHeaderParser;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 182
    invoke-virtual { p1 }, Lcom/bumptech/glide/gifdecoder/GifHeaderParser;->clear()V
  .line 183
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/ByteBufferGifDecoder$GifHeaderParserPool;->pool:Ljava/util/Queue;
    invoke-interface { v0, p1 }, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z
  :L1
  .line 184
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
