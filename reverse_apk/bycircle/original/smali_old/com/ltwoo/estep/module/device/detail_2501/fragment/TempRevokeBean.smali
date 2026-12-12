.class public Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;
.super Ljava/lang/Object;
.source "TempRevokeBean.java"

.field public allFineTuningValue:Ljava/lang/String;

.field public currentGear:Ljava/lang/String;

.field public isPositive:Ljava/lang/String;

.field public singleFineTuningValue:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "currentGear",
      "singleFineTuningValue",
      "isPositive",
      "allFineTuningValue"
    }
  .end annotation
  .registers 5
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 10
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;->currentGear:Ljava/lang/String;
  .line 11
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;->singleFineTuningValue:Ljava/lang/String;
  .line 12
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;->isPositive:Ljava/lang/String;
  .line 13
    iput-object p4, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;->allFineTuningValue:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 18
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "TempRevokeBean{currentGear="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;->currentGear:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", singleFineTuningValue='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;->singleFineTuningValue:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "', isPositive="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;->isPositive:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", allFineTuningValue='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/TempRevokeBean;->allFineTuningValue:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "'}"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
