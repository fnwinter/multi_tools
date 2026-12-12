.class Lcom/baidu/trace/IListener$Stub$Proxy;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/IListener;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/IListener$Stub;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Proxy"
.end annotation

.field public static sDefaultImpl:Lcom/baidu/trace/IListener;

.field private mRemote:Landroid/os/IBinder;

.method constructor <init>(Landroid/os/IBinder;)V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/IListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/IListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    return-object v0
.end method

.method public extendedOperationCallback(ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .registers 8
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IListener"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    invoke-virtual { v0, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/trace/IListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 7
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    invoke-interface { v2, p1, p2 }, Lcom/baidu/trace/IListener;->extendedOperationCallback(ILjava/lang/String;)V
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

.method public gatherAttribute(J)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .registers 8
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IListener"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1, p2 }, Landroid/os/Parcel;->writeLong(J)V
    iget-object v2, p0, Lcom/baidu/trace/IListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 5
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    invoke-interface { v2, p1, p2 }, Lcom/baidu/trace/IListener;->gatherAttribute(J)Ljava/util/Map;
    move-result-object p1
  :L1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-object p1
  :L2
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object p1
    invoke-virtual { v1, p1 }, Landroid/os/Parcel;->readHashMap(Ljava/lang/ClassLoader;)Ljava/util/HashMap;
    move-result-object p1
  :L3
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-object p1
  :L4
    move-exception p1
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    throw p1
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
  .registers 2
    const-string v0, "com.baidu.trace.IListener"
    return-object v0
.end method

.method public pushCallback(BLjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .registers 8
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
    const-string v2, "com.baidu.trace.IListener"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeByte(B)V
    invoke-virtual { v0, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/baidu/trace/IListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 6
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    invoke-interface { v2, p1, p2 }, Lcom/baidu/trace/IListener;->pushCallback(BLjava/lang/String;)V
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

.method public startGatherCallback(I)V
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
    const-string v2, "com.baidu.trace.IListener"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 3
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IListener;->startGatherCallback(I)V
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

.method public startTraceCallback(I)V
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
    const-string v2, "com.baidu.trace.IListener"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 1
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IListener;->startTraceCallback(I)V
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

.method public stopGatherCallback(I)V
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
    const-string v2, "com.baidu.trace.IListener"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 4
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IListener;->stopGatherCallback(I)V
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

.method public stopTraceCallback(I)V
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
    const-string v2, "com.baidu.trace.IListener"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 2
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    invoke-interface { v2, p1 }, Lcom/baidu/trace/IListener;->stopTraceCallback(I)V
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

.method public uploadCallback(III)V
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
    const-string v2, "com.baidu.trace.IListener"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
    invoke-virtual { v0, p2 }, Landroid/os/Parcel;->writeInt(I)V
    invoke-virtual { v0, p3 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object v2, p0, Lcom/baidu/trace/IListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/16 v3, 8
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    if-eqz v2, :L2
    invoke-static { }, Lcom/baidu/trace/IListener$Stub;->getDefaultImpl()Lcom/baidu/trace/IListener;
    move-result-object v2
    invoke-interface { v2, p1, p2, p3 }, Lcom/baidu/trace/IListener;->uploadCallback(III)V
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
