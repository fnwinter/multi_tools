.class public Lcom/bumptech/glide/load/model/ByteBufferFileLoader$Factory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/ModelLoaderFactory;
.source "ByteBufferFileLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/ByteBufferFileLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Factory"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
    "Ljava/io/File;",
    "Ljava/nio/ByteBuffer;",
    ">;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public build(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;)Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;",
      ")",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Ljava/io/File;",
      "Ljava/nio/ByteBuffer;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 37
    new-instance p1, Lcom/bumptech/glide/load/model/ByteBufferFileLoader;
    invoke-direct { p1 }, Lcom/bumptech/glide/load/model/ByteBufferFileLoader;-><init>()V
    return-object p1
.end method

.method public teardown()V
  .registers 1
    return-void
.end method
