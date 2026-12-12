.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;
.super Lcom/clj/fastble/callback/BleWriteCallback;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\u0012\u0010\t\u001a\u00020\u00032\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1",
    "Lcom/clj/fastble/callback/BleWriteCallback;",
    "onWriteSuccess",
    "",
    "current",
    "",
    "total",
    "justWrite",
    "",
    "onWriteFailure",
    "exception",
    "Lcom/clj/fastble/exception/BleException;",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic $choiceGear:I

.field final synthetic $dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;ILcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iput p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;->$choiceGear:I
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .line 842
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleWriteCallback;-><init>()V
    return-void
.end method

.method public onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
    return-void
.end method

.method public onWriteSuccess(II[B)V
  .registers 10
    const/4 p1, 1
  .line 848
    invoke-static { p3, p1 }, Lcom/clj/fastble/utils/HexUtil;->formatHexString([BZ)Ljava/lang/String;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string p2, "onSuccessWhite"
    invoke-static { p2, p1 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 849
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object p2, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, p2, :L0
  .line 850
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iget p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;->$choiceGear:I
    invoke-static { p2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->saveEquipmentData(Ljava/lang/String;)V
  :L0
  .line 852
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    check-cast p1, Landroidx/lifecycle/LifecycleOwner;
    invoke-static { p1 }, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;
    move-result-object p1
    move-object v0, p1
    check-cast v0, Lkotlinx/coroutines/CoroutineScope;
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    const/4 v1, 0
    invoke-direct { p1, p2, p3, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$setSpeed$1$onBind$1$2$1$1$onWriteSuccess$1;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lkotlin/coroutines/Continuation;)V
    move-object v3, p1
    check-cast v3, Lkotlin/jvm/functions/Function2;
    const/4 v4, 3
    const/4 v5, 0
    const/4 v2, 0
    invoke-static/range { v0 .. v5 }, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    return-void
.end method
