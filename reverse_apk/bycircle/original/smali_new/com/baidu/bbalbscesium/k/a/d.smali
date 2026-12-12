.class Lcom/baidu/bbalbscesium/k/a/d;
.super Lcom/baidu/bbalbscesium/k/a/f;
.source ""

.field protected d:[B

.field private e:[B

.field private f:[B

.method constructor <init>(Lcom/baidu/bbalbscesium/k/a/b;)V
  .registers 3
    invoke-direct { p0, p1 }, Lcom/baidu/bbalbscesium/k/a/f;-><init>(Lcom/baidu/bbalbscesium/k/a/b;)V
    const/4 p1, 0
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/a/d;->f:[B
    iget p1, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    new-array v0, p1, [B
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/a/d;->e:[B
    new-array p1, p1, [B
    iput-object p1, p0, Lcom/baidu/bbalbscesium/k/a/d;->d:[B
    return-void
.end method

.method a(ZLjava/lang/String;[B[B)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/security/InvalidKeyException;
    }
  .end annotation
  .registers 7
    if-eqz p3, :L0
    if-eqz p4, :L0
    array-length v0, p4
    iget v1, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    if-ne v0, v1, :L0
    iput-object p4, p0, Lcom/baidu/bbalbscesium/k/a/f;->c:[B
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/k/a/d;->e()V
    iget-object p4, p0, Lcom/baidu/bbalbscesium/k/a/f;->a:Lcom/baidu/bbalbscesium/k/a/b;
    invoke-virtual { p4, p1, p2, p3 }, Lcom/baidu/bbalbscesium/k/a/b;->a(ZLjava/lang/String;[B)V
    return-void
  :L0
    new-instance p1, Ljava/security/InvalidKeyException;
    const-string p2, "Internal error"
    invoke-direct { p1, p2 }, Ljava/security/InvalidKeyException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method a([BII[BI)V
  .registers 12
    add-int/2addr p3, p2
    if-ne p1, p4, :L0
    if-lt p2, p5, :L0
    sub-int v0, p2, p5
    iget v1, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    if-ge v0, v1, :L0
    invoke-virtual { p1 }, [B->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [B
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-ge p2, p3, :L6
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/a/f;->a:Lcom/baidu/bbalbscesium/k/a/b;
    iget-object v2, p0, Lcom/baidu/bbalbscesium/k/a/d;->e:[B
    const/4 v3, 0
    invoke-virtual { v1, p1, p2, v2, v3 }, Lcom/baidu/bbalbscesium/k/a/b;->a([BI[BI)V
    move v1, v3
  :L2
    iget v2, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    if-ge v1, v2, :L3
    add-int v2, v1, p5
    iget-object v4, p0, Lcom/baidu/bbalbscesium/k/a/d;->e:[B
    aget-byte v4, v4, v1
    iget-object v5, p0, Lcom/baidu/bbalbscesium/k/a/d;->d:[B
    aget-byte v5, v5, v1
    xor-int/2addr v4, v5
    int-to-byte v4, v4
    aput-byte v4, p4, v2
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/a/d;->d:[B
    if-nez v0, :L4
    invoke-static { p1, p2, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    goto :L5
  :L4
    invoke-static { v0, p2, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  :L5
    iget v1, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    add-int/2addr p2, v1
    add-int/2addr p5, v1
    goto :L1
  :L6
    return-void
.end method

.method c()Ljava/lang/String;
  .registers 2
    const-string v0, "CBC"
    return-object v0
.end method

.method c([BII[BI)V
  .registers 11
    add-int/2addr p3, p2
  :L0
    if-ge p2, p3, :L3
    const/4 v0, 0
    move v1, v0
  :L1
    iget v2, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    if-ge v1, v2, :L2
    iget-object v2, p0, Lcom/baidu/bbalbscesium/k/a/d;->e:[B
    add-int v3, v1, p2
    aget-byte v3, p1, v3
    iget-object v4, p0, Lcom/baidu/bbalbscesium/k/a/d;->d:[B
    aget-byte v4, v4, v1
    xor-int/2addr v3, v4
    int-to-byte v3, v3
    aput-byte v3, v2, v1
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/a/f;->a:Lcom/baidu/bbalbscesium/k/a/b;
    iget-object v2, p0, Lcom/baidu/bbalbscesium/k/a/d;->e:[B
    invoke-virtual { v1, v2, v0, p4, p5 }, Lcom/baidu/bbalbscesium/k/a/b;->b([BI[BI)V
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/a/d;->d:[B
    iget v2, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    invoke-static { p4, p5, v1, v0, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    iget v0, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    add-int/2addr p2, v0
    add-int/2addr p5, v0
    goto :L0
  :L3
    return-void
.end method

.method e()V
  .registers 5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/a/f;->c:[B
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/a/d;->d:[B
    iget v2, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    const/4 v3, 0
    invoke-static { v0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-void
.end method

.method f()V
  .registers 5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/a/d;->f:[B
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/a/d;->d:[B
    iget v2, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    const/4 v3, 0
    invoke-static { v0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-void
.end method

.method g()V
  .registers 5
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/a/d;->f:[B
    if-nez v0, :L0
    iget v0, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    new-array v0, v0, [B
    iput-object v0, p0, Lcom/baidu/bbalbscesium/k/a/d;->f:[B
  :L0
    iget-object v0, p0, Lcom/baidu/bbalbscesium/k/a/d;->d:[B
    iget-object v1, p0, Lcom/baidu/bbalbscesium/k/a/d;->f:[B
    iget v2, p0, Lcom/baidu/bbalbscesium/k/a/f;->b:I
    const/4 v3, 0
    invoke-static { v0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-void
.end method
