.class public Lcom/baidu/trace/IService$Default;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/IService;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/IService;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Default"
.end annotation

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public getTraceStatus()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public handleExtendedOperate(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public handleLocalFence(IJLjava/lang/String;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 5
    const/4 p1, 0
    return p1
.end method

.method public queryRealTimeLoc(Lcom/baidu/trace/model/TraceLocation;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public registerListener(Lcom/baidu/trace/IListener;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public setCacheSize(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public setInterval(II)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    const/4 p1, 0
    return p1
.end method

.method public setLocTimeOffset(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public setLocationMode(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public setProtocolType(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public startGather()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public stopGather()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public stopTrace(JLjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 4
    return-void
.end method

.method public unregisterListener()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 1
    return-void
.end method
