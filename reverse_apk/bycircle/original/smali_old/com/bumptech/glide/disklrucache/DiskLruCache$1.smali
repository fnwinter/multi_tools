.class Lcom/bumptech/glide/disklrucache/DiskLruCache$1;
.super Ljava/lang/Object;
.implements Ljava/util/concurrent/Callable;
.source "DiskLruCache.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/disklrucache/DiskLruCache;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/concurrent/Callable<",
    "Ljava/lang/Void;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/bumptech/glide/disklrucache/DiskLruCache;

.method constructor <init>(Lcom/bumptech/glide/disklrucache/DiskLruCache;)V
  .registers 2
  .line 166
    iput-object p1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache$1;->this$0:Lcom/bumptech/glide/disklrucache/DiskLruCache;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic call()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 2
  .line 166
    invoke-virtual { p0 }, Lcom/bumptech/glide/disklrucache/DiskLruCache$1;->call()Ljava/lang/Void;
    move-result-object v0
    return-object v0
.end method

.method public call()Ljava/lang/Void;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .catchall { :L0 .. :L4 } :L3
  .registers 5
  .line 168
    iget-object v0, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache$1;->this$0:Lcom/bumptech/glide/disklrucache/DiskLruCache;
    monitor-enter v0
  :L0
  .line 169
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache$1;->this$0:Lcom/bumptech/glide/disklrucache/DiskLruCache;
    invoke-static { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->access$100(Lcom/bumptech/glide/disklrucache/DiskLruCache;)Ljava/io/Writer;
    move-result-object v1
    const/4 v2, 0
    if-nez v1, :L1
  .line 170
    monitor-exit v0
    return-object v2
  :L1
  .line 172
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache$1;->this$0:Lcom/bumptech/glide/disklrucache/DiskLruCache;
    invoke-static { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->access$200(Lcom/bumptech/glide/disklrucache/DiskLruCache;)V
  .line 173
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache$1;->this$0:Lcom/bumptech/glide/disklrucache/DiskLruCache;
    invoke-static { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->access$300(Lcom/bumptech/glide/disklrucache/DiskLruCache;)Z
    move-result v1
    if-eqz v1, :L2
  .line 174
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache$1;->this$0:Lcom/bumptech/glide/disklrucache/DiskLruCache;
    invoke-static { v1 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->access$400(Lcom/bumptech/glide/disklrucache/DiskLruCache;)V
  .line 175
    iget-object v1, p0, Lcom/bumptech/glide/disklrucache/DiskLruCache$1;->this$0:Lcom/bumptech/glide/disklrucache/DiskLruCache;
    const/4 v3, 0
    invoke-static { v1, v3 }, Lcom/bumptech/glide/disklrucache/DiskLruCache;->access$502(Lcom/bumptech/glide/disklrucache/DiskLruCache;I)I
  :L2
  .line 177
    monitor-exit v0
    return-object v2
  :L3
    move-exception v1
    monitor-exit v0
  :L4
    throw v1
.end method
