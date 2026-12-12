.class final Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$2$1$onBind$1$2$1;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/functions/Consumer;
.source "DeviceManage2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$2$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;",
    "Lio/reactivex/rxjava3/functions/Consumer;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$2$1$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic accept(Ljava/lang/Object;)V
  .registers 2
  .line 138
    check-cast p1, Ljava/util/List;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$2$1$onBind$1$2$1;->accept(Ljava/util/List;)V
    return-void
.end method

.method public final accept(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/main/GearDataListBean$DataBean;",
      ">;)V"
    }
  .end annotation
  .registers 9
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 139
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    const-string v0, "FineTuningModeActivity"
    if-eqz p1, :L0
  .line 140
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object p1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_52440040BF()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const/4 v5, 6
    const/4 v6, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-static/range { v1 .. v6 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 141
    const-string/jumbo p1, "\u7528\u786c\u4ef6\u7684\u6062\u590d\u9ed8\u8ba4"
    invoke-static { v0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    goto :L1
  :L0
  .line 143
    const-string/jumbo p1, "\u7528\u670d\u52a1\u5668\u7684\u6062\u590d\u9ed8\u8ba4"
    invoke-static { v0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 144
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2601/event/DefaultGearDistanceEvent;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2601/event/DefaultGearDistanceEvent;-><init>()V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  :L1
  .line 146
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$2$1$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->finish()V
    return-void
.end method
