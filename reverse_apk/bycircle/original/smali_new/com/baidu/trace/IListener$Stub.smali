.class public abstract Lcom/baidu/trace/IListener$Stub;
.super Landroid/os/Binder;
.implements Lcom/baidu/trace/IListener;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/IListener;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Stub"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/IListener$Stub$Proxy;
  }
.end annotation

.field private final static DESCRIPTOR:Ljava/lang/String; = "com.baidu.trace.IListener"

.field final static TRANSACTION_extendedOperationCallback:I = 7

.field final static TRANSACTION_gatherAttribute:I = 5

.field final static TRANSACTION_pushCallback:I = 6

.field final static TRANSACTION_startGatherCallback:I = 3

.field final static TRANSACTION_startTraceCallback:I = 1

.field final static TRANSACTION_stopGatherCallback:I = 4

.field final static TRANSACTION_stopTraceCallback:I = 2

.field final static TRANSACTION_uploadCallback:I = 8

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Landroid/os/Binder;-><init>()V
    const-string v0, "com.baidu.trace.IListener"
    invoke-virtual { p0, p0, v0 }, Lcom/baidu/trace/IListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/baidu/trace/IListener;
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    const-string v0, "com.baidu.trace.IListener"
    invoke-interface { p0, v0 }, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;
    move-result-object v0
    if-eqz v0, :L1
    instance-of v1, v0, Lcom/baidu/trace/IListener;
    if-eqz v1, :L1
    check-cast v0, Lcom/baidu/trace/IListener;
    return-object v0
  :L1
    new-instance v0, Lcom/baidu/trace/IListener$Stub$Proxy;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/IListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V
    return-object v0
.end method

.method public static getDefaultImpl()Lcom/baidu/trace/IListener;
  .registers 1
    sget-object v0, Lcom/baidu/trace/IListener$Stub$Proxy;->sDefaultImpl:Lcom/baidu/trace/IListener;
    return-object v0
.end method

.method public static setDefaultImpl(Lcom/baidu/trace/IListener;)Z
  .registers 2
    sget-object v0, Lcom/baidu/trace/IListener$Stub$Proxy;->sDefaultImpl:Lcom/baidu/trace/IListener;
    if-nez v0, :L0
    if-eqz p0, :L0
    sput-object p0, Lcom/baidu/trace/IListener$Stub$Proxy;->sDefaultImpl:Lcom/baidu/trace/IListener;
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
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
    const v0, 1598968902
    const/4 v1, 1
    const-string v2, "com.baidu.trace.IListener"
    if-eq p1, v0, :L8
    packed-switch p1, :L9
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    move-result p1
    return p1
  :L0
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p4
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p2
    invoke-virtual { p0, p1, p4, p2 }, Lcom/baidu/trace/IListener$Stub;->uploadCallback(III)V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L1
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p2 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Lcom/baidu/trace/IListener$Stub;->extendedOperationCallback(ILjava/lang/String;)V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L2
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readByte()B
    move-result p1
    invoke-virtual { p2 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p0, p1, p2 }, Lcom/baidu/trace/IListener$Stub;->pushCallback(BLjava/lang/String;)V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L3
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readLong()J
    move-result-wide p1
    invoke-virtual { p0, p1, p2 }, Lcom/baidu/trace/IListener$Stub;->gatherAttribute(J)Ljava/util/Map;
    move-result-object p1
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    invoke-virtual { p3, p1 }, Landroid/os/Parcel;->writeMap(Ljava/util/Map;)V
    return v1
  :L4
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IListener$Stub;->stopGatherCallback(I)V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L5
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IListener$Stub;->startGatherCallback(I)V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L6
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IListener$Stub;->stopTraceCallback(I)V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L7
    invoke-virtual { p2, v2 }, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V
    invoke-virtual { p2 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/IListener$Stub;->startTraceCallback(I)V
    invoke-virtual { p3 }, Landroid/os/Parcel;->writeNoException()V
    return v1
  :L8
    invoke-virtual { p3, v2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    return v1
  :L9
  .packed-switch 1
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
