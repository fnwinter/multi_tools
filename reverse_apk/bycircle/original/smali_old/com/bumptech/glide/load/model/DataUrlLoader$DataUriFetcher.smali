.class final Lcom/bumptech/glide/load/model/DataUrlLoader$DataUriFetcher;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/DataFetcher;
.source "DataUrlLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/DataUrlLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "DataUriFetcher"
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

.field private data:Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TData;"
    }
  .end annotation
.end field

.field private final dataUri:Ljava/lang/String;

.field private final reader:Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder<",
      "TData;>;"
    }
  .end annotation
.end field

.method constructor <init>(Ljava/lang/String;Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder<",
      "TData;>;)V"
    }
  .end annotation
  .registers 3
  .line 74
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 75
    iput-object p1, p0, Lcom/bumptech/glide/load/model/DataUrlLoader$DataUriFetcher;->dataUri:Ljava/lang/String;
  .line 76
    iput-object p2, p0, Lcom/bumptech/glide/load/model/DataUrlLoader$DataUriFetcher;->reader:Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder;
    return-void
.end method

.method public cancel()V
  .registers 1
    return-void
.end method

.method public cleanup()V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L1
  .registers 3
  :L0
  .line 92
    iget-object v0, p0, Lcom/bumptech/glide/load/model/DataUrlLoader$DataUriFetcher;->reader:Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder;
    iget-object v1, p0, Lcom/bumptech/glide/load/model/DataUrlLoader$DataUriFetcher;->data:Ljava/lang/Object;
    invoke-interface { v0, v1 }, Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder;->close(Ljava/lang/Object;)V
  :L1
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
  .line 106
    iget-object v0, p0, Lcom/bumptech/glide/load/model/DataUrlLoader$DataUriFetcher;->reader:Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder;->getDataClass()Ljava/lang/Class;
    move-result-object v0
    return-object v0
.end method

.method public getDataSource()Lcom/bumptech/glide/load/DataSource;
  .registers 2
  .line 112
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
  .catch Ljava/lang/IllegalArgumentException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 82
    iget-object p1, p0, Lcom/bumptech/glide/load/model/DataUrlLoader$DataUriFetcher;->reader:Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder;
    iget-object v0, p0, Lcom/bumptech/glide/load/model/DataUrlLoader$DataUriFetcher;->dataUri:Ljava/lang/String;
    invoke-interface { p1, v0 }, Lcom/bumptech/glide/load/model/DataUrlLoader$DataDecoder;->decode(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/load/model/DataUrlLoader$DataUriFetcher;->data:Ljava/lang/Object;
  .line 83
    invoke-interface { p2, p1 }, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onDataReady(Ljava/lang/Object;)V
  :L1
    goto :L3
  :L2
    move-exception p1
  .line 85
    invoke-interface { p2, p1 }, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onLoadFailed(Ljava/lang/Exception;)V
  :L3
    return-void
.end method
