.class public abstract Landroidx/room/IMultiInstanceInvalidationCallback$Stub;
.super Landroid/os/Binder;
.implements Landroidx/room/IMultiInstanceInvalidationCallback;
.source "IMultiInstanceInvalidationCallback.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/room/IMultiInstanceInvalidationCallback;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Stub"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/room/IMultiInstanceInvalidationCallback$Stub$Proxy;
  }
.end annotation

.field private final static DESCRIPTOR:Ljava/lang/String; = "androidx.room.IMultiInstanceInvalidationCallback"

.field final static TRANSACTION_onInvalidation:I = 1

.method public constructor <init>()V
  .registers 2
  .line 34
    invoke-direct { p0 }, Landroid/os/Binder;-><init>()V
  .line 35
    const-string v0, "androidx.room.IMultiInstanceInvalidationCallback"
    invoke-virtual { p0, p0, v0 }, Landroidx/room/IMultiInstanceInvalidationCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroidx/room/IMultiInstanceInvalidationCallback;
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 46
    const-string v0, "androidx.room.IMultiInstanceInvalidationCallback"
    invoke-interface { p0, v0 }, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;
    move-result-object v0
    if-eqz v0, :L1
  .line 47
    instance-of v1, v0, Landroidx/room/IMultiInstanceInvalidationCallback;
    if-eqz v1, :L1
  .line 48
    check-cast v0, Landroidx/room/IMultiInstanceInvalidationCallback;
    return-object v0
  :L1
  .line 50
    new-instance v0, Landroidx/room/IMultiInstanceInvalidationCallback$Stub$Proxy;
    invoke-direct { v0, p0 }, Landroidx/room/IMultiInstanceInvalidationCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V
    return-object v0
.end method

.method public static getDefaultImpl()Landroidx/room/IMultiInstanceInvalidationCallback;
  .registers 1
  .line 133
    sget-object v0, Landroidx/room/IMultiInstanceInvalidationCallback$Stub$Proxy;->sDefaultImpl:Landroidx/room/IMultiInstanceInvalidationCallback;
    return-object v0
.end method

.method public static setDefaultImpl(Landroidx/room/IMultiInstanceInvalidationCallback;)Z
  .registers 2
  .line 123
    sget-object v0, Landroidx/room/IMultiInstanceInvalidationCallback$Stub$Proxy;->sDefaultImpl:Landroidx/room/IMultiInstanceInvalidationCallback;
    if-nez v0, :L1
    if-eqz p0, :L0
  .line 127
    sput-object p0, Landroidx/room/IMultiInstanceInvalidationCallback$Stub$Proxy;->sDefaultImpl:Landroidx/room/IMultiInstanceInvalidationCallback;
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
  :L1
  .line 124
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
  .line 59
    const-string v1, "androidx.room.IMultiInstanceInvalidationCallback"
    if-eq p1, v0, :L1
    const v2, 1598968902
    if-eq p1, v2, :L0
  .line 76
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result p1
    return p1
  :L0
  .line 63
    invoke-virtual { p3, v1 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    return v0
  :L1
  .line 68
    invoke-virtual { p2, v1 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
  .line 70
    invoke-virtual { p2 }, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;
    move-result-object p1
  .line 71
    invoke-virtual { p0, p1 }, Landroidx/room/IMultiInstanceInvalidationCallback$Stub;->onInvalidation([Ljava/lang/String;)V
    return v0
.end method
