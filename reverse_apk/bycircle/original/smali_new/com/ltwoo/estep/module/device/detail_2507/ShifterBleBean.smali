.class public Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
.super Ljava/lang/Object;
.source "ShifterBleBean.java"

.field public BAT_VOL:Ljava/lang/String;

.field public FORM:Ljava/lang/String;

.field public HW_VER:Ljava/lang/String;

.field public ITEM:I

.field public SERIES:Ljava/lang/String;

.field public SW_VER:Ljava/lang/String;

.field public TYPE:Ljava/lang/String;

.field public UUID:Ljava/lang/String;

.field public direction:Ljava/lang/String;

.field public img:I

.method public constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "json"
    }
  .end annotation
  .registers 4
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
    invoke-static { p1, v0 }, Lcom/blankj/utilcode/util/GsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
  .line 37
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->UUID:Ljava/lang/String;
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->UUID:Ljava/lang/String;
  .line 40
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->UUID:Ljava/lang/String;
    const-string v1, "null"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 43
    iget v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->ITEM:I
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->ITEM:I
  .line 44
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->TYPE:Ljava/lang/String;
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->TYPE:Ljava/lang/String;
  .line 45
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->FORM:Ljava/lang/String;
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->FORM:Ljava/lang/String;
  .line 46
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->SERIES:Ljava/lang/String;
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->SERIES:Ljava/lang/String;
  .line 47
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->HW_VER:Ljava/lang/String;
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->HW_VER:Ljava/lang/String;
  .line 48
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->SW_VER:Ljava/lang/String;
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->SW_VER:Ljava/lang/String;
  .line 49
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->BAT_VOL:Ljava/lang/String;
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->BAT_VOL:Ljava/lang/String;
  .line 50
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->getDirection()V
    return-void
.end method

.method public getDirection()V
  .registers 4
  .line 55
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->HW_VER:Ljava/lang/String;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(C)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->direction:Ljava/lang/String;
  .line 56
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->HW_VER:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    const/16 v2, 76
    if-ne v0, v2, :L0
  .line 57
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_shifter_l:I
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->img:I
    return-void
  :L0
  .line 58
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->HW_VER:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    const/16 v1, 82
    if-ne v0, v1, :L1
  .line 59
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_shifter_r:I
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->img:I
  :L1
    return-void
.end method
