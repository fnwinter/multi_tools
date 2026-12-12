.class public final Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.implements Lno/nordicsemi/android/dfu/DfuProgressListener;
.source "DFUAndOTAUpdatingActivity.kt"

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
    "\u0000h\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000b\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0010\u0012\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0010\u0007\n\u0002\u0008\u0014\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u00020\u0003B\u0007\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010)\u001a\u00020*H\u0016J\u0008\u0010+\u001a\u00020*H\u0016J\u001a\u0010,\u001a\u00020\t2\u0006\u0010-\u001a\u00020\u00152\u0008\u0010.\u001a\u0004\u0018\u00010/H\u0016J\u0008\u00100\u001a\u00020*H\u0002J\u0008\u00101\u001a\u00020*H\u0016J\u0010\u00102\u001a\u00020*2\u0006\u0010.\u001a\u000203H\u0007J\u0006\u00104\u001a\u00020*J\u0006\u00105\u001a\u00020*J\u0008\u00106\u001a\u00020*H\u0002J\u0010\u00107\u001a\u00020*2\u0006\u00108\u001a\u00020\u0007H\u0002J\u0008\u00109\u001a\u00020*H\u0002J\u0010\u0010:\u001a\u00020*2\u0006\u0010;\u001a\u00020\u0007H\u0016J\u0010\u0010<\u001a\u00020*2\u0006\u0010;\u001a\u00020\u0007H\u0016J\u0010\u0010=\u001a\u00020*2\u0006\u0010;\u001a\u00020\u0007H\u0016J\u0010\u0010>\u001a\u00020*2\u0006\u0010;\u001a\u00020\u0007H\u0016J\u0010\u0010?\u001a\u00020*2\u0006\u0010;\u001a\u00020\u0007H\u0016J8\u0010@\u001a\u00020*2\u0006\u0010;\u001a\u00020\u00072\u0006\u0010A\u001a\u00020\u00152\u0006\u0010B\u001a\u00020C2\u0006\u0010D\u001a\u00020C2\u0006\u0010E\u001a\u00020\u00152\u0006\u0010F\u001a\u00020\u0015H\u0016J\u0010\u0010G\u001a\u00020*2\u0006\u0010;\u001a\u00020\u0007H\u0016J\u0012\u0010H\u001a\u00020*2\u0008\u0010;\u001a\u0004\u0018\u00010\u0007H\u0016J\u0010\u0010I\u001a\u00020*2\u0006\u0010;\u001a\u00020\u0007H\u0016J\u0010\u0010J\u001a\u00020*2\u0006\u0010;\u001a\u00020\u0007H\u0016J\u0010\u0010K\u001a\u00020*2\u0006\u0010;\u001a\u00020\u0007H\u0016J*\u0010L\u001a\u00020*2\u0006\u0010;\u001a\u00020\u00072\u0006\u0010M\u001a\u00020\u00152\u0006\u0010N\u001a\u00020\u00152\u0008\u0010O\u001a\u0004\u0018\u00010\u0007H\u0016J\u0008\u0010P\u001a\u00020*H\u0002J\u0008\u0010Q\u001a\u00020*H\u0014J\u0008\u0010R\u001a\u00020*H\u0014J\u0008\u0010S\u001a\u00020*H\u0014J\u0006\u0010T\u001a\u00020*J\u0018\u0010U\u001a\u00020*2\u0006\u0010V\u001a\u00020\u001c2\u0006\u0010\u001e\u001a\u00020\u0015H\u0002R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u000b\u001a\u00020\u0007X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0010\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\rR\u0011\u0010\u0012\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\rR\u001a\u0010\u0014\u001a\u00020\u0015X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019R\u001e\u0010\u001a\u001a\u0012\u0012\u0004\u0012\u00020\u001c0\u001bj\u0008\u0012\u0004\u0012\u00020\u001c`\u001dX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010$\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010%\u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010&\u001a\u00020\u0015X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008'\u0010\u0017\"\u0004\u0008(\u0010\u0019\u00a8\u0006W"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActUpdatingBinding;",
    "Lno/nordicsemi/android/dfu/DfuProgressListener;",
    "<init>",
    "()V",
    "TAG",
    "",
    "resumed",
    "",
    "sn",
    "downUrl",
    "getDownUrl",
    "()Ljava/lang/String;",
    "setDownUrl",
    "(Ljava/lang/String;)V",
    "originalFilePath",
    "getOriginalFilePath",
    "unzipPath",
    "getUnzipPath",
    "updatingProgress",
    "",
    "getUpdatingProgress",
    "()I",
    "setUpdatingProgress",
    "(I)V",
    "otaArray",
    "Ljava/util/ArrayList;",
    "",
    "Lkotlin/collections/ArrayList;",
    "address",
    "sendNum",
    "OTAFile",
    "Ljava/io/File;",
    "timer",
    "Ljava/util/Timer;",
    "filesResendNum",
    "DFUFile",
    "upgradeCategory",
    "getUpgradeCategory",
    "setUpgradeCategory",
    "initData",
    "",
    "initView",
    "onKeyDown",
    "keyCode",
    "event",
    "Landroid/view/KeyEvent;",
    "showBackDialog",
    "initListener",
    "onEvent",
    "Lcom/ltwoo/estep/ble/BleAnswerEvent;",
    "timerCancel",
    "timerStart",
    "deleteUpdateFile",
    "showErrorDialog",
    "msgType",
    "fdUpdateError",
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
    "downloadFile",
    "onResume",
    "onPause",
    "onDestroy",
    "updateEquipmentVersion",
    "sendByteInstruct",
    "instruct",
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

.field private DFUFile:Ljava/io/File;

.field private OTAFile:Ljava/io/File;

.field private final TAG:Ljava/lang/String;

.field private address:I

.field private downUrl:Ljava/lang/String;

.field private filesResendNum:I

.field private final originalFilePath:Ljava/lang/String;

.field private otaArray:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "[B>;"
    }
  .end annotation
.end field

.field private resumed:Z

.field private sendNum:I

.field private sn:Ljava/lang/String;

.field private timer:Ljava/util/Timer;

.field private final unzipPath:Ljava/lang/String;

.field private updatingProgress:I

.field private upgradeCategory:I

.method public static synthetic $r8$lambda$1KgOiqBxURhGlLZb_bIhbCvG8N0(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->onEvent$lambda$2(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$2Heyh4O6ridfOB1pNfAffdxyTSM(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->onDfuAborted$lambda$4(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$7EGOcK2K5Umb0YxndWp9pTazWTg(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$JMKlMuDjHWtKfsKZF7LlDB6cvYg(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$XU8OGnVR37\u002dUKUS8hN7lU5MHRsk(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->onDfuCompleted$lambda$3(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 4
  .line 68
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 69
    const-string v0, "DFUAndOTAUpdatingActivity"
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->TAG:Ljava/lang/String;
  .line 72
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sn:Ljava/lang/String;
  .line 73
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->downUrl:Ljava/lang/String;
  .line 76
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object v0
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateDfuFileName()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "/"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->originalFilePath:Ljava/lang/String;
  .line 78
    invoke-static { }, Lcom/blankj/utilcode/util/PathUtils;->getInternalAppCachePath()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/2202"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->unzipPath:Ljava/lang/String;
  .line 83
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    const/16 v0, 4096
  .line 84
    iput v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->address:I
  .line 87
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->timer:Ljava/util/Timer;
    const/4 v0, 2
  .line 96
    iput v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->upgradeCategory:I
    return-void
.end method

.method public final static synthetic access$deleteUpdateFile(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 1
  .line 68
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->deleteUpdateFile()V
    return-void
.end method

.method public final static synthetic access$getAddress$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)I
  .registers 1
  .line 68
    iget p0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->address:I
    return p0
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
  .registers 1
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    return-object p0
.end method

.method public final static synthetic access$getDFUFile$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)Ljava/io/File;
  .registers 1
  .line 68
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->DFUFile:Ljava/io/File;
    return-object p0
.end method

.method public final static synthetic access$getFilesResendNum$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)I
  .registers 1
  .line 68
    iget p0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->filesResendNum:I
    return p0
.end method

.method public final static synthetic access$getOTAFile$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)Ljava/io/File;
  .registers 1
  .line 68
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->OTAFile:Ljava/io/File;
    return-object p0
.end method

.method public final static synthetic access$getOtaArray$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)Ljava/util/ArrayList;
  .registers 1
  .line 68
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    return-object p0
.end method

.method public final static synthetic access$getSendNum$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)I
  .registers 1
  .line 68
    iget p0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sendNum:I
    return p0
.end method

.method public final static synthetic access$getSn$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)Ljava/lang/String;
  .registers 1
  .line 68
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sn:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$sendByteInstruct(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;[BI)V
  .registers 3
  .line 68
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sendByteInstruct([BI)V
    return-void
.end method

.method public final static synthetic access$setDFUFile$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Ljava/io/File;)V
  .registers 2
  .line 68
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->DFUFile:Ljava/io/File;
    return-void
.end method

.method public final static synthetic access$setFilesResendNum$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;I)V
  .registers 2
  .line 68
    iput p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->filesResendNum:I
    return-void
.end method

.method public final static synthetic access$setOTAFile$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Ljava/io/File;)V
  .registers 2
  .line 68
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->OTAFile:Ljava/io/File;
    return-void
.end method

.method public final static synthetic access$showErrorDialog(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Ljava/lang/String;)V
  .registers 2
  .line 68
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->showErrorDialog(Ljava/lang/String;)V
    return-void
.end method

.method private final deleteUpdateFile()V
  .registers 4
  .line 397
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object v0
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateDfuFileName()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "/"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/FileUtils;->delete(Ljava/lang/String;)Z
  .line 398
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->unzipPath:Ljava/lang/String;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/FileUtils;->deleteAllInDir(Ljava/lang/String;)Z
    return-void
.end method

.method private final downloadFile()V
  .registers 5
  .line 584
    sget-object v0, Lcom/ltwoo/estep/utils/DownLoadUtil;->INSTANCE:Lcom/ltwoo/estep/utils/DownLoadUtil;
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->downUrl:Ljava/lang/String;
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateFilePath()Ljava/lang/String;
    move-result-object v2
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getUpdateDfuFileName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/DownLoadUtil;->createDownloadTask(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$downloadFile$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$downloadFile$1;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    check-cast v1, Lcom/liulishuo/okdownload/DownloadListener;
    invoke-virtual { v0, v1 }, Lcom/liulishuo/okdownload/DownloadTask;->enqueue(Lcom/liulishuo/okdownload/DownloadListener;)V
    return-void
.end method

.method private final fdUpdateError()V
  .registers 4
  .line 428
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating3:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$color;->dfuDark:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 429
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->dfu_update_error:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 430
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 431
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 433
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 434
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->retry:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 436
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 437
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 438
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$fdUpdateError$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$fdUpdateError$1;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 453
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Landroid/view/View;)V
  .registers 2
  .line 199
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L0
  .line 200
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->finish()V
    goto :L1
  :L0
  .line 202
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->showBackDialog()V
  :L1
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Landroid/view/View;)V
  .registers 2
  .line 206
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->finish()V
    return-void
.end method

.method private final static onDfuAborted$lambda$4(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 4
  .line 545
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->dfu_aborted:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 546
    const-string v0, "notification"
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    const-string v0, "null cannot be cast to non-null type android.app.NotificationManager"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Landroid/app/NotificationManager;
    const/16 v0, 283
  .line 547
    invoke-virtual { p0, v0 }, Landroid/app/NotificationManager;->cancel(I)V
    return-void
.end method

.method private final static onDfuCompleted$lambda$3(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 4
  .line 533
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 535
    const-string v0, "notification"
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    const-string v0, "null cannot be cast to non-null type android.app.NotificationManager"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, Landroid/app/NotificationManager;
    const/16 v0, 283
  .line 536
    invoke-virtual { p0, v0 }, Landroid/app/NotificationManager;->cancel(I)V
    return-void
.end method

.method private final static onEvent$lambda$2(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 15
  .line 220
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    move-object v0, p0
    check-cast v0, Ljava/lang/CharSequence;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "22"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 0
    invoke-static { v0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    const-string v5, "get(...)"
    const/4 v6, 3
    const/16 v7, 18
    const/4 v8, 1
    const-string v9, "00"
    const-string v10, "substring(...)"
    const/16 v11, 20
    if-eqz v1, :L25
  .line 221
    invoke-virtual { p0, v7, v11 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    move-result v0
    const/16 v1, 16
    const/16 v7, 22
    packed-switch v0, :L31
    goto/16 :L30
  :L0
    const-string v0, "04"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L1
    goto/16 :L30
  :L1
  .line 297
    invoke-virtual { p0, v11, v7 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L3
  .line 298
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->TAG:Ljava/lang/String;
    const-string/jumbo p1, "\u524d\u62e8\u56fa\u4ef6\u66f4\u65b0\u8df3\u8f6c\u81f3\u5e94\u7528\u7a0b\u5e8f\u6210\u529f"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 300
    iget p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->upgradeCategory:I
    if-ne p0, v3, :L2
  .line 301
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuBanner3:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->dfu_update_5:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 302
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivUpdating3:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 303
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating3:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$color;->white:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getColor(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 307
    const-class p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    invoke-static { p0, v2, v3, v4 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 308
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 309
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 310
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 311
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    invoke-virtual { p0, v8 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 312
    sget-object p0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p0
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 314
    move-object p0, p2
    check-cast p0, Landroid/content/Context;
    sget p1, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, "getString(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 315
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->updateEquipmentVersion()V
  .line 316
    invoke-direct { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->deleteUpdateFile()V
    goto/16 :L30
  :L2
    if-ne p0, v6, :L30
  .line 318
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->DFUFile:Ljava/io/File;
    if-eqz p0, :L30
  .line 319
    invoke-static { }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->getInstance()Lcom/ltwoo/estep/module/dfu/DfuUtils;
    move-result-object p0
  .line 320
    move-object p1, p2
    check-cast p1, Landroid/content/Context;
  .line 321
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Lcom/clj/fastble/data/BleDevice;->getMac()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sn:Ljava/lang/String;
    iget-object p2, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->DFUFile:Ljava/io/File;
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p2
  .line 319
    invoke-virtual { p0, p1, v0, v1, p2 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->startUpdate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    goto/16 :L30
  :L3
  .line 326
    invoke-direct { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->fdUpdateError()V
    goto/16 :L30
  :L4
  .line 221
    const-string v0, "03"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L5
    goto/16 :L30
  :L5
  .line 284
    iget-object p1, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->OTAFile:Ljava/io/File;
    if-eqz p1, :L6
    invoke-static { p1 }, Lkotlin/io/FilesKt;->readBytes(Ljava/io/File;)[B
    move-result-object v4
  :L6
    if-eqz v4, :L30
  .line 286
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1, v4 }, Lcom/ltwoo/estep/ble/BleTool;->calculateCRC16\u002dBwKQO78([B)S
    move-result p1
    const/16 v0, 24
  .line 287
    invoke-virtual { p0, v11, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v1 }, Lkotlin/text/UStringsKt;->toUShort(Ljava/lang/String;I)S
    move-result p0
    if-ne p1, p0, :L7
  .line 288
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->TAG:Ljava/lang/String;
    const-string p1, "CRC\u6821\u9a8c\u6210\u529f"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 289
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_22050400000000()Ljava/lang/String;
    move-result-object p1
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto/16 :L30
  :L7
  .line 291
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->TAG:Ljava/lang/String;
    const-string/jumbo p1, "\u6587\u4ef6\u6821\u9a8c\u5931\u8d25"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 292
    const-string p0, "0x2203"
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->showErrorDialog(Ljava/lang/String;)V
    goto/16 :L30
  :L8
  .line 221
    const-string v0, "02"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L9
    goto/16 :L30
  :L9
  .line 249
    invoke-virtual { p0, v11, v7 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L17
  .line 250
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->TAG:Ljava/lang/String;
    const-string/jumbo p1, "\u524d\u62e8\u56fa\u4ef6\u64e6\u9664Flash\u6210\u529f"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 251
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    sget v0, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p2, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 252
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuBanner2:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->dfu_update_3:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 253
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivUpdating2:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 254
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    move-object p1, p2
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$color;->white:I
    invoke-static { p1, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 255
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuArrow:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->dfu_next:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 257
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->OTAFile:Ljava/io/File;
    if-eqz p0, :L10
    invoke-static { p0 }, Lkotlin/io/FilesKt;->readBytes(Ljava/io/File;)[B
    move-result-object v4
  :L10
  .line 261
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
    check-cast p0, Ljava/util/List;
    move p1, v2
  :L11
  .line 263
    invoke-static { v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    array-length v0, v4
    if-ge p1, v0, :L14
    add-int/lit16 v0, p1, 230
  .line 265
    array-length v1, v4
    if-le v0, v1, :L12
  .line 266
    array-length v1, v4
    goto :L13
  :L12
    move v1, v0
  :L13
  .line 268
    invoke-static { v4, p1, v1 }, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B
    move-result-object p1
  .line 269
    invoke-interface { p0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move p1, v0
    goto :L11
  :L14
  .line 272
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L15
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result p1
    if-eqz p1, :L16
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [B
  .line 273
    iget-object v0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L15
  :L16
  .line 275
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->TAG:Ljava/lang/String;
    iget-object p1, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 276
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " (0%)"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 277
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { p0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, [B
    iget p1, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->address:I
    invoke-direct { p2, p0, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sendByteInstruct([BI)V
    goto/16 :L30
  :L17
  .line 279
    const-string p0, "0x2202"
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->showErrorDialog(Ljava/lang/String;)V
    goto/16 :L30
  :L18
  .line 221
    const-string v0, "01"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L19
    goto/16 :L30
  :L19
  .line 232
    invoke-virtual { p0, v11, v7 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L21
  .line 233
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->TAG:Ljava/lang/String;
    const-string/jumbo p1, "\u56fa\u4ef6\u66f4\u65b0\u63e1\u624b\u6210\u529f"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 235
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->OTAFile:Ljava/io/File;
    if-eqz p0, :L20
    invoke-virtual { p0 }, Ljava/io/File;->length()J
    move-result-wide p0
    long-to-int p0, p0
    invoke-static { v1 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result p1
    invoke-static { p0, p1 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object p0
    const-string p1, "toString(...)"
    invoke-static { p0, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    if-eqz p0, :L20
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, p1 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v4
    const-string p0, "toUpperCase(...)"
    invoke-static { v4, p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  :L20
    if-eqz v4, :L30
  .line 237
    sget-object v5, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
  .line 238
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_220502()Ljava/lang/String;
    move-result-object p1
    const/16 p2, 8
    invoke-static { v4, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->addZeroForNum(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const/4 v9, 6
    const/4 v10, 0
    const/4 v7, 0
    const/4 v8, 0
  .line 237
    invoke-static/range { v5 .. v10 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto/16 :L30
  :L21
  .line 245
    const-string p0, "0x2201"
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->showErrorDialog(Ljava/lang/String;)V
    goto/16 :L30
  :L22
  .line 221
    invoke-virtual { p1, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L23
    goto/16 :L30
  :L23
  .line 223
    invoke-virtual { p0, v11, v7 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L24
  .line 224
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->TAG:Ljava/lang/String;
    const-string/jumbo p1, "\u542f\u52a8\u524d\u62e8OTA\u6210\u529f"
    invoke-static { p0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 226
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_22050100000000()Ljava/lang/String;
    move-result-object p1
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto/16 :L30
  :L24
  .line 228
    const-string p0, "0x2200"
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->showErrorDialog(Ljava/lang/String;)V
    goto/16 :L30
  :L25
  .line 332
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "23"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { v0, p1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L30
  .line 334
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->timerCancel()V
  .line 335
    invoke-virtual { p0, v7, v11 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v10 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v9 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L29
  .line 336
    iget p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sendNum:I
    add-int/2addr p0, v8
    iput p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sendNum:I
  .line 337
    iget p1, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->upgradeCategory:I
    const/16 v0, 100
    if-ne p1, v6, :L26
    int-to-float p0, p0
  .line 338
    iget-object p1, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    int-to-float p1, p1
    div-float/2addr p0, p1
    int-to-float p1, v0
    mul-float/2addr p0, p1
    int-to-float p1, v3
    div-float/2addr p0, p1
    goto :L27
  :L26
    int-to-float p0, p0
  .line 340
    iget-object p1, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    int-to-float p1, p1
    div-float/2addr p0, p1
    int-to-float p1, v0
    mul-float/2addr p0, p1
  :L27
    float-to-int p0, p0
  .line 337
    iput p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->updatingProgress:I
  .line 343
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    iget v0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->updatingProgress:I
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " ("
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "%)"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 344
    iget p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sendNum:I
    iget-object p1, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    sub-int/2addr p1, v8
    if-gt p0, p1, :L28
  .line 345
    iget p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->address:I
    add-int/lit16 p0, p0, 230
    iput p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->address:I
  .line 346
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->otaArray:Ljava/util/ArrayList;
    iget p1, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sendNum:I
    invoke-virtual { p0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p0
    invoke-static { p0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p0, [B
    iget p1, p2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->address:I
    invoke-direct { p2, p0, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sendByteInstruct([BI)V
  .line 348
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->timerStart()V
    goto :L30
  :L28
  .line 350
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_22050300000000()Ljava/lang/String;
    move-result-object p1
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto :L30
  :L29
  .line 354
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->timerStart()V
  :L30
    return-void
  :L31
  .packed-switch 1536
    :L22
    :L18
    :L8
    :L4
    :L0
  .end packed-switch
.end method

.method private final sendByteInstruct([BI)V
  .registers 5
    const/4 v0, 4
  .line 727
    invoke-static { v0 }, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/nio/ByteBuffer;->array()[B
    move-result-object p2
  .line 728
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    new-instance v1, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$sendByteInstruct$1;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$sendByteInstruct$1;-><init>()V
    check-cast v1, Lcom/clj/fastble/callback/BleWriteCallback;
    invoke-virtual { v0, p1, p2, v1 }, Lcom/ltwoo/estep/ble/BleTool;->sendByteInstruct([B[BLcom/clj/fastble/callback/BleWriteCallback;)V
    return-void
.end method

.method private final showBackDialog()V
  .registers 4
  .line 175
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 176
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 177
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$showBackDialog$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$showBackDialog$1;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 195
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final showErrorDialog(Ljava/lang/String;)V
  .registers 5
  .line 403
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 404
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 405
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip_img:I
    new-instance v2, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$showErrorDialog$1;
    invoke-direct { v2, p0, p1, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$showErrorDialog$1;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Ljava/lang/String;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 424
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public final getDownUrl()Ljava/lang/String;
  .registers 2
  .line 73
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->downUrl:Ljava/lang/String;
    return-object v0
.end method

.method public final getOriginalFilePath()Ljava/lang/String;
  .registers 2
  .line 76
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->originalFilePath:Ljava/lang/String;
    return-object v0
.end method

.method public final getUnzipPath()Ljava/lang/String;
  .registers 2
  .line 78
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->unzipPath:Ljava/lang/String;
    return-object v0
.end method

.method public final getUpdatingProgress()I
  .registers 2
  .line 80
    iget v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->updatingProgress:I
    return v0
.end method

.method public final getUpgradeCategory()I
  .registers 2
  .line 96
    iget v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->upgradeCategory:I
    return v0
.end method

.method public initData()V
  .registers 5
  .line 100
    const-class v0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 0
    invoke-static { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 101
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;
    invoke-static { v0, v1, v2, v3 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 198
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->include5:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 205
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 6
  .line 105
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 106
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 107
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->include5:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->update_device:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 108
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$string;->updating_txt_2:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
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
  .line 109
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "downUrl"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, ""
  :L0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->downUrl:Ljava/lang/String;
  .line 110
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "upgradeCategory"
    const/4 v2, 2
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->upgradeCategory:I
  .line 111
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sn:Ljava/lang/String;
  .line 112
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->downloadFile()V
  .line 114
    invoke-static { }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->getInstance()Lcom/ltwoo/estep/module/dfu/DfuUtils;
    move-result-object v0
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    move-object v2, p0
    check-cast v2, Lno/nordicsemi/android/dfu/DfuProgressListener;
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->setDfuProgressListener(Landroid/content/Context;Lno/nordicsemi/android/dfu/DfuProgressListener;)V
  .line 115
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 116
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
  .line 117
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    invoke-virtual { v2 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v2
  .line 118
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->TX_CHARACTERISTIC:Ljava/util/UUID;
    invoke-virtual { v3 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
  .line 119
    new-instance v4, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleNotifyCallback;
  .line 115
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleNotifyCallback;)V
    return-void
.end method

.method protected onDestroy()V
  .registers 4
  .line 700
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 701
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 702
    invoke-static { }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->getInstance()Lcom/ltwoo/estep/module/dfu/DfuUtils;
    move-result-object v0
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    move-object v2, p0
    check-cast v2, Lno/nordicsemi/android/dfu/DfuProgressListener;
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->dispose(Landroid/content/Context;Lno/nordicsemi/android/dfu/DfuProgressListener;)V
  .line 703
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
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
  .line 457
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$string;->updating_txt_3:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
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
  .line 543
    new-instance p1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { p1, v0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda4;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    const-wide/16 v1, 200
    invoke-virtual { p1, v0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method

.method public onDfuCompleted(Ljava/lang/String;)V
  .registers 5
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 515
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 516
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuBanner3:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->dfu_update_5:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 517
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivUpdating3:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 518
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating3:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$color;->white:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 519
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->deleteUpdateFile()V
  .line 520
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 521
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->update_finish:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 522
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 523
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 526
    const-class p1, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    const/4 v1, 2
    const/4 v2, 0
    invoke-static { p1, v0, v1, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 528
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->updateEquipmentVersion()V
  .line 530
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->resumed:Z
    if-eqz p1, :L0
  .line 532
    new-instance p1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct { p1, v0 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    const-wide/16 v1, 200
    invoke-virtual { p1, v0, v1, v2 }, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
  :L0
    return-void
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
  .line 464
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->underway:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    sget v1, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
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
  .line 465
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuBanner2:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->dfu_update_3:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 466
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivUpdating2:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_check:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 467
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$color;->white:I
    invoke-static { v0, v1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 468
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->ivDfuArrow:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->dfu_next:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 469
    iget p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->upgradeCategory:I
    const/4 v0, 1
    if-eq p1, v0, :L1
    const/4 v0, 3
    if-eq p1, v0, :L0
    goto :L2
  :L0
  .line 475
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " 50%"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L2
  :L1
  .line 471
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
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
  :L2
    return-void
.end method

.method public onEnablingDfuMode(Ljava/lang/String;)V
  .registers 3
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public onError(Ljava/lang/String;IILjava/lang/String;)V
  .registers 12
    const-string v0, "deviceAddress"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 552
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating3:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$color;->dfuDark:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 553
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdatingContent:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->dfu_update_error:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 554
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 555
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/app/MyApplication;->setIsdfuing(Z)V
  .line 556
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 557
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvFinish:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->fail:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 559
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 560
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 561
    sget v5, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v6, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;
    move-object v0, v6
    move v1, p2
    move v2, p3
    move-object v3, p4
    move-object v4, p0
    invoke-direct/range { v0 .. v5 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$onError$1;-><init>(IILjava/lang/String;Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;I)V
    check-cast v6, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v6 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 580
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 4
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 214
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 215
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 216
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 217
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object v0
  .line 218
    new-instance v1, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p1, v0, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->runOnUiThread(Ljava/lang/Runnable;)V
  :L0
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
  .line 161
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    if-nez v0, :L2
  .line 162
    sget-object p1, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/ltwoo/estep/app/MyApplication;->getIsdfuing()Z
    move-result p1
    if-nez p1, :L0
  .line 163
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->finish()V
    goto :L1
  :L0
  .line 165
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->showBackDialog()V
  :L1
    const/4 p1, 1
    return p1
  :L2
  .line 169
    invoke-super { p0, p1, p2 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method protected onPause()V
  .registers 2
  .line 695
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onPause()V
    const/4 v0, 0
  .line 696
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->resumed:Z
    return-void
.end method

.method public onProgressChanged(Ljava/lang/String;IFFII)V
  .registers 7
    const-string p3, "deviceAddress"
    invoke-static { p1, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 494
    iget p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->upgradeCategory:I
    const/4 p3, 1
    if-eq p1, p3, :L1
    const/4 p3, 3
    if-eq p1, p3, :L0
    goto :L2
  :L0
  .line 499
    div-int/lit8 p2, p2, 2
    add-int/lit8 p2, p2, 50
    iput p2, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->updatingProgress:I
    goto :L2
  :L1
  .line 496
    iput p2, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->updatingProgress:I
  :L2
  .line 502
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActUpdatingBinding;->tvUpdating2:Landroid/widget/TextView;
    sget p2, Lcom/ltwoo/estep/R$string;->updating_txt_4:I
    invoke-virtual { p0, p2 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p2
    iget p3, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->updatingProgress:I
    new-instance p4, Ljava/lang/StringBuilder;
    invoke-direct { p4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p4, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p4, " ("
    invoke-virtual { p2, p4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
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
  .line 690
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onResume()V
    const/4 v0, 1
  .line 691
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->resumed:Z
    return-void
.end method

.method public final setDownUrl(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 73
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public final setUpdatingProgress(I)V
  .registers 2
  .line 80
    iput p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->updatingProgress:I
    return-void
.end method

.method public final setUpgradeCategory(I)V
  .registers 2
  .line 96
    iput p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->upgradeCategory:I
    return-void
.end method

.method public final timerCancel()V
  .registers 2
  .line 365
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->timer:Ljava/util/Timer;
    invoke-virtual { v0 }, Ljava/util/Timer;->cancel()V
    return-void
.end method

.method public final timerStart()V
  .registers 5
  .line 372
    new-instance v0, Ljava/util/Timer;
    invoke-direct { v0 }, Ljava/util/Timer;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->timer:Ljava/util/Timer;
  .line 373
    new-instance v1, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    check-cast v1, Ljava/util/TimerTask;
    const-wide/16 v2, 5000
    invoke-virtual { v0, v1, v2, v3 }, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V
    return-void
.end method

.method public final updateEquipmentVersion()V
  .registers 5
  .line 707
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
  .line 708
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "snNumber"
    iget-object v3, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->sn:Ljava/lang/String;
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
  .line 707
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->updateEquipmentVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 709
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 710
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 711
    new-instance v1, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$updateEquipmentVersion$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$updateEquipmentVersion$1;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method
