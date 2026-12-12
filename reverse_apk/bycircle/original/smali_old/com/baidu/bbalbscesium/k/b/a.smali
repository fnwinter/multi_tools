.class final Lcom/baidu/bbalbscesium/k/b/a;
.super Ljava/lang/Object;
.source ""

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static a(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;I)V
  .registers 7
    if-ltz p3, :L2
    invoke-virtual { p1 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
    if-lt v0, p3, :L2
    invoke-virtual { p2 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
    if-lt v0, p3, :L2
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v0
    if-lt v0, p3, :L2
    const/4 v0, 0
  :L0
    if-ge v0, p3, :L1
    invoke-virtual { p1 }, Ljava/nio/ByteBuffer;->get()B
    move-result v1
    invoke-virtual { p2 }, Ljava/nio/ByteBuffer;->get()B
    move-result v2
    xor-int/2addr v1, v2
    int-to-byte v1, v1
    invoke-virtual { p0, v1 }, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
  :L2
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "That combination of buffers, offsets and length to xor result in out-of-bond accesses."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method
