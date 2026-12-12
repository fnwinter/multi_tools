.class public Lcom/baidu/trace/IListener$Default;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/IListener;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/IListener;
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

.method public extendedOperationCallback(ILjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public gatherAttribute(J)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    const/4 p1, 0
    return-object p1
.end method

.method public pushCallback(BLjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public startGatherCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public startTraceCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public stopGatherCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public stopTraceCallback(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    return-void
.end method

.method public uploadCallback(III)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 4
    return-void
.end method
