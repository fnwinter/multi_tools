.class Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;
.super Ljava/io/InputStream;
.source "ByteBufferUtil.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/util/ByteBufferUtil;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ByteBufferStream"
.end annotation

.field private final static UNSET:I = -1

.field private final byteBuffer:Ljava/nio/ByteBuffer;

.field private markPos:I

.method constructor <init>(Ljava/nio/ByteBuffer;)V
  .registers 3
  .line 183
    invoke-direct { p0 }, Ljava/io/InputStream;-><init>()V
    const/4 v0, -1
  .line 181
    iput v0, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->markPos:I
  .line 184
    iput-object p1, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->byteBuffer:Ljava/nio/ByteBuffer;
    return-void
.end method

.method public available()I
  .registers 2
  .line 189
    iget-object v0, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
    return v0
.end method

.method public declared-synchronized mark(I)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 202
    iget-object p1, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { p1 }, Ljava/nio/ByteBuffer;->position()I
    move-result p1
    iput p1, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->markPos:I
  :L1
  .line 203
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public markSupported()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public read()I
  .registers 2
  .line 194
    iget-object v0, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->hasRemaining()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, -1
    return v0
  :L0
  .line 197
    iget-object v0, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->get()B
    move-result v0
    and-int/lit16 v0, v0, 255
    return v0
.end method

.method public read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 212
    iget-object v0, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->hasRemaining()Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, -1
    return p1
  :L0
  .line 215
    invoke-virtual { p0 }, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->available()I
    move-result v0
    invoke-static { p3, v0 }, Ljava/lang/Math;->min(II)I
    move-result p3
  .line 216
    iget-object v0, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0, p1, p2, p3 }, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    return p3
.end method

.method public declared-synchronized reset()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L2 .. :L4 } :L3
  .registers 3
    monitor-enter p0
  :L0
  .line 222
    iget v0, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->markPos:I
    const/4 v1, -1
    if-eq v0, v1, :L2
  .line 226
    iget-object v1, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v1, v0 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
  :L1
  .line 227
    monitor-exit p0
    return-void
  :L2
  .line 223
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Cannot reset to unset mark position"
    invoke-direct { v0, v1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
    move-exception v0
    monitor-exit p0
  :L4
    throw v0
.end method

.method public skip(J)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 231
    iget-object v0, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->hasRemaining()Z
    move-result v0
    if-nez v0, :L0
    const-wide/16 p1, -1
    return-wide p1
  :L0
  .line 235
    invoke-virtual { p0 }, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->available()I
    move-result v0
    int-to-long v0, v0
    invoke-static { p1, p2, v0, v1 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide p1
  .line 236
    iget-object v0, p0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;->byteBuffer:Ljava/nio/ByteBuffer;
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->position()I
    move-result v1
    int-to-long v1, v1
    add-long/2addr v1, p1
    long-to-int v1, v1
    invoke-virtual { v0, v1 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    return-wide p1
.end method
