.class final Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;
.source "DefaultImageHeaderParser.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "ByteBufferReader"
.end annotation

.field private final byteBuffer:Ljava/nio/ByteBuffer;

.method constructor <init>(Ljava/nio/ByteBuffer;)V
  .registers 3
  .line 460
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 461
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;->byteBuffer:Ljava/nio/ByteBuffer;
  .line 462
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;
    invoke-virtual { p1, v0 }, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;
    return-void
.end method

.method public getUInt16()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException;
    }
  .end annotation
  .registers 3
  .line 475
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;->getUInt8()S
    move-result v0
    shl-int/lit8 v0, v0, 8
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;->getUInt8()S
    move-result v1
    or-int/2addr v0, v1
    return v0
.end method

.method public getUInt8()S
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException;
    }
  .end annotation
  .registers 3
  .line 467
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
    const/4 v1, 1
    if-lt v0, v1, :L0
  .line 470
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->get()B
    move-result v0
    and-int/lit16 v0, v0, 255
    int-to-short v0, v0
    return v0
  :L0
  .line 468
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException;-><init>()V
    throw v0
.end method

.method public read([BI)I
  .registers 5
  .line 480
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
    invoke-static { p2, v0 }, Ljava/lang/Math;->min(II)I
    move-result p2
    if-nez p2, :L0
    const/4 p1, -1
    return p1
  :L0
  .line 484
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;->byteBuffer:Ljava/nio/ByteBuffer;
    const/4 v1, 0
    invoke-virtual { v0, p1, v1, p2 }, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    return p2
.end method

.method public skip(J)J
  .registers 5
  .line 490
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
    int-to-long v0, v0
    invoke-static { v0, v1, p1, p2 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide p1
    long-to-int p1, p1
  .line 491
    iget-object p2, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { p2 }, Ljava/nio/ByteBuffer;->position()I
    move-result v0
    add-int/2addr v0, p1
    invoke-virtual { p2, v0 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    int-to-long p1, p1
    return-wide p1
.end method
