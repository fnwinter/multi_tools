.class final Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "DeviceManage2201Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;->initData()V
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
  c = "com.ltwoo.estep.module.device.detail_2201.DeviceManage2201Activity$initData$1"
  f = "DeviceManage2201Activity.kt"
  i = {
  }
  l = {
    64
  }
  m = "invokeSuspend"
  n = {
  }
  nl = {
    66
  }
  s = {
  }
  v = 2
.end annotation

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;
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
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;
    invoke-direct { p1, v0, p2 }, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 11
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 62
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->label:I
    const/4 v2, 1
    if-eqz v1, :L1
    if-ne v1, v2, :L0
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto :L2
  :L0
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  .line 63
    sget-object v3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_1400()Ljava/lang/String;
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
  .line 64
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v2, p0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->label:I
    const-wide/16 v1, 100
    invoke-static { v1, v2, p1 }, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L2
    return-object v0
  :L2
  .line 66
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2201_B:Lcom/ltwoo/estep/ble/DeviceType;
    const/16 v1, 8
    if-ne p1, v0, :L5
  .line 67
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceManageBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2201DeviceManageBinding;->clTransportMode:Landroidx/constraintlayout/widget/ConstraintLayout;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V
  .line 68
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFirmware_version()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    const/4 v2, 5
    if-lt p1, v2, :L3
  .line 69
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceManageBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2201DeviceManageBinding;->clCloud:Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-virtual { p1, v0 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V
    goto :L4
  :L3
  .line 71
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceManageBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2201DeviceManageBinding;->clCloud:Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-virtual { p1, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V
  :L4
  .line 73
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_250100()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto :L6
  :L5
  .line 75
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity$initData$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;)Lcom/ltwoo/estep/databinding/Act2201DeviceManageBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2201DeviceManageBinding;->clTransportMode:Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-virtual { p1, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setVisibility(I)V
  :L6
  .line 77
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
