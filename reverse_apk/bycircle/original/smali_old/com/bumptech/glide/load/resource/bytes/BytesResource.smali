.class public Lcom/bumptech/glide/load/resource/bytes/BytesResource;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/Resource;
.source "BytesResource.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/engine/Resource<",
    "[B>;"
  }
.end annotation

.field private final bytes:[B

.method public constructor <init>([B)V
  .registers 2
  .line 11
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 12
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [B
    iput-object p1, p0, Lcom/bumptech/glide/load/resource/bytes/BytesResource;->bytes:[B
    return-void
.end method

.method public bridge synthetic get()Ljava/lang/Object;
  .registers 2
  .line 8
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/bytes/BytesResource;->get()[B
    move-result-object v0
    return-object v0
.end method

.method public get()[B
  .registers 2
  .line 34
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bytes/BytesResource;->bytes:[B
    return-object v0
.end method

.method public getResourceClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "[B>;"
    }
  .end annotation
  .registers 2
  .line 18
    const-class v0, [B
    return-object v0
.end method

.method public getSize()I
  .registers 2
  .line 39
    iget-object v0, p0, Lcom/bumptech/glide/load/resource/bytes/BytesResource;->bytes:[B
    array-length v0, v0
    return v0
.end method

.method public recycle()V
  .registers 1
    return-void
.end method
