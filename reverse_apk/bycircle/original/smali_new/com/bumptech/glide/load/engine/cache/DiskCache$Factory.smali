.class public interface abstract Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;
.super Ljava/lang/Object;
.source "DiskCache.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/cache/DiskCache;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1545
  name = "Factory"
.end annotation

.field public final static DEFAULT_DISK_CACHE_DIR:Ljava/lang/String; = "image_manager_disk_cache"

.field public final static DEFAULT_DISK_CACHE_SIZE:I = 262144000

.method public abstract build()Lcom/bumptech/glide/load/engine/cache/DiskCache;
.end method
