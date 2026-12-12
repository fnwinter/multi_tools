.class public Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
.super Ljava/lang/Object;
.source "MultiPointOutputStream.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
  }
.end annotation

.field private final static FILE_IO_EXECUTOR:Ljava/util/concurrent/ExecutorService;

.field private final static TAG:Ljava/lang/String; = "MultiPointOutputStream"

.field final allNoSyncLength:Ljava/util/concurrent/atomic/AtomicLong;

.field canceled:Z

.field final doneState:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;

.field private volatile firstOutputStream:Z

.field private final flushBufferSize:I

.field private final info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;

.field private final isPreAllocateLength:Z

.field final lastSyncTimestamp:Ljava/util/concurrent/atomic/AtomicLong;

.field noMoreStreamList:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field final noSyncLengthMap:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Ljava/util/concurrent/atomic/AtomicLong;",
      ">;"
    }
  .end annotation
.end field

.field final outputStreamMap:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;",
      ">;"
    }
  .end annotation
.end field

.field final parkedRunBlockThreadMap:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Ljava/lang/Thread;",
      ">;"
    }
  .end annotation
.end field

.field private path:Ljava/lang/String;

.field requireStreamBlocks:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field volatile runSyncThread:Ljava/lang/Thread;

.field state:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;

.field private final store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;

.field private final supportSeek:Z

.field private final syncBufferIntervalMills:I

.field private final syncBufferSize:I

.field syncException:Ljava/io/IOException;

.field volatile syncFuture:Ljava/util/concurrent/Future;

.field private final syncRunnable:Ljava/lang/Runnable;

.field private final task:Lcom/liulishuo/okdownload/DownloadTask;

.method static constructor <clinit>()V
  .registers 9
  .line 55
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v6, Ljava/util/concurrent/SynchronousQueue;
    invoke-direct { v6 }, Ljava/util/concurrent/SynchronousQueue;-><init>()V
    const-string v0, "OkDownload file io"
    const/4 v1, 0
  .line 58
    invoke-static { v0, v1 }, Lcom/liulishuo/okdownload/core/Util;->threadFactory(Ljava/lang/String;Z)Ljava/util/concurrent/ThreadFactory;
    move-result-object v7
    const v2, 2147483647
    const-wide/16 v3, 60
    move-object v0, v8
    invoke-direct/range { v0 .. v7 }, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V
    sput-object v8, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->FILE_IO_EXECUTOR:Ljava/util/concurrent/ExecutorService;
    return-void
.end method

.method public constructor <init>(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)V
  .registers 5
    const/4 v0, 0
  .line 123
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;-><init>(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;Ljava/lang/Runnable;)V
    return-void
.end method

.method constructor <init>(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;Ljava/lang/Runnable;)V
  .registers 6
  .line 92
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 60
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->outputStreamMap:Landroid/util/SparseArray;
  .line 62
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noSyncLengthMap:Landroid/util/SparseArray;
  .line 63
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-direct { v0 }, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->allNoSyncLength:Ljava/util/concurrent/atomic/AtomicLong;
  .line 64
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-direct { v0 }, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->lastSyncTimestamp:Ljava/util/concurrent/atomic/AtomicLong;
    const/4 v0, 0
  .line 65
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->canceled:Z
  .line 78
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->parkedRunBlockThreadMap:Landroid/util/SparseArray;
  .line 185
    new-instance v0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->doneState:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
  .line 361
    new-instance v0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->state:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    const/4 v0, 1
  .line 497
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->firstOutputStream:Z
  .line 93
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 94
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getFlushBufferSize()I
    move-result v0
    iput v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->flushBufferSize:I
  .line 95
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getSyncBufferSize()I
    move-result v0
    iput v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncBufferSize:I
  .line 96
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getSyncBufferIntervalMills()I
    move-result v0
    iput v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncBufferIntervalMills:I
  .line 97
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .line 99
    iput-object p3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
  .line 100
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/OkDownload;->outputStreamFactory()Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
    move-result-object p2
    invoke-interface { p2 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;->supportSeek()Z
    move-result p2
    iput-boolean p2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->supportSeek:Z
  .line 101
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/OkDownload;->processFileStrategy()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    move-result-object p2
  .line 102
    invoke-virtual { p2, p1 }, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->isPreAllocateLength(Lcom/liulishuo/okdownload/DownloadTask;)Z
    move-result p2
    iput-boolean p2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->isPreAllocateLength:Z
  .line 103
    new-instance p2, Ljava/util/ArrayList;
    invoke-direct { p2 }, Ljava/util/ArrayList;-><init>()V
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noMoreStreamList:Ljava/util/ArrayList;
    if-nez p4, :L0
  .line 106
    new-instance p2, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$1;
    invoke-direct { p2, p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$1;-><init>(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;)V
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncRunnable:Ljava/lang/Runnable;
    goto :L1
  :L0
  .line 113
    iput-object p4, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncRunnable:Ljava/lang/Runnable;
  :L1
  .line 116
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object p1
    if-eqz p1, :L2
  .line 117
    invoke-virtual { p1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->path:Ljava/lang/String;
  :L2
    return-void
.end method

.method private inspectValidPath()V
  .registers 2
  .line 576
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->path:Ljava/lang/String;
    if-nez v0, :L0
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->path:Ljava/lang/String;
  :L0
    return-void
.end method

.method public declared-synchronized cancel()V
  .catchall { :L0 .. :L1 } :L38
  .catchall { :L2 .. :L3 } :L38
  .catchall { :L5 .. :L6 } :L38
  .catchall { :L7 .. :L8 } :L30
  .catchall { :L9 .. :L11 } :L38
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L13
  .catchall { :L11 .. :L12 } :L38
  .catchall { :L14 .. :L16 } :L38
  .catchall { :L17 .. :L18 } :L30
  .catchall { :L19 .. :L20 } :L21
  .catchall { :L20 .. :L22 } :L30
  .catchall { :L22 .. :L24 } :L38
  .catch Ljava/io/IOException; { :L24 .. :L25 } :L26
  .catchall { :L24 .. :L25 } :L38
  .catchall { :L27 .. :L29 } :L38
  .catchall { :L31 .. :L33 } :L38
  .catch Ljava/io/IOException; { :L33 .. :L34 } :L35
  .catchall { :L33 .. :L34 } :L38
  .catchall { :L36 .. :L39 } :L38
  .registers 9
    monitor-enter p0
  :L0
  .line 151
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->requireStreamBlocks:Ljava/util/List;
  :L1
    if-nez v0, :L2
    monitor-exit p0
    return-void
  :L2
  .line 152
    iget-boolean v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->canceled:Z
  :L3
    if-eqz v1, :L4
    monitor-exit p0
    return-void
  :L4
    const/4 v1, 1
  :L5
  .line 153
    iput-boolean v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->canceled:Z
  .line 157
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noMoreStreamList:Ljava/util/ArrayList;
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  :L6
    const/4 v0, 0
  :L7
  .line 159
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->allNoSyncLength:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v2 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v2
  :L8
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-gtz v2, :L17
  :L9
  .line 171
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->requireStreamBlocks:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L10
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L15
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Integer;
  :L11
  .line 173
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    invoke-virtual { p0, v3 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->close(I)V
  :L12
    goto :L10
  :L13
    move-exception v3
  :L14
  .line 176
    const-string v4, "MultiPointOutputStream"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "OutputStream close failed task["
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    iget-object v6, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v6 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v6
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "] block["
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v5, "]"
    invoke-virtual { v2, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v4, v2 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    goto :L10
  :L15
  .line 181
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v2
    sget-object v3, Lcom/liulishuo/okdownload/core/cause/EndCause;->CANCELED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    invoke-interface { v1, v2, v3, v0 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->onTaskEnd(ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  :L16
  .line 159
    monitor-exit p0
    return-void
  :L17
  .line 160
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
    if-eqz v2, :L22
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
    invoke-interface { v2 }, Ljava/util/concurrent/Future;->isDone()Z
    move-result v2
    if-nez v2, :L22
  .line 161
    invoke-direct { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->inspectValidPath()V
  .line 162
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/OkDownload;->processFileStrategy()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->getFileLock()Lcom/liulishuo/okdownload/core/file/FileLock;
    move-result-object v2
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->path:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Lcom/liulishuo/okdownload/core/file/FileLock;->increaseLock(Ljava/lang/String;)V
  :L18
    const/4 v2, -1
  :L19
  .line 164
    invoke-virtual { p0, v1, v2 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->ensureSync(ZI)V
  :L20
  .line 166
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/OkDownload;->processFileStrategy()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->getFileLock()Lcom/liulishuo/okdownload/core/file/FileLock;
    move-result-object v1
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->path:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Lcom/liulishuo/okdownload/core/file/FileLock;->decreaseLock(Ljava/lang/String;)V
    goto :L22
  :L21
    move-exception v1
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/OkDownload;->processFileStrategy()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;->getFileLock()Lcom/liulishuo/okdownload/core/file/FileLock;
    move-result-object v2
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->path:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Lcom/liulishuo/okdownload/core/file/FileLock;->decreaseLock(Ljava/lang/String;)V
  .line 167
    throw v1
  :L22
  .line 171
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->requireStreamBlocks:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L23
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L28
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Integer;
  :L24
  .line 173
    invoke-virtual { v2 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    invoke-virtual { p0, v3 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->close(I)V
  :L25
    goto :L23
  :L26
    move-exception v3
  :L27
  .line 176
    const-string v4, "MultiPointOutputStream"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "OutputStream close failed task["
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    iget-object v6, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v6 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v6
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "] block["
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v5, "]"
    invoke-virtual { v2, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v4, v2 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    goto :L23
  :L28
  .line 181
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v2
    sget-object v3, Lcom/liulishuo/okdownload/core/cause/EndCause;->CANCELED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    invoke-interface { v1, v2, v3, v0 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->onTaskEnd(ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  :L29
  .line 183
    monitor-exit p0
    return-void
  :L30
    move-exception v1
  :L31
  .line 171
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->requireStreamBlocks:Ljava/util/List;
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L32
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L37
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
  :L33
  .line 173
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v4
    invoke-virtual { p0, v4 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->close(I)V
  :L34
    goto :L32
  :L35
    move-exception v4
  :L36
  .line 176
    const-string v5, "MultiPointOutputStream"
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v7, "OutputStream close failed task["
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    iget-object v7, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v7 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v7
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, "] block["
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v6, "]"
    invoke-virtual { v3, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static { v5, v3 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    goto :L32
  :L37
  .line 181
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v3
    sget-object v4, Lcom/liulishuo/okdownload/core/cause/EndCause;->CANCELED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    invoke-interface { v2, v3, v4, v0 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->onTaskEnd(ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  .line 182
    throw v1
  :L38
    move-exception v0
    monitor-exit p0
  :L39
    throw v0
.end method

.method public cancelAsync()V
  .registers 3
  .line 143
    sget-object v0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->FILE_IO_EXECUTOR:Ljava/util/concurrent/ExecutorService;
    new-instance v1, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$2;
    invoke-direct { v1, p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$2;-><init>(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;)V
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method public catchBlockConnectException(I)V
  .registers 3
  .line 345
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noMoreStreamList:Ljava/util/ArrayList;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method declared-synchronized close(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    const-string v0, "OutputStream close task["
    monitor-enter p0
  :L0
  .line 280
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->outputStreamMap:Landroid/util/SparseArray;
    invoke-virtual { v1, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
    if-eqz v1, :L1
  .line 282
    invoke-interface { v1 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;->close()V
  .line 283
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->outputStreamMap:Landroid/util/SparseArray;
    invoke-virtual { v1, p1 }, Landroid/util/SparseArray;->remove(I)V
  .line 284
    const-string v1, "MultiPointOutputStream"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "] block["
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "]"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v1, p1 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 286
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public done(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L7
  .catchall { :L3 .. :L5 } :L7
  .catchall { :L6 .. :L7 } :L7
  .registers 8
    const-string v0, "OutputStream done but no need to ensure sync, because the sync job not run yet. task["
    const-string v1, "OutputStream done but no need to ensure sync, because the syncFuture.isDone["
  .line 188
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noMoreStreamList:Ljava/util/ArrayList;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
  .line 191
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncException:Ljava/io/IOException;
    if-nez v2, :L6
  .line 193
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
    if-eqz v2, :L1
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
    invoke-interface { v2 }, Ljava/util/concurrent/Future;->isDone()Z
    move-result v2
    if-nez v2, :L1
  .line 194
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noSyncLengthMap:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/concurrent/atomic/AtomicLong;
    if-eqz v0, :L5
  .line 195
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-lez v0, :L5
  .line 196
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->doneState:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    invoke-virtual { p0, v0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->inspectStreamState(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;)V
  .line 197
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->doneState:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    iget-boolean v0, v0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->isNoMoreStream:Z
  .line 200
    invoke-virtual { p0, v0, p1 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->ensureSync(ZI)V
    goto :L5
  :L1
  .line 203
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
  :L2
    const-string v3, "]"
    const-string v4, "] block["
    const-string v5, "MultiPointOutputStream"
    if-nez v2, :L4
  :L3
  .line 204
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
  .line 205
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 204
    invoke-static { v5, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    goto :L5
  :L4
  .line 208
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
  .line 209
    invoke-interface { v1 }, Ljava/util/concurrent/Future;->isDone()Z
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] task["
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 208
    invoke-static { v5, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  :L5
  .line 216
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->close(I)V
    return-void
  :L6
  .line 191
    throw v2
  :L7
    move-exception v0
  .line 216
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->close(I)V
  .line 217
    throw v0
.end method

.method ensureSync(ZI)V
  .catch Ljava/lang/InterruptedException; { :L4 .. :L5 } :L7
  .catch Ljava/util/concurrent/ExecutionException; { :L4 .. :L5 } :L7
  .registers 5
  .line 222
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
    if-eqz v0, :L9
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
    invoke-interface { v0 }, Ljava/util/concurrent/Future;->isDone()Z
    move-result v0
    if-eqz v0, :L0
    goto :L9
  :L0
    if-nez p1, :L1
  .line 225
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->parkedRunBlockThreadMap:Landroid/util/SparseArray;
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual { v0, p2, v1 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  :L1
  .line 228
    iget-object p2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->runSyncThread:Ljava/lang/Thread;
    if-eqz p2, :L2
  .line 229
    iget-object p2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->runSyncThread:Ljava/lang/Thread;
    invoke-virtual { p0, p2 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->unparkThread(Ljava/lang/Thread;)V
    goto :L3
  :L2
  .line 233
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->isRunSyncThreadValid()Z
    move-result p2
    if-eqz p2, :L8
  .line 234
    iget-object p2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->runSyncThread:Ljava/lang/Thread;
    invoke-virtual { p0, p2 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->unparkThread(Ljava/lang/Thread;)V
  :L3
    if-eqz p1, :L6
  .line 243
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->runSyncThread:Ljava/lang/Thread;
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->unparkThread(Ljava/lang/Thread;)V
  :L4
  .line 245
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
    invoke-interface { p1 }, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
  :L5
    goto :L7
  :L6
  .line 250
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->parkThread()V
  :L7
    return-void
  :L8
    const-wide/16 v0, 25
  .line 237
    invoke-virtual { p0, v0, v1 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->parkThread(J)V
    goto :L2
  :L9
    return-void
.end method

.method executeSyncRunnableAsync()Ljava/util/concurrent/Future;
  .registers 3
  .line 304
    sget-object v0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->FILE_IO_EXECUTOR:Ljava/util/concurrent/ExecutorService;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncRunnable:Ljava/lang/Runnable;
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;
    move-result-object v0
    return-object v0
.end method

.method flushProcess()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L10
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L5
  .catchall { :L11 .. :L12 } :L10
  .registers 12
  .line 451
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noSyncLengthMap:Landroid/util/SparseArray;
    monitor-enter v0
  :L0
  .line 453
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noSyncLengthMap:Landroid/util/SparseArray;
    invoke-virtual { v1 }, Landroid/util/SparseArray;->size()I
    move-result v1
  .line 454
    monitor-exit v0
  :L1
  .line 456
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0, v1 }, Landroid/util/SparseArray;-><init>(I)V
    const/4 v2, 0
    move v3, v2
  :L2
    const-wide/16 v4, 0
    if-ge v3, v1, :L6
  :L3
  .line 460
    iget-object v6, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->outputStreamMap:Landroid/util/SparseArray;
    invoke-virtual { v6, v3 }, Landroid/util/SparseArray;->keyAt(I)I
    move-result v6
  .line 464
    iget-object v7, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noSyncLengthMap:Landroid/util/SparseArray;
    invoke-virtual { v7, v6 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v7 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v7
    cmp-long v4, v7, v4
    if-lez v4, :L4
  .line 466
    invoke-static { v7, v8 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v4
    invoke-virtual { v0, v6, v4 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  .line 467
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->outputStreamMap:Landroid/util/SparseArray;
  .line 468
    invoke-virtual { v4, v6 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
  .line 469
    invoke-interface { v4 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;->flushAndSync()V
  :L4
    add-int/lit8 v3, v3, 1
    goto :L2
  :L5
    move-exception v0
  .line 474
    const-string v1, "MultiPointOutputStream"
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "OutputStream flush and sync data to filesystem failed "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
    goto/16 :L9
  :L6
  .line 479
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v1
  :L7
    if-ge v2, v1, :L8
  .line 482
    invoke-virtual { v0, v2 }, Landroid/util/SparseArray;->keyAt(I)I
    move-result v3
  .line 483
    invoke-virtual { v0, v2 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/Long;
    invoke-virtual { v6 }, Ljava/lang/Long;->longValue()J
    move-result-wide v6
  .line 484
    iget-object v8, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v9, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-interface { v8, v9, v3, v6, v7 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->onSyncToFilesystemSuccess(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;IJ)V
    add-long/2addr v4, v6
  .line 486
    iget-object v8, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noSyncLengthMap:Landroid/util/SparseArray;
    invoke-virtual { v8, v3 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/util/concurrent/atomic/AtomicLong;
    neg-long v9, v6
    invoke-virtual { v8, v9, v10 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
  .line 487
    const-string v8, "MultiPointOutputStream"
    new-instance v9, Ljava/lang/StringBuilder;
    const-string v10, "OutputStream sync success ("
    invoke-direct { v9, v10 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v10, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v10 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v10
    invoke-virtual { v9, v10 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v10, ") block("
    invoke-virtual { v9, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v10, ")  syncLength("
    invoke-virtual { v9, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9, v6, v7 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v6
    const-string v7, ") currentOffset("
    invoke-virtual { v6, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    iget-object v7, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .line 489
    invoke-virtual { v7, v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlock(I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getCurrentOffset()J
    move-result-wide v9
    invoke-virtual { v6, v9, v10 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v6, ")"
    invoke-virtual { v3, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  .line 487
    invoke-static { v8, v3 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    add-int/lit8 v2, v2, 1
    goto :L7
  :L8
  .line 492
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->allNoSyncLength:Ljava/util/concurrent/atomic/AtomicLong;
    neg-long v1, v4
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
  .line 493
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->lastSyncTimestamp:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v1
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V
  :L9
    return-void
  :L10
    move-exception v1
  :L11
  .line 454
    monitor-exit v0
  :L12
    throw v1
.end method

.method getNextParkMillisecond()J
  .registers 5
  .line 439
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->now()J
    move-result-wide v0
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->lastSyncTimestamp:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v2 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v2
    sub-long/2addr v0, v2
  .line 440
    iget v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncBufferIntervalMills:I
    int-to-long v2, v2
    sub-long/2addr v2, v0
    return-wide v2
.end method

.method inspectAndPersist()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L2
  .registers 3
  .line 269
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncException:Ljava/io/IOException;
    if-nez v0, :L5
  .line 270
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
    if-nez v0, :L4
  .line 271
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncRunnable:Ljava/lang/Runnable;
    monitor-enter v0
  :L0
  .line 272
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
    if-nez v1, :L1
  .line 273
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->executeSyncRunnableAsync()Ljava/util/concurrent/Future;
    move-result-object v1
    iput-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncFuture:Ljava/util/concurrent/Future;
  :L1
  .line 275
    monitor-exit v0
    goto :L4
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
  :L4
    return-void
  :L5
  .line 269
    throw v0
.end method

.method public inspectComplete(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 260
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlock(I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    move-result-object v0
  .line 261
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getCurrentOffset()J
    move-result-wide v1
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getContentLength()J
    move-result-wide v3
    invoke-static { v1, v2, v3, v4 }, Lcom/liulishuo/okdownload/core/Util;->isCorrectFull(JJ)Z
    move-result v1
    if-eqz v1, :L0
    return-void
  :L0
  .line 262
    new-instance v1, Ljava/io/IOException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "The current offset on block-info isn't update correct, "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 263
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getCurrentOffset()J
    move-result-wide v3
    invoke-virtual { v2, v3, v4 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " != "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getContentLength()J
    move-result-wide v3
    invoke-virtual { v2, v3, v4 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " on "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, p1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method inspectFreeSpace(Landroid/os/StatFs;J)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/liulishuo/okdownload/core/exception/PreAllocateException;
    }
  .end annotation
  .registers 6
  .line 569
    invoke-static { p1 }, Lcom/liulishuo/okdownload/core/Util;->getFreeSpaceBytes(Landroid/os/StatFs;)J
    move-result-wide v0
    cmp-long p1, v0, p2
    if-ltz p1, :L0
    return-void
  :L0
  .line 571
    new-instance p1, Lcom/liulishuo/okdownload/core/exception/PreAllocateException;
    invoke-direct { p1, p2, p3, v0, v1 }, Lcom/liulishuo/okdownload/core/exception/PreAllocateException;-><init>(JJ)V
    throw p1
.end method

.method inspectStreamState(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;)V
  .registers 8
  .line 308
    iget-object v0, p1, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->newNoMoreStreamBlockList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 311
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noMoreStreamList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
  .line 312
    new-instance v1, Ljava/util/HashSet;
    invoke-direct { v1, v0 }, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V
  .line 313
    invoke-interface { v1 }, Ljava/util/Set;->size()I
    move-result v0
  .line 314
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->requireStreamBlocks:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 0
    const-string v3, "] current need fetching block count "
    const-string v4, "task["
    const-string v5, "MultiPointOutputStream"
    if-eq v0, v1, :L0
  .line 315
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->requireStreamBlocks:Ljava/util/List;
  .line 316
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, " is not equal to no more stream block count "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 315
    invoke-static { v5, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 318
    iput-boolean v2, p1, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->isNoMoreStream:Z
    goto :L1
  :L0
  .line 320
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->requireStreamBlocks:Ljava/util/List;
  .line 321
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, " is equal to no more stream block count "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 320
    invoke-static { v5, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    const/4 v0, 1
  .line 323
    iput-boolean v0, p1, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->isNoMoreStream:Z
  :L1
  .line 326
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->outputStreamMap:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;
    move-result-object v0
  .line 327
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v1
  :L2
    if-ge v2, v1, :L4
  .line 329
    invoke-virtual { v0, v2 }, Landroid/util/SparseArray;->keyAt(I)I
    move-result v3
  .line 330
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noMoreStreamList:Ljava/util/ArrayList;
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L3
    iget-object v4, p1, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->noMoreStreamBlockList:Ljava/util/List;
  .line 331
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-interface { v4, v5 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :L3
  .line 334
    iget-object v4, p1, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->noMoreStreamBlockList:Ljava/util/List;
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-interface { v4, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 335
    iget-object v4, p1, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->newNoMoreStreamBlockList:Ljava/util/List;
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { v4, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    add-int/lit8 v2, v2, 1
    goto :L2
  :L4
    return-void
.end method

.method isNoNeedFlushForLength()Z
  .registers 5
  .line 434
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->allNoSyncLength:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v0
    iget v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncBufferSize:I
    int-to-long v2, v2
    cmp-long v0, v0, v2
    if-gez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method isRunSyncThreadValid()Z
  .registers 2
  .line 256
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->runSyncThread:Ljava/lang/Thread;
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method now()J
  .registers 3
  .line 445
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    return-wide v0
.end method

.method declared-synchronized outputStream(I)Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L11 } :L19
  .catchall { :L11 .. :L12 } :L15
  .catchall { :L13 .. :L14 } :L19
  .catchall { :L16 .. :L17 } :L15
  .catchall { :L17 .. :L18 } :L19
  .catchall { :L20 .. :L21 } :L19
  .registers 11
    const-string v0, "Create output stream write from ("
    const-string v1, "Create new file: "
    monitor-enter p0
  :L0
  .line 500
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->outputStreamMap:Landroid/util/SparseArray;
    invoke-virtual { v2, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
    if-nez v2, :L18
  .line 504
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/DownloadTask;->getUri()Landroid/net/Uri;
    move-result-object v2
    invoke-static { v2 }, Lcom/liulishuo/okdownload/core/Util;->isUriFileScheme(Landroid/net/Uri;)Z
    move-result v2
    if-eqz v2, :L5
  .line 506
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object v3
    if-eqz v3, :L4
  .line 509
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/DownloadTask;->getParentFile()Ljava/io/File;
    move-result-object v4
  .line 510
    invoke-virtual { v4 }, Ljava/io/File;->exists()Z
    move-result v5
    if-nez v5, :L2
    invoke-virtual { v4 }, Ljava/io/File;->mkdirs()Z
    move-result v4
    if-eqz v4, :L1
    goto :L2
  :L1
  .line 511
    new-instance p1, Ljava/io/IOException;
    const-string v0, "Create parent folder failed!"
    invoke-direct { p1, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 514
    invoke-virtual { v3 }, Ljava/io/File;->createNewFile()Z
    move-result v4
    if-eqz v4, :L3
  .line 515
    const-string v4, "MultiPointOutputStream"
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v4, v1 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  :L3
  .line 518
    invoke-static { v3 }, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object v1
    goto :L6
  :L4
  .line 507
    new-instance p1, Ljava/io/FileNotFoundException;
    const-string v0, "Filename is not ready!"
    invoke-direct { p1, v0 }, Ljava/io/FileNotFoundException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
  .line 520
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/DownloadTask;->getUri()Landroid/net/Uri;
    move-result-object v1
  :L6
  .line 523
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/OkDownload;->outputStreamFactory()Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
    move-result-object v3
  .line 524
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/liulishuo/okdownload/OkDownload;->context()Landroid/content/Context;
    move-result-object v4
    iget v5, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->flushBufferSize:I
  .line 523
    invoke-interface { v3, v4, v1, v5 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;->create(Landroid/content/Context;Landroid/net/Uri;I)Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
    move-result-object v1
  .line 527
    iget-boolean v3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->supportSeek:Z
    const-wide/16 v4, 0
    if-eqz v3, :L7
  .line 528
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v3, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlock(I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    move-result-object v3
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->getRangeLeft()J
    move-result-wide v6
    cmp-long v3, v6, v4
    if-lez v3, :L7
  .line 531
    invoke-interface { v1, v6, v7 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;->seek(J)V
  .line 532
    const-string v3, "MultiPointOutputStream"
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v0
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, ") block("
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, ") "
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6, v7 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v3, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  :L7
  .line 537
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->firstOutputStream:Z
    if-eqz v0, :L8
  .line 538
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->store:Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v3
    invoke-interface { v0, v3 }, Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;->markFileDirty(I)Z
  :L8
  .line 541
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->isChunked()Z
    move-result v0
    if-nez v0, :L10
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->firstOutputStream:Z
    if-eqz v0, :L10
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->isPreAllocateLength:Z
    if-eqz v0, :L10
  .line 543
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->info:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getTotalLength()J
    move-result-wide v6
    if-eqz v2, :L9
  .line 545
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getFile()Ljava/io/File;
    move-result-object v0
  .line 546
    invoke-virtual { v0 }, Ljava/io/File;->length()J
    move-result-wide v2
    sub-long v2, v6, v2
    cmp-long v4, v2, v4
    if-lez v4, :L10
  .line 548
    new-instance v4, Landroid/os/StatFs;
    invoke-virtual { v0 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v4, v0 }, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v4, v2, v3 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->inspectFreeSpace(Landroid/os/StatFs;J)V
  .line 549
    invoke-interface { v1, v6, v7 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;->setLength(J)V
    goto :L10
  :L9
  .line 552
    invoke-interface { v1, v6, v7 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;->setLength(J)V
  :L10
  .line 556
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noSyncLengthMap:Landroid/util/SparseArray;
    monitor-enter v0
  :L11
  .line 558
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->outputStreamMap:Landroid/util/SparseArray;
    invoke-virtual { v2, p1, v1 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  .line 559
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noSyncLengthMap:Landroid/util/SparseArray;
    new-instance v3, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-direct { v3 }, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V
    invoke-virtual { v2, p1, v3 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  .line 560
    monitor-exit v0
  :L12
    const/4 p1, 0
  :L13
  .line 562
    iput-boolean p1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->firstOutputStream:Z
  :L14
    move-object v2, v1
    goto :L18
  :L15
    move-exception p1
  :L16
  .line 560
    monitor-exit v0
  :L17
    throw p1
  :L18
  .line 565
    monitor-exit p0
    return-object v2
  :L19
    move-exception p1
  :L20
    monitor-exit p0
  :L21
    throw p1
.end method

.method parkThread()V
  .registers 1
  .line 294
    invoke-static { }, Ljava/util/concurrent/locks/LockSupport;->park()V
    return-void
.end method

.method parkThread(J)V
  .registers 4
  .line 290
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { v0, p1, p2 }, Ljava/util/concurrent/TimeUnit;->toNanos(J)J
    move-result-wide p1
    invoke-static { p1, p2 }, Ljava/util/concurrent/locks/LockSupport;->parkNanos(J)V
    return-void
.end method

.method runSync()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 10
  .line 374
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "OutputStream start flush looper task["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] with syncBufferIntervalMills["
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncBufferIntervalMills:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "] syncBufferSize["
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncBufferSize:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v2, "MultiPointOutputStream"
    invoke-static { v2, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 377
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->runSyncThread:Ljava/lang/Thread;
  .line 379
    iget v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncBufferIntervalMills:I
    int-to-long v3, v0
  .line 381
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->flushProcess()V
  :L0
  .line 384
    invoke-virtual { p0, v3, v4 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->parkThread(J)V
  .line 386
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->state:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    invoke-virtual { p0, v0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->inspectStreamState(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;)V
  .line 389
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->state:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->isStreamsEndOrChanged()Z
    move-result v0
    const-wide/16 v5, 0
    if-eqz v0, :L7
  .line 390
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v7, "runSync state change isNoMoreStream["
    invoke-direct { v0, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v7, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->state:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    iget-boolean v7, v7, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->isNoMoreStream:Z
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "] newNoMoreStreamBlockList["
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v7, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->state:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    iget-object v7, v7, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->newNoMoreStreamBlockList:Ljava/util/List;
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 392
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->allNoSyncLength:Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { v0 }, Ljava/util/concurrent/atomic/AtomicLong;->get()J
    move-result-wide v7
    cmp-long v0, v7, v5
    if-lez v0, :L1
  .line 393
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->flushProcess()V
  :L1
  .line 396
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->state:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    iget-object v0, v0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->newNoMoreStreamBlockList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Integer;
  .line 397
    iget-object v6, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->parkedRunBlockThreadMap:Landroid/util/SparseArray;
    invoke-virtual { v5 }, Ljava/lang/Integer;->intValue()I
    move-result v7
    invoke-virtual { v6, v7 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/Thread;
  .line 398
    iget-object v7, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->parkedRunBlockThreadMap:Landroid/util/SparseArray;
    invoke-virtual { v5 }, Ljava/lang/Integer;->intValue()I
    move-result v5
    invoke-virtual { v7, v5 }, Landroid/util/SparseArray;->remove(I)V
    if-eqz v6, :L2
  .line 399
    invoke-virtual { p0, v6 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->unparkThread(Ljava/lang/Thread;)V
    goto :L2
  :L3
  .line 402
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->state:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;
    iget-boolean v0, v0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$StreamsState;->isNoMoreStream:Z
    if-eqz v0, :L0
  .line 403
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->parkedRunBlockThreadMap:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v0
    const/4 v3, 0
  :L4
    if-ge v3, v0, :L6
  .line 405
    iget-object v4, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->parkedRunBlockThreadMap:Landroid/util/SparseArray;
    invoke-virtual { v4, v3 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Thread;
    if-eqz v4, :L5
  .line 406
    invoke-virtual { p0, v4 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->unparkThread(Ljava/lang/Thread;)V
  :L5
    add-int/lit8 v3, v3, 1
    goto :L4
  :L6
  .line 408
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->parkedRunBlockThreadMap:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->clear()V
  .line 429
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v3, "OutputStream stop flush looper task["
    invoke-direct { v0, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v3 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L7
  .line 415
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->isNoNeedFlushForLength()Z
    move-result v0
    if-eqz v0, :L9
  .line 416
    iget v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncBufferIntervalMills:I
  :L8
    int-to-long v3, v0
    goto/16 :L0
  :L9
  .line 420
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->getNextParkMillisecond()J
    move-result-wide v3
    cmp-long v0, v3, v5
    if-lez v0, :L10
    goto/16 :L0
  :L10
  .line 425
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->flushProcess()V
  .line 426
    iget v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncBufferIntervalMills:I
    goto :L8
.end method

.method runSyncDelayException()V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 365
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->runSync()V
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 367
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->syncException:Ljava/io/IOException;
  .line 368
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Sync to breakpoint-store for task["
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->task:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "] failed with cause: "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "MultiPointOutputStream"
    invoke-static { v1, v0 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
  :L3
    return-void
.end method

.method public setRequireStreamBlocks(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 341
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->requireStreamBlocks:Ljava/util/List;
    return-void
.end method

.method unparkThread(Ljava/lang/Thread;)V
  .registers 2
  .line 299
    invoke-static { p1 }, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V
    return-void
.end method

.method public declared-synchronized write(I[BI)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 6
    monitor-enter p0
  :L0
  .line 130
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->canceled:Z
  :L1
    if-eqz v0, :L2
    monitor-exit p0
    return-void
  :L2
  .line 132
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->outputStream(I)Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;
    move-result-object v0
    const/4 v1, 0
    invoke-interface { v0, p2, v1, p3 }, Lcom/liulishuo/okdownload/core/file/DownloadOutputStream;->write([BII)V
  .line 136
    iget-object p2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->allNoSyncLength:Ljava/util/concurrent/atomic/AtomicLong;
    int-to-long v0, p3
    invoke-virtual { p2, v0, v1 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
  .line 137
    iget-object p2, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->noSyncLengthMap:Landroid/util/SparseArray;
    invoke-virtual { p2, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/util/concurrent/atomic/AtomicLong;
    invoke-virtual { p1, v0, v1 }, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
  .line 139
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->inspectAndPersist()V
  :L3
  .line 140
    monitor-exit p0
    return-void
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method
