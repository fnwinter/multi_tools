.class public Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
.super Ljava/lang/Object;
.source "BlockInfo.java"

.field private final contentLength:J

.field private final currentOffset:Ljava/util/concurrent/atomic/AtomicLong;

.field private final startOffset:J

.method public constructor <init>(JJ)V
  .registers 12
    const-wide/16 v5, 0
    move-object v0, p0
    move-wide v1, p1
    move-wide v3, p3
  .line 33
    invoke-direct/range { v0 .. v6 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;-><init>(JJJ)V
    return-void
.end method

.method public constructor <init>(JJJ)V
  .registers 11
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-wide/16 v0, 0
    cmp-long v2, p1, v0
    if-ltz v2, :L1
    cmp-long v2, p3, v0
    if-gez v2, :L0
    const-wide/16 v2, -1
    cmp-long v2, p3, v2
    if-nez v2, :L1
  :L0
    cmp-long v0, p5, v0
    if-ltz v0, :L1
  .line 42
    iput-wide p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->startOffset:J
  .line 43
    iput-wide p3, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->contentLength:J
  .line 44
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-direct { p1, p5, p6 }, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->currentOffset:Ljava/util/concurrent/atomic/AtomicLong;
    return-void
  :L1
  .line 39
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p1
.end method

.method public copy()Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
  .registers 9
  .line 76
    new-instance v7, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    iget-wide v1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->startOffset:J
    iget-wide v3, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->contentLength:J
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->currentOffset:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v5
    move-object v0, v7
    invoke-direct/range { v0 .. v6 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;-><init>(JJJ)V
    return-object v7
.end method

.method public getContentLength()J
  .registers 3
  .line 60
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->contentLength:J
    return-wide v0
.end method

.method public getCurrentOffset()J
  .registers 3
  .line 48
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->currentOffset:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v0
    return-wide v0
.end method

.method public getRangeLeft()J
  .registers 5
  .line 56
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->startOffset:J
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->currentOffset:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v2 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v2
    add-long/2addr v0, v2
    return-wide v0
.end method

.method public getRangeRight()J
  .registers 5
  .line 64
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->startOffset:J
    iget-wide v2, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->contentLength:J
    add-long/2addr v0, v2
    const-wide/16 v2, 1
    sub-long/2addr v0, v2
    return-wide v0
.end method

.method public getStartOffset()J
  .registers 3
  .line 52
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->startOffset:J
    return-wide v0
.end method

.method public increaseCurrentOffset(J)V
  .registers 4
  .line 68
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->currentOffset:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v0, p1, p2 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    return-void
.end method

.method public resetBlock()V
  .registers 4
  .line 72
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->currentOffset:Ljava/util/concurrent/atomic/AtomicLong;
    const-wide/16 v1, 0
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 4
  .line 80
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-wide v1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->startOffset:J
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getRangeRight()J
    move-result-wide v1
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")-current:"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->currentOffset:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
