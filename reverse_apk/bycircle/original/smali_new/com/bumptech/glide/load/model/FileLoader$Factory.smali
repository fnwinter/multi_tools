.class public Lcom/bumptech/glide/load/model/FileLoader$Factory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/ModelLoaderFactory;
.source "FileLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/FileLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Factory"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Data:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
    "Ljava/io/File;",
    "TData;>;"
  }
.end annotation

.field private final opener:Lcom/bumptech/glide/load/model/FileLoader$FileOpener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/FileLoader$FileOpener<",
      "TData;>;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/bumptech/glide/load/model/FileLoader$FileOpener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/model/FileLoader$FileOpener<",
      "TData;>;)V"
    }
  .end annotation
  .registers 2
  .line 118
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 119
    iput-object p1, p0, Lcom/bumptech/glide/load/model/FileLoader$Factory;->opener:Lcom/bumptech/glide/load/model/FileLoader$FileOpener;
    return-void
.end method

.method public final build(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;)Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;",
      ")",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Ljava/io/File;",
      "TData;>;"
    }
  .end annotation
  .registers 3
  .line 125
    new-instance p1, Lcom/bumptech/glide/load/model/FileLoader;
    iget-object v0, p0, Lcom/bumptech/glide/load/model/FileLoader$Factory;->opener:Lcom/bumptech/glide/load/model/FileLoader$FileOpener;
    invoke-direct { p1, v0 }, Lcom/bumptech/glide/load/model/FileLoader;-><init>(Lcom/bumptech/glide/load/model/FileLoader$FileOpener;)V
    return-object p1
.end method

.method public final teardown()V
  .registers 1
    return-void
.end method
