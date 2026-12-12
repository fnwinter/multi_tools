.class public Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;
.super Ljava/lang/Object;
.source "Shifter2900DeviceBean.java"

.field public deviceName:Ljava/lang/String;

.field public hVersion:Ljava/lang/String;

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
  .line 13
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 10
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->sVersion:Ljava/lang/String;
  .line 11
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->hVersion:Ljava/lang/String;
  .line 14
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->deviceName:Ljava/lang/String;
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
      "deviceName",
      "sVersion",
      "hVersion"
    }
  .end annotation
  .registers 4
  .line 17
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 18
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->deviceName:Ljava/lang/String;
  .line 19
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->sVersion:Ljava/lang/String;
  .line 20
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2900/Shifter2900DeviceBean;->hVersion:Ljava/lang/String;
    return-void
.end method
