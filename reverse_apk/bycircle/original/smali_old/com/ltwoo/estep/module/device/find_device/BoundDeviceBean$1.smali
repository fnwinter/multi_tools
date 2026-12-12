.class Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean$1;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable$Creator;
.source "BoundDeviceBean.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Landroid/os/Parcelable$Creator<",
    "Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createFromParcel(Landroid/os/Parcel;)Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "in"
    }
  .end annotation
  .registers 3
  .line 30
    new-instance v0, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;-><init>(Landroid/os/Parcel;)V
    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "in"
    }
  .end annotation
  .registers 2
  .line 27
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean$1;->createFromParcel(Landroid/os/Parcel;)Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;
    move-result-object p1
    return-object p1
.end method

.method public newArray(I)[Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "size"
    }
  .end annotation
  .registers 2
  .line 35
    new-array p1, p1, [Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;
    return-object p1
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "size"
    }
  .end annotation
  .registers 2
  .line 27
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean$1;->newArray(I)[Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;
    move-result-object p1
    return-object p1
.end method
