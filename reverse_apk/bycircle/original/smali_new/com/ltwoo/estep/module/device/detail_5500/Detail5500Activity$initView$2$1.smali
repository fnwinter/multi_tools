.class final Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "Detail5500Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;->initView()V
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
  c = "com.ltwoo.estep.module.device.detail_5500.Detail5500Activity$initView$2$1"
  f = "Detail5500Activity.kt"
  i = {
  }
  l = {
    193,
    200
  }
  m = "invokeSuspend"
  n = {
  }
  nl = {
    194,
    201
  }
  s = {
  }
  v = 2
.end annotation

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;

.method public static synthetic $r8$lambda$KrcnTyFL1TEih2dGAyR1M105qjQ(I)Lkotlin/Unit;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->invokeSuspend$lambda$0(I)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$nxC30t\u002du6Kf993gu_x5ZQxh2bCo(Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->invokeSuspend$lambda$1(Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    const/4 p1, 2
    invoke-direct { p0, p1, p2 }, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V
    return-void
.end method

.method private final static invokeSuspend$lambda$0(I)Lkotlin/Unit;
  .registers 2
  .line 195
    const-string v0, "mtu"
    invoke-static { p0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 197
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static invokeSuspend$lambda$1(Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
  .registers 2
  .line 198
    const-string v0, "mtu"
    invoke-virtual { p0 }, Lcom/clj/fastble/exception/BleException;->getDescription()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 199
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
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
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    invoke-direct { p1, v0, p2 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;-><init>(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 12
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 192
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->label:I
    const/4 v2, 2
    const/4 v3, 1
    if-eqz v1, :L2
    if-eq v1, v3, :L1
    if-ne v1, v2, :L0
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto :L5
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
  .line 193
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v3, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->label:I
    const-wide/16 v3, 500
    invoke-static { v3, v4, p1 }, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L3
    goto :L4
  :L3
  .line 194
    sget-object v3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1$$ExternalSyntheticLambda0;
    invoke-direct { v4 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1$$ExternalSyntheticLambda0;-><init>()V
    new-instance v5, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1$$ExternalSyntheticLambda1;
    invoke-direct { v5 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1$$ExternalSyntheticLambda1;-><init>()V
    const/16 v8, 12
    const/4 v9, 0
    const/4 v6, 0
    const/4 v7, 0
    invoke-static/range { v3 .. v9 }, Lcom/ltwoo/estep/ble/BleTool;->setMtu$default(Lcom/ltwoo/estep/ble/BleTool;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/clj/fastble/data/BleDevice;IILjava/lang/Object;)V
  .line 200
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v2, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->label:I
    const-wide/16 v1, 100
    invoke-static { v1, v2, p1 }, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L5
  :L4
    return-object v0
  :L5
  .line 201
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;->access$getFirmwareVersion(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;)V
  .line 202
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
