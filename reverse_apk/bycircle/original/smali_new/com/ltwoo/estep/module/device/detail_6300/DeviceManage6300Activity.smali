.class public final Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "DeviceManage6300Activity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u000c\u001a\u00020\rH\u0016J\u0008\u0010\u000e\u001a\u00020\rH\u0016J\u0008\u0010\u000f\u001a\u00020\rH\u0016J\u0010\u0010\u0010\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u0006H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;",
    "<init>",
    "()V",
    "updateContent",
    "",
    "downUrl",
    "newVersion",
    "oldVersion",
    "updateType",
    "",
    "initData",
    "",
    "initView",
    "initListener",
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

.field private downUrl:Ljava/lang/String;

.field private newVersion:Ljava/lang/String;

.field private oldVersion:Ljava/lang/String;

.field private updateContent:Ljava/lang/String;

.field private updateType:I

.method public static synthetic $r8$lambda$1cN7_FNmJ7_amrgFouMm9bWWs7w(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$sudNCJJP1Sy8bkRKYdiyvXYT45M(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$tZNqm95eNExNzb6wt\u002dqeECKHTSk(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 19
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 20
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->updateContent:Ljava/lang/String;
  .line 21
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->downUrl:Ljava/lang/String;
  .line 22
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->newVersion:Ljava/lang/String;
  .line 23
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->oldVersion:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;)Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
  .registers 1
  .line 19
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
    return-object p0
.end method

.method public final static synthetic access$setDownUrl$p(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Ljava/lang/String;)V
  .registers 2
  .line 19
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setNewVersion$p(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Ljava/lang/String;)V
  .registers 2
  .line 19
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->newVersion:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setUpdateContent$p(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Ljava/lang/String;)V
  .registers 2
  .line 19
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->updateContent:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setUpdateType$p(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;I)V
  .registers 2
  .line 19
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->updateType:I
    return-void
.end method

.method private final getSoftRollVersion(Ljava/lang/String;)V
  .registers 5
  .line 74
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->oldVersion:Ljava/lang/String;
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 77
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 2
  .line 78
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "snNumber"
    invoke-static { v2, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 0
    aput-object p1, v1, v2
    const-string p1, "srVersion"
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->oldVersion:Ljava/lang/String;
    invoke-static { p1, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 1
    aput-object p1, v1, v2
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
  .line 77
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/api/ApiService;->getSoftRollVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 79
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 80
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 81
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$getSoftRollVersion$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$getSoftRollVersion$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Landroid/view/View;)V
  .registers 2
  .line 39
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Landroid/view/View;)V
  .registers 3
  .line 41
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result p1
    aget p1, v0, p1
    const/4 v0, 1
    if-eq p1, v0, :L2
    const/4 v0, 2
    if-eq p1, v0, :L2
    const/4 p0, 3
    if-eq p1, p0, :L1
    const/4 p0, 4
    if-ne p1, p0, :L0
    goto :L1
  :L0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;
    invoke-direct { p0 }, Lkotlin/NoWhenBranchMatchedException;-><init>()V
    throw p0
  :L1
    return-void
  :L2
  .line 43
    check-cast p0, Landroid/content/Context;
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getManualUrl(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;Landroid/view/View;)V
  .registers 2
  .line 65
    check-cast p0, Landroid/content/Context;
    const-string p1, "Coming soon"
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

.method public initData()V
  .registers 3
  .line 28
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->include2:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->firmware_management:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 39
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->include2:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 40
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->deviceInstructions:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceManageBinding;->clDeviceUpdate:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 3
  .line 32
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string/jumbo v1, "version"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->oldVersion:Ljava/lang/String;
  .line 33
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne v0, v1, :L0
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->isBind()Z
    move-result v0
    if-eqz v0, :L0
  .line 34
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "getName(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;->getSoftRollVersion(Ljava/lang/String;)V
  :L0
    return-void
.end method
