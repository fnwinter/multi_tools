.class public final Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "RDUpdateInfoActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0007\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016J\u0008\u0010\u0012\u001a\u00020\u0011H\u0016J\u0008\u0010\u0013\u001a\u00020\u0011H\u0016J\u0008\u0010\u0014\u001a\u00020\u0011H\u0016J\u0008\u0010\u0015\u001a\u00020\u0011H\u0002J\u0008\u0010\u0016\u001a\u00020\u0011H\u0002J\u0008\u0010\u0017\u001a\u00020\u0011H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;",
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
    "childVersion",
    "upgradeCategory",
    "isFromHome",
    "",
    "initData",
    "",
    "initView",
    "initListener",
    "onBackPressed",
    "showShifterTipsDialog",
    "showRdUpdateTipsDialog",
    "gotoUpdateRD",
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

.field private childVersion:Ljava/lang/String;

.field private downUrl:Ljava/lang/String;

.field private isFromHome:Z

.field private newVersion:Ljava/lang/String;

.field private oldVersion:Ljava/lang/String;

.field private updateContent:Ljava/lang/String;

.field private updateType:I

.field private upgradeCategory:I

.method public static synthetic $r8$lambda$OMc1F5jsxZObAnJjyA5gT75XHQc(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$fNGc0Av\u002dOJxhbJCLI\u002ddkULGxuPI(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 25
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 26
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->updateContent:Ljava/lang/String;
  .line 27
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->downUrl:Ljava/lang/String;
  .line 29
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->oldVersion:Ljava/lang/String;
  .line 30
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->newVersion:Ljava/lang/String;
  .line 33
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->childVersion:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$gotoUpdateRD(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;)V
  .registers 1
  .line 25
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->gotoUpdateRD()V
    return-void
.end method

.method public final static synthetic access$showRdUpdateTipsDialog(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;)V
  .registers 1
  .line 25
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->showRdUpdateTipsDialog()V
    return-void
.end method

.method public final static synthetic access$showShifterTipsDialog(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;)V
  .registers 1
  .line 25
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->showShifterTipsDialog()V
    return-void
.end method

.method private final gotoUpdateRD()V
  .registers 5
  .line 188
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2202:Lcom/ltwoo/estep/ble/DeviceType;
    const-string v2, "downUrl"
    if-ne v0, v1, :L0
  .line 189
    new-instance v0, Landroid/content/Intent;
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    const-class v3, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
    invoke-direct { v0, v1, v3 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 190
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->downUrl:Ljava/lang/String;
    invoke-virtual { v0, v2, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 191
    const-string/jumbo v1, "upgradeCategory"
    iget v2, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->upgradeCategory:I
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v0
  .line 189
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->startActivity(Landroid/content/Intent;)V
    return-void
  :L0
  .line 193
    new-instance v0, Landroid/content/Intent;
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    const-class v3, Lcom/ltwoo/estep/module/dfu/UpdatingActivity;
    invoke-direct { v0, v1, v3 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 194
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->downUrl:Ljava/lang/String;
    invoke-virtual { v0, v2, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v0
  .line 193
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;Landroid/view/View;)V
  .registers 2
  .line 85
    iget-boolean p1, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->isFromHome:Z
    if-eqz p1, :L0
  .line 86
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/clj/fastble/BleManager;->disconnectAllDevice()V
  :L0
  .line 88
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;Landroid/view/View;)V
  .registers 15
  .line 91
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->getDeviceType()Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503:Lcom/ltwoo/estep/ble/DeviceType;
    if-ne p1, v0, :L2
  .line 94
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->oldVersion:Ljava/lang/String;
    const/4 v5, 4
    const/4 v6, 0
    const-string/jumbo v2, "v"
    const-string v3, ""
    const/4 v4, 0
    invoke-static/range { v1 .. v6 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object v7
    const/4 v11, 4
    const/4 v12, 0
  .line 95
    const-string v8, "."
    const-string v9, ""
    const/4 v10, 0
    invoke-static/range { v7 .. v12 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
  .line 98
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->setFirmware_version(Ljava/lang/String;)V
    const/16 v0, 8
    if-gt p1, v0, :L2
  .line 102
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-eq p1, v0, :L1
  .line 103
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_NOT_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L0
    goto :L1
  :L0
  .line 125
    check-cast p0, Landroid/content/Context;
    const/4 p1, 1
    const/4 v0, 0
    invoke-static { p0, v0, p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showMenuTipDialog$default(Landroid/content/Context;Lcom/ltwoo/estep/utils/TipEnum;ILjava/lang/Object;)V
    return-void
  :L1
  .line 105
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 106
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 107
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_shifter_update:I
    new-instance v1, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$initListener$2$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$initListener$2$1;-><init>(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 123
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
  :L2
  .line 130
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->gotoUpdateRD()V
    return-void
.end method

.method private final showRdUpdateTipsDialog()V
  .registers 4
  .line 163
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 164
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 165
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_shifter_tip_2:I
    new-instance v2, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showRdUpdateTipsDialog$1;-><init>(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 181
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final showShifterTipsDialog()V
  .registers 4
  .line 143
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 144
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 145
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v2, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showShifterTipsDialog$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$showShifterTipsDialog$1;-><init>(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 158
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public initData()V
  .registers 7
  .line 42
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->include4:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->update_device:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string/jumbo v1, "updateType"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->updateType:I
  .line 44
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string/jumbo v1, "updateContent"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->updateContent:Ljava/lang/String;
  .line 45
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "downUrl"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->downUrl:Ljava/lang/String;
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "oldVersion"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->oldVersion:Ljava/lang/String;
  .line 47
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "newVersion"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->newVersion:Ljava/lang/String;
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "isFromHome"
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->isFromHome:Z
  .line 50
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "childVersion"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, ""
  :L0
    iput-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->childVersion:Ljava/lang/String;
  .line 51
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string/jumbo v1, "upgradeCategory"
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->upgradeCategory:I
    const/4 v1, 2
    if-ne v0, v1, :L1
  .line 53
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->childVersion:Ljava/lang/String;
    goto :L2
  :L1
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->oldVersion:Ljava/lang/String;
  :L2
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvOldVersion:Landroid/widget/TextView;
    sget v3, Lcom/ltwoo/estep/R$string;->current_version:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ": "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->latest_version:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    iget-object v3, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->newVersion:Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdateContent:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->updateContent:Ljava/lang/String;
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->replaceBr(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 59
    iget v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->updateType:I
    if-nez v0, :L3
  .line 60
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->llContent:Landroid/widget/LinearLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 62
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 63
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvVersionTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->currently_the_latest_version:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 64
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 65
    sget v1, Lcom/ltwoo/estep/R$drawable;->newest:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 66
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->firmwareUpdateIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
  :L3
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->llContent:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 69
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvNewVersion:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 70
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 71
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvVersionTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->new_version_found:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 72
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 73
    sget v1, Lcom/ltwoo/estep/R$drawable;->need_update:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 74
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->firmwareUpdateIcon:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 84
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->include4:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 90
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvUpdate:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
    return-void
.end method

.method public onBackPressed()V
  .registers 2
  .line 135
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onBackPressed()V
  .line 136
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;->isFromHome:Z
    if-eqz v0, :L0
  .line 137
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/BleManager;->disconnectAllDevice()V
  :L0
    return-void
.end method
