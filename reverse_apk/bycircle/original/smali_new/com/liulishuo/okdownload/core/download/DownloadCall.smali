.class public Lcom/liulishuo/okdownload/core/download/DownloadCall;
.super Lcom/liulishuo/okdownload/core/NamedRunnable;
.implements Ljava/lang/Comparable;
.source "DownloadCall.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/liulishuo/okdownload/core/NamedRunnable;",
    "Ljava/lang/Comparable<",
    "Lcom/liulishuo/okdownload/core/download/DownloadCall;",
    ">;"
  }
.end annotation

.field private final static EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field final static MAX_COUNT_RETRY_FOR_PRECONDITION_FAILED:I = 1

.field private final static TAG:Ljava/lang/String; = "DownloadCall"

.field public final asyncExecuted:Z

.field final blockChainList:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/liulishuo/okdownload/core/download/DownloadChain;",
      ">;"
    }
  .end annotation
.end field

.field volatile cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;

.field volatile canceled:Z

.field volatile currentThread:Ljava/lang/Thread;

.field volatile finishing:Z

.field private final store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;

.field public final task:Lcom/liulishuo/okdownload/DownloadTask;

.method static constructor <clinit>()V
  .registers 8
  .line 50
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v6, Ljava/util/concurrent/SynchronousQueue;
    invoke-direct { v6 }, Ljava/util/concurrent/SynchronousQueue;-><init>()V
    const-string v1, "OkDownload Block"
    const/4 v2, 0
  .line 52
    invoke-static { v1, v2 }, Lcom/liulishuo/okdownload/core/Util;->threadFactory(Ljava/lang/String;Z)Ljava/util/concurrent/ThreadFactory;
    move-result-object v7
    const/4 v1, 0
    const v2, 2147483647
    const-wide/16 v3, 60
    invoke-direct/range { v0 .. v7 }, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V
    sput-object v0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->EXECUTOR:Ljava/util/concurrent/ExecutorService;
    return-void
.end method

.method private constructor <init>(Lcom/liulishuo/okdownload/DownloadTask;ZLcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)V
  .registers 5
  .line 69
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-direct { p0, p1, p2, v0, p3 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;-><init>(Lcom/liulishuo/okdownload/DownloadTask;ZLjava/util/ArrayList;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)V
    return-void
.end method

.method constructor <init>(Lcom/liulishuo/okdownload/DownloadTask;ZLjava/util/ArrayList;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "Z",
      "Ljava/util/ArrayList<",
      "Lcom/liulishuo/okdownload/core/download/DownloadChain;",
      ">;",
      "Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;",
      ")V"
    }
  .end annotation
  .registers 7
  .line 75
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "download call: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/liulishuo/okdownload/core/NamedRunnable;-><init>(Ljava/lang/String;)V
  .line 76
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 77
    iput-boolean p2, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->asyncExecuted:Z
  .line 78
    iput-object p3, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->blockChainList:Ljava/util/ArrayList;
  .line 79
    iput-object p4, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    return-void
.end method

.method public static create(Lcom/liulishuo/okdownload/DownloadTask;ZLcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)Lcom/liulishuo/okdownload/core/download/DownloadCall;
  .registers 4
  .line 84
    new-instance v0, Lcom/liulishuo/okdownload/core/download/DownloadCall;
    invoke-direct { v0, p0, p1, p2 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;-><init>(Lcom/liulishuo/okdownload/DownloadTask;ZLcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)V
    return-object v0
.end method

.method private inspectTaskEnd(Lcom/liulishuo/okdownload/core/download/DownloadCache;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 6
  .line 272
    sget-object v0, Lcom/liulishuo/okdownload/core/cause/EndCause;->CANCELED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    if-eq p2, v0, :L7
  .line 276
    monitor-enter p0
  :L0
  .line 277
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->canceled:Z
    if-eqz v0, :L1
    monitor-exit p0
    return-void
  :L1
    const/4 v0, 1
  .line 278
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->finishing:Z
  .line 279
    monitor-exit p0
  :L2
  .line 281
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-interface { v0, v1, p2, p3 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->onTaskEnd(ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  .line 282
    sget-object v0, Lcom/liulishuo/okdownload/core/cause/EndCause;->COMPLETED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    if-ne p2, v0, :L3
  .line 283
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-interface { v0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->markFileClear(I)Z
  .line 284
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->processFileStrategy()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    move-result-object v0
  .line 285
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->getOutputStream()Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    move-result-object p1
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0, p1, v1 }, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->completeProcessStream(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;Lcom/liulishuo/okdownload/DownloadTask;)V
  :L3
  .line 288
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;->dispatch()Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object p1
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-interface { p1, v0, p2, p3 }, Lcom/liulishuo/okdownload/DownloadListener;->taskEnd(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
    return-void
  :L4
    move-exception p1
  :L5
  .line 279
    monitor-exit p0
  :L6
    throw p1
  :L7
  .line 273
    new-instance p1, Ljava/lang/IllegalAccessError;
    const-string p2, "can't recognize cancelled on here"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalAccessError;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private inspectTaskStart()V
  .registers 3
  .line 265
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-interface { v0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->onTaskStart(I)V
  .line 266
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;->dispatch()Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-interface { v0, v1 }, Lcom/liulishuo/okdownload/DownloadListener;->taskStart(Lcom/liulishuo/okdownload/DownloadTask;)V
    return-void
.end method

.method assembleBlockAndCallbackFromBeginning(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
  .registers 7
  .line 383
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;->getInstanceLength()J
    move-result-wide v1
  .line 384
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;->isAcceptRange()Z
    move-result p2
  .line 383
    invoke-static { v0, p1, v1, v2, p2 }, Lcom/liulishuo/okdownload/core/Util;->assembleBlock(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;JZ)V
  .line 385
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;->dispatch()Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object p2
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 386
    invoke-interface { p2, v0, p1, p3 }, Lcom/liulishuo/okdownload/DownloadListener;->downloadFromBeginning(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
    return-void
.end method

.method public cancel()Z
  .catchall { :L0 .. :L3 } :L11
  .catchall { :L12 .. :L13 } :L11
  .registers 10
  .line 88
    monitor-enter p0
  :L0
  .line 89
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->canceled:Z
    const/4 v1, 0
    if-eqz v0, :L1
    monitor-exit p0
    return v1
  :L1
  .line 90
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->finishing:Z
    if-eqz v0, :L2
    monitor-exit p0
    return v1
  :L2
    const/4 v0, 1
  .line 91
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->canceled:Z
  .line 92
    monitor-exit p0
  :L3
  .line 94
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v2
  .line 96
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/OkDownload;->downloadDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;
    move-result-object v4
    invoke-virtual { v4, p0 }, Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;->flyingCanceled(Lcom/liulishuo/okdownload/core/download/DownloadCall;)V
  .line 98
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
    if-eqz v4, :L4
  .line 99
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->setUserCanceled()V
  :L4
  .line 107
    iget-object v5, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->blockChainList:Ljava/util/ArrayList;
    invoke-virtual { v5 }, Ljava/util/ArrayList;->toArray()[Ljava/lang/Object;
    move-result-object v5
    if-eqz v5, :L8
  .line 108
    array-length v6, v5
    if-nez v6, :L5
    goto :L8
  :L5
  .line 116
    array-length v6, v5
  :L6
    if-ge v1, v6, :L9
    aget-object v7, v5, v1
  .line 117
    instance-of v8, v7, Lcom/liulishuo/okdownload/core/download/DownloadChain;
    if-eqz v8, :L7
  .line 118
    check-cast v7, Lcom/liulishuo/okdownload/core/download/DownloadChain;
    invoke-virtual { v7 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->cancel()V
  :L7
    add-int/lit8 v1, v1, 1
    goto :L6
  :L8
  .line 109
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->currentThread:Ljava/lang/Thread;
    if-eqz v1, :L9
  .line 110
    const-string v1, "DownloadCall"
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "interrupt thread with cancel operation because of chains are not running "
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v6, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 112
    invoke-virtual { v6 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v6
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
  .line 110
    invoke-static { v1, v5 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 113
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->currentThread:Ljava/lang/Thread;
    invoke-virtual { v1 }, Ljava/lang/Thread;->interrupt()V
  :L9
    if-eqz v4, :L10
  .line 123
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->getOutputStream()Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->cancelAsync()V
  :L10
  .line 125
    const-string v1, "DownloadCall"
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "cancel task "
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v5, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v5 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, " consume: "
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
  .line 126
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v5
    sub-long/2addr v5, v2
    invoke-virtual { v4, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "ms"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 125
    invoke-static { v1, v2 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    return v0
  :L11
    move-exception v0
  :L12
  .line 92
    monitor-exit p0
  :L13
    throw v0
.end method

.method public compareTo(Lcom/liulishuo/okdownload/core/download/DownloadCall;)I
  .registers 3
  .line 404
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->getPriority()I
    move-result p1
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->getPriority()I
    move-result v0
    sub-int/2addr p1, v0
    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
  .registers 2
  .line 49
    check-cast p1, Lcom/liulishuo/okdownload/core/download/DownloadCall;
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->compareTo(Lcom/liulishuo/okdownload/core/download/DownloadCall;)I
    move-result p1
    return p1
.end method

.method createCache(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/download/DownloadCache;
  .registers 5
  .line 293
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->processFileStrategy()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    move-result-object v0
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
  .line 294
    invoke-virtual { v0, v1, p1, v2 }, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->createProcessStream(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    move-result-object p1
  .line 295
    new-instance v0, Lcom/liulishuo/okdownload/core/download/DownloadCache;
    invoke-direct { v0, p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;-><init>(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;)V
    return-object v0
.end method

.method createLocalCheck(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;J)Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;
  .registers 6
  .line 367
    new-instance v0, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-direct { v0, v1, p1, p2, p3 }, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;-><init>(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;J)V
    return-object v0
.end method

.method createRemoteCheck(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;
  .registers 4
  .line 372
    new-instance v0, Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-direct { v0, v1, p1 }, Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;-><init>(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
    return-object v0
.end method

.method public equalsTask(Lcom/liulishuo/okdownload/DownloadTask;)Z
  .registers 3
  .line 394
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/DownloadTask;->equals(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public execute()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;
    }
  .end annotation
  .catch Ljava/io/IOException; { :L2 .. :L4 } :L20
  .catch Ljava/io/IOException; { :L6 .. :L7 } :L19
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L18
  .catch Ljava/io/IOException; { :L10 .. :L13 } :L18
  .registers 14
  .line 136
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->currentThread:Ljava/lang/Thread;
  .line 142
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
  .line 143
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->processFileStrategy()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    move-result-object v1
  .line 146
    invoke-direct { p0 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->inspectTaskStart()V
    const/4 v2, 0
    move v3, v2
  :L0
  .line 149
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/DownloadTask;->getUrl()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v4
    const/4 v5, 1
    if-gtz v4, :L1
  .line 150
    new-instance v0, Lcom/liulishuo/okdownload/core/download/DownloadCache$PreError;
    new-instance v1, Ljava/io/IOException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string/jumbo v3, "unexpected url: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 151
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/DownloadTask;->getUrl()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    invoke-direct { v0, v1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache$PreError;-><init>(Ljava/io/IOException;)V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
    goto/16 :L21
  :L1
  .line 155
    iget-boolean v4, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->canceled:Z
    if-eqz v4, :L2
    goto/16 :L21
  :L2
  .line 160
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v6, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v6 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v6
    invoke-interface { v4, v6 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->get(I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object v4
    if-nez v4, :L3
  .line 162
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v6, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-interface { v4, v6 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->createAndInsert(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object v4
  :L3
  .line 166
    invoke-virtual { p0, v4 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->setInfoToTask(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  :L4
  .line 171
    iget-boolean v6, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->canceled:Z
    if-eqz v6, :L5
    goto/16 :L21
  :L5
  .line 174
    invoke-virtual { p0, v4 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->createCache(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/download/DownloadCache;
    move-result-object v6
  .line 175
    iput-object v6, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
  .line 178
    invoke-virtual { p0, v4 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->createRemoteCheck(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;
    move-result-object v7
  :L6
  .line 180
    invoke-virtual { v7 }, Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;->check()V
  :L7
  .line 185
    iget-object v8, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v8 }, Lcom/liulishuo/okdownload/DownloadTask;->getRedirectLocation()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v6, v8 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->setRedirectLocation(Ljava/lang/String;)V
  .line 188
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->getFileLock()Lcom/liulishuo/okdownload/core/file/FileLock;
    move-result-object v8
    iget-object v9, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v9 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object v9
    invoke-virtual { v9 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v8, v9 }, Lcom/liulishuo/okdownload/core/file/FileLock;->waitForRelease(Ljava/lang/String;)V
  .line 191
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v8
    invoke-virtual { v8 }, Lcom/liulishuo/okdownload/OkDownload;->downloadStrategy()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    move-result-object v8
    iget-object v9, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 192
    invoke-virtual { v7 }, Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;->getInstanceLength()J
    move-result-wide v10
    invoke-virtual { v8, v9, v4, v10, v11 }, Lcom/liulishuo/okdownload/core/download/DownloadStrategy;->inspectAnotherSameInfo(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;J)Z
  :L8
  .line 195
    invoke-virtual { v7 }, Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;->isResumable()Z
    move-result v8
  :L9
    const-string v9, " "
    const-string v10, "DownloadCall"
    if-eqz v8, :L12
  :L10
  .line 198
    invoke-virtual { v7 }, Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;->getInstanceLength()J
    move-result-wide v11
  .line 197
    invoke-virtual { p0, v4, v11, v12 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->createLocalCheck(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;J)Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;
    move-result-object v8
  .line 199
    invoke-virtual { v8 }, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->check()V
  .line 200
    invoke-virtual { v8 }, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->isDirty()Z
    move-result v11
    if-eqz v11, :L11
  .line 201
    new-instance v11, Ljava/lang/StringBuilder;
    invoke-direct { v11 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v12, "breakpoint invalid: download from beginning because of local check is dirty "
    invoke-virtual { v11, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v11
    iget-object v12, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 202
    invoke-virtual { v12 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v12
    invoke-virtual { v11, v12 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v11
    invoke-virtual { v11, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
  .line 201
    invoke-static { v10, v9 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 204
    iget-object v9, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v1, v9 }, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->discardProcess(Lcom/liulishuo/okdownload/DownloadTask;)V
  .line 206
    invoke-virtual { v8 }, Lcom/liulishuo/okdownload/core/download/BreakpointLocalCheck;->getCauseOrThrow()Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    move-result-object v8
  .line 205
    invoke-virtual { p0, v4, v7, v8 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->assembleBlockAndCallbackFromBeginning(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
    goto :L13
  :L11
  .line 208
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;->dispatch()Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v7
    iget-object v8, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 209
    invoke-interface { v7, v8, v4 }, Lcom/liulishuo/okdownload/DownloadListener;->downloadFromBreakpoint(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
    goto :L13
  :L12
  .line 212
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v11, "breakpoint invalid: download from beginning because of remote check not resumable "
    invoke-virtual { v8, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    iget-object v11, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 213
    invoke-virtual { v11 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v11
    invoke-virtual { v8, v11 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v8
  .line 212
    invoke-static { v10, v8 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 215
    iget-object v8, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v1, v8 }, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->discardProcess(Lcom/liulishuo/okdownload/DownloadTask;)V
  .line 217
    invoke-virtual { v7 }, Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;->getCauseOrThrow()Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;
    move-result-object v8
  .line 216
    invoke-virtual { p0, v4, v7, v8 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->assembleBlockAndCallbackFromBeginning(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/download/BreakpointRemoteCheck;Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
  :L13
  .line 225
    invoke-virtual { p0, v6, v4 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->start(Lcom/liulishuo/okdownload/core/download/DownloadCache;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .line 227
    iget-boolean v4, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->canceled:Z
    if-eqz v4, :L14
    goto :L21
  :L14
  .line 230
    invoke-virtual { v6 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isPreconditionFailed()Z
    move-result v4
    if-eqz v4, :L16
    add-int/lit8 v4, v3, 1
    if-ge v3, v5, :L15
  .line 232
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v6, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v6 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v6
    invoke-interface { v3, v6 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->remove(I)V
    move v3, v4
    move v4, v5
    goto :L17
  :L15
    move v3, v4
  :L16
    move v4, v2
  :L17
    if-nez v4, :L0
    goto :L21
  :L18
    move-exception v0
  .line 220
    invoke-virtual { v6, v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->setUnknownError(Ljava/io/IOException;)V
    goto :L21
  :L19
    move-exception v0
  .line 182
    invoke-virtual { v6, v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->catchException(Ljava/io/IOException;)V
    goto :L21
  :L20
    move-exception v0
  .line 168
    new-instance v1, Lcom/liulishuo/okdownload/core/download/DownloadCache$PreError;
    invoke-direct { v1, v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache$PreError;-><init>(Ljava/io/IOException;)V
    iput-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
  :L21
  .line 240
    iput-boolean v5, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->finishing:Z
  .line 241
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->blockChainList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 243
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->cache:Lcom/liulishuo/okdownload/core/download/DownloadCache;
  .line 244
    iget-boolean v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->canceled:Z
    if-nez v1, :L28
    if-nez v0, :L22
    goto :L28
  :L22
  .line 248
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isServerCanceled()Z
    move-result v1
    if-nez v1, :L26
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isUnknownError()Z
    move-result v1
    if-nez v1, :L26
  .line 249
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isPreconditionFailed()Z
    move-result v1
    if-eqz v1, :L23
    goto :L26
  :L23
  .line 253
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isFileBusyAfterRun()Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L24
  .line 254
    sget-object v1, Lcom/liulishuo/okdownload/core/cause/EndCause;->FILE_BUSY:Lcom/liulishuo/okdownload/core/cause/EndCause;
    goto :L27
  :L24
  .line 255
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->isPreAllocateFailed()Z
    move-result v1
    if-eqz v1, :L25
  .line 256
    sget-object v1, Lcom/liulishuo/okdownload/core/cause/EndCause;->PRE_ALLOCATE_FAILED:Lcom/liulishuo/okdownload/core/cause/EndCause;
  .line 257
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->getRealCause()Ljava/io/IOException;
    move-result-object v2
    goto :L27
  :L25
  .line 259
    sget-object v1, Lcom/liulishuo/okdownload/core/cause/EndCause;->COMPLETED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    goto :L27
  :L26
  .line 251
    sget-object v1, Lcom/liulishuo/okdownload/core/cause/EndCause;->ERROR:Lcom/liulishuo/okdownload/core/cause/EndCause;
  .line 252
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->getRealCause()Ljava/io/IOException;
    move-result-object v2
  :L27
  .line 261
    invoke-direct { p0, v0, v1, v2 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->inspectTaskEnd(Lcom/liulishuo/okdownload/core/download/DownloadCache;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  :L28
    return-void
.end method

.method protected finished()V
  .registers 3
  .line 334
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->downloadDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;->finish(Lcom/liulishuo/okdownload/core/download/DownloadCall;)V
  .line 335
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "call is finished "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "DownloadCall"
    invoke-static { v1, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public getFile()Ljava/io/File;
  .registers 2
  .line 398
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object v0
    return-object v0
.end method

.method getPriority()I
  .registers 2
  .line 300
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getPriority()I
    move-result v0
    return v0
.end method

.method protected interrupted(Ljava/lang/InterruptedException;)V
  .registers 2
    return-void
.end method

.method public isCanceled()Z
  .registers 2
  .line 130
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->canceled:Z
    return v0
.end method

.method public isFinishing()Z
  .registers 2
  .line 132
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->finishing:Z
    return v0
.end method

.method setInfoToTask(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .registers 3
  .line 377
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-static { v0, p1 }, Lcom/liulishuo/okdownload/DownloadTask$TaskHideWrapper;->setBreakpointInfo(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
    return-void
.end method

.method start(Lcom/liulishuo/okdownload/core/download/DownloadCache;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;
    }
  .end annotation
  .registers 12
  .line 304
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlockCount()I
    move-result v0
  .line 305
    new-instance v1, Ljava/util/ArrayList;
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlockCount()I
    move-result v2
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 306
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    const/4 v3, 0
  :L0
    if-ge v3, v0, :L3
  .line 308
    invoke-virtual { p2, v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlock(I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    move-result-object v4
  .line 309
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getCurrentOffset()J
    move-result-wide v5
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getContentLength()J
    move-result-wide v7
    invoke-static { v5, v6, v7, v8 }, Lcom/liulishuo/okdownload/core/Util;->isCorrectFull(JJ)Z
    move-result v5
    if-eqz v5, :L1
    goto :L2
  :L1
  .line 313
    invoke-static { v4 }, Lcom/liulishuo/okdownload/core/Util;->resetBlockIfDirty(Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;)V
  .line 314
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->task:Lcom/liulishuo/okdownload/DownloadTask;
    iget-object v5, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    invoke-static { v3, v4, p2, p1, v5 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->createChain(ILcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/download/DownloadCache;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)Lcom/liulishuo/okdownload/core/download/DownloadChain;
    move-result-object v4
  .line 315
    invoke-interface { v1, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 316
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->getBlockIndex()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-interface { v2, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    add-int/lit8 v3, v3, 1
    goto :L0
  :L3
  .line 319
    iget-boolean p2, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->canceled:Z
    if-eqz p2, :L4
    return-void
  :L4
  .line 323
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/download/DownloadCache;->getOutputStream()Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    move-result-object p1
    invoke-virtual { p1, v2 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->setRequireStreamBlocks(Ljava/util/List;)V
  .line 325
    invoke-virtual { p0, v1 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->startBlocks(Ljava/util/List;)V
    return-void
.end method

.method startBlocks(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/liulishuo/okdownload/core/download/DownloadChain;",
      ">;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/InterruptedException;
    }
  .end annotation
  .catchall { :L0 .. :L4 } :L8
  .catch Ljava/util/concurrent/CancellationException; { :L5 .. :L6 } :L3
  .catch Ljava/util/concurrent/ExecutionException; { :L5 .. :L6 } :L3
  .catchall { :L5 .. :L6 } :L8
  .catchall { :L9 .. :L12 } :L12
  .registers 6
  .line 339
    new-instance v0, Ljava/util/ArrayList;
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
  :L0
  .line 341
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/liulishuo/okdownload/core/download/DownloadChain;
  .line 342
    invoke-virtual { p0, v2 }, Lcom/liulishuo/okdownload/core/download/DownloadCall;->submitChain(Lcom/liulishuo/okdownload/core/download/DownloadChain;)Ljava/util/concurrent/Future;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 345
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->blockChainList:Ljava/util/ArrayList;
    invoke-virtual { v1, p1 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 347
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L7
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/concurrent/Future;
  .line 348
    invoke-interface { v2 }, Ljava/util/concurrent/Future;->isDone()Z
    move-result v3
  :L4
    if-nez v3, :L3
  :L5
  .line 350
    invoke-interface { v2 }, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
  :L6
    goto :L3
  :L7
  .line 360
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->blockChainList:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z
    return-void
  :L8
    move-exception v1
  :L9
  .line 355
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L10
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L11
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/concurrent/Future;
    const/4 v3, 1
  .line 356
    invoke-interface { v2, v3 }, Ljava/util/concurrent/Future;->cancel(Z)Z
    goto :L10
  :L11
  .line 358
    throw v1
  :L12
    move-exception v0
  .line 360
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->blockChainList:Ljava/util/ArrayList;
    invoke-virtual { v1, p1 }, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z
  .line 361
    throw v0
.end method

.method submitChain(Lcom/liulishuo/okdownload/core/download/DownloadChain;)Ljava/util/concurrent/Future;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/core/download/DownloadChain;",
      ")",
      "Ljava/util/concurrent/Future<",
      "*>;"
    }
  .end annotation
  .registers 3
  .line 390
    sget-object v0, Lcom/liulishuo/okdownload/core/download/DownloadCall;->EXECUTOR:Ljava/util/concurrent/ExecutorService;
    invoke-interface { v0, p1 }, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    move-result-object p1
    return-object p1
.end method
