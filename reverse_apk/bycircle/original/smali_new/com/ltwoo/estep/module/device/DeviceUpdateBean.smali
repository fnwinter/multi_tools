.class public Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
.super Ljava/lang/Object;
.source "DeviceUpdateBean.java"

.field private childVersion:Ljava/lang/String;

.field private downUrl:Ljava/lang/String;

.field private newVersion:Ljava/lang/String;

.field private oldVersion:Ljava/lang/String;

.field private updateContent:Ljava/lang/String;

.field private updateType:I

.field private upgradeCategory:I

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "updateContent",
      "downUrl",
      "updateType",
      "oldVersion",
      "newVersion"
    }
  .end annotation
  .registers 7
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 9
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->childVersion:Ljava/lang/String;
    const/4 v0, 0
  .line 10
    iput v0, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->upgradeCategory:I
  .line 13
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->updateContent:Ljava/lang/String;
  .line 14
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->downUrl:Ljava/lang/String;
  .line 15
    iput p3, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->updateType:I
  .line 16
    iput-object p4, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->oldVersion:Ljava/lang/String;
  .line 17
    iput-object p5, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->newVersion:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "updateContent",
      "downUrl",
      "updateType",
      "oldVersion",
      "newVersion",
      "childVersion",
      "upgradeCategory"
    }
  .end annotation
  .registers 8
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 21
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->updateContent:Ljava/lang/String;
  .line 22
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->downUrl:Ljava/lang/String;
  .line 23
    iput p3, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->updateType:I
  .line 24
    iput-object p4, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->oldVersion:Ljava/lang/String;
  .line 25
    iput-object p5, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->newVersion:Ljava/lang/String;
  .line 26
    iput-object p6, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->childVersion:Ljava/lang/String;
  .line 27
    iput p7, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->upgradeCategory:I
    return-void
.end method

.method public getChildVersion()Ljava/lang/String;
  .registers 2
  .line 31
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->childVersion:Ljava/lang/String;
    return-object v0
.end method

.method public getDownUrl()Ljava/lang/String;
  .registers 2
  .line 55
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->downUrl:Ljava/lang/String;
    return-object v0
.end method

.method public getNewVersion()Ljava/lang/String;
  .registers 2
  .line 79
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->newVersion:Ljava/lang/String;
    return-object v0
.end method

.method public getOldVersion()Ljava/lang/String;
  .registers 2
  .line 71
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->oldVersion:Ljava/lang/String;
    return-object v0
.end method

.method public getUpdateContent()Ljava/lang/String;
  .registers 2
  .line 47
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->updateContent:Ljava/lang/String;
    return-object v0
.end method

.method public getUpdateType()I
  .registers 2
  .line 63
    iget v0, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->updateType:I
    return v0
.end method

.method public getUpgradeCategory()I
  .registers 2
  .line 39
    iget v0, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->upgradeCategory:I
    return v0
.end method

.method public setChildVersion(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "childVersion"
    }
  .end annotation
  .registers 2
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->childVersion:Ljava/lang/String;
    return-void
.end method

.method public setDownUrl(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "downUrl"
    }
  .end annotation
  .registers 2
  .line 59
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public setNewVersion(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "newVersion"
    }
  .end annotation
  .registers 2
  .line 83
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->newVersion:Ljava/lang/String;
    return-void
.end method

.method public setOldVersion(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "oldVersion"
    }
  .end annotation
  .registers 2
  .line 75
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->oldVersion:Ljava/lang/String;
    return-void
.end method

.method public setUpdateContent(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "updateContent"
    }
  .end annotation
  .registers 2
  .line 51
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->updateContent:Ljava/lang/String;
    return-void
.end method

.method public setUpdateType(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "updateType"
    }
  .end annotation
  .registers 2
  .line 67
    iput p1, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->updateType:I
    return-void
.end method

.method public setUpgradeCategory(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "upgradeCategory"
    }
  .end annotation
  .registers 2
  .line 43
    iput p1, p0, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;->upgradeCategory:I
    return-void
.end method
