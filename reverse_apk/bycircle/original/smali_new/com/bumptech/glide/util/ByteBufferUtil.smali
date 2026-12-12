.class public final Lcom/bumptech/glide/util/ByteBufferUtil;
.super Ljava/lang/Object;
.source "ByteBufferUtil.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;,
    Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;
  }
.end annotation

.field private final static BUFFER_REF:Ljava/util/concurrent/atomic/AtomicReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/atomic/AtomicReference<",
      "[B>;"
    }
  .end annotation
.end field

.field private final static BUFFER_SIZE:I = 16384

.method static constructor <clinit>()V
  .registers 1
  .line 20
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;
    invoke-direct { v0 }, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V
    sput-object v0, Lcom/bumptech/glide/util/ByteBufferUtil;->BUFFER_REF:Ljava/util/concurrent/atomic/AtomicReference;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static fromFile(Ljava/io/File;)Ljava/nio/ByteBuffer;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L11
  .catchall { :L1 .. :L2 } :L8
  .catchall { :L2 .. :L3 } :L7
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L5
  .catch Ljava/io/IOException; { :L5 .. :L6 } :L6
  .catchall { :L9 .. :L11 } :L11
  .catch Ljava/io/IOException; { :L13 .. :L14 } :L14
  .catch Ljava/io/IOException; { :L15 .. :L16 } :L16
  .registers 10
    const/4 v1, 0
  :L0
  .line 31
    invoke-virtual { p0 }, Ljava/io/File;->length()J
    move-result-wide v6
    const-wide/32 v2, 2147483647
    cmp-long v0, v6, v2
    if-gtz v0, :L10
    const-wide/16 v2, 0
    cmp-long v0, v6, v2
    if-eqz v0, :L9
  .line 41
    new-instance v8, Ljava/io/RandomAccessFile;
    const-string v0, "r"
    invoke-direct { v8, p0, v0 }, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
  :L1
  .line 42
    invoke-virtual { v8 }, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v2
  :L2
  .line 43
    sget-object v3, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;
    const-wide/16 v4, 0
    invoke-virtual/range { v2 .. v7 }, Ljava/nio/channels/FileChannel;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/nio/MappedByteBuffer;->load()Ljava/nio/MappedByteBuffer;
    move-result-object p0
  :L3
    if-eqz v2, :L5
  :L4
  .line 47
    invoke-virtual { v2 }, Ljava/nio/channels/FileChannel;->close()V
  :L5
  .line 54
    invoke-virtual { v8 }, Ljava/io/RandomAccessFile;->close()V
  :L6
    return-object p0
  :L7
    move-exception v0
    move-object p0, v0
    move-object v1, v2
    goto :L12
  :L8
    move-exception v0
    move-object p0, v0
    goto :L12
  :L9
  .line 38
    new-instance p0, Ljava/io/IOException;
    const-string v0, "File unsuitable for memory mapping"
    invoke-direct { p0, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p0
  :L10
  .line 34
    new-instance p0, Ljava/io/IOException;
    const-string v0, "File too large to map into memory"
    invoke-direct { p0, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p0
  :L11
    move-exception v0
    move-object p0, v0
    move-object v8, v1
  :L12
    if-eqz v1, :L14
  :L13
  .line 47
    invoke-virtual { v1 }, Ljava/nio/channels/FileChannel;->close()V
  :L14
    if-eqz v8, :L16
  :L15
  .line 54
    invoke-virtual { v8 }, Ljava/io/RandomAccessFile;->close()V
  :L16
  .line 57
    throw p0
.end method

.method public static fromStream(Ljava/io/InputStream;)Ljava/nio/ByteBuffer;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 136
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    const/16 v1, 16384
    invoke-direct { v0, v1 }, Ljava/io/ByteArrayOutputStream;-><init>(I)V
  .line 138
    sget-object v2, Lcom/bumptech/glide/util/ByteBufferUtil;->BUFFER_REF:Ljava/util/concurrent/atomic/AtomicReference;
    const/4 v3, 0
    invoke-virtual { v2, v3 }, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [B
    if-nez v2, :L0
  .line 140
    new-array v2, v1, [B
  :L0
  .line 144
    invoke-virtual { p0, v2 }, Ljava/io/InputStream;->read([B)I
    move-result v1
    const/4 v3, 0
    if-ltz v1, :L1
  .line 145
    invoke-virtual { v0, v2, v3, v1 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
    goto :L0
  :L1
  .line 148
    sget-object p0, Lcom/bumptech/glide/util/ByteBufferUtil;->BUFFER_REF:Ljava/util/concurrent/atomic/AtomicReference;
    invoke-virtual { p0, v2 }, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
  .line 150
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
  .line 153
    array-length v0, p0
    invoke-static { v0 }, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;
    move-result-object p0
    invoke-virtual { p0, v3 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    move-result-object p0
    check-cast p0, Ljava/nio/ByteBuffer;
    return-object p0
.end method

.method private static getSafeArray(Ljava/nio/ByteBuffer;)Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;
  .registers 4
  .line 158
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->isReadOnly()Z
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->hasArray()Z
    move-result v0
    if-eqz v0, :L0
  .line 159
    new-instance v0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->array()[B
    move-result-object v1
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->arrayOffset()I
    move-result v2
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->limit()I
    move-result p0
    invoke-direct { v0, v1, v2, p0 }, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;-><init>([BII)V
    return-object v0
  :L0
    const/4 p0, 0
    return-object p0
.end method

.method public static toBytes(Ljava/nio/ByteBuffer;)[B
  .registers 3
  .line 117
    invoke-static { p0 }, Lcom/bumptech/glide/util/ByteBufferUtil;->getSafeArray(Ljava/nio/ByteBuffer;)Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;
    move-result-object v0
    if-eqz v0, :L0
  .line 118
    iget v1, v0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;->offset:I
    if-nez v1, :L0
    iget v1, v0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;->limit:I
    iget-object v0, v0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;->data:[B
    array-length v0, v0
    if-ne v1, v0, :L0
  .line 119
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->array()[B
    move-result-object p0
    return-object p0
  :L0
  .line 121
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;
    move-result-object p0
  .line 122
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->limit()I
    move-result v0
    new-array v0, v0, [B
    const/4 v1, 0
  .line 123
    invoke-virtual { p0, v1 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
  .line 124
    invoke-virtual { p0, v0 }, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;
    return-object v0
.end method

.method public static toFile(Ljava/nio/ByteBuffer;Ljava/io/File;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L7
  .catchall { :L1 .. :L2 } :L6
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L4
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L5
  .catch Ljava/io/IOException; { :L9 .. :L10 } :L10
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L12
  .registers 6
    const/4 v0, 0
  .line 63
    invoke-virtual { p0, v0 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    const/4 v1, 0
  :L0
  .line 67
    new-instance v2, Ljava/io/RandomAccessFile;
    const-string v3, "rw"
    invoke-direct { v2, p1, v3 }, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
  :L1
  .line 68
    invoke-virtual { v2 }, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;
    move-result-object v1
  .line 69
    invoke-virtual { v1, p0 }, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I
  .line 70
    invoke-virtual { v1, v0 }, Ljava/nio/channels/FileChannel;->force(Z)V
  .line 71
    invoke-virtual { v1 }, Ljava/nio/channels/FileChannel;->close()V
  .line 72
    invoke-virtual { v2 }, Ljava/io/RandomAccessFile;->close()V
  :L2
    if-eqz v1, :L4
  :L3
  .line 76
    invoke-virtual { v1 }, Ljava/nio/channels/FileChannel;->close()V
  :L4
  .line 83
    invoke-virtual { v2 }, Ljava/io/RandomAccessFile;->close()V
  :L5
    return-void
  :L6
    move-exception p0
    goto :L8
  :L7
    move-exception p0
    move-object v2, v1
  :L8
    if-eqz v1, :L10
  :L9
  .line 76
    invoke-virtual { v1 }, Ljava/nio/channels/FileChannel;->close()V
  :L10
    if-eqz v2, :L12
  :L11
  .line 83
    invoke-virtual { v2 }, Ljava/io/RandomAccessFile;->close()V
  :L12
  .line 86
    throw p0
.end method

.method public static toStream(Ljava/nio/ByteBuffer;)Ljava/io/InputStream;
  .registers 2
  .line 131
    new-instance v0, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;
    invoke-direct { v0, p0 }, Lcom/bumptech/glide/util/ByteBufferUtil$ByteBufferStream;-><init>(Ljava/nio/ByteBuffer;)V
    return-object v0
.end method

.method public static toStream(Ljava/nio/ByteBuffer;Ljava/io/OutputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 93
    invoke-static { p0 }, Lcom/bumptech/glide/util/ByteBufferUtil;->getSafeArray(Ljava/nio/ByteBuffer;)Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;
    move-result-object v0
    if-eqz v0, :L0
  .line 95
    iget-object p0, v0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;->data:[B
    iget v1, v0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;->offset:I
    iget v2, v0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;->offset:I
    iget v0, v0, Lcom/bumptech/glide/util/ByteBufferUtil$SafeArray;->limit:I
    add-int/2addr v2, v0
    invoke-virtual { p1, p0, v1, v2 }, Ljava/io/OutputStream;->write([BII)V
    return-void
  :L0
  .line 97
    sget-object v0, Lcom/bumptech/glide/util/ByteBufferUtil;->BUFFER_REF:Ljava/util/concurrent/atomic/AtomicReference;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [B
    if-nez v0, :L1
    const/16 v0, 16384
  .line 99
    new-array v0, v0, [B
  :L1
  .line 102
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v1
    if-lez v1, :L2
  .line 103
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v1
    array-length v2, v0
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(II)I
    move-result v1
    const/4 v2, 0
  .line 104
    invoke-virtual { p0, v0, v2, v1 }, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
  .line 105
    invoke-virtual { p1, v0, v2, v1 }, Ljava/io/OutputStream;->write([BII)V
    goto :L1
  :L2
  .line 108
    sget-object p0, Lcom/bumptech/glide/util/ByteBufferUtil;->BUFFER_REF:Ljava/util/concurrent/atomic/AtomicReference;
    invoke-virtual { p0, v0 }, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    return-void
.end method
