.class public Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable;
.source "TempGearBean.java"

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;",
      ">;"
    }
  .end annotation
.end field

.field public currentGear:Ljava/lang/String;

.field public hexValue:Ljava/lang/String;

.field public singleFineTuningValue:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .line 31
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean$1;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean$1;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->CREATOR:Landroid/os/Parcelable$Creator;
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
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 26
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->currentGear:Ljava/lang/String;
  .line 27
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->singleFineTuningValue:Ljava/lang/String;
  .line 28
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->hexValue:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "currentGear",
      "singleFineTuningValue"
    }
  .end annotation
  .registers 3
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 15
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->currentGear:Ljava/lang/String;
  .line 16
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->singleFineTuningValue:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "currentGear",
      "singleFineTuningValue",
      "hexValue"
    }
  .end annotation
  .registers 4
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 20
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->currentGear:Ljava/lang/String;
  .line 21
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->singleFineTuningValue:Ljava/lang/String;
  .line 22
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->hexValue:Ljava/lang/String;
    return-void
.end method

.method public describeContents()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 57
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "TempGearBean{currentGear='"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->currentGear:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "', singleFineTuningValue='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->singleFineTuningValue:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "', hexValue='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->hexValue:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "'}"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "parcel",
      "i"
    }
  .end annotation
  .registers 3
  .line 50
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->currentGear:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
  .line 51
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->singleFineTuningValue:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
  .line 52
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->hexValue:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    return-void
.end method
