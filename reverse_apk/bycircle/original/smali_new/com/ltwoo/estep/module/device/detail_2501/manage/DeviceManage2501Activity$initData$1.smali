.class final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->initData()V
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
  c = "com.ltwoo.estep.module.device.detail_2501.manage.DeviceManage2501Activity$initData$1"
  f = "DeviceManage2501Activity.kt"
  i = {
  }
  l = {
    98,
    101
  }
  m = "invokeSuspend"
  n = {
  }
  nl = {
    100,
    103
  }
  s = {
  }
  v = 2
.end annotation

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    const/4 p1, 2
    invoke-direct { p0, p1, p2 }, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V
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
  .registers 4
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-direct { p1, v0, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 14
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 95
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->label:I
    const/4 v2, 6
    const/16 v3, 100
    const/4 v4, 2
    const/4 v5, 1
    if-eqz v1, :L2
    if-eq v1, v5, :L1
    if-ne v1, v4, :L0
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto/16 :L5
  :L0
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto :L3
  :L2
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  .line 96
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2504_C:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p1, v1, :L3
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFirmware_version()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    if-lt p1, v2, :L3
  .line 97
    sget-object v6, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2504_C;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2504_C;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2504_C;->getC_2001FF()Ljava/lang/String;
    move-result-object v1
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    const/4 v10, 6
    const/4 v11, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-static/range { v6 .. v11 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 98
    sget-object p1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;
    sget-object p1, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;
    invoke-static { v3, p1 }, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J
    move-result-wide v6
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v5, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->label:I
    invoke-static { v6, v7, p1 }, Lkotlinx/coroutines/DelayKt;->delay\u002dVtjQ1oo(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L3
    goto :L4
  :L3
  .line 100
    sget-object v5, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_1400()Ljava/lang/String;
    move-result-object v1
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const/4 v9, 6
    const/4 v10, 0
    const/4 v7, 0
    const/4 v8, 0
    invoke-static/range { v5 .. v10 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 101
    sget-object p1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;
    sget-object p1, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;
    invoke-static { v3, p1 }, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J
    move-result-wide v5
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v4, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->label:I
    invoke-static { v5, v6, p1 }, Lkotlinx/coroutines/DelayKt;->delay\u002dVtjQ1oo(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L5
  :L4
    return-object v0
  :L5
  .line 103
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2504_C:Lcom/ltwoo/estep/ble/DeviceType;
    const/16 v1, 8
    const/4 v3, 0
    if-eq p1, v0, :L7
  .line 104
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2507:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p1, v0, :L6
    goto :L7
  :L6
  .line 108
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)Lcom/ltwoo/estep/databinding/Act2501DeviceManageBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2501DeviceManageBinding;->clTransportMode:Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-virtual { p1, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V
    goto :L8
  :L7
  .line 105
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)Lcom/ltwoo/estep/databinding/Act2501DeviceManageBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2501DeviceManageBinding;->clTransportMode:Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-virtual { p1, v3 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V
  .line 106
    sget-object v4, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_250100()Ljava/lang/String;
    move-result-object v0
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    const/4 v8, 6
    const/4 v9, 0
    const/4 v6, 0
    const/4 v7, 0
    invoke-static/range { v4 .. v9 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  :L8
  .line 111
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2504_C:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p1, v0, :L9
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFirmware_version()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    if-lt p1, v2, :L9
  .line 112
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)Lcom/ltwoo/estep/databinding/Act2501DeviceManageBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2501DeviceManageBinding;->clCloud:Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-virtual { p1, v3 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V
    goto :L10
  :L9
  .line 114
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)Lcom/ltwoo/estep/databinding/Act2501DeviceManageBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2501DeviceManageBinding;->clCloud:Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-virtual { p1, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V
  :L10
  .line 117
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
