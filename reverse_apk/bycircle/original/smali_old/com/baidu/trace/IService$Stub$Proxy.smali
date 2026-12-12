.class Lcom/baidu/trace/IService$Stub$Proxy;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/IService;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/IService$Stub;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Proxy"
.end annotation

.field public static sDefaultImpl:Lcom/baidu/trace/IService;

.field private mRemote:Landroid/os/IBinder;

.method constructor <init>(Landroid/os/IBinder;)V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    return-object v0
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
  .registers 2
    const-string v0, "com.baidu.trace.IService"
    return-object v0
.end method

.method public getTraceStatus()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .registers 6
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 1
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2 }, Lcom/baidu/trace/IService;->getTraceStatus()I
    move-result v2
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v2
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result v2
  :L3
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v2
  :L4
    move-exception v2
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw v2
.end method

.method public handleExtendedOperate(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .registers 7
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/16 v3, 12
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IService;->handleExtendedOperate(I)V
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-void
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
  :L3
    goto :L1
  :L4
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public handleLocalFence(IJLjava/lang/String;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L2 .. :L3 } :L5
  .registers 10
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    invoke-virtual { v0, p2, p3 }, Landroid/os/Parcel;->writeLong(J)V
    invoke-virtual { v0, p4 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/16 v3, 11
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2, p1, p2, p3, p4 }, Lcom/baidu/trace/IService;->handleLocalFence(IJLjava/lang/String;)Z
    move-result p1
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return p1
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
  :L3
    if-eqz p1, :L4
    const/4 v4, 1
  :L4
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v4
  :L5
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public queryRealTimeLoc(Lcom/baidu/trace/model/TraceLocation;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L2 .. :L4 } :L5
  .registers 7
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 7
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IService;->queryRealTimeLoc(Lcom/baidu/trace/model/TraceLocation;)Z
    move-result p1
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return p1
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result v2
    if-eqz v2, :L3
    const/4 v4, 1
  :L3
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result v2
    if-eqz v2, :L4
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/model/TraceLocation;->readFromParcel(Landroid/os/Parcel;)V
  :L4
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v4
  :L5
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public registerListener(Lcom/baidu/trace/IListener;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L6
  .catchall { :L4 .. :L5 } :L6
  .registers 7
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    if-eqz p1, :L1
    invoke-interface { p1 }, Lcom/baidu/trace/IListener;->asBinder()Landroid/os/IBinder;
    move-result-object v2
    goto :L2
  :L1
    const/4 v2, 0
  :L2
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/16 v3, 13
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L4
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L4
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IService;->registerListener(Lcom/baidu/trace/IListener;)V
  :L3
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-void
  :L4
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
  :L5
    goto :L3
  :L6
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public setCacheSize(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L2 .. :L3 } :L5
  .registers 7
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 5
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IService;->setCacheSize(I)Z
    move-result p1
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return p1
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
  :L3
    if-eqz p1, :L4
    const/4 v4, 1
  :L4
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v4
  :L5
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public setInterval(II)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L2 .. :L3 } :L5
  .registers 8
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    invoke-virtual { v0, p2 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 4
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2, p1, p2 }, Lcom/baidu/trace/IService;->setInterval(II)Z
    move-result p1
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return p1
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
  :L3
    if-eqz p1, :L4
    const/4 v4, 1
  :L4
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v4
  :L5
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public setLocTimeOffset(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L2 .. :L3 } :L5
  .registers 7
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 6
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IService;->setLocTimeOffset(I)Z
    move-result p1
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return p1
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
  :L3
    if-eqz p1, :L4
    const/4 v4, 1
  :L4
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v4
  :L5
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public setLocationMode(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L2 .. :L3 } :L5
  .registers 7
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 3
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IService;->setLocationMode(I)Z
    move-result p1
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return p1
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
  :L3
    if-eqz p1, :L4
    const/4 v4, 1
  :L4
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v4
  :L5
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public setProtocolType(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L5
  .catchall { :L2 .. :L3 } :L5
  .registers 7
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 2
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IService;->setProtocolType(I)Z
    move-result p1
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return p1
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
  :L3
    if-eqz p1, :L4
    const/4 v4, 1
  :L4
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v4
  :L5
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public startGather()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .registers 6
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/16 v3, 9
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2 }, Lcom/baidu/trace/IService;->startGather()I
    move-result v2
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v2
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result v2
  :L3
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v2
  :L4
    move-exception v2
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw v2
.end method

.method public stopGather()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .registers 6
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/16 v3, 10
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2 }, Lcom/baidu/trace/IService;->stopGather()I
    move-result v2
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v2
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result v2
  :L3
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return v2
  :L4
    move-exception v2
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw v2
.end method

.method public stopTrace(JLjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .registers 9
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1, p2 }, Landroid/os/Parcel;->writeLong(J)V
    invoke-virtual { v0, p3 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/16 v3, 8
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2, p1, p2, p3 }, Lcom/baidu/trace/IService;->stopTrace(JLjava/lang/String;)V
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-void
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
  :L3
    goto :L1
  :L4
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public unregisterListener()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .registers 6
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/trace/IService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/16 v3, 14
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IService$Stub;->getDefaultImpl()Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2 }, Lcom/baidu/trace/IService;->unregisterListener()V
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-void
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
  :L3
    goto :L1
  :L4
    move-exception v2
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw v2
.end method
