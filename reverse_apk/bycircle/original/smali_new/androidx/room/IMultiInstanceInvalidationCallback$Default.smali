.class public Landroidx/room/IMultiInstanceInvalidationCallback$Default;
.super Ljava/lang/Object;
.implements Landroidx/room/IMultiInstanceInvalidationCallback;
.source "IMultiInstanceInvalidationCallback.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/IMultiInstanceInvalidationCallback;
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

.method public onInvalidation([Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    return-void
.end method
