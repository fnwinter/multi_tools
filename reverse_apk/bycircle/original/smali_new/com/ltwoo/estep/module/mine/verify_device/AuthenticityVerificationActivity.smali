.class public final Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "AuthenticityVerificationActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0006\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\t\u001a\u00020\nH\u0016J\u0008\u0010\u000b\u001a\u00020\nH\u0016J\u000e\u0010\u000c\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\u0006J\u000e\u0010\u000e\u001a\u00020\n2\u0006\u0010\r\u001a\u00020\u0006J\u0008\u0010\u000f\u001a\u00020\nH\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0010"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;",
    "<init>",
    "()V",
    "longitude",
    "",
    "latitude",
    "externalIP",
    "initData",
    "",
    "initView",
    "getInfo",
    "serialNumber",
    "activateEquipment",
    "initListener",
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

.field private externalIP:Ljava/lang/String;

.field private latitude:Ljava/lang/String;

.field private longitude:Ljava/lang/String;

.method public static synthetic $r8$lambda$C\u002du4h6lBdJ1x80AF05JXWaQyXMk(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$RQ3ZaBUzpPbMLdhQ4rAXnaIgtDY(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;Landroid/location/Location;)Lkotlin/Unit;
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->initData$lambda$1(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;Landroid/location/Location;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$YzHGheCBmip1qTEy9xDk46_rwpA(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lkotlin/Unit;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->initData$lambda$0(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public constructor <init>()V
  .registers 2
  .line 30
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 31
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->longitude:Ljava/lang/String;
  .line 32
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->latitude:Ljava/lang/String;
  .line 33
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->externalIP:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
  .registers 1
  .line 30
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    return-object p0
.end method

.method private final static initData$lambda$0(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)Lkotlin/Unit;
  .registers 2
  .line 36
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getExternalIP()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->externalIP:Ljava/lang/String;
  .line 37
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initData$lambda$1(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;Landroid/location/Location;)Lkotlin/Unit;
  .registers 4
    if-eqz p1, :L0
  .line 40
    invoke-virtual { p1 }, Landroid/location/Location;->getLongitude()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->longitude:Ljava/lang/String;
  .line 41
    invoke-virtual { p1 }, Landroid/location/Location;->getLatitude()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->latitude:Ljava/lang/String;
  :L0
  .line 43
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;Landroid/view/View;)V
  .registers 2
  .line 147
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->finish()V
    return-void
.end method

.method public final activateEquipment(Ljava/lang/String;)V
  .registers 6
    const-string v0, "serialNumber"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 117
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    const/4 v2, 4
  .line 119
    new-array v2, v2, [Lkotlin/Pair;
    const/4 v3, 0
    invoke-static { v0, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v0
    aput-object v0, v2, v3
  .line 120
    const-string v0, "ipStr"
    iget-object v3, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->externalIP:Ljava/lang/String;
    invoke-static { v0, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v0
    const/4 v3, 1
    aput-object v0, v2, v3
  .line 121
    const-string v0, "longitude"
    iget-object v3, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->longitude:Ljava/lang/String;
    invoke-static { v0, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v0
    const/4 v3, 2
    aput-object v0, v2, v3
  .line 122
    const-string v0, "latitude"
    iget-object v3, p0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->latitude:Ljava/lang/String;
    invoke-static { v0, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v0
    const/4 v3, 3
    aput-object v0, v2, v3
  .line 118
    invoke-static { v2 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v0
  .line 117
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->activateEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 124
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 125
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 126
    new-instance v1, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$activateEquipment$1;
    invoke-direct { v1, p0, p1 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$activateEquipment$1;-><init>(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;Ljava/lang/String;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final getInfo(Ljava/lang/String;)V
  .registers 6
    const-string v0, "serialNumber"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 52
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    const/4 v2, 1
  .line 53
    new-array v2, v2, [Lkotlin/Pair;
    const/4 v3, 0
    invoke-static { v0, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    aput-object p1, v2, v3
    invoke-static { v2 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
  .line 52
    invoke-interface { v1, p1 }, Lcom/ltwoo/estep/api/ApiService;->getAntiCounterfeitInfo(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 54
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 55
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 56
    new-instance v0, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$getInfo$1;-><init>(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public initData()V
  .registers 9
  .line 35
    new-instance v5, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$$ExternalSyntheticLambda0;
    invoke-direct { v5, p0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)V
    const/16 v6, 31
    const/4 v7, 0
    const/4 v0, 0
    const/4 v1, 0
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-static/range { v0 .. v7 }, Lkotlin/concurrent/ThreadsKt;->thread$default(ZZLjava/lang/ClassLoader;Ljava/lang/String;ILkotlin/jvm/functions/Function0;ILjava/lang/Object;)Ljava/lang/Thread;
  .line 38
    sget-object v0, Lcom/ltwoo/estep/utils/LocationHelper;->INSTANCE:Lcom/ltwoo/estep/utils/LocationHelper;
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    new-instance v2, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$$ExternalSyntheticLambda1;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)V
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/utils/LocationHelper;->getLocation(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 146
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 3
  .line 47
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAuthVerificationBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->anti_counterfeiting_scanning:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "result"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/mine/verify_device/AuthenticityVerificationActivity;->getInfo(Ljava/lang/String;)V
    return-void
.end method
