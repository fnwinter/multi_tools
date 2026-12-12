.class final Lcom/bumptech/glide/load/model/FileLoader$FileFetcher;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/DataFetcher;
.source "FileLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/FileLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "FileFetcher"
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

.field private final file:Ljava/io/File;

.field private final opener:Lcom/bumptech/glide/load/model/FileLoader$FileOpener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/FileLoader$FileOpener<",
      "TData;>;"
    }
  .end annotation
.end field

.method constructor <init>(Ljava/io/File;Lcom/bumptech/glide/load/model/FileLoader$FileOpener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Lcom/bumptech/glide/load/model/FileLoader$FileOpener<",
      "TData;>;)V"
    }
  .end annotation
  .registers 3
  .line 63
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 64
    iput-object p1, p0, Lcom/bumptech/glide/load/model/FileLoader$FileFetcher;->file:Ljava/io/File;
  .line 65
    iput-object p2, p0, Lcom/bumptech/glide/load/model/FileLoader$FileFetcher;->opener:Lcom/bumptech/glide/load/model/FileLoader$FileOpener;
    return-void
.end method

.method public cancel()V
  .registers 1
    return-void
.end method

.method public cleanup()V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L1
  .registers 3
  .line 83
    iget-object v0, p0, Lcom/bumptech/glide/load/model/FileLoader$FileFetcher;->data:Ljava/lang/Object;
    if-eqz v0, :L1
  :L0
  .line 85
    iget-object v1, p0, Lcom/bumptech/glide/load/model/FileLoader$FileFetcher;->opener:Lcom/bumptech/glide/load/model/FileLoader$FileOpener;
    invoke-interface { v1, v0 }, Lcom/bumptech/glide/load/model/FileLoader$FileOpener;->close(Ljava/lang/Object;)V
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
  .line 100
    iget-object v0, p0, Lcom/bumptech/glide/load/model/FileLoader$FileFetcher;->opener:Lcom/bumptech/glide/load/model/FileLoader$FileOpener;
    invoke-interface { v0 }, Lcom/bumptech/glide/load/model/FileLoader$FileOpener;->getDataClass()Ljava/lang/Class;
    move-result-object v0
    return-object v0
.end method

.method public getDataSource()Lcom/bumptech/glide/load/DataSource;
  .registers 2
  .line 106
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
  .catch Ljava/io/FileNotFoundException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 71
    iget-object p1, p0, Lcom/bumptech/glide/load/model/FileLoader$FileFetcher;->opener:Lcom/bumptech/glide/load/model/FileLoader$FileOpener;
    iget-object v0, p0, Lcom/bumptech/glide/load/model/FileLoader$FileFetcher;->file:Ljava/io/File;
    invoke-interface { p1, v0 }, Lcom/bumptech/glide/load/model/FileLoader$FileOpener;->open(Ljava/io/File;)Ljava/lang/Object;
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/load/model/FileLoader$FileFetcher;->data:Ljava/lang/Object;
  .line 72
    invoke-interface { p2, p1 }, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onDataReady(Ljava/lang/Object;)V
  :L1
    goto :L4
  :L2
    move-exception p1
    const/4 v0, 3
  .line 74
    const-string v1, "FileLoader"
    invoke-static { v1, v0 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L3
  .line 75
    const-string v0, "Failed to open file"
    invoke-static { v1, v0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
  .line 77
    invoke-interface { p2, p1 }, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onLoadFailed(Ljava/lang/Exception;)V
  :L4
    return-void
.end method
