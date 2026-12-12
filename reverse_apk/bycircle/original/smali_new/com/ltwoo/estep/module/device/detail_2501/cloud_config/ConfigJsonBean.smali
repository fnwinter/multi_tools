.class public final Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
.super Ljava/lang/Object;
.source "ConfigJsonBean.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0011\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001c\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001c\u0010\u0010\u001a\u0004\u0018\u00010\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\r\"\u0004\u0008\u0012\u0010\u000fR\u001c\u0010\u0013\u001a\u0004\u0018\u00010\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\r\"\u0004\u0008\u0015\u0010\u000fR\u001a\u0010\u0016\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0017\u0010\u0007\"\u0004\u0008\u0018\u0010\tR\u001a\u0010\u0019\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u0007\"\u0004\u0008\u001b\u0010\t\u00a8\u0006\u001c"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
    "",
    "<init>",
    "()V",
    "id",
    "",
    "getId",
    "()I",
    "setId",
    "(I)V",
    "name",
    "",
    "getName",
    "()Ljava/lang/String;",
    "setName",
    "(Ljava/lang/String;)V",
    "snNumber",
    "getSnNumber",
    "setSnNumber",
    "jsonValue",
    "getJsonValue",
    "setJsonValue",
    "selectedFlag",
    "getSelectedFlag",
    "setSelectedFlag",
    "officialFlag",
    "getOfficialFlag",
    "setOfficialFlag",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field private id:I

.field private jsonValue:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private officialFlag:I

.field private selectedFlag:I

.field private snNumber:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final getId()I
  .registers 2
  .line 6
    iget v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->id:I
    return v0
.end method

.method public final getJsonValue()Ljava/lang/String;
  .registers 2
  .line 12
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->jsonValue:Ljava/lang/String;
    return-object v0
.end method

.method public final getName()Ljava/lang/String;
  .registers 2
  .line 8
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->name:Ljava/lang/String;
    return-object v0
.end method

.method public final getOfficialFlag()I
  .registers 2
  .line 16
    iget v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->officialFlag:I
    return v0
.end method

.method public final getSelectedFlag()I
  .registers 2
  .line 14
    iget v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->selectedFlag:I
    return v0
.end method

.method public final getSnNumber()Ljava/lang/String;
  .registers 2
  .line 10
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->snNumber:Ljava/lang/String;
    return-object v0
.end method

.method public final setId(I)V
  .registers 2
  .line 6
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->id:I
    return-void
.end method

.method public final setJsonValue(Ljava/lang/String;)V
  .registers 2
  .line 12
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->jsonValue:Ljava/lang/String;
    return-void
.end method

.method public final setName(Ljava/lang/String;)V
  .registers 2
  .line 8
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->name:Ljava/lang/String;
    return-void
.end method

.method public final setOfficialFlag(I)V
  .registers 2
  .line 16
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->officialFlag:I
    return-void
.end method

.method public final setSelectedFlag(I)V
  .registers 2
  .line 14
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->selectedFlag:I
    return-void
.end method

.method public final setSnNumber(Ljava/lang/String;)V
  .registers 2
  .line 10
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->snNumber:Ljava/lang/String;
    return-void
.end method
