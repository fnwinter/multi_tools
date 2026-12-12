.class public Lcom/bumptech/glide/load/model/ByteArrayLoader$ByteBufferFactory;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/model/ModelLoaderFactory;
.source "ByteArrayLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/ByteArrayLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "ByteBufferFactory"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
    "[B",
    "Ljava/nio/ByteBuffer;",
    ">;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 98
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
      "[B",
      "Ljava/nio/ByteBuffer;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 103
    new-instance p1, Lcom/bumptech/glide/load/model/ByteArrayLoader;
    new-instance v0, Lcom/bumptech/glide/load/model/ByteArrayLoader$ByteBufferFactory$1;
    invoke-direct { v0, p0 }, Lcom/bumptech/glide/load/model/ByteArrayLoader$ByteBufferFactory$1;-><init>(Lcom/bumptech/glide/load/model/ByteArrayLoader$ByteBufferFactory;)V
    invoke-direct { p1, v0 }, Lcom/bumptech/glide/load/model/ByteArrayLoader;-><init>(Lcom/bumptech/glide/load/model/ByteArrayLoader$Converter;)V
    return-object p1
.end method

.method public teardown()V
  .registers 1
    return-void
.end method
