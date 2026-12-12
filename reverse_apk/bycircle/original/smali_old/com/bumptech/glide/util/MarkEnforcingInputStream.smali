.class public Lcom/bumptech/glide/util/MarkEnforcingInputStream;
.super Ljava/io/FilterInputStream;
.source "MarkEnforcingInputStream.java"

.field private final static END_OF_STREAM:I = -1

.field private final static UNSET:I = 0x80000000

.field private availableBytes:I

.method public constructor <init>(Ljava/io/InputStream;)V
  .registers 2
  .line 19
    invoke-direct { p0, p1 }, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V
    const/high16 p1, -32768
  .line 16
    iput p1, p0, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->availableBytes:I
    return-void
.end method

.method private getBytesToRead(J)J
  .registers 6
  .line 77
    iget v0, p0, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->availableBytes:I
    if-nez v0, :L0
    const-wide/16 p1, -1
    return-wide p1
  :L0
    const/high16 v1, -32768
    if-eq v0, v1, :L1
    int-to-long v1, v0
    cmp-long v1, p1, v1
    if-lez v1, :L1
    int-to-long p1, v0
  :L1
    return-wide p1
.end method

.method private updateAvailableBytesAfterRead(J)V
  .registers 6
  .line 87
    iget v0, p0, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->availableBytes:I
    const/high16 v1, -32768
    if-eq v0, v1, :L0
    const-wide/16 v1, -1
    cmp-long v1, p1, v1
    if-eqz v1, :L0
    int-to-long v0, v0
    sub-long/2addr v0, p1
    long-to-int p1, v0
  .line 89
    iput p1, p0, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->availableBytes:I
  :L0
    return-void
.end method

.method public available()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 71
    iget v0, p0, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->availableBytes:I
    const/high16 v1, -32768
    if-ne v0, v1, :L0
  .line 72
    invoke-super { p0 }, Ljava/io/FilterInputStream;->available()I
    move-result v0
    goto :L1
  :L0
  .line 73
    invoke-super { p0 }, Ljava/io/FilterInputStream;->available()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  :L1
    return v0
.end method

.method public declared-synchronized mark(I)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 24
    invoke-super { p0, p1 }, Ljava/io/FilterInputStream;->mark(I)V
  .line 25
    iput p1, p0, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->availableBytes:I
  :L1
  .line 26
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
    const-wide/16 v0, 1
  .line 30
    invoke-direct { p0, v0, v1 }, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->getBytesToRead(J)J
    move-result-wide v2
    const-wide/16 v4, -1
    cmp-long v2, v2, v4
    if-nez v2, :L0
    const/4 v0, -1
    return v0
  :L0
  .line 34
    invoke-super { p0 }, Ljava/io/FilterInputStream;->read()I
    move-result v2
  .line 35
    invoke-direct { p0, v0, v1 }, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->updateAvailableBytesAfterRead(J)V
    return v2
.end method

.method public read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
    int-to-long v0, p3
  .line 41
    invoke-direct { p0, v0, v1 }, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->getBytesToRead(J)J
    move-result-wide v0
    long-to-int p3, v0
    const/4 v0, -1
    if-ne p3, v0, :L0
    return v0
  :L0
  .line 46
    invoke-super { p0, p1, p2, p3 }, Ljava/io/FilterInputStream;->read([BII)I
    move-result p1
    int-to-long p2, p1
  .line 47
    invoke-direct { p0, p2, p3 }, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->updateAvailableBytesAfterRead(J)V
    return p1
.end method

.method public declared-synchronized reset()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 53
    invoke-super { p0 }, Ljava/io/FilterInputStream;->reset()V
    const/high16 v0, -32768
  .line 54
    iput v0, p0, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->availableBytes:I
  :L1
  .line 55
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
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
  .registers 5
  .line 59
    invoke-direct { p0, p1, p2 }, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->getBytesToRead(J)J
    move-result-wide p1
    const-wide/16 v0, -1
    cmp-long v0, p1, v0
    if-nez v0, :L0
    const-wide/16 p1, 0
    return-wide p1
  :L0
  .line 64
    invoke-super { p0, p1, p2 }, Ljava/io/FilterInputStream;->skip(J)J
    move-result-wide p1
  .line 65
    invoke-direct { p0, p1, p2 }, Lcom/bumptech/glide/util/MarkEnforcingInputStream;->updateAvailableBytesAfterRead(J)V
    return-wide p1
.end method
