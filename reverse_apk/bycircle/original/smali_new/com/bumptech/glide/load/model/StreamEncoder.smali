.class public Lcom/bumptech/glide/load/model/StreamEncoder;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/Encoder;
.source "StreamEncoder.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/Encoder<",
    "Ljava/io/InputStream;",
    ">;"
  }
.end annotation

.field private final static TAG:Ljava/lang/String; = "StreamEncoder"

.field private final byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;

.method public constructor <init>(Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)V
  .registers 2
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 22
    iput-object p1, p0, Lcom/bumptech/glide/load/model/StreamEncoder;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    return-void
.end method

.method public encode(Ljava/io/InputStream;Ljava/io/File;Lcom/bumptech/glide/load/Options;)Z
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L8
  .catchall { :L0 .. :L1 } :L7
  .catch Ljava/io/IOException; { :L1 .. :L3 } :L6
  .catchall { :L1 .. :L3 } :L5
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L4
  .catchall { :L10 .. :L11 } :L7
  .catch Ljava/io/IOException; { :L12 .. :L13 } :L13
  .catch Ljava/io/IOException; { :L16 .. :L17 } :L17
  .registers 8
  .line 27
    const-string p3, "StreamEncoder"
    iget-object v0, p0, Lcom/bumptech/glide/load/model/StreamEncoder;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    const/high16 v1, 1
    const-class v2, [B
    invoke-interface { v0, v1, v2 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->get(ILjava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [B
    const/4 v1, 0
    const/4 v2, 0
  :L0
  .line 31
    new-instance v3, Ljava/io/FileOutputStream;
    invoke-direct { v3, p2 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
  :L1
  .line 33
    invoke-virtual { p1, v0 }, Ljava/io/InputStream;->read([B)I
    move-result p2
    const/4 v2, -1
    if-eq p2, v2, :L2
  .line 34
    invoke-virtual { v3, v0, v1, p2 }, Ljava/io/OutputStream;->write([BII)V
    goto :L1
  :L2
  .line 36
    invoke-virtual { v3 }, Ljava/io/OutputStream;->close()V
  :L3
  .line 45
    invoke-virtual { v3 }, Ljava/io/OutputStream;->close()V
  :L4
  .line 50
    iget-object p1, p0, Lcom/bumptech/glide/load/model/StreamEncoder;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    invoke-interface { p1, v0 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->put(Ljava/lang/Object;)V
    const/4 v1, 1
    goto :L14
  :L5
    move-exception p1
    move-object v2, v3
    goto :L15
  :L6
    move-exception p1
    move-object v2, v3
    goto :L9
  :L7
    move-exception p1
    goto :L15
  :L8
    move-exception p1
  :L9
    const/4 p2, 3
  :L10
  .line 39
    invoke-static { p3, p2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p2
    if-eqz p2, :L11
  .line 40
    const-string p2, "Failed to encode data onto the OutputStream"
    invoke-static { p3, p2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L11
    if-eqz v2, :L13
  :L12
  .line 45
    invoke-virtual { v2 }, Ljava/io/OutputStream;->close()V
  :L13
  .line 50
    iget-object p1, p0, Lcom/bumptech/glide/load/model/StreamEncoder;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    invoke-interface { p1, v0 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->put(Ljava/lang/Object;)V
  :L14
    return v1
  :L15
    if-eqz v2, :L17
  :L16
  .line 45
    invoke-virtual { v2 }, Ljava/io/OutputStream;->close()V
  :L17
  .line 50
    iget-object p2, p0, Lcom/bumptech/glide/load/model/StreamEncoder;->byteArrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    invoke-interface { p2, v0 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->put(Ljava/lang/Object;)V
    throw p1
.end method

.method public bridge synthetic encode(Ljava/lang/Object;Ljava/io/File;Lcom/bumptech/glide/load/Options;)Z
  .registers 4
  .line 17
    check-cast p1, Ljava/io/InputStream;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/bumptech/glide/load/model/StreamEncoder;->encode(Ljava/io/InputStream;Ljava/io/File;Lcom/bumptech/glide/load/Options;)Z
    move-result p1
    return p1
.end method
