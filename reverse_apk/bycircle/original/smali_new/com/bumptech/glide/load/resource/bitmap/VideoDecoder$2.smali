.class Lcom/bumptech/glide/load/resource/bitmap/VideoDecoder$2;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/Option$CacheKeyUpdater;
.source "VideoDecoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/resource/bitmap/VideoDecoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/Option$CacheKeyUpdater<",
    "Ljava/lang/Integer;",
    ">;"
  }
.end annotation

.field private final buffer:Ljava/nio/ByteBuffer;

.method constructor <init>()V
  .registers 2
  .line 90
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 4
  .line 91
    invoke-static { v0 }, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/VideoDecoder$2;->buffer:Ljava/nio/ByteBuffer;
    return-void
.end method

.method public update([BLjava/lang/Integer;Ljava/security/MessageDigest;)V
  .catchall { :L1 .. :L3 } :L2
  .registers 6
    if-nez p2, :L0
    return-void
  :L0
  .line 102
    invoke-virtual { p3, p1 }, Ljava/security/MessageDigest;->update([B)V
  .line 103
    iget-object p1, p0, Lcom/bumptech/glide/load/resource/bitmap/VideoDecoder$2;->buffer:Ljava/nio/ByteBuffer;
    monitor-enter p1
  :L1
  .line 104
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/VideoDecoder$2;->buffer:Ljava/nio/ByteBuffer;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
  .line 105
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bitmap/VideoDecoder$2;->buffer:Ljava/nio/ByteBuffer;
    invoke-virtual { p2 }, Ljava/lang/Integer;->intValue()I
    move-result p2
    invoke-virtual { v0, p2 }, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/nio/ByteBuffer;->array()[B
    move-result-object p2
    invoke-virtual { p3, p2 }, Ljava/security/MessageDigest;->update([B)V
  .line 106
    monitor-exit p1
    return-void
  :L2
    move-exception p2
    monitor-exit p1
  :L3
    throw p2
.end method

.method public bridge synthetic update([BLjava/lang/Object;Ljava/security/MessageDigest;)V
  .registers 4
  .line 90
    check-cast p2, Ljava/lang/Integer;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/bumptech/glide/load/resource/bitmap/VideoDecoder$2;->update([BLjava/lang/Integer;Ljava/security/MessageDigest;)V
    return-void
.end method
