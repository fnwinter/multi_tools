.class abstract Lcom/bumptech/glide/load/engine/bitmap_recycle/BaseKeyPool;
.super Ljava/lang/Object;
.source "BaseKeyPool.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T::",
    "Lcom/bumptech/glide/load/engine/bitmap_recycle/Poolable;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field private final static MAX_SIZE:I = 20

.field private final keyPool:Ljava/util/Queue;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Queue<",
      "TT;>;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 2
  .line 6
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/16 v0, 20
  .line 8
    invoke-static { v0 }, Lcom/bumptech/glide/util/Util;->createQueue(I)Ljava/util/Queue;
    move-result-object v0
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/bitmap_recycle/BaseKeyPool;->keyPool:Ljava/util/Queue;
    return-void
.end method

.method abstract create()Lcom/bumptech/glide/load/engine/bitmap_recycle/Poolable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
.end method

.method get()Lcom/bumptech/glide/load/engine/bitmap_recycle/Poolable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
  .line 11
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/bitmap_recycle/BaseKeyPool;->keyPool:Ljava/util/Queue;
    invoke-interface { v0 }, Ljava/util/Queue;->poll()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/load/engine/bitmap_recycle/Poolable;
    if-nez v0, :L0
  .line 13
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BaseKeyPool;->create()Lcom/bumptech/glide/load/engine/bitmap_recycle/Poolable;
    move-result-object v0
  :L0
    return-object v0
.end method

.method public offer(Lcom/bumptech/glide/load/engine/bitmap_recycle/Poolable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)V"
    }
  .end annotation
  .registers 4
  .line 19
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/bitmap_recycle/BaseKeyPool;->keyPool:Ljava/util/Queue;
    invoke-interface { v0 }, Ljava/util/Queue;->size()I
    move-result v0
    const/16 v1, 20
    if-ge v0, v1, :L0
  .line 20
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/bitmap_recycle/BaseKeyPool;->keyPool:Ljava/util/Queue;
    invoke-interface { v0, p1 }, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z
  :L0
    return-void
.end method
