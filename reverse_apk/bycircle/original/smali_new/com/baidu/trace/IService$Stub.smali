.class public abstract Lcom/baidu/trace/IService$Stub;
.super Landroid/os/Binder;
.implements Lcom/baidu/trace/IService;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/IService;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Stub"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/IService$Stub$Proxy;
  }
.end annotation

.field private final static DESCRIPTOR:Ljava/lang/String; = "com.baidu.trace.IService"

.field final static TRANSACTION_getTraceStatus:I = 1

.field final static TRANSACTION_handleExtendedOperate:I = 12

.field final static TRANSACTION_handleLocalFence:I = 11

.field final static TRANSACTION_queryRealTimeLoc:I = 7

.field final static TRANSACTION_registerListener:I = 13

.field final static TRANSACTION_setCacheSize:I = 5

.field final static TRANSACTION_setInterval:I = 4

.field final static TRANSACTION_setLocTimeOffset:I = 6

.field final static TRANSACTION_setLocationMode:I = 3

.field final static TRANSACTION_setProtocolType:I = 2

.field final static TRANSACTION_startGather:I = 9

.field final static TRANSACTION_stopGather:I = 10

.field final static TRANSACTION_stopTrace:I = 8

.field final static TRANSACTION_unregisterListener:I = 14

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Landroid/os/Binder;-><init>()V
    const-string v0, "com.baidu.trace.IService"
    invoke-virtual { p0, p0, v0 }, Lcom/baidu/trace/IService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/baidu/trace/IService;
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    const-string v0, "com.baidu.trace.IService"
    invoke-interface { p0, v0 }, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;
    move-result-object v0
    if-eqz v0, :L1
    instance-of v1, v0, Lcom/baidu/trace/IService;
    if-eqz v1, :L1
    check-cast v0, Lcom/baidu/trace/IService;
    return-object v0
  :L1
    new-instance v0, Lcom/baidu/trace/IService$Stub$Proxy;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/IService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V
    return-object v0
.end method

.method public static getDefaultImpl()Lcom/baidu/trace/IService;
  .registers 1
    sget-object v0, Lcom/baidu/trace/IService$Stub$Proxy;->sDefaultImpl:Lcom/baidu/trace/IService;
    return-object v0
.end method

.method public static setDefaultImpl(Lcom/baidu/trace/IService;)Z
  .registers 2
    sget-object v0, Lcom/baidu/trace/IService$Stub$Proxy;->sDefaultImpl:Lcom/baidu/trace/IService;
    if-nez v0, :L1
    if-eqz p0, :L0
    sput-object p0, Lcom/baidu/trace/IService$Stub$Proxy;->sDefaultImpl:Lcom/baidu/trace/IService;
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
  :L1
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
  .registers 9
    const v0, 1598968902
    const/4 v1, 1
    const-string v2, "com.baidu.trace.IService"
    if-eq p1, v0, :L14
    packed-switch p1, :L15
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result p1
    return p1
  :L0
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/baidu/trace/IService$Stub;->unregisterListener()V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L1
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/trace/IListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/baidu/trace/IListener;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IService$Stub;->registerListener(Lcom/baidu/trace/IListener;)V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L2
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IService$Stub;->handleExtendedOperate(I)V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L3
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p2 }, Landroid/os/Parcel;->readLong()J
    move-result-wide v2
    invoke-virtual { p2 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p1, v2, v3, p2 }, Lcom/baidu/trace/IService$Stub;->handleLocalFence(IJLjava/lang/String;)Z
    move-result p1
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeInt(I)V
    return v1
  :L4
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/baidu/trace/IService$Stub;->stopGather()I
    move-result p1
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeInt(I)V
    return v1
  :L5
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/baidu/trace/IService$Stub;->startGather()I
    move-result p1
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeInt(I)V
    return v1
  :L6
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readLong()J
    move-result-wide v2
    invoke-virtual { p2 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v2, v3, p1 }, Lcom/baidu/trace/IService$Stub;->stopTrace(JLjava/lang/String;)V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L7
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    new-instance p1, Lcom/baidu/trace/model/TraceLocation;
    invoke-direct { p1 }, Lcom/baidu/trace/model/TraceLocation;-><init>()V
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IService$Stub;->queryRealTimeLoc(Lcom/baidu/trace/model/TraceLocation;)Z
    move-result p2
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p2 }, Landroid/os/Parcel;->writeInt(I)V
    invoke-virtual { p3, v1 }, Landroid/os/Parcel;->writeInt(I)V
    invoke-virtual { p1, p3, v1 }, Lcom/baidu/trace/model/TraceLocation;->writeToParcel(Landroid/os/Parcel;I)V
    return v1
  :L8
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IService$Stub;->setLocTimeOffset(I)Z
    move-result p1
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeInt(I)V
    return v1
  :L9
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IService$Stub;->setCacheSize(I)Z
    move-result p1
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeInt(I)V
    return v1
  :L10
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p2
    invoke-virtual { p0, p1, p2 }, Lcom/baidu/trace/IService$Stub;->setInterval(II)Z
    move-result p1
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeInt(I)V
    return v1
  :L11
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IService$Stub;->setLocationMode(I)Z
    move-result p1
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeInt(I)V
    return v1
  :L12
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IService$Stub;->setProtocolType(I)Z
    move-result p1
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeInt(I)V
    return v1
  :L13
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/baidu/trace/IService$Stub;->getTraceStatus()I
    move-result p1
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeInt(I)V
    return v1
  :L14
    invoke-virtual { p3, v2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    return v1
  :L15
  .packed-switch 1
    :L13
    :L12
    :L11
    :L10
    :L9
    :L8
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method
