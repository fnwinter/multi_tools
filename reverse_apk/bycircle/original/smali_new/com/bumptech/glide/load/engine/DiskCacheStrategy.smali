.class public abstract Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
.super Ljava/lang/Object;
.source "DiskCacheStrategy.java"

.field public final static ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

.field public final static AUTOMATIC:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

.field public final static DATA:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

.field public final static NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

.field public final static RESOURCE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

.method static constructor <clinit>()V
  .registers 1
  .line 13
    new-instance v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy$1;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/DiskCacheStrategy$1;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
  .line 39
    new-instance v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy$2;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/DiskCacheStrategy$2;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->NONE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
  .line 64
    new-instance v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy$3;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/DiskCacheStrategy$3;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->DATA:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
  .line 89
    new-instance v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy$4;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/DiskCacheStrategy$4;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->RESOURCE:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
  .line 120
    new-instance v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy$5;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/DiskCacheStrategy$5;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->AUTOMATIC:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public abstract decodeCachedData()Z
.end method

.method public abstract decodeCachedResource()Z
.end method

.method public abstract isDataCacheable(Lcom/bumptech/glide/load/DataSource;)Z
.end method

.method public abstract isResourceCacheable(ZLcom/bumptech/glide/load/DataSource;Lcom/bumptech/glide/load/EncodeStrategy;)Z
.end method
