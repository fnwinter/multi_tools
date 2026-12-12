.class public final Lcom/ltwoo/estep/module/dfu/UpdatingActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.implements Lno/nordicsemi/android/dfu/DfuProgressListener;
.source "UpdatingActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/dfu/UpdatingActivity$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActUpdatingBinding;",
    ">;",
    "Lno/nordicsemi/android/dfu/DfuProgressListener;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\r\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0011\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u00020\u0003B\u0007\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u001a\u001a\u00020\u001bH\u0016J\u0008\u0010\u001c\u001a\u00020\u001bH\u0016J\u0008\u0010\u001d\u001a\u00020\u001bH\u0016J\u0008\u0010\u001e\u001a\u00020\u001bH\u0002J\u0008\u0010\u001f\u001a\u00020\u001bH\u0016J\u0008\u0010 \u001a\u00020\u001bH\u0002J\u0010\u0010!\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\tH\u0016J\u0010\u0010#\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\tH\u0016J\u0010\u0010$\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\tH\u0017J\u0010\u0010%\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\tH\u0016J\u0010\u0010&\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\tH\u0016J8\u0010'\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\t2\u0006\u0010(\u001a\u00020)2\u0006\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020+2\u0006\u0010-\u001a\u00020)2\u0006\u0010.\u001a\u00020)H\u0017J\u0010\u0010/\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\tH\u0016J\u0012\u00100\u001a\u00020\u001b2\u0008\u0010\"\u001a\u0004\u0018\u00010\tH\u0016J\u0010\u00101\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\tH\u0016J\u0010\u00102\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\tH\u0016J\u0010\u00103\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\tH\u0016J*\u00104\u001a\u00020\u001b2\u0006\u0010\"\u001a\u00020\t2\u0006\u00105\u001a\u00020)2\u0006\u00106\u001a\u00020)2\u0008\u00107\u001a\u0004\u0018\u00010\tH\u0016J\u0008\u00108\u001a\u00020\u001bH\u0014J\u0008\u00109\u001a\u00020\u001bH\u0014J\u0008\u0010:\u001a\u00020\u001bH\u0014J\u0006\u0010;\u001a\u00020\u001bR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0008\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\rR\u001c\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R\u001a\u0010\u0014\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u000b\"\u0004\u0008\u0016\u0010\rR\u001a\u0010\u0017\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u000b\"\u0004\u0008\u0019\u0010\r\u00a8\u0006<"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/dfu/UpdatingActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActUpdatingBinding;",
    "Lno/nordicsemi/android/dfu/DfuProgressListener;",
    "<init>",
    "()V",
    "resumed",
    "",
    "downUrl",
    "",
    "getDownUrl",
    "()Ljava/lang/String;",
    "setDownUrl",
    "(Ljava/lang/String;)V",
    "mBle",
    "Lcom/clj/fastble/data/BleDevice;",
    "getMBle",
    "()Lcom/clj/fastble/data/BleDevice;",
    "setMBle",
    "(Lcom/clj/fastble/data/BleDevice;)V",
    "type",
    "getType",
    "setType",
    "deviceName",
    "getDeviceName",
    "setDeviceName",
    "initView",
    "",
    "initData",
    "onBackPressed",
    "showBackDialog",
    "initListener",
    "downloadFile",
    "onDeviceConnecting",
    "deviceAddress",
    "onDeviceConnected",
    "onDfuProcessStarting",
    "onDfuProcessStarted",
    "onEnablingDfuMode",
    "onProgressChanged",
    "percent",
    "",
    "speed",
    "",
    "avgSpeed",
    "currentPart",
    "partsTotal",
    "onFirmwareValidating",
    "onDeviceDisconnecting",
    "onDeviceDisconnected",
    "onDfuCompleted",
    "onDfuAborted",
    "onError",
    "error",
    "errorType",
    "message",
    "onResume",
    "onPause",
    "onDestroy",
    "updateEquipmentVersion",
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

.field private deviceName:Ljava/lang/String;

.field private downUrl:Ljava/lang/String;

.field private mBle:Lcom/clj/fastble/data/BleDevice;

.field private resumed:Z

.field private type:Ljava/lang/String;

.method public static synthetic $r8$lambda$1E\u002dVMK\u002dvQJcIHfbvUFdhtp3sPF0(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$LM3zOGgDYW6d4l4KPgEGPvA44ZQ(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->onDfuAborted$lambda$0(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$Mx4leSOU3LoKvd8OVgxzQYZfOYI(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->onDfuCompleted$lambda$0(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$YJ67VkKmcEHEb9mh6ISatsa1OSE(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 58
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 60
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->downUrl:Ljava/lang/String;
  .line 62
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->type:Ljava/lang/String;
  .line 63
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
  .registers 1
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    return-object p0
.end method

.method private final downloadFile()V
  .registers 5
  .line 180
    sget-object v0, Lcom/ltwoo/estep/utils/DownLoadUtil;->INSTANCE:Lcom/ltwoo/estep/utils/DownLoadUtil;
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->downUrl:Ljava/lang/String;
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object v2
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateDfuFileName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/DownLoadUtil;->createDownloadTask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$downloadFile$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$downloadFile$1;-><init>(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
    check-cast v1, Lcom/liulishuo/okdownload/DownloadListener;
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/DownloadTask;->enqueue(Lcom/liulishuo/okdownload/DownloadListener;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;Landroid/view/View;)V
  .registers 2
  .line 168
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L0
  .line 169
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->finish()V
    return-void
  :L0
  .line 171
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->showBackDialog()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;Landroid/view/View;)V
  .registers 2
  .line 175
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->finish()V
    return-void
.end method

.method private final static onDfuAborted$lambda$0(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
  .registers 4
  .line 393
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->dfu_aborted:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 394
    const-string v0, "notification"
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    const-string v0, "null cannot be cast to non-null type android.app.NotificationManager"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Landroid/app/NotificationManager;
    const/16 v0, 283
  .line 395
    invoke-virtual { p0, v0 }, Landroid/app/NotificationManager;->cancel(I)V
    return-void
.end method

.method private final static onDfuCompleted$lambda$0(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
  .registers 4
  .line 380
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 382
    const-string v0, "notification"
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    const-string v0, "null cannot be cast to non-null type android.app.NotificationManager"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Landroid/app/NotificationManager;
    const/16 v0, 283
  .line 383
    invoke-virtual { p0, v0 }, Landroid/app/NotificationManager;->cancel(I)V
    return-void
.end method

.method private final showBackDialog()V
  .registers 4
  .line 143
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 144
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 145
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v2, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$showBackDialog$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$showBackDialog$1;-><init>(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 163
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public final getDeviceName()Ljava/lang/String;
  .registers 2
  .line 63
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    return-object v0
.end method

.method public final getDownUrl()Ljava/lang/String;
  .registers 2
  .line 60
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->downUrl:Ljava/lang/String;
    return-object v0
.end method

.method public final getMBle()Lcom/clj/fastble/data/BleDevice;
  .registers 2
  .line 61
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
    return-object v0
.end method

.method public final getType()Ljava/lang/String;
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->type:Ljava/lang/String;
    return-object v0
.end method

.method public initData()V
  .registers 6
  .line 76
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string/jumbo v1, "type"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, "RD"
  :L0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->type:Ljava/lang/String;
  .line 78
    const-string v1, "shifter"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    const/4 v1, -1
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 0
    if-eqz v0, :L8
  .line 79
    const-class v0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 80
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v0
    if-nez v0, :L1
    goto :L2
  :L1
    sget-object v1, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v0
    aget v1, v1, v0
  :L2
    packed-switch v1, :L18
  .line 94
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L7
  :L3
  .line 91
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L7
  :L4
  .line 88
    const-class v0, Lcom/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L7
  :L5
  .line 85
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L7
  :L6
  .line 82
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  :L7
  .line 97
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMShifterDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
    goto :L17
  :L8
  .line 99
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
  .line 100
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v0
    if-nez v0, :L9
    goto :L10
  :L9
    sget-object v1, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v0
    aget v1, v1, v0
  :L10
    packed-switch v1, :L19
  :L11
  .line 122
    const-class v0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 123
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L17
  :L12
  .line 106
    const-class v0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 107
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2606/DeviceManage2606Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L17
  :L13
  .line 102
    const-class v0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 103
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L17
  :L14
  .line 118
    const-class v0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 119
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L17
  :L15
  .line 114
    const-class v0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 115
    const-class v0, Lcom/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L17
  :L16
  .line 110
    const-class v0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 111
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;
    invoke-static { v0, v4, v3, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  :L17
  .line 127
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "getName(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    return-void
  :L18
  .packed-switch 1
    :L6
    :L6
    :L6
    :L5
    :L4
    :L3
  .end packed-switch
  :L19
  .packed-switch 1
    :L16
    :L16
    :L16
    :L11
    :L15
    :L14
    :L13
    :L12
  .end packed-switch
.end method

.method public initListener()V
  .registers 3
  .line 167
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->include5:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 174
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 5
  .line 66
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 67
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->include5:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->update_device:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$string;->updating_txt_2:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 69
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "downUrl"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, ""
  :L0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->downUrl:Ljava/lang/String;
  .line 70
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->downloadFile()V
  .line 72
    invoke-static { }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->getInstance()Lcom/ltwoo/estep/module/dfu/DfuUtils;
    move-result-object v0
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    move-object v2, p0
    check-cast v2, Lno/nordicsemi/android/dfu/DfuProgressListener;
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->setDfuProgressListener(Landroid/content/Context;Lno/nordicsemi/android/dfu/DfuProgressListener;)V
    return-void
.end method

.method public onBackPressed()V
  .registers 2
  .line 133
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result v0
    if-nez v0, :L0
  .line 134
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->finish()V
  .line 135
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onBackPressed()V
    return-void
  :L0
  .line 137
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->showBackDialog()V
    return-void
.end method

.method protected onDestroy()V
  .registers 4
  .line 441
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 442
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 443
    invoke-static { }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->getInstance()Lcom/ltwoo/estep/module/dfu/DfuUtils;
    move-result-object v0
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    move-object v2, p0
    check-cast v2, Lno/nordicsemi/android/dfu/DfuProgressListener;
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->dispose(Landroid/content/Context;Lno/nordicsemi/android/dfu/DfuProgressListener;)V
  .line 445
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->reset()V
    return-void
.end method

.method public onDeviceConnected(Ljava/lang/String;)V
  .registers 3
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public onDeviceConnecting(Ljava/lang/String;)V
  .registers 5
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 258
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$string;->updating_txt_3:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onDeviceDisconnected(Ljava/lang/String;)V
  .registers 3
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public onDeviceDisconnecting(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method public onDfuAborted(Ljava/lang/String;)V
  .registers 5
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 391
    new-instance p1, Landroid/os/Handler;
    invoke-direct { p1 }, Landroid/os/Handler;-><init>()V
    new-instance v0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$$ExternalSyntheticLambda1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
    const-wide/16 v1, 200
    invoke-virtual { p1, v0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public onDfuCompleted(Ljava/lang/String;)V
  .registers 8
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 302
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 303
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuBanner3:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->dfu_update_5:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 304
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivUpdating3:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 305
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating3:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$color;->white:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 307
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    const-string v0, "LTOST"
    check-cast v0, Ljava/lang/CharSequence;
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 0
    invoke-static { p1, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    const/4 v0, 1
    const/4 v4, -1
    if-eqz p1, :L10
  .line 308
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    sget-object v5, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2300:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { p1, v5, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L0
  .line 309
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    sget-object v5, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2902:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { p1, v5, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L0
  .line 310
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    sget-object v5, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2101:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { p1, v5, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L0
  .line 311
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    sget-object v5, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2103:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { p1, v5, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L0
  .line 312
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    sget-object v5, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_3001:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-static { p1, v5, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L22
  :L0
  .line 314
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 315
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    if-nez p1, :L1
    goto :L2
  :L1
    sget-object v4, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result p1
    aget v4, v4, p1
  :L2
    packed-switch v4, :L24
  :L3
  .line 332
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L9
  :L4
  .line 320
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L9
  :L5
  .line 317
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L9
  :L6
  .line 329
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L9
  :L7
  .line 326
    const-class p1, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L9
  :L8
  .line 323
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  :L9
  .line 335
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v2, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 336
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v2, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 337
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 338
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
    goto/16 :L22
  :L10
  .line 342
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->updateEquipmentVersion()V
  .line 344
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    if-nez p1, :L11
    goto :L12
  :L11
    sget-object v4, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result p1
    aget v4, v4, p1
  :L12
    packed-switch v4, :L25
  :L13
  .line 367
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L21
  :L14
  .line 355
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L21
  :L15
  .line 352
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L21
  :L16
  .line 349
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L21
  :L17
  .line 346
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L21
  :L18
  .line 364
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L21
  :L19
  .line 361
    const-class p1, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L21
  :L20
  .line 358
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  :L21
  .line 370
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v2, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 371
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v2, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 372
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 373
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  :L22
  .line 376
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object p1
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateDfuFileName()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "/"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/blankj/utilcode/util/FileUtils;->delete(Ljava/lang/String;)Z
  .line 377
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->resumed:Z
    if-eqz p1, :L23
  .line 379
    new-instance p1, Landroid/os/Handler;
    invoke-direct { p1 }, Landroid/os/Handler;-><init>()V
    new-instance v0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
    const-wide/16 v1, 200
    invoke-virtual { p1, v0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L23
    return-void
  :L24
  .packed-switch 1
    :L8
    :L8
    :L8
    :L3
    :L7
    :L6
    :L3
    :L3
    :L5
    :L5
    :L4
  .end packed-switch
  :L25
  .packed-switch 1
    :L20
    :L20
    :L20
    :L13
    :L19
    :L18
    :L17
    :L16
    :L15
    :L15
    :L14
  .end packed-switch
.end method

.method public onDfuProcessStarted(Ljava/lang/String;)V
  .registers 3
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public onDfuProcessStarting(Ljava/lang/String;)V
  .registers 5
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 266
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 267
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuBanner2:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->dfu_update_3:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 268
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivUpdating2:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 269
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$color;->white:I
    invoke-static { v0, v1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 270
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuArrow:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->dfu_next:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 271
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " 0%"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public onEnablingDfuMode(Ljava/lang/String;)V
  .registers 3
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public onError(Ljava/lang/String;IILjava/lang/String;)V
  .registers 11
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 400
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating3:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$color;->dfuDark:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 401
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->dfu_update_error:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 402
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 403
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 405
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 406
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->fail:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 408
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 409
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 410
    sget v5, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$onError$1;
    move-object v4, p0
    move v1, p2
    move v2, p3
    move-object v3, p4
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$onError$1;-><init>(IILjava/lang/String;Lcom/ltwoo/estep/module/dfu/UpdatingActivity;I)V
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 427
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public onFirmwareValidating(Ljava/lang/String;)V
  .registers 3
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method protected onPause()V
  .registers 2
  .line 436
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onPause()V
    const/4 v0, 0
  .line 437
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->resumed:Z
    return-void
.end method

.method public onProgressChanged(Ljava/lang/String;IFFII)V
  .registers 7
    const-string p3, "deviceAddress"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 289
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget p3, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p0, p3 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p3
    new-instance p4, Ljava/lang/StringBuilder;
    invoke-direct { p4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p4, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    const-string p4, " ("
    invoke-virtual { p3, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, "%)"
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    check-cast p2, Ljava/lang/CharSequence;
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method protected onResume()V
  .registers 2
  .line 431
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onResume()V
    const/4 v0, 1
  .line 432
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->resumed:Z
    return-void
.end method

.method public final setDeviceName(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 63
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    return-void
.end method

.method public final setDownUrl(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 60
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public final setMBle(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
  .line 61
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
    return-void
.end method

.method public final setType(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 62
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->type:Ljava/lang/String;
    return-void
.end method

.method public final updateEquipmentVersion()V
  .registers 5
  .line 449
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
  .line 450
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "snNumber"
    iget-object v3, p0, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;->deviceName:Ljava/lang/String;
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
  .line 449
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->updateEquipmentVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 451
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 452
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 453
    new-instance v1, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$updateEquipmentVersion$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/UpdatingActivity$updateEquipmentVersion$1;-><init>(Lcom/ltwoo/estep/module/dfu/UpdatingActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method
