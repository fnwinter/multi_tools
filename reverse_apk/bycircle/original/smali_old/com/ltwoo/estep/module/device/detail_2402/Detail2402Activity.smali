.class public final Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "Detail2402Activity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0015\u001a\u00020\u000cH\u0002J\u0008\u0010\u0016\u001a\u00020\u0017H\u0002J\u001e\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\u000e2\u000c\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u001bH\u0016J\u001e\u0010\u001c\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\u000e2\u000c\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u001bH\u0016J\u0008\u0010\u001d\u001a\u00020\u0017H\u0002J\u0008\u0010\u001e\u001a\u00020\u0017H\u0002J\u0010\u0010\u001f\u001a\u00020\u00172\u0006\u0010 \u001a\u00020!H\u0007J\u0008\u0010\"\u001a\u00020\u0017H\u0017J\u0008\u0010(\u001a\u00020\u0017H\u0002J\u0008\u0010)\u001a\u00020\u0017H\u0016J\u0008\u0010*\u001a\u00020\u0017H\u0016J\u0006\u0010+\u001a\u00020\u0017J\u0006\u0010,\u001a\u00020\u0017J\u0008\u0010-\u001a\u00020\u0017H\u0016J\u0008\u0010.\u001a\u00020\u0017H\u0014R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0019\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0011\u00a2\u0006\n\n\u0002\u0010\u0014\u001a\u0004\u0008\u0012\u0010\u0013R\u001a\u0010#\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008$\u0010%\"\u0004\u0008&\u0010'\u00a8\u0006/"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;",
    "<init>",
    "()V",
    "tempPassword",
    "",
    "getTempPassword",
    "()Ljava/lang/String;",
    "setTempPassword",
    "(Ljava/lang/String;)V",
    "needBinding",
    "",
    "backShiftTimes",
    "",
    "frontShiftTimes",
    "PERMISSION",
    "",
    "getPERMISSION",
    "()[Ljava/lang/String;",
    "[Ljava/lang/String;",
    "hasPermission",
    "checkPermission",
    "",
    "onPermissionsDenied",
    "requestCode",
    "perms",
    "",
    "onPermissionsGranted",
    "setLog",
    "android11CheckExternalStorageManager",
    "onEvent",
    "event",
    "Lcom/ltwoo/estep/module/device/detail_2501/event/PasswordEvent;",
    "initData",
    "tryCount",
    "getTryCount",
    "()I",
    "setTryCount",
    "(I)V",
    "getFirmwareVersion",
    "initView",
    "initListener",
    "addEquipment",
    "saveEquipmentData",
    "finish",
    "onDestroy",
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

.field private final PERMISSION:[Ljava/lang/String;

.field private backShiftTimes:I

.field private frontShiftTimes:I

.field private needBinding:Z

.field private tempPassword:Ljava/lang/String;

.field private tryCount:I

.method public static synthetic $r8$lambda$4JOWpEiKmf3g167sy37\u002d6JJ4lgw(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Z
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->initView$lambda$1(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Z
    move-result p0
    return p0
.end method

.method public static synthetic $r8$lambda$YW4JkWoZmHl2lCkewg2hVrFpx1g(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$i8Gl1DMx\u002dtVKxoshbC1AtJSql7s(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getFirmwareVersion$lambda$0(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$qMMfrFezh8p3eFJrdeSZU4eNaQ8(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 4
  .line 48
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 50
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->tempPassword:Ljava/lang/String;
    const/4 v0, 1
  .line 58
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"
    aput-object v2, v0, v1
  .line 57
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->PERMISSION:[Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;
  .registers 1
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;
    return-object p0
.end method

.method public final static synthetic access$getFirmwareVersion(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
  .registers 1
  .line 48
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getFirmwareVersion()V
    return-void
.end method

.method public final static synthetic access$getNeedBinding$p(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)Z
  .registers 1
  .line 48
    iget-boolean p0, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->needBinding:Z
    return p0
.end method

.method public final static synthetic access$setFrontShiftTimes$p(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;I)V
  .registers 2
  .line 48
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->frontShiftTimes:I
    return-void
.end method

.method private final android11CheckExternalStorageManager()V
  .registers 2
  .line 99
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isAndroid11()Z
    move-result v0
    if-eqz v0, :L0
  .line 100
    invoke-static { }, Landroid/os/Environment;->isExternalStorageManager()Z
    move-result v0
    if-eqz v0, :L1
  .line 101
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->setLog()V
    goto :L1
  :L0
  .line 104
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->setLog()V
  :L1
    return-void
.end method

.method private final checkPermission()V
  .registers 5
  .line 71
    move-object v0, p0
    check-cast v0, Landroid/app/Activity;
  .line 72
    sget v1, Lcom/ltwoo/estep/R$string;->requires_the_following_permissions:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
  .line 74
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->PERMISSION:[Ljava/lang/String;
    array-length v3, v2
    invoke-static { v2, v3 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [Ljava/lang/String;
    const/4 v3, 0
  .line 70
    invoke-static { v0, v1, v3, v2 }, Lpub/devrel/easypermissions/EasyPermissions;->requestPermissions(Landroid/app/Activity;Ljava/lang/String;I[Ljava/lang/String;)V
    return-void
.end method

.method private final getFirmwareVersion()V
  .registers 4
  .line 140
    iget v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->tryCount:I
    const/4 v1, 2
    if-ne v0, v1, :L0
  .line 141
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 142
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->get_device_info_failed:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 143
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->finish()V
    return-void
  :L0
  .line 146
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$$ExternalSyntheticLambda2;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
    const-wide/16 v1, 100
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method

.method private final static getFirmwareVersion$lambda$0(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
  .registers 7
  .line 147
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_200100()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$getFirmwareVersion$1$1;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$getFirmwareVersion$1$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
    check-cast v2, Lcom/clj/fastble/callback/BleWriteCallback;
    const/4 v4, 4
    const/4 v5, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final hasPermission()Z
  .registers 4
  .line 62
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->PERMISSION:[Ljava/lang/String;
    array-length v2, v1
    invoke-static { v1, v2 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [Ljava/lang/String;
    invoke-static { v0, v1 }, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;Landroid/view/View;)V
  .registers 2
  .line 389
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;Landroid/view/View;)V
  .registers 8
  .line 392
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_210100()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 394
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/device/detail_2402/DeviceManage2402Activity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 395
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "version"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 393
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initView$lambda$1(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Z
  .registers 1
  .line 163
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    const/4 p0, 0
    return p0
.end method

.method private final setLog()V
  .registers 3
  .line 88
    invoke-static { }, Lcom/blankj/utilcode/util/LogUtils;->getConfig()Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
  .line 89
    invoke-static { }, Lcom/blankj/utilcode/util/PathUtils;->getExternalStoragePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setDir(Ljava/lang/String;)Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
    const/4 v1, 0
  .line 90
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setBorderSwitch(Z)Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
  .line 91
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setLogHeadSwitch(Z)Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
    const/4 v1, 1
  .line 92
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setLog2FileSwitch(Z)Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
    const/4 v1, 3
  .line 93
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setSaveDays(I)Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
    const/4 v1, 6
  .line 94
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setConsoleFilter(I)Lcom/blankj/utilcode/util/LogUtils$Config;
    return-void
.end method

.method public final addEquipment()V
  .registers 5
  .line 404
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 405
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v2 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "snNumber"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 406
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "name"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 407
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "version"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 408
    sget-object v2, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/InstructChar;->getCHAR_DEVICE_ID()Ljava/lang/String;
    move-result-object v2
    const-string v3, "deviceId"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 409
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v2
    if-eqz v2, :L0
    invoke-virtual { v2 }, Lcom/clj/fastble/data/BleDevice;->getMac()Ljava/lang/String;
    move-result-object v2
    if-nez v2, :L1
  :L0
    const-string v2, ""
  :L1
    const-string v3, "mac"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 410
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleTool;->getPassword()Ljava/lang/String;
    move-result-object v2
    const-string v3, "password"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 411
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->addEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 412
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 413
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 414
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$addEquipment$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$addEquipment$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public finish()V
  .registers 8
  .line 474
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstance()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isShow()Z
    move-result v0
    if-eqz v0, :L0
  .line 475
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  :L0
  .line 477
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->needBinding:Z
    if-eqz v0, :L1
  .line 478
    const-class v0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
  :L1
  .line 481
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v0
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_210100()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const/4 v5, 6
    const/4 v6, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-static/range { v1 .. v6 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 482
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->clearCharacterCallback(Lcom/clj/fastble/data/BleDevice;)V
  .line 483
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v0
    if-eqz v0, :L2
  .line 484
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->disconnect(Lcom/clj/fastble/data/BleDevice;)V
  :L2
  .line 486
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->reset()V
  .line 487
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->reset()V
  .line 488
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->finish()V
    return-void
.end method

.method public final getPERMISSION()[Ljava/lang/String;
  .registers 2
  .line 57
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->PERMISSION:[Ljava/lang/String;
    return-object v0
.end method

.method public final getTempPassword()Ljava/lang/String;
  .registers 2
  .line 50
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->tempPassword:Ljava/lang/String;
    return-object v0
.end method

.method public final getTryCount()I
  .registers 2
  .line 138
    iget v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->tryCount:I
    return v0
.end method

.method public initData()V
  .registers 7
  .line 116
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 117
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getEnvironment()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->DEBUG:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    if-ne v0, v1, :L1
  .line 118
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->hasPermission()Z
    move-result v0
    if-nez v0, :L0
  .line 119
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->checkPermission()V
    goto :L1
  :L0
  .line 121
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->android11CheckExternalStorageManager()V
  :L1
  .line 124
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L2
    const-string v0, "000000"
  :L2
  .line 125
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v2, Lcom/ltwoo/estep/R$string;->device_detail_title:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v3
    add-int/lit8 v3, v3, -6
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v4
    invoke-virtual { v0, v3, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    const-string v3, "substring(...)"
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "-"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 126
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v2, "model"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, ""
    if-eqz v1, :L3
    check-cast v1, Ljava/lang/CharSequence;
    goto :L4
  :L3
    move-object v1, v2
    check-cast v1, Ljava/lang/CharSequence;
  :L4
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 128
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "needBinding"
    const/4 v3, 0
    invoke-virtual { v0, v1, v3 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->needBinding:Z
  .line 129
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v4, "password"
    invoke-virtual { v1, v4 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :L5
    const-string v1, "000"
  :L5
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/ble/BleTool;->setPassword(Ljava/lang/String;)V
  .line 132
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getPassword()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
  :L6
    if-ge v3, v1, :L7
    invoke-virtual { v0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    const/16 v5, 16
  .line 133
    invoke-static { v5 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v5
    invoke-static { v4, v5 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object v4
    const-string v5, "toString(...)"
    invoke-static { v4, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    add-int/lit8 v3, v3, 1
    goto :L6
  :L7
  .line 135
    sget-object v0, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v0, v2 }, Lcom/ltwoo/estep/ble/InstructChar;->setSEND_PASSWORD(Ljava/lang/String;)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 389
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 390
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2402DeviceDetailBinding;->ivManage:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 6
  .line 162
    sget v0, Lcom/ltwoo/estep/R$string;->loading:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$$ExternalSyntheticLambda3;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$$ExternalSyntheticLambda3;-><init>()V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 170
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 171
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
  .line 172
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    invoke-virtual { v2 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v2
  .line 173
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->TX_CHARACTERISTIC:Ljava/util/UUID;
    invoke-virtual { v3 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
  .line 174
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$initView$2;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$initView$2;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleNotifyCallback;
  .line 170
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleNotifyCallback;)V
    return-void
.end method

.method protected onDestroy()V
  .registers 2
  .line 493
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/BleManager;->destroy()V
  .line 494
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
  .line 495
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/module/device/detail_2501/event/PasswordEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 3
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 111
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2501/event/PasswordEvent;->password:Ljava/lang/String;
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->tempPassword:Ljava/lang/String;
    return-void
.end method

.method public onPermissionsDenied(ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string p1, "perms"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public onPermissionsGranted(ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "perms"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 83
    invoke-super { p0, p1, p2 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onPermissionsGranted(ILjava/util/List;)V
  .line 84
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->android11CheckExternalStorageManager()V
    return-void
.end method

.method public final saveEquipmentData()V
  .registers 5
  .line 445
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 446
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v2 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "snNumber"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 447
    iget v2, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->frontShiftTimes:I
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "forwardDialNum"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 448
    iget v2, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->backShiftTimes:I
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "dialBackNum"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 449
    sget-object v2, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getSpeed()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "quickSeparation"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 450
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->saveEquipmentData(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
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
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$saveEquipmentData$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity$saveEquipmentData$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final setTempPassword(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 50
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->tempPassword:Ljava/lang/String;
    return-void
.end method

.method public final setTryCount(I)V
  .registers 2
  .line 138
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;->tryCount:I
    return-void
.end method
