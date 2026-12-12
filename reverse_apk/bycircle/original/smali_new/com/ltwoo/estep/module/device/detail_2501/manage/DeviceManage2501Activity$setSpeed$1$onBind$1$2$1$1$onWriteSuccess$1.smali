.class final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.implements Lkotlin/jvm/functions/Function2;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;->onWriteSuccess(II[B)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1$WhenMappings;
  }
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
  c = "com.ltwoo.estep.module.device.detail_2501.manage.DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1"
  f = "DeviceManage2501Activity.kt"
  i = {
  }
  l = {
    853
  }
  m = "invokeSuspend"
  n = {
  }
  nl = {
    854
  }
  s = {
  }
  v = 2
.end annotation

.field final synthetic $dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.field label:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
      "Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;",
      ">;)V"
    }
  .end annotation
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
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
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-direct { p1, v0, v1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lkotlin/coroutines/Continuation;)V
    check-cast p1, Lkotlin/coroutines/Continuation;
    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
    check-cast p1, Lkotlinx/coroutines/CoroutineScope;
    check-cast p2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 7
    invoke-static { }, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    move-result-object v0
  .line 852
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->label:I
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
  .line 853
    move-object p1, p0
    check-cast p1, Lkotlin/coroutines/Continuation;
    iput v2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->label:I
    const-wide/16 v3, 200
    invoke-static { v3, v4, p1 }, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    if-ne p1, v0, :L2
    return-object v0
  :L2
  .line 854
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 855
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->finish()V
  .line 856
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    if-nez p1, :L3
    const/4 p1, -1
    goto :L4
  :L3
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result p1
    aget p1, v0, p1
  :L4
    if-eq p1, v2, :L7
    const/4 v0, 2
    if-eq p1, v0, :L7
    const/4 v0, 3
    if-eq p1, v0, :L6
    const/4 v0, 4
    if-eq p1, v0, :L5
  .line 867
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
    goto :L8
  :L5
  .line 864
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2507/Detail2507Activity;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
    goto :L8
  :L6
  .line 861
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
    goto :L8
  :L7
  .line 858
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
  :L8
  .line 870
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p1
.end method
