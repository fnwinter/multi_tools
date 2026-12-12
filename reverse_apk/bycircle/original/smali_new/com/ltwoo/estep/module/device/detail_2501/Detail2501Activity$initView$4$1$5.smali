.class final Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "Detail2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;->initView()V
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
  c = "com.ltwoo.estep.module.device.detail_2501.Detail2501Activity$initView$4$1$5"
  f = "Detail2501Activity.kt"
  i = {
  }
  l = {
    575,
    579,
    582
  }
  m = "invokeSuspend"
  n = {
  }
  nl = {
    576,
    580,
    584
  }
  s = {
  }
  v = 2
.end annotation

.field label:I

.method constructor <init>(Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 2
    invoke-direct { p0, v0, p1 }, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V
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
  .registers 3
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;
    invoke-direct { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;-><init>(Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 14
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 573
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;->label:I
    const/4 v2, 3
    const/4 v3, 2
    const/4 v4, 1
    const/16 v5, 100
    if-eqz v1, :L3
    if-eq v1, v4, :L2
    if-eq v1, v3, :L1
    if-ne v1, v2, :L0
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto/16 :L7
  :L0
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto/16 :L5
  :L2
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto :L4
  :L3
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  .line 574
    sget-object v6, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_0A00()Ljava/lang/String;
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
  .line 575
    sget-object p1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;
    sget-object p1, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;
    invoke-static { v5, p1 }, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J
    move-result-wide v6
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v4, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;->label:I
    invoke-static { v6, v7, p1 }, Lkotlinx/coroutines/DelayKt;->delay\u002dVtjQ1oo(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L4
    goto/16 :L6
  :L4
  .line 576
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 578
    sget-object v6, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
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
    move-result-object v7
    const/4 v10, 6
    const/4 v11, 0
    const/4 v8, 0
    const/4 v9, 0
    invoke-static/range { v6 .. v11 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 579
    sget-object p1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;
    sget-object p1, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;
    invoke-static { v5, p1 }, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J
    move-result-wide v6
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v3, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;->label:I
    invoke-static { v6, v7, p1 }, Lkotlinx/coroutines/DelayKt;->delay\u002dVtjQ1oo(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L5
    goto :L6
  :L5
  .line 580
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getHasFront()Z
    move-result p1
    if-eqz p1, :L7
  .line 581
    sget-object v6, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_1100()Ljava/lang/String;
    move-result-object v1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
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
  .line 582
    sget-object p1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;
    sget-object p1, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;
    invoke-static { v5, p1 }, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J
    move-result-wide v3
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$initView$4$1$5;->label:I
    invoke-static { v3, v4, p1 }, Lkotlinx/coroutines/DelayKt;->delay\u002dVtjQ1oo(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L7
  :L6
    return-object v0
  :L7
  .line 584
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getGearData()V
  .line 585
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
