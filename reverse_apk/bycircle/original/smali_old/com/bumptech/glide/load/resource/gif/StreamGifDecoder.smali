.class public Lcom/bumptech/glide/load/resource/gif/StreamGifDecoder;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/ResourceDecoder;
.source "StreamGifDecoder.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/ResourceDecoder<",
    "Ljava/io/InputStream;",
    "Lcom/bumptech/glide/load/resource/gif/GifDrawable;",
    ">;"
  }
.end annotation

.field private final static TAG:Ljava/lang/String; = "StreamGifDecoder"

.field private final byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;

.field private final byteBufferDecoder:Lcom/bumptech/glide/load/ResourceDecoder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/ResourceDecoder<",
      "Ljava/nio/ByteBuffer;",
      "Lcom/bumptech/glide/load/resource/gif/GifDrawable;",
      ">;"
    }
  .end annotation
.end field

.field private final parsers:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/ImageHeaderParser;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Ljava/util/List;Lcom/bumptech/glide/load/ResourceDecoder;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/ImageHeaderParser;",
      ">;",
      "Lcom/bumptech/glide/load/ResourceDecoder<",
      "Ljava/nio/ByteBuffer;",
      "Lcom/bumptech/glide/load/resource/gif/GifDrawable;",
      ">;",
      "Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/gif/StreamGifDecoder;->parsers:Ljava/util/List;
  .line 35
    iput-object p2, p0, Lcom/bumptech/glide/load/resource/gif/StreamGifDecoder;->byteBufferDecoder:Lcom/bumptech/glide/load/ResourceDecoder;
  .line 36
    iput-object p3, p0, Lcom/bumptech/glide/load/resource/gif/StreamGifDecoder;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    return-void
.end method

.method private static inputStreamToBytes(Ljava/io/InputStream;)[B
  .catch Ljava/io/IOException; { :L0 .. :L3 } :L4
  .registers 5
  .line 59
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    const/16 v1, 16384
    invoke-direct { v0, v1 }, Ljava/io/ByteArrayOutputStream;-><init>(I)V
  :L0
  .line 62
    new-array v1, v1, [B
  :L1
  .line 63
    invoke-virtual { p0, v1 }, Ljava/io/InputStream;->read([B)I
    move-result v2
    const/4 v3, -1
    if-eq v2, v3, :L2
    const/4 v3, 0
  .line 64
    invoke-virtual { v0, v1, v3, v2 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :L1
  :L2
  .line 66
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->flush()V
  :L3
  .line 73
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
    return-object p0
  :L4
    move-exception p0
    const/4 v0, 5
  .line 68
    const-string v1, "StreamGifDecoder"
    invoke-static { v1, v0 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L5
  .line 69
    const-string v0, "Error reading data from stream"
    invoke-static { v1, v0, p0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L5
    const/4 p0, 0
    return-object p0
.end method

.method public decode(Ljava/io/InputStream;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/engine/Resource;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/InputStream;",
      "II",
      "Lcom/bumptech/glide/load/Options;",
      ")",
      "Lcom/bumptech/glide/load/engine/Resource<",
      "Lcom/bumptech/glide/load/resource/gif/GifDrawable;",
      ">;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 49
    invoke-static { p1 }, Lcom/bumptech/glide/load/resource/gif/StreamGifDecoder;->inputStreamToBytes(Ljava/io/InputStream;)[B
    move-result-object p1
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 53
    invoke-static { p1 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object p1
  .line 54
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/StreamGifDecoder;->byteBufferDecoder:Lcom/bumptech/glide/load/ResourceDecoder;
    invoke-interface { v0, p1, p2, p3, p4 }, Lcom/bumptech/glide/load/ResourceDecoder;->decode(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/engine/Resource;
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
  .line 23
    check-cast p1, Ljava/io/InputStream;
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/bumptech/glide/load/resource/gif/StreamGifDecoder;->decode(Ljava/io/InputStream;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/engine/Resource;
    move-result-object p1
    return-object p1
.end method

.method public handles(Ljava/io/InputStream;Lcom/bumptech/glide/load/Options;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 41
    sget-object v0, Lcom/bumptech/glide/load/resource/gif/GifOptions;->DISABLE_ANIMATION:Lcom/bumptech/glide/load/Option;
    invoke-virtual { p2, v0 }, Lcom/bumptech/glide/load/Options;->get(Lcom/bumptech/glide/load/Option;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/Boolean;
    invoke-virtual { p2 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p2
    if-nez p2, :L0
    iget-object p2, p0, Lcom/bumptech/glide/load/resource/gif/StreamGifDecoder;->parsers:Ljava/util/List;
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/gif/StreamGifDecoder;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
  .line 42
    invoke-static { p2, p1, v0 }, Lcom/bumptech/glide/load/ImageHeaderParserUtils;->getType(Ljava/util/List;Ljava/io/InputStream;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    move-result-object p1
    sget-object p2, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->GIF:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    if-ne p1, p2, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public bridge synthetic handles(Ljava/lang/Object;Lcom/bumptech/glide/load/Options;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 23
    check-cast p1, Ljava/io/InputStream;
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/load/resource/gif/StreamGifDecoder;->handles(Ljava/io/InputStream;Lcom/bumptech/glide/load/Options;)Z
    move-result p1
    return p1
.end method
