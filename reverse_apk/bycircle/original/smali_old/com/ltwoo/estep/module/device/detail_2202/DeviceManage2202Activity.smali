.class public final Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "DeviceManage2202Activity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0012\u001a\u00020\u0013H\u0016J\u0010\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u0016H\u0007J\u0008\u0010\u0017\u001a\u00020\u0013H\u0016J\u0008\u0010\u0018\u001a\u00020\u0013H\u0016J\u0010\u0010\u0019\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u0006H\u0002J\u000e\u0010\u001b\u001a\u00020\u00132\u0006\u0010\u001c\u001a\u00020\u0006J\u0016\u0010\u001d\u001a\u00020\u00132\u0006\u0010\u001e\u001a\u00020\u00062\u0006\u0010\u001f\u001a\u00020\u0006J\u0008\u0010 \u001a\u00020\u0013H\u0014R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006!"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;",
    "<init>",
    "()V",
    "updateContent",
    "",
    "downUrl",
    "newVersion",
    "oldVersion",
    "childVersion",
    "updateType",
    "",
    "upgradeCategory",
    "backShiftTimes",
    "frontShiftTimes",
    "shift_level",
    "shift_speed",
    "initData",
    "",
    "onEvent",
    "event",
    "Lcom/ltwoo/estep/ble/BleAnswerEvent;",
    "initView",
    "initListener",
    "getSoftRollTwoVersion",
    "snNumber",
    "saveEquipmentData",
    "speed",
    "updatePassword",
    "oldPwd",
    "newPwd",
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

.field private backShiftTimes:I

.field private childVersion:Ljava/lang/String;

.field private downUrl:Ljava/lang/String;

.field private frontShiftTimes:I

.field private newVersion:Ljava/lang/String;

.field private oldVersion:Ljava/lang/String;

.field private shift_level:Ljava/lang/String;

.field private shift_speed:Ljava/lang/String;

.field private updateContent:Ljava/lang/String;

.field private updateType:I

.field private upgradeCategory:I

.method public static synthetic $r8$lambda$HFP7nB5k5B2Nkp3c4srRuYy8kRw(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$O3og4DZlwVlYyx\u002d\u002dV9YvyzN2cGc(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->onEvent$lambda$0(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$dLnNZuIvPzOVVEA3I86HdMKX_N4(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->initListener$lambda$6(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$dR6mSGIYv4VePQnAC\u002dR1biLb5MI(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->initListener$lambda$8(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ijkmdkctq2ZTRbJBYrjuWfKov2U(Landroid/view/View;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->initListener$lambda$7(Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$j8nEakLkoray3M2DBR5BUoJJEnA(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->initListener$lambda$5(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$mqtpXy0k8\u002dqFpayhpYkGj4wWfVk(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->initListener$lambda$9(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$oPAbuFX\u002d4vR2VuhiCgkMM50Y7jY(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->initListener$lambda$4(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$zFtS2DX\u002dRJk7j\u002dVGa26VTRR8d8k(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$zhgEbKZ\u002d7Nr6lWEyEw0FrtlFSdI(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 49
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 50
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->updateContent:Ljava/lang/String;
  .line 51
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->downUrl:Ljava/lang/String;
  .line 52
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->newVersion:Ljava/lang/String;
  .line 53
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->oldVersion:Ljava/lang/String;
  .line 54
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->childVersion:Ljava/lang/String;
  .line 61
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->shift_level:Ljava/lang/String;
  .line 62
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->shift_speed:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
  .registers 1
  .line 49
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    return-object p0
.end method

.method public final static synthetic access$getShift_level$p(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)Ljava/lang/String;
  .registers 1
  .line 49
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->shift_level:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getShift_speed$p(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)Ljava/lang/String;
  .registers 1
  .line 49
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->shift_speed:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$setChildVersion$p(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Ljava/lang/String;)V
  .registers 2
  .line 49
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->childVersion:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setDownUrl$p(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Ljava/lang/String;)V
  .registers 2
  .line 49
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setNewVersion$p(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Ljava/lang/String;)V
  .registers 2
  .line 49
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->newVersion:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setUpdateContent$p(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Ljava/lang/String;)V
  .registers 2
  .line 49
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->updateContent:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setUpdateType$p(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;I)V
  .registers 2
  .line 49
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->updateType:I
    return-void
.end method

.method public final static synthetic access$setUpgradeCategory$p(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;I)V
  .registers 2
  .line 49
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->upgradeCategory:I
    return-void
.end method

.method private final getSoftRollTwoVersion(Ljava/lang/String;)V
  .registers 5
  .line 441
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
  .line 442
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "snNumber"
    invoke-static { v2, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 0
    aput-object p1, v1, v2
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
  .line 441
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/api/ApiService;->getSoftRollTwoVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 443
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 444
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 445
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$getSoftRollTwoVersion$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$getSoftRollTwoVersion$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 2
  .line 123
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 4
  .line 125
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result p1
    aget p1, v0, p1
    const/4 v0, 1
    if-eq p1, v0, :L2
    const/4 v1, 2
    if-eq p1, v1, :L2
    const/4 v1, 3
    if-eq p1, v1, :L1
    const/4 v1, 4
    if-ne p1, v1, :L0
    goto :L1
  :L0
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;
    invoke-direct { p0 }, Lkotlin/NoWhenBranchMatchedException;-><init>()V
    throw p0
  :L1
  .line 134
    check-cast p0, Landroid/content/Context;
    const/4 p1, 0
    invoke-static { p0, p1, v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showMenuTipDialog$default(Landroid/content/Context;Lcom/ltwoo/estep/utils/TipEnum;ILjava/lang/Object;)V
    goto :L3
  :L2
  .line 128
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 129
    sget v0, Lcom/ltwoo/estep/R$string;->instructions:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 130
    const-string v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getManual_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 127
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->startActivity(Landroid/content/Intent;)V
  :L3
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 4
  .line 139
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result p1
    aget p1, v0, p1
    const/4 v0, 1
    if-eq p1, v0, :L1
    const/4 v1, 2
    if-eq p1, v1, :L0
  .line 177
    check-cast p0, Landroid/content/Context;
    const/4 p1, 0
    invoke-static { p0, p1, v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showMenuTipDialog$default(Landroid/content/Context;Lcom/ltwoo/estep/utils/TipEnum;ILjava/lang/Object;)V
    goto :L2
  :L0
  .line 174
    check-cast p0, Landroid/content/Context;
    sget-object p1, Lcom/ltwoo/estep/utils/TipEnum;->NOT_LOGIN:Lcom/ltwoo/estep/utils/TipEnum;
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showMenuTipDialog(Landroid/content/Context;Lcom/ltwoo/estep/utils/TipEnum;)V
    goto :L2
  :L1
  .line 142
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 143
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 144
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_input_password:I
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$3$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$3$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 171
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  :L2
    return-void
.end method

.method private final static initListener$lambda$4(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 5
  .line 183
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    const/16 v0, 10
  :L0
    const/16 v1, 13
    if-ge v0, v1, :L1
  .line 185
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "S"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 188
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 189
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 190
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_menu:I
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$1;
    invoke-direct { v2, p1, p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$1;-><init>(Ljava/util/ArrayList;Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 259
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$2;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$4$2;-><init>(Ljava/util/ArrayList;)V
    check-cast v0, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 276
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$5(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 4
  .line 281
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L0
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->isBind()Z
    move-result p1
    if-eqz p1, :L0
  .line 283
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 284
    const-string v0, "updateContent"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->updateContent:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 285
    const-string v0, "downUrl"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->downUrl:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 286
    const-string v0, "updateType"
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->updateType:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
  .line 287
    const-string v0, "oldVersion"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->oldVersion:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 288
    const-string v0, "newVersion"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->newVersion:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 289
    const-string v0, "childVersion"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->childVersion:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 290
    const-string v0, "upgradeCategory"
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->upgradeCategory:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
  .line 282
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->startActivity(Landroid/content/Intent;)V
    goto :L1
  :L0
  .line 293
    check-cast p0, Landroid/content/Context;
    sget-object p1, Lcom/ltwoo/estep/utils/TipEnum;->NOT_LOGIN:Lcom/ltwoo/estep/utils/TipEnum;
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showMenuTipDialog(Landroid/content/Context;Lcom/ltwoo/estep/utils/TipEnum;)V
  :L1
    return-void
.end method

.method private final static initListener$lambda$6(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 4
  .line 299
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-eq p1, v0, :L1
  .line 300
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L0
    goto :L1
  :L0
  .line 319
    check-cast p0, Landroid/content/Context;
    const/4 p1, 1
    const/4 v0, 0
    invoke-static { p0, v0, p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showMenuTipDialog$default(Landroid/content/Context;Lcom/ltwoo/estep/utils/TipEnum;ILjava/lang/Object;)V
    goto :L2
  :L1
  .line 302
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 303
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 304
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$6$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$6$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 317
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  :L2
    return-void
.end method

.method private final static initListener$lambda$7(Landroid/view/View;)V
  .registers 7
  .line 324
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_1400()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static initListener$lambda$8(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 4
  .line 328
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 329
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 330
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$8$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$8$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 348
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$9(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Landroid/view/View;)V
  .registers 5
    const/4 p1, 4
  .line 355
    new-array p1, p1, [Ljava/lang/String;
    sget v0, Lcom/ltwoo/estep/R$string;->no_limit:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
    aput-object v0, p1, v1
  .line 356
    sget v0, Lcom/ltwoo/estep/R$string;->txt_1_gears:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 1
    aput-object v0, p1, v1
  .line 357
    sget v0, Lcom/ltwoo/estep/R$string;->txt_2_gears:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 2
    aput-object v0, p1, v1
  .line 358
    sget v0, Lcom/ltwoo/estep/R$string;->txt_3_gears:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 3
    aput-object v0, p1, v1
  .line 354
    invoke-static { p1 }, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;
    move-result-object p1
  .line 361
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 362
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 363
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_speed_2201:I
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$9$1;
    invoke-direct { v2, p0, p1, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$9$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Ljava/util/ArrayList;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 415
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$9$2;
    invoke-direct { v1, p1, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$initListener$9$2;-><init>(Ljava/util/ArrayList;Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 432
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static onEvent$lambda$0(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
  .registers 13
  .line 78
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    move-object v0, p0
    check-cast v0, Ljava/lang/CharSequence;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "09"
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
    const-string v5, "substring(...)"
    if-eqz v1, :L8
    const/16 p1, 36
    const/16 v0, 38
  .line 79
    invoke-virtual { p0, p1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object p1, p2, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->shift_level:Ljava/lang/String;
    const/16 p1, 40
  .line 80
    invoke-virtual { p0, v0, p1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object p0, p2, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->shift_speed:Ljava/lang/String;
  .line 81
    iget-object p0, p2, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->shift_level:Ljava/lang/String;
    invoke-virtual { p0 }, Ljava/lang/String;->hashCode()I
    move-result p1
    packed-switch p1, :L11
    goto :L6
  :L0
    const-string p1, "02"
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L1
    goto :L6
  :L1
  .line 89
    sget p0, Lcom/ltwoo/estep/R$string;->high_txt:I
    invoke-virtual { p2, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getString(I)Ljava/lang/String;
    move-result-object p0
    goto :L7
  :L2
  .line 81
    const-string p1, "01"
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L3
    goto :L6
  :L3
  .line 86
    sget p0, Lcom/ltwoo/estep/R$string;->middle_txt:I
    invoke-virtual { p2, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getString(I)Ljava/lang/String;
    move-result-object p0
    goto :L7
  :L4
  .line 81
    const-string p1, "00"
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-nez p0, :L5
    goto :L6
  :L5
  .line 83
    sget p0, Lcom/ltwoo/estep/R$string;->low_txt:I
    invoke-virtual { p2, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getString(I)Ljava/lang/String;
    move-result-object p0
    goto :L7
  :L6
  .line 91
    const-string p0, ""
  :L7
  .line 81
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 93
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->tvShiftSpeed:Landroid/widget/TextView;
    check-cast p0, Ljava/lang/CharSequence;
    invoke-virtual { p1, p0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto/16 :L10
  :L8
  .line 95
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v6, "14"
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { v0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    const/high16 v6, 1
    const/16 v7, 18
    const/16 v8, 26
    const/16 v9, 22
    if-eqz v1, :L9
  .line 97
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0, v9, v8 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
  .line 98
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0, v7, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
    mul-int/2addr p0, v6
    add-int/2addr p1, p0
  .line 99
    iput p1, p2, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->backShiftTimes:I
    goto :L10
  :L9
  .line 101
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "15"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { v0, p1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L10
  .line 103
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0, v9, v8 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
  .line 104
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0, v7, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
    mul-int/2addr p0, v6
    add-int/2addr p1, p0
  .line 105
    iput p1, p2, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->frontShiftTimes:I
  .line 106
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->tv2202ShiftTimes:Landroid/widget/TextView;
    iget p1, p2, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->backShiftTimes:I
    iget p2, p2, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->frontShiftTimes:I
    add-int/2addr p1, p2
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 107
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_0900()Ljava/lang/String;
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
  :L10
    return-void
  :L11
  .packed-switch 1536
    :L4
    :L2
    :L0
  .end packed-switch
.end method

.method public initData()V
  .registers 9
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->include2:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->firmware_management:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 66
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->tv2202Speed:Landroid/widget/TextView;
    sget-object v1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getSpeed()I
    move-result v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "S"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 67
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_1400()Ljava/lang/String;
    move-result-object v1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method public initListener()V
  .registers 7
  .line 123
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->include2:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 124
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->deviceInstructions:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 138
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->clAlterDevicePwd:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 182
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->clSpeed:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 280
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->clDeviceUpdate:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 298
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->clShifterDeviceUpdate:Landroidx/constraintlayout/widget/ConstraintLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    const-wide/16 v2, 500
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 323
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->ivRefreshTimes:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda6;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda6;-><init>()V
    const-wide/16 v4, 1000
    invoke-static { v0, v4, v5, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 326
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->clReset:Landroidx/constraintlayout/widget/ConstraintLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda7;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda7;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    invoke-static { v0, v4, v5, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 353
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2202DeviceManageBinding;->deviceShiftSpeed:Landroidx/constraintlayout/widget/ConstraintLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda8;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda8;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 3
  .line 115
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 116
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "version"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->oldVersion:Ljava/lang/String;
  .line 117
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne v0, v1, :L0
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->isBind()Z
    move-result v0
    if-eqz v0, :L0
  .line 118
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "getName(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->getSoftRollTwoVersion(Ljava/lang/String;)V
  :L0
    return-void
.end method

.method protected onDestroy()V
  .registers 2
  .line 539
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
  .line 540
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 4
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 72
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 73
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 74
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 75
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object v0
  .line 76
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda9;
    invoke-direct { v1, p1, v0, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$$ExternalSyntheticLambda9;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;->runOnUiThread(Ljava/lang/Runnable;)V
  :L0
    return-void
.end method

.method public final saveEquipmentData(Ljava/lang/String;)V
  .registers 6
    const-string v0, "speed"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 478
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 479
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
  .line 480
    const-string v2, "quickSeparation"
    invoke-interface { v1, v2, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 481
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/api/ApiService;->saveEquipmentData(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 482
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 483
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 484
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$saveEquipmentData$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$saveEquipmentData$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final updatePassword(Ljava/lang/String;Ljava/lang/String;)V
  .registers 7
    const-string v0, "oldPwd"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "newPwd"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 505
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 506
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
  .line 507
    const-string v2, "oldPassword"
    invoke-interface { v1, v2, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 508
    const-string p1, "newPassword"
    invoke-interface { v1, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 509
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/api/ApiService;->updatePassword(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 510
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 511
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 512
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$updatePassword$1;
    invoke-direct { v0, p0, p2 }, Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity$updatePassword$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2202/DeviceManage2202Activity;Ljava/lang/String;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method
