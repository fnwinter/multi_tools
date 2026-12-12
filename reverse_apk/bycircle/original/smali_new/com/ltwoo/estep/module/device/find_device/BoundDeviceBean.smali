.class public Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable;
.source "BoundDeviceBean.java"

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;",
      ">;"
    }
  .end annotation
.end field

.field public remarkName:Ljava/lang/String;

.field public snNumber:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .line 27
    new-instance v0, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean$1;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean$1;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "in"
    }
  .end annotation
  .registers 3
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;->snNumber:Ljava/lang/String;
  .line 24
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;->remarkName:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "snNumber",
      "remarkName"
    }
  .end annotation
  .registers 3
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;->snNumber:Ljava/lang/String;
  .line 19
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;->remarkName:Ljava/lang/String;
    return-void
.end method

.method public describeContents()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dest",
      "flags"
    }
  .end annotation
  .registers 3
  .line 46
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;->snNumber:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
  .line 47
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;->remarkName:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    return-void
.end method
