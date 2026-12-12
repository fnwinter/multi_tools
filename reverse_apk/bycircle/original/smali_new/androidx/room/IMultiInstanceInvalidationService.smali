.class public interface abstract Landroidx/room/IMultiInstanceInvalidationService;
.super Ljava/lang/Object;
.implements Landroid/os/IInterface;
.source "IMultiInstanceInvalidationService.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/room/IMultiInstanceInvalidationService$Stub;,
    Landroidx/room/IMultiInstanceInvalidationService$Default;
  }
.end annotation

.method public abstract broadcastInvalidation(I[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract registerCallback(Landroidx/room/IMultiInstanceInvalidationCallback;Ljava/lang/String;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method

.method public abstract unregisterCallback(Landroidx/room/IMultiInstanceInvalidationCallback;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method
