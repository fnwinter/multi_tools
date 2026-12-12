.class public final Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1;
.super Lcom/clj/fastble/callback/BleWriteCallback;
.source "DeviceManage2601Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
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
    "com/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1",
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

.field final synthetic $dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
  .line 189
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleWriteCallback;-><init>()V
    return-void
.end method

.method public onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
    return-void
.end method

.method public onWriteSuccess(II[B)V
  .registers 6
    const/4 p1, 1
  .line 191
    invoke-static { p3, p1 }, Lcom/clj/fastble/utils/HexUtil;->formatHexString([BZ)Ljava/lang/String;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string p2, "onSuccessWhite"
    invoke-static { p2, p1 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 192
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance p2, Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;
    sget-object p3, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/AppConfig;->getSysTime()J
    move-result-wide v0
    invoke-direct { p2, v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;-><init>(J)V
    invoke-virtual { p1, p2 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  .line 193
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
    move-object p2, p1
    check-cast p2, Landroid/content/Context;
    sget p3, Lcom/ltwoo/estep/R$string;->setting_success:I
    invoke-virtual { p1, p3 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string p3, "getString(...)"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 194
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1;->$dialog:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  .line 195
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1$onBind$1$2$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->finish()V
  .line 196
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
    return-void
.end method
