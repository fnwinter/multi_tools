.class public interface abstract Landroidx/room/IMultiInstanceInvalidationCallback;
.super Ljava/lang/Object;
.implements Landroid/os/IInterface;
.source "IMultiInstanceInvalidationCallback.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/room/IMultiInstanceInvalidationCallback$Stub;,
    Landroidx/room/IMultiInstanceInvalidationCallback$Default;
  }
.end annotation

.method public abstract onInvalidation([Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
.end method
