.class public final Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "FDUpdateInfoActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0010\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0007J\u0008\u0010\u0010\u001a\u00020\rH\u0016J\u0008\u0010\u0011\u001a\u00020\rH\u0016J\u0008\u0010\u0012\u001a\u00020\rH\u0016J\u0010\u0010\u0013\u001a\u00020\r2\u0006\u0010\u0014\u001a\u00020\u0006H\u0002J\u0008\u0010\u0015\u001a\u00020\rH\u0014R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0016"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;",
    "<init>",
    "()V",
    "downUrl",
    "",
    "oldVersion",
    "updateState",
    "",
    "isForceUpgrade",
    "",
    "onEvent",
    "",
    "event",
    "Lcom/ltwoo/estep/ble/BleAnswerEvent;",
    "initData",
    "initView",
    "initListener",
    "getFDSoftRollVersion",
    "srVersion",
    "onDestroy",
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

.field private isForceUpgrade:Z

.field private oldVersion:Ljava/lang/String;

.field private updateState:I

.method public static synthetic $r8$lambda$3DDRySVluhkUtF_u7XTvS5RIQ0o(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$Q9I8drtCZHSsNuhIcse7AiqXxYs(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ke0UxIINRxJaCZg4EZWWIEj38A8(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->onEvent$lambda$0(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 33
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 34
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->downUrl:Ljava/lang/String;
  .line 35
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    const/4 v0, 1
  .line 37
    iput v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->updateState:I
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
  .registers 1
  .line 33
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    return-object p0
.end method

.method public final static synthetic access$setDownUrl$p(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;Ljava/lang/String;)V
  .registers 2
  .line 33
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method private final getFDSoftRollVersion(Ljava/lang/String;)V
  .registers 6
  .line 154
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 155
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
  .line 156
    const-string v2, "srVersion"
    invoke-interface { v1, v2, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 157
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/api/ApiService;->getFrontDerailleurVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 158
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 159
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 160
    new-instance v0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity$getFDSoftRollVersion$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity$getFDSoftRollVersion$1;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;Landroid/view/View;)V
  .registers 2
  .line 137
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;Landroid/view/View;)V
  .registers 4
  .line 141
    iget p1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->updateState:I
    if-nez p1, :L1
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503_B:Lcom/ltwoo/estep/ble/DeviceType;
    if-eq p1, v0, :L1
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p1, v0, :L0
    goto :L1
  :L0
  .line 145
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->communication_error_or_offline:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 142
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/dfu/FDUpdatingActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 143
    const-string v0, "downUrl"
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->downUrl:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 142
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static onEvent$lambda$0(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;)V
  .registers 9
  .line 49
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    move-object v0, p0
    check-cast v0, Ljava/lang/CharSequence;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "26"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    const/4 v1, 0
    const/4 v2, 0
    const/4 v3, 2
    invoke-static { v0, p1, v2, v3, v1 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L6
  .line 50
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 51
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2501:Lcom/ltwoo/estep/ble/DeviceType;
    const/4 v1, 1
    const-string v2, "substring(...)"
    if-ne p1, v0, :L0
    move p1, v1
    goto :L1
  :L0
    const/16 p1, 26
    const/16 v0, 28
  .line 55
    invoke-virtual { p0, p1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
  :L1
  .line 51
    iput p1, p2, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->updateState:I
  .line 57
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v0, 18
    const/16 v4, 20
    invoke-virtual { p0, v0, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v5, 22
    invoke-virtual { p0, v4, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v2, "v"
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "."
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    iput-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->oldVersion:Ljava/lang/String;
  .line 58
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvOldVersion:Landroid/widget/TextView;
    sget p1, Lcom/ltwoo/estep/R$string;->current_version:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object p1
    iget-object v0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string/jumbo v2, "\uff1a"
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 60
    iget p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->updateState:I
    if-eqz p0, :L3
    if-eq p0, v1, :L2
    if-eq p0, v3, :L3
    goto :L6
  :L2
  .line 89
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getFDSoftRollVersion(Ljava/lang/String;)V
    return-void
  :L3
  .line 62
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503_B:Lcom/ltwoo/estep/ble/DeviceType;
    if-eq p0, p1, :L5
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p0, p1, :L4
    goto :L5
  :L4
  .line 67
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 68
    sget p1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p2, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getColor(I)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 69
    sget p1, Lcom/ltwoo/estep/R$layout;->dialog_tip_error:I
    new-instance v0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity$onEvent$1$1;
    invoke-direct { v0, p2, p1 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity$onEvent$1$1;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;I)V
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 83
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
  :L5
  .line 63
    iget-object p0, p2, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getFDSoftRollVersion(Ljava/lang/String;)V
  :L6
    return-void
.end method

.method public initData()V
  .registers 10
  .line 102
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "isForceUpgrade"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->isForceUpgrade:Z
  .line 103
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->include4:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->update_device_front:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 104
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->llContent:Landroid/widget/LinearLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 105
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 106
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 107
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvVersionTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->currently_the_latest_version:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 110
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->isForceUpgrade:Z
    if-nez v0, :L0
  .line 111
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2501:Lcom/ltwoo/estep/ble/DeviceType;
    if-eq v0, v1, :L0
  .line 112
    sget v0, Lcom/ltwoo/estep/R$string;->loading:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 113
    sget-object v3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_2600()Ljava/lang/String;
    move-result-object v1
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v4
    const/4 v7, 6
    const/4 v8, 0
    const/4 v5, 0
    const/4 v6, 0
    invoke-static/range { v3 .. v8 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  :L0
  .line 117
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->isForceUpgrade:Z
    if-eqz v0, :L6
  .line 118
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->llContent:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 119
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 120
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 121
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvVersionTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->new_version_found:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 122
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 123
    sget v1, Lcom/ltwoo/estep/R$drawable;->need_update:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 124
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->firmwareUpdateIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 125
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "downUrl"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v1, ""
    if-nez v0, :L1
    move-object v0, v1
  :L1
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->downUrl:Ljava/lang/String;
  .line 126
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    sget v2, Lcom/ltwoo/estep/R$string;->latest_version:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v3
    const-string v4, "newVersion"
    invoke-virtual { v3, v4 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string/jumbo v4, "\uff1a"
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L2
    check-cast v2, Ljava/lang/CharSequence;
    goto :L3
  :L2
    move-object v2, v1
    check-cast v2, Ljava/lang/CharSequence;
  :L3
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 127
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdateContent:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v2
    const-string/jumbo v3, "updateContent"
    invoke-virtual { v2, v3 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-nez v2, :L4
    goto :L5
  :L4
    move-object v1, v2
  :L5
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->replaceBr(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L6
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 136
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->include4:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 139
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 2
  .line 132
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
    return-void
.end method

.method protected onDestroy()V
  .registers 2
  .line 208
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 209
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 4
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 43
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 44
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 45
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 46
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object v0
  .line 47
    new-instance v1, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p1, v0, p0 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;)V
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/FDUpdateInfoActivity;->runOnUiThread(Ljava/lang/Runnable;)V
  :L0
    return-void
.end method
