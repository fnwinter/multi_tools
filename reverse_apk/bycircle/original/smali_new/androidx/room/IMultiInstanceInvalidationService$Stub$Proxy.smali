.class Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;
.super Ljava/lang/Object;
.implements Landroidx/room/IMultiInstanceInvalidationService;
.source "IMultiInstanceInvalidationService.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/IMultiInstanceInvalidationService$Stub;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "Proxy"
.end annotation

.field public static sDefaultImpl:Landroidx/room/IMultiInstanceInvalidationService;

.field private mRemote:Landroid/os/IBinder;

.method constructor <init>(Landroid/os/IBinder;)V
  .registers 2
  .line 138
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 139
    iput-object p1, p0, Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
  .registers 2
  .line 143
    iget-object v0, p0, Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    return-object v0
.end method

.method public broadcastInvalidation(I[Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L3
  .registers 8
  .line 220
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
  :L0
  .line 222
    const-string v1, "androidx.room.IMultiInstanceInvalidationService"
    invoke-virtual { v0, v1 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
  .line 223
    invoke-virtual { v0, p1 }, Landroid/os/Parcel;->writeInt(I)V
  .line 224
    invoke-virtual { v0, p2 }, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V
  .line 225
    iget-object v1, p0, Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 3
    invoke-interface { v1, v4, v0, v2, v3 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v1
    if-nez v1, :L2
  .line 226
    invoke-static { }, Landroidx/room/IMultiInstanceInvalidationService$Stub;->getDefaultImpl()Landroidx/room/IMultiInstanceInvalidationService;
    move-result-object v1
    if-eqz v1, :L2
  .line 227
    invoke-static { }, Landroidx/room/IMultiInstanceInvalidationService$Stub;->getDefaultImpl()Landroidx/room/IMultiInstanceInvalidationService;
    move-result-object v1
    invoke-interface { v1, p1, p2 }, Landroidx/room/IMultiInstanceInvalidationService;->broadcastInvalidation(I[Ljava/lang/String;)V
  :L1
  .line 232
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-void
  :L2
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-void
  :L3
    move-exception p1
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
  .line 233
    throw p1
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
  .registers 2
  .line 147
    const-string v0, "androidx.room.IMultiInstanceInvalidationService"
    return-object v0
.end method

.method public registerCallback(Landroidx/room/IMultiInstanceInvalidationCallback;Ljava/lang/String;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L6
  .catchall { :L4 .. :L5 } :L6
  .registers 8
  .line 159
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
  .line 160
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
  .line 163
    const-string v2, "androidx.room.IMultiInstanceInvalidationService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    if-eqz p1, :L1
  .line 164
    invoke-interface { p1 }, Landroidx/room/IMultiInstanceInvalidationCallback;->asBinder()Landroid/os/IBinder;
    move-result-object v2
    goto :L2
  :L1
    const/4 v2, 0
  :L2
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V
  .line 165
    invoke-virtual { v0, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
  .line 166
    iget-object v2, p0, Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 1
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L4
  .line 167
    invoke-static { }, Landroidx/room/IMultiInstanceInvalidationService$Stub;->getDefaultImpl()Landroidx/room/IMultiInstanceInvalidationService;
    move-result-object v2
    if-eqz v2, :L4
  .line 168
    invoke-static { }, Landroidx/room/IMultiInstanceInvalidationService$Stub;->getDefaultImpl()Landroidx/room/IMultiInstanceInvalidationService;
    move-result-object v2
    invoke-interface { v2, p1, p2 }, Landroidx/room/IMultiInstanceInvalidationService;->registerCallback(Landroidx/room/IMultiInstanceInvalidationCallback;Ljava/lang/String;)I
    move-result p1
  :L3
  .line 174
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
  .line 175
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return p1
  :L4
  .line 170
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
  .line 171
    invoke-virtual { v1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
  :L5
    goto :L3
  :L6
    move-exception p1
  .line 174
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
  .line 175
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
  .line 176
    throw p1
.end method

.method public unregisterCallback(Landroidx/room/IMultiInstanceInvalidationCallback;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L6
  .catchall { :L4 .. :L5 } :L6
  .registers 8
  .line 190
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
  .line 191
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v1
  :L0
  .line 193
    const-string v2, "androidx.room.IMultiInstanceInvalidationService"
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V
    if-eqz p1, :L1
  .line 194
    invoke-interface { p1 }, Landroidx/room/IMultiInstanceInvalidationCallback;->asBinder()Landroid/os/IBinder;
    move-result-object v2
    goto :L2
  :L1
    const/4 v2, 0
  :L2
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V
  .line 195
    invoke-virtual { v0, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 196
    iget-object v2, p0, Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;->mRemote:Landroid/os/IBinder;
    const/4 v3, 2
    const/4 v4, 0
    invoke-interface { v2, v3, v0, v1, v4 }, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result v2
    if-nez v2, :L4
  .line 197
    invoke-static { }, Landroidx/room/IMultiInstanceInvalidationService$Stub;->getDefaultImpl()Landroidx/room/IMultiInstanceInvalidationService;
    move-result-object v2
    if-eqz v2, :L4
  .line 198
    invoke-static { }, Landroidx/room/IMultiInstanceInvalidationService$Stub;->getDefaultImpl()Landroidx/room/IMultiInstanceInvalidationService;
    move-result-object v2
    invoke-interface { v2, p1, p2 }, Landroidx/room/IMultiInstanceInvalidationService;->unregisterCallback(Landroidx/room/IMultiInstanceInvalidationCallback;I)V
  :L3
  .line 204
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
  .line 205
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-void
  :L4
  .line 201
    invoke-virtual { v1 }, Landroid/os/Parcel;->readException()V
  :L5
    goto :L3
  :L6
    move-exception p1
  .line 204
    invoke-virtual { v1 }, Landroid/os/Parcel;->recycle()V
  .line 205
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
  .line 206
    throw p1
.end method
