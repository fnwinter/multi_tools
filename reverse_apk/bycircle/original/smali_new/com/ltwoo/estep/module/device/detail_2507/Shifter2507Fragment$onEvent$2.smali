.class final Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "Shifter2507Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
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
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nShifter2507Fragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Shifter2507Fragment.kt\ncom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,188:1\n1924#2,3:189\n*S KotlinDebug\n*F\n+ 1 Shifter2507Fragment.kt\ncom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2\n*L\n81#1:189,3\n*E\n"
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
  c = "com.ltwoo.estep.module.device.detail_2507.Shifter2507Fragment$onEvent$2"
  f = "Shifter2507Fragment.kt"
  i = {
    0,
    0,
    0,
    0
  }
  l = {
    92
  }
  m = "invokeSuspend"
  n = {
    "adapterIndex",
    "viewHolder",
    "it",
    "$i$a$-let-Shifter2507Fragment$onEvent$2$2"
  }
  nl = {
    93
  }
  s = {
    "L$0",
    "L$1",
    "L$2",
    "I$0"
  }
  v = 2
.end annotation

.field final synthetic $str:Ljava/lang/String;

.field I$0:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;",
      "Ljava/lang/String;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;",
      ">;)V"
    }
  .end annotation
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->$str:Ljava/lang/String;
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
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->$str:Ljava/lang/String;
    invoke-direct { p1, v0, v1, p2 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;-><init>(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 13
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 79
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->label:I
    const/4 v2, 1
    if-eqz v1, :L1
    if-ne v1, v2, :L0
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->L$2:Ljava/lang/Object;
    check-cast v0, Landroid/view/View;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->L$1:Ljava/lang/Object;
    check-cast v1, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$VH;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->L$0:Ljava/lang/Object;
    check-cast v1, Lkotlin/jvm/internal/Ref$IntRef;
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto/16 :L9
  :L0
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  .line 80
    new-instance p1, Lkotlin/jvm/internal/Ref$IntRef;
    invoke-direct { p1 }, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V
    const/4 v1, -1
    iput v1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I
  .line 81
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->access$getAdapter$p(Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;)Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;
    move-result-object v1
    const/4 v3, 0
    if-nez v1, :L2
    const-string v1, "adapter"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    move-object v1, v3
  :L2
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter;->getItems()Ljava/util/List;
    move-result-object v1
    check-cast v1, Ljava/lang/Iterable;
    iget-object v4, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->$str:Ljava/lang/String;
  .line 190
    invoke-interface { v1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v1
    const/4 v5, 0
    move v6, v5
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v7
    if-eqz v7, :L6
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v7
    add-int/lit8 v8, v6, 1
    if-gez v6, :L4
    invoke-static { }, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V
  :L4
    check-cast v7, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;
  .line 82
    iget v7, v7, Lcom/ltwoo/estep/module/device/detail_2507/ShifterBleBean;->ITEM:I
    invoke-static { v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const/16 v9, 18
    const/16 v10, 20
    invoke-virtual { v4, v9, v10 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v9
    const-string v10, "substring(...)"
    invoke-static { v9, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v9 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v9
    if-ne v7, v9, :L5
  .line 83
    iput v6, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I
  :L5
    move v6, v8
    goto :L3
  :L6
  .line 88
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->this$0:Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Frag2503ShifterBinding;->rvShifter:Landroidx/recyclerview/widget/RecyclerView;
    iget v4, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    invoke-virtual { v1, v4 }, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    move-result-object v1
    instance-of v4, v1, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$VH;
    if-eqz v4, :L7
    move-object v3, v1
    check-cast v3, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$VH;
  :L7
    if-eqz v3, :L10
  .line 89
    iget-object v1, v3, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$BleShifterAdapter$VH;->itemView:Landroid/view/View;
    if-eqz v1, :L10
  .line 90
    sget v4, Lcom/ltwoo/estep/R$id;->imageView15:I
    invoke-virtual { v1, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/ImageView;
  .line 91
    sget v6, Lcom/ltwoo/estep/R$drawable;->shifter_item_highlight:I
    invoke-virtual { v4, v6 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 92
    invoke-static { p1 }, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->L$0:Ljava/lang/Object;
    invoke-static { v3 }, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->L$1:Ljava/lang/Object;
    iput-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->L$2:Ljava/lang/Object;
    iput v5, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->I$0:I
    iput v2, p0, Lcom/ltwoo/estep/module/device/detail_2507/Shifter2507Fragment$onEvent$2;->label:I
    const-wide/16 v2, 500
    invoke-static { v2, v3, p0 }, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L8
    return-object v0
  :L8
    move-object v0, v1
  :L9
  .line 93
    sget p1, Lcom/ltwoo/estep/R$id;->imageView15:I
    invoke-virtual { v0, p1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/ImageView;
  .line 94
    sget v0, Lcom/ltwoo/estep/R$drawable;->btn_grey_shape_272727_solid:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L10
  .line 96
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
