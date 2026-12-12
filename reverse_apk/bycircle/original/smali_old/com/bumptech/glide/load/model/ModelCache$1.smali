.class Lcom/bumptech/glide/load/model/ModelCache$1;
.super Lcom/bumptech/glide/util/LruCache;
.source "ModelCache.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/bumptech/glide/load/model/ModelCache;-><init>(J)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/bumptech/glide/util/LruCache<",
    "Lcom/bumptech/glide/load/model/ModelCache$ModelKey<",
    "TA;>;TB;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/bumptech/glide/load/model/ModelCache;

.method constructor <init>(Lcom/bumptech/glide/load/model/ModelCache;J)V
  .registers 4
  .line 31
    iput-object p1, p0, Lcom/bumptech/glide/load/model/ModelCache$1;->this$0:Lcom/bumptech/glide/load/model/ModelCache;
    invoke-direct { p0, p2, p3 }, Lcom/bumptech/glide/util/LruCache;-><init>(J)V
    return-void
.end method

.method protected onItemEvicted(Lcom/bumptech/glide/load/model/ModelCache$ModelKey;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/model/ModelCache$ModelKey<",
      "TA;>;TB;)V"
    }
  .end annotation
  .registers 3
  .line 34
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;->release()V
    return-void
.end method

.method protected bridge synthetic onItemEvicted(Ljava/lang/Object;Ljava/lang/Object;)V
  .registers 3
  .line 31
    check-cast p1, Lcom/bumptech/glide/load/model/ModelCache$ModelKey;
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/load/model/ModelCache$1;->onItemEvicted(Lcom/bumptech/glide/load/model/ModelCache$ModelKey;Ljava/lang/Object;)V
    return-void
.end method
