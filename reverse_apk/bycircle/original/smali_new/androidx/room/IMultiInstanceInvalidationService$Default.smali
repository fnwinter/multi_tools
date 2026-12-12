.class public Landroidx/room/IMultiInstanceInvalidationService$Default;
.super Ljava/lang/Object;
.implements Landroidx/room/IMultiInstanceInvalidationService;
.source "IMultiInstanceInvalidationService.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/IMultiInstanceInvalidationService;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Default"
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public broadcastInvalidation(I[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public registerCallback(Landroidx/room/IMultiInstanceInvalidationCallback;Ljava/lang/String;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    const/4 p1, 0
    return p1
.end method

.method public unregisterCallback(Landroidx/room/IMultiInstanceInvalidationCallback;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    return-void
.end method
