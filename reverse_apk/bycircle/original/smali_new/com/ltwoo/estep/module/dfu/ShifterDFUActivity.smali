.class public final Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.implements Lno/nordicsemi/android/dfu/DfuProgressListener;
.source "ShifterDFUActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;",
    ">;",
    "Lno/nordicsemi/android/dfu/DfuProgressListener;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nShifterDFUActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ShifterDFUActivity.kt\ncom/ltwoo/estep/module/dfu/ShifterDFUActivity\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,435:1\n1198#2,2:436\n*S KotlinDebug\n*F\n+ 1 ShifterDFUActivity.kt\ncom/ltwoo/estep/module/dfu/ShifterDFUActivity\n*L\n397#1:436,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0010\u0007\n\u0002\u0008\u0011\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u00020\u0003B\u0007\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u001a\u001a\u00020\u001bH\u0016J\u0008\u0010\u001c\u001a\u00020\u001bH\u0016J\u001a\u0010\u001d\u001a\u00020\u00072\u0006\u0010\u001e\u001a\u00020\u001f2\u0008\u0010 \u001a\u0004\u0018\u00010!H\u0016J\u0008\u0010\"\u001a\u00020\u001bH\u0002J\u0008\u0010#\u001a\u00020\u001bH\u0016J\u0008\u0010$\u001a\u00020\u001bH\u0002J\u0010\u0010%\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\tH\u0016J\u0010\u0010'\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\tH\u0016J\u0010\u0010(\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\tH\u0017J\u0010\u0010)\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\tH\u0016J\u0010\u0010*\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\tH\u0016J8\u0010+\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\t2\u0006\u0010,\u001a\u00020\u001f2\u0006\u0010-\u001a\u00020.2\u0006\u0010/\u001a\u00020.2\u0006\u00100\u001a\u00020\u001f2\u0006\u00101\u001a\u00020\u001fH\u0017J\u0010\u00102\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\tH\u0016J\u0012\u00103\u001a\u00020\u001b2\u0008\u0010&\u001a\u0004\u0018\u00010\tH\u0016J\u0010\u00104\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\tH\u0016J\u0010\u00105\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\tH\u0016J\u0010\u00106\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\tH\u0016J*\u00107\u001a\u00020\u001b2\u0006\u0010&\u001a\u00020\t2\u0006\u00108\u001a\u00020\u001f2\u0006\u00109\u001a\u00020\u001f2\u0008\u0010:\u001a\u0004\u0018\u00010\tH\u0016J\u0008\u0010;\u001a\u00020\u001bH\u0014J\u0008\u0010<\u001a\u00020\u001bH\u0014J\u0008\u0010=\u001a\u00020\u001bH\u0014J\u0008\u0010>\u001a\u00020\u001bH\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0008\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\rR\u001c\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011\"\u0004\u0008\u0012\u0010\u0013R\u001a\u0010\u0014\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u000b\"\u0004\u0008\u0016\u0010\rR\u001a\u0010\u0017\u001a\u00020\tX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u000b\"\u0004\u0008\u0019\u0010\r\u00a8\u0006?"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;",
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
    "onKeyDown",
    "keyCode",
    "",
    "event",
    "Landroid/view/KeyEvent;",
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
    "getUpdateInfo",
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

.method public static synthetic $r8$lambda$1U7moXsFN20aOwky0Ez1OQENy9Q(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$8Hj0yDiH6tiMwoDU6m0E9525IJI(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->onDfuCompleted$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$E\u002deMPDKSaccvts\u002dOXPRjssnGYOA(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$_JvLLT8zu8V030LpAxhzWcLX6ek(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->onDfuAborted$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$l8rKDoxEboN68WuttzECduDenU0(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->initListener$lambda$3(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$pOCLNFVWdXPe049aSQUFUVVBhUE(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 56
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 58
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->downUrl:Ljava/lang/String;
  .line 60
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->type:Ljava/lang/String;
  .line 61
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->deviceName:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
  .registers 1
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    return-object p0
.end method

.method private final downloadFile()V
  .registers 5
  .line 153
    sget-object v0, Lcom/ltwoo/estep/utils/DownLoadUtil;->INSTANCE:Lcom/ltwoo/estep/utils/DownLoadUtil;
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->downUrl:Ljava/lang/String;
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object v2
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateDfuFileName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/DownLoadUtil;->createDownloadTask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$downloadFile$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$downloadFile$1;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
    check-cast v1, Lcom/liulishuo/okdownload/DownloadListener;
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/DownloadTask;->enqueue(Lcom/liulishuo/okdownload/DownloadListener;)V
    return-void
.end method

.method private final getUpdateInfo()V
  .registers 8
  .line 393
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFirmware_version()Ljava/lang/String;
    move-result-object v0
  .line 395
    new-instance v1, Lkotlin/jvm/internal/Ref$ObjectRef;
    invoke-direct { v1 }, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V
    const-string v2, ""
    iput-object v2, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    const/4 v2, 3
  .line 396
    invoke-static { v0, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->addZeroForNum(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v0
  .line 397
    check-cast v0, Ljava/lang/CharSequence;
    const/4 v2, 0
    move v3, v2
  :L0
  .line 436
    invoke-interface { v0 }, Ljava/lang/CharSequence;->length()I
    move-result v4
    if-ge v3, v4, :L1
    invoke-interface { v0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v4
  .line 398
    iget-object v5, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, "."
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    iput-object v4, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
  .line 400
    iget-object v0, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast v0, Ljava/lang/String;
    const/4 v3, 1
    invoke-virtual { v0, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    const-string v4, "substring(...)"
    invoke-static { v0, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v4, Ljava/lang/StringBuilder;
    const-string/jumbo v5, "v"
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
  .line 402
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v4, 2
  .line 403
    new-array v4, v4, [Lkotlin/Pair;
    sget-object v5, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v5
    invoke-static { v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v5 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v5
    const-string v6, "snNumber"
    invoke-static { v6, v5 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v5
    aput-object v5, v4, v2
    const-string v2, "srVersion"
    iget-object v5, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    invoke-static { v2, v5 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    aput-object v2, v4, v3
    invoke-static { v4 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v2
  .line 402
    invoke-interface { v0, v2 }, Lcom/ltwoo/estep/api/ApiService;->getSoftRollVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 404
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 405
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v2
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 406
    new-instance v2, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$getUpdateInfo$2;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$getUpdateInfo$2;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
  .registers 2
  .line 135
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L0
  .line 136
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->finish()V
    return-void
  :L0
  .line 138
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->showBackDialog()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
  .registers 2
  .line 142
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
  .registers 2
  .line 145
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Landroid/view/View;)V
  .registers 2
  .line 148
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getUpdateInfo()V
    return-void
.end method

.method private final static onDfuAborted$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
  .registers 4
  .line 336
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->dfu_aborted:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 337
    const-string v0, "notification"
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    const-string v0, "null cannot be cast to non-null type android.app.NotificationManager"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Landroid/app/NotificationManager;
    const/16 v0, 283
  .line 338
    invoke-virtual { p0, v0 }, Landroid/app/NotificationManager;->cancel(I)V
    return-void
.end method

.method private final static onDfuCompleted$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
  .registers 4
  .line 323
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 325
    const-string v0, "notification"
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    const-string v0, "null cannot be cast to non-null type android.app.NotificationManager"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Landroid/app/NotificationManager;
    const/16 v0, 283
  .line 326
    invoke-virtual { p0, v0 }, Landroid/app/NotificationManager;->cancel(I)V
    return-void
.end method

.method private final showBackDialog()V
  .registers 4
  .line 109
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 110
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 111
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v2, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$showBackDialog$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$showBackDialog$1;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 129
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public final getDeviceName()Ljava/lang/String;
  .registers 2
  .line 61
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->deviceName:Ljava/lang/String;
    return-object v0
.end method

.method public final getDownUrl()Ljava/lang/String;
  .registers 2
  .line 58
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->downUrl:Ljava/lang/String;
    return-object v0
.end method

.method public final getMBle()Lcom/clj/fastble/data/BleDevice;
  .registers 2
  .line 59
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
    return-object v0
.end method

.method public final getType()Ljava/lang/String;
  .registers 2
  .line 60
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->type:Ljava/lang/String;
    return-object v0
.end method

.method public initData()V
  .registers 6
  .line 74
    const-class v0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 0
    invoke-static { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 75
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, -1
    goto :L1
  :L0
    sget-object v4, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result v0
    aget v0, v4, v0
  :L1
    const/4 v4, 1
    if-eq v0, v4, :L4
    if-eq v0, v2, :L4
    const/4 v4, 3
    if-eq v0, v4, :L4
    const/4 v4, 4
    if-eq v0, v4, :L3
    const/4 v4, 5
    if-eq v0, v4, :L2
  .line 86
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
    invoke-static { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L5
  :L2
  .line 83
    const-class v0, Lcom/ltwoo/estep/module/device/detail_7402/DeviceManage7402Activity;
    invoke-static { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L5
  :L3
  .line 80
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;
    invoke-static { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L5
  :L4
  .line 77
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2201/DeviceManage2201Activity;
    invoke-static { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  :L5
  .line 89
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMShifterDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
  .line 90
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "getName(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->deviceName:Ljava/lang/String;
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 134
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->include5:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 141
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 144
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdateOther:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 147
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdateRd:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 5
  .line 64
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->include5:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->update_device:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 66
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$string;->updating_txt_2:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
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
  .line 67
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "downUrl"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, ""
  :L0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->downUrl:Ljava/lang/String;
  .line 68
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->downloadFile()V
  .line 70
    invoke-static { }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->getInstance()Lcom/ltwoo/estep/module/dfu/DfuUtils;
    move-result-object v0
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    move-object v2, p0
    check-cast v2, Lno/nordicsemi/android/dfu/DfuProgressListener;
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->setDfuProgressListener(Landroid/content/Context;Lno/nordicsemi/android/dfu/DfuProgressListener;)V
    return-void
.end method

.method protected onDestroy()V
  .registers 4
  .line 384
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 385
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 386
    invoke-static { }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->getInstance()Lcom/ltwoo/estep/module/dfu/DfuUtils;
    move-result-object v0
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    move-object v2, p0
    check-cast v2, Lno/nordicsemi/android/dfu/DfuProgressListener;
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->dispose(Landroid/content/Context;Lno/nordicsemi/android/dfu/DfuProgressListener;)V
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
  .line 231
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$string;->updating_txt_3:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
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
  .line 334
    new-instance p1, Landroid/os/Handler;
    invoke-direct { p1 }, Landroid/os/Handler;-><init>()V
    new-instance v0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda5;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
    const-wide/16 v1, 200
    invoke-virtual { p1, v0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public onDfuCompleted(Ljava/lang/String;)V
  .registers 7
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 275
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 276
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->ivDfuBanner3:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->dfu_update_5:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 277
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->ivUpdating3:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 278
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdating3:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$color;->white:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 280
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    const-string v0, "LTOST"
    check-cast v0, Ljava/lang/CharSequence;
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 0
    invoke-static { p1, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L9
  .line 281
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2300:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { p1, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L0
  .line 282
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2902:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { p1, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L0
  .line 283
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2101:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { p1, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L0
  .line 284
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2103:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { p1, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-nez p1, :L0
  .line 285
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->deviceName:Ljava/lang/String;
    check-cast p1, Ljava/lang/CharSequence;
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_3001:Lcom/ltwoo/estep/ble/DeviceType;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { p1, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L9
  :L0
  .line 286
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFirmware_version()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    const/16 v0, 8
    if-gt p1, v0, :L1
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v4, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p1, v4, :L1
  .line 287
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 288
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdateOther:Landroid/widget/TextView;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 289
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdateRd:Landroid/widget/TextView;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    goto :L9
  :L1
  .line 293
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 294
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    if-nez p1, :L2
    const/4 p1, -1
    goto :L3
  :L2
    sget-object v0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result p1
    aget p1, v0, p1
  :L3
    packed-switch p1, :L11
  .line 308
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L8
  :L4
  .line 296
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L8
  :L5
  .line 305
    const-class p1, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L8
  :L6
  .line 302
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    goto :L8
  :L7
  .line 299
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
    invoke-static { p1, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  :L8
  .line 311
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 312
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 313
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 314
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  :L9
  .line 319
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
  .line 320
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->resumed:Z
    if-eqz p1, :L10
  .line 322
    new-instance p1, Landroid/os/Handler;
    invoke-direct { p1 }, Landroid/os/Handler;-><init>()V
    new-instance v0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda4;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;)V
    const-wide/16 v1, 200
    invoke-virtual { p1, v0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L10
    return-void
  :L11
  .packed-switch 1
    :L7
    :L7
    :L7
    :L6
    :L5
    :L4
    :L4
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
  .line 239
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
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
  .line 240
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->ivDfuBanner2:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->dfu_update_3:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 241
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->ivUpdating2:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 242
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$color;->white:I
    invoke-static { v0, v1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 243
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->ivDfuArrow:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->dfu_next:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 244
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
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
  .line 343
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdating3:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$color;->dfuDark:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 344
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->dfu_update_error:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 345
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 346
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 348
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 349
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->fail:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 351
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 352
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 353
    sget v5, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$onError$1;
    move-object v4, p0
    move v1, p2
    move v2, p3
    move-object v3, p4
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$onError$1;-><init>(IILjava/lang/String;Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;I)V
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 370
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public onFirmwareValidating(Ljava/lang/String;)V
  .registers 3
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 4
    const/4 v0, 4
    if-ne p1, v0, :L2
  .line 95
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    if-nez v0, :L2
  .line 96
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L0
  .line 97
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->finish()V
    goto :L1
  :L0
  .line 99
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->showBackDialog()V
  :L1
    const/4 p1, 1
    return p1
  :L2
  .line 103
    invoke-super { p0, p1, p2 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method protected onPause()V
  .registers 2
  .line 379
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onPause()V
    const/4 v0, 0
  .line 380
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->resumed:Z
    return-void
.end method

.method public onProgressChanged(Ljava/lang/String;IFFII)V
  .registers 7
    const-string p3, "deviceAddress"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 262
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActShifterDfuUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget p3, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p0, p3 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getString(I)Ljava/lang/String;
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
  .line 374
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onResume()V
    const/4 v0, 1
  .line 375
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->resumed:Z
    return-void
.end method

.method public final setDeviceName(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 61
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->deviceName:Ljava/lang/String;
    return-void
.end method

.method public final setDownUrl(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 58
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public final setMBle(Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
  .line 59
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
    return-void
.end method

.method public final setType(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 60
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->type:Ljava/lang/String;
    return-void
.end method
