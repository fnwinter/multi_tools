.class public Lcom/liulishuo/okdownload/DownloadContext;
.super Ljava/lang/Object;
.source "DownloadContext.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/liulishuo/okdownload/DownloadContext$AlterContext;,
    Lcom/liulishuo/okdownload/DownloadContext$QueueAttachListener;,
    Lcom/liulishuo/okdownload/DownloadContext$QueueSet;,
    Lcom/liulishuo/okdownload/DownloadContext$Builder;
  }
.end annotation

.field private final static SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;

.field private final static TAG:Ljava/lang/String; = "DownloadContext"

.field final contextListener:Lcom/liulishuo/okdownload/DownloadContextListener;

.field private final set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;

.field volatile started:Z

.field private final tasks:[Lcom/liulishuo/okdownload/DownloadTask;

.field private uiHandler:Landroid/os/Handler;

.method static constructor <clinit>()V
  .registers 9
  .line 48
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v6, Ljava/util/concurrent/SynchronousQueue;
    invoke-direct { v6 }, Ljava/util/concurrent/SynchronousQueue;-><init>()V
    const-string v0, "OkDownload Serial"
    const/4 v1, 0
  .line 50
    invoke-static { v0, v1 }, Lcom/liulishuo/okdownload/core/Util;->threadFactory(Ljava/lang/String;Z)Ljava/util/concurrent/ThreadFactory;
    move-result-object v7
    const v2, 2147483647
    const-wide/16 v3, 30
    move-object v0, v8
    invoke-direct/range { v0 .. v7 }, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V
    sput-object v8, Lcom/liulishuo/okdownload/DownloadContext;->SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;
    return-void
.end method

.method constructor <init>([Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadContextListener;Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)V
  .registers 5
  .line 68
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 53
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadContext;->started:Z
  .line 69
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext;->tasks:[Lcom/liulishuo/okdownload/DownloadTask;
  .line 70
    iput-object p2, p0, Lcom/liulishuo/okdownload/DownloadContext;->contextListener:Lcom/liulishuo/okdownload/DownloadContextListener;
  .line 71
    iput-object p3, p0, Lcom/liulishuo/okdownload/DownloadContext;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    return-void
.end method

.method constructor <init>([Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadContextListener;Lcom/liulishuo/okdownload/DownloadContext$QueueSet;Landroid/os/Handler;)V
  .registers 5
  .line 62
    invoke-direct { p0, p1, p2, p3 }, Lcom/liulishuo/okdownload/DownloadContext;-><init>([Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadContextListener;Lcom/liulishuo/okdownload/DownloadContext$QueueSet;)V
  .line 63
    iput-object p4, p0, Lcom/liulishuo/okdownload/DownloadContext;->uiHandler:Landroid/os/Handler;
    return-void
.end method

.method static synthetic access$000(Lcom/liulishuo/okdownload/DownloadContext;Z)V
  .registers 2
  .line 45
    invoke-direct { p0, p1 }, Lcom/liulishuo/okdownload/DownloadContext;->callbackQueueEndOnSerialLoop(Z)V
    return-void
.end method

.method static synthetic access$1200(Lcom/liulishuo/okdownload/DownloadContext;)[Lcom/liulishuo/okdownload/DownloadTask;
  .registers 1
  .line 45
    iget-object p0, p0, Lcom/liulishuo/okdownload/DownloadContext;->tasks:[Lcom/liulishuo/okdownload/DownloadTask;
    return-object p0
.end method

.method private callbackQueueEndOnSerialLoop(Z)V
  .registers 3
  .line 145
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext;->contextListener:Lcom/liulishuo/okdownload/DownloadContextListener;
    if-nez v0, :L0
    return-void
  :L0
    if-eqz p1, :L2
  .line 148
    iget-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext;->uiHandler:Landroid/os/Handler;
    if-nez p1, :L1
    new-instance p1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { p1, v0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext;->uiHandler:Landroid/os/Handler;
  :L1
  .line 149
    iget-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext;->uiHandler:Landroid/os/Handler;
    new-instance v0, Lcom/liulishuo/okdownload/DownloadContext$2;
    invoke-direct { v0, p0 }, Lcom/liulishuo/okdownload/DownloadContext$2;-><init>(Lcom/liulishuo/okdownload/DownloadContext;)V
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    goto :L3
  :L2
  .line 155
    invoke-interface { v0, p0 }, Lcom/liulishuo/okdownload/DownloadContextListener;->queueEnd(Lcom/liulishuo/okdownload/DownloadContext;)V
  :L3
    return-void
.end method

.method public alter()Lcom/liulishuo/okdownload/DownloadContext$AlterContext;
  .registers 2
  .line 136
    new-instance v0, Lcom/liulishuo/okdownload/DownloadContext$AlterContext;
    invoke-direct { v0, p0 }, Lcom/liulishuo/okdownload/DownloadContext$AlterContext;-><init>(Lcom/liulishuo/okdownload/DownloadContext;)V
    return-object v0
.end method

.method executeOnSerialExecutor(Ljava/lang/Runnable;)V
  .registers 3
  .line 160
    sget-object v0, Lcom/liulishuo/okdownload/DownloadContext;->SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;
    invoke-interface { v0, p1 }, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method public getTasks()[Lcom/liulishuo/okdownload/DownloadTask;
  .registers 2
  .line 81
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext;->tasks:[Lcom/liulishuo/okdownload/DownloadTask;
    return-object v0
.end method

.method public isStarted()Z
  .registers 2
  .line 75
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadContext;->started:Z
    return v0
.end method

.method public start(Lcom/liulishuo/okdownload/DownloadListener;Z)V
  .registers 9
  .line 100
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
  .line 101
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "start "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p2 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "DownloadContext"
    invoke-static { v3, v2 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    const/4 v2, 1
  .line 102
    iput-boolean v2, p0, Lcom/liulishuo/okdownload/DownloadContext;->started:Z
  .line 104
    iget-object v2, p0, Lcom/liulishuo/okdownload/DownloadContext;->contextListener:Lcom/liulishuo/okdownload/DownloadContextListener;
    if-eqz v2, :L0
  .line 105
    new-instance v2, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
    invoke-direct { v2 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;-><init>()V
  .line 106
    invoke-virtual { v2, p1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->append(Lcom/liulishuo/okdownload/DownloadListener;)Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
    move-result-object p1
    new-instance v2, Lcom/liulishuo/okdownload/DownloadContext$QueueAttachListener;
    iget-object v4, p0, Lcom/liulishuo/okdownload/DownloadContext;->contextListener:Lcom/liulishuo/okdownload/DownloadContextListener;
    iget-object v5, p0, Lcom/liulishuo/okdownload/DownloadContext;->tasks:[Lcom/liulishuo/okdownload/DownloadTask;
    array-length v5, v5
    invoke-direct { v2, p0, v4, v5 }, Lcom/liulishuo/okdownload/DownloadContext$QueueAttachListener;-><init>(Lcom/liulishuo/okdownload/DownloadContext;Lcom/liulishuo/okdownload/DownloadContextListener;I)V
  .line 107
    invoke-virtual { p1, v2 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->append(Lcom/liulishuo/okdownload/DownloadListener;)Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
    move-result-object p1
  .line 108
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->build()Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;
    move-result-object p1
  :L0
    if-eqz p2, :L1
  .line 114
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 115
    iget-object v4, p0, Lcom/liulishuo/okdownload/DownloadContext;->tasks:[Lcom/liulishuo/okdownload/DownloadTask;
    invoke-static { v2, v4 }, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z
  .line 116
    invoke-static { v2 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
  .line 117
    new-instance v4, Lcom/liulishuo/okdownload/DownloadContext$1;
    invoke-direct { v4, p0, v2, p1 }, Lcom/liulishuo/okdownload/DownloadContext$1;-><init>(Lcom/liulishuo/okdownload/DownloadContext;Ljava/util/List;Lcom/liulishuo/okdownload/DownloadListener;)V
    invoke-virtual { p0, v4 }, Lcom/liulishuo/okdownload/DownloadContext;->executeOnSerialExecutor(Ljava/lang/Runnable;)V
    goto :L2
  :L1
  .line 129
    iget-object v2, p0, Lcom/liulishuo/okdownload/DownloadContext;->tasks:[Lcom/liulishuo/okdownload/DownloadTask;
    invoke-static { v2, p1 }, Lcom/liulishuo/okdownload/DownloadTask;->enqueue([Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
  :L2
  .line 131
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v2, "start finish "
    invoke-direct { p1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, " "
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 132
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v4
    sub-long/2addr v4, v0
    invoke-virtual { p1, v4, v5 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, "ms"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 131
    invoke-static { v3, p1 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public startOnParallel(Lcom/liulishuo/okdownload/DownloadListener;)V
  .registers 3
    const/4 v0, 0
  .line 89
    invoke-virtual { p0, p1, v0 }, Lcom/liulishuo/okdownload/DownloadContext;->start(Lcom/liulishuo/okdownload/DownloadListener;Z)V
    return-void
.end method

.method public startOnSerial(Lcom/liulishuo/okdownload/DownloadListener;)V
  .registers 3
    const/4 v0, 1
  .line 85
    invoke-virtual { p0, p1, v0 }, Lcom/liulishuo/okdownload/DownloadContext;->start(Lcom/liulishuo/okdownload/DownloadListener;Z)V
    return-void
.end method

.method public stop()V
  .registers 3
  .line 140
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadContext;->started:Z
    if-eqz v0, :L0
    invoke-static { }, Lcom/liulishuo/okdownload/OkDownload;->with()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/OkDownload;->downloadDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;
    move-result-object v0
    iget-object v1, p0, Lcom/liulishuo/okdownload/DownloadContext;->tasks:[Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;->cancel([Lcom/liulishuo/okdownload/core/IdentifiedTask;)V
  :L0
    const/4 v0, 0
  .line 141
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadContext;->started:Z
    return-void
.end method

.method public toBuilder()Lcom/liulishuo/okdownload/DownloadContext$Builder;
  .registers 5
  .line 164
    new-instance v0, Lcom/liulishuo/okdownload/DownloadContext$Builder;
    iget-object v1, p0, Lcom/liulishuo/okdownload/DownloadContext;->set:Lcom/liulishuo/okdownload/DownloadContext$QueueSet;
    new-instance v2, Ljava/util/ArrayList;
    iget-object v3, p0, Lcom/liulishuo/okdownload/DownloadContext;->tasks:[Lcom/liulishuo/okdownload/DownloadTask;
    invoke-static { v3 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v3
    invoke-direct { v2, v3 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-direct { v0, v1, v2 }, Lcom/liulishuo/okdownload/DownloadContext$Builder;-><init>(Lcom/liulishuo/okdownload/DownloadContext$QueueSet;Ljava/util/ArrayList;)V
    iget-object v1, p0, Lcom/liulishuo/okdownload/DownloadContext;->contextListener:Lcom/liulishuo/okdownload/DownloadContextListener;
  .line 165
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/DownloadContext$Builder;->setListener(Lcom/liulishuo/okdownload/DownloadContextListener;)Lcom/liulishuo/okdownload/DownloadContext$Builder;
    move-result-object v0
    return-object v0
.end method
