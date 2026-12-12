.class final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
    "Lkotlin/jvm/functions/Function2<",
    "Lkotlinx/coroutines/CoroutineScope;",
    "Lkotlin/coroutines/Continuation<",
    "-",
    "Lkotlin/Unit;",
    ">;",
    "Ljava/lang/Object;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
  }
  d2 = {
    "<anonymous>",
    "",
    "Lkotlinx/coroutines/CoroutineScope;"
  }
  k = 3
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation
.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
  c = "com.ltwoo.estep.module.device.detail_2501.manage.DeviceManage2501Activity$setSpeed$1$onBind$1$2$1"
  f = "DeviceManage2501Activity.kt"
  i = {
    0
  }
  l = {
    835
  }
  m = "invokeSuspend"
  n = {
    "command"
  }
  nl = {
    838
  }
  s = {
    "L$0"
  }
  v = 2
.end annotation

.field final synthetic $choiceGear:I

.field final synthetic $dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.field final synthetic $value:Ljava/lang/String;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method constructor <init>(ILjava/lang/String;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/String;",
      "Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;",
      ">;)V"
    }
  .end annotation
  .registers 6
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$choiceGear:I
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$value:Ljava/lang/String;
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iput-object p4, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    const/4 p1, 2
    invoke-direct { p0, p1, p5 }, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V
    return-void
.end method

.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Object;",
      "Lkotlin/coroutines/Continuation<",
      "*>;)",
      "Lkotlin/coroutines/Continuation<",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
  .registers 9
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$choiceGear:I
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$value:Ljava/lang/String;
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iget-object v4, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-object v5, p2
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;-><init>(ILjava/lang/String;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;Lkotlin/coroutines/Continuation;)V
    check-cast v0, Lkotlin/coroutines/Continuation;
    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlinx/coroutines/CoroutineScope;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lkotlin/Unit;",
      ">;)",
      "Ljava/lang/Object;"
    }
  .end annotation
  .registers 3
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 11
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 827
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->label:I
    const/4 v2, 1
    if-eqz v1, :L1
    if-ne v1, v2, :L0
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->L$0:Ljava/lang/Object;
    check-cast v0, Ljava/lang/String;
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto/16 :L4
  :L0
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  .line 829
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2504_C:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p1, v1, :L5
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFirmware_version()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    const/4 v1, 5
    if-ge p1, v1, :L5
  .line 830
    iget p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$choiceGear:I
    const/16 v1, 10
    if-ge p1, v1, :L2
  .line 831
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_1201()Ljava/lang/String;
    move-result-object p1
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$value:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    goto :L6
  :L2
  .line 833
    sget-object v3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_120100()Ljava/lang/String;
    move-result-object v1
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/4 v7, 6
    const/4 v8, 0
    const/4 v5, 0
    const/4 v6, 0
    invoke-static/range { v3 .. v8 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 834
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_2001()Ljava/lang/String;
    move-result-object p1
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$value:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 835
    sget-object v1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;
    const/16 v1, 100
    sget-object v3, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;
    invoke-static { v1, v3 }, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J
    move-result-wide v3
    move-object v1, p0
    check-cast v1, Lkotlin/coroutines/Continuation;
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->L$0:Ljava/lang/Object;
    iput v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->label:I
    invoke-static { v3, v4, v1 }, Lkotlinx/coroutines/DelayKt;->delay\u002dVtjQ1oo(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object v1
    if-ne v1, v0, :L3
    return-object v0
  :L3
    move-object v0, p1
  :L4
    move-object p1, v0
    goto :L6
  :L5
  .line 838
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_2001()Ljava/lang/String;
    move-result-object p1
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$value:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  :L6
  .line 841
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 842
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iget v3, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$choiceGear:I
    iget-object v4, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-direct { p1, v2, v3, v4 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;ILcom/kongzue/dialogx/dialogs/CustomDialog;)V
    move-object v2, p1
    check-cast v2, Lcom/clj/fastble/callback/BleWriteCallback;
    const/4 v4, 4
    const/4 v5, 0
    const/4 v3, 0
  .line 841
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 878
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
