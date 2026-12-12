.class public Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;
.super Ljava/lang/Object;
.source "ShifterBtnBean.java"

.field public BTN1:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public BTN2:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field public ITEM:I

.field public UUID:Ljava/lang/String;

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
  .line 18
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 25
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;
    invoke-static { p1, v0 }, Lcom/blankj/utilcode/util/GsonUtils;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;
  .line 26
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->UUID:Ljava/lang/String;
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->UUID:Ljava/lang/String;
  .line 29
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->UUID:Ljava/lang/String;
    const-string v1, "null"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 32
    iget v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->ITEM:I
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->ITEM:I
  .line 33
    iget-object v0, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->BTN1:Ljava/util/List;
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->BTN1:Ljava/util/List;
  .line 34
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->BTN2:Ljava/util/List;
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBtnBean;->BTN2:Ljava/util/List;
    return-void
.end method
