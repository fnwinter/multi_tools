.class final Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;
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
  c = "com.ltwoo.estep.module.device.detail_5500.Detail5500Activity$initView$4$1$4$1"
  f = "Detail5500Activity.kt"
  i = {
  }
  l = {
    403
  }
  m = "invokeSuspend"
  n = {
  }
  nl = {
    404
  }
  s = {
  }
  v = 2
.end annotation

.field final synthetic $it:Landroid/view/View;

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;

.method constructor <init>(Landroid/view/View;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      "Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;",
      ">;)V"
    }
  .end annotation
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->$it:Landroid/view/View;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    const/4 p1, 2
    invoke-direct { p0, p1, p3 }, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V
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
  .registers 5
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->$it:Landroid/view/View;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    invoke-direct { p1, v0, v1, p2 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;-><init>(Landroid/view/View;Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 6
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 401
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->label:I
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
  .line 402
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->$it:Landroid/view/View;
    sget v1, Lcom/ltwoo/estep/R$id;->tv_title:I
    invoke-virtual { p1, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    check-cast v1, Landroid/content/Context;
    sget v3, Lcom/ltwoo/estep/R$color;->teal_200:I
    invoke-static { v1, v3 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v1
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 403
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v2, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->label:I
    const-wide/16 v1, 500
    invoke-static { v1, v2, p1 }, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L2
    return-object v0
  :L2
  .line 404
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->$it:Landroid/view/View;
    sget v0, Lcom/ltwoo/estep/R$id;->tv_title:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$initView$4$1$4$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$color;->colorDF:I
    invoke-static { v0, v1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 405
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
