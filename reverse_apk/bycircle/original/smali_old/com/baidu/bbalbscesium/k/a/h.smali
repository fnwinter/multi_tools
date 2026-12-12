.class final Lcom/baidu/bbalbscesium/k/a/h;
.super Ljava/lang/Object;
.implements Lcom/baidu/bbalbscesium/k/a/i;
.source ""

.field private a:I

.method constructor <init>(I)V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput p1, p0, Lcom/baidu/bbalbscesium/k/a/h;->a:I
    return-void
.end method

.method public a(I)I
  .registers 3
    iget v0, p0, Lcom/baidu/bbalbscesium/k/a/h;->a:I
    rem-int/2addr p1, v0
    sub-int/2addr v0, p1
    return v0
.end method

.method public a([BII)I
  .registers 9
    const/4 v0, 0
    if-eqz p1, :L6
    if-nez p3, :L0
    goto :L6
  :L0
    add-int/2addr p3, p2
    add-int/lit8 v1, p3, -1
    aget-byte v1, p1, v1
    and-int/lit16 v2, v1, 255
    const/4 v3, -1
    const/4 v4, 1
    if-lt v2, v4, :L5
    iget v4, p0, Lcom/baidu/bbalbscesium/k/a/h;->a:I
    if-le v2, v4, :L1
    goto :L5
  :L1
    sub-int/2addr p3, v2
    if-ge p3, p2, :L2
    return v3
  :L2
    if-ge v0, v2, :L4
    add-int p2, p3, v0
    aget-byte p2, p1, p2
    if-eq p2, v1, :L3
    return v3
  :L3
    add-int/lit8 v0, v0, 1
    goto :L2
  :L4
    return p3
  :L5
    return v3
  :L6
    return v0
.end method

.method public b([BII)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljavax/crypto/ShortBufferException;
    }
  .end annotation
  .registers 7
    if-nez p1, :L0
    return-void
  :L0
    add-int v0, p2, p3
    array-length v1, p1
    if-gt v0, v1, :L3
    and-int/lit16 v0, p3, 255
    int-to-byte v0, v0
    const/4 v1, 0
  :L1
    if-ge v1, p3, :L2
    add-int v2, v1, p2
    aput-byte v0, p1, v2
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
    return-void
  :L3
    new-instance p1, Ljavax/crypto/ShortBufferException;
    const-string p2, "Buffer too small to hold padding"
    invoke-direct { p1, p2 }, Ljavax/crypto/ShortBufferException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
