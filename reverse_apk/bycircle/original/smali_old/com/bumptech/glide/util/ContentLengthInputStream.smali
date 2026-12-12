.class public final Lcom/bumptech/glide/util/ContentLengthInputStream;
.super Ljava/io/FilterInputStream;
.source "ContentLengthInputStream.java"

.field private final static TAG:Ljava/lang/String; = "ContentLengthStream"

.field private final static UNKNOWN:I = -1

.field private final contentLength:J

.field private readSoFar:I

.method private constructor <init>(Ljava/io/InputStream;J)V
  .registers 4
  .line 48
    invoke-direct { p0, p1 }, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V
  .line 49
    iput-wide p2, p0, Lcom/bumptech/glide/util/ContentLengthInputStream;->contentLength:J
    return-void
.end method

.method private checkReadSoFarOrThrow(I)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
    if-ltz p1, :L0
  .line 76
    iget v0, p0, Lcom/bumptech/glide/util/ContentLengthInputStream;->readSoFar:I
    add-int/2addr v0, p1
    iput v0, p0, Lcom/bumptech/glide/util/ContentLengthInputStream;->readSoFar:I
    goto :L1
  :L0
  .line 77
    iget-wide v0, p0, Lcom/bumptech/glide/util/ContentLengthInputStream;->contentLength:J
    iget v2, p0, Lcom/bumptech/glide/util/ContentLengthInputStream;->readSoFar:I
    int-to-long v2, v2
    sub-long/2addr v0, v2
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-gtz v0, :L2
  :L1
    return p1
  :L2
  .line 78
    new-instance p1, Ljava/io/IOException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Failed to read all expected data, expected: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-wide v1, p0, Lcom/bumptech/glide/util/ContentLengthInputStream;->contentLength:J
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", but read: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/bumptech/glide/util/ContentLengthInputStream;->readSoFar:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public static obtain(Ljava/io/InputStream;J)Ljava/io/InputStream;
  .registers 4
  .line 30
    new-instance v0, Lcom/bumptech/glide/util/ContentLengthInputStream;
    invoke-direct { v0, p0, p1, p2 }, Lcom/bumptech/glide/util/ContentLengthInputStream;-><init>(Ljava/io/InputStream;J)V
    return-object v0
.end method

.method public static obtain(Ljava/io/InputStream;Ljava/lang/String;)Ljava/io/InputStream;
  .registers 4
  .line 25
    invoke-static { p1 }, Lcom/bumptech/glide/util/ContentLengthInputStream;->parseContentLength(Ljava/lang/String;)I
    move-result p1
    int-to-long v0, p1
    invoke-static { p0, v0, v1 }, Lcom/bumptech/glide/util/ContentLengthInputStream;->obtain(Ljava/io/InputStream;J)Ljava/io/InputStream;
    move-result-object p0
    return-object p0
.end method

.method private static parseContentLength(Ljava/lang/String;)I
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L1 } :L2
  .registers 5
  .line 35
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L3
  :L0
  .line 37
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
  :L1
    goto :L4
  :L2
    move-exception v0
    const/4 v1, 3
  .line 39
    const-string v2, "ContentLengthStream"
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :L3
  .line 40
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v3, "failed to parse content length header: "
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v2, p0, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
    const/4 p0, -1
  :L4
    return p0
.end method

.method public declared-synchronized available()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
  .line 54
    iget-wide v0, p0, Lcom/bumptech/glide/util/ContentLengthInputStream;->contentLength:J
    iget v2, p0, Lcom/bumptech/glide/util/ContentLengthInputStream;->readSoFar:I
    int-to-long v2, v2
    sub-long/2addr v0, v2
    iget-object v2, p0, Lcom/bumptech/glide/util/ContentLengthInputStream;->in:Ljava/io/InputStream;
    invoke-virtual { v2 }, Ljava/io/InputStream;->available()I
    move-result v2
    int-to-long v2, v2
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v0
  :L1
    long-to-int v0, v0
    monitor-exit p0
    return v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 3
    monitor-enter p0
  :L0
  .line 59
    invoke-super { p0 }, Ljava/io/FilterInputStream;->read()I
    move-result v0
    if-ltz v0, :L1
    const/4 v1, 1
    goto :L2
  :L1
    const/4 v1, -1
  :L2
  .line 60
    invoke-direct { p0, v1 }, Lcom/bumptech/glide/util/ContentLengthInputStream;->checkReadSoFarOrThrow(I)I
  :L3
  .line 61
    monitor-exit p0
    return v0
  :L4
    move-exception v0
  :L5
    monitor-exit p0
  :L6
    throw v0
.end method

.method public read([B)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 66
    array-length v1, p1
    invoke-virtual { p0, p1, v0, v1 }, Lcom/bumptech/glide/util/ContentLengthInputStream;->read([BII)I
    move-result p1
    return p1
.end method

.method public declared-synchronized read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 71
    invoke-super { p0, p1, p2, p3 }, Ljava/io/FilterInputStream;->read([BII)I
    move-result p1
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/util/ContentLengthInputStream;->checkReadSoFarOrThrow(I)I
    move-result p1
  :L1
    monitor-exit p0
    return p1
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
