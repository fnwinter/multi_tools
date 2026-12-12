.class Lcom/baidubce/auth/NTLMEngineImpl$MD4;
.super Ljava/lang/Object;
.source "NTLMEngineImpl.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/auth/NTLMEngineImpl;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "MD4"
.end annotation

.field protected A:I

.field protected B:I

.field protected C:I

.field protected D:I

.field protected count:J

.field protected dataBuffer:[B

.method constructor <init>()V
  .registers 3
  .line 1520
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const v0, 1732584193
  .line 1513
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    const v0, -271733879
  .line 1514
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    const v0, -1732584194
  .line 1515
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    const v0, 271733878
  .line 1516
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    const-wide/16 v0, 0
  .line 1517
    iput-wide v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->count:J
    const/16 v0, 64
  .line 1518
    new-array v0, v0, [B
    iput-object v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->dataBuffer:[B
    return-void
.end method

.method getOutput()[B
  .registers 10
  .line 1554
    iget-wide v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->count:J
    const-wide/16 v2, 63
    and-long/2addr v0, v2
    long-to-int v0, v0
    const/16 v1, 56
    if-ge v0, v1, :L0
    sub-int/2addr v1, v0
    goto :L1
  :L0
    rsub-int/lit8 v1, v0, 120
  :L1
    add-int/lit8 v0, v1, 8
  .line 1556
    new-array v0, v0, [B
    const/16 v2, -128
    const/4 v3, 0
  .line 1559
    aput-byte v2, v0, v3
    move v2, v3
  :L2
    const/16 v4, 8
    if-ge v2, v4, :L3
    add-int v4, v1, v2
  .line 1562
    iget-wide v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->count:J
    const-wide/16 v7, 8
    mul-long/2addr v5, v7
    mul-int/lit8 v7, v2, 8
    ushr-long/2addr v5, v7
    long-to-int v5, v5
    int-to-byte v5, v5
    aput-byte v5, v0, v4
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
  .line 1566
    invoke-virtual { p0, v0 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->update([B)V
    const/16 v0, 16
  .line 1569
    new-array v0, v0, [B
  .line 1570
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v0, v1, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->writeULong([BII)V
  .line 1571
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    const/4 v2, 4
    invoke-static { v0, v1, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->writeULong([BII)V
  .line 1572
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v0, v1, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->writeULong([BII)V
  .line 1573
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    const/16 v2, 12
    invoke-static { v0, v1, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->writeULong([BII)V
    return-object v0
.end method

.method protected processBuffer()V
  .registers 8
    const/16 v0, 16
  .line 1579
    new-array v1, v0, [I
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L1
  .line 1582
    iget-object v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->dataBuffer:[B
    mul-int/lit8 v4, v2, 4
    aget-byte v5, v3, v4
    and-int/lit16 v5, v5, 255
    add-int/lit8 v6, v4, 1
    aget-byte v6, v3, v6
    and-int/lit16 v6, v6, 255
    shl-int/lit8 v6, v6, 8
    add-int/2addr v5, v6
    add-int/lit8 v6, v4, 2
    aget-byte v6, v3, v6
    and-int/lit16 v6, v6, 255
    shl-int/2addr v6, v0
    add-int/2addr v5, v6
    add-int/lit8 v4, v4, 3
    aget-byte v3, v3, v4
    and-int/lit16 v3, v3, 255
    shl-int/lit8 v3, v3, 24
    add-int/2addr v5, v3
    aput v5, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 1588
    iget v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1589
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1590
    iget v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1591
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1592
    invoke-virtual { p0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->round1([I)V
  .line 1593
    invoke-virtual { p0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->round2([I)V
  .line 1594
    invoke-virtual { p0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->round3([I)V
  .line 1595
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    add-int/2addr v1, v0
    iput v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1596
    iget v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    add-int/2addr v0, v2
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1597
    iget v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    add-int/2addr v0, v3
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1598
    iget v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    add-int/2addr v0, v4
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    return-void
.end method

.method protected round1([I)V
  .registers 10
  .line 1603
    iget v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v1, v2, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v1
    add-int/2addr v0, v1
    const/4 v1, 0
    aget v1, p1, v1
    add-int/2addr v0, v1
    const/4 v1, 3
    invoke-static { v0, v1 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v0
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1604
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v0, v3, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v0
    add-int/2addr v2, v0
    const/4 v0, 1
    aget v0, p1, v0
    add-int/2addr v2, v0
    const/4 v0, 7
    invoke-static { v2, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v2
    iput v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1605
    iget v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v2, v4, v5 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v2
    add-int/2addr v3, v2
    const/4 v2, 2
    aget v2, p1, v2
    add-int/2addr v3, v2
    const/16 v2, 11
    invoke-static { v3, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v3
    iput v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1606
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v3, v5, v6 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v3
    add-int/2addr v4, v3
    aget v3, p1, v1
    add-int/2addr v4, v3
    const/16 v3, 19
    invoke-static { v4, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1608
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v4
    add-int/2addr v5, v4
    const/4 v4, 4
    aget v4, p1, v4
    add-int/2addr v5, v4
    invoke-static { v5, v1 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1609
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v4
    add-int/2addr v5, v4
    const/4 v4, 5
    aget v4, p1, v4
    add-int/2addr v5, v4
    invoke-static { v5, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1610
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v4
    add-int/2addr v5, v4
    const/4 v4, 6
    aget v4, p1, v4
    add-int/2addr v5, v4
    invoke-static { v5, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1611
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v4
    add-int/2addr v5, v4
    aget v4, p1, v0
    add-int/2addr v5, v4
    invoke-static { v5, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1613
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v4
    add-int/2addr v5, v4
    const/16 v4, 8
    aget v4, p1, v4
    add-int/2addr v5, v4
    invoke-static { v5, v1 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1614
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v4
    add-int/2addr v5, v4
    const/16 v4, 9
    aget v4, p1, v4
    add-int/2addr v5, v4
    invoke-static { v5, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1615
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v4
    add-int/2addr v5, v4
    const/16 v4, 10
    aget v4, p1, v4
    add-int/2addr v5, v4
    invoke-static { v5, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1616
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v4
    add-int/2addr v5, v4
    aget v4, p1, v2
    add-int/2addr v5, v4
    invoke-static { v5, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1618
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v4
    add-int/2addr v5, v4
    const/16 v4, 12
    aget v4, p1, v4
    add-int/2addr v5, v4
    invoke-static { v5, v1 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v1
    iput v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1619
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v1, v5, v6 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v1
    add-int/2addr v4, v1
    const/16 v1, 13
    aget v1, p1, v1
    add-int/2addr v4, v1
    invoke-static { v4, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v0
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1620
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v0, v4, v5 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v0
    add-int/2addr v1, v0
    const/16 v0, 14
    aget v0, p1, v0
    add-int/2addr v1, v0
    invoke-static { v1, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v0
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1621
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v0, v2, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->F(III)I
    move-result v0
    add-int/2addr v1, v0
    const/16 v0, 15
    aget p1, p1, v0
    add-int/2addr v1, p1
    invoke-static { v1, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result p1
    iput p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    return-void
.end method

.method protected round2([I)V
  .registers 11
  .line 1625
    iget v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v1, v2, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v1
    add-int/2addr v0, v1
    const/4 v1, 0
    aget v1, p1, v1
    add-int/2addr v0, v1
    const v1, 1518500249
    add-int/2addr v0, v1
    const/4 v2, 3
    invoke-static { v0, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v0
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1626
    iget v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v0, v4, v5 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v0
    add-int/2addr v3, v0
    const/4 v0, 4
    aget v0, p1, v0
    add-int/2addr v3, v0
    add-int/2addr v3, v1
    const/4 v0, 5
    invoke-static { v3, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v3
    iput v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1627
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v3, v5, v6 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v3
    add-int/2addr v4, v3
    const/16 v3, 8
    aget v3, p1, v3
    add-int/2addr v4, v3
    add-int/2addr v4, v1
    const/16 v3, 9
    invoke-static { v4, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1628
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v4
    add-int/2addr v5, v4
    const/16 v4, 12
    aget v4, p1, v4
    add-int/2addr v5, v4
    add-int/2addr v5, v1
    const/16 v4, 13
    invoke-static { v5, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1630
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v5
    add-int/2addr v6, v5
    const/4 v5, 1
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1631
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v5
    add-int/2addr v6, v5
    aget v5, p1, v0
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1632
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v5
    add-int/2addr v6, v5
    aget v5, p1, v3
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1633
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v5
    add-int/2addr v6, v5
    aget v5, p1, v4
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1635
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v5
    add-int/2addr v6, v5
    const/4 v5, 2
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1636
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v5
    add-int/2addr v6, v5
    const/4 v5, 6
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1637
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v5
    add-int/2addr v6, v5
    const/16 v5, 10
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1638
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v5
    add-int/2addr v6, v5
    const/16 v5, 14
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1640
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v5
    add-int/2addr v6, v5
    aget v5, p1, v2
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v2
    iput v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1641
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v2, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v2
    add-int/2addr v5, v2
    const/4 v2, 7
    aget v2, p1, v2
    add-int/2addr v5, v2
    add-int/2addr v5, v1
    invoke-static { v5, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v0
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1642
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v0, v5, v6 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v0
    add-int/2addr v2, v0
    const/16 v0, 11
    aget v0, p1, v0
    add-int/2addr v2, v0
    add-int/2addr v2, v1
    invoke-static { v2, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v0
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1643
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v0, v3, v5 }, Lcom/baidubce/auth/NTLMEngineImpl;->G(III)I
    move-result v0
    add-int/2addr v2, v0
    const/16 v0, 15
    aget p1, p1, v0
    add-int/2addr v2, p1
    add-int/2addr v2, v1
    invoke-static { v2, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result p1
    iput p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    return-void
.end method

.method protected round3([I)V
  .registers 11
  .line 1648
    iget v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v1, v2, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v1
    add-int/2addr v0, v1
    const/4 v1, 0
    aget v1, p1, v1
    add-int/2addr v0, v1
    const v1, 1859775393
    add-int/2addr v0, v1
    const/4 v2, 3
    invoke-static { v0, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v0
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1649
    iget v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v0, v4, v5 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v0
    add-int/2addr v3, v0
    const/16 v0, 8
    aget v0, p1, v0
    add-int/2addr v3, v0
    add-int/2addr v3, v1
    const/16 v0, 9
    invoke-static { v3, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v3
    iput v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1650
    iget v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v3, v5, v6 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v3
    add-int/2addr v4, v3
    const/4 v3, 4
    aget v3, p1, v3
    add-int/2addr v4, v3
    add-int/2addr v4, v1
    const/16 v3, 11
    invoke-static { v4, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v4
    iput v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1651
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v4, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v4
    add-int/2addr v5, v4
    const/16 v4, 12
    aget v4, p1, v4
    add-int/2addr v5, v4
    add-int/2addr v5, v1
    const/16 v4, 15
    invoke-static { v5, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1653
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v5
    add-int/2addr v6, v5
    const/4 v5, 2
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1654
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v5
    add-int/2addr v6, v5
    const/16 v5, 10
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1655
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v5
    add-int/2addr v6, v5
    const/4 v5, 6
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1656
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v5
    add-int/2addr v6, v5
    const/16 v5, 14
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1658
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v5
    add-int/2addr v6, v5
    const/4 v5, 1
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1659
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v5
    add-int/2addr v6, v5
    aget v5, p1, v0
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1660
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v5
    add-int/2addr v6, v5
    const/4 v5, 5
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1661
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v5
    add-int/2addr v6, v5
    const/16 v5, 13
    aget v5, p1, v5
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v5
    iput v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
  .line 1663
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v8, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    invoke-static { v5, v7, v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v5
    add-int/2addr v6, v5
    aget v5, p1, v2
    add-int/2addr v6, v5
    add-int/2addr v6, v1
    invoke-static { v6, v2 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v2
    iput v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
  .line 1664
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v7, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    invoke-static { v2, v6, v7 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v2
    add-int/2addr v5, v2
    aget v2, p1, v3
    add-int/2addr v5, v2
    add-int/2addr v5, v1
    invoke-static { v5, v0 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v0
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
  .line 1665
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    iget v6, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    invoke-static { v0, v5, v6 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v0
    add-int/2addr v2, v0
    const/4 v0, 7
    aget v0, p1, v0
    add-int/2addr v2, v0
    add-int/2addr v2, v1
    invoke-static { v2, v3 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result v0
    iput v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->C:I
  .line 1666
    iget v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    iget v3, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->D:I
    iget v5, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->A:I
    invoke-static { v0, v3, v5 }, Lcom/baidubce/auth/NTLMEngineImpl;->H(III)I
    move-result v0
    add-int/2addr v2, v0
    aget p1, p1, v4
    add-int/2addr v2, p1
    add-int/2addr v2, v1
    invoke-static { v2, v4 }, Lcom/baidubce/auth/NTLMEngineImpl;->rotintlft(II)I
    move-result p1
    iput p1, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->B:I
    return-void
.end method

.method update([B)V
  .registers 10
  .line 1527
    iget-wide v0, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->count:J
    const-wide/16 v2, 63
    and-long/2addr v0, v2
    long-to-int v0, v0
    const/4 v1, 0
    move v2, v1
  :L0
  .line 1529
    array-length v3, p1
    sub-int/2addr v3, v2
    add-int/2addr v3, v0
    iget-object v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->dataBuffer:[B
    array-length v5, v4
    if-lt v3, v5, :L1
  .line 1533
    array-length v3, v4
    sub-int/2addr v3, v0
  .line 1534
    invoke-static { p1, v2, v4, v0, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 1535
    iget-wide v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->count:J
    int-to-long v6, v3
    add-long/2addr v4, v6
    iput-wide v4, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->count:J
    add-int/2addr v2, v3
  .line 1538
    invoke-virtual { p0 }, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->processBuffer()V
    move v0, v1
    goto :L0
  :L1
  .line 1543
    array-length v1, p1
    if-ge v2, v1, :L2
  .line 1544
    array-length v1, p1
    sub-int/2addr v1, v2
  .line 1545
    invoke-static { p1, v2, v4, v0, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 1546
    iget-wide v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->count:J
    int-to-long v0, v1
    add-long/2addr v2, v0
    iput-wide v2, p0, Lcom/baidubce/auth/NTLMEngineImpl$MD4;->count:J
  :L2
    return-void
.end method
