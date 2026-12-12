.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1;
.super Lcom/clj/fastble/callback/BleWriteCallback;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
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
    "com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1",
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
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic $choiceGear:I

.field final synthetic $dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method public static synthetic $r8$lambda$6i1vDg6kZ5fHyrdBPquepULRSF8(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1;->onWriteSuccess$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;ILcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iput p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1;->$choiceGear:I
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .line 312
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleWriteCallback;-><init>()V
    return-void
.end method

.method private final static onWriteSuccess$lambda$0(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)V
  .registers 2
  .line 322
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 323
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->finish()V
  .line 324
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2504:Lcom/ltwoo/estep/ble/DeviceType;
    if-eq p0, p1, :L1
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2504_B:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p0, p1, :L0
    goto :L1
  :L0
  .line 327
    const-class p0, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
    goto :L2
  :L1
  .line 325
    const-class p0, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
  :L2
    return-void
.end method

.method public onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
    return-void
.end method

.method public onWriteSuccess(II[B)V
  .registers 4
  .line 318
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object p2, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, p2, :L0
  .line 319
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    iget p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1;->$choiceGear:I
    invoke-static { p2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->saveEquipmentData(Ljava/lang/String;)V
  :L0
  .line 321
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    new-instance p3, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1$$ExternalSyntheticLambda0;
    invoke-direct { p3, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$initListener$4$1$onBind$1$2$2$onBind$1$2$1$$ExternalSyntheticLambda0;-><init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)V
    const-wide/16 p1, 200
    invoke-static { p3, p1, p2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method
