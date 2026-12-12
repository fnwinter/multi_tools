.class public Lcom/bumptech/glide/load/model/ByteBufferEncoder;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/Encoder;
.source "ByteBufferEncoder.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/Encoder<",
    "Ljava/nio/ByteBuffer;",
    ">;"
  }
.end annotation

.field private final static TAG:Ljava/lang/String; = "ByteBufferEncoder"

.method public constructor <init>()V
  .registers 1
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic encode(Ljava/lang/Object;Ljava/io/File;Lcom/bumptech/glide/load/Options;)Z
  .registers 4
  .line 13
    check-cast p1, Ljava/nio/ByteBuffer;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/bumptech/glide/load/model/ByteBufferEncoder;->encode(Ljava/nio/ByteBuffer;Ljava/io/File;Lcom/bumptech/glide/load/Options;)Z
    move-result p1
    return p1
.end method

.method public encode(Ljava/nio/ByteBuffer;Ljava/io/File;Lcom/bumptech/glide/load/Options;)Z
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 20
    invoke-static { p1, p2 }, Lcom/bumptech/glide/util/ByteBufferUtil;->toFile(Ljava/nio/ByteBuffer;Ljava/io/File;)V
  :L1
    const/4 p1, 1
    goto :L4
  :L2
    move-exception p1
    const/4 p2, 3
  .line 23
    const-string p3, "ByteBufferEncoder"
    invoke-static { p3, p2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p2
    if-eqz p2, :L3
  .line 24
    const-string p2, "Failed to write data"
    invoke-static { p3, p2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
    const/4 p1, 0
  :L4
    return p1
.end method
