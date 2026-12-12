.class final Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "Shifter2900UpdatingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;->timerStart()V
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
  c = "com.ltwoo.estep.module.dfu.Shifter2900UpdatingActivity$timerStart$1"
  f = "Shifter2900UpdatingActivity.kt"
  i = {
  }
  l = {
  }
  m = "invokeSuspend"
  n = {
  }
  nl = {
  }
  s = {
  }
  v = 2
.end annotation

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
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
    new-instance p1, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
    invoke-direct { p1, v0, p2 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;-><init>(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 5
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
  .line 443
    iget v0, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;->label:I
    if-nez v0, :L0
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  .line 444
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;->access$setTimer$p(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;Ljava/util/Timer;)V
  .line 445
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;->access$getTimer$p(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;)Ljava/util/Timer;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1;
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
    invoke-direct { v0, v1 }, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity$timerStart$1$1;-><init>(Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;)V
    check-cast v0, Ljava/util/TimerTask;
    const-wide/16 v1, 4000
    invoke-virtual { p1, v0, v1, v2 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
  .line 453
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
  :L0
  .line 443
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
