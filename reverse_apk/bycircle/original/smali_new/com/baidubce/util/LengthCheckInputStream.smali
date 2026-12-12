.class public Lcom/baidubce/util/LengthCheckInputStream;
.super Ljava/io/FilterInputStream;
.source "LengthCheckInputStream.java"

.field public final static EXCLUDE_SKIPPED_BYTES:Z = false

.field public final static INCLUDE_SKIPPED_BYTES:Z = true

.field private dataLength:J

.field private final expectedLength:J

.field private final includeSkipped:Z

.field private marked:J

.method public constructor <init>(Ljava/io/InputStream;JZ)V
  .registers 7
  .line 54
    invoke-direct { p0, p1 }, Ljava/io/FilterInputStream;-><init>(Ljava/io/InputStream;)V
    const-wide/16 v0, 0
    cmp-long p1, p2, v0
    if-ltz p1, :L0
  .line 58
    iput-wide p2, p0, Lcom/baidubce/util/LengthCheckInputStream;->expectedLength:J
  .line 59
    iput-boolean p4, p0, Lcom/baidubce/util/LengthCheckInputStream;->includeSkipped:Z
    return-void
  :L0
  .line 56
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p1
.end method

.method private checkLength(Z)V
  .registers 7
  .line 114
    const-string v0, ")"
    if-eqz p1, :L1
  .line 115
    iget-wide v1, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
    iget-wide v3, p0, Lcom/baidubce/util/LengthCheckInputStream;->expectedLength:J
    cmp-long p1, v1, v3
    if-nez p1, :L0
    goto :L2
  :L0
  .line 116
    new-instance p1, Lcom/baidubce/BceClientException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Data read ("
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-wide v2, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ") has a different length than the expected ("
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidubce/util/LengthCheckInputStream;->expectedLength:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 119
    iget-wide v1, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
    iget-wide v3, p0, Lcom/baidubce/util/LengthCheckInputStream;->expectedLength:J
    cmp-long p1, v1, v3
    if-gtz p1, :L3
  :L2
    return-void
  :L3
  .line 120
    new-instance p1, Lcom/baidubce/BceClientException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "More data read ("
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-wide v2, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ") than expected ("
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidubce/util/LengthCheckInputStream;->expectedLength:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public mark(I)V
  .registers 4
  .line 94
    invoke-super { p0, p1 }, Ljava/io/FilterInputStream;->mark(I)V
  .line 95
    iget-wide v0, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
    iput-wide v0, p0, Lcom/baidubce/util/LengthCheckInputStream;->marked:J
    return-void
.end method

.method public read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 70
    invoke-super { p0 }, Ljava/io/FilterInputStream;->read()I
    move-result v0
    if-ltz v0, :L0
  .line 72
    iget-wide v1, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
    const-wide/16 v3, 1
    add-long/2addr v1, v3
    iput-wide v1, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
  :L0
    const/4 v1, -1
    if-ne v0, v1, :L1
    const/4 v1, 1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
  .line 74
    invoke-direct { p0, v1 }, Lcom/baidubce/util/LengthCheckInputStream;->checkLength(Z)V
    return v0
.end method

.method public read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 86
    invoke-super { p0, p1, p2, p3 }, Ljava/io/FilterInputStream;->read([BII)I
    move-result p1
  .line 87
    iget-wide p2, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
    if-ltz p1, :L0
    int-to-long v0, p1
    goto :L1
  :L0
    const-wide/16 v0, 0
  :L1
    add-long/2addr p2, v0
    iput-wide p2, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
    const/4 p2, -1
    if-ne p1, p2, :L2
    const/4 p2, 1
    goto :L3
  :L2
    const/4 p2, 0
  :L3
  .line 88
    invoke-direct { p0, p2 }, Lcom/baidubce/util/LengthCheckInputStream;->checkLength(Z)V
    return p1
.end method

.method public reset()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 100
    invoke-super { p0 }, Ljava/io/FilterInputStream;->reset()V
  .line 101
    invoke-super { p0 }, Ljava/io/FilterInputStream;->markSupported()Z
    move-result v0
    if-eqz v0, :L0
  .line 102
    iget-wide v0, p0, Lcom/baidubce/util/LengthCheckInputStream;->marked:J
    iput-wide v0, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
  :L0
    return-void
.end method

.method public skip(J)J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 133
    invoke-super { p0, p1, p2 }, Ljava/io/FilterInputStream;->skip(J)J
    move-result-wide p1
  .line 134
    iget-boolean v0, p0, Lcom/baidubce/util/LengthCheckInputStream;->includeSkipped:Z
    if-eqz v0, :L0
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-lez v0, :L0
  .line 135
    iget-wide v0, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
    add-long/2addr v0, p1
    iput-wide v0, p0, Lcom/baidubce/util/LengthCheckInputStream;->dataLength:J
    const/4 v0, 0
  .line 136
    invoke-direct { p0, v0 }, Lcom/baidubce/util/LengthCheckInputStream;->checkLength(Z)V
  :L0
    return-wide p1
.end method
