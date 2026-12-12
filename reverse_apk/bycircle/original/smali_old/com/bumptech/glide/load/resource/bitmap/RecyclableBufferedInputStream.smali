.class public Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;
.super Ljava/io/FilterInputStream;
.source "RecyclableBufferedInputStream.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream$InvalidMarkException;
  }
.end annotation

.field private volatile buf:[B

.field private final byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;

.field private count:I

.field private marklimit:I

.field private markpos:I

.field private pos:I

.method public constructor <init>(Ljava/io/InputStream;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)V
  .registers 4
    const/high16 v0, 1
  .line 62
    invoke-direct { p0, p1, p2, v0 }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;-><init>(Ljava/io/InputStream;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;I)V
    return-void
.end method

.method constructor <init>(Ljava/io/InputStream;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;I)V
  .registers 4
  .line 68
    invoke-direct { p0, p1 }, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V
    const/4 p1, -1
  .line 54
    iput p1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->markpos:I
  .line 69
    iput-object p2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
  .line 70
    const-class p1, [B
    invoke-interface { p2, p3, p1 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->get(ILjava/lang/Class;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [B
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    return-void
.end method

.method private fillbuf(Ljava/io/InputStream;[B)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 8
  .line 135
    iget v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->markpos:I
    const/4 v1, 0
    const/4 v2, -1
    if-eq v0, v2, :L7
    iget v3, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    sub-int/2addr v3, v0
    iget v4, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->marklimit:I
    if-lt v3, v4, :L0
    goto :L7
  :L0
    if-nez v0, :L3
  .line 154
    array-length v2, p2
    if-le v4, v2, :L3
    iget v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
    array-length v3, p2
    if-ne v2, v3, :L3
  .line 156
    array-length v0, p2
    mul-int/lit8 v0, v0, 2
    if-le v0, v4, :L1
    goto :L2
  :L1
    move v4, v0
  :L2
  .line 160
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    const-class v2, [B
    invoke-interface { v0, v4, v2 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->get(ILjava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [B
  .line 161
    array-length v2, p2
    invoke-static { p2, v1, v0, v1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 165
    iput-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
  .line 166
    iget-object v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    invoke-interface { v2, p2 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->put(Ljava/lang/Object;)V
    move-object p2, v0
    goto :L4
  :L3
    if-lez v0, :L4
  .line 168
    array-length v2, p2
    sub-int/2addr v2, v0
    invoke-static { p2, v0, p2, v1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L4
  .line 171
    iget v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    iget v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->markpos:I
    sub-int/2addr v0, v2
    iput v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
  .line 172
    iput v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->markpos:I
    iput v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
  .line 173
    array-length v1, p2
    sub-int/2addr v1, v0
    invoke-virtual { p1, p2, v0, v1 }, Ljava/io/InputStream;->read([BII)I
    move-result p1
  .line 174
    iget p2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    if-gtz p1, :L5
    goto :L6
  :L5
    add-int/2addr p2, p1
  :L6
    iput p2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
    return p1
  :L7
  .line 137
    invoke-virtual { p1, p2 }, Ljava/io/InputStream;->read([B)I
    move-result p1
    if-lez p1, :L8
  .line 139
    iput v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->markpos:I
  .line 140
    iput v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
  .line 141
    iput p1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
  :L8
    return p1
.end method

.method private static streamClosed()Ljava/io/IOException;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 92
    new-instance v0, Ljava/io/IOException;
    const-string v1, "BufferedInputStream is closed"
    invoke-direct { v0, v1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public declared-synchronized available()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L2 .. :L4 } :L3
  .registers 4
    monitor-enter p0
  :L0
  .line 84
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->in:Ljava/io/InputStream;
  .line 85
    iget-object v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    if-eqz v1, :L2
    if-eqz v0, :L2
  .line 88
    iget v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
    iget v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    sub-int/2addr v1, v2
    invoke-virtual { v0 }, Ljava/io/InputStream;->available()I
    move-result v0
  :L1
    add-int/2addr v1, v0
    monitor-exit p0
    return v1
  :L2
  .line 86
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->streamClosed()Ljava/io/IOException;
    move-result-object v0
    throw v0
  :L3
    move-exception v0
    monitor-exit p0
  :L4
    throw v0
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 123
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    const/4 v1, 0
    if-eqz v0, :L0
  .line 124
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    iget-object v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    invoke-interface { v0, v2 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->put(Ljava/lang/Object;)V
  .line 125
    iput-object v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
  :L0
  .line 127
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->in:Ljava/io/InputStream;
  .line 128
    iput-object v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->in:Ljava/io/InputStream;
    if-eqz v0, :L1
  .line 130
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L1
    return-void
.end method

.method public declared-synchronized fixMarkLimit()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 105
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    array-length v0, v0
    iput v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->marklimit:I
  :L1
  .line 106
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized mark(I)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 193
    iget v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->marklimit:I
    invoke-static { v0, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    iput p1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->marklimit:I
  .line 194
    iget p1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    iput p1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->markpos:I
  :L1
  .line 195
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

.method public declared-synchronized read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L8
  .catchall { :L2 .. :L5 } :L8
  .catchall { :L7 .. :L9 } :L8
  .registers 6
    monitor-enter p0
  :L0
  .line 223
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
  .line 224
    iget-object v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->in:Ljava/io/InputStream;
    if-eqz v0, :L7
    if-eqz v1, :L7
  .line 230
    iget v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    iget v3, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
    const/4 v4, -1
    if-lt v2, v3, :L2
    invoke-direct { p0, v1, v0 }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->fillbuf(Ljava/io/InputStream;[B)I
    move-result v1
  :L1
    if-ne v1, v4, :L2
  .line 232
    monitor-exit p0
    return v4
  :L2
  .line 235
    iget-object v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    if-eq v0, v1, :L4
  .line 236
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    if-eqz v0, :L3
    goto :L4
  :L3
  .line 238
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->streamClosed()Ljava/io/IOException;
    move-result-object v0
    throw v0
  :L4
  .line 243
    iget v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
    iget v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    sub-int/2addr v1, v2
    if-lez v1, :L6
    add-int/lit8 v1, v2, 1
  .line 244
    iput v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    aget-byte v0, v0, v2
  :L5
    and-int/lit16 v0, v0, 255
    monitor-exit p0
    return v0
  :L6
  .line 246
    monitor-exit p0
    return v4
  :L7
  .line 226
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->streamClosed()Ljava/io/IOException;
    move-result-object v0
    throw v0
  :L8
    move-exception v0
    monitor-exit p0
  :L9
    throw v0
.end method

.method public declared-synchronized read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L28
  .catchall { :L2 .. :L5 } :L28
  .catchall { :L9 .. :L10 } :L28
  .catchall { :L13 .. :L14 } :L28
  .catchall { :L17 .. :L22 } :L28
  .catchall { :L23 .. :L24 } :L28
  .catchall { :L26 .. :L29 } :L28
  .registers 10
    monitor-enter p0
  :L0
  .line 267
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
  :L1
    if-eqz v0, :L27
    if-nez p3, :L2
  .line 273
    monitor-exit p0
    const/4 p1, 0
    return p1
  :L2
  .line 275
    iget-object v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->in:Ljava/io/InputStream;
    if-eqz v1, :L26
  .line 281
    iget v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    iget v3, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
    if-ge v2, v3, :L8
    sub-int v4, v3, v2
    if-lt v4, p3, :L3
    move v3, p3
    goto :L4
  :L3
    sub-int/2addr v3, v2
  :L4
  .line 284
    invoke-static { v0, v2, p1, p2, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 285
    iget v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    add-int/2addr v2, v3
    iput v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    if-eq v3, p3, :L7
  .line 286
    invoke-virtual { v1 }, Ljava/io/InputStream;->available()I
    move-result v2
  :L5
    if-nez v2, :L6
    goto :L7
  :L6
    add-int/2addr p2, v3
    sub-int v2, p3, v3
    goto :L9
  :L7
  .line 287
    monitor-exit p0
    return v3
  :L8
    move v2, p3
  :L9
  .line 299
    iget v3, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->markpos:I
    const/4 v4, -1
    if-ne v3, v4, :L13
    array-length v3, v0
    if-lt v2, v3, :L13
  .line 300
    invoke-virtual { v1, p1, p2, v2 }, Ljava/io/InputStream;->read([BII)I
    move-result v3
  :L10
    if-ne v3, v4, :L22
    if-ne v2, p3, :L11
    goto :L12
  :L11
    sub-int v4, p3, v2
  :L12
  .line 302
    monitor-exit p0
    return v4
  :L13
  .line 305
    invoke-direct { p0, v1, v0 }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->fillbuf(Ljava/io/InputStream;[B)I
    move-result v3
  :L14
    if-ne v3, v4, :L17
    if-ne v2, p3, :L15
    goto :L16
  :L15
    sub-int v4, p3, v2
  :L16
  .line 306
    monitor-exit p0
    return v4
  :L17
  .line 309
    iget-object v3, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    if-eq v0, v3, :L19
  .line 310
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    if-eqz v0, :L18
    goto :L19
  :L18
  .line 312
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->streamClosed()Ljava/io/IOException;
    move-result-object p1
    throw p1
  :L19
  .line 316
    iget v3, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
    iget v4, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    sub-int v5, v3, v4
    if-lt v5, v2, :L20
    move v3, v2
    goto :L21
  :L20
    sub-int/2addr v3, v4
  :L21
  .line 317
    invoke-static { v0, v4, p1, p2, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 318
    iget v4, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    add-int/2addr v4, v3
    iput v4, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
  :L22
    sub-int/2addr v2, v3
    if-nez v2, :L23
  .line 322
    monitor-exit p0
    return p3
  :L23
  .line 324
    invoke-virtual { v1 }, Ljava/io/InputStream;->available()I
    move-result v4
  :L24
    if-nez v4, :L25
    sub-int/2addr p3, v2
  .line 325
    monitor-exit p0
    return p3
  :L25
    add-int/2addr p2, v3
    goto :L9
  :L26
  .line 277
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->streamClosed()Ljava/io/IOException;
    move-result-object p1
    throw p1
  :L27
  .line 269
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->streamClosed()Ljava/io/IOException;
    move-result-object p1
    throw p1
  :L28
    move-exception p1
    monitor-exit p0
  :L29
    throw p1
.end method

.method public declared-synchronized release()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 109
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    if-eqz v0, :L1
  .line 110
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    iget-object v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    invoke-interface { v0, v1 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->put(Ljava/lang/Object;)V
    const/4 v0, 0
  .line 111
    iput-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
  :L1
  .line 113
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized reset()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L5 } :L4
  .registers 4
    const-string v0, "Mark has been invalidated, pos: "
    monitor-enter p0
  :L0
  .line 340
    iget-object v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    if-eqz v1, :L3
  .line 343
    iget v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->markpos:I
    const/4 v2, -1
    if-eq v2, v1, :L2
  .line 347
    iput v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
  :L1
  .line 348
    monitor-exit p0
    return-void
  :L2
  .line 344
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream$InvalidMarkException;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " markLimit: "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->marklimit:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream$InvalidMarkException;-><init>(Ljava/lang/String;)V
    throw v1
  :L3
  .line 341
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Stream is closed"
    invoke-direct { v0, v1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
  :L4
    move-exception v0
    monitor-exit p0
  :L5
    throw v0
.end method

.method public declared-synchronized skip(J)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L15
  .catchall { :L3 .. :L4 } :L15
  .catchall { :L5 .. :L6 } :L15
  .catchall { :L8 .. :L9 } :L15
  .catchall { :L11 .. :L12 } :L15
  .catchall { :L13 .. :L16 } :L15
  .registers 13
    monitor-enter p0
    const-wide/16 v0, 1
    cmp-long v0, p1, v0
    const-wide/16 v1, 0
    if-gez v0, :L0
  .line 362
    monitor-exit p0
    return-wide v1
  :L0
  .line 365
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->buf:[B
    if-eqz v0, :L14
  .line 369
    iget-object v3, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->in:Ljava/io/InputStream;
    if-eqz v3, :L13
  .line 374
    iget v4, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
    iget v5, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    sub-int v6, v4, v5
    int-to-long v6, v6
    cmp-long v6, v6, p1
    if-ltz v6, :L2
    int-to-long v0, v5
    add-long/2addr v0, p1
    long-to-int v0, v0
  .line 375
    iput v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
  :L1
  .line 376
    monitor-exit p0
    return-wide p1
  :L2
    int-to-long v6, v4
    int-to-long v8, v5
    sub-long/2addr v6, v8
  :L3
  .line 380
    iput v4, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
  .line 382
    iget v4, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->markpos:I
    const/4 v5, -1
    if-eq v4, v5, :L10
    iget v4, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->marklimit:I
    int-to-long v8, v4
    cmp-long v4, p1, v8
    if-gtz v4, :L10
  .line 383
    invoke-direct { p0, v3, v0 }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->fillbuf(Ljava/io/InputStream;[B)I
    move-result v0
  :L4
    if-ne v0, v5, :L5
  .line 384
    monitor-exit p0
    return-wide v6
  :L5
  .line 386
    iget v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->count:I
    iget v1, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
    sub-int v2, v0, v1
    int-to-long v2, v2
    sub-long v4, p1, v6
    cmp-long v2, v2, v4
    if-ltz v2, :L7
    int-to-long v0, v1
    add-long/2addr v0, p1
    sub-long/2addr v0, v6
    long-to-int v0, v0
  .line 388
    iput v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
  :L6
  .line 389
    monitor-exit p0
    return-wide p1
  :L7
    int-to-long p1, v0
    add-long/2addr v6, p1
    int-to-long p1, v1
    sub-long/2addr v6, p1
  :L8
  .line 393
    iput v0, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->pos:I
  :L9
  .line 394
    monitor-exit p0
    return-wide v6
  :L10
    sub-long/2addr p1, v6
  :L11
  .line 399
    invoke-virtual { v3, p1, p2 }, Ljava/io/InputStream;->skip(J)J
    move-result-wide p1
    cmp-long v0, p1, v1
    if-lez v0, :L12
  .line 401
    iput v5, p0, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->markpos:I
  :L12
    add-long/2addr v6, p1
  .line 403
    monitor-exit p0
    return-wide v6
  :L13
  .line 371
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->streamClosed()Ljava/io/IOException;
    move-result-object p1
    throw p1
  :L14
  .line 367
    invoke-static { }, Lcom/bumptech/glide/load/resource/bitmap/RecyclableBufferedInputStream;->streamClosed()Ljava/io/IOException;
    move-result-object p1
    throw p1
  :L15
    move-exception p1
    monitor-exit p0
  :L16
    throw p1
.end method
