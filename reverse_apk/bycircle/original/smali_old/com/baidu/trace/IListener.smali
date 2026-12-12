.class public interface abstract Lcom/baidu/trace/IListener;
.super Ljava/lang/Object;
.implements Landroid/os/IInterface;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/IListener$Stub;,
    Lcom/baidu/trace/IListener$Default;
  }
.end annotation

.method public abstract extendedOperationCallback(ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract gatherAttribute(J)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract pushCallback(BLjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract startGatherCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract startTraceCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract stopGatherCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract stopTraceCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract uploadCallback(III)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method
