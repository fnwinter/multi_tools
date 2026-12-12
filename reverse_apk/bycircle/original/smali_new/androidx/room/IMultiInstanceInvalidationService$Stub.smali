.class public abstract Landroidx/room/IMultiInstanceInvalidationService$Stub;
.super Landroid/os/Binder;
.implements Landroidx/room/IMultiInstanceInvalidationService;
.source "IMultiInstanceInvalidationService.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/IMultiInstanceInvalidationService;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Stub"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;
  }
.end annotation

.field private final static DESCRIPTOR:Ljava/lang/String; = "androidx.room.IMultiInstanceInvalidationService"

.field final static TRANSACTION_broadcastInvalidation:I = 3

.field final static TRANSACTION_registerCallback:I = 1

.field final static TRANSACTION_unregisterCallback:I = 2

.method public constructor <init>()V
  .registers 2
  .line 63
    invoke-direct { p0 }, Landroid/os/Binder;-><init>()V
  .line 64
    const-string v0, "androidx.room.IMultiInstanceInvalidationService"
    invoke-virtual { p0, p0, v0 }, Landroidx/room/IMultiInstanceInvalidationService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroidx/room/IMultiInstanceInvalidationService;
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 75
    const-string v0, "androidx.room.IMultiInstanceInvalidationService"
    invoke-interface { p0, v0 }, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;
    move-result-object v0
    if-eqz v0, :L1
  .line 76
    instance-of v1, v0, Landroidx/room/IMultiInstanceInvalidationService;
    if-eqz v1, :L1
  .line 77
    check-cast v0, Landroidx/room/IMultiInstanceInvalidationService;
    return-object v0
  :L1
  .line 79
    new-instance v0, Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;
    invoke-direct { v0, p0 }, Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V
    return-object v0
.end method

.method public static getDefaultImpl()Landroidx/room/IMultiInstanceInvalidationService;
  .registers 1
  .line 254
    sget-object v0, Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;->sDefaultImpl:Landroidx/room/IMultiInstanceInvalidationService;
    return-object v0
.end method

.method public static setDefaultImpl(Landroidx/room/IMultiInstanceInvalidationService;)Z
  .registers 2
  .line 244
    sget-object v0, Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;->sDefaultImpl:Landroidx/room/IMultiInstanceInvalidationService;
    if-nez v0, :L1
    if-eqz p0, :L0
  .line 248
    sput-object p0, Landroidx/room/IMultiInstanceInvalidationService$Stub$Proxy;->sDefaultImpl:Landroidx/room/IMultiInstanceInvalidationService;
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
  :L1
  .line 245
    new-instance p0, Ljava/lang/IllegalStateException;
    const-string v0, "setDefaultImpl() called twice"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public asBinder()Landroid/os/IBinder;
  .registers 1
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 8
    const/4 v0, 1
  .line 88
    const-string v1, "androidx.room.IMultiInstanceInvalidationService"
    if-eq p1, v0, :L3
    const/4 v2, 2
    if-eq p1, v2, :L2
    const/4 v2, 3
    if-eq p1, v2, :L1
    const v2, 1598968902
    if-eq p1, v2, :L0
  .line 130
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result p1
    return p1
  :L0
  .line 92
    invoke-virtual { p3, v1 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    return v0
  :L1
  .line 120
    invoke-virtual { p2, v1 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
  .line 122
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
  .line 124
    invoke-virtual { p2 }, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;
    move-result-object p2
  .line 125
    invoke-virtual { p0, p1, p2 }, Landroidx/room/IMultiInstanceInvalidationService$Stub;->broadcastInvalidation(I[Ljava/lang/String;)V
    return v0
  :L2
  .line 109
    invoke-virtual { p2, v1 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
  .line 111
    invoke-virtual { p2 }, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;
    move-result-object p1
    invoke-static { p1 }, Landroidx/room/IMultiInstanceInvalidationCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroidx/room/IMultiInstanceInvalidationCallback;
    move-result-object p1
  .line 113
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p2
  .line 114
    invoke-virtual { p0, p1, p2 }, Landroidx/room/IMultiInstanceInvalidationService$Stub;->unregisterCallback(Landroidx/room/IMultiInstanceInvalidationCallback;I)V
  .line 115
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v0
  :L3
  .line 97
    invoke-virtual { p2, v1 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
  .line 99
    invoke-virtual { p2 }, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;
    move-result-object p1
    invoke-static { p1 }, Landroidx/room/IMultiInstanceInvalidationCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroidx/room/IMultiInstanceInvalidationCallback;
    move-result-object p1
  .line 101
    invoke-virtual { p2 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object p2
  .line 102
    invoke-virtual { p0, p1, p2 }, Landroidx/room/IMultiInstanceInvalidationService$Stub;->registerCallback(Landroidx/room/IMultiInstanceInvalidationCallback;Ljava/lang/String;)I
    move-result p1
  .line 103
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
  .line 104
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeInt(I)V
    return v0
.end method
