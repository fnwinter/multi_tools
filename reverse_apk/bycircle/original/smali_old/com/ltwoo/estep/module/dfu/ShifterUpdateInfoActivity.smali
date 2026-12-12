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
    1,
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

.method public static synthetic $r8$lambda$DQ8SuyL07fxTn6lRNJgK43l1Dz8(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$u0IzP9V9K_6_c55xEBYXyTCD9Jo(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 33
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 34
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateContent:Ljava/lang/String;
  .line 35
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->downUrl:Ljava/lang/String;
  .line 37
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
  .line 38
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->newVersion:Ljava/lang/String;
  .line 39
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMShifterDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
  .line 41
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2300:Lcom/ltwoo/estep/ble/DeviceType;
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
  .registers 1
  .line 33
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    return-object p0
.end method

.method public final static synthetic access$getNewVersion$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Ljava/lang/String;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->newVersion:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getOldVersion$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Ljava/lang/String;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getSoftRollVersion(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .registers 2
  .line 33
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getSoftRollVersion(Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$getUpdateContent$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Ljava/lang/String;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateContent:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getUpdateType$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)I
  .registers 1
  .line 33
    iget p0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateType:I
    return p0
.end method

.method public final static synthetic access$setDownUrl$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .registers 2
  .line 33
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setNewVersion$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .registers 2
  .line 33
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->newVersion:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setOldVersion$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .registers 2
  .line 33
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setUpdateContent$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .registers 2
  .line 33
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateContent:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setUpdateType$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;I)V
  .registers 2
  .line 33
    iput p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateType:I
    return-void
.end method

.method private final getSoftRollVersion(Ljava/lang/String;)V
  .registers 9
  .line 155
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 0
    const/16 v1, 9
  .line 159
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    const-string v3, "substring(...)"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 160
    sget-object v4, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v4 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v4
    const/4 v5, 3
  .line 162
    new-array v5, v5, [Lkotlin/Pair;
    const-string v6, "deviceType"
    invoke-static { v6, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    aput-object v2, v5, v0
  .line 163
    const-string v0, "srVersion"
    iget-object v2, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    invoke-static { v0, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v0
    const/4 v2, 1
    aput-object v0, v5, v2
    const/16 v0, 11
  .line 164
    invoke-virtual { p1, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "hardwareNum"
    invoke-static { v0, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v0, 2
    aput-object p1, v5, v0
  .line 161
    invoke-static { v5 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
  .line 160
    invoke-interface { v4, p1 }, Lcom/ltwoo/estep/api/ApiService;->getShifterVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 167
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 168
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 169
    new-instance v0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$getSoftRollVersion$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$getSoftRollVersion$1;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
  .registers 8
  .line 129
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2503_B;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2503_B;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2503_B;->getC_2F0100()Ljava/lang/String;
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
  .line 130
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Landroid/view/View;)V
  .registers 5
  .line 133
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2900:Lcom/ltwoo/estep/ble/DeviceType;
    const-string v1, "downUrl"
    if-ne p1, v0, :L0
  .line 134
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/dfu/Shifter2900UpdatingActivity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 135
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->downUrl:Ljava/lang/String;
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 134
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->startActivity(Landroid/content/Intent;)V
    goto :L1
  :L0
  .line 137
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 138
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->downUrl:Ljava/lang/String;
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 137
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->startActivity(Landroid/content/Intent;)V
  :L1
    return-void
.end method

.method public final getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    return-object v0
.end method

.method public final getMBle()Lcom/clj/fastble/data/BleDevice;
  .registers 2
  .line 39
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
    return-object v0
.end method

.method public initData()V
  .registers 7
  .line 45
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
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "snNumber"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 47
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->Companion:Lcom/ltwoo/estep/ble/DeviceType$Companion;
    const/4 v2, 0
    const/4 v3, 2
    invoke-static { v1, v0, v2, v3, v2 }, Lcom/ltwoo/estep/ble/DeviceType$Companion;->getType$default(Lcom/ltwoo/estep/ble/DeviceType$Companion;Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;ILjava/lang/Object;)Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v1
    iput-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v2, "isForceUpgrade"
    const/4 v3, 0
    invoke-virtual { v1, v2, v3 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v1
    iput-boolean v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->isForceUpgrade:Z
  .line 50
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    sget-object v2, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2900:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne v1, v2, :L1
  .line 51
    iget-boolean v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->isForceUpgrade:Z
    const-string v2, ": "
    if-eqz v1, :L0
  .line 53
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->llContent:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v3 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 55
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    invoke-virtual { v0, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvVersionTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->new_version_found:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 57
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 58
    sget v1, Lcom/ltwoo/estep/R$drawable;->need_update:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 59
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->firmwareUpdateIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "updateContent"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateContent:Ljava/lang/String;
  .line 62
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "downUrl"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->downUrl:Ljava/lang/String;
  .line 63
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "updateType"
    const/4 v3, 1
    invoke-virtual { v0, v1, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateType:I
  .line 64
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "newVersion"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->newVersion:Ljava/lang/String;
  .line 65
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
  .line 66
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdateContent:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->updateContent:Ljava/lang/String;
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->replaceBr(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L2
  :L0
  .line 69
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v3, "sVersion"
    invoke-virtual { v1, v3 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->oldVersion:Ljava/lang/String;
  .line 70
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
  .line 71
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getSoftRollVersion(Ljava/lang/String;)V
    goto :L2
  :L1
  .line 74
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 75
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
  .line 76
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    invoke-virtual { v2 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v2
  .line 77
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->TX_CHARACTERISTIC:Ljava/util/UUID;
    invoke-virtual { v3 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
  .line 78
    new-instance v4, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleNotifyCallback;
  .line 74
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleNotifyCallback;)V
  :L2
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 128
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->include4:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 132
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
    return-void
.end method

.method public final isForceUpgrade()Z
  .registers 2
  .line 42
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->isForceUpgrade:Z
    return v0
.end method

.method protected onDestroy()V
  .registers 5
  .line 121
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 122
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->mBle:Lcom/clj/fastble/data/BleDevice;
  .line 123
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    invoke-virtual { v2 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v2
  .line 124
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->TX_CHARACTERISTIC:Ljava/util/UUID;
    invoke-virtual { v3 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
  .line 122
    invoke-virtual { v0, v1, v2, v3 }, Lcom/clj/fastble/BleManager;->stopNotify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;)Z
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
  .registers 10
    const/4 v0, 4
    if-ne p1, v0, :L0
  .line 145
    invoke-static { p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->getAction()I
    move-result v0
    if-nez v0, :L0
  .line 146
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v0
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2503_B;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2503_B;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2503_B;->getC_2F0100()Ljava/lang/String;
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
  .line 148
    invoke-super { p0, p1, p2 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z
    move-result p1
    return p1
.end method

.method public final setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 41
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->deviceType:Lcom/ltwoo/estep/ble/DeviceType;
    return-void
.end method

.method public final setForceUpgrade(Z)V
  .registers 2
  .line 42
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->isForceUpgrade:Z
    return-void
.end method
