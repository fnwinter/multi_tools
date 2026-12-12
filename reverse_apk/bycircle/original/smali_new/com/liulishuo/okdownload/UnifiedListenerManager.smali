.class public Lcom/liulishuo/okdownload/UnifiedListenerManager;
.super Ljava/lang/Object;
.source "UnifiedListenerManager.java"

.field final autoRemoveListenerIdList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field final hostListener:Lcom/liulishuo/okdownload/DownloadListener;

.field final realListenerMap:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Ljava/util/ArrayList<",
      "Lcom/liulishuo/okdownload/DownloadListener;",
      ">;>;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->autoRemoveListenerIdList:Ljava/util/List;
  .line 147
    new-instance v0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;
    invoke-direct { v0, p0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;-><init>(Lcom/liulishuo/okdownload/UnifiedListenerManager;)V
    iput-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->hostListener:Lcom/liulishuo/okdownload/DownloadListener;
  .line 38
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    return-void
.end method

.method static synthetic access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
  .registers 2
  .line 32
    invoke-static { p0, p1 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->getThreadSafeArray(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object p0
    return-object p0
.end method

.method private static getThreadSafeArray(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "Landroid/util/SparseArray<",
      "Ljava/util/ArrayList<",
      "Lcom/liulishuo/okdownload/DownloadListener;",
      ">;>;)[",
      "Lcom/liulishuo/okdownload/DownloadListener;"
    }
  .end annotation
  .registers 2
  .line 283
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result p0
    invoke-virtual { p1, p0 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/util/ArrayList;
    if-eqz p0, :L1
  .line 284
    invoke-virtual { p0 }, Ljava/util/ArrayList;->size()I
    move-result p1
    if-gtz p1, :L0
    goto :L1
  :L0
  .line 286
    invoke-virtual { p0 }, Ljava/util/ArrayList;->size()I
    move-result p1
    new-array p1, p1, [Lcom/liulishuo/okdownload/DownloadListener;
  .line 287
    invoke-virtual { p0, p1 }, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    return-object p1
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method public declared-synchronized addAutoRemoveListenersWhenTaskEnd(I)V
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 4
    monitor-enter p0
  :L0
  .line 46
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->autoRemoveListenerIdList:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
  :L1
    if-eqz v0, :L2
    monitor-exit p0
    return-void
  :L2
  .line 47
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->autoRemoveListenerIdList:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
  .line 48
    monitor-exit p0
    return-void
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method

.method public declared-synchronized attachAndEnqueueIfNotRun(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 110
    invoke-virtual { p0, p1, p2 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->attachListener(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
  .line 112
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->isTaskPendingOrRunning(Lcom/liulishuo/okdownload/DownloadTask;)Z
    move-result p2
    if-nez p2, :L1
  .line 113
    iget-object p2, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->hostListener:Lcom/liulishuo/okdownload/DownloadListener;
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask;->enqueue(Lcom/liulishuo/okdownload/DownloadListener;)V
  :L1
  .line 115
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized attachListener(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 5
    monitor-enter p0
  :L0
  .line 86
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result p1
  .line 87
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/ArrayList;
    if-nez v0, :L1
  .line 89
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 90
    iget-object v1, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-virtual { v1, p1, v0 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  :L1
  .line 93
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L2
  .line 94
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 95
    instance-of p1, p2, Lcom/liulishuo/okdownload/core/listener/assist/ListenerAssist;
    if-eqz p1, :L2
  .line 96
    check-cast p2, Lcom/liulishuo/okdownload/core/listener/assist/ListenerAssist;
    const/4 p1, 1
    invoke-interface { p2, p1 }, Lcom/liulishuo/okdownload/core/listener/assist/ListenerAssist;->setAlwaysRecoverAssistModelIfNotSet(Z)V
  :L2
  .line 99
    monitor-exit p0
    return-void
  :L3
    move-exception p1
  :L4
    monitor-exit p0
  :L5
    throw p1
.end method

.method public declared-synchronized detachListener(I)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 42
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->remove(I)V
  :L1
  .line 43
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized detachListener(Lcom/liulishuo/okdownload/DownloadListener;)V
  .catchall { :L0 .. :L6 } :L8
  .catchall { :L9 .. :L10 } :L8
  .registers 6
    monitor-enter p0
  :L0
  .line 55
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v0
  .line 57
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L4
  .line 59
    iget-object v3, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-virtual { v3, v2 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/List;
    if-nez v3, :L2
    goto :L3
  :L2
  .line 61
    invoke-interface { v3, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  .line 63
    invoke-interface { v3 }, Ljava/util/List;->isEmpty()Z
    move-result v3
    if-eqz v3, :L3
    iget-object v3, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-virtual { v3, v2 }, Landroid/util/SparseArray;->keyAt(I)I
    move-result v3
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { v1, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
  .line 66
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L5
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  .line 67
    iget-object v1, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-virtual { v1, v0 }, Landroid/util/SparseArray;->remove(I)V
  :L6
    goto :L5
  :L7
  .line 69
    monitor-exit p0
    return-void
  :L8
    move-exception p1
  :L9
    monitor-exit p0
  :L10
    throw p1
.end method

.method public declared-synchronized detachListener(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)Z
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 4
    monitor-enter p0
  :L0
  .line 73
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result p1
  .line 74
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
  :L1
    if-nez v0, :L2
  .line 76
    monitor-exit p0
    const/4 p1, 0
    return p1
  :L2
  .line 78
    invoke-interface { v0, p2 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    move-result p2
  .line 79
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->remove(I)V
  :L3
  .line 81
    monitor-exit p0
    return p2
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method

.method public declared-synchronized enqueueTaskWithUnifiedListener(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 119
    invoke-virtual { p0, p1, p2 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->attachListener(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
  .line 121
    iget-object p2, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->hostListener:Lcom/liulishuo/okdownload/DownloadListener;
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask;->enqueue(Lcom/liulishuo/okdownload/DownloadListener;)V
  :L1
  .line 122
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized executeTaskWithUnifiedListener(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 132
    invoke-virtual { p0, p1, p2 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->attachListener(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadListener;)V
  .line 134
    iget-object p2, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->hostListener:Lcom/liulishuo/okdownload/DownloadListener;
    invoke-virtual { p1, p2 }, Lcom/liulishuo/okdownload/DownloadTask;->execute(Lcom/liulishuo/okdownload/DownloadListener;)V
  :L1
  .line 135
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public getHostListener()Lcom/liulishuo/okdownload/DownloadListener;
  .registers 2
  .line 139
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->hostListener:Lcom/liulishuo/okdownload/DownloadListener;
    return-object v0
.end method

.method isTaskPendingOrRunning(Lcom/liulishuo/okdownload/DownloadTask;)Z
  .registers 2
  .line 144
    invoke-static { p1 }, Lcom/liulishuo/okdownload/StatusUtil;->isSameTaskPendingOrRunning(Lcom/liulishuo/okdownload/DownloadTask;)Z
    move-result p1
    return p1
.end method

.method public declared-synchronized removeAutoRemoveListenersWhenTaskEnd(I)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 51
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->autoRemoveListenerIdList:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L1
  .line 52
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
