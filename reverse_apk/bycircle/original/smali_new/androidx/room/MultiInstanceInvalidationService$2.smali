.class Landroidx/room/MultiInstanceInvalidationService$2;
.super Landroidx/room/IMultiInstanceInvalidationService$Stub;
.source "MultiInstanceInvalidationService.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/MultiInstanceInvalidationService;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Landroidx/room/MultiInstanceInvalidationService;

.method constructor <init>(Landroidx/room/MultiInstanceInvalidationService;)V
  .registers 2
  .line 64
    iput-object p1, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    invoke-direct { p0 }, Landroidx/room/IMultiInstanceInvalidationService$Stub;-><init>()V
    return-void
.end method

.method public broadcastInvalidation(I[Ljava/lang/String;)V
  .catchall { :L0 .. :L2 } :L14
  .catchall { :L4 .. :L5 } :L11
  .catch Landroid/os/RemoteException; { :L6 .. :L7 } :L8
  .catchall { :L6 .. :L7 } :L11
  .catchall { :L9 .. :L10 } :L11
  .catchall { :L12 .. :L15 } :L14
  .registers 10
  .line 102
    iget-object v0, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object v0, v0, Landroidx/room/MultiInstanceInvalidationService;->mCallbackList:Landroid/os/RemoteCallbackList;
    monitor-enter v0
  :L0
  .line 103
    iget-object v1, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object v1, v1, Landroidx/room/MultiInstanceInvalidationService;->mClientNames:Ljava/util/HashMap;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    if-nez v1, :L1
  .line 105
    const-string p1, "ROOM"
    const-string p2, "Remote invalidation client ID not registered"
    invoke-static { p1, p2 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 106
    monitor-exit v0
    return-void
  :L1
  .line 108
    iget-object v2, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object v2, v2, Landroidx/room/MultiInstanceInvalidationService;->mCallbackList:Landroid/os/RemoteCallbackList;
    invoke-virtual { v2 }, Landroid/os/RemoteCallbackList;->beginBroadcast()I
    move-result v2
  :L2
    const/4 v3, 0
  :L3
    if-ge v3, v2, :L13
  :L4
  .line 111
    iget-object v4, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object v4, v4, Landroidx/room/MultiInstanceInvalidationService;->mCallbackList:Landroid/os/RemoteCallbackList;
    invoke-virtual { v4, v3 }, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Integer;
    invoke-virtual { v4 }, Ljava/lang/Integer;->intValue()I
    move-result v4
  .line 112
    iget-object v5, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object v5, v5, Landroidx/room/MultiInstanceInvalidationService;->mClientNames:Ljava/util/HashMap;
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v6
    invoke-virtual { v5, v6 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    if-eq p1, v4, :L10
  .line 114
    invoke-virtual { v1, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
  :L5
    if-nez v4, :L6
    goto :L10
  :L6
  .line 118
    iget-object v4, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object v4, v4, Landroidx/room/MultiInstanceInvalidationService;->mCallbackList:Landroid/os/RemoteCallbackList;
  .line 119
    invoke-virtual { v4, v3 }, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;
    move-result-object v4
    check-cast v4, Landroidx/room/IMultiInstanceInvalidationCallback;
  .line 120
    invoke-interface { v4, p2 }, Landroidx/room/IMultiInstanceInvalidationCallback;->onInvalidation([Ljava/lang/String;)V
  :L7
    goto :L10
  :L8
    move-exception v4
  :L9
  .line 122
    const-string v5, "ROOM"
    const-string v6, "Error invoking a remote callback"
    invoke-static { v5, v6, v4 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L10
    add-int/lit8 v3, v3, 1
    goto :L3
  :L11
    move-exception p1
  :L12
  .line 126
    iget-object p2, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object p2, p2, Landroidx/room/MultiInstanceInvalidationService;->mCallbackList:Landroid/os/RemoteCallbackList;
    invoke-virtual { p2 }, Landroid/os/RemoteCallbackList;->finishBroadcast()V
  .line 127
    throw p1
  :L13
  .line 126
    iget-object p1, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object p1, p1, Landroidx/room/MultiInstanceInvalidationService;->mCallbackList:Landroid/os/RemoteCallbackList;
    invoke-virtual { p1 }, Landroid/os/RemoteCallbackList;->finishBroadcast()V
  .line 128
    monitor-exit v0
    return-void
  :L14
    move-exception p1
    monitor-exit v0
  :L15
    throw p1
.end method

.method public registerCallback(Landroidx/room/IMultiInstanceInvalidationCallback;Ljava/lang/String;)I
  .catchall { :L1 .. :L4 } :L3
  .registers 8
    const/4 v0, 0
    if-nez p2, :L0
    return v0
  :L0
  .line 73
    iget-object v1, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object v1, v1, Landroidx/room/MultiInstanceInvalidationService;->mCallbackList:Landroid/os/RemoteCallbackList;
    monitor-enter v1
  :L1
  .line 74
    iget-object v2, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget v3, v2, Landroidx/room/MultiInstanceInvalidationService;->mMaxClientId:I
    add-int/lit8 v3, v3, 1
    iput v3, v2, Landroidx/room/MultiInstanceInvalidationService;->mMaxClientId:I
  .line 76
    iget-object v2, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object v2, v2, Landroidx/room/MultiInstanceInvalidationService;->mCallbackList:Landroid/os/RemoteCallbackList;
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v2, p1, v4 }, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L2
  .line 77
    iget-object p1, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object p1, p1, Landroidx/room/MultiInstanceInvalidationService;->mClientNames:Ljava/util/HashMap;
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { p1, v0, p2 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 78
    monitor-exit v1
    return v3
  :L2
  .line 80
    iget-object p1, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget p2, p1, Landroidx/room/MultiInstanceInvalidationService;->mMaxClientId:I
    add-int/lit8 p2, p2, -1
    iput p2, p1, Landroidx/room/MultiInstanceInvalidationService;->mMaxClientId:I
  .line 81
    monitor-exit v1
    return v0
  :L3
    move-exception p1
  .line 83
    monitor-exit v1
  :L4
    throw p1
.end method

.method public unregisterCallback(Landroidx/room/IMultiInstanceInvalidationCallback;I)V
  .catchall { :L0 .. :L2 } :L1
  .registers 5
  .line 92
    iget-object v0, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object v0, v0, Landroidx/room/MultiInstanceInvalidationService;->mCallbackList:Landroid/os/RemoteCallbackList;
    monitor-enter v0
  :L0
  .line 93
    iget-object v1, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object v1, v1, Landroidx/room/MultiInstanceInvalidationService;->mCallbackList:Landroid/os/RemoteCallbackList;
    invoke-virtual { v1, p1 }, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z
  .line 94
    iget-object p1, p0, Landroidx/room/MultiInstanceInvalidationService$2;->this$0:Landroidx/room/MultiInstanceInvalidationService;
    iget-object p1, p1, Landroidx/room/MultiInstanceInvalidationService;->mClientNames:Ljava/util/HashMap;
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 95
    monitor-exit v0
    return-void
  :L1
    move-exception p1
    monitor-exit v0
  :L2
    throw p1
.end method
