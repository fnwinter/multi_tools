.class public Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
.super Ljava/lang/Object;
.source "DownloadContext.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/DownloadContext;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "QueueSet"
.end annotation

.field private autoCallbackToUIThread:Ljava/lang/Boolean;

.field private flushBufferSize:Ljava/lang/Integer;

.field private headerMapFields:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
.end field

.field private minIntervalMillisCallbackProcess:Ljava/lang/Integer;

.field private passIfAlreadyCompleted:Ljava/lang/Boolean;

.field private readBufferSize:Ljava/lang/Integer;

.field private syncBufferIntervalMillis:Ljava/lang/Integer;

.field private syncBufferSize:Ljava/lang/Integer;

.field private tag:Ljava/lang/Object;

.field private uri:Landroid/net/Uri;

.field private wifiRequired:Ljava/lang/Boolean;

.method public constructor <init>()V
  .registers 1
  .line 258
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$100(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Landroid/net/Uri;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->uri:Landroid/net/Uri;
    return-object p0
.end method

.method static synthetic access$1000(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Boolean;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->passIfAlreadyCompleted:Ljava/lang/Boolean;
    return-object p0
.end method

.method static synthetic access$1100(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Object;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->tag:Ljava/lang/Object;
    return-object p0
.end method

.method static synthetic access$200(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/util/Map;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->headerMapFields:Ljava/util/Map;
    return-object p0
.end method

.method static synthetic access$300(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->readBufferSize:Ljava/lang/Integer;
    return-object p0
.end method

.method static synthetic access$400(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->flushBufferSize:Ljava/lang/Integer;
    return-object p0
.end method

.method static synthetic access$500(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->syncBufferSize:Ljava/lang/Integer;
    return-object p0
.end method

.method static synthetic access$600(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Boolean;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->wifiRequired:Ljava/lang/Boolean;
    return-object p0
.end method

.method static synthetic access$700(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->syncBufferIntervalMillis:Ljava/lang/Integer;
    return-object p0
.end method

.method static synthetic access$800(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Boolean;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->autoCallbackToUIThread:Ljava/lang/Boolean;
    return-object p0
.end method

.method static synthetic access$900(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)Ljava/lang/Integer;
  .registers 1
  .line 258
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->minIntervalMillisCallbackProcess:Ljava/lang/Integer;
    return-object p0
.end method

.method public commit()Lcom/liulishuo/okdownload/DownloadContext$Builder;
  .registers 2
  .line 399
    new-instance v0, Lcom/liulishuo/okdownload/DownloadContext$Builder;
    invoke-direct { v0, p0 }, Lcom/liulishuo/okdownload/DownloadContext$Builder;-><init>(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)V
    return-object v0
.end method

.method public getDirUri()Landroid/net/Uri;
  .registers 2
  .line 283
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->uri:Landroid/net/Uri;
    return-object v0
.end method

.method public getFlushBufferSize()I
  .registers 2
  .line 325
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->flushBufferSize:Ljava/lang/Integer;
    if-nez v0, :L0
    const/16 v0, 16384
    goto :L1
  :L0
  .line 326
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L1
    return v0
.end method

.method public getHeaderMapFields()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
  .registers 2
  .line 275
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->headerMapFields:Ljava/util/Map;
    return-object v0
.end method

.method public getMinIntervalMillisCallbackProcess()I
  .registers 2
  .line 367
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->minIntervalMillisCallbackProcess:Ljava/lang/Integer;
    if-nez v0, :L0
    const/16 v0, 3000
    goto :L1
  :L0
  .line 369
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L1
    return v0
.end method

.method public getReadBufferSize()I
  .registers 2
  .line 305
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->readBufferSize:Ljava/lang/Integer;
    if-nez v0, :L0
    const/16 v0, 4096
    goto :L1
  :L0
  .line 306
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L1
    return v0
.end method

.method public getSyncBufferIntervalMillis()I
  .registers 2
  .line 345
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->syncBufferIntervalMillis:Ljava/lang/Integer;
    if-nez v0, :L0
    const/16 v0, 2000
    goto :L1
  :L0
  .line 347
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L1
    return v0
.end method

.method public getSyncBufferSize()I
  .registers 2
  .line 335
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->syncBufferSize:Ljava/lang/Integer;
    if-nez v0, :L0
    const/high16 v0, 1
    goto :L1
  :L0
  .line 336
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L1
    return v0
.end method

.method public getTag()Ljava/lang/Object;
  .registers 2
  .line 379
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->tag:Ljava/lang/Object;
    return-object v0
.end method

.method public isAutoCallbackToUIThread()Z
  .registers 2
  .line 356
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->autoCallbackToUIThread:Ljava/lang/Boolean;
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
  .line 358
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
  :L1
    return v0
.end method

.method public isPassIfAlreadyCompleted()Z
  .registers 2
  .line 388
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->passIfAlreadyCompleted:Ljava/lang/Boolean;
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
  .line 390
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
  :L1
    return v0
.end method

.method public isWifiRequired()Z
  .registers 2
  .line 320
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->wifiRequired:Ljava/lang/Boolean;
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
  .line 321
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
  :L1
    return v0
.end method

.method public setAutoCallbackToUIThread(Ljava/lang/Boolean;)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 2
  .line 362
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->autoCallbackToUIThread:Ljava/lang/Boolean;
    return-object p0
.end method

.method public setFlushBufferSize(I)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 2
  .line 330
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->flushBufferSize:Ljava/lang/Integer;
    return-object p0
.end method

.method public setHeaderMapFields(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 2
  .line 279
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->headerMapFields:Ljava/util/Map;
    return-void
.end method

.method public setMinIntervalMillisCallbackProcess(Ljava/lang/Integer;)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 2
  .line 374
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->minIntervalMillisCallbackProcess:Ljava/lang/Integer;
    return-object p0
.end method

.method public setParentPath(Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 3
  .line 301
    new-instance v0, Ljava/io/File;
    invoke-direct { v0, p1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->setParentPathFile(Ljava/io/File;)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    move-result-object p1
    return-object p1
.end method

.method public setParentPathFile(Ljava/io/File;)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 3
  .line 292
    invoke-virtual { p1 }, Ljava/io/File;->isFile()Z
    move-result v0
    if-nez v0, :L0
  .line 296
    invoke-static { p1 }, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->uri:Landroid/net/Uri;
    return-object p0
  :L0
  .line 293
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "parent path only accept directory path"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setParentPathUri(Landroid/net/Uri;)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 2
  .line 287
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->uri:Landroid/net/Uri;
    return-object p0
.end method

.method public setPassIfAlreadyCompleted(Z)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 2
  .line 394
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->passIfAlreadyCompleted:Ljava/lang/Boolean;
    return-object p0
.end method

.method public setReadBufferSize(I)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 2
  .line 310
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->readBufferSize:Ljava/lang/Integer;
    return-object p0
.end method

.method public setSyncBufferIntervalMillis(I)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 2
  .line 351
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->syncBufferIntervalMillis:Ljava/lang/Integer;
    return-object p0
.end method

.method public setSyncBufferSize(I)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 2
  .line 340
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->syncBufferSize:Ljava/lang/Integer;
    return-object p0
.end method

.method public setTag(Ljava/lang/Object;)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 2
  .line 383
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->tag:Ljava/lang/Object;
    return-object p0
.end method

.method public setWifiRequired(Ljava/lang/Boolean;)Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
  .registers 2
  .line 315
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$QueueSet;->wifiRequired:Ljava/lang/Boolean;
    return-object p0
.end method
