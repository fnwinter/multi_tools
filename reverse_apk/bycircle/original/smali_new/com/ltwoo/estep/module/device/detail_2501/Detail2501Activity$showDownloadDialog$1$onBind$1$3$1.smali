.class final Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "Detail2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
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
  c = "com.ltwoo.estep.module.device.detail_2501.Detail2501Activity$showDownloadDialog$1$onBind$1$3$1"
  f = "Detail2501Activity.kt"
  i = {
    0,
    1,
    2
  }
  l = {
    725,
    726,
    727
  }
  m = "invokeSuspend"
  n = {
    "item",
    "item",
    "item"
  }
  nl = {
    726,
    727,
    728
  }
  s = {
    "L$0",
    "L$0",
    "L$0"
  }
  v = 2
.end annotation

.field final synthetic $list:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $wp:Lcom/aigestudio/wheelpicker/WheelPicker;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;

.method constructor <init>(Ljava/util/List;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
      ">;",
      "Lcom/aigestudio/wheelpicker/WheelPicker;",
      "Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;",
      ">;)V"
    }
  .end annotation
  .registers 5
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->$list:Ljava/util/List;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->$wp:Lcom/aigestudio/wheelpicker/WheelPicker;
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    const/4 p1, 2
    invoke-direct { p0, p1, p4 }, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V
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
  .registers 6
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->$list:Ljava/util/List;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->$wp:Lcom/aigestudio/wheelpicker/WheelPicker;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-direct { p1, v0, v1, v2, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;-><init>(Ljava/util/List;Lcom/aigestudio/wheelpicker/WheelPicker;Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 10
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 721
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->label:I
    const/4 v2, 3
    const/4 v3, 2
    const/4 v4, 1
    const-string v5, "getString(...)"
    if-eqz v1, :L3
    if-eq v1, v4, :L2
    if-eq v1, v3, :L1
    if-ne v1, v2, :L0
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->L$0:Ljava/lang/Object;
    check-cast v0, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto/16 :L8
  :L0
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "call to 'resume' before 'invoke' with coroutine"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->L$0:Ljava/lang/Object;
    check-cast v1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto :L6
  :L2
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->L$0:Ljava/lang/Object;
    check-cast v1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    goto :L5
  :L3
    invoke-static { p1 }, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
  .line 722
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->$list:Ljava/util/List;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->$wp:Lcom/aigestudio/wheelpicker/WheelPicker;
    invoke-virtual { v1 }, Lcom/aigestudio/wheelpicker/WheelPicker;->getCurrentItemPosition()I
    move-result v1
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
  .line 723
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v1
    const-string v6, ""
    invoke-static { v1, v6 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L10
  .line 724
    new-instance v1, Lorg/json/JSONObject;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v6
    invoke-direct { v1, v6 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v6, "speed"
    invoke-virtual { v1, v6 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v1
    sget-object v6, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v6 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getSpeed()I
    move-result v6
    if-ne v1, v6, :L9
  .line 725
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    move-object v6, p0
    check-cast v6, Lkotlin/coroutines/Continuation;
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->L$0:Ljava/lang/Object;
    iput v4, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->label:I
    invoke-virtual { v1, p1, v6 }, Lcom/ltwoo/estep/ble/BleTool;->setOneTouchAndShiftSpeedSuspend(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object v1
    if-ne v1, v0, :L4
    goto :L7
  :L4
    move-object v1, p1
  :L5
  .line 726
    sget-object p1, Lkotlin/time/Duration;->Companion:Lkotlin/time/Duration$Companion;
    const/16 p1, 200
    sget-object v4, Lkotlin/time/DurationUnit;->MILLISECONDS:Lkotlin/time/DurationUnit;
    invoke-static { p1, v4 }, Lkotlin/time/DurationKt;->toDuration(ILkotlin/time/DurationUnit;)J
    move-result-wide v6
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->L$0:Ljava/lang/Object;
    iput v3, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->label:I
    invoke-static { v6, v7, p1 }, Lkotlinx/coroutines/DelayKt;->delay\u002dVtjQ1oo(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L6
    goto :L7
  :L6
  .line 727
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    move-object v3, p0
    check-cast v3, Lkotlin/coroutines/Continuation;
    invoke-static { v1 }, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    iput-object v4, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->L$0:Ljava/lang/Object;
    iput v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->label:I
    invoke-virtual { p1, v1, v3 }, Lcom/ltwoo/estep/ble/BleTool;->setGearDataSuspend(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L8
  :L7
    return-object v0
  :L8
  .line 728
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    move-object v0, p1
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->success:I
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 729
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    check-cast p1, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/main/MainActivity;
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->startActivity(Landroid/content/Context;Ljava/lang/Class;)V
    goto :L11
  :L9
  .line 731
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    move-object v0, p1
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->speed_mismatch:I
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    goto :L11
  :L10
  .line 735
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity$showDownloadDialog$1$onBind$1$3$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    move-object v0, p1
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->no_config_data:I
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L11
  .line 737
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
