.class public final Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "ShifterUpdateInfoActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nShifterUpdateInfoActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ShifterUpdateInfoActivity.kt\ncom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,202:1\n1198#2,2:203\n*S KotlinDebug\n*F\n+ 1 ShifterUpdateInfoActivity.kt\ncom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity\n*L\n93#1:203,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u001b\u001a\u00020\u001cH\u0016J\u0008\u0010\u001d\u001a\u00020\u001cH\u0016J\u0008\u0010\u001e\u001a\u00020\u001cH\u0014J\u0008\u0010\u001f\u001a\u00020\u001cH\u0016J\u001a\u0010 \u001a\u00020\u00172\u0006\u0010!\u001a\u00020\t2\u0008\u0010\"\u001a\u0004\u0018\u00010#H\u0016J\u0010\u0010$\u001a\u00020\u001c2\u0006\u0010%\u001a\u00020\u0006H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0013\u0010\u000c\u001a\u0004\u0018\u00010\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u001a\u0010\u0010\u001a\u00020\u0011X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R\u001a\u0010\u0016\u001a\u00020\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0018\"\u0004\u0008\u0019\u0010\u001a\u00a8\u0006&"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;",
    "<init>",
    "()V",
    "updateContent",
    "",
    "downUrl",
    "updateType",
    "",
    "oldVersion",
    "newVersion",
    "mBle",
    "Lcom/clj/fastble/data/BleDevice;",
    "getMBle",
    "()Lcom/clj/fastble/data/BleDevice;",
    "deviceType",
    "Lcom/ltwoo/estep/ble/DeviceType;",
    "getDeviceType",
    "()Lcom/ltwoo/estep/ble/DeviceType;",
    "setDeviceType",
    "(Lcom/ltwoo/estep/ble/DeviceType;)V",
    "isForceUpgrade",
    "",
    "()Z",
    "setForceUpgrade",
    "(Z)V",
    "initData",
    "",
    "initView",
    "onDestroy",
    "initListener",
    "onKeyDown",
    "keyCode",
    "event",
    "Landroid/view/KeyEvent;",
    "getSoftRollVersion",
    "snNumber",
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

.field private deviceType:Lcom/ltwoo/estep/ble/DeviceType;

.field private downUrl:Ljava/lang/String;

.field private isForceUpgrade:Z

.field private final mBle:Lcom/clj/fastble/data/BleDevice;

.field private newVersion:Ljava/lang/String;

.field private oldVersion:Ljava/lang/String;

.field private updateContent:Ljava/lang/String;

.field private updateType:I

.method public static synthetic $r8$lambda$\u002dsdnRvHZ261jteNZ10GMrL0QjhQ(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;[B)Lkotlin/Unit;
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->initData$lambda$2(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;[B)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$DQ8SuyL07fxTn6lRNJgK43l1Dz8(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$MaWUy0z4PL1Y6ZOMkA9oBN0CVz0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lkotlin/Unit;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->initData$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$u0IzP9V9K_6_c55xEBYXyTCD9Jo(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$xM0yiedOuJ_fUVxH4tHH1LKYRC4(Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->initData$lambda$1(Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$yW9Kmvr0budmHhPB8qlIk\u002dk6d4E(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->initData$lambda$0$0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 31
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 32
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateContent:Ljava/lang/String;
  .line 33
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->downUrl:Ljava/lang/String;
  .line 35
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
  .line 36
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->newVersion:Ljava/lang/String;
  .line 37
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMShifterDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
  .line 39
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2300:Lcom/ltwoo/estep/ble/DeviceType;
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
  .registers 1
  .line 31
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    return-object p0
.end method

.method public final static synthetic access$getNewVersion$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Ljava/lang/String;
  .registers 1
  .line 31
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->newVersion:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getUpdateContent$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Ljava/lang/String;
  .registers 1
  .line 31
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateContent:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getUpdateType$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)I
  .registers 1
  .line 31
    iget p0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateType:I
    return p0
.end method

.method public final static synthetic access$setDownUrl$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .registers 2
  .line 31
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setNewVersion$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .registers 2
  .line 31
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->newVersion:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setUpdateContent$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .registers 2
  .line 31
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateContent:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setUpdateType$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;I)V
  .registers 2
  .line 31
    iput p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateType:I
    return-void
.end method

.method private final getSoftRollVersion(Ljava/lang/String;)V
  .registers 9
  .line 141
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 0
    const/16 v1, 9
  .line 145
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    const-string v3, "substring(...)"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 146
    sget-object v4, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v4 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v4
    const/4 v5, 3
  .line 148
    new-array v5, v5, [Lkotlin/Pair;
    const-string v6, "deviceType"
    invoke-static { v6, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    aput-object v2, v5, v0
  .line 149
    const-string v0, "srVersion"
    iget-object v2, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    invoke-static { v0, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v0
    const/4 v2, 1
    aput-object v0, v5, v2
    const/16 v0, 11
  .line 150
    invoke-virtual { p1, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "hardwareNum"
    invoke-static { v0, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v0, 2
    aput-object p1, v5, v0
  .line 147
    invoke-static { v5 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
  .line 146
    invoke-interface { v4, p1 }, Lcom/ltwoo/estep/api/ApiService;->getShifterVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 153
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 154
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 155
    new-instance v0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$getSoftRollVersion$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$getSoftRollVersion$1;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initData$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lkotlin/Unit;
  .registers 4
  .line 73
    new-instance v0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    const-wide/16 v1, 100
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  .line 85
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initData$lambda$0$0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
  .registers 5
  .line 75
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_0B00()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1$1$1;
    invoke-direct { v2 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1$1$1;-><init>()V
    check-cast v2, Lcom/clj/fastble/callback/BleWriteCallback;
  .line 83
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
  .line 75
    invoke-virtual { v0, v1, v2, p0 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct(Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;)V
    return-void
.end method

.method private final static initData$lambda$1(Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
  .registers 1
  .line 87
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initData$lambda$2(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;[B)Lkotlin/Unit;
  .registers 7
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 88
    invoke-static { p1 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p1
    const-string v0, "bytesToHex(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    const-string/jumbo v0, "toUpperCase(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 89
    move-object v0, p1
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "0B01"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 2
    const/4 v3, 0
    const/4 v4, 0
    invoke-static { v0, v1, v4, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 90
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v1, 18
    const/16 v2, 20
    invoke-virtual { p1, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    const-string v1, "substring(...)"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    const/4 v0, 3
  .line 92
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->addZeroForNum(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p1
  .line 93
    check-cast p1, Ljava/lang/CharSequence;
  .line 203
    const-string v0, ""
  :L0
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    if-ge v4, v2, :L1
    invoke-interface { p1, v4 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
  .line 94
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, "."
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
    const/4 p1, 1
  .line 96
    invoke-virtual { v0, p1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v1, "v"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
  .line 97
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvOldVersion:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$string;->current_version:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ": "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 98
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object p1
    const-string v0, "snNumber"
    invoke-virtual { p1, v0 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getSoftRollVersion(Ljava/lang/String;)V
  :L2
  .line 100
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
  .registers 8
  .line 115
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2503_B;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2503_B;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2503_B;->getC_2F0102()Ljava/lang/String;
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
  .line 116
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
  .registers 5
  .line 119
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2900:Lcom/ltwoo/estep/ble/DeviceType;
    const-string v1, "downUrl"
    if-ne p1, v0, :L0
  .line 120
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 121
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->downUrl:Ljava/lang/String;
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 120
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->startActivity(Landroid/content/Intent;)V
    return-void
  :L0
  .line 123
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 124
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->downUrl:Ljava/lang/String;
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 123
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public final getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
  .registers 2
  .line 39
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    return-object v0
.end method

.method public final getMBle()Lcom/clj/fastble/data/BleDevice;
  .registers 2
  .line 37
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
    return-object v0
.end method

.method public initData()V
  .registers 7
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->include4:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->update_device:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 44
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "snNumber"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 45
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->Companion:Lcom/ltwoo/estep/ble/DeviceType$Companion;
    const/4 v2, 0
    const/4 v3, 2
    invoke-static { v1, v0, v2, v3, v2 }, Lcom/ltwoo/estep/ble/DeviceType$Companion;->getType$default(Lcom/ltwoo/estep/ble/DeviceType$Companion;Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;ILjava/lang/Object;)Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v1
    iput-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v2, "isForceUpgrade"
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v1
    iput-boolean v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->isForceUpgrade:Z
  .line 48
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    sget-object v2, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2900:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne v1, v2, :L1
  .line 49
    iget-boolean v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->isForceUpgrade:Z
    const-string v2, ": "
    if-eqz v1, :L0
  .line 51
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->llContent:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 53
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvVersionTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->new_version_found:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 55
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 56
    sget v1, Lcom/ltwoo/estep/R$drawable;->need_update:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->firmwareUpdateIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 59
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string/jumbo v1, "updateContent"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateContent:Ljava/lang/String;
  .line 60
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "downUrl"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->downUrl:Ljava/lang/String;
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string/jumbo v1, "updateType"
    const/4 v3, 1
    invoke-virtual { v0, v1, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateType:I
  .line 62
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "newVersion"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->newVersion:Ljava/lang/String;
  .line 63
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->latest_version:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    iget-object v3, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->newVersion:Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 64
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdateContent:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateContent:Ljava/lang/String;
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->replaceBr(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L0
  .line 67
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v3, "sVersion"
    invoke-virtual { v1, v3 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvOldVersion:Landroid/widget/TextView;
    sget v3, Lcom/ltwoo/estep/R$string;->current_version:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    iget-object v4, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 69
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getSoftRollVersion(Ljava/lang/String;)V
    return-void
  :L1
  .line 72
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    new-instance v2, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda2;
    invoke-direct { v2 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda2;-><init>()V
    new-instance v3, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda3;
    invoke-direct { v3, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
  .line 100
    iget-object v4, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
  .line 72
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/ltwoo/estep/ble/BleTool;->openNotify(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/clj/fastble/data/BleDevice;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 114
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->include4:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 118
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
    return-void
.end method

.method public final isForceUpgrade()Z
  .registers 2
  .line 40
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->isForceUpgrade:Z
    return v0
.end method

.method protected onDestroy()V
  .registers 3
  .line 109
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 110
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/ble/BleTool;->stopNotify(Lcom/clj/fastble/data/BleDevice;)V
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 10
    const/4 v0, 4
    if-ne p1, v0, :L0
  .line 131
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    if-nez v0, :L0
  .line 132
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v0
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2503_B;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2503_B;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2503_B;->getC_2F0102()Ljava/lang/String;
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
  :L0
  .line 134
    invoke-super { p0, p1, p2 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method public final setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 39
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    return-void
.end method

.method public final setForceUpgrade(Z)V
  .registers 2
  .line 40
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->isForceUpgrade:Z
    return-void
.end method
