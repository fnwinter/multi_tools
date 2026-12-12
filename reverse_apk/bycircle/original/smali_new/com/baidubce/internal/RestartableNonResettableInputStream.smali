.class public Lcom/baidubce/internal/RestartableNonResettableInputStream;
.super Lcom/baidubce/internal/RestartableInputStream;
.source "RestartableNonResettableInputStream.java"

.field private buffer:[B

.field private eof:Z

.field private input:Ljava/io/InputStream;

.field private length:I

.field private offset:I

.method public constructor <init>(Ljava/io/InputStream;I)V
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L5
  .registers 7
  .line 36
    invoke-direct { p0 }, Lcom/baidubce/internal/RestartableInputStream;-><init>()V
    const/4 v0, 0
  .line 28
    iput v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->offset:I
  .line 30
    iput v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->length:I
  .line 32
    iput-boolean v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->eof:Z
  .line 37
    const-string v1, "input should not be null."
    invoke-static { p1, v1 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v1, 1
    if-ltz p2, :L0
    move v0, v1
  :L0
  .line 38
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "bufferSize should not be negative: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v0, v2 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 39
    new-array v0, p2, [B
    iput-object v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->buffer:[B
  .line 40
    iput-object p1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->input:Ljava/io/InputStream;
  :L1
  .line 41
    iget p1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->length:I
    if-ge p1, p2, :L6
  :L2
  .line 44
    iget-object v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->input:Ljava/io/InputStream;
    iget-object v2, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->buffer:[B
    sub-int v3, p2, p1
    invoke-virtual { v0, v2, p1, v3 }, Ljava/io/InputStream;->read([BII)I
    move-result p1
  :L3
    if-gez p1, :L4
  .line 49
    iput-boolean v1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->eof:Z
    return-void
  :L4
  .line 52
    iget v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->length:I
    add-int/2addr v0, p1
    iput v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->length:I
    goto :L1
  :L5
    move-exception p1
  .line 46
    new-instance p2, Lcom/baidubce/BceClientException;
    const-string v0, "Fail to read data from input."
    invoke-direct { p2, v0, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
  :L6
    return-void
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 113
    iget-object v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->input:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
    return-void
.end method

.method public read()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 96
    iget v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->offset:I
    iget v1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->length:I
    if-ge v0, v1, :L0
  .line 97
    iget-object v1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->buffer:[B
    add-int/lit8 v2, v0, 1
    iput v2, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->offset:I
    aget-byte v0, v1, v0
    and-int/lit16 v0, v0, 255
    return v0
  :L0
  .line 99
    iget-boolean v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->eof:Z
    const/4 v1, -1
    if-eqz v0, :L1
    return v1
  :L1
  .line 102
    iget-object v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->input:Ljava/io/InputStream;
    invoke-virtual { v0 }, Ljava/io/InputStream;->read()I
    move-result v0
    if-gez v0, :L2
    const/4 v0, 1
  .line 104
    iput-boolean v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->eof:Z
    return v1
  :L2
    const/4 v1, 0
  .line 107
    iput-object v1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->buffer:[B
    return v0
.end method

.method public read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 66
    const-string v0, "b should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    if-ltz p2, :L6
    if-ltz p3, :L6
  .line 67
    array-length v0, p1
    sub-int/2addr v0, p2
    if-gt p3, v0, :L6
    if-nez p3, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 73
    iget v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->offset:I
    iget v1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->length:I
    if-ge v0, v1, :L3
    sub-int/2addr v1, v0
    if-le v1, p3, :L1
    goto :L2
  :L1
    move p3, v1
  :L2
  .line 78
    iget-object v1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->buffer:[B
    invoke-static { v1, v0, p1, p2, p3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 79
    iget p1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->offset:I
    add-int/2addr p1, p3
    iput p1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->offset:I
    return p3
  :L3
  .line 82
    iget-boolean v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->eof:Z
    const/4 v1, -1
    if-eqz v0, :L4
    return v1
  :L4
  .line 85
    iget-object v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->input:Ljava/io/InputStream;
    invoke-virtual { v0, p1, p2, p3 }, Ljava/io/InputStream;->read([BII)I
    move-result p1
    if-gez p1, :L5
    const/4 p1, 1
  .line 87
    iput-boolean p1, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->eof:Z
    return v1
  :L5
    const/4 p2, 0
  .line 90
    iput-object p2, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->buffer:[B
    return p1
  :L6
  .line 68
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;
    invoke-direct { p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>()V
    throw p1
.end method

.method public restart()V
  .registers 3
  .line 58
    iget-object v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->buffer:[B
    if-eqz v0, :L0
    const/4 v0, 0
  .line 61
    iput v0, p0, Lcom/baidubce/internal/RestartableNonResettableInputStream;->offset:I
    return-void
  :L0
  .line 59
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Fail to restart. Input buffer exhausted."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
