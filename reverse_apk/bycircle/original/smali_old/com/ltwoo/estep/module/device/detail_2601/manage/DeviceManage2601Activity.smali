.class public final Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "DeviceManage2601Activity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0012\u001a\u00020\u0013H\u0016J\u0010\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u0016H\u0007J\u0008\u0010\u0017\u001a\u00020\u0013H\u0016J\u0008\u0010\u0018\u001a\u00020\u0013H\u0016J\u0010\u0010\u0019\u001a\u00020\u00132\u0006\u0010\u001a\u001a\u00020\u0006H\u0002J\u0008\u0010\u001b\u001a\u00020\u0013H\u0014R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0010\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;",
    "<init>",
    "()V",
    "updateContent",
    "",
    "downUrl",
    "newVersion",
    "oldVersion",
    "updateType",
    "",
    "dmId",
    "dbcId",
    "bikeGear",
    "currentGear",
    "defaultGearList",
    "",
    "initData",
    "",
    "onGetMessage",
    "event",
    "Lcom/ltwoo/estep/ble/BleAnswerEvent;",
    "initView",
    "initListener",
    "getSoftRollVersion",
    "snNumber",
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

.field private bikeGear:I

.field private currentGear:I

.field private dbcId:Ljava/lang/String;

.field private defaultGearList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private dmId:Ljava/lang/String;

.field private downUrl:Ljava/lang/String;

.field private newVersion:Ljava/lang/String;

.field private oldVersion:Ljava/lang/String;

.field private updateContent:Ljava/lang/String;

.field private updateType:I

.method public static synthetic $r8$lambda$38kXPn23qpTIINNYhq_k9iWj4cU(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$JNGyyi3Jvvt5rgmroGUvcFQS2_c(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$UONI_xTarpy1eTSvy6yiskyT3SU(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$XBwWhPSDxgre7Y2vqu_0U\u002d5l4Po(Landroid/view/View;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->initListener$lambda$6(Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$lBx3lzT7UI0zbTdrS33ZdOtGg00(Ljava/lang/String;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->onGetMessage$lambda$0(Ljava/lang/String;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ojAPE2oqwvvvau9KBRoagNk9oGU(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->initListener$lambda$5(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$zpNy4stveAhe9287R1opTwz5esE(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->initListener$lambda$4(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 46
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 48
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->updateContent:Ljava/lang/String;
  .line 49
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->downUrl:Ljava/lang/String;
  .line 50
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->newVersion:Ljava/lang/String;
  .line 51
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->oldVersion:Ljava/lang/String;
  .line 53
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->dmId:Ljava/lang/String;
  .line 54
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->dbcId:Ljava/lang/String;
    const/4 v0, 1
  .line 56
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->currentGear:I
  .line 57
    invoke-static { }, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->defaultGearList:Ljava/util/List;
    return-void
.end method

.method public final static synthetic access$getBikeGear$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)I
  .registers 1
  .line 46
    iget p0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->bikeGear:I
    return p0
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
  .registers 1
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    return-object p0
.end method

.method public final static synthetic access$getCurrentGear$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)I
  .registers 1
  .line 46
    iget p0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->currentGear:I
    return p0
.end method

.method public final static synthetic access$getDbcId$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)Ljava/lang/String;
  .registers 1
  .line 46
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->dbcId:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getDmId$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)Ljava/lang/String;
  .registers 1
  .line 46
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->dmId:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getMAppDatabase(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)Lcom/ltwoo/estep/db/AppDatabase;
  .registers 1
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getMAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
    move-result-object p0
    return-object p0
.end method

.method public final static synthetic access$setDownUrl$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Ljava/lang/String;)V
  .registers 2
  .line 46
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->downUrl:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setNewVersion$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Ljava/lang/String;)V
  .registers 2
  .line 46
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->newVersion:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setUpdateContent$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Ljava/lang/String;)V
  .registers 2
  .line 46
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->updateContent:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setUpdateType$p(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;I)V
  .registers 2
  .line 46
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->updateType:I
    return-void
.end method

.method private final getSoftRollVersion(Ljava/lang/String;)V
  .registers 5
  .line 375
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->oldVersion:Ljava/lang/String;
    const-string v1, ""
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 378
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 2
  .line 379
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "snNumber"
    invoke-static { v2, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 0
    aput-object p1, v1, v2
    const-string p1, "srVersion"
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->oldVersion:Ljava/lang/String;
    invoke-static { p1, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 1
    aput-object p1, v1, v2
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
  .line 378
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/api/ApiService;->getSoftRollVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 380
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 381
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 382
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$getSoftRollVersion$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$getSoftRollVersion$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
  .registers 4
  .line 104
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$WhenMappings;->$EnumSwitchMapping$0:[I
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
  .line 113
    check-cast p0, Landroid/content/Context;
    const/4 p1, 0
    invoke-static { p0, p1, v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showMenuTipDialog$default(Landroid/content/Context;Lcom/ltwoo/estep/utils/TipEnum;ILjava/lang/Object;)V
    goto :L3
  :L2
  .line 107
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/main/WebViewActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 108
    sget v0, Lcom/ltwoo/estep/R$string;->instructions:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "title"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 109
    const-string v0, "url"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getManual_html_url()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 106
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->startActivity(Landroid/content/Intent;)V
  :L3
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
  .registers 4
  .line 119
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 120
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 121
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$2$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$2$1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 152
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
  .registers 5
  .line 155
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    const/4 v0, 2
  :L0
    const/16 v1, 14
    if-ge v0, v1, :L1
  .line 157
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
  .line 160
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 161
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 162
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_menu:I
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;
    invoke-direct { v2, p1, p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$1;-><init>(Ljava/util/ArrayList;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 210
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2;
    invoke-direct { v1, p1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$initListener$3$2;-><init>(Ljava/util/ArrayList;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 227
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$4(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
  .registers 2
  .line 230
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$5(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;Landroid/view/View;)V
  .registers 4
  .line 232
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L0
    sget-object p1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/BleTool;->isBind()Z
    move-result p1
    if-eqz p1, :L0
  .line 234
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 235
    const-string v0, "updateContent"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->updateContent:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 236
    const-string v0, "downUrl"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->downUrl:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 237
    const-string v0, "updateType"
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->updateType:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
  .line 238
    const-string v0, "oldVersion"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->oldVersion:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 239
    const-string v0, "newVersion"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->newVersion:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 233
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->startActivity(Landroid/content/Intent;)V
    goto :L1
  :L0
  .line 242
    check-cast p0, Landroid/content/Context;
    sget-object p1, Lcom/ltwoo/estep/utils/TipEnum;->NOT_LOGIN:Lcom/ltwoo/estep/utils/TipEnum;
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showMenuTipDialog(Landroid/content/Context;Lcom/ltwoo/estep/utils/TipEnum;)V
  :L1
    return-void
.end method

.method private final static initListener$lambda$6(Landroid/view/View;)V
  .registers 7
  .line 246
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object p0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_474F0040BF()Ljava/lang/String;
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

.method private final static onGetMessage$lambda$0(Ljava/lang/String;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
  .registers 6
  .line 72
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "474F"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 2
    const/4 v2, 0
    const/4 v3, 0
    invoke-static { p0, v0, v3, v1, v2 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 73
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/lit8 v0, v0, -12
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -4
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    const-string v0, "substring(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 74
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->tvShiftTimes:Landroid/widget/TextView;
    const/16 v0, 16
    invoke-static { p0, v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result p0
    invoke-static { p0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p0
    check-cast p0, Ljava/lang/CharSequence;
    invoke-virtual { p1, p0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method public initData()V
  .registers 3
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->include2:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->firmware_management:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 103
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->deviceInstructions:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 117
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->clReset:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 154
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->clSpeed:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 230
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->include2:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 231
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->deviceUpdate:Landroidx/constraintlayout/widget/ConstraintLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
    invoke-virtual { v0, v1 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 245
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->refreshShiftTimes:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda6;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda6;-><init>()V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 9
  .line 82
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 83
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "version"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->oldVersion:Ljava/lang/String;
  .line 84
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "dmId"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->dmId:Ljava/lang/String;
  .line 85
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "dbcId"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->dbcId:Ljava/lang/String;
  .line 86
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "bikeGear"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->bikeGear:I
  .line 87
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "currentGear"
    const/4 v3, 1
    invoke-virtual { v0, v1, v3 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->currentGear:I
  .line 88
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "defaultGear"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v3, ""
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 89
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->stringToList(Ljava/lang/String;)Ljava/util/List;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->defaultGearList:Ljava/util/List;
  :L0
  .line 91
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->defaultGearList:Ljava/util/List;
    check-cast v0, Ljava/util/Collection;
    invoke-interface { v0 }, Ljava/util/Collection;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
  .line 92
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->clSpeed:Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-virtual { v0, v2 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setEnabled(Z)V
  .line 93
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->speedArrow:Landroid/widget/ImageView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L1
  .line 95
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceManageBinding;->tvSpeed:Landroid/widget/TextView;
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->bikeGear:I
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
  .line 96
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne v0, v1, :L2
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->isBind()Z
    move-result v0
    if-eqz v0, :L2
  .line 97
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v0 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "getName(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->getSoftRollVersion(Ljava/lang/String;)V
  :L2
  .line 99
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_474F0040BF()Ljava/lang/String;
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

.method protected onDestroy()V
  .registers 2
  .line 410
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
  .line 411
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
    return-void
.end method

.method public final onGetMessage(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 5
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 66
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v2, "notify"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 67
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 68
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 69
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda0;
    invoke-direct { v0, p1, p0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;)V
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceManage2601Activity;->runOnUiThread(Ljava/lang/Runnable;)V
  :L0
    return-void
.end method
