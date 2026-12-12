.class public Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;
.super Ljava/lang/Object;
.source "Shifter2900DeviceBean.java"

.field public deviceName:Ljava/lang/String;

.field public hVersion:Ljava/lang/String;

.field public isLeft:Z

.field public sVersion:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "deviceName"
    }
  .end annotation
  .registers 3
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 10
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->isLeft:Z
  .line 11
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->sVersion:Ljava/lang/String;
  .line 12
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->hVersion:Ljava/lang/String;
  .line 15
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->deviceName:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "deviceName",
      "isLeft",
      "sVersion",
      "hVersion"
    }
  .end annotation
  .registers 5
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 19
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->deviceName:Ljava/lang/String;
  .line 20
    iput-boolean p2, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->isLeft:Z
  .line 21
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->sVersion:Ljava/lang/String;
  .line 22
    iput-object p4, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->hVersion:Ljava/lang/String;
    return-void
.end method
