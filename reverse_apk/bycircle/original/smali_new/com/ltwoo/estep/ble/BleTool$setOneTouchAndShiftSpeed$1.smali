.class public final Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1;
.super Lcom/clj/fastble/callback/BleWriteCallback;
.source "BleTool.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/ble/BleTool;->setOneTouchAndShiftSpeed(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;Lkotlin/jvm/functions/Function0;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\u0012\u0010\t\u001a\u00020\u00032\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1",
    "Lcom/clj/fastble/callback/BleWriteCallback;",
    "onWriteSuccess",
    "",
    "current",
    "",
    "total",
    "justWrite",
    "",
    "onWriteFailure",
    "exception",
    "Lcom/clj/fastble/exception/BleException;",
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

.field final synthetic $config:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;

.field final synthetic $onSuccess:Lkotlin/jvm/functions/Function0;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function0<",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;Lkotlin/jvm/functions/Function0;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
      "Lkotlin/jvm/functions/Function0<",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1;->$config:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    iput-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1;->$onSuccess:Lkotlin/jvm/functions/Function0;
  .line 303
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleWriteCallback;-><init>()V
    return-void
.end method

.method public onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
    return-void
.end method

.method public onWriteSuccess(II[B)V
  .registers 10
  .line 306
    new-instance p1, Lorg/json/JSONObject;
    iget-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1;->$config:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    if-eqz p2, :L0
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object p2
    goto :L1
  :L0
    const/4 p2, 0
  :L1
    invoke-direct { p1, p2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 307
    const-string p2, "gearProtect"
    invoke-virtual { p1, p2 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L2
    const-string p1, "01"
    goto :L3
  :L2
    const-string p1, "00"
  :L3
  .line 308
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p2
    new-instance p3, Ljava/lang/StringBuilder;
    invoke-direct { p3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, "1201"
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 309
    new-instance p1, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1$onWriteSuccess$1;
    iget-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1;->$config:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    iget-object p3, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1;->$onSuccess:Lkotlin/jvm/functions/Function0;
    invoke-direct { p1, p2, p3 }, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1$onWriteSuccess$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;Lkotlin/jvm/functions/Function0;)V
    move-object v2, p1
    check-cast v2, Lcom/clj/fastble/callback/BleWriteCallback;
    const/4 v4, 4
    const/4 v5, 0
    const/4 v3, 0
  .line 308
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method
