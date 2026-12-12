.class public Lcom/liulishuo/okdownload/DownloadSerialQueue;
.super Lcom/liulishuo/okdownload/core/listener/DownloadListener2;
.implements Ljava/lang/Runnable;
.source "DownloadSerialQueue.java"

.field final static ID_INVALID:I = 0

.field private final static SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;

.field private final static TAG:Ljava/lang/String; = "DownloadSerialQueue"

.field listenerBunch:Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;

.field volatile looping:Z

.field volatile paused:Z

.field volatile runningTask:Lcom/liulishuo/okdownload/DownloadTask;

.field volatile shutedDown:Z

.field private final taskList:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 9
  .line 40
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;
    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    new-instance v6, Ljava/util/concurrent/SynchronousQueue;
    invoke-direct { v6 }, Ljava/util/concurrent/SynchronousQueue;-><init>()V
    const-string v0, "OkDownload DynamicSerial"
    const/4 v1, 0
  .line 42
    invoke-static { v0, v1 }, Lcom/liulishuo/okdownload/core/Util;->threadFactory(Ljava/lang/String;Z)Ljava/util/concurrent/ThreadFactory;
    move-result-object v7
    const v2, 2147483647
    const-wide/16 v3, 30
    move-object v0, v8
    invoke-direct/range { v0 .. v7 }, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V
    sput-object v8, Lcom/liulishuo/okdownload/DownloadSerialQueue;->SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 57
    invoke-direct { p0, v0 }, Lcom/liulishuo/okdownload/DownloadSerialQueue;-><init>(Lcom/liulishuo/okdownload/DownloadListener;)V
    return-void
.end method

.method public constructor <init>(Lcom/liulishuo/okdownload/DownloadListener;)V
  .registers 3
  .line 69
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-direct { p0, p1, v0 }, Lcom/liulishuo/okdownload/DownloadSerialQueue;-><init>(Lcom/liulishuo/okdownload/DownloadListener;Ljava/util/ArrayList;)V
    return-void
.end method

.method constructor <init>(Lcom/liulishuo/okdownload/DownloadListener;Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadListener;",
      "Ljava/util/ArrayList<",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 60
    invoke-direct { p0 }, Lcom/liulishuo/okdownload/core/listener/DownloadListener2;-><init>()V
    const/4 v0, 0
  .line 44
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->shutedDown:Z
  .line 45
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->looping:Z
  .line 46
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->paused:Z
  .line 61
    new-instance v0, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;-><init>()V
  .line 62
    invoke-virtual { v0, p0 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->append(Lcom/liulishuo/okdownload/DownloadListener;)Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
    move-result-object v0
  .line 63
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->append(Lcom/liulishuo/okdownload/DownloadListener;)Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->build()Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->listenerBunch:Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;
  .line 65
    iput-object p2, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    return-void
.end method

.method public declared-synchronized enqueue(Lcom/liulishuo/okdownload/DownloadTask;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 83
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 84
    iget-object p1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-static { p1 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
  .line 86
    iget-boolean p1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->paused:Z
    if-nez p1, :L1
    iget-boolean p1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->looping:Z
    if-nez p1, :L1
    const/4 p1, 1
  .line 87
    iput-boolean p1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->looping:Z
  .line 88
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/DownloadSerialQueue;->startNewLooper()V
  :L1
  .line 90
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public getWaitingTaskCount()I
  .registers 2
  .line 147
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    return v0
.end method

.method public getWorkingTaskId()I
  .registers 2
  .line 138
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public declared-synchronized pause()V
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L3 .. :L4 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 4
    const-string v0, "require pause this queue(remain "
    monitor-enter p0
  :L0
  .line 98
    iget-boolean v1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->paused:Z
    if-eqz v1, :L2
  .line 99
    const-string v1, "DownloadSerialQueue"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "), butit has already been paused"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 101
    monitor-exit p0
    return-void
  :L2
    const/4 v0, 1
  :L3
  .line 103
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->paused:Z
  .line 105
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
    if-eqz v0, :L4
  .line 106
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->cancel()V
  .line 107
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
    const/4 v2, 0
    invoke-virtual { v0, v2, v1 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    const/4 v0, 0
  .line 108
    iput-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
  :L4
  .line 110
    monitor-exit p0
    return-void
  :L5
    move-exception v0
  :L6
    monitor-exit p0
  :L7
    throw v0
.end method

.method public declared-synchronized resume()V
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L3 .. :L4 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 4
    const-string v0, "require resume this queue(remain "
    monitor-enter p0
  :L0
  .line 118
    iget-boolean v1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->paused:Z
    if-nez v1, :L2
  .line 119
    const-string v1, "DownloadSerialQueue"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "), but it is still running"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 121
    monitor-exit p0
    return-void
  :L2
    const/4 v0, 0
  :L3
  .line 123
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->paused:Z
  .line 125
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L4
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->looping:Z
    if-nez v0, :L4
    const/4 v0, 1
  .line 126
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->looping:Z
  .line 127
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/DownloadSerialQueue;->startNewLooper()V
  :L4
  .line 129
    monitor-exit p0
    return-void
  :L5
    move-exception v0
  :L6
    monitor-exit p0
  :L7
    throw v0
.end method

.method public run()V
  .catchall { :L1 .. :L3 } :L6
  .catchall { :L5 .. :L7 } :L6
  .registers 3
  :L0
  .line 168
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->shutedDown:Z
    if-nez v0, :L8
  .line 170
    monitor-enter p0
  :L1
  .line 171
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L4
    iget-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->paused:Z
    if-eqz v0, :L2
    goto :L4
  :L2
  .line 177
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/liulishuo/okdownload/DownloadTask;
  .line 178
    monitor-exit p0
  :L3
  .line 180
    iget-object v1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->listenerBunch:Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/DownloadTask;->execute(Lcom/liulishuo/okdownload/DownloadListener;)V
    goto :L0
  :L4
    const/4 v0, 0
  :L5
  .line 172
    iput-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
  .line 173
    iput-boolean v1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->looping:Z
  .line 174
    monitor-exit p0
    goto :L8
  :L6
    move-exception v0
  .line 178
    monitor-exit p0
  :L7
    throw v0
  :L8
    return-void
.end method

.method public setListener(Lcom/liulishuo/okdownload/DownloadListener;)V
  .registers 3
  .line 73
    new-instance v0, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;-><init>()V
  .line 74
    invoke-virtual { v0, p0 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->append(Lcom/liulishuo/okdownload/DownloadListener;)Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
    move-result-object v0
  .line 75
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->append(Lcom/liulishuo/okdownload/DownloadListener;)Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->build()Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->listenerBunch:Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;
    return-void
.end method

.method public declared-synchronized shutdown()[Lcom/liulishuo/okdownload/DownloadTask;
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 3
    monitor-enter p0
    const/4 v0, 1
  :L0
  .line 156
    iput-boolean v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->shutedDown:Z
  .line 158
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/DownloadTask;->cancel()V
  :L1
  .line 160
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    new-array v0, v0, [Lcom/liulishuo/okdownload/DownloadTask;
  .line 161
    iget-object v1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
  .line 162
    iget-object v1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->taskList:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->clear()V
  :L2
  .line 164
    monitor-exit p0
    return-object v0
  :L3
    move-exception v0
  :L4
    monitor-exit p0
  :L5
    throw v0
.end method

.method startNewLooper()V
  .registers 2
  .line 185
    sget-object v0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;
    invoke-interface { v0, p0 }, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method public declared-synchronized taskEnd(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 195
    sget-object p3, Lcom/liulishuo/okdownload/core/cause/EndCause;->CANCELED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    if-eq p2, p3, :L1
    iget-object p2, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
    if-ne p1, p2, :L1
    const/4 p1, 0
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
  :L1
  .line 196
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public taskStart(Lcom/liulishuo/okdownload/DownloadTask;)V
  .registers 2
  .line 189
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadSerialQueue;->runningTask:Lcom/liulishuo/okdownload/DownloadTask;
    return-void
.end method
