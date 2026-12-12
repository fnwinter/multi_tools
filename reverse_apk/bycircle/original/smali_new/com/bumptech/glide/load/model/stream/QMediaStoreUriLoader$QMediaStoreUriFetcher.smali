.class final Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/data/DataFetcher;
.source "QMediaStoreUriLoader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "QMediaStoreUriFetcher"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<DataT:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/bumptech/glide/load/data/DataFetcher<",
    "TDataT;>;"
  }
.end annotation

.field private final static PROJECTION:[Ljava/lang/String;

.field private final context:Landroid/content/Context;

.field private final dataClass:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "TDataT;>;"
    }
  .end annotation
.end field

.field private volatile delegate:Lcom/bumptech/glide/load/data/DataFetcher;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/data/DataFetcher<",
      "TDataT;>;"
    }
  .end annotation
.end field

.field private final fileDelegate:Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Ljava/io/File;",
      "TDataT;>;"
    }
  .end annotation
.end field

.field private final height:I

.field private volatile isCancelled:Z

.field private final options:Lcom/bumptech/glide/load/Options;

.field private final uri:Landroid/net/Uri;

.field private final uriDelegate:Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Landroid/net/Uri;",
      "TDataT;>;"
    }
  .end annotation
.end field

.field private final width:I

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 1
  .line 94
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "_data"
    aput-object v2, v0, v1
    sput-object v0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->PROJECTION:[Ljava/lang/String;
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/bumptech/glide/load/model/ModelLoader;Lcom/bumptech/glide/load/model/ModelLoader;Landroid/net/Uri;IILcom/bumptech/glide/load/Options;Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Ljava/io/File;",
      "TDataT;>;",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Landroid/net/Uri;",
      "TDataT;>;",
      "Landroid/net/Uri;",
      "II",
      "Lcom/bumptech/glide/load/Options;",
      "Ljava/lang/Class<",
      "TDataT;>;)V"
    }
  .end annotation
  .registers 9
  .line 116
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 117
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->context:Landroid/content/Context;
  .line 118
    iput-object p2, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->fileDelegate:Lcom/bumptech/glide/load/model/ModelLoader;
  .line 119
    iput-object p3, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->uriDelegate:Lcom/bumptech/glide/load/model/ModelLoader;
  .line 120
    iput-object p4, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->uri:Landroid/net/Uri;
  .line 121
    iput p5, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->width:I
  .line 122
    iput p6, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->height:I
  .line 123
    iput-object p7, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->options:Lcom/bumptech/glide/load/Options;
  .line 124
    iput-object p8, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->dataClass:Ljava/lang/Class;
    return-void
.end method

.method private buildDelegateData()Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/bumptech/glide/load/model/ModelLoader$LoadData<",
      "TDataT;>;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .registers 6
  .line 156
    invoke-static { }, Landroid/os/Environment;->isExternalStorageLegacy()Z
    move-result v0
    if-eqz v0, :L0
  .line 157
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->fileDelegate:Lcom/bumptech/glide/load/model/ModelLoader;
    iget-object v1, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->uri:Landroid/net/Uri;
    invoke-direct { p0, v1 }, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->queryForFilePath(Landroid/net/Uri;)Ljava/io/File;
    move-result-object v1
    iget v2, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->width:I
    iget v3, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->height:I
    iget-object v4, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->options:Lcom/bumptech/glide/load/Options;
    invoke-interface { v0, v1, v2, v3, v4 }, Lcom/bumptech/glide/load/model/ModelLoader;->buildLoadData(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
    move-result-object v0
    return-object v0
  :L0
  .line 159
    invoke-direct { p0 }, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->isAccessMediaLocationGranted()Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->uri:Landroid/net/Uri;
    invoke-static { v0 }, Landroid/provider/MediaStore;->setRequireOriginal(Landroid/net/Uri;)Landroid/net/Uri;
    move-result-object v0
    goto :L2
  :L1
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->uri:Landroid/net/Uri;
  :L2
  .line 160
    iget-object v1, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->uriDelegate:Lcom/bumptech/glide/load/model/ModelLoader;
    iget v2, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->width:I
    iget v3, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->height:I
    iget-object v4, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->options:Lcom/bumptech/glide/load/Options;
    invoke-interface { v1, v0, v2, v3, v4 }, Lcom/bumptech/glide/load/model/ModelLoader;->buildLoadData(Ljava/lang/Object;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
    move-result-object v0
    return-object v0
.end method

.method private buildDelegateFetcher()Lcom/bumptech/glide/load/data/DataFetcher;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/bumptech/glide/load/data/DataFetcher<",
      "TDataT;>;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .registers 2
  .line 150
    invoke-direct { p0 }, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->buildDelegateData()Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
    move-result-object v0
    if-eqz v0, :L0
  .line 151
    iget-object v0, v0, Lcom/bumptech/glide/load/model/ModelLoader$LoadData;->fetcher:Lcom/bumptech/glide/load/data/DataFetcher;
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method private isAccessMediaLocationGranted()Z
  .registers 3
  .line 222
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->context:Landroid/content/Context;
    const-string v1, "android.permission.ACCESS_MEDIA_LOCATION"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method private queryForFilePath(Landroid/net/Uri;)Ljava/io/File;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/FileNotFoundException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L3 .. :L5 } :L5
  .registers 12
    const-string v0, "File path was empty in media store for: "
    const-string v1, "Failed to media store entry for: "
    const/4 v2, 0
  :L0
  .line 197
    iget-object v3, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->context:Landroid/content/Context;
  .line 199
    invoke-virtual { v3 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v4
    sget-object v6, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->PROJECTION:[Ljava/lang/String;
    const/4 v8, 0
    const/4 v9, 0
    const/4 v7, 0
    move-object v5, p1
  .line 200
    invoke-virtual/range { v4 .. v9 }, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v2
    if-eqz v2, :L4
  .line 206
    invoke-interface { v2 }, Landroid/database/Cursor;->moveToFirst()Z
    move-result p1
    if-eqz p1, :L4
  .line 209
    const-string p1, "_data"
    invoke-interface { v2, p1 }, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I
    move-result p1
    invoke-interface { v2, p1 }, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    move-result-object p1
  .line 210
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L3
  .line 213
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  :L1
    if-eqz v2, :L2
  .line 216
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L2
    return-object v0
  :L3
  .line 211
    new-instance p1, Ljava/io/FileNotFoundException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
  .line 207
    new-instance p1, Ljava/io/FileNotFoundException;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
    move-exception v0
    move-object p1, v0
    if-eqz v2, :L6
  .line 216
    invoke-interface { v2 }, Landroid/database/Cursor;->close()V
  :L6
    throw p1
.end method

.method public cancel()V
  .registers 2
    const/4 v0, 1
  .line 174
    iput-boolean v0, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->isCancelled:Z
  .line 175
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->delegate:Lcom/bumptech/glide/load/data/DataFetcher;
    if-eqz v0, :L0
  .line 177
    invoke-interface { v0 }, Lcom/bumptech/glide/load/data/DataFetcher;->cancel()V
  :L0
    return-void
.end method

.method public cleanup()V
  .registers 2
  .line 166
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->delegate:Lcom/bumptech/glide/load/data/DataFetcher;
    if-eqz v0, :L0
  .line 168
    invoke-interface { v0 }, Lcom/bumptech/glide/load/data/DataFetcher;->cleanup()V
  :L0
    return-void
.end method

.method public getDataClass()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "TDataT;>;"
    }
  .end annotation
  .registers 2
  .line 184
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->dataClass:Ljava/lang/Class;
    return-object v0
.end method

.method public getDataSource()Lcom/bumptech/glide/load/DataSource;
  .registers 2
  .line 190
    sget-object v0, Lcom/bumptech/glide/load/DataSource;->LOCAL:Lcom/bumptech/glide/load/DataSource;
    return-object v0
.end method

.method public loadData(Lcom/bumptech/glide/Priority;Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/bumptech/glide/Priority;",
      "Lcom/bumptech/glide/load/data/DataFetcher$DataCallback<",
      "-TDataT;>;)V"
    }
  .end annotation
  .catch Ljava/io/FileNotFoundException; { :L0 .. :L3 } :L4
  .registers 5
    const-string v0, "Failed to build fetcher for: "
  :L0
  .line 131
    invoke-direct { p0 }, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->buildDelegateFetcher()Lcom/bumptech/glide/load/data/DataFetcher;
    move-result-object v1
    if-nez v1, :L1
  .line 133
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->uri:Landroid/net/Uri;
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    invoke-interface { p2, p1 }, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onLoadFailed(Ljava/lang/Exception;)V
    return-void
  :L1
  .line 137
    iput-object v1, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->delegate:Lcom/bumptech/glide/load/data/DataFetcher;
  .line 138
    iget-boolean v0, p0, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->isCancelled:Z
    if-eqz v0, :L2
  .line 139
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/model/stream/QMediaStoreUriLoader$QMediaStoreUriFetcher;->cancel()V
    return-void
  :L2
  .line 141
    invoke-interface { v1, p1, p2 }, Lcom/bumptech/glide/load/data/DataFetcher;->loadData(Lcom/bumptech/glide/Priority;Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;)V
  :L3
    return-void
  :L4
    move-exception p1
  .line 144
    invoke-interface { p2, p1 }, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onLoadFailed(Ljava/lang/Exception;)V
    return-void
.end method
