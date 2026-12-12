.class public final Lcom/bumptech/glide/request/ErrorRequestCoordinator;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/request/RequestCoordinator;
.implements Lcom/bumptech/glide/request/Request;
.source "ErrorRequestCoordinator.java"

.field private volatile error:Lcom/bumptech/glide/request/Request;

.field private errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;

.field private final parent:Lcom/bumptech/glide/request/RequestCoordinator;

.field private volatile primary:Lcom/bumptech/glide/request/Request;

.field private primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;

.field private final requestLock:Ljava/lang/Object;

.method public constructor <init>(Ljava/lang/Object;Lcom/bumptech/glide/request/RequestCoordinator;)V
  .registers 4
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    sget-object v0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 21
    sget-object v0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 25
    iput-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
  .line 26
    iput-object p2, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
    return-void
.end method

.method private isValidRequest(Lcom/bumptech/glide/request/Request;)Z
  .registers 4
  .line 140
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primary:Lcom/bumptech/glide/request/Request;
    invoke-virtual { p1, v0 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->FAILED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-ne v0, v1, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->error:Lcom/bumptech/glide/request/Request;
  .line 141
    invoke-virtual { p1, v0 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method private parentCanNotifyCleared()Z
  .registers 2
  .line 130
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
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
  .line 135
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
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
  .line 111
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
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
  .catchall { :L0 .. :L3 } :L2
  .registers 4
  .line 36
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 37
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-eq v1, v2, :L1
  .line 38
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 39
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primary:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->begin()V
  :L1
  .line 41
    monitor-exit v0
    return-void
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
.end method

.method public canNotifyCleared(Lcom/bumptech/glide/request/Request;)Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 123
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 124
    invoke-direct { p0 }, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->parentCanNotifyCleared()Z
    move-result v1
    if-eqz v1, :L1
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->isValidRequest(Lcom/bumptech/glide/request/Request;)Z
    move-result p1
    if-eqz p1, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    monitor-exit v0
    return p1
  :L3
    move-exception p1
  .line 125
    monitor-exit v0
  :L4
    throw p1
.end method

.method public canNotifyStatusChanged(Lcom/bumptech/glide/request/Request;)Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 116
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 117
    invoke-direct { p0 }, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->parentCanNotifyStatusChanged()Z
    move-result v1
    if-eqz v1, :L1
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->isValidRequest(Lcom/bumptech/glide/request/Request;)Z
    move-result p1
    if-eqz p1, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    monitor-exit v0
    return p1
  :L3
    move-exception p1
  .line 118
    monitor-exit v0
  :L4
    throw p1
.end method

.method public canSetImage(Lcom/bumptech/glide/request/Request;)Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 104
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 105
    invoke-direct { p0 }, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->parentCanSetImage()Z
    move-result v1
    if-eqz v1, :L1
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->isValidRequest(Lcom/bumptech/glide/request/Request;)Z
    move-result p1
    if-eqz p1, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    monitor-exit v0
    return p1
  :L3
    move-exception p1
  .line 106
    monitor-exit v0
  :L4
    throw p1
.end method

.method public clear()V
  .catchall { :L0 .. :L3 } :L2
  .registers 4
  .line 46
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 47
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 48
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primary:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->clear()V
  .line 51
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-eq v1, v2, :L1
  .line 52
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 53
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->error:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->clear()V
  :L1
  .line 55
    monitor-exit v0
    return-void
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
.end method

.method public getRoot()Lcom/bumptech/glide/request/RequestCoordinator;
  .catchall { :L0 .. :L4 } :L3
  .registers 3
  .line 187
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 188
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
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
  .line 189
    monitor-exit v0
  :L4
    throw v1
.end method

.method public isAnyResourceSet()Z
  .catchall { :L0 .. :L5 } :L4
  .registers 3
  .line 146
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 147
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primary:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->isAnyResourceSet()Z
    move-result v1
    if-nez v1, :L2
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->error:Lcom/bumptech/glide/request/Request;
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
  .line 148
    monitor-exit v0
  :L5
    throw v1
.end method

.method public isCleared()Z
  .catchall { :L0 .. :L4 } :L3
  .registers 4
  .line 88
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 89
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-ne v1, v2, :L1
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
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
  .line 90
    monitor-exit v0
  :L4
    throw v1
.end method

.method public isComplete()Z
  .catchall { :L0 .. :L5 } :L4
  .registers 4
  .line 81
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 82
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-eq v1, v2, :L2
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-ne v1, v2, :L1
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
  .line 83
    monitor-exit v0
  :L5
    throw v1
.end method

.method public isEquivalentTo(Lcom/bumptech/glide/request/Request;)Z
  .registers 5
  .line 95
    instance-of v0, p1, Lcom/bumptech/glide/request/ErrorRequestCoordinator;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 96
    check-cast p1, Lcom/bumptech/glide/request/ErrorRequestCoordinator;
  .line 97
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primary:Lcom/bumptech/glide/request/Request;
    iget-object v2, p1, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primary:Lcom/bumptech/glide/request/Request;
    invoke-interface { v0, v2 }, Lcom/bumptech/glide/request/Request;->isEquivalentTo(Lcom/bumptech/glide/request/Request;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->error:Lcom/bumptech/glide/request/Request;
    iget-object p1, p1, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->error:Lcom/bumptech/glide/request/Request;
    invoke-interface { v0, p1 }, Lcom/bumptech/glide/request/Request;->isEquivalentTo(Lcom/bumptech/glide/request/Request;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 v1, 1
  :L0
    return v1
.end method

.method public isRunning()Z
  .catchall { :L0 .. :L5 } :L4
  .registers 4
  .line 74
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 75
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-eq v1, v2, :L2
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-ne v1, v2, :L1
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
  .line 76
    monitor-exit v0
  :L5
    throw v1
.end method

.method public onRequestFailed(Lcom/bumptech/glide/request/Request;)V
  .catchall { :L0 .. :L5 } :L4
  .registers 4
  .line 167
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 168
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->error:Lcom/bumptech/glide/request/Request;
    invoke-virtual { p1, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L2
  .line 169
    sget-object p1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->FAILED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 170
    iget-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-eq p1, v1, :L1
  .line 171
    sget-object p1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 172
    iget-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->error:Lcom/bumptech/glide/request/Request;
    invoke-interface { p1 }, Lcom/bumptech/glide/request/Request;->begin()V
  :L1
  .line 174
    monitor-exit v0
    return-void
  :L2
  .line 177
    sget-object p1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->FAILED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 179
    iget-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz p1, :L3
  .line 180
    invoke-interface { p1, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->onRequestFailed(Lcom/bumptech/glide/request/Request;)V
  :L3
  .line 182
    monitor-exit v0
    return-void
  :L4
    move-exception p1
    monitor-exit v0
  :L5
    throw p1
.end method

.method public onRequestSuccess(Lcom/bumptech/glide/request/Request;)V
  .catchall { :L0 .. :L5 } :L4
  .registers 4
  .line 153
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 154
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primary:Lcom/bumptech/glide/request/Request;
    invoke-virtual { p1, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
  .line 155
    sget-object p1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    goto :L2
  :L1
  .line 156
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->error:Lcom/bumptech/glide/request/Request;
    invoke-virtual { p1, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L2
  .line 157
    sget-object p1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  :L2
  .line 159
    iget-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->parent:Lcom/bumptech/glide/request/RequestCoordinator;
    if-eqz p1, :L3
  .line 160
    invoke-interface { p1, p0 }, Lcom/bumptech/glide/request/RequestCoordinator;->onRequestSuccess(Lcom/bumptech/glide/request/Request;)V
  :L3
  .line 162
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
  .registers 4
  .line 60
    iget-object v0, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->requestLock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 61
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-ne v1, v2, :L1
  .line 62
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->PAUSED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primaryState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 63
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primary:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->pause()V
  :L1
  .line 65
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    sget-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    if-ne v1, v2, :L2
  .line 66
    sget-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->PAUSED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    iput-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->errorState:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 67
    iget-object v1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->error:Lcom/bumptech/glide/request/Request;
    invoke-interface { v1 }, Lcom/bumptech/glide/request/Request;->pause()V
  :L2
  .line 69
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
  .line 30
    iput-object p1, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->primary:Lcom/bumptech/glide/request/Request;
  .line 31
    iput-object p2, p0, Lcom/bumptech/glide/request/ErrorRequestCoordinator;->error:Lcom/bumptech/glide/request/Request;
    return-void
.end method
