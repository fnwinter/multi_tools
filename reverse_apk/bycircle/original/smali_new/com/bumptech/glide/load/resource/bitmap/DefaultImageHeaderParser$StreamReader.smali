.class final Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;
.source "DefaultImageHeaderParser.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "StreamReader"
.end annotation

.field private final is:Ljava/io/InputStream;

.method constructor <init>(Ljava/io/InputStream;)V
  .registers 2
  .line 500
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 501
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;
    return-void
.end method

.method public getUInt16()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 516
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;->getUInt8()S
    move-result v0
    shl-int/lit8 v0, v0, 8
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;->getUInt8()S
    move-result v1
    or-int/2addr v0, v1
    return v0
.end method

.method public getUInt8()S
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 506
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->read()I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L0
    int-to-short v0, v0
    return v0
  :L0
  .line 508
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException;-><init>()V
    throw v0
.end method

.method public read([BI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
    const/4 v0, 0
    move v1, v0
  :L0
    const/4 v2, -1
    if-ge v0, p2, :L1
  .line 523
    iget-object v1, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;
    sub-int v3, p2, v0
  .line 524
    invoke-virtual { v1, p1, v0, v3 }, Ljava/io/InputStream;->read([BII)I
    move-result v1
    if-eq v1, v2, :L1
    add-int/2addr v0, v1
    goto :L0
  :L1
    if-nez v0, :L3
    if-eq v1, v2, :L2
    goto :L3
  :L2
  .line 529
    new-instance p1, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException;
    invoke-direct { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException;-><init>()V
    throw p1
  :L3
    return v0
.end method

.method public skip(J)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 10
    const-wide/16 v0, 0
    cmp-long v2, p1, v0
    if-gez v2, :L0
    return-wide v0
  :L0
    move-wide v2, p1
  :L1
    cmp-long v4, v2, v0
    if-lez v4, :L5
  .line 543
    iget-object v4, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;
    invoke-virtual { v4, v2, v3 }, Ljava/io/InputStream;->skip(J)J
    move-result-wide v4
    cmp-long v6, v4, v0
    if-lez v6, :L3
  :L2
    sub-long/2addr v2, v4
    goto :L1
  :L3
  .line 551
    iget-object v4, p0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;->is:Ljava/io/InputStream;
    invoke-virtual { v4 }, Ljava/io/InputStream;->read()I
    move-result v4
    const/4 v5, -1
    if-ne v4, v5, :L4
    goto :L5
  :L4
    const-wide/16 v4, 1
    goto :L2
  :L5
    sub-long/2addr p1, v2
    return-wide p1
.end method
