.class final Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "ConfigDetailFragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->initListener()V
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
  c = "com.ltwoo.estep.module.device.multi_config.ConfigDetailFragment$initListener$1$1"
  f = "ConfigDetailFragment.kt"
  i = {
  }
  l = {
    108,
    109,
    110
  }
  m = "invokeSuspend"
  n = {
  }
  nl = {
    109,
    110,
    111
  }
  s = {
  }
  v = 2
.end annotation

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;

.method constructor <init>(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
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
    new-instance p1, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
    invoke-direct { p1, v0, p2 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;-><init>(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 8
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 107
    iget v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->label:I
    const/4 v2, 3
    const/4 v3, 2
    const/4 v4, 1
    if-eqz v1, :L3
    if-eq v1, v4, :L2
    if-eq v1, v3, :L1
    if-ne v1, v2, :L0
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto :L7
  :L0
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto :L5
  :L2
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto :L4
  :L3
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  .line 108
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBean()Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    move-result-object v1
    move-object v5, p0
    check-cast v5, Lkotlin/coroutines/Continuation;
    iput v4, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->label:I
    invoke-virtual { p1, v1, v5 }, Lcom/ltwoo/estep/ble/BleTool;->setOneTouchAndShiftSpeedSuspend(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L4
    goto :L6
  :L4
  .line 109
    sget-object p1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;
    const/16 p1, 200
    sget-object v1, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;
    invoke-static { p1, v1 }, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J
    move-result-wide v4
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v3, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->label:I
    invoke-static { v4, v5, p1 }, Lkotlinx/coroutines/DelayKt;->delay\u002dVtjQ1oo(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L5
    goto :L6
  :L5
  .line 110
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBean()Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    move-result-object v1
    move-object v3, p0
    check-cast v3, Lkotlin/coroutines/Continuation;
    iput v2, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->label:I
    invoke-virtual { p1, v1, v3 }, Lcom/ltwoo/estep/ble/BleTool;->setGearDataSuspend(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L7
  :L6
    return-object v0
  :L7
  .line 111
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
    move-object v0, p1
    check-cast v0, Landroidx/fragment/app/Fragment;
    sget v1, Lcom/ltwoo/estep/R$string;->success:I
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string v1, "getString(...)"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  .line 112
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
    new-instance v0, Landroid/content/Intent;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    const-class v2, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->startActivity(Landroid/content/Intent;)V
  .line 113
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
