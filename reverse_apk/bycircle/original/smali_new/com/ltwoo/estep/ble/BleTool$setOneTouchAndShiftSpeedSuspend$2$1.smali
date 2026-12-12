.class final Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeedSuspend$2$1;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function0;
.source "BleTool.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/ble/BleTool;->setOneTouchAndShiftSpeedSuspend(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lkotlin/jvm/functions/Function0<",
    "Lkotlin/Unit;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic $cont:Lkotlinx/coroutines/CancellableContinuation;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlinx/coroutines/CancellableContinuation<",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lkotlinx/coroutines/CancellableContinuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlinx/coroutines/CancellableContinuation<",
      "-",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeedSuspend$2$1;->$cont:Lkotlinx/coroutines/CancellableContinuation;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
  .registers 2
  .line 436
    invoke-virtual { p0 }, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeedSuspend$2$1;->invoke()V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method

.method public final invoke()V
  .registers 3
  .line 437
    iget-object v0, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeedSuspend$2$1;->$cont:Lkotlinx/coroutines/CancellableContinuation;
    invoke-interface { v0 }, Lkotlinx/coroutines/CancellableContinuation;->isActive()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeedSuspend$2$1;->$cont:Lkotlinx/coroutines/CancellableContinuation;
    check-cast v0, Lkotlin/coroutines/Continuation;
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-static { v1 }, Lkotlin/Result;->constructor\u002dimpl(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    invoke-interface { v0, v1 }, Lkotlin/coroutines/Continuation;->resumeWith(Ljava/lang/Object;)V
  :L0
    return-void
.end method
