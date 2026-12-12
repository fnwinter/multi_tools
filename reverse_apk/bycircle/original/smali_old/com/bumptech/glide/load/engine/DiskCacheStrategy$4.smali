.class Lcom/bumptech/glide/load/engine/DiskCacheStrategy$4;
.super Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
.source "DiskCacheStrategy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 90
    invoke-direct { p0 }, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;-><init>()V
    return-void
.end method

.method public decodeCachedData()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public decodeCachedResource()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public isDataCacheable(Lcom/bumptech/glide/load/DataSource;)Z
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public isResourceCacheable(ZLcom/bumptech/glide/load/DataSource;Lcom/bumptech/glide/load/EncodeStrategy;)Z
  .registers 4
  .line 99
    sget-object p1, Lcom/bumptech/glide/load/DataSource;->RESOURCE_DISK_CACHE:Lcom/bumptech/glide/load/DataSource;
    if-eq p2, p1, :L0
    sget-object p1, Lcom/bumptech/glide/load/DataSource;->MEMORY_CACHE:Lcom/bumptech/glide/load/DataSource;
    if-eq p2, p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method
