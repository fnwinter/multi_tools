.class final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->startGsPolling()V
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
  c = "com.ltwoo.estep.module.device.detail_6300.Detail6300Activity$startGsPolling$1"
  f = "Detail6300Activity.kt"
  i = {
    0
  }
  l = {
    185
  }
  m = "invokeSuspend"
  n = {
    "$this$launch"
  }
  nl = {
    187
  }
  s = {
    "L$0"
  }
  v = 2
.end annotation

.field private synthetic L$0:Ljava/lang/Object;

.field label:I

.method constructor <init>(Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;",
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
  .registers 4
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;
    invoke-direct { v0, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;-><init>(Lkotlin/coroutines/Continuation;)V
    iput-object p1, v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;->L$0:Ljava/lang/Object;
    check-cast v0, Lkotlin/coroutines/Continuation;
    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 8
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;->L$0:Ljava/lang/Object;
    check-cast v0, Lkotlinx/coroutines/CoroutineScope;
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v1
  .line 182
    iget v2, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;->label:I
    const/4 v3, 1
    if-eqz v2, :L1
    if-ne v2, v3, :L0
    goto :L1
  :L0
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  :L2
  .line 183
    invoke-static { v0 }, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z
    move-result p1
    if-eqz p1, :L3
  .line 184
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const-string v2, "gs"
    const/4 v4, 2
    const/4 v5, 0
    invoke-static { p1, v2, v5, v4, v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendTxt$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
  .line 185
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;->L$0:Ljava/lang/Object;
    iput v3, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;->label:I
    const-wide/16 v4, 1000
    invoke-static { v4, v5, p1 }, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v1, :L2
    return-object v1
  :L3
  .line 187
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
