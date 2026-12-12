.class Lcom/bumptech/glide/load/model/ByteArrayLoader$Fetcher;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/DataFetcher;
.source "ByteArrayLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/ByteArrayLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Fetcher"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<Data:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/data/DataFetcher<",
    "TData;>;"
  }
.end annotation

.field private final converter:Lcom/bumptech/glide/load/model/ByteArrayLoader$Converter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/ByteArrayLoader$Converter<",
      "TData;>;"
    }
  .end annotation
.end field

.field private final model:[B

.method constructor <init>([BLcom/bumptech/glide/load/model/ByteArrayLoader$Converter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([B",
      "Lcom/bumptech/glide/load/model/ByteArrayLoader$Converter<",
      "TData;>;)V"
    }
  .end annotation
  .registers 3
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 61
    iput-object p1, p0, Lcom/bumptech/glide/load/model/ByteArrayLoader$Fetcher;->model:[B
  .line 62
    iput-object p2, p0, Lcom/bumptech/glide/load/model/ByteArrayLoader$Fetcher;->converter:Lcom/bumptech/glide/load/model/ByteArrayLoader$Converter;
    return-void
.end method

.method public cancel()V
  .registers 1
    return-void
.end method

.method public cleanup()V
  .registers 1
    return-void
.end method

.method public getDataClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "TData;>;"
    }
  .end annotation
  .registers 2
  .line 84
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ByteArrayLoader$Fetcher;->converter:Lcom/bumptech/glide/load/model/ByteArrayLoader$Converter;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/model/ByteArrayLoader$Converter;->getDataClass()Ljava/lang/Class;
    move-result-object v0
    return-object v0
.end method

.method public getDataSource()Lcom/bumptech/glide/load/DataSource;
  .registers 2
  .line 90
    sget-object v0, Lcom/bumptech/glide/load/DataSource;->LOCAL:Lcom/bumptech/glide/load/DataSource;
    return-object v0
.end method

.method public loadData(Lcom/bumptech/glide/Priority;Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/Priority;",
      "Lcom/bumptech/glide/load/data/DataFetcher$DataCallback<",
      "-TData;>;)V"
    }
  .end annotation
  .registers 4
  .line 67
    iget-object p1, p0, Lcom/bumptech/glide/load/model/ByteArrayLoader$Fetcher;->converter:Lcom/bumptech/glide/load/model/ByteArrayLoader$Converter;
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ByteArrayLoader$Fetcher;->model:[B
    invoke-interface { p1, v0 }, Lcom/bumptech/glide/load/model/ByteArrayLoader$Converter;->convert([B)Ljava/lang/Object;
    move-result-object p1
  .line 68
    invoke-interface { p2, p1 }, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onDataReady(Ljava/lang/Object;)V
    return-void
.end method
