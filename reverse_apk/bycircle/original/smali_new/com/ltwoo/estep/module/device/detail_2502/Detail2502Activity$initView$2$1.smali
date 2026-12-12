.class final Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "Detail2502Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;->initView()V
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
  c = "com.ltwoo.estep.module.device.detail_2502.Detail2502Activity$initView$2$1"
  f = "Detail2502Activity.kt"
  i = {
  }
  l = {
    176
  }
  m = "invokeSuspend"
  n = {
  }
  nl = {
    177
  }
  s = {
  }
  v = 2
.end annotation

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;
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
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;
    invoke-direct { p1, v0, p2 }, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 7
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 175
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;->label:I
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
  .line 176
    sget-object p1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;
    const/16 p1, 100
    sget-object v1, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;
    invoke-static { p1, v1 }, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J
    move-result-wide v3
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v2, p0, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;->label:I
    invoke-static { v3, v4, p1 }, Lkotlinx/coroutines/DelayKt;->delay\u002dVtjQ1oo(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L2
    return-object v0
  :L2
  .line 177
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity$initView$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;->access$getFirmwareVersion(Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;)V
  .line 178
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
