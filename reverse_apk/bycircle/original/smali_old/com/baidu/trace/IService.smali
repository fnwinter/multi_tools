.class public interface abstract Lcom/baidu/trace/IService;
.super Ljava/lang/Object;
.implements Landroid/os/IInterface;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/IService$Stub;,
    Lcom/baidu/trace/IService$Default;
  }
.end annotation

.method public abstract getTraceStatus()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract handleExtendedOperate(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract handleLocalFence(IJLjava/lang/String;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract queryRealTimeLoc(Lcom/baidu/trace/model/TraceLocation;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract registerListener(Lcom/baidu/trace/IListener;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract setCacheSize(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract setInterval(II)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract setLocTimeOffset(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract setLocationMode(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract setProtocolType(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract startGather()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract stopGather()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract stopTrace(JLjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract unregisterListener()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method
