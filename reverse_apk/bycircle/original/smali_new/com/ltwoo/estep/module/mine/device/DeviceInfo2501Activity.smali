.class public final Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "DeviceInfo2501Activity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0002J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016J\u0008\u0010\t\u001a\u00020\u0006H\u0016\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "getEquipmentDetails",
    "initView",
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

.method public static synthetic $r8$lambda$_xuWCvB6loHkWgE8bGAeikKc00Y(Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 13
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;)Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
  .registers 1
  .line 13
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
    return-object p0
.end method

.method private final getEquipmentDetails()V
  .registers 5
  .line 21
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "deviceId"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 22
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    const/4 v2, 1
    new-array v2, v2, [Lkotlin/Pair;
    const-string v3, "id"
    invoke-static { v3, v0 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v0
    const/4 v3, 0
    aput-object v0, v2, v3
    invoke-static { v2 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v0
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->getEquipmentDetails(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 23
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 24
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 25
    new-instance v1, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity$getEquipmentDetails$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity$getEquipmentDetails$1;-><init>(Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;Landroid/view/View;)V
  .registers 2
  .line 49
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->finish()V
    return-void
.end method

.method public initData()V
  .registers 3
  .line 16
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->device_information:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 17
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->getEquipmentDetails()V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 49
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2501DeviceInfoBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/device/DeviceInfo2501Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
    return-void
.end method
