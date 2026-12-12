.class public Lcom/bumptech/glide/load/model/stream/MediaStoreImageThumbLoader$Factory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/ModelLoaderFactory;
.source "MediaStoreImageThumbLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/stream/MediaStoreImageThumbLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Factory"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
    "Landroid/net/Uri;",
    "Ljava/io/InputStream;",
    ">;"
  }
.end annotation

.field private final context:Landroid/content/Context;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 49
    iput-object p1, p0, Lcom/bumptech/glide/load/model/stream/MediaStoreImageThumbLoader$Factory;->context:Landroid/content/Context;
    return-void
.end method

.method public build(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;)Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;",
      ")",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Landroid/net/Uri;",
      "Ljava/io/InputStream;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 55
    new-instance p1, Lcom/bumptech/glide/load/model/stream/MediaStoreImageThumbLoader;
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/MediaStoreImageThumbLoader$Factory;->context:Landroid/content/Context;
    invoke-direct { p1, v0 }, Lcom/bumptech/glide/load/model/stream/MediaStoreImageThumbLoader;-><init>(Landroid/content/Context;)V
    return-object p1
.end method

.method public teardown()V
  .registers 1
    return-void
.end method
