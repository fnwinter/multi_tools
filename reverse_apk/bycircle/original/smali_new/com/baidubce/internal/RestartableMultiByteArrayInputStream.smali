.class public Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;
.super Lcom/baidubce/internal/RestartableInputStream;
.source "RestartableMultiByteArrayInputStream.java"

.field private blockSize:I

.field private byteArrayList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "[B>;"
    }
  .end annotation
.end field

.field private length:J

.field private pos:J

.method public constructor <init>(Ljava/util/List;J)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "[B>;J)V"
    }
  .end annotation
  .registers 11
  .line 31
    invoke-direct { p0 }, Lcom/baidubce/internal/RestartableInputStream;-><init>()V
    const-wide/16 v0, 0
  .line 27
    iput-wide v0, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->pos:J
  .line 32
    const-string v2, "byteArrayList should not be null."
    invoke-static { p1, v2 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 33
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    const/4 v3, 1
    xor-int/2addr v2, v3
    const-string v4, "byteArrayList should not be empty."
    invoke-static { v2, v4 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 35
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    const/4 v5, 0
    if-eqz v4, :L2
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, [B
  .line 36
    const-string v6, "byteArrayList should not contain null element."
    invoke-static { v4, v6 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 37
    array-length v6, v4
    if-lez v6, :L1
    move v5, v3
  :L1
    const-string v6, "byteArrayList should not contain empty byte array."
    invoke-static { v5, v6 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 38
    array-length v4, v4
    int-to-long v4, v4
    add-long/2addr v0, v4
    goto :L0
  :L2
    cmp-long v2, v0, p2
    if-ltz v2, :L3
    move v2, v3
    goto :L4
  :L3
    move v2, v5
  :L4
  .line 41
    invoke-static { p2, p3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v4
  .line 42
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    filled-new-array { v4, v0 }, [Ljava/lang/Object;
    move-result-object v0
  .line 40
    const-string v1, "The specified length(%s) is greater than the total length(%s) of elements in byteArrayList."
    invoke-static { v2, v1, v0 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V
  .line 43
    invoke-interface { p1, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [B
    array-length v0, v0
    iput v0, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->blockSize:I
    move v0, v3
  :L5
  .line 44
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v1
    sub-int/2addr v1, v3
    if-ge v0, v1, :L8
  .line 45
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [B
    array-length v1, v1
  .line 46
    iget v2, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->blockSize:I
    if-ne v1, v2, :L6
    move v4, v3
    goto :L7
  :L6
    move v4, v5
  :L7
  .line 48
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
  .line 49
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    filled-new-array { v2, v6, v1 }, [Ljava/lang/Object;
    move-result-object v1
  .line 46
    const-string v2, "All elements in byteArrayList except the last one should have the same length. The first element's length is %s but the %sth element's length is %s."
    invoke-static { v4, v2, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V
    add-int/lit8 v0, v0, 1
    goto :L5
  :L8
  .line 51
    iput-object p1, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->byteArrayList:Ljava/util/List;
  .line 52
    iput-wide p2, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->length:J
    return-void
.end method

.method public read()I
  .registers 7
  .line 89
    iget-wide v0, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->pos:J
    iget-wide v2, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->length:J
    cmp-long v2, v0, v2
    if-nez v2, :L0
    const/4 v0, -1
    return v0
  :L0
  .line 92
    iget v2, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->blockSize:I
    int-to-long v3, v2
    div-long v3, v0, v3
    long-to-int v3, v3
    int-to-long v4, v2
  .line 93
    rem-long v4, v0, v4
    long-to-int v2, v4
    const-wide/16 v4, 1
    add-long/2addr v0, v4
  .line 94
    iput-wide v0, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->pos:J
  .line 95
    iget-object v0, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->byteArrayList:Ljava/util/List;
    invoke-interface { v0, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [B
    aget-byte v0, v0, v2
    and-int/lit16 v0, v0, 255
    return v0
.end method

.method public read([BII)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 11
  .line 62
    const-string v0, "b should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    if-ltz p2, :L4
    if-ltz p3, :L4
  .line 63
    array-length v0, p1
    sub-int/2addr v0, p2
    if-gt p3, v0, :L4
  .line 66
    iget-wide v0, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->pos:J
    iget-wide v2, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->length:J
    cmp-long v0, v0, v2
    if-nez v0, :L0
    const/4 p1, -1
    return p1
  :L0
    const/4 v0, 0
  :L1
    if-lez p3, :L3
  .line 70
    iget-wide v1, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->pos:J
    iget-wide v3, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->length:J
    cmp-long v3, v1, v3
    if-gez v3, :L3
  .line 71
    iget v3, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->blockSize:I
    int-to-long v4, v3
    div-long v4, v1, v4
    long-to-int v4, v4
    int-to-long v5, v3
  .line 72
    rem-long/2addr v1, v5
    long-to-int v1, v1
  .line 73
    iget-object v2, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->byteArrayList:Ljava/util/List;
    invoke-interface { v2, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [B
  .line 74
    array-length v3, v2
    sub-int/2addr v3, v1
    if-le v3, p3, :L2
    move v3, p3
  :L2
  .line 78
    invoke-static { v2, v1, p1, p2, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 79
    iget-wide v1, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->pos:J
    int-to-long v4, v3
    add-long/2addr v1, v4
    iput-wide v1, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->pos:J
    add-int/2addr p2, v3
    sub-int/2addr p3, v3
    add-int/2addr v0, v3
    goto :L1
  :L3
    return v0
  :L4
  .line 64
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;
    invoke-direct { p1 }, Ljava/lang/IndexOutOfBoundsException;-><init>()V
    throw p1
.end method

.method public restart()V
  .registers 3
    const-wide/16 v0, 0
  .line 57
    iput-wide v0, p0, Lcom/baidubce/internal/RestartableMultiByteArrayInputStream;->pos:J
    return-void
.end method
