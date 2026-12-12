.class public Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/RequestCoordinator;
.implements Lcom/bumptech/glide/request/Request;
.source "ThumbnailRequestCoordinator.java"

.field private volatile full:Lcom/bumptech/glide/request/Request;

.field private fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;

.field private isRunningDuringBegin:Z

.field private final parent:Lcom/bumptech/glide/request/RequestCoordinator;

.field private final requestLock:Ljava/lang/Object;

.field private volatile thumb:Lcom/bumptech/glide/request/Request;

.field private thumbState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;

.method public constructor <init>(Ljava/lang/Object;Lcom/bumptech/glide/request/RequestCoordinator;)V
  .registers 4
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 17
    sget-object v0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 20
    sget-object v0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumbState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 27
    iput-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
  .line 28
    iput-object p2, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
    return-void
.end method

.method private parentCanNotifyCleared()Z
  .registers 2
  .line 76
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz v0, :L1
    invoke-interface { v0, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->canNotifyCleared(Lcom/bumptech/glide/request/Request;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    return v0
.end method

.method private parentCanNotifyStatusChanged()Z
  .registers 2
  .line 81
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz v0, :L1
    invoke-interface { v0, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->canNotifyStatusChanged(Lcom/bumptech/glide/request/Request;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    return v0
.end method

.method private parentCanSetImage()Z
  .registers 2
  .line 51
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz v0, :L1
    invoke-interface { v0, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->canSetImage(Lcom/bumptech/glide/request/Request;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    return v0
.end method

.method public begin()V
  .catchall { :L0 .. :L1 } :L6
  .catchall { :L2 .. :L4 } :L5
  .catchall { :L4 .. :L7 } :L6
  .registers 5
  .line 136
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
    const/4 v1, 1
  :L0
  .line 137
    iput-boolean v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->isRunningDuringBegin:Z
  :L1
    const/4 v1, 0
  :L2
  .line 141
    iget-object v2, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v3, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-eq v2, v3, :L3
    iget-object v2, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumbState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v3, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-eq v2, v3, :L3
  .line 142
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v2, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumbState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 143
    iget-object v2, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
    invoke-interface { v2 }, Lcom/bumptech/glide/request/Request;->begin()V
  :L3
  .line 145
    iget-boolean v2, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->isRunningDuringBegin:Z
    if-eqz v2, :L4
    iget-object v2, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v3, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-eq v2, v3, :L4
  .line 146
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v2, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 147
    iget-object v2, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    invoke-interface { v2 }, Lcom/bumptech/glide/request/Request;->begin()V
  :L4
  .line 150
    iput-boolean v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->isRunningDuringBegin:Z
  .line 152
    monitor-exit v0
    return-void
  :L5
    move-exception v2
  .line 150
    iput-boolean v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->isRunningDuringBegin:Z
    throw v2
  :L6
    move-exception v1
  .line 152
    monitor-exit v0
  :L7
    throw v1
.end method

.method public canNotifyCleared(Lcom/bumptech/glide/request/Request;)Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 69
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 70
    invoke-direct { p0 }, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->parentCanNotifyCleared()Z
    move-result v1
    if-eqz v1, :L1
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    invoke-virtual { p1, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L1
    iget-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->PAUSED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-eq p1, v1, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    monitor-exit v0
    return p1
  :L3
    move-exception p1
  .line 71
    monitor-exit v0
  :L4
    throw p1
.end method

.method public canNotifyStatusChanged(Lcom/bumptech/glide/request/Request;)Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 62
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 63
    invoke-direct { p0 }, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->parentCanNotifyStatusChanged()Z
    move-result v1
    if-eqz v1, :L1
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    invoke-virtual { p1, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L1
    invoke-virtual { p0 }, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->isAnyResourceSet()Z
    move-result p1
    if-nez p1, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    monitor-exit v0
    return p1
  :L3
    move-exception p1
  .line 64
    monitor-exit v0
  :L4
    throw p1
.end method

.method public canSetImage(Lcom/bumptech/glide/request/Request;)Z
  .catchall { :L0 .. :L5 } :L4
  .registers 4
  .line 44
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 45
    invoke-direct { p0 }, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->parentCanSetImage()Z
    move-result v1
    if-eqz v1, :L2
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    invoke-virtual { p1, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L1
    iget-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-eq p1, v1, :L2
  :L1
    const/4 p1, 1
    goto :L3
  :L2
    const/4 p1, 0
  :L3
    monitor-exit v0
    return p1
  :L4
    move-exception p1
  .line 46
    monitor-exit v0
  :L5
    throw p1
.end method

.method public clear()V
  .catchall { :L0 .. :L2 } :L1
  .registers 3
  .line 157
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
    const/4 v1, 0
  :L0
  .line 158
    iput-boolean v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->isRunningDuringBegin:Z
  .line 159
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 160
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumbState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 161
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->clear()V
  .line 162
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->clear()V
  .line 163
    monitor-exit v0
    return-void
  :L1
    move-exception v1
    monitor-exit v0
  :L2
    throw v1
.end method

.method public getRoot()Lcom/bumptech/glide/request/RequestCoordinator;
  .catchall { :L0 .. :L4 } :L3
  .registers 3
  .line 128
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 129
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz v1, :L1
    invoke-interface { v1 }, Lcom/bumptech/glide/request/RequestCoordinator;->getRoot()Lcom/bumptech/glide/request/RequestCoordinator;
    move-result-object v1
    goto :L2
  :L1
    move-object v1, p0
  :L2
    monitor-exit v0
    return-object v1
  :L3
    move-exception v1
  .line 130
    monitor-exit v0
  :L4
    throw v1
.end method

.method public isAnyResourceSet()Z
  .catchall { :L0 .. :L5 } :L4
  .registers 3
  .line 86
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 87
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->isAnyResourceSet()Z
    move-result v1
    if-nez v1, :L2
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->isAnyResourceSet()Z
    move-result v1
    if-eqz v1, :L1
    goto :L2
  :L1
    const/4 v1, 0
    goto :L3
  :L2
    const/4 v1, 1
  :L3
    monitor-exit v0
    return v1
  :L4
    move-exception v1
  .line 88
    monitor-exit v0
  :L5
    throw v1
.end method

.method public isCleared()Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 196
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 197
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-ne v1, v2, :L1
    const/4 v1, 1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    monitor-exit v0
    return v1
  :L3
    move-exception v1
  .line 198
    monitor-exit v0
  :L4
    throw v1
.end method

.method public isComplete()Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 189
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 190
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-ne v1, v2, :L1
    const/4 v1, 1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    monitor-exit v0
    return v1
  :L3
    move-exception v1
  .line 191
    monitor-exit v0
  :L4
    throw v1
.end method

.method public isEquivalentTo(Lcom/bumptech/glide/request/Request;)Z
  .registers 5
  .line 203
    instance-of v0, p1, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;
    const/4 v1, 0
    if-eqz v0, :L4
  .line 204
    check-cast p1, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;
  .line 205
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    if-nez v0, :L0
    iget-object v0, p1, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    if-nez v0, :L4
    goto :L1
  :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    iget-object v2, p1, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    invoke-interface { v0, v2 }, Lcom/bumptech/glide/request/Request;->isEquivalentTo(Lcom/bumptech/glide/request/Request;)Z
    move-result v0
    if-eqz v0, :L4
  :L1
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
    if-nez v0, :L2
    iget-object p1, p1, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
    if-nez p1, :L4
    goto :L3
  :L2
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
    iget-object p1, p1, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
  .line 206
    invoke-interface { v0, p1 }, Lcom/bumptech/glide/request/Request;->isEquivalentTo(Lcom/bumptech/glide/request/Request;)Z
    move-result p1
    if-eqz p1, :L4
  :L3
    const/4 v1, 1
  :L4
    return v1
.end method

.method public isRunning()Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 182
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 183
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-ne v1, v2, :L1
    const/4 v1, 1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    monitor-exit v0
    return v1
  :L3
    move-exception v1
  .line 184
    monitor-exit v0
  :L4
    throw v1
.end method

.method public onRequestFailed(Lcom/bumptech/glide/request/Request;)V
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 113
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 114
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    invoke-virtual { p1, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L1
  .line 115
    sget-object p1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->FAILED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumbState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 116
    monitor-exit v0
    return-void
  :L1
  .line 118
    sget-object p1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->FAILED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 120
    iget-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz p1, :L2
  .line 121
    invoke-interface { p1, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->onRequestFailed(Lcom/bumptech/glide/request/Request;)V
  :L2
  .line 123
    monitor-exit v0
    return-void
  :L3
    move-exception p1
    monitor-exit v0
  :L4
    throw p1
.end method

.method public onRequestSuccess(Lcom/bumptech/glide/request/Request;)V
  .catchall { :L0 .. :L5 } :L4
  .registers 4
  .line 93
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 94
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
    invoke-virtual { p1, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L1
  .line 95
    sget-object p1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumbState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 96
    monitor-exit v0
    return-void
  :L1
  .line 98
    sget-object p1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 99
    iget-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz p1, :L2
  .line 100
    invoke-interface { p1, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->onRequestSuccess(Lcom/bumptech/glide/request/Request;)V
  :L2
  .line 105
    iget-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumbState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    invoke-virtual { p1 }, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->isComplete()Z
    move-result p1
    if-nez p1, :L3
  .line 106
    iget-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
    invoke-interface { p1 }, Lcom/bumptech/glide/request/Request;->clear()V
  :L3
  .line 108
    monitor-exit v0
    return-void
  :L4
    move-exception p1
    monitor-exit v0
  :L5
    throw p1
.end method

.method public pause()V
  .catchall { :L0 .. :L4 } :L3
  .registers 3
  .line 168
    iget-object v0, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 169
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumbState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    invoke-virtual { v1 }, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->isComplete()Z
    move-result v1
    if-nez v1, :L1
  .line 170
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->PAUSED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumbState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 171
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->pause()V
  :L1
  .line 173
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    invoke-virtual { v1 }, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->isComplete()Z
    move-result v1
    if-nez v1, :L2
  .line 174
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->PAUSED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->fullState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 175
    iget-object v1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->pause()V
  :L2
  .line 177
    monitor-exit v0
    return-void
  :L3
    move-exception v1
    monitor-exit v0
  :L4
    throw v1
.end method

.method public setRequests(Lcom/bumptech/glide/request/Request;Lcom/bumptech/glide/request/Request;)V
  .registers 3
  .line 32
    iput-object p1, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->full:Lcom/bumptech/glide/request/Request;
  .line 33
    iput-object p2, p0, Lcom/bumptech/glide/request/ThumbnailRequestCoordinator;->thumb:Lcom/bumptech/glide/request/Request;
    return-void
.end method
