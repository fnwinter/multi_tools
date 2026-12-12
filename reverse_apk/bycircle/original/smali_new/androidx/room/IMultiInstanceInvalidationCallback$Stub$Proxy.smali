.class Landroidx/room/IMultiInstanceInvalidationCallback$Stub$Proxy;
.super Ljava/lang/Object;
.implements Landroidx/room/IMultiInstanceInvalidationCallback;
.source "IMultiInstanceInvalidationCallback.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/IMultiInstanceInvalidationCallback$Stub;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Proxy"
.end annotation

.field public static sDefaultImpl:Landroidx/room/IMultiInstanceInvalidationCallback;

.field private mRemote:Landroid/os/IBinder;

.method constructor <init>(Landroid/os/IBinder;)V
  .registers 2
  .line 84
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 85
    iput-object p1, p0, Landroidx/room/IMultiInstanceInvalidationCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
  .registers 2
  .line 89
    iget-object v0, p0, Landroidx/room/IMultiInstanceInvalidationCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    return-object v0
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
  .registers 2
  .line 93
    const-string v0, "androidx.room.IMultiInstanceInvalidationCallback"
    return-object v0
.end method

.method public onInvalidation([Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L3
  .registers 6
  .line 102
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
  :L0
  .line 104
    const-string v1, "androidx.room.IMultiInstanceInvalidationCallback"
    invoke-virtual { v0, v1 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
  .line 105
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V
  .line 106
    iget-object v1, p0, Landroidx/room/IMultiInstanceInvalidationCallback$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v2, 0
    const/4 v3, 1
    invoke-interface { v1, v3, v0, v2, v3 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v1
    if-nez v1, :L2
  .line 107
    invoke-static { }, Landroidx/room/IMultiInstanceInvalidationCallback$Stub;->getDefaultImpl()Landroidx/room/IMultiInstanceInvalidationCallback;
    move-result-object v1
    if-eqz v1, :L2
  .line 108
    invoke-static { }, Landroidx/room/IMultiInstanceInvalidationCallback$Stub;->getDefaultImpl()Landroidx/room/IMultiInstanceInvalidationCallback;
    move-result-object v1
    invoke-interface { v1, p1 }, Landroidx/room/IMultiInstanceInvalidationCallback;->onInvalidation([Ljava/lang/String;)V
  :L1
  .line 113
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-void
  :L2
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-void
  :L3
    move-exception p1
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
  .line 114
    throw p1
.end method
