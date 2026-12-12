.class public Lcom/liulishuo/okdownload/core/download/DownloadChain;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "DownloadChain.java"

.field private final static EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private final static TAG:Ljava/lang/String; = "DownloadChain"

.field private final blockIndex:I

.field private final cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;

.field private final callbackDispatcher:Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;

.field connectIndex:I

.field final connectInterceptorList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/liulishuo/okdownload/core/interceptor/Interceptor$Connect;",
      ">;"
    }
  .end annotation
.end field

.field private volatile connection:Lcom/liulishuo/okdownload/core/connection/DownloadConnection;

.field volatile currentThread:Ljava/lang/Thread;

.field fetchIndex:I

.field final fetchInterceptorList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/liulishuo/okdownload/core/interceptor/Interceptor$Fetch;",
      ">;"
    }
  .end annotation
.end field

.field final finished:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;

.field noCallbackIncreaseBytes:J

.field private final releaseConnectionRunnable:Ljava/lang/Runnable;

.field private responseContentLength:J

.field private final store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;

.field private final task:Lcom/liulishuo/okdownload/DownloadTask;

.method static constructor <clinit>()V
  .registers 8
  .line 49
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v6, Ljava/util/concurrent/SynchronousQueue;
    invoke-direct { v6 }, Ljava/util/concurrent/SynchronousQueue;-><init>()V
    const-string v1, "OkDownload Cancel Block"
    const/4 v2, 0
  .line 51
    invoke-static { v1, v2 }, Lcom/liulishuo/okdownload/core/Util;->threadFactory(Ljava/lang/String;Z)Ljava/util/concurrent/ThreadFactory;
    move-result-object v7
    const/4 v1, 0
    const v2, 2147483647
    const-wide/16 v3, 60
    invoke-direct/range { v0 .. v7 }, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V
    sput-object v0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->EXECUTOR:Ljava/util/concurrent/ExecutorService;
    return-void
.end method

.method private constructor <init>(ILcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/download/DownloadCache;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)V
  .registers 8
  .line 84
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 61
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectInterceptorList:Ljava/util/List;
  .line 62
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchInterceptorList:Ljava/util/List;
    const/4 v0, 0
  .line 63
    iput v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectIndex:I
  .line 64
    iput v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchIndex:I
  .line 231
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-direct { v1, v0 }, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V
    iput-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->finished:Ljava/util/concurrent/atomic/AtomicBoolean;
  .line 260
    new-instance v0, Lcom/liulishuo/okdownload/core/download/DownloadChain$1;
    invoke-direct { v0, p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain$1;-><init>(Lcom/liulishuo/okdownload/core/download/DownloadChain;)V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->releaseConnectionRunnable:Ljava/lang/Runnable;
  .line 85
    iput p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->blockIndex:I
  .line 86
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 87
    iput-object p4, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
  .line 88
    iput-object p3, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .line 89
    iput-object p5, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
  .line 90
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->callbackDispatcher:Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    return-void
.end method

.method static createChain(ILcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/download/DownloadCache;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)Lcom/liulishuo/okdownload/core/download/DownloadChain;
  .registers 11
  .line 80
    new-instance v0, Lcom/liulishuo/okdownload/core/download/DownloadChain;
    move v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;-><init>(ILcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/download/DownloadCache;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)V
    return-object v0
.end method

.method public cancel()V
  .registers 2
  .line 102
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->finished:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->currentThread:Ljava/lang/Thread;
    if-nez v0, :L0
    goto :L1
  :L0
  .line 104
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->currentThread:Ljava/lang/Thread;
    invoke-virtual { v0 }, Ljava/lang/Thread;->interrupt()V
  :L1
    return-void
.end method

.method public flushNoCallbackIncreaseBytes()V
  .registers 8
  .line 163
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->noCallbackIncreaseBytes:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-nez v0, :L0
    return-void
  :L0
  .line 165
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->callbackDispatcher:Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;->dispatch()Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->task:Lcom/liulishuo/okdownload/DownloadTask;
    iget v4, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->blockIndex:I
    iget-wide v5, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->noCallbackIncreaseBytes:J
    invoke-interface { v0, v1, v4, v5, v6 }, Lcom/liulishuo/okdownload/DownloadListener;->fetchProgress(Lcom/liulishuo/okdownload/DownloadTask;IJ)V
  .line 166
    iput-wide v2, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->noCallbackIncreaseBytes:J
    return-void
.end method

.method public getBlockIndex()I
  .registers 2
  .line 116
    iget v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->blockIndex:I
    return v0
.end method

.method public getCache()Lcom/liulishuo/okdownload/core/download/DownloadCache;
  .registers 2
  .line 124
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
    return-object v0
.end method

.method public declared-synchronized getConnection()Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 136
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connection:Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
  :L1
    monitor-exit p0
    return-object v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized getConnectionOrCreate()Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L4 } :L6
  .catchall { :L5 .. :L7 } :L6
  .registers 5
    const-string v0, "create connection on url: "
    monitor-enter p0
  :L0
  .line 140
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isInterrupt()Z
    move-result v1
    if-nez v1, :L5
  .line 142
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connection:Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    if-nez v1, :L3
  .line 144
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->getRedirectLocation()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L1
    goto :L2
  :L1
  .line 148
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getUrl()Ljava/lang/String;
    move-result-object v1
  :L2
  .line 151
    const-string v2, "DownloadChain"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 153
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->connectionFactory()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;
    move-result-object v0
    invoke-interface { v0, v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;->create(Ljava/lang/String;)Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connection:Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
  :L3
  .line 155
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connection:Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
  :L4
    monitor-exit p0
    return-object v0
  :L5
  .line 140
    sget-object v0, Lcom/liulishuo/okdownload/core/exception/InterruptException;->SIGNAL:Lcom/liulishuo/okdownload/core/exception/InterruptException;
    throw v0
  :L6
    move-exception v0
    monitor-exit p0
  :L7
    throw v0
.end method

.method public getDownloadStore()Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
  .registers 2
  .line 236
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    return-object v0
.end method

.method public getInfo()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .registers 2
  .line 112
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    return-object v0
.end method

.method public getOutputStream()Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
  .registers 2
  .line 132
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->getOutputStream()Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    move-result-object v0
    return-object v0
.end method

.method public getResponseContentLength()J
  .registers 3
  .line 94
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->responseContentLength:J
    return-wide v0
.end method

.method public getTask()Lcom/liulishuo/okdownload/DownloadTask;
  .registers 2
  .line 108
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->task:Lcom/liulishuo/okdownload/DownloadTask;
    return-object v0
.end method

.method public increaseCallbackBytes(J)V
  .registers 5
  .line 159
    iget-wide v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->noCallbackIncreaseBytes:J
    add-long/2addr v0, p1
    iput-wide v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->noCallbackIncreaseBytes:J
    return-void
.end method

.method isFinished()Z
  .registers 2
  .line 233
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->finished:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z
    move-result v0
    return v0
.end method

.method public loopFetch()J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 224
    iget v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchIndex:I
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchInterceptorList:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ne v0, v1, :L0
  .line 226
    iget v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchIndex:I
    add-int/lit8 v0, v0, -1
    iput v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchIndex:I
  :L0
  .line 228
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->processFetch()J
    move-result-wide v0
    return-wide v0
.end method

.method public processConnect()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 214
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isInterrupt()Z
    move-result v0
    if-nez v0, :L0
  .line 215
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectInterceptorList:Ljava/util/List;
    iget v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectIndex:I
    add-int/lit8 v2, v1, 1
    iput v2, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectIndex:I
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/liulishuo/okdownload/core/interceptor/Interceptor$Connect;
    invoke-interface { v0, p0 }, Lcom/liulishuo/okdownload/core/interceptor/Interceptor$Connect;->interceptConnect(Lcom/liulishuo/okdownload/core/download/DownloadChain;)Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
    move-result-object v0
    return-object v0
  :L0
  .line 214
    sget-object v0, Lcom/liulishuo/okdownload/core/exception/InterruptException;->SIGNAL:Lcom/liulishuo/okdownload/core/exception/InterruptException;
    throw v0
.end method

.method public processFetch()J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 219
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isInterrupt()Z
    move-result v0
    if-nez v0, :L0
  .line 220
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchInterceptorList:Ljava/util/List;
    iget v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchIndex:I
    add-int/lit8 v2, v1, 1
    iput v2, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchIndex:I
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/liulishuo/okdownload/core/interceptor/Interceptor$Fetch;
    invoke-interface { v0, p0 }, Lcom/liulishuo/okdownload/core/interceptor/Interceptor$Fetch;->interceptFetch(Lcom/liulishuo/okdownload/core/download/DownloadChain;)J
    move-result-wide v0
    return-wide v0
  :L0
  .line 219
    sget-object v0, Lcom/liulishuo/okdownload/core/exception/InterruptException;->SIGNAL:Lcom/liulishuo/okdownload/core/exception/InterruptException;
    throw v0
.end method

.method public declared-synchronized releaseConnection()V
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 4
    const-string v0, "release connection "
    monitor-enter p0
  :L0
  .line 205
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connection:Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    if-eqz v1, :L1
  .line 206
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connection:Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    invoke-interface { v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection;->release()V
  .line 207
    const-string v1, "DownloadChain"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connection:Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " task["
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "] block["
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v2, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->blockIndex:I
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "]"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  :L1
    const/4 v0, 0
  .line 210
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connection:Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
  :L2
  .line 211
    monitor-exit p0
    return-void
  :L3
    move-exception v0
  :L4
    monitor-exit p0
  :L5
    throw v0
.end method

.method releaseConnectionAsync()V
  .registers 3
  .line 257
    sget-object v0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->EXECUTOR:Ljava/util/concurrent/ExecutorService;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->releaseConnectionRunnable:Ljava/lang/Runnable;
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method public resetConnectForRetry()V
  .registers 2
    const/4 v0, 1
  .line 200
    iput v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectIndex:I
  .line 201
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->releaseConnection()V
    return-void
.end method

.method public run()V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .registers 4
  .line 241
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->isFinished()Z
    move-result v0
    if-nez v0, :L4
  .line 244
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->currentThread:Ljava/lang/Thread;
    const/4 v0, 1
  :L0
  .line 247
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->start()V
  :L1
  .line 251
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->finished:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { v1, v0 }, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
  .line 252
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->releaseConnectionAsync()V
    return-void
  :L2
    move-exception v1
  .line 251
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->finished:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { v2, v0 }, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
  .line 252
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->releaseConnectionAsync()V
  .line 253
    throw v1
  :L3
  .line 251
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->finished:Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { v1, v0 }, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
  .line 252
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->releaseConnectionAsync()V
    return-void
  :L4
  .line 242
    new-instance v0, Ljava/lang/IllegalAccessError;
    const-string v1, "The chain has been finished!"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalAccessError;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public declared-synchronized setConnection(Lcom/liulishuo/okdownload/core/connection/DownloadConnection;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 120
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connection:Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
  :L1
  .line 121
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public setRedirectLocation(Ljava/lang/String;)V
  .registers 3
  .line 128
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->setRedirectLocation(Ljava/lang/String;)V
    return-void
.end method

.method public setResponseContentLength(J)V
  .registers 3
  .line 98
    iput-wide p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->responseContentLength:J
    return-void
.end method

.method start()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 11
  .line 170
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    move-result-object v0
  .line 172
    new-instance v1, Lcom/liulishuo/okdownload/core/interceptor/RetryInterceptor;
    invoke-direct { v1 }, Lcom/liulishuo/okdownload/core/interceptor/RetryInterceptor;-><init>()V
  .line 173
    new-instance v2, Lcom/liulishuo/okdownload/core/interceptor/BreakpointInterceptor;
    invoke-direct { v2 }, Lcom/liulishuo/okdownload/core/interceptor/BreakpointInterceptor;-><init>()V
  .line 174
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectInterceptorList:Ljava/util/List;
    invoke-interface { v3, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 175
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectInterceptorList:Ljava/util/List;
    invoke-interface { v3, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 176
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectInterceptorList:Ljava/util/List;
    new-instance v4, Lcom/liulishuo/okdownload/core/interceptor/connect/HeaderInterceptor;
    invoke-direct { v4 }, Lcom/liulishuo/okdownload/core/interceptor/connect/HeaderInterceptor;-><init>()V
    invoke-interface { v3, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 177
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectInterceptorList:Ljava/util/List;
    new-instance v4, Lcom/liulishuo/okdownload/core/interceptor/connect/CallServerInterceptor;
    invoke-direct { v4 }, Lcom/liulishuo/okdownload/core/interceptor/connect/CallServerInterceptor;-><init>()V
    invoke-interface { v3, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 v3, 0
  .line 179
    iput v3, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->connectIndex:I
  .line 180
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->processConnect()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
    move-result-object v4
  .line 181
    iget-object v5, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
    invoke-virtual { v5 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isInterrupt()Z
    move-result v5
    if-nez v5, :L0
  .line 185
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;->dispatch()Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v5
    iget-object v6, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->task:Lcom/liulishuo/okdownload/DownloadTask;
    iget v7, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->blockIndex:I
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getResponseContentLength()J
    move-result-wide v8
    invoke-interface { v5, v6, v7, v8, v9 }, Lcom/liulishuo/okdownload/DownloadListener;->fetchStart(Lcom/liulishuo/okdownload/DownloadTask;IJ)V
  .line 187
    new-instance v5, Lcom/liulishuo/okdownload/core/interceptor/FetchDataInterceptor;
    iget v6, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->blockIndex:I
  .line 188
    invoke-interface { v4 }, Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;->getInputStream()Ljava/io/InputStream;
    move-result-object v4
  .line 189
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getOutputStream()Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    move-result-object v7
    iget-object v8, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-direct { v5, v6, v4, v7, v8 }, Lcom/liulishuo/okdownload/core/interceptor/FetchDataInterceptor;-><init>(ILjava/io/InputStream;Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;Lcom/liulishuo/okdownload/DownloadTask;)V
  .line 190
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchInterceptorList:Ljava/util/List;
    invoke-interface { v4, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 191
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchInterceptorList:Ljava/util/List;
    invoke-interface { v1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 192
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchInterceptorList:Ljava/util/List;
    invoke-interface { v1, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 194
    iput v3, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->fetchIndex:I
  .line 195
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->processFetch()J
    move-result-wide v1
  .line 196
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;->dispatch()Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->task:Lcom/liulishuo/okdownload/DownloadTask;
    iget v4, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain;->blockIndex:I
    invoke-interface { v0, v3, v4, v1, v2 }, Lcom/liulishuo/okdownload/DownloadListener;->fetchEnd(Lcom/liulishuo/okdownload/DownloadTask;IJ)V
    return-void
  :L0
  .line 182
    sget-object v0, Lcom/liulishuo/okdownload/core/exception/InterruptException;->SIGNAL:Lcom/liulishuo/okdownload/core/exception/InterruptException;
    throw v0
.end method
