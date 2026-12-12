.class public final Lcom/bumptech/glide/load/engine/cache/DiskCacheAdapter$Factory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/engine/cache/DiskCache$Factory;
.source "DiskCacheAdapter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/cache/DiskCacheAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Factory"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public build()Lcom/bumptech/glide/load/engine/cache/DiskCache;
  .registers 2
  .line 33
    new-instance v0, Lcom/bumptech/glide/load/engine/cache/DiskCacheAdapter;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/engine/cache/DiskCacheAdapter;-><init>()V
    return-object v0
.end method
