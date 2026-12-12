.class public Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;
.super Ljava/lang/Object;
.source "ShifterBleBean.java"

.field private direction:Ljava/lang/String;

.field private id:I

.field private img:I

.field public mac:Ljava/lang/String;

.field public mechanicalStructure:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field public projectCode:Ljava/lang/String;

.field public serialNumber:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "data"
    }
  .end annotation
  .registers 7
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 13
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->mac:Ljava/lang/String;
    const/4 v0, 0
    const/4 v1, 2
  .line 22
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    const/16 v3, 16
    invoke-static { v2, v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v2
    iput v2, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->id:I
  .line 24
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    const/16 v4, 10
  .line 25
    invoke-virtual { p1, v1, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
  :L0
  .line 27
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v4
    if-ge v0, v4, :L1
    add-int/lit8 v4, v0, 2
  .line 28
    invoke-virtual { v1, v0, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
  .line 29
    invoke-static { v0, v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v0
    int-to-char v0, v0
  .line 30
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move v0, v4
    goto :L0
  :L1
  .line 32
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->projectCode:Ljava/lang/String;
    const/16 v0, 12
    const/16 v1, 14
  .line 33
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v0
    int-to-char v0, v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(C)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->mechanicalStructure:Ljava/lang/String;
    const/16 v0, 26
  .line 34
    invoke-virtual { p1, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->serialNumber:Ljava/lang/String;
    return-void
.end method

.method public getDirection()Ljava/lang/String;
  .registers 4
  .line 50
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->mechanicalStructure:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/4 v2, -1
    sparse-switch v1, :L11
    goto :L6
  :L0
    const-string v1, "R"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    goto :L6
  :L1
    const/4 v2, 2
    goto :L6
  :L2
    const-string v1, "L"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    goto :L6
  :L3
    const/4 v2, 1
    goto :L6
  :L4
    const-string v1, "0"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
    goto :L6
  :L5
    const/4 v2, 0
  :L6
    packed-switch v2, :L12
    goto :L10
  :L7
  .line 55
    const-string/jumbo v0, "\u53f3\u8fb9"
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->direction:Ljava/lang/String;
    goto :L10
  :L8
  .line 58
    const-string/jumbo v0, "\u5de6\u8fb9"
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->direction:Ljava/lang/String;
    goto :L10
  :L9
  .line 52
    const-string/jumbo v0, "\u672a\u5b9a\u4e49"
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->direction:Ljava/lang/String;
  :L10
  .line 61
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->direction:Ljava/lang/String;
    return-object v0
  :L11
  .sparse-switch
    48 -> :L4
    76 -> :L2
    82 -> :L0
  .end sparse-switch
  :L12
  .packed-switch 0
    :L9
    :L8
    :L7
  .end packed-switch
.end method

.method public getId()I
  .registers 2
  .line 38
    iget v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->id:I
    return v0
.end method

.method public getImg()I
  .registers 3
  .line 81
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->projectCode:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    const-string v1, "2101"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    const-string v1, "2300"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 89
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_shifter_m_1:I
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->img:I
    goto :L2
  :L0
  .line 86
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_tt_r_2:I
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->img:I
    goto :L2
  :L1
  .line 83
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_shifter_m_2:I
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->img:I
  :L2
  .line 92
    iget v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->img:I
    return v0
.end method

.method public getMac()Ljava/lang/String;
  .registers 2
  .line 42
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->mac:Ljava/lang/String;
    return-object v0
.end method

.method public getName()Ljava/lang/String;
  .registers 4
  .line 65
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->projectCode:Ljava/lang/String;
    const/4 v1, 0
    const/4 v2, 2
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    const-string v1, "21"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    const-string v1, "23"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 73
    const-string/jumbo v0, "\u624b\u53d8"
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->name:Ljava/lang/String;
    goto :L2
  :L0
  .line 70
    const-string/jumbo v0, "\u63a7\u5236\u5668"
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->name:Ljava/lang/String;
    goto :L2
  :L1
  .line 67
    const-string/jumbo v0, "\u6307\u62e8"
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->name:Ljava/lang/String;
  :L2
  .line 76
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->name:Ljava/lang/String;
    return-object v0
.end method

.method public setMac(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mac"
    }
  .end annotation
  .registers 2
  .line 46
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2503/ShifterBleBean;->mac:Ljava/lang/String;
    return-void
.end method
