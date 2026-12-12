.class public Lcom/bumptech/glide/load/model/stream/HttpGlideUrlLoader$Factory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/ModelLoaderFactory;
.source "HttpGlideUrlLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/stream/HttpGlideUrlLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Factory"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
    "Lcom/bumptech/glide/load/model/GlideUrl;",
    "Ljava/io/InputStream;",
    ">;"
  }
.end annotation

.field private final modelCache:Lcom/bumptech/glide/load/model/ModelCache;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/ModelCache<",
      "Lcom/bumptech/glide/load/model/GlideUrl;",
      "Lcom/bumptech/glide/load/model/GlideUrl;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 4
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 65
    new-instance v0, Lcom/bumptech/glide/load/model/ModelCache;
    const-wide/16 v1, 500
    invoke-direct { v0, v1, v2 }, Lcom/bumptech/glide/load/model/ModelCache;-><init>(J)V
    iput-object v0, p0, Lcom/bumptech/glide/load/model/stream/HttpGlideUrlLoader$Factory;->modelCache:Lcom/bumptech/glide/load/model/ModelCache;
    return-void
.end method

.method public build(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;)Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;",
      ")",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Lcom/bumptech/glide/load/model/GlideUrl;",
      "Ljava/io/InputStream;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 70
    new-instance p1, Lcom/bumptech/glide/load/model/stream/HttpGlideUrlLoader;
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/HttpGlideUrlLoader$Factory;->modelCache:Lcom/bumptech/glide/load/model/ModelCache;
    invoke-direct { p1, v0 }, Lcom/bumptech/glide/load/model/stream/HttpGlideUrlLoader;-><init>(Lcom/bumptech/glide/load/model/ModelCache;)V
    return-object p1
.end method

.method public teardown()V
  .registers 1
    return-void
.end method
