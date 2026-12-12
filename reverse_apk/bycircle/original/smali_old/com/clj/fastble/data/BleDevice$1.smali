.class final Lcom/clj/fastble/data/BleDevice$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "BleDevice.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/clj/fastble/data/BleDevice;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/clj/fastble/data/BleDevice;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 47
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/clj/fastble/data/BleDevice;
  .registers 3
  .line 50
    new-instance v0, Lcom/clj/fastble/data/BleDevice;
    invoke-direct { v0, p1 }, Lcom/clj/fastble/data/BleDevice;-><init>(Landroid/os/Parcel;)V
    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/data/BleDevice$1;->createFromParcel(Landroid/os/Parcel;)Lcom/clj/fastble/data/BleDevice;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/clj/fastble/data/BleDevice;
  .registers 2
  .line 55
    new-array p1, p1, [Lcom/clj/fastble/data/BleDevice;
    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .registers 2
  .line 47
    invoke-virtual { p0, p1 }, Lcom/clj/fastble/data/BleDevice$1;->newArray(I)[Lcom/clj/fastble/data/BleDevice;
    move-result-object p1
    return-object p1
.end method
