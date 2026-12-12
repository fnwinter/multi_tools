.class Landroidx/recyclerview/widget/ChildHelper$Bucket;
.super Ljava/lang/Object;
.source "ChildHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/recyclerview/widget/ChildHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "Bucket"
.end annotation

.field final static BITS_PER_WORD:I = 64

.field final static LAST_BIT:J = 0x8000000000000000L

.field mData:J

.field mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;

.method constructor <init>()V
  .registers 3
  .line 395
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-wide/16 v0, 0
  .line 401
    iput-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    return-void
.end method

.method private ensureNext()V
  .registers 2
  .line 415
    iget-object v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    if-nez v0, :L0
  .line 416
    new-instance v0, Landroidx/recyclerview/widget/ChildHelper$Bucket;
    invoke-direct { v0 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;-><init>()V
    iput-object v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
  :L0
    return-void
.end method

.method clear(I)V
  .registers 6
    const/16 v0, 64
    if-lt p1, v0, :L1
  .line 422
    iget-object v1, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    if-eqz v1, :L0
    sub-int/2addr p1, v0
  .line 423
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->clear(I)V
  :L0
    return-void
  :L1
  .line 426
    iget-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    const-wide/16 v2, 1
    shl-long/2addr v2, p1
    not-long v2, v2
    and-long/2addr v0, v2
    iput-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    return-void
.end method

.method countOnesBefore(I)I
  .registers 8
  .line 493
    iget-object v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    const/16 v1, 64
    const-wide/16 v2, 1
    if-nez v0, :L1
    if-lt p1, v1, :L0
  .line 495
    iget-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    invoke-static { v0, v1 }, Ljava/lang/Long;->bitCount(J)I
    move-result p1
    return p1
  :L0
  .line 497
    iget-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    shl-long v4, v2, p1
    sub-long/2addr v4, v2
    and-long/2addr v0, v4
    invoke-static { v0, v1 }, Ljava/lang/Long;->bitCount(J)I
    move-result p1
    return p1
  :L1
    if-ge p1, v1, :L2
  .line 500
    iget-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    shl-long v4, v2, p1
    sub-long/2addr v4, v2
    and-long/2addr v0, v4
    invoke-static { v0, v1 }, Ljava/lang/Long;->bitCount(J)I
    move-result p1
    return p1
  :L2
    sub-int/2addr p1, v1
  .line 502
    invoke-virtual { v0, p1 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->countOnesBefore(I)I
    move-result p1
    iget-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    invoke-static { v0, v1 }, Ljava/lang/Long;->bitCount(J)I
    move-result v0
    add-int/2addr p1, v0
    return p1
.end method

.method get(I)Z
  .registers 6
    const/16 v0, 64
    if-lt p1, v0, :L0
  .line 433
    invoke-direct { p0 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->ensureNext()V
  .line 434
    iget-object v1, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    sub-int/2addr p1, v0
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->get(I)Z
    move-result p1
    return p1
  :L0
  .line 436
    iget-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    const-wide/16 v2, 1
    shl-long/2addr v2, p1
    and-long/2addr v0, v2
    const-wide/16 v2, 0
    cmp-long p1, v0, v2
    if-eqz p1, :L1
    const/4 p1, 1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method insert(IZ)V
  .registers 12
    const/16 v0, 64
    if-lt p1, v0, :L0
  .line 449
    invoke-direct { p0 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->ensureNext()V
  .line 450
    iget-object v1, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    sub-int/2addr p1, v0
    invoke-virtual { v1, p1, p2 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->insert(IZ)V
    return-void
  :L0
  .line 452
    iget-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    const-wide/high16 v2, -32768
    and-long/2addr v2, v0
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    const/4 v3, 1
    const/4 v4, 0
    if-eqz v2, :L1
    move v2, v3
    goto :L2
  :L1
    move v2, v4
  :L2
    const-wide/16 v5, 1
    shl-long v7, v5, p1
    sub-long/2addr v7, v5
    and-long v5, v0, v7
    not-long v7, v7
    and-long/2addr v0, v7
    shl-long/2addr v0, v3
    or-long/2addr v0, v5
  .line 456
    iput-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    if-eqz p2, :L3
  .line 458
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->set(I)V
    goto :L4
  :L3
  .line 460
    invoke-virtual { p0, p1 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->clear(I)V
  :L4
    if-nez v2, :L6
  .line 462
    iget-object p1, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    if-eqz p1, :L5
    goto :L6
  :L5
    return-void
  :L6
  .line 463
    invoke-direct { p0 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->ensureNext()V
  .line 464
    iget-object p1, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    invoke-virtual { p1, v4, v2 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->insert(IZ)V
    return-void
.end method

.method remove(I)Z
  .registers 12
    const/16 v0, 64
    if-lt p1, v0, :L0
  .line 471
    invoke-direct { p0 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->ensureNext()V
  .line 472
    iget-object v1, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    sub-int/2addr p1, v0
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->remove(I)Z
    move-result p1
    return p1
  :L0
    const-wide/16 v0, 1
    shl-long v2, v0, p1
  .line 475
    iget-wide v4, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    and-long v6, v4, v2
    const-wide/16 v8, 0
    cmp-long p1, v6, v8
    const/4 v6, 1
    const/4 v7, 0
    if-eqz p1, :L1
    move p1, v6
    goto :L2
  :L1
    move p1, v7
  :L2
    not-long v8, v2
    and-long/2addr v4, v8
  .line 476
    iput-wide v4, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    sub-long/2addr v2, v0
    and-long v0, v4, v2
    not-long v2, v2
    and-long/2addr v2, v4
  .line 480
    invoke-static { v2, v3, v6 }, Ljava/lang/Long;->rotateRight(JI)J
    move-result-wide v2
    or-long/2addr v0, v2
  .line 481
    iput-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
  .line 482
    iget-object v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    if-eqz v0, :L4
  .line 483
    invoke-virtual { v0, v7 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->get(I)Z
    move-result v0
    if-eqz v0, :L3
    const/16 v0, 63
  .line 484
    invoke-virtual { p0, v0 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->set(I)V
  :L3
  .line 486
    iget-object v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    invoke-virtual { v0, v7 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->remove(I)Z
  :L4
    return p1
.end method

.method reset()V
  .registers 3
    const-wide/16 v0, 0
  .line 441
    iput-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
  .line 442
    iget-object v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    if-eqz v0, :L0
  .line 443
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->reset()V
  :L0
    return-void
.end method

.method set(I)V
  .registers 6
    const/16 v0, 64
    if-lt p1, v0, :L0
  .line 407
    invoke-direct { p0 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->ensureNext()V
  .line 408
    iget-object v1, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    sub-int/2addr p1, v0
    invoke-virtual { v1, p1 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->set(I)V
    return-void
  :L0
  .line 410
    iget-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    const-wide/16 v2, 1
    shl-long/2addr v2, p1
    or-long/2addr v0, v2
    iput-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 4
  .line 508
    iget-object v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    if-nez v0, :L0
    iget-wide v0, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    invoke-static { v0, v1 }, Ljava/lang/Long;->toBinaryString(J)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
  .line 509
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mNext:Landroidx/recyclerview/widget/ChildHelper$Bucket;
    invoke-virtual { v1 }, Landroidx/recyclerview/widget/ChildHelper$Bucket;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string/jumbo v1, "xx"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v1, p0, Landroidx/recyclerview/widget/ChildHelper$Bucket;->mData:J
    invoke-static { v1, v2 }, Ljava/lang/Long;->toBinaryString(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
